import CPR.Part54.Main
import CPR.Part07.Rest

/-!
# Practice Direction 54C: Administrative Court (Venue)

Supplements CPR Part 54.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part54/pd_part54d>,
page "Updated: Thursday, 27 May 2021", as served on 18 December 2026. The
page's own heading is "PRACTICE DIRECTION 54C – ADMINISTRATIVE COURT
(VENUE)"; the address ends "pd_part54d", and the number in the heading is
used here. Practice directions are not published on legislation.gov.uk, so
the justice.gov.uk page is the only published text. The rules it refers to
are read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para | Subject                                                          | Status |
|------|------------------------------------------------------------------|--------|
| 1.1  | Scope and purpose                                                | structural |
| 1.2  | Administrative Court offices and the areas they serve            | formalised |
| 1.3  | Claims against Welsh public bodies (r 7.1A)                      | formalised (linked to r 7.1A) |
| 2.1  | Where proceedings are started                                    | formalised |
| 2.2  | Excepted classes filed outside London are transferred to London  | formalised |
| 2.3  | Transfer between offices is a judicial act                       | formalised |
| 2.4  | Where cases are determined                                       | formalised |
| 2.5  | Matters relevant to the region with the closest connection       | formalised (as a list of factors) |
| 2.6  | Reassignment on giving r 54.10 directions                        | formalised |
| 3.1  | The excepted classes of claim                                    | formalised |

Counts: 9 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The rules cited (rr 7.1A and 54.10, Parts 76, 77 and 79, RSC Order 115) are
read from legislation.gov.uk, up to date to 14 December 2026. Part 76 has
not been revoked, although the Prevention of Terrorism Act 2005 under which
control orders were made was repealed in 2011; para 3.1(1)(a) therefore
still names a class the rules provide for. Points in the text and the page:

* [QA pd54c-para3-1] Para 3.1(7) names "proceedings under Part 77, Section I
  (serious crime protection orders)". Section 1 of Part 77 concerns serious
  crime prevention orders under the Serious Crime Act 2007; there is no
  "serious crime protection order" (`ExceptedClass.part77SectionI`).
* [QA pd54c-para2-5] In para 2.5 the items (a) and (b) have no closing
  semicolon, and item (i) reads "the region in which the legal
  representative of the parties are based", with a singular noun and a
  plural verb (`VenueFactor`).
* [QA pd54c-page] The page is published at an address ending "pd_part54d",
  and above the line "This Practice Direction supplements Part 54" it shows
  a link whose text is "pd_part54c", which points to the page carrying
  Practice Direction 54B.
* [QA r30-6-pd54d] The note to r 30.6 reads, on legislation.gov.uk and on
  justice.gov.uk, "(Practice Direction 54D contains provisions about where
  hearings may be held in proceedings in the Administrative Court.)". Those
  provisions are in this practice direction, PD 54C (`officeFor`,
  `hearingRegion`). PD 54D is about Planning Court claims.
