import CPR.Part02.Time

/-!
# CPR Part 30: Transfer

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/30>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part30>
(page "Updated: Thursday, 6 April 2023", although the text on the page
includes later amendments, such as the reference to s 101 of the Digital
Markets, Competition and Consumers Act 2024 in r 30.8(1); the model follows
legislation.gov.uk).

Hearing centres and district registries are not named in the model: `C` is
a type of County Court hearing centres and `R` a type of
High Court district registries.

| Rule | Subject | Status |
|---|---|---|
| r 30.1 | Scope | formalised (the three kinds of transfer; tribunals left to PD 30) |
| r 30.2 | Transfer within the County Court and the High Court | formalised: (1) County Court power on r 30.3 criteria or for assessment / enforcement; (3), (6) where to apply; (4) RCJ and district registries; (5) costs assessment between registries; (7) enactment bar; (8) probate; (2) omitted (S.I. 2014/407) |
| r 30.3 | Criteria for a transfer order | formalised: (1) orders covered, (2)(a)–(h) matters to be considered (as a checklist; the weighing is a discretion), (3) mandatory transfer on national security |
| r 30.4 | Procedure | formalised: (1) notice, (2) previous orders unaffected, (3) possession enforcement to the district registry |
| r 30.5 | Transfer between Divisions and to and from a specialist list | formalised: (1) Divisions, (2)–(3) specialist list judge, (4) consent for transfers between Business and Property Division lists |
| r 30.6 | Power to specify place of hearings | structural |
| r 30.7 | Transfer of control of money in court | formalised (condition for the power) |
| r 30.8 | Transfer of competition law claims | formalised: (1) scope, (2) rr 30.2–30.3 disapplied, (3) mandatory transfer, (4) Commercial Court application and fallback |

Counts (8 rules): formalised 7, partial 0, structural 1 (r 30.6),
omitted/revoked 0 (r 30.2(2) is an omitted paragraph within r 30.2).

## Source check

The legislation.gov.uk text,
<https://www.legislation.gov.uk/uksi/1998/3132/part/30>, is up to date with
all changes in force on or before 14 December 2026 (its "outstanding
changes" box lists only r 77.1A(c) and r 77.2A, S.I. 2026/97, which do not
affect Part 30). Differences from the justice.gov.uk page; the model follows the
legislation.gov.uk text:

* [QA r30-1-r30-3-1-a] r 30.1(1) reads "between the High Court and the County
  Court" (S.I. 2014/407 r 4(a)(iii)); the page has "between the High Court
  and the county courts". The note "(Rule 26.2 provides for automatic
  transfer in certain cases)", omitted on 19.3.2012 by S.I. 2011/3103 r 10,
  is still on the page. (r 26.2, as substituted by S.I. 2023/572, is headed
  "Automatic transfer in the High Court".) In r 30.3(1)(a) the page has "(transfer between the High Court and a county
  court)" for "(transfer between the High Court and the County Court)".
  Docstrings follow legislation.gov.uk.
* [QA r30-2-2-3] r 30.2(2) (orders where proceedings were started in the
  wrong county court: transfer, continue or strike out) was omitted on
  22.4.2014 by S.I. 2014/407 r 15(c)(iii); the page still prints it, and its
  r 30.2(3) still reads "under paragraph (1) or (2)" (the words "or (2)"
  were omitted by r 15(c)(iv)(aa) of the same instrument). Not modelled.
* [QA b3-part30] r 30.3(1)(a): the page has "section 40(2)" for "s.40(2)".
* [QA r30-8-1] r 30.8(1): the page reads "relating to the application of of
  Chapter I or II of Part I of the Competition Act 1998" with a footnote
  marker run into the text; legislation.gov.uk reads "the application of
  Chapter I or II". No difference of substance.
* The S.I. 2026/817 (1.10.2026) wording in rr 30.2(8), 30.5(4) and 30.8
  ("Business and Property Division", Competition List etc.) and the
  S.I. 2025/893 DMCCA 2024 s 101 words in r 30.8(1) are on the page
  and are modelled.

## Points in the official text

The same on both sites unless stated:

* [QA r30-2-1] r 30.2(1) reads "a court may order that proceedings, or any
  part of them ..., may be transferred to another County Court hearing
  centre". S.I. 2014/407 r 15(c)(ii)(bb) substituted "may be" for the words
  that stood before "transferred". Rule 30.2(4) has "order proceedings ...
  to be transferred". See `CCTransfer.mayOrder`.
