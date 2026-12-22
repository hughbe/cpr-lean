import CPR.Basic.Date

/-!
# CPR Part 42: Change of Solicitor

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/42>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part42>
(page "Updated: Wednesday, 6 April 2022").

| Rule | Subject | Status |
|---|---|---|
| r 42.1 | Solicitor acting for a party: treated as acting until Part 42 complied with | formalised |
| r 42.2 | Change of solicitor: duty to give notice; contents; solicitor remains on record; legal aid | formalised |
| r 42.3 | Order that a solicitor has ceased to act (solicitor's application) | formalised |
| r 42.4 | Removal of a solicitor who has ceased to act, on another party's application | formalised |

Counts: 4 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The legislation.gov.uk text
<https://www.legislation.gov.uk/uksi/1998/3132/part/42> is "up to date with
all changes known to be in force on or before 14 December 2026"; its
outstanding-changes box lists only S.I. 2026/97 r 7(3)(c), (4), which insert
rr 77.1A(c) and 77.2A and do not touch Part 42. The points below concern
both sites (the justice.gov.uk page still shows the pre-April-2013
r 42.2(6)(a)):

* [QA r42-2-6] r 42.2(6) lead-in. S.I. 2025/106 r 8(a)(i) (in force 6 April
  2025) substitutes, for "certificate of a person to whom legal aid is
  provided is revoked or", the words "determination that a person qualifies
  for civil legal services under Part 1 of the Legal Aid, Sentencing and
  Punishment of Offenders Act 2012 is". The words replaced match the old
  text exactly, so the lead-in should read "Where the determination that a
  person qualifies for civil legal services under Part 1 of the Legal Aid,
  Sentencing and Punishment of Offenders Act 2012 is withdrawn—".
  legislation.gov.uk replaced only the first part of the old words and
  prints "... Offenders Act 2012 is] provided is revoked or withdrawn—". The
  error is in the consolidated text, not in the Rules (see
  `History.retainerDeterminedOn`, `printedTriggers`).
* [QA r42-2-6-lead-in] justice.gov.uk prints the 2025 words but no verb:
  "Where the determination that a person qualifies for civil legal services
  under Part 1 of the Legal Aid, Sentencing and Punishment of Offenders Act
  2012 is –". As printed there, the lead-in states no condition.
* [QA r42-2-6-a] r 42.2(6)(a): legislation.gov.uk reads "the solicitor who
  acted for that person will cease to be a solicitor acting in the case as
  soon as the solicitor’s retainer is determined under regulation ... 41 of
  the Civil Legal Aid (Procedure) Regulations 2012; and" ("24 or" omitted by
  S.I. 2025/106 r 8(a)(ii)). justice.gov.uk prints the form in force before
  1 April 2013 (S.I. 2013/534 Sch para 13(a)(i)): "... cease to be the
  solicitor acting in the case as soon as his retainer is determined – (i)
  under regulation 4 of the Community Legal Service (Costs) Regulations
  2000; or (ii) under regulation 83 of the Civil Legal Aid (General)
  Regulations 1989; and".
* r 42.2(7) was omitted by S.I. 2025/106 r 8(b), and justice.gov.uk also
  prints no paragraph (7).
* [QA b3-part42] The remaining differences are cosmetic: justice.gov.uk uses single quotes
  (‘solicitor’), an en dash where legislation.gov.uk has an em dash in the
  heading of r 42.2, and footnotes to the two sets of regulations it cites
  in r 42.2(6)(a), the second marker run into the year ("Regulations
  19892"). A third footnote ("1999 c.22.") has no marker in the text.

## Points in the official text

* [QA r42-4-1-a-iii] r 42.4(1)(a)(iii) reads "has ceased to practice"; the
  verb is "practise" (see `SolicitorStatus.ceasedToPractise`).
* [QA r42-4-3] r 42.4(3) opens "Where the court makes an order made under
  this rule—". The second "made" is surplus; r 42.3(3) opens "Where the
  court makes an order that a solicitor has ceased to act—" (see
  `OrderService`).

Events are recorded as `Option Date` (the day the event happened, if it
has); "by day `t`" means on or before `t`.
-/

namespace CPR
namespace Part42

open Date

/-- Has the event happened on or before day `t`? -/
def by_ (e : Option Date) (t : Date) : Bool :=
  match e with
  | some d => decide (d.num ≤ t.num)
  | none => false