* [QA pd54a-westlaw-links] Eight references on the page ("rule 54.10" in
  para 2.6, and "Part 76", "Part 79", "RSC Order 115", the "Proceeds of
  Crime Act 2002" and the "Extradition Act 2003" in para 3.1) are links to
  addresses at uk.westlaw.com, and not to the rule on justice.gov.uk or the
  Act on legislation.gov.uk.

The contents table lists the three headings ("Scope and purpose", "Venue –
general provisions", "Excepted classes of claim") without paragraph numbers.
That matches the body.
-/

namespace CPR
namespace PD54C

/-! ## Para 1.2: offices and regions -/

/-- Para 1.2(1): the Administrative Court offices. -/
inductive Office
  /-- The central office at the Royal Courts of Justice in London. -/
  | london
  | birmingham
  | cardiff
  | leeds
  | manchester
  deriving DecidableEq, Repr

/-- Para 1.2(1): the areas from which claims are administered. -/
inductive Area
  | midlandsCircuit
  | wales
  | westernCircuit
  | northEasternCircuit
  | northernCircuit
  /-- Any other area (London and the South Eastern Circuit). -/
  | elsewhere
  deriving DecidableEq, Repr

/-- Para 1.2(1): the office that administers claims from each area, and at
which they should be filed.

Modelling choice: para 1.2 names four regional offices; claims from any
other area are taken to be administered in London. -/
def officeFor : Area → Office
  | .midlandsCircuit => .birmingham
  | .wales => .cardiff
  | .westernCircuit => .cardiff
  | .northEasternCircuit => .leeds
  | .northernCircuit => .manchester
  | .elsewhere => .london

theorem western_circuit_in_cardiff : officeFor .westernCircuit = .cardiff := rfl

/-! ## Para 3.1: excepted classes -/

/-- Para 3.1: the excepted classes of claim. -/
inductive ExceptedClass
  /-- (1) proceedings to which Part 76 or Part 79 applies, including
  (a) control orders, (b) financial restrictions proceedings, (c) terrorism
  and (d) proceedings with a special advocate. -/
  | part76Or79OrTerrorism
  /-- (2) proceedings to which RSC Order 115 applies. -/
  | rscOrder115
  /-- (3) proceedings under the Proceeds of Crime Act 2002. -/
  | proceedsOfCrime
  /-- (4) appeals under the Extradition Act 2003. -/
  | extradition
  /-- (5) proceedings that must be heard by a Divisional Court. -/
  | divisionalCourt
  /-- (6) proceedings about the discipline of solicitors. -/
  | solicitorsDiscipline
  /-- (7) proceedings under Part 77, Section I.

  [QA pd54c-para3-1] The page describes these as "serious crime protection
  orders"; Section 1 of Part 77 deals with serious crime prevention orders. -/
  | part77SectionI
  deriving DecidableEq, Repr

/-! ## Paras 2.1–2.4: where proceedings start and are determined -/

/-- The facts about a claim that decide its venue. -/
structure Claim where
  /-- The claim is within an excepted class (para 3.1), if any. -/
  excepted : Option ExceptedClass
  /-- The area with which the claim is most closely connected (para 2.1). -/
  closestArea : Area
  /-- The office at which the claim form was filed. -/
  filedAt : Office
  deriving DecidableEq, Repr

/-- Paras 2.1–2.2: the office at which the claim should be started: London
for an excepted class, otherwise the office for the region with which the
claim is most closely connected. -/
def Claim.properOffice (c : Claim) : Office :=
  if c.excepted.isSome then .london else officeFor c.closestArea

/-- Para 2.2: an excepted-class claim filed outside London is transferred to
London. -/
def Claim.mustTransferToLondon (c : Claim) : Bool :=
  c.excepted.isSome && c.filedAt != .london

theorem excepted_always_london (c : Claim) (h : c.excepted.isSome = true) :
    c.properOffice = .london := by
  simp [Claim.properOffice, h]

theorem excepted_in_leeds_transferred (k : ExceptedClass) (a : Area) :
    Claim.mustTransferToLondon ⟨some k, a, .leeds⟩ = true := rfl

/-- Para 2.3: who may set a transfer between offices in motion, and that it
is a judicial act. -/
structure OfficeTransfer where
  /-- On a party's application, or of the court's own initiative. -/
  onApplicationOrOwnInitiative : Bool
  /-- Made by a judge (a "judicial act"). -/
  byJudge : Bool
  deriving DecidableEq, Repr

def OfficeTransfer.valid (t : OfficeTransfer) : Bool := t.onApplicationOrOwnInitiative && t.byJudge

theorem staff_cannot_transfer : OfficeTransfer.valid ⟨true, false⟩ = false := rfl

/-- Para 2.4: the court at which a case assigned to an office is determined:
the Royal Courts of Justice for London, and for other offices a court chosen
by the Presiding Judges of the circuit or their delegates. -/
inductive HearingCourt
  | royalCourtsOfJustice
  | chosenByPresidingJudges
  deriving DecidableEq, Repr

def hearingCourt : Office → HearingCourt
  | .london => .royalCourtsOfJustice
  | _ => .chosenByPresidingJudges

/-! ## Para 1.3 with r 7.1A: Welsh public bodies -/

/-- A claim against a Welsh public body in an excepted class goes to London
under paras 2.1–2.2. That is consistent with r 7.1A, which yields where a
practice direction requires otherwise: when the practice direction applies,
the r 7.1A duty to issue in Wales does not arise. -/
theorem excepted_welsh_claim (c : Claim) (w : Part07.WelshClaim)
    (hpd : w.otherwiseRequired = c.excepted.isSome) (h : c.excepted.isSome = true) :
    c.properOffice = .london ∧ ¬ w.mustBeInWales := by
  refine ⟨excepted_always_london c h, ?_⟩
  rintro ⟨-, -, h3⟩; rw [hpd, h] at h3; cases h3

/-- A claim challenging a Welsh public body's decision, not in an excepted
class and most closely connected with Wales, is started in Cardiff under
para 2.1, which is in Wales as r 7.1A requires. -/
theorem welsh_claim_cardiff (c : Claim) (w : Part07.WelshClaim)
    (h : c.excepted = none) (ha : c.closestArea = .wales) (_hw : w.mustBeInWales) :
    c.properOffice = .cardiff := by
  simp [Claim.properOffice, h, ha, officeFor]

/-! ## Paras 2.5–2.6: the region with the closest connection -/

/-- Para 2.5: the matters the court may consider, beyond subject matter and
where the claimant lives and the defendant is based.

[QA pd54c-para2-5] Item (i) reads "the legal representative of the parties
are based". -/
inductive VenueFactor
  /-- (a) a party's reasons for preferring a venue. -/
  | partyPreference
  /-- (b) ease and cost of travel. -/
  | travel
  /-- (c) other means of attending, such as video. -/
  | remoteAttendance
  /-- (d) public interest in a local hearing. -/
  | localPublicInterest
  /-- (e) the time within which the case should be decided. -/
  | timing
  /-- (f) volume of claims and capacity of the issuing court. -/
  | workload
  /-- (g) similarity to another outstanding claim. -/
  | relatedClaim
  /-- (h) devolution issues (London or Cardiff). -/
  | devolution
  /-- (i) where the legal representatives are based. -/
  | representatives
  /-- Any other relevant circumstance ("any/all other relevant
  circumstances"). -/
  | other
  deriving DecidableEq, Repr

/-- Para 2.6: the region where the claim is heard: the region the court
directs on giving r 54.10 directions, or else the region where permission was
decided. -/
def hearingRegion (permissionRegion : Area) (directedRegion : Option Area) : Area :=
  directedRegion.getD permissionRegion

theorem no_direction_same_region (a : Area) : hearingRegion a none = a := rfl

theorem direction_prevails (a b : Area) : hearingRegion a (some b) = b := rfl

end PD54C
end CPR
