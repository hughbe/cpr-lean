import CPR.Part06.Service

/-!
# CPR Part 6: Service of Documents — Section III (rr 6.20–6.29)

Service of documents other than the claim form in the United Kingdom.
Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/6> (current to
14 December 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part06>, page
"Updated: Thursday, 6 April 2023". Source check (14 December 2026): rr
6.20–6.29 show no differences of substance and no amendment
after S.I. 2023/105 (which omitted words in r 6.23), except that in r 6.26
legislation.gov.uk misplaces the words "within the United Kingdom" inserted
by S.I. 2011/88; justice.gov.uk has them in the right place [QA r6-26]. The status table for the
whole of Part 6, and its "Source check" section, are in
`CPR/Part06/ClaimForm.lean`.

| Rule | Subject | Status |
|---|---|---|
| 6.20 | Methods of service | formalised (`DocRoute`) |
| 6.21 | Who is to serve | formalised (`whoServes`) |
| 6.22 | Personal service | formalised |
| 6.23 | Address for service | formalised (`addressForServiceOk`, `serveAtAddressForService`) |
| 6.24 | Change of address for service | structural (a duty to notify) |
| 6.25 | Children and protected parties | formalised (`docRecipientOk`) |
| 6.26 | Deemed service | formalised in `Service.lean`; examples here |
| 6.27 | Alternative method or place | formalised (applies r 6.15) |
| 6.28 | Dispensing with service | formalised |
| 6.29 | Certificate of service | formalised (`certified629`) |
-/

namespace CPR
namespace Part06

open Date Calendar

/-! ## r 6.20: methods of service -/

/-- r 6.20: a route for serving a document other than a claim form. -/
inductive DocRoute
  /-- r 6.20(1)(a)–(d): personal service, post/DX, leaving at a place under
  r 6.23, fax or other electronic means. -/
  | method (m : Method)
  /-- r 6.20(1)(e): a method authorised under r 6.27. -/
  | courtAuthorised
  /-- r 6.20(2)(b), (3)(b): a Companies Act 2006 method. -/
  | companiesAct
  deriving DecidableEq, Repr

/-- The kind of party to be served, as distinguished by r 6.20(2)–(3). -/
inductive PartyKind
  | individualOrOther
  | company
  | llp
  deriving DecidableEq, Repr

/-- r 6.20: is the route available, given whether a r 6.27 order exists? -/
def docRouteAvailable (k : PartyKind) (order627 : Bool) : DocRoute → Bool
  | .method _ => true
  | .courtAuthorised => order627
  | .companiesAct => k != .individualOrOther

/-! ## r 6.21: who is to serve -/

/-- Who serves a document. -/
inductive Server
  | party
  | court
  deriving DecidableEq, Repr

/-- r 6.21(1)–(2): facts deciding who serves. -/
structure WhoServesDoc where
  /-- Who prepared the document. -/
  preparedBy : Server
  /-- r 6.21(1)(a): a rule or PD says the court will serve. -/
  ruleSaysCourtServes : Bool := false
  /-- r 6.21(2)(a): a rule or PD says a party must serve. -/
  ruleSaysPartyServes : Bool := false
  /-- r 6.21(2)(b): the party on whose behalf it is served wishes to serve. -/
  partyNotified : Bool := false
  /-- r 6.21(1)(b), (2)(c): the court orders otherwise. -/
  courtOrdersOtherwise : Bool := false
  deriving DecidableEq, Repr

/-- r 6.21(1)–(2). -/
def whoServes (w : WhoServesDoc) : Server :=
  match w.preparedBy with
  | .party => if w.ruleSaysCourtServes || w.courtOrdersOtherwise then .court else .party
  | .court =>
      if w.ruleSaysPartyServes || w.partyNotified || w.courtOrdersOtherwise then .party
      else .court

/-- r 6.21(1): by default, a party serves what it prepared. -/
theorem party_serves_own (w : WhoServesDoc) (hp : w.preparedBy = .party)
    (h1 : w.ruleSaysCourtServes = false) (h2 : w.courtOrdersOtherwise = false) :
    whoServes w = .party := by
  simp [whoServes, hp, h1, h2]

/-! ## r 6.22: personal service -/

/-- r 6.22(1)–(2): facts about personal service of another document. -/
structure PersonalDocFacts where
  /-- (1) required by another Part, enactment, PD or order. -/
  required : Bool
  /-- (2)(a) the party to be served has given an address for service under r 6.23. -/
  gaveAddressForService : Bool
  /-- (2)(b) proceedings by or against the Crown. -/
  crown : Bool
  deriving DecidableEq, Repr

/-- r 6.22(1)–(2): may the document be served personally? (r 6.22(3): it is
done as for a claim form under r 6.5(3).) -/
def PersonalDocFacts.allowed (f : PersonalDocFacts) : Bool :=
  f.required || (!f.gaveAddressForService && !f.crown)

/-- r 6.22(2)(a): once a party has given an address for service, other
documents cannot be served on it personally unless personal service is
required. -/
theorem address_excludes_personal (f : PersonalDocFacts)
    (hr : f.required = false) (ha : f.gaveAddressForService = true) : f.allowed = false := by
  simp [PersonalDocFacts.allowed, hr, ha]

/-! ## r 6.23: address for service -/

/-- Kinds of address a party may give for service. -/
inductive AddressKind
  /-- r 6.23(2)(a): a solicitor's business address in the UK. -/
  | solicitorBusinessUK
  /-- r 6.23(2)(c)(i): an address in the UK where the party resides or
  carries on business. -/
  | residenceOrBusinessUK
  /-- r 6.23(3): some other address in the UK. -/
  | otherUK
  /-- An address outside the UK. -/
  | outsideUK
  deriving DecidableEq, Repr

/-- Facts about the party giving an address for service. -/
structure AddressFacts where
  /-- A solicitor is acting for the party. -/
  solicitorActing : Bool
  /-- The party resides or carries on business in the UK. -/
  residesOrBusinessInUK : Bool
  /-- The address includes a full postcode (r 6.23(1)). -/
  fullPostcode : Bool
  /-- The court has ordered otherwise (r 6.23(1)–(3)), or another rule,
  PD or order makes different provision (r 6.23(2)). -/
  courtOrdersOtherwise : Bool := false
  deriving DecidableEq, Repr

/-- r 6.23(1)–(3): is an address of kind `k` a valid address for service? -/
def addressForServiceOk (f : AddressFacts) (k : AddressKind) : Bool :=
  f.courtOrdersOtherwise ||
    (f.fullPostcode &&
      if f.solicitorActing then k == .solicitorBusinessUK
      else if f.residesOrBusinessInUK then k == .residenceOrBusinessUK
      else k == .otherUK)

/-- r 6.23(2)(a): a party with a solicitor acting must give the solicitor's
address; its own home address is not a valid address for service. -/
theorem solicitor_address_required (f : AddressFacts) (hs : f.solicitorActing = true)
    (ho : f.courtOrdersOtherwise = false) :
    addressForServiceOk f .residenceOrBusinessUK = false := by
  simp [addressForServiceOk, hs, ho]

/-- r 6.23(2)–(3): without an order, an address outside the UK is never a
valid address for service. -/
theorem no_foreign_address (f : AddressFacts) (ho : f.courtOrdersOtherwise = false) :
    addressForServiceOk f .outsideUK = false := by
  simp only [addressForServiceOk, ho, Bool.false_or]
  cases f.fullPostcode <;> cases f.solicitorActing <;> cases f.residesOrBusinessInUK <;> rfl

/-- r 6.23(1): an address without a full postcode is not acceptable unless
the court orders otherwise. -/
theorem postcode_required (f : AddressFacts) (k : AddressKind)
    (ho : f.courtOrdersOtherwise = false) (hp : f.fullPostcode = false) :
    addressForServiceOk f k = false := by
  simp [addressForServiceOk, ho, hp]

/-- r 6.23(4): where a document must be sent, transmitted or left. -/
inductive DocDestination
  | addressForService
  | personally
  | asCourtOrders
  | elsewhere
  deriving DecidableEq, Repr

/-- r 6.23(4) (subject to Section IV and r 6.23(8)): the document goes to the
address for service unless served personally or the court orders otherwise.
r 6.23(5)–(6): a fax number or e-mail address given under PD 6A is at (or
deemed to be at) the address for service, so electronic service counts as
service at the address for service. -/
def serveAtAddressForService (personalService courtOrder : Bool) : DocDestination → Bool
  | .addressForService => true
  | .personally => personalService
  | .asCourtOrders => courtOrder
  | .elsewhere => false

/-! ## r 6.24: change of address (structural) -/

/-- r 6.24: a party whose address for service changes must give written
notice to the court and every other party as soon as the change has taken
place. -/
structure ChangeOfAddress where
  addressChanged : Bool
  writtenNoticeToCourt : Bool
  writtenNoticeToEveryParty : Bool
  deriving DecidableEq, Repr

abbrev ChangeOfAddress.complied (c : ChangeOfAddress) : Prop :=
  c.addressChanged = true → c.writtenNoticeToCourt = true ∧ c.writtenNoticeToEveryParty = true

/-! ## r 6.25: children and protected parties -/

/-- Recipients of a document meant for a child or protected party. -/
inductive DocRecipient625
  | litigationFriend
  /-- r 6.25(1): the r 21.8(1)–(2) persons (for an application to appoint a
  litigation friend). -/
  | rule21_8Person
  | childOrProtectedPartyThemself
  | someoneElse
  deriving DecidableEq, Repr

/-- Facts for r 6.25. -/
structure DocIncapacityFacts where
  /-- r 6.25(1): the document is an application to appoint a litigation
  friend where there is none. -/
  isLitigationFriendApplication : Bool
  /-- r 6.25(6): a r 21.2(3) order allows the child to act without a
  litigation friend. -/
  order212_3 : Bool := false
  /-- r 6.25(3): the court has permitted service on this person. -/
  order625_3 : Option DocRecipient625 := none
  deriving DecidableEq, Repr

/-- r 6.25: may the document be served on `r`? -/
def docRecipientOk (f : DocIncapacityFacts) (r : DocRecipient625) : Bool :=
  f.order625_3 == some r ||
    (if f.order212_3 then r == .childOrProtectedPartyThemself
     else if f.isLitigationFriendApplication then r == .rule21_8Person
     else r == .litigationFriend)

/-- r 6.25(2): ordinary documents go to the litigation friend, not to the
child or protected party. -/
theorem not_on_child_directly (f : DocIncapacityFacts)
    (h1 : f.isLitigationFriendApplication = false) (h2 : f.order212_3 = false)
    (h3 : f.order625_3 = none) :
    docRecipientOk f .childOrProtectedPartyThemself = false := by
  simp [docRecipientOk, h1, h2, h3]

/-! ## r 6.26: worked examples (the rule itself is in `Service.lean`) -/

/-- An e-mail sent at 5 p.m. on Friday 20 December 2024 is deemed served on
Monday 23 December 2024. -/
example : deemedServiceOther Calendar.englandWales .otherElectronic
    (.at (Date.ofYMD 2024 12 20) 17 0) = some (Date.ofYMD 2024 12 23) := by decide

/-- For a document posted first class on Monday 23 December 2024, the second
day after posting is Christmas Day, so it is deemed served on the next business
day, Friday 27 December 2024 (Boxing Day is a bank holiday). -/
example : deemedServiceOther Calendar.englandWales .firstClassPost
    (.at (Date.ofYMD 2024 12 23) 9 0) = some (Date.ofYMD 2024 12 27) := by decide

/-- A document left at the address for service at 4.29 p.m. on Thursday
2 January 2025 is deemed served that day. -/
example : deemedServiceOther Calendar.englandWales .leavingAtPlace
    (.at (Date.ofYMD 2025 1 2) 16 29) = some (Date.ofYMD 2025 1 2) := by decide

/-! ## r 6.27: alternative method or place -/

/-- r 6.27 applies r 6.15 to any document: the power exists where there is a
good reason to authorise service by a method or at a place not otherwise
permitted, and the application is supported by evidence (r 6.15(1), (3)). -/
structure DocAlternativeService where
  goodReason : Bool
  evidence : Bool
  deriving DecidableEq, Repr

abbrev DocAlternativeService.courtMayOrder (a : DocAlternativeService) : Prop :=
  a.goodReason = true ∧ a.evidence = true

/-! ## r 6.28: power to dispense with service -/

/-- r 6.28: an application to dispense with service of a document. -/
structure DocDispenseApplication where
  /-- r 6.28(2): supported by evidence. -/
  evidence : Bool
  /-- Exceptional circumstances. r 6.28 does not require them (contrast
  r 6.16(1)); the field is recorded to show that. -/
  exceptionalCircumstances : Bool
  deriving DecidableEq, Repr

/-- r 6.28: the power exists for any document to be served in the
proceedings, provided the application is supported by evidence. -/
abbrev DocDispenseApplication.courtMayDispense (a : DocDispenseApplication) : Prop :=
  a.evidence = true

/-- Unlike r 6.16 for claim forms, r 6.28 does not require exceptional
circumstances. -/
theorem dispense_without_exceptional :
    DocDispenseApplication.courtMayDispense ⟨true, false⟩ := rfl

/-! ## r 6.29: certificate of service -/

/-- What a r 6.29 certificate must state: the event certified, and whether
the time (as well as the date) is required. -/
structure Certified where
  event : String
  includesTime : Bool
  deriving DecidableEq, Repr

/-- r 6.29, the table. The result is `none` where the table fixes no particular detail:
for an alternative method or place the table says only "As required by the
court", and it has no row for a method permitted under the Companies Act
2006 (r 6.20(2)(b), (3)(b)). -/
def certified629 : DocRoute → Option Certified
  | .method .personal => some ⟨"personal service", true⟩
  | .method .firstClassPost =>
      some ⟨"posting, or leaving with, delivering to or collection by the service provider", false⟩
  | .method .documentExchange =>
      some ⟨"posting, or leaving with, delivering to or collection by the service provider", false⟩
  | .method .leavingAtPlace => some ⟨"delivery to or leaving at the permitted place", true⟩
  | .method .fax => some ⟨"completion of the transmission", true⟩
  | .method .otherElectronic => some ⟨"sending the e-mail or other transmission", true⟩
  | .courtAuthorised => none
  | .companiesAct => none

/-- r 6.29: post and DX certificates need only the date; every other
listed method needs the time too (it matters for the 4.30 p.m. cut-off in
r 6.26). -/
theorem certificate_time_iff_cutoff_method (m : Method) :
    (certified629 (.method m)).map (·.includesTime)
      = some (!(m == .firstClassPost || m == .documentExchange)) := by
  cases m <;> rfl

end Part06
end CPR