* [QA part30-contents] The contents table still lists r 30.8 as
  "Certiorari or prohibition", the rule revoked by S.I. 2000/2092 r 14; the
  heading in the body is "Transfer of competition law claims" (r 30.8 as
  substituted by S.I. 2004/1306 r 5, 1 June 2004). Neither instrument, as
  made, amends the table; legislation.gov.uk reproduces the text accurately.
  justice.gov.uk's table has the body heading.
* [QA r30-6-pd54d] The note to r 30.6 reads "(Practice Direction 54D
  contains provisions about where hearings may be held in proceedings in the
  Administrative Court.)". Those provisions are in Practice Direction 54C,
  "Administrative Court (Venue)"; Practice Direction 54D is about Planning
  Court claims (`HearingPlaceOrder`).
-/

namespace CPR
namespace Part30

open Date Part02

/-! ## Courts and venues -/

/-- Where proceedings are: a County Court hearing centre, the Royal Courts of
Justice, or a High Court district registry. -/
inductive Venue (C R : Type)
  | hearingCentre (c : C)
  | rcj
  | districtRegistry (r : R)
  deriving DecidableEq, Repr

namespace Venue

variable {C R : Type}

def isCountyCourt : Venue C R → Bool
  | hearingCentre _ => true
  | _ => false

def isHighCourt (v : Venue C R) : Bool := !v.isCountyCourt

end Venue

/-! ## r 30.1: scope

[QA r30-1-r30-3-1-a] The note to r 30.1 referring to r 26.2 (automatic
transfer) was omitted on 19.3.2012 by S.I. 2011/3103 r 10; justice.gov.uk
still prints it. r 30.1(1) speaks of transfer "between the High Court and the
County Court" (S.I. 2014/407), where justice.gov.uk has "the county
courts". -/

/-- r 30.1(1): the transfers Part 30 deals with. -/
inductive TransferKind
  | withinCountyCourt
  | betweenHighCourtAndCountyCourt
  | withinHighCourt
  deriving DecidableEq, Repr

/-- The kind of a transfer between two venues (`none`: not a transfer). -/
def transferKind {C R : Type} [DecidableEq C] [DecidableEq R] (a b : Venue C R) :
    Option TransferKind :=
  if a = b then none
  else match a.isCountyCourt, b.isCountyCourt with
    | true, true => some .withinCountyCourt
    | false, false => some .withinHighCourt
    | _, _ => some .betweenHighCourtAndCountyCourt

/-- Every movement between two different venues is one of the r 30.1 kinds;
a transfer to or from a tribunal (PD 30) is outside this model. -/
theorem transferKind_isSome {C R : Type} [DecidableEq C] [DecidableEq R] (a b : Venue C R)
    (h : a ≠ b) : (transferKind a b).isSome = true := by
  unfold transferKind
  split
  · contradiction
  · split <;> rfl

/-! ## r 30.2(1), (7): transfer between County Court hearing centres -/

/-- r 30.2(1)(b): the special purposes for which a transfer may be made on
convenience or fairness alone. -/
inductive Purpose
  | general
  /-- (b)(i) detailed assessment of costs. -/
  | detailedAssessment
  /-- (b)(ii) enforcement of a judgment or order. -/
  | enforcement
  deriving DecidableEq, Repr

/-- An application for transfer between County Court hearing centres (of the
whole proceedings or of any part, such as a counterclaim or application). -/
structure CCTransfer (C : Type) where
  fromCentre : C
  toCentre : C
  /-- r 30.2(1)(a): an order is appropriate having regard to the r 30.3
  criteria. -/
  criteriaJustify : Bool
  purpose : Purpose
  /-- r 30.2(1)(b): the assessment or enforcement could be more conveniently
  or fairly taken at the other centre. -/
  moreConvenientOrFair : Bool
  /-- r 30.2(7): an enactment other than the Rules requires the proceedings
  to be started at this centre. -/
  enactmentRequires : Option C

/-- r 30.2(1) with (7): when the County Court has power to transfer.

[QA r30-2-1] The rule says that the court "may order that proceedings ...
may be transferred". The model reads it as a power to order the transfer,
as r 30.2(4) is worded for the High Court.

Modelling choice: r 30.2(7) is read as removing the r 30.2(1) power to send
the proceedings to any centre other than the one the enactment requires. -/
abbrev CCTransfer.mayOrder {C : Type} [DecidableEq C] (t : CCTransfer C) : Prop :=
  (∀ c, t.enactmentRequires = some c → t.toCentre = c) ∧
    (t.criteriaJustify = true ∨ (t.purpose ≠ .general ∧ t.moreConvenientOrFair = true))