theorem by_mono {e : Option Date} {t t' : Date} (h : t.num ≤ t'.num) (he : by_ e t = true) :
    by_ e t' = true := by
  cases e with
  | none => simp [by_] at he
  | some d => simp only [by_, decide_eq_true_eq] at *; omega

/-! ## r 42.2(1): when the duty to give notice arises -/

/-- The change in representation (r 42.2(1)). -/
inductive Change
  /-- (a) a party for whom a solicitor is acting wants to change solicitor. -/
  | newSolicitor
  /-- (b) a party who has conducted the claim in person appoints a
  solicitor; `advocateOnly` if the solicitor is appointed only to act as an
  advocate for a hearing (the exception in (1)(b)). -/
  | appointsSolicitor (advocateOnly : Bool)
  /-- (c) a party who has conducted the claim by a solicitor intends to act
  in person. -/
  | actInPerson
  deriving DecidableEq, Repr

/-- r 42.2(1): whether the rule applies. -/
def Change.ruleApplies : Change → Bool
  | .appointsSolicitor true => false
  | _ => true

/-- r 42.2(2)(b): notice must also be served on the former solicitor where
(1)(a) or (1)(c) applies. -/
def Change.serveFormerSolicitor : Change → Bool
  | .newSolicitor | .actInPerson => true
  | .appointsSolicitor _ => false

/-- A solicitor instructed only as advocate for one hearing need not file
notice of change. -/
theorem advocate_only_exempt : (Change.appointsSolicitor true).ruleApplies = false := rfl

/-! ## r 42.2(2)–(4): the notice of change -/

/-- A notice of change. -/
structure Notice where
  /-- (2)(a) filed. -/
  filed : Bool
  /-- (2)(b) served on every other party. -/
  servedOnEveryOtherParty : Bool
  /-- (2)(b) served on the former solicitor. -/
  servedOnFormerSolicitor : Bool
  /-- (3) filed at court using MyHMCTS (then no address need be stated). -/
  viaMyHMCTS : Bool
  /-- (3) states the party's new address for service. -/
  statesNewAddressForService : Bool
  /-- (4) the filed notice states that it has been served as (2)(b)
  requires. -/
  statesServed : Bool
  deriving Repr, DecidableEq

/-- **r 42.2(2)–(4)**: the notice requirements are met for the change. -/
def Notice.complies (c : Change) (n : Notice) : Bool :=
  n.filed && n.servedOnEveryOtherParty
    && (!c.serveFormerSolicitor || n.servedOnFormerSolicitor)
    && (n.viaMyHMCTS || n.statesNewAddressForService)
    && n.statesServed

/-- A party moving to a new solicitor who forgets to serve the old one has
not complied with r 42.2(2)(b). -/
theorem must_serve_old_solicitor (n : Notice) (h : n.servedOnFormerSolicitor = false) :
    n.complies .newSolicitor = false := by
  simp [Notice.complies, Change.serveFormerSolicitor, h]

/-- A litigant in person appointing a solicitor need not serve anyone but
the other parties (there is no former solicitor). -/
theorem appointment_no_former (n : Notice) (b : Bool) :
    n.complies (.appointsSolicitor b) =
      (n.filed && n.servedOnEveryOtherParty && (n.viaMyHMCTS || n.statesNewAddressForService)
        && n.statesServed) := by
  simp [Notice.complies, Change.serveFormerSolicitor]

/-! ## r 42.1, 42.2(5), (6): who is on the record -/

/-- The history of a change of representation. -/
structure History where
  /-- r 42.1: the party's address for service is the solicitor's business
  address. -/
  addressIsSolicitors : Bool
  /-- r 42.2(2)(a): date notice of change was filed. -/
  noticeFiledOn : Option Date
  /-- r 42.2(2)(b): date service of the notice on everyone required was
  completed. -/
  noticeServedOn : Option Date
  /-- r 42.2(5)(b), r 42.3(3): date an order under r 42.3 was made and served
  as r 42.3(3) requires. -/
  rule42_3OrderServedOn : Option Date
  /-- r 42.4(3): date an order under r 42.4 was made and served. -/
  rule42_4OrderServedOn : Option Date
  /-- r 42.2(6)(a): date the solicitor's retainer was determined under
  reg 41 of the Civil Legal Aid (Procedure) Regulations 2012, after the
  determination that the party qualifies for civil legal services under
  Part 1 of LASPO 2012 has been withdrawn.

  [QA r42-2-6] r 42.2(6) as amended by S.I. 2025/106 r 8(a) (6 April 2025)
  reads "Where the determination ... under Part 1 of the Legal Aid,
  Sentencing and Punishment of Offenders Act 2012 is withdrawn—";
  legislation.gov.uk prints "is provided is revoked or withdrawn—" because
  only part of the replaced words was removed. Modelling choice: the model
  follows the amending rule, so only withdrawal of the determination
  engages r 42.2(6) (`amendedTriggers`; the printed words would also take in
  revocation, `printedTriggers`). [QA r42-2-6-a] (a) refers only to reg 41
  of the 2012 Regulations; justice.gov.uk still prints references to reg 4
  of the Community Legal Service (Costs) Regulations 2000 and reg 83 of the
  Civil Legal Aid (General) Regulations 1989, replaced from 1 April 2013 by
  S.I. 2013/534.

  Modelling choice: the solicitor ceases to act "as soon as" the retainer
  is determined, so the operative date is the determination of the
  retainer; the earlier withdrawal of the LASPO determination is a
  precondition of that and is not recorded separately. -/
  retainerDeterminedOn : Option Date
  deriving Repr, DecidableEq

