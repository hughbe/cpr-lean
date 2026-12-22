import CPR.Part02.Time
import CPR.Part03.Main
import CPR.Part38.Main
import CPR.Part36.Acceptance

/-!
# CPR Part 44: rr 44.9–44.12 (deemed and silent orders, misconduct, set-off) and Section III (r 44.18)

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/44>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-44-general-rules-about-costs>
(page footer "Updated: Sunday, 1 October 2023"). The rule-status table for
the whole Part is in `CPR/Part44/Main.lean`, which this file imports
through `CPR.Part36.Acceptance`.

| Rule | Status here |
|---|---|
| r 44.9 | formalised: the list of rights, (2) pre-action Part 36 exclusion, standard basis, the Part 27 or Part 45 proviso, (3) pro bono, (4) interest start; links to `Part03.FeeRule`, `Part36.Case.acceptanceCosts` (r 36.13) and `Part38.CostsCase` |
| r 44.10 | formalised: (1)–(2) effect of a silent order, (4) appeal, (5) transfer; (3) structural |
| r 44.11 | formalised: when the power arises, the orders available, (3) 7-day notice |
| r 44.12 | formalised: set-off balance preserves the net position; (1)(b) alternative |
| r 44.18 | formalised: (1) a DBA does not affect the order; (2) recoverable costs capped at the DBA sum |

Money is in **pence** (`Nat`).

For r 44.9(1)(b) this file imports `CPR.Part36.Acceptance`: whether a right
to costs arises under r 36.13(1) or (2) is read from
`Part36.Case.acceptanceCosts`. Whether Part 27 or Part 45 "would otherwise
apply" to the claim (the r 44.9(1) proviso) is an input (`part27or45`): it
turns on the track and on the scope of the Sections of Part 45, not on
anything in rr 44.9–44.12.

## Source check