instance {C : Type} [DecidableEq C] (t : CCTransfer C) : Decidable t.mayOrder := by
  unfold CCTransfer.mayOrder
  cases h : t.enactmentRequires with
  | none => exact instDecidableAnd (dp := isTrue (by intro c hc; cases hc))
  | some c =>
    exact instDecidableAnd
      (dp := if hc : t.toCentre = c then isTrue (by intro c' hc'; cases hc'; exact hc)
        else isFalse (by intro hall; exact hc (hall c rfl)))

/-- r 30.2(7): where an enactment fixes the centre, no r 30.2(1) transfer
elsewhere is possible, whatever the r 30.3 criteria say. -/
theorem enactment_bars (C : Type) [DecidableEq C] (t : CCTransfer C) (c : C)
    (h : t.enactmentRequires = some c) (hne : t.toCentre ≠ c) : ¬ t.mayOrder := by
  rintro ⟨hall, -⟩; exact hne (hall c h)

/-- Enforcement (or detailed assessment) may be moved for convenience or
fairness alone, without the r 30.3 criteria. -/
theorem enforcement_without_criteria (C : Type) [DecidableEq C] (a b : C) :
    (CCTransfer.mk a b false .enforcement true none).mayOrder :=
  ⟨(by intro c h; cases h), Or.inr ⟨fun h => Purpose.noConfusion h, rfl⟩⟩

/-- Convenience alone is not enough for a general transfer: the r 30.3
criteria must justify it. -/
theorem general_needs_criteria (C : Type) [DecidableEq C] (t : CCTransfer C)
    (hp : t.purpose = .general) (hc : t.criteriaJustify = false) : ¬ t.mayOrder := by
  rintro ⟨-, h | ⟨h, -⟩⟩
  · rw [hc] at h; cases h
  · exact h hp

/-! ## r 30.2(3): where to apply

[QA r30-2-2-3] r 30.2(2) (proceedings started in the wrong county court,
including a power to strike out) was omitted on 22.4.2014 by S.I. 2014/407
r 15(c)(iii), and is not modelled; the words "or (2)" in r 30.2(3) were
omitted by the same instrument, r 15(c)(iv)(aa). justice.gov.uk still prints
both. -/

/-- r 30.2(3) and (6): an application for an order under r 30.2(1) (or, in
a district registry, under r 30.2(4) or (5)) is made to the venue where the
claim is proceeding. -/
def applicationVenue {C R : Type} (proceedingAt : Venue C R) : Venue C R := proceedingAt

/-! ## r 30.2(4)–(6), (8): transfer within the High Court -/

/-- r 30.2(4): the permitted routes for a High Court transfer: from the RCJ to
a district registry, or from a district registry to the RCJ or to another
district registry. -/
def hcRouteOk {C R : Type} [DecidableEq R] : Venue C R → Venue C R → Bool
  | .rcj, .districtRegistry _ => true
  | .districtRegistry _, .rcj => true
  | .districtRegistry r, .districtRegistry r' => decide (r ≠ r')
  | _, _ => false

/-- A High Court transfer under r 30.2(4). -/
structure HCTransfer (C R : Type) where
  fromVenue : Venue C R
  toVenue : Venue C R
  /-- Ordered having regard to the r 30.3 criteria. -/
  criteriaJustify : Bool
  /-- r 30.2(8): the proceedings are probate proceedings. -/
  probate : Bool
  /-- r 30.2(8): the destination is a Property, Trusts and Probate List of
  the Business and Property Division. -/
  toPTPList : Bool

/-- r 30.2(4), (8): when the High Court may transfer. -/
abbrev HCTransfer.mayOrder {C R : Type} [DecidableEq R] (t : HCTransfer C R) : Prop :=
  hcRouteOk t.fromVenue t.toVenue = true ∧ t.criteriaJustify = true ∧
    (t.probate = true → t.toPTPList = true)

/-- r 30.2(8): probate proceedings can go nowhere but a Property, Trusts and
Probate List. -/
theorem probate_only_PTP {C R : Type} [DecidableEq R] (t : HCTransfer C R)
    (hp : t.probate = true) (h : t.mayOrder) : t.toPTPList = true := h.2.2 hp