namespace History

/-- **r 42.2(5), (6)**: the former solicitor is still treated as the party's
solicitor on day `t` unless, by then, (a) notice has been both filed *and*
served, or (b) a r 42.3 order has been made and served, or the solicitor
has ceased to act under r 42.2(6)(a) or been removed under r 42.4.

Modelling choice: r 42.2(5) names only (a) and (b); the model also treats a
served r 42.4 order as ending the solicitor's status, since that is the order's
purpose, and r 42.2(6)(a) is expressly an exception ("Subject to
paragraph (6)"). -/
def onRecord (h : History) (t : Date) : Bool :=
  !(by_ h.noticeFiledOn t && by_ h.noticeServedOn t)
    && !by_ h.rule42_3OrderServedOn t
    && !by_ h.rule42_4OrderServedOn t
    && !by_ h.retainerDeterminedOn t

/-- r 42.1: where the address for service is the solicitor's business
address, the solicitor is treated as acting for the party until the
provisions of Part 42 have been complied with. -/
def treatedAsActing (h : History) (t : Date) : Bool := h.addressIsSolicitors && h.onRecord t

/-- **r 42.2(5)(a)**: filing the notice without serving it leaves the former
solicitor on the record. -/
theorem filed_not_served (h : History) (t : Date) (hs : by_ h.noticeServedOn t = false)
    (h3 : by_ h.rule42_3OrderServedOn t = false) (h4 : by_ h.rule42_4OrderServedOn t = false)
    (hr : by_ h.retainerDeterminedOn t = false) : h.onRecord t = true := by
  simp [onRecord, hs, h3, h4, hr]

/-- **r 42.2(5)(a)**: serving the notice without filing it likewise leaves the
former solicitor on the record. -/
theorem served_not_filed (h : History) (t : Date) (hf : by_ h.noticeFiledOn t = false)
    (h3 : by_ h.rule42_3OrderServedOn t = false) (h4 : by_ h.rule42_4OrderServedOn t = false)
    (hr : by_ h.retainerDeterminedOn t = false) : h.onRecord t = true := by
  simp [onRecord, hf, h3, h4, hr]

/-- r 42.2(5)(a): once notice is filed and served the former solicitor is off
the record. -/
theorem off_after_notice (h : History) (t : Date) (hf : by_ h.noticeFiledOn t = true)
    (hs : by_ h.noticeServedOn t = true) : h.onRecord t = false := by
  simp [onRecord, hf, hs]

/-- r 42.2(5)(b): once an order under r 42.3 has been made and served as
r 42.3(3) requires, the solicitor is off the record. (`filed_not_served`
and `served_not_filed` show the solicitor staying on the record while no
such order has been served.) -/
theorem order_effective_on_service (h : History) (t : Date)
    (h3 : by_ h.rule42_3OrderServedOn t = true) : h.onRecord t = false := by
  simp [onRecord, h3]

/-- r 42.2(6)(a): once the party's LASPO legal aid determination is
withdrawn, the solicitor ceases to act when the retainer is determined
(reg 41 Civil Legal Aid (Procedure) Regulations 2012), whether or not any
notice is given. -/
theorem legal_aid_cessation (h : History) (t : Date) (hr : by_ h.retainerDeterminedOn t = true) :
    h.onRecord t = false := by
  simp [onRecord, hr]

/-- Coming off the record is permanent: once off, the solicitor stays off. -/
theorem off_record_mono (h : History) {t t' : Date} (htt : t.num ≤ t'.num)
    (hoff : h.onRecord t = false) : h.onRecord t' = false := by
  unfold onRecord at *
  cases hf : by_ h.noticeFiledOn t <;> cases hs : by_ h.noticeServedOn t <;>
    cases h3 : by_ h.rule42_3OrderServedOn t <;> cases h4 : by_ h.rule42_4OrderServedOn t <;>
    cases hr : by_ h.retainerDeterminedOn t <;>
    simp_all [by_mono htt]

/-- With nothing done, the former solicitor remains on the record however
long ago the client withdrew instructions: documents may still be served on
them (r 42.1). -/
theorem nothing_done_remains (h : History) (hf : h.noticeFiledOn = none)
    (h3 : h.rule42_3OrderServedOn = none) (h4 : h.rule42_4OrderServedOn = none)
    (hr : h.retainerDeterminedOn = none) (t : Date) : h.onRecord t = true := by
  simp [onRecord, by_, hf, h3, h4, hr]

end History

/-- Notice filed Monday 3 March 2025 but not served until Monday 10 March:
the old solicitor remains on the record on 7 March and is off it on 10
March. -/
def exampleHistory : History :=
  ⟨true, some (ofYMD 2025 3 3), some (ofYMD 2025 3 10), none, none, none⟩

example : exampleHistory.onRecord (ofYMD 2025 3 7) = true := by decide
example : exampleHistory.onRecord (ofYMD 2025 3 10) = false := by decide

/-! ## r 42.2(6): what ends the legal aid determination -/

/-- How a determination that a person qualifies for civil legal services
can come to an end, as the two texts of the r 42.2(6) lead-in describe it. -/
inductive DeterminationEnds
  | withdrawn
  | revoked
  deriving DecidableEq, Repr

/-- [QA r42-2-6] r 42.2(6) lead-in as amended by S.I. 2025/106 r 8(a)(i):
the determination "is withdrawn". -/
def amendedTriggers : DeterminationEnds → Bool
  | .withdrawn => true
  | .revoked => false

/-- [QA r42-2-6] r 42.2(6) lead-in as legislation.gov.uk prints it: the
determination "is provided is revoked or withdrawn". -/
def printedTriggers : DeterminationEnds → Bool
  | .withdrawn => true
  | .revoked => true

/-- [QA r42-2-6] The printed words and the amended words differ on a
revocation: only the printed text carries over "revoked" from the
pre-2025 lead-in. -/
theorem printed_lead_in_differs :
    printedTriggers .revoked = true ∧ amendedTriggers .revoked = false := ⟨rfl, rfl⟩

/-! ## r 42.2(6)(b): legally aided party who wishes to continue -/

/-- r 42.2(6)(b): how the party continues after the solicitor ceases to act. -/
inductive ContinueAs
  /-- (b)(i) appoints a solicitor: r 42.2(2) applies as if the party had
  previously conducted the claim in person. -/
  | appointSolicitor
  /-- (b)(ii) acts in person: must give an address for service. -/
  | inPerson
  deriving DecidableEq, Repr

/-- The r 42.2(1) change that r 42.2(6)(b)(i) deems to occur. -/
def ContinueAs.deemedChange : ContinueAs → Option Change
  | .appointSolicitor => some (.appointsSolicitor false)
  | .inPerson => none

/-- r 42.2(6)(b)(i): after the legal aid solicitor's retainer ends, a party
appointing a new solicitor need not serve the former one. -/
theorem legal_aid_new_solicitor_no_service_on_former :
    (ContinueAs.appointSolicitor.deemedChange.map Change.serveFormerSolicitor) = some false :=
  rfl

/-- r 42.2(6)(b)(ii): a party acting in person must give an address for
service (rr 6.23, 6.24). -/
def ContinueAs.mustGiveAddress : ContinueAs → Bool
  | .inPerson => true
  | .appointSolicitor => false

/-! ## r 42.3: order that a solicitor has ceased to act -/

/-- Who serves an order under r 42.3 or 42.4. -/
inductive Server
  | court
  | party
  | solicitor
  deriving DecidableEq, Repr

/-- A solicitor's application under r 42.3(1). -/
structure SolicitorApplication where
  /-- (2)(a) notice given to the party for whom the solicitor is acting. -/
  noticeToClient : Bool
  /-- (2)(a) the court directed that notice need not be given. -/
  courtDispensedWithNotice : Bool
  /-- (2)(b) supported by evidence. -/
  supportedByEvidence : Bool
  deriving Repr, DecidableEq

/-- r 42.3(2): the application is properly made. -/
def SolicitorApplication.properlyMade (a : SolicitorApplication) : Bool :=
  (a.noticeToClient || a.courtDispensedWithNotice) && a.supportedByEvidence

/-- Service of an order under r 42.3 or r 42.4.

[QA r42-4-3] r 42.4(3) opens "Where the court makes an order made under this
rule—", with a surplus "made". The model reads it as "makes an order under
this rule". -/
structure OrderService where
  servedOnEveryParty : Bool
  servedBy : Server
  certificateOfServiceFiled : Bool
  deriving Repr, DecidableEq

/-- r 42.3(3), r 42.4(3): the order is served on every party (r 42.4:
every *other* party; the field records whichever applies) and, if a party
or the solicitor served it, a certificate of service is filed.

r 42.3(3)(b) names service "by a party or the solicitor"; r 42.4(3)(b)
names only service "by a party". Modelling choice: one predicate serves
both rules, so under r 42.4 a `servedBy` value of `.solicitor` is treated
like service by a party. -/
def OrderService.complies (s : OrderService) : Bool :=
  s.servedOnEveryParty && (s.servedBy == .court || s.certificateOfServiceFiled)

/-- No certificate of service is needed when the court serves. -/
theorem court_service_no_certificate (s : OrderService) (h1 : s.servedOnEveryParty = true)
    (h2 : s.servedBy = .court) : s.complies = true := by
  simp [OrderService.complies, h1, h2]

/-- A solicitor who serves the order but files no certificate has not
complied with r 42.3(3)(b). -/
theorem solicitor_must_certify (s : OrderService) (h2 : s.servedBy = .solicitor)
    (h3 : s.certificateOfServiceFiled = false) : s.complies = false := by
  simp [OrderService.complies, h2, h3]

/-! ## r 42.4: removal on another party's application -/

/-- What has become of the solicitor (r 42.4(1)(a)). -/
structure SolicitorStatus where
  /-- (a)(i) has died. -/
  died : Bool
  /-- (a)(ii) has become bankrupt. -/
  bankrupt : Bool
  /-- (a)(iii) [QA r42-4-1-a-iii] the rule prints "has ceased to practice;
  or"; the verb is "practise". The model reads it as ceasing to practise. -/
  ceasedToPractise : Bool
  /-- (a)(iv) cannot be found. -/
  cannotBeFound : Bool
  deriving Repr, DecidableEq

def SolicitorStatus.ceased (s : SolicitorStatus) : Bool :=
  s.died || s.bankrupt || s.ceasedToPractise || s.cannotBeFound

/-- An application by another party under r 42.4(1). -/
structure RemovalApplication where
  status : SolicitorStatus
  /-- (1)(b) the party has given notice of change or of intention to act in
  person under r 42.2(2). -/
  partyGaveNotice : Bool
  /-- The applicant is another party (not the party whose solicitor it is). -/
  byAnotherParty : Bool
  /-- (2) notice of the application to the party whose solicitor it is. -/
  noticeToParty : Bool
  /-- (2) the court directed otherwise. -/
  courtDispensedWithNotice : Bool
  deriving Repr, DecidableEq

/-- **r 42.4(1), (2)**: when another party may obtain an order declaring the
solicitor has ceased to act. -/
abbrev RemovalApplication.mayApply (a : RemovalApplication) : Prop :=
  a.byAnotherParty = true ∧ a.status.ceased = true ∧ a.partyGaveNotice = false
    ∧ (a.noticeToParty = true ∨ a.courtDispensedWithNotice = true)

/-- r 42.4(1)(b): once the party has given notice under r 42.2(2) there is no
room for a r 42.4 application. -/
theorem no_removal_after_notice (a : RemovalApplication) (h : a.partyGaveNotice = true) :
    ¬ a.mayApply := by
  rintro ⟨-, -, h', -⟩
  simp_all

/-- r 42.4(1)(a): a solicitor who is alive, solvent, practising and
contactable cannot be removed on another party's application; the remedy
is the solicitor's own application under r 42.3. -/
theorem active_solicitor_not_removable (a : RemovalApplication) (h : a.status.ceased = false) :
    ¬ a.mayApply := by
  rintro ⟨-, h', -⟩
  simp_all

example : (RemovalApplication.mk ⟨false, false, false, true⟩ false true true false).mayApply := by
  decide

end Part42
end CPR