The model follows the legislation.gov.uk text of rr 44.9–44.12 and 44.18
(<https://www.legislation.gov.uk/uksi/1998/3132/part/44>, current to
14 December 2026). The r 44.9(1) proviso ("save that where the claim is
one to which the provisions of Part 27 or Part 45 would otherwise apply ...")
was inserted by S.I. 2024/839 r 10(2), in force 1 October 2024, and is
modelled. justice.gov.uk prints the same text of these rules, except that
its r 44.12(1)(b) has no closing full stop [QA b3-part44].

## Points in the official text

* [QA r44-9-2] r 44.9(2) reads "Paragraph 1(b) does not apply where a
  Part 36 offer is accepted before the commencement of proceedings." The
  provision meant is paragraph (1)(b) of r 44.9 (see `RightToCosts.deemed`).
* [QA r44-12-1] r 44.12 consists of one paragraph, numbered "(1)"; there is
  no paragraph (2) (see `setOff`).
-/

namespace CPR
namespace Part44

open Date Part02

/-! ## r 44.9: cases where costs orders are deemed to have been made -/

/-- The rules listed in r 44.9(1) under which a right to costs may arise. -/
inductive RightSource
  /-- (a) r 3.7: claim struck out for non-payment of the hearing or JR fee. -/
  | r3_7
  /-- (a) r 3.7A1: claim struck out for non-payment of the trial fee. -/
  | r3_7A1
  /-- (a1) r 3.7B: dishonoured cheque. -/
  | r3_7B
  /-- (b) r 36.13(1): Part 36 offer accepted within the relevant period. -/
  | r36_13_1
  /-- (b) r 36.13(2): defendant's part-claim offer accepted, balance
  abandoned. -/
  | r36_13_2
  /-- (c) r 38.6: claimant discontinues. -/
  | r38_6
  deriving DecidableEq, Repr

def RightSource.isPart36 : RightSource → Bool
  | .r36_13_1 | .r36_13_2 => true
  | _ => false

/-- A right to costs arising under a rule listed in r 44.9(1). -/
structure RightToCosts where
  source : RightSource
  /-- The date of the event giving rise to the entitlement (r 44.9(4)). -/
  eventOn : Date
  /-- r 44.9(2): the Part 36 offer was accepted before proceedings began. -/
  beforeProceedings : Bool
  /-- r 44.9(1) proviso: Part 27 (small claims) or Part 45 (fixed costs)
  would otherwise apply to the claim. -/
  part27or45 : Bool
  /-- r 44.9(3): the receiving party has pro bono representation. -/
  proBono : Bool
  deriving DecidableEq, Repr

/-- How the deemed costs are determined. -/
inductive DeemedAssessment
  | standardBasis
  /-- In accordance with Part 27 or Part 45. -/
  | perPart27or45
  deriving DecidableEq, Repr

/-- The deemed order (r 44.9(1), (3)–(4)). -/
structure DeemedOrder where
  assessment : DeemedAssessment
  /-- r 44.9(4): Judgments Act 1838 s 17 / County Courts Act 1984 s 74
  interest runs from the date of the event. -/
  interestFrom : Date
  /-- r 44.9(3): the party may apply for an order under s 194(3) of the
  Legal Services Act 2007. -/
  mayApplyS194 : Bool
  deriving DecidableEq, Repr

/-- r 44.9: the deemed costs order, if any.

[QA r44-9-2] r 44.9(2) refers to "Paragraph 1(b)"; the model reads it as
r 44.9(1)(b), the Part 36 head, which is the only "(b)" the paragraph can
mean. -/
def RightToCosts.deemed (r : RightToCosts) : Option DeemedOrder :=
  if r.source.isPart36 && r.beforeProceedings then none
  else some ⟨if r.part27or45 then .perPart27or45 else .standardBasis, r.eventOn, r.proBono⟩

/-- **r 44.9(2)**: no deemed order where a Part 36 offer is accepted before
proceedings begin. -/
theorem RightToCosts.preAction_part36 (r : RightToCosts) (h : r.source.isPart36 = true)
    (hb : r.beforeProceedings = true) : r.deemed = none := by
  simp [RightToCosts.deemed, h, hb]

/-- **r 44.9(1), (4)**: otherwise a deemed order on the standard basis, with
interest from the event, unless Part 27 or 45 governs. -/
theorem RightToCosts.deemed_standard (r : RightToCosts)
    (h : r.source.isPart36 = false ∨ r.beforeProceedings = false) (hp : r.part27or45 = false) :
    r.deemed = some ⟨.standardBasis, r.eventOn, r.proBono⟩ := by
  rcases h with h | h <;> simp [RightToCosts.deemed, h, hp]

/-! ### Part 36 acceptances (r 36.13(1)–(2))

`Part36.Case.acceptanceCosts` models r 36.13. A right to costs "under rule
36.13(1) or (2)" (r 44.9(1)(b)) arises where r 36.13 itself fixes the
claimant's entitlement on acceptance within the relevant period: under (1)
for an offer on the whole claim, under (2) for a defendant's offer on part of
the claim accepted with the balance abandoned. Where r 36.13(4) leaves costs
to agreement or to the court, and where r 36.13(5) requires the court to make
an order, there is no right under (1) or (2) and so no deemed order. -/

/-- An acceptance of a Part 36 offer, with the facts r 44.9 adds to those of
Part 36. -/
structure Part36Acceptance where
  /-- r 36.1: the facts deciding which Section of Part 36 governs the offer. -/
  regime : Part36.Regime
  /-- The case in which the offer was made (trial date, judgment). -/
  case_ : Part36.Case
  offer : Part36.Offer
  /-- The acceptance; `acceptance.on` is the day notice of acceptance was
  served on the offeror. -/
  acceptance : Part36.Acceptance
  /-- r 44.9(2): the offer was accepted before proceedings were started. -/
  beforeProceedings : Bool

/-- The date of acceptance, the event giving rise to the right (r 44.9(4)). -/
def Part36Acceptance.acceptedOn (a : Part36Acceptance) : Date := a.acceptance.on

/-- r 36.13(1)–(2): the r 36.13 right to costs arising on acceptance, if any.

Modelling choice: r 36.13 is in Section I of Part 36. Where Section II
applies the right arises under r 36.23, not r 36.13 (r 36.13(1) is "subject
to rule 36.23"), and where Section III applies Section I does not apply at
all (r 36.25(1)); in both cases there is no right within r 44.9(1)(b). -/
def Part36Acceptance.right (a : Part36Acceptance) : Option RightSource :=
  if a.regime.section ≠ .general then none
  else match a.case_.acceptanceCosts a.offer a.acceptance with
    | .partOnly _ _ => some .r36_13_2
    | .entitled _ => if a.case_.within a.offer a.acceptance.on then some .r36_13_1 else none
    | _ => none

/-- The r 44.9 deemed order arising from an acceptance. -/
def Part36Acceptance.deemed (a : Part36Acceptance) (part27or45 proBono : Bool) :
    Option DeemedOrder :=
  a.right.bind fun s => (RightToCosts.deemed ⟨s, a.acceptedOn, a.beforeProceedings, part27or45, proBono⟩)

/-- **r 44.9(1)(b) with r 36.13(1)**: acceptance of a Section I offer on the
whole claim, made at least 21 days before trial and accepted within the
relevant period after proceedings have started, deems a costs order in the
claimant's favour on the standard basis (where neither Part 27 nor Part 45
governs), carrying interest from the date of acceptance. -/
theorem part36_acceptance_deems_order (a : Part36Acceptance)
    (hs : a.regime.section = .general) (ht : a.case_.shortOfTrial a.offer.made = false)
    (hwc : a.offer.scope = .whole) (hw : a.case_.within a.offer a.acceptance.on = true)
    (hb : a.beforeProceedings = false) :
    a.deemed false false = some ⟨.standardBasis, a.acceptedOn, false⟩ := by
  simp [Part36Acceptance.deemed, Part36Acceptance.right, Part36.Case.acceptanceCosts, hs, ht,
    hwc, hw, RightToCosts.deemed, hb]

/-- **r 44.9(1)(b) with r 36.13(2)**: a defendant's offer on part of the
claim, accepted within the relevant period with the balance abandoned, gives
a right under r 36.13(2). -/
theorem part36_part_offer_right (a : Part36Acceptance)
    (hs : a.regime.section = .general) (ht : a.case_.shortOfTrial a.offer.made = false)
    (hd : a.offer.offeror = .defendant) (hwc : a.offer.scope ≠ .whole)
    (hw : a.case_.within a.offer a.acceptance.on = true) (hab : a.acceptance.abandonsBalance = true) :
    a.right = some .r36_13_2 := by
  simp [Part36Acceptance.right, Part36.Case.acceptanceCosts, hs, ht, hd, hwc, hw, hab]

/-- **r 44.9(2)**: a pre-action acceptance deems no order. -/
theorem part36_preaction_no_order (a : Part36Acceptance) (hb : a.beforeProceedings = true)
    (x y : Bool) : a.deemed x y = none := by
  unfold Part36Acceptance.deemed
  cases h : a.right with
  | none => rfl
  | some s =>
    have hs : s.isPart36 = true := by
      unfold Part36Acceptance.right at h
      split at h
      · cases h
      · split at h
        · cases h; rfl
        · split at h
          · cases h; rfl
          · cases h
        · cases h
    simp [RightToCosts.deemed, hs, hb]

/-- **r 36.13(4)(b)**: a late acceptance gives no deemed order (the court
determines costs, absent agreement, or makes the r 36.13(5) order). -/
theorem part36_late_no_order (a : Part36Acceptance)
    (h : a.case_.within a.offer a.acceptance.on = false) (x y : Bool) : a.deemed x y = none := by
  have : a.right = none := by
    unfold Part36Acceptance.right Part36.Case.acceptanceCosts
    split
    · rfl
    · cases hs : a.case_.shortOfTrial a.offer.made <;>
        cases ha : a.acceptance.costsAgreed <;> cases hu : a.acceptance.unjust <;>
        by_cases hsc : a.offer.scope = .whole <;> simp_all
  simp [Part36Acceptance.deemed, this]

/-- Dated example: a whole-claim offer served on Tuesday 11 February 2025 with
a 21-day relevant period, no trial date fixed, accepted by notice served on
Tuesday 4 March 2025 (the last day of the period); interest on the deemed
costs runs from 4 March 2025. -/
def exampleOffer : Part36.Offer :=
  { offeror := .defendant, inWriting := true, statesPart36 := true, period := some 21,
    scope := .whole, statesScope := true, statesCounterclaim := true,
    made := Date.ofYMD 2025 2 11, sum := some 1000000 }

def exampleAcceptance : Part36Acceptance :=
  ⟨⟨false, false⟩, ⟨Calendar.englandWales, none, none⟩, exampleOffer,
    { on := Date.ofYMD 2025 3 4 }, false⟩

example : exampleAcceptance.deemed false false
    = some ⟨.standardBasis, Date.ofYMD 2025 3 4, false⟩ := by decide

/-- Accepted a day later, on Wednesday 5 March 2025, the acceptance is late
and no order is deemed. -/
example : { exampleAcceptance with acceptance := { on := Date.ofYMD 2025 3 5 } }.deemed false false
    = none := by decide

/-! ### Links to Parts 3 and 38 -/

/-- r 44.9(1)(a)–(a1): which fee-sanction rules carry a right to costs. -/
def ofFeeRule : Part03.FeeRule → Option RightSource
  | .r37 => some .r3_7
  | .r37A1 => some .r3_7A1
  | .r37B _ => some .r3_7B
  | .r37A | .r37AA => none

/-- The rules listed in r 44.9(1)(a)–(a1) are exactly the fee rules that
Part 3 says carry a costs consequence (rr 3.7A and 3.7AA have none). -/
theorem ofFeeRule_isSome_iff (r : Part03.FeeRule) :
    (ofFeeRule r).isSome = r.costsConsequence := by
  cases r <;> rfl

/-- r 44.9(1)(c): a r 38.6 liability on discontinuance carries a deemed
order. -/
def ofDiscontinuance (c : Part38.CostsCase) : Option RightSource :=
  c.liability.map fun _ => .r38_6

/-- **r 38.6(3) with r 44.9(1)(c)**: discontinuing a small claims track claim
gives no r 38.6 right and hence no deemed order. -/
theorem discontinuance_small_claims (c : Part38.CostsCase)
    (h : c.allocatedTrack = some .smallClaims) : ofDiscontinuance c = none := by
  simp [ofDiscontinuance, Part38.CostsCase.small_claims_excluded c h]

/-- **r 44.9(1)(c)**: off the small claims track, every discontinuance
yields a deemed costs order. -/
theorem discontinuance_deems (c : Part38.CostsCase) (h : c.allocatedTrack ≠ some .smallClaims) :
    ofDiscontinuance c = some .r38_6 := by
  unfold ofDiscontinuance Part38.CostsCase.liability
  simp only [h, ite_false]
  split <;> rfl

/-! ## r 44.10: where the court makes no order for costs -/

/-- The kind of order that does not mention costs. -/
inductive SilentOrderKind
  /-- (2)(a). -/
  | permissionToAppeal
  /-- (2)(b). -/
  | permissionForJudicialReview
  /-- (2)(c): any other order or direction sought on a without-notice
  application. -/
  | withoutNotice
  | other
  deriving DecidableEq, Repr

inductive SilentEffect
  /-- r 44.10(1)(a): no party is entitled to costs, or to seek a s 194(3)
  order, in relation to the order. -/
  | noEntitlement
  /-- r 44.10(2): deemed order for the applicant's costs in the case
  (variable under (3)). -/
  | applicantsCostsInCase
  deriving DecidableEq, Repr

def SilentOrderKind.effect : SilentOrderKind → SilentEffect
  | .other => .noEntitlement
  | _ => .applicantsCostsInCase

/-- r 44.10(1)(b): the general rule does not affect a trustee's or personal
representative's right to costs out of a fund, or rights under a lease,
mortgage or other security. -/
def fundOrSecurityRightSurvives (rightExists : Bool) (_k : SilentOrderKind) : Bool := rightExists

/-- r 44.10(3): any party affected by a deemed order under (2) may apply at
any time to vary it. -/
abbrev mayApplyToVary (k : SilentOrderKind) (affected : Bool) : Prop :=
  k.effect = .applicantsCostsInCase ∧ affected = true

/-- r 44.10(4): an appeal court may deal with the costs below unless it
dismisses the appeal. -/
abbrev appealCourtMayDealWithCostsBelow (appealDismissed : Bool) : Prop :=
  appealDismissed = false

/-- r 44.10(5): on transfer the receiving court may deal with all the costs,
including those before transfer, subject to any order of the transferring
court. -/
abbrev transfereeMayDealWithAllCosts (transferringCourtOrderedOtherwise : Bool) : Prop :=
  transferringCourtOrderedOtherwise = false

/-- **r 44.10(2)**: an order granting permission to appeal that is silent on
costs carries the applicant's costs in the case. -/
example : SilentOrderKind.permissionToAppeal.effect = .applicantsCostsInCase := rfl

/-! ## r 44.11: misconduct -/

structure Misconduct where
  /-- (1)(a): in connection with a summary or detailed assessment, a party
  or its legal representative failed to comply with a rule, practice
  direction or court order. -/
  assessmentNonCompliance : Bool
  /-- (1)(b): conduct before or during the proceedings or in the assessment
  proceedings was unreasonable or improper. -/
  unreasonableOrImproper : Bool
  deriving DecidableEq, Repr

abbrev Misconduct.powerArises (m : Misconduct) : Prop :=
  m.assessmentNonCompliance = true ∨ m.unreasonableOrImproper = true

/-- r 44.11(2): what the court may order. -/
inductive MisconductOrder
  /-- (a) disallow all or part (pence) of the costs being assessed. -/
  | disallow (pence : Nat)
  /-- (b) the party at fault, or its legal representative, pays the costs
  it caused another party to incur. -/
  | payCausedCosts (byRepresentative : Bool)
  deriving DecidableEq, Repr

abbrev Misconduct.mayOrder (m : Misconduct) (_o : MisconductOrder) : Prop := m.powerArises

/-- r 44.11(3): where a (2) order is made against a legally represented
party who is not present, the legal representative must notify the party in
writing no later than 7 days after receiving notice of the order (the same
duty as r 44.8, formalised as `NotifyCase` in `Main.lean`). -/
abbrev Misconduct.notificationDuty (legallyRepresented partyPresent : Bool) : Prop :=
  legallyRepresented = true ∧ partyPresent = false

/-- r 44.11(3): the notice is in time. -/
abbrev Misconduct.notifiedInTime (cal : Calendar) (repReceivedNotice notified : Date) : Prop :=
  withinDaysAfter cal 7 repReceivedNotice notified

/-! ## r 44.12: set-off -/

/-- The net result of a set-off. -/
inductive Balance
  | receives (pence : Nat)
  | pays (pence : Nat)
  deriving DecidableEq, Repr

def Balance.net : Balance → Int
  | .receives n => n
  | .pays n => -(n : Int)

/-- r 44.12(1)(a): set off the amount a party is liable to pay against the
amount it is entitled to; it pays (or receives) the balance.

[QA r44-12-1] The rule is printed "44.12.—(1) Where a party entitled to
costs ..." and has no paragraph (2). -/
def setOff (entitled liable : Nat) : Balance :=
  if liable ≤ entitled then .receives (entitled - liable) else .pays (liable - entitled)

/-- **r 44.12(1)(a)**: set-off preserves each party's net position. -/
theorem setOff_net (entitled liable : Nat) :
    (setOff entitled liable).net = (entitled : Int) - liable := by
  unfold setOff
  split <;> simp [Balance.net] <;> omega

/-- r 44.12(1)(b): the alternative of delaying the certificate. -/
inductive SetOffChoice
  | setOffBalance
  | delayCertificateUntilPaid
  deriving DecidableEq, Repr

example : setOff 500000 200000 = .receives 300000 := by decide
example : setOff 200000 500000 = .pays 300000 := by decide

/-! ## r 44.18: damages-based agreements (Section III) -/

structure DbaCase where
  /-- The costs as assessed under r 44.3 (pence). -/
  assessed : Nat
  /-- The total payable by the party under the DBA for legal services under
  it (pence). -/
  dbaTotal : Nat
  deriving DecidableEq, Repr

/-- r 44.18(1): entering into a DBA does not affect the making of an order
that would otherwise be made. -/
def orderMade (otherwise : Bool) (_hasDba : Bool) : Bool := otherwise

theorem dba_does_not_affect_order (o : Bool) : orderMade o true = orderMade o false := rfl

/-- r 44.18(2): recoverable costs are the r 44.3 assessment, capped at the
total payable under the DBA. -/
def DbaCase.recoverable (c : DbaCase) : Nat := min c.assessed c.dbaTotal

/-- **r 44.18(2)(b)**: a party with a DBA never recovers by way of costs more
than it owes under the DBA (the indemnity principle). -/
theorem DbaCase.recoverable_le_dba (c : DbaCase) : c.recoverable ≤ c.dbaTotal :=
  Nat.min_le_right _ _

/-- **r 44.18(2)(a)**: nor more than the r 44.3 assessment. -/
theorem DbaCase.recoverable_le_assessed (c : DbaCase) : c.recoverable ≤ c.assessed :=
  Nat.min_le_left _ _

/-- Costs assessed at £30,000 under a DBA payment of 25% of £100,000
damages (£25,000): £25,000 is recoverable. -/
example : (⟨3000000, 2500000⟩ : DbaCase).recoverable = 2500000 := by decide

end Part44
end CPR