/-- r 30.2(4) never moves proceedings into the County Court (that needs the
County Courts Act 1984, below). -/
theorem hcRoute_stays_in_HC {C R : Type} [DecidableEq R] (a b : Venue C R)
    (h : hcRouteOk a b = true) : a.isHighCourt = true ∧ b.isHighCourt = true := by
  cases a <;> cases b <;> simp_all [hcRouteOk, Venue.isHighCourt, Venue.isCountyCourt]

/-- r 30.2(5): a district registry may transfer costs assessment proceedings
to another district registry if more convenient or fair. -/
abbrev mayTransferAssessmentBetweenRegistries {R : Type} [DecidableEq R]
    (fromR toR : R) (moreConvenientOrFair : Bool) : Prop :=
  fromR ≠ toR ∧ moreConvenientOrFair = true

/-! ## Transfer between the County Court and the High Court

r 30.3(1)(a) applies the criteria to orders under ss 40(2), 41(1) and 42(2)
of the County Courts Act 1984; the powers themselves are in that Act.

The direction of each section (s 40(2): the High Court orders transfer to the
County Court; s 41(1): the High Court orders transfer to itself; s 42(2): the
County Court orders transfer to the High Court) comes from the Act; the rule
does not restate it. -/
inductive CCAOrder
  | s40_2
  | s41_1
  | s42_2
  deriving DecidableEq, Repr

/-- Whether the order moves proceedings into the High Court. -/
def CCAOrder.toHighCourt : CCAOrder → Bool
  | .s40_2 => false
  | _ => true

/-! ## r 30.3: criteria for a transfer order -/

/-- r 30.3(1): the orders to which the criteria apply. -/
inductive CriteriaOrder
  | cca (o : CCAOrder)
  | r30_2_1
  | r30_2_4
  deriving DecidableEq, Repr

/-- r 30.3(2)(a)–(h): the matters to which the court must have regard. -/
inductive Criterion
  /-- (a) financial value of the claim and amount in dispute, if different. -/
  | value
  /-- (b) whether hearings, including the trial, would be more conveniently or
  fairly held in some other court. -/
  | convenience
  /-- (c) availability of a judge specialising in this type of claim, in
  particular at a suitable regional specialist court. -/
  | specialistJudge
  /-- (d) whether the facts, legal issues, remedies or procedures are simple
  or complex. -/
  | complexity
  /-- (e) importance of the outcome to the public in general. -/
  | publicImportance
  /-- (f) facilities at the court, in particular for (i) disabilities of a
  party or witness, (ii) special measures for witnesses, (iii) security. -/
  | facilities
  /-- (g) whether a declaration of incompatibility under s 4 of the Human
  Rights Act 1998 has arisen or may arise. -/
  | humanRightsDeclaration
  /-- (h) in civil proceedings by or against the Crown (r 66.1(2)), the
  location of the relevant government department or Crown officers and any
  public interest in a trial in London. -/
  | crownLocation
  deriving DecidableEq, Repr

namespace Criterion

def all : List Criterion :=
  [value, convenience, specialistJudge, complexity, publicImportance, facilities,
    humanRightsDeclaration, crownLocation]

theorem mem_all (c : Criterion) : c ∈ all := by cases c <;> decide

theorem all_length : all.length = 8 := rfl

/-- (h) is relevant only in civil proceedings by or against the Crown. -/
def required (crownProceedings : Bool) (c : Criterion) : Bool :=
  c != crownLocation || crownProceedings

end Criterion

/-- r 30.3(2): the court has had regard to every required matter.

The weight given to each matter is a discretion and is not modelled. -/
abbrev criteriaConsidered (crownProceedings : Bool) (considered : List Criterion) : Prop :=
  Criterion.all.all (fun c => !c.required crownProceedings || considered.contains c) = true

/-- Outside Crown proceedings, the court need not consider (h). -/
theorem crown_criterion_optional :
    criteriaConsidered false
      [.value, .convenience, .specialistJudge, .complexity, .publicImportance, .facilities,
        .humanRightsDeclaration] := by decide

/-- In Crown proceedings, ignoring (h) is a failure to apply r 30.3. -/
theorem crown_criterion_required :
    ¬ criteriaConsidered true
      [.value, .convenience, .specialistJudge, .complexity, .publicImportance, .facilities,
        .humanRightsDeclaration] := by decide

/-- r 30.3(3): the County Court must transfer to the High Court where it
considers that there is a real possibility that a party would be required to
disclose material whose disclosure would be damaging to national security. -/
abbrev mustTransferForNationalSecurity {C R : Type} (at_ : Venue C R)
    (realPossibilityDamagingDisclosure : Bool) : Prop :=
  at_.isCountyCourt = true ∧ realPossibilityDamagingDisclosure = true

/-- A transfer decision of the County Court. -/
structure CCDecision where
  /-- The court considers that there is the r 30.3(3) real possibility. -/
  nationalSecurityRisk : Bool
  transferredToHighCourt : Bool

/-- r 30.3(3) leaves no discretion: a County Court that keeps a case it finds
carries a national security disclosure risk is in breach, whatever the
r 30.3(2) factors. -/
abbrev CCDecision.lawful (d : CCDecision) : Prop :=
  d.nationalSecurityRisk = true → d.transferredToHighCourt = true

theorem national_security_forces_transfer (d : CCDecision) (h : d.lawful)
    (hr : d.nationalSecurityRisk = true) : d.transferredToHighCourt = true := h hr

/-! ## r 30.4: procedure -/

/-- r 30.4(1)–(2): the effects of any transfer order. -/
structure TransferEffects where
  /-- (1) notice given to all parties. -/
  allPartiesNotified : Bool
  /-- (2) orders made before the transfer still bind. -/
  priorOrdersStand : Bool := true

/-- r 30.4(3): where the County Court transfers to the High Court proceedings
to enforce a judgment or order for possession of land, and the land is in the
area of a district registry (`landRegistry`), the proceedings go to that
registry unless the court orders otherwise. `none` means r 30.4(3) does not
fix the destination (land outside any district registry's area, absent an
order). -/
def possessionEnforcementVenue {C R : Type} (landRegistry : Option R)
    (orderedOtherwise : Option (Venue C R)) : Option (Venue C R) :=
  match orderedOtherwise with
  | some v => some v
  | none => landRegistry.map .districtRegistry

/-- Absent a contrary order, possession enforcement goes to the district
registry for the land. -/
theorem possession_default {C R : Type} (r : R) :
    possessionEnforcementVenue (C := C) (some r) none = some (.districtRegistry r) := rfl

/-- r 30.4(3): all applications made in the High Court in relation to the
transferred proceedings ("including for any stay or suspension of any writ")
are made in the District Registry for the land, unless the court orders
otherwise.

Modelling choice: where the court orders otherwise, the rule does not say
where the applications go. The model sends them to the venue that the order
names for the transfer. -/
def stayApplicationVenue {C R : Type} (landRegistry : Option R)
    (orderedOtherwise : Option (Venue C R)) : Option (Venue C R) :=
  possessionEnforcementVenue landRegistry orderedOtherwise

theorem stay_application_follows {C R : Type} (r : R) :
    stayApplicationVenue (C := C) (some r) none = some (.districtRegistry r) := rfl

/-! ## r 30.5: Divisions and specialist lists -/

/-- r 30.5(1): the High Court may transfer between its Divisions. -/
abbrev mayTransferBetweenDivisions {C R : Type} (at_ : Venue C R) : Prop :=
  at_.isHighCourt = true

/-- A transfer to or from a specialist list (r 30.5(2)–(4)). -/
structure ListTransfer where
  /-- (2)–(3): ordered by (and applied for to) a judge dealing with the
  specialist list concerned. -/
  byListJudge : Bool
  /-- (4): both lists are lists of the Business and Property Division. -/
  betweenBPDLists : Bool
  /-- (4): consent of the President of the Business and Property Division
  or their nominee. -/
  presidentOrNomineeConsent : Bool

abbrev ListTransfer.valid (t : ListTransfer) : Prop :=
  t.byListJudge = true ∧ (t.betweenBPDLists = true → t.presidentOrNomineeConsent = true)

theorem bpd_needs_consent (t : ListTransfer) (hb : t.betweenBPDLists = true)
    (hc : t.presidentOrNomineeConsent = false) : ¬ t.valid := by
  rintro ⟨-, h⟩; rw [h hb] at hc; cases hc

/-! ## r 30.6: place of hearing (structural) -/

/-- r 30.6: the court may specify the place (e.g. a particular County Court
hearing centre) for a trial or other hearing without transferring the
proceedings: the venue of the proceedings is unchanged. -/
structure HearingPlaceOrder (C R : Type) where
  proceedingsAt : Venue C R
  hearingAt : Venue C R

def HearingPlaceOrder.venueAfter {C R : Type} (o : HearingPlaceOrder C R) : Venue C R :=
  o.proceedingsAt

/-! ## r 30.7: control of money in court -/

/-- r 30.7: the court may transfer control of money held under r 21.11
(money recovered by or on behalf of a child or protected party) to another
court or hearing centre if that would be more convenient. -/
abbrev mayTransferMoneyControl (heldUnderR2111 moreConvenient : Bool) : Prop :=
  heldUnderR2111 = true ∧ moreConvenient = true

/-! ## r 30.8: competition law claims -/

/-- The destinations of r 30.8(3), all of the Business and Property Division
at the Rolls Building. -/
inductive CompetitionVenue
  | competitionList
  | admiraltyCourt
  | commercialCourt
  deriving DecidableEq, Repr

structure CompetitionCase where
  /-- r 30.8(1): a party's statement of case raises an issue relating to the
  application of Chapter I or II of Part I of the Competition Act 1998. -/
  raisesCA98Issue : Bool
  /-- r 30.8(1): a party's statement of case raises an issue relating to a
  claim under s 101 of the Digital Markets, Competition and Consumers Act
  2024. -/
  dmccS101Claim : Bool
  /-- Already in the Competition List, or in the Admiralty or Commercial Court
  at the Rolls Building (outside r 30.8). r 30.8(1) refers to "a Competition
  List of the Business and Property Division", and PD 57AA para 1.1 lists a
  Competition List at each Business and Property Courts district registry
  as well as at the Rolls Building. `competitionList` covers all of them;
  `PD57AA.competitionList_outside_r30_8` in `CPR/PD/PD57AA.lean` states the
  consequence. -/
  alreadyIn : Option CompetitionVenue
  /-- r 30.8(4): the proceedings fall within r 58.1(2) (commercial claims). -/
  within58_1_2 : Bool
  /-- r 30.8(4): outcome of a r 58.4(2) / r 30.5(3) application for transfer
  to the Commercial Court (`none`: no application). -/
  commercialApplication : Option Bool

/-- r 30.8(1): the rule applies. -/
abbrev CompetitionCase.applies (c : CompetitionCase) : Prop :=
  (c.raisesCA98Issue = true ∨ c.dmccS101Claim = true) ∧ c.alreadyIn = none

/-- r 30.8(2): rr 30.2 and 30.3 do not apply, so the r 30.3 criteria are
irrelevant to these transfers. -/
def criteriaApplyToCompetition (c : CompetitionCase) : Bool :=
  !((c.raisesCA98Issue || c.dmccS101Claim) && c.alreadyIn.isNone)

/-- r 30.8(3)–(4): the permitted destinations. If a Commercial Court
application (possible only within r 58.1(2)) is refused, the proceedings must
go to the Competition List; if granted, to the Commercial Court.

Modelling choice: where no application is made, any of the three r 30.8(3)
destinations is permitted. -/
def CompetitionCase.destinations (c : CompetitionCase) : List CompetitionVenue :=
  match c.within58_1_2, c.commercialApplication with
  | true, some false => [.competitionList]
  | true, some true => [.commercialCourt]
  | _, _ => [.competitionList, .admiraltyCourt, .commercialCourt]

/-- Where r 30.8 applies, transfer is mandatory: the proceedings may not stay
where they are (there is always at least one destination, and staying is not
among them). -/
abbrev CompetitionCase.transferLawful (c : CompetitionCase) (to : Option CompetitionVenue) : Prop :=
  c.applies → ∃ v, to = some v ∧ v ∈ c.destinations

theorem competition_must_move (c : CompetitionCase) (h : c.applies) :
    ¬ c.transferLawful none := by
  intro hl; obtain ⟨v, hv, -⟩ := hl h; cases hv

/-- r 30.8(4): a refused Commercial Court application leaves only the
Competition List. -/
theorem refused_goes_to_competition_list (c : CompetitionCase) (h : c.applies)
    (h58 : c.within58_1_2 = true) (href : c.commercialApplication = some false)
    (v : Option CompetitionVenue) (hl : c.transferLawful v) : v = some .competitionList := by
  obtain ⟨w, rfl, hw⟩ := hl h
  simp [CompetitionCase.destinations, h58, href] at hw
  rw [hw]

theorem competition_disapplies_criteria (c : CompetitionCase) (h : c.applies) :
    criteriaApplyToCompetition c = false := by
  obtain ⟨h1, h2⟩ := h
  unfold criteriaApplyToCompetition
  rw [h2]
  rcases h1 with h1 | h1 <;> simp [h1]

end Part30
end CPR
