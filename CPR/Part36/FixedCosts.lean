import CPR.Part36.Consequences

/-!
# CPR Part 36, Sections II and III: fixed-costs claims and Protocol offers

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/36>, compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part36>
(page "Updated: Tuesday, 17 October 2023") on 14 December 2026 (see "Source check" in
`CPR/Part36/Main.lean`). Section II is rr 36.22–36.24 and Section III
rr 36.25–36.31 on both sites (inserted and renumbered by S.I. 2023/572
r 12(10)–(17) and S.I. 2023/788 r 19, from 1 October 2023). The
rule-status table for the whole Part is in `CPR/Part36/Main.lean`.

* Section II (rr 36.22–36.24): Part 36 offers in claims to which Section VI
  (fast track fixed costs), VII (intermediate track fixed costs) or VIII
  (noise-induced hearing loss) of Part 45 applies. The fixed sums come from
  Tables 10–15 of Practice Direction 45 (modelled in `CPR/Part45/` and listed
  in `CPR/PD/PD45.lean`). The model here represents a table abstractly as a stage function (which stage applies on a
  given day) and a costs function (fixed costs for a stage and an amount),
  both monotone.
* Section III (rr 36.25–36.31): Protocol offers in the Stage 3 Procedure
  under the RTA Protocol and the EL/PL Protocol. The r 45.30 and r 45.37
  fixed sums are inputs.

Money is in pence.
-/

namespace CPR
namespace Part36

open Date Calendar Part02

/-! ## r 36.22: scope and definitions -/

/-- r 36.22(2)(b): a defendant's Protocol offer, for rr 36.23–36.24. -/
inductive DefendantProtocolOffer
  /-- (i) a Protocol offer under rr 36.26–36.27. -/
  | underSectionIII (deemedMade : Date)
  /-- (ii) where the claim leaves the Protocol before the Court Proceedings
  Pack Form is sent: the last offer made before the claim left, deemed made
  on the first business day after it left. -/
  | lastOfferBeforeLeaving (leftProtocol : Date)
  deriving DecidableEq, Repr

/-- r 36.22(2)(b)(ii)(bb), (c)(ii): the deemed date of a defendant's Protocol
offer (business days as in r 6.2). -/
def DefendantProtocolOffer.deemedMade (cal : Calendar) : DefendantProtocolOffer → Option Date
  | .underSectionIII d => some d
  | .lastOfferBeforeLeaving l => cal.nextBusinessDayAfter l

/-- A claim leaving the Protocol on Friday 22 March 2024: the last offer is
deemed made on Monday 25 March. -/
example : (DefendantProtocolOffer.lastOfferBeforeLeaving (Date.ofYMD 2024 3 22)).deemedMade
    Calendar.englandWales = some (Date.ofYMD 2024 3 25) := by decide

/-- ... and leaving on Maundy Thursday 28 March 2024, it is deemed made on
Tuesday 2 April (Good Friday, the weekend and Easter Monday intervene). -/
example : (DefendantProtocolOffer.lastOfferBeforeLeaving (Date.ofYMD 2024 3 28)).deemedMade
    Calendar.englandWales = some (Date.ofYMD 2024 4 2) := by decide

/-! ## An abstract fixed-costs table -/

/-- A fixed-costs table (Tables 12, 14 or 15 in PD 45) together with the
stages of the claim. `stageAt d` is the stage applicable on day `d`;
`costs k amount` the fixed costs for stage `k` where the amount of the
offer accepted or awarded is `amount` (rr 36.23(6), 36.24(8)). Stages only
advance, and later stages never carry lower costs. -/
structure FixedTable where
  stageAt : Date → Nat
  costs : Nat → Nat → Nat
  stage_mono : ∀ d e : Date, d ≤ e → stageAt d ≤ stageAt e
  costs_mono : ∀ k l amount, k ≤ l → costs k amount ≤ costs l amount

namespace FixedTable

/-- Fixed costs for the stage applicable on day `d`. -/
def at_ (t : FixedTable) (d : Date) (amount : Nat) : Nat := t.costs (t.stageAt d) amount

theorem at_mono (t : FixedTable) {d e : Date} (h : d ≤ e) (amount : Nat) :
    t.at_ d amount ≤ t.at_ e amount :=
  t.costs_mono _ _ _ (t.stage_mono d e h)

end FixedTable

/-- The costs position after a Section II event: what the claimant is
entitled to and what the defendant is entitled to (each before additional
fixed costs under Part 45 and disbursements under Section IX of Part 45,
r 36.23(1)(b), (10), r 36.24(10), which are added on top for the periods for
which costs are payable to each party). -/
structure FixedOutcome where
  claimant : Nat
  defendant : Nat
  deriving DecidableEq, Repr

/-! ## r 36.23: costs consequences of acceptance -/

/-- The facts of an acceptance in a Section II claim. -/
structure FixedAcceptance where
  byDefendantOffer : Bool
  /-- The day notice of acceptance was served. -/
  accepted : Date
  /-- The last day of the relevant period. -/
  expiry : Date
  /-- r 36.23(6): the amount of the offer accepted. -/
  amount : Nat
  /-- r 36.23(4): the claim no longer continues under the RTA or EL/PL
  Protocol and the claimant accepts the defendant's Protocol offer after
  leaving it. -/
  protocolOfferAfterLeaving : Bool := false
  /-- r 36.23(4)(a): the Stage 1 and Stage 2 fixed costs in Table 10 or 11. -/
  stage12Costs : Nat := 0
  /-- r 36.23(5): soft tissue injury claim, offer made before the defendant
  received a fixed cost medical report ... -/
  softTissueEarlyOffer : Bool := false
  /-- ... and the day the defendant received the report. -/
  reportReceived : Option Date := none

/-- r 36.23(5): in a soft tissue injury claim where the offer preceded the
medical report, r 36.23(3)–(4) have effect only if the claimant accepts
more than 21 days after the defendant received the report. -/
def FixedAcceptance.lateRulesHaveEffect (a : FixedAcceptance) : Bool :=
  !a.softTissueEarlyOffer || (a.reportReceived.any fun r => decide (r.num + 21 < a.accepted.num))

/-- r 36.23(8)–(9): the defendant's entitlement where the court orders
costs in its favour: the fixed costs for the stage at acceptance less the
claimant's fixed costs; but under (9), where the order is made under (3)
and the stage at expiry and at acceptance are the same, the fixed costs for
that stage.

Modelling choice: r 36.23(9) is applied literally, giving the defendant the
full fixed costs of the stage rather than the (nil) difference. -/
def defendantFixed (t : FixedTable) (acc : Date) (amount claimantFixed : Nat) (sameStage : Bool) : Nat :=
  if sameStage then t.at_ acc amount else t.at_ acc amount - claimantFixed

/-- r 36.23.

Where r 36.23(5) deprives (3)–(4) of effect, r 36.23 does not say what
applies instead. Section I applies to Section II offers unless otherwise
stated (r 36.2(1)(a)), so r 36.13(4)(b)–(6) govern: the court determines
liability for costs and makes the r 36.13(5) orders unless it considers them
unjust, taking into account the r 36.17(5) matters (including the
information available when the offer was made). Modelling choice: the model
gives the claimant the r 36.23(1) entitlement at the date of acceptance,
with no liability for the defendant's costs, as where the court finds the
r 36.13(5) orders unjust [QA r36-23-5].

On legislation.gov.uk (14 December 2026), r 36.23(4) applies
where the claimant accepts the defendant's Protocol offer "after the date on
which the claim leaves the Protocol"; unlike r 36.23(3) it is not limited to
acceptance after the relevant period. It is therefore tested before the
within-period branch.

Modelling choice: r 36.23(3) deals only with late acceptance of a
*defendant's* offer. Late acceptance of a claimant's offer falls under
r 36.13(4)(b) and (5): unless the court considers it unjust, the claimant
has costs up to expiry of the relevant period and the defendant, as offeree,
pays the claimant's costs from expiry to acceptance. With fixed costs the
model gives the claimant the fixed costs for the stage at acceptance. -/
def FixedAcceptance.outcome (t : FixedTable) (a : FixedAcceptance) : FixedOutcome :=
  let atAcceptance := t.at_ a.accepted a.amount
  if !a.byDefendantOffer || !a.lateRulesHaveEffect then
    ⟨atAcceptance, 0⟩                                                       -- (1), (2), (5)
  else if a.protocolOfferAfterLeaving then
    ⟨a.stage12Costs, defendantFixed t a.accepted a.amount a.stage12Costs false⟩   -- (4), (8)
  else if a.accepted ≤ a.expiry then
    ⟨atAcceptance, 0⟩                                                       -- (1), (2)
  else
    let c := t.at_ a.expiry a.amount
    ⟨c, defendantFixed t a.accepted a.amount c (t.stageAt a.expiry == t.stageAt a.accepted)⟩  -- (3), (8), (9)

/-- **r 36.23(1)**: acceptance within the relevant period gives the claimant
the fixed costs for the stage reached at acceptance and leaves the claimant
liable for no costs, unless r 36.23(4) applies to a Protocol offer accepted
after the claim left the Protocol (hence the hypothesis `hp`). -/
theorem fixed_within_period (t : FixedTable) (a : FixedAcceptance) (h : a.accepted ≤ a.expiry)
    (hp : a.protocolOfferAfterLeaving = false) :
    a.outcome t = ⟨t.at_ a.accepted a.amount, 0⟩ := by
  simp [FixedAcceptance.outcome, hp, h]

/-- **r 36.23(3)**: late acceptance of a defendant's offer fixes the
claimant's costs at the stage applicable at expiry, which is never more
than they would have had by accepting on time at the later date. -/
theorem fixed_late_claimant_le (t : FixedTable) (a : FixedAcceptance) :
    (a.outcome t).claimant ≤ t.at_ a.accepted a.amount ∨ a.protocolOfferAfterLeaving = true := by
  unfold FixedAcceptance.outcome
  split
  · exact .inl (Nat.le_refl _)
  · split
    · exact .inr ‹_›
    · split
      · exact .inl (Nat.le_refl _)
      · left
        apply t.at_mono
        rename_i h
        exact Nat.le_of_lt (Nat.lt_of_not_le h)

/-! ## r 36.24: costs consequences following judgment -/

/-- r 36.24(5): additional costs of 35% of the difference between the fixed
costs for the stage at expiry and for the stage at judgment (pence, rounded
down). -/
def additionalCosts (t : FixedTable) (expiry judgment : Date) (amount : Nat) : Nat :=
  (t.at_ judgment amount - t.at_ expiry amount) * 35 / 100

/-- r 36.24(5): no additional costs where the stage has not moved on. -/
theorem additionalCosts_same_stage (t : FixedTable) (e j : Date) (amount : Nat)
    (h : t.stageAt e = t.stageAt j) : additionalCosts t e j amount = 0 := by
  simp [additionalCosts, FixedTable.at_, h]

theorem additionalCosts_le (t : FixedTable) (e j : Date) (amount : Nat) :
    additionalCosts t e j amount ≤ t.at_ j amount - t.at_ e amount := by
  unfold additionalCosts; omega

/-- The facts of a judgment in a Section II claim. -/
structure FixedJudgment where
  /-- The r 36.17 facts (offeror, expiry, comparison, exclusions, award). -/
  facts : JudgmentFacts
  judgmentDay : Date
  /-- r 36.24(8): fixed costs are calculated on the amount awarded. -/
  amount : Nat
  /-- r 36.24(6): the claim left the RTA or EL/PL Protocol and the claimant
  failed to beat the defendant's Protocol offer (compared net of deductible
  amounts, r 36.24(6)(c)). -/
  protocolOfferNotBeaten : Bool := false
  stage12Costs : Nat := 0

/-- The claimant's Section II position under r 36.24(3)–(5) where
r 36.17(4) applies: fixed costs at judgment, plus 35% additional costs
instead of indemnity costs, plus the r 36.17(4)(d) additional amount
(r 36.24(1) applies r 36.17 with only these modifications).

Modelling choice: r 36.24(4) gives the additional costs "instead of costs
awarded on the indemnity basis under rule 36.17(4)(b)". Where the court
considers the r 36.17(4)(b) order unjust, the model adds no additional
costs. -/
def FixedJudgment.claimantEnhancedTotal (t : FixedTable) (j : FixedJudgment) : Nat :=
  t.at_ j.judgmentDay j.amount
    + (if j.facts.unjust.indemnityCosts then 0 else additionalCosts t j.facts.expiry j.judgmentDay j.amount)
    + j.facts.additional

/-- r 36.24: the Section II outcome of a judgment.

[QA r36-24-2] r 36.24(2), which deals with an order under r 36.17(3) on a
defendant's offer, begins "Subject to paragraphs (3), (4) and (5)". Those
paragraphs deal with a claimant's offer (r 36.17(1)(b) and (4)). The
paragraphs that qualify (2) are (6) (the defendant's Protocol offer, itself
"subject to paragraph (7)") and (7) (soft tissue injury claims: "paragraphs
(2) and (6) shall only have effect" for costs incurred more than 21 days
after the defendant received the report). r 36.23(3), the corresponding
paragraph on acceptance, is "Subject to paragraphs (4) and (5)", that rule's
Protocol offer and soft tissue paragraphs. The model tests (6) before (2);
(7) is not modelled. -/
def FixedJudgment.outcome (t : FixedTable) (j : FixedJudgment) : FixedOutcome :=
  if j.protocolOfferNotBeaten then
    ⟨j.stage12Costs, t.at_ j.judgmentDay j.amount - j.stage12Costs⟩          -- (6), (9)
  else
    match j.facts.outcome with
    | .defendantCosts _ =>
      let c := t.at_ j.facts.expiry j.amount
      ⟨c, t.at_ j.judgmentDay j.amount - c⟩                                   -- (2), (9)
    | .claimantEnhanced _ => ⟨j.claimantEnhancedTotal t, 0⟩                    -- (3)–(5)
    | _ => ⟨t.at_ j.judgmentDay j.amount, 0⟩

/-- **r 36.24(3)–(5)**: a claimant who beats their own offer in a fixed-costs
claim never recovers less than the ordinary fixed costs at judgment. -/
theorem fixed_claimant_ge (t : FixedTable) (j : FixedJudgment) :
    t.at_ j.judgmentDay j.amount ≤ j.claimantEnhancedTotal t := by
  unfold FixedJudgment.claimantEnhancedTotal; omega

/-- **r 36.24(2), (9)**: when the claimant fails to beat a defendant's offer,
the claimant's fixed costs are those for the stage at expiry and the defendant's costs are
the difference up to judgment: together they never exceed the fixed costs at
judgment. -/
theorem fixed_defendant_split (t : FixedTable) (j : FixedJudgment) (hp : j.protocolOfferNotBeaten = false)
    (d : Date) (h : j.facts.outcome = .defendantCosts d) (hle : j.facts.expiry ≤ j.judgmentDay) :
    (j.outcome t).claimant + (j.outcome t).defendant = t.at_ j.judgmentDay j.amount := by
  have := t.at_mono hle j.amount
  simp only [FixedJudgment.outcome, hp, h, Bool.false_eq_true, ite_false]
  omega

/-! ## Section III: Protocol offers (rr 36.25–36.31) -/

/-- r 36.25(4), r 36.26(2): a Protocol offer must be set out in the Court
Proceedings Pack (Part B) Form and contain the final total amount of the
offers from both parties; otherwise it has no costs consequences. -/
structure ProtocolOffer where
  inCPPPartB : Bool
  containsFinalTotals : Bool
  /-- The day the Court Proceedings Pack (Part A and Part B) Form was sent to
  the defendant. -/
  cppSent : Date
  /-- The defendant's and the claimant's final offers, in pence. -/
  defendantOffer : Nat
  claimantOffer : Nat

namespace ProtocolOffer

abbrev valid (p : ProtocolOffer) : Prop := p.inCPPPartB = true ∧ p.containsFinalTotals = true

/-- r 36.27: deemed made on the first business day after the Court
Proceedings Pack Form is sent (business day as in r 6.2). -/
def deemedMade (cal : Calendar) (p : ProtocolOffer) : Option Date := cal.nextBusinessDayAfter p.cppSent

/-- r 36.30(2)(b): interest on the claimant's liability for fixed costs runs
from the first business day after the deemed date of the offer. -/
def costsInterestFrom (cal : Calendar) (p : ProtocolOffer) : Option Date :=
  (p.deemedMade cal).bind cal.nextBusinessDayAfter

theorem deemedMade_after (cal : Calendar) (p : ProtocolOffer) (d : Date)
    (h : p.deemedMade cal = some d) : p.cppSent.num < d.num := by
  have := Part06.findAfter_ge cal.isBusinessDay defaultFuel 0 p.cppSent d h
  omega

end ProtocolOffer

/-- r 36.28(a): a Protocol offer is exclusive of all interest. r 36.28(b): it
affects only the Stage 3 fixed costs under r 45.29, not appeal costs.

[QA r36-28-b] legislation.gov.uk reads "as provided for in rule 45.29"
(substituted by S.I. 2023/572 r 12(14)); the justice.gov.uk page still reads
"rule 45.18". -/
def protocolOfferInclusiveOfInterest : Bool := false

/-- r 36.29: the amount of the Protocol offer may be communicated to the
court only once the claim is determined; any other offer, never. -/
def mayCommunicateToCourt (isProtocolOffer claimDetermined : Bool) : Bool :=
  isProtocolOffer && claimDetermined

/-- r 36.30(1). -/
inductive ProtocolCase
  /-- (a) judgment ≤ the defendant's Protocol offer (net of deductible
  amounts, r 36.31). -/
  | atMostDefendants
  /-- (b) more than the defendant's offer but less than the claimant's. -/
  | between
  /-- (c) equal to or more than the claimant's offer. -/
  | atLeastClaimants
  deriving DecidableEq, Repr

/-- r 36.30(1)(a) with r 36.31: the judgment, less the deductible amounts
identified in it, is less than or equal to the defendant's Protocol offer.

[QA r36-31] r 36.30(1)(a) applies where the judgment is "less than or equal
to the amount of the defendant’s Protocol offer". r 36.31 provides that for
r 36.30(1)(a) "the amount of the judgment is less than the Protocol offer
where the judgment is less than that offer once deductible amounts
identified in the judgment are deducted". It does not deal with a judgment
that equals the offer once the deductible amounts are deducted. Read
literally (`r36_30_a_literal`), such a judgment is outside (1)(a) whenever
any deductible amount is identified in it (`r36_30_a_literal_differs`).

Modelling choice: the comparison after deduction is "less than or equal
to", as in r 36.30(1)(a) itself and as in r 36.20(8) for Section I
offers. -/
def r36_30_a (p : ProtocolOffer) (judgment deductibles : Nat) : Bool :=
  decide (judgment - deductibles ≤ p.defendantOffer)

/-- r 36.30(1)(b): the judgment is more than the defendant's Protocol offer
but less than the claimant's. -/
def r36_30_b (p : ProtocolOffer) (judgment : Nat) : Bool :=
  decide (p.defendantOffer < judgment ∧ judgment < p.claimantOffer)

/-- r 36.30(1)(c): the judgment is equal to or more than the claimant's
Protocol offer. -/
def r36_30_c (p : ProtocolOffer) (judgment : Nat) : Bool := decide (p.claimantOffer ≤ judgment)

/-- [QA r36-31] r 36.30(1)(a) and r 36.31 read literally: the judgment is
less than or equal to the defendant's Protocol offer, or it is less than
that offer once the deductible amounts identified in it are deducted. -/
def r36_30_a_literal (p : ProtocolOffer) (judgment deductibles : Nat) : Bool :=
  decide (judgment ≤ p.defendantOffer ∨ judgment - deductibles < p.defendantOffer)

/-- Whenever the literal reading puts a judgment within r 36.30(1)(a), the
reading adopted does too. -/
theorem r36_30_a_of_literal (p : ProtocolOffer) (j d : Nat) (h : r36_30_a_literal p j d = true) :
    r36_30_a p j d = true := by
  simp only [r36_30_a_literal, r36_30_a, decide_eq_true_eq] at *
  omega

/-- [QA r36-31] The defendant's Protocol offer is £3,000 and the claimant's
£5,000. Judgment is for £3,500, with £500 of deductible amounts identified
in it, so £3,000 once they are deducted. On the reading adopted
r 36.30(1)(a) applies and the claimant pays the r 45.37 fixed costs. Read
literally, (1)(a) does not apply and (1)(b) does (£3,500 is more than the
defendant's offer and less than the claimant's), so the defendant pays the
r 45.30 fixed costs. -/
theorem r36_30_a_literal_differs :
    let p : ProtocolOffer := ⟨true, true, Date.ofYMD 2024 3 21, 300000, 500000⟩
    r36_30_a p 350000 50000 = true ∧ r36_30_a_literal p 350000 50000 = false ∧
      r36_30_b p 350000 = true := by
  decide

/-- **r 36.30(1)**: where the defendant's offer is below the claimant's (and
there are no deductible amounts), exactly one of the three cases applies. -/
theorem protocol_cases_exclusive (p : ProtocolOffer) (j : Nat) (h : p.defendantOffer < p.claimantOffer) :
    (r36_30_a p j 0 = true ∧ r36_30_b p j = false ∧ r36_30_c p j = false)
    ∨ (r36_30_a p j 0 = false ∧ r36_30_b p j = true ∧ r36_30_c p j = false)
    ∨ (r36_30_a p j 0 = false ∧ r36_30_b p j = false ∧ r36_30_c p j = true) := by
  simp only [r36_30_a, r36_30_b, r36_30_c, Nat.sub_zero, decide_eq_true_eq, decide_eq_false_iff_not]
  omega

/-- The orders under r 36.30(2)–(4). -/
inductive ProtocolOrder
  /-- (2) the claimant pays the r 45.37 fixed costs with interest from the
  first business day after the deemed date of the offer. -/
  | claimantPays (fixed45_37 : Nat) (interestFrom : Option Date)
  /-- (3) the defendant pays the r 45.30 fixed costs. -/
  | defendantPays (fixed45_30 : Nat)
  /-- (4) the defendant pays (a) interest on the whole damages at up to 10%
  above base rate from the r 36.27 date, (b) the r 45.30 fixed costs,
  (c) interest on them at up to 10% above base rate, and (d) the r 36.17(4)(d)
  additional amount. -/
  | enhanced (interestFrom : Option Date) (fixed45_30 : Nat) (additional : Nat)
  /-- None of (1)(a)–(c) applies (e.g. no valid Protocol offer). -/
  | none_
  deriving DecidableEq, Repr

/-- r 36.30, r 36.31.

Modelling choice: if (1)(a) and (1)(c) could both hold (the defendant's
offer not below the claimant's), (1)(a) is applied first. -/
def protocolOrder (cal : Calendar) (p : ProtocolOffer) (judgment deductibles fixed45_37 fixed45_30 : Nat) :
    ProtocolOrder :=
  if !(p.inCPPPartB && p.containsFinalTotals) then .none_
  else if r36_30_a p judgment deductibles then .claimantPays fixed45_37 (p.costsInterestFrom cal)
  else if r36_30_c p judgment then .enhanced (p.deemedMade cal) fixed45_30 (additionalAmount judgment)
  else .defendantPays fixed45_30

/-- **r 36.30(4)(d)**: in general, any additional amount ordered on a Protocol
offer is the r 36.17(4)(d) amount and so at most £75,000. -/
theorem protocolOrder_additional_le (cal : Calendar) (p : ProtocolOffer) (j d f g : Nat)
    (i : Option Date) (fx a : Nat) (h : protocolOrder cal p j d f g = .enhanced i fx a) :
    a ≤ 7500000 := by
  unfold protocolOrder at h
  split at h
  · cases h
  · split at h
    · cases h
    · split at h
      · cases h; exact additionalAmount_le_75000 _
      · cases h

/-- **r 36.31**: deductible benefits can turn a judgment that exceeds the
defendant's Protocol offer into one that does not. -/
example : r36_30_a ⟨true, true, Date.ofYMD 2024 3 21, 300000, 500000⟩ 350000 60000 = true := by decide

section Examples

/-- A Court Proceedings Pack sent on Thursday 24 December 2026: Christmas
Day, the weekend and the substitute Boxing Day holiday on Monday 28 December
intervene, so the Protocol offer is deemed made on Tuesday 29 December 2026,
and interest under r 36.30(2)(b) runs from Wednesday 30 December. -/
def exProtocol : ProtocolOffer :=
  { inCPPPartB := true, containsFinalTotals := true, cppSent := Date.ofYMD 2026 12 24,
    defendantOffer := 300000, claimantOffer := 500000 }

example : exProtocol.deemedMade Calendar.englandWales = some (Date.ofYMD 2026 12 29) := by decide
example : exProtocol.costsInterestFrom Calendar.englandWales = some (Date.ofYMD 2026 12 30) := by decide

/-- Judgment £2,800 (≤ £3,000 offered): the claimant pays the r 45.37 costs. -/
example : protocolOrder Calendar.englandWales exProtocol 280000 0 50000 100000 =
    .claimantPays 50000 (some (Date.ofYMD 2026 12 30)) := by decide
/-- Judgment £4,000: between the offers; the defendant pays r 45.30 costs. -/
example : protocolOrder Calendar.englandWales exProtocol 400000 0 50000 100000 = .defendantPays 100000 := by
  decide
/-- Judgment £5,000: the claimant's offer is matched, so the r 36.30(4)
order (`enhanced`) applies, with an additional amount of £500. -/
example : protocolOrder Calendar.englandWales exProtocol 500000 0 50000 100000 =
    .enhanced (some (Date.ofYMD 2026 12 29)) 100000 50000 := by decide

/-- A two-stage example table (stage 0 before 1 June 2024, stage 1 from then;
£1,000 and £2,500), for the Section II rules. -/
def toyTable : FixedTable where
  stageAt d := if d.num < (Date.ofYMD 2024 6 1).num then 0 else 1
  costs k _ := if k = 0 then 100000 else 250000
  stage_mono d e h := by
    simp only [Date.le_iff] at h
    split <;> split <;> omega
  costs_mono k l _ h := by
    split <;> split <;> omega

/-- r 36.24(5): expiry in stage 0, judgment in stage 1: additional costs are
35% of £1,500, i.e. £525. -/
example : additionalCosts toyTable (Date.ofYMD 2024 2 1) (Date.ofYMD 2024 9 1) 1000000 = 52500 := by decide

/-- r 36.23(3), (8): defendant's offer expiring 1 February 2024 accepted on
1 September 2024: claimant has £1,000, defendant £1,500. -/
example : FixedAcceptance.outcome toyTable
    { byDefendantOffer := true, accepted := Date.ofYMD 2024 9 1, expiry := Date.ofYMD 2024 2 1,
      amount := 1000000 } = ⟨100000, 150000⟩ := by decide

/-- r 36.23(9): accepted late but within the same stage: the defendant is
entitled to the fixed costs of that stage. -/
example : FixedAcceptance.outcome toyTable
    { byDefendantOffer := true, accepted := Date.ofYMD 2024 3 1, expiry := Date.ofYMD 2024 2 1,
      amount := 1000000 } = ⟨100000, 100000⟩ := by decide

/-- r 36.23(5): soft tissue claim, report received 10 February 2024, offer
made earlier; acceptance on 1 March (20 days after), so (3) has no effect. -/
example : FixedAcceptance.outcome toyTable
    { byDefendantOffer := true, accepted := Date.ofYMD 2024 3 1, expiry := Date.ofYMD 2024 2 1,
      amount := 1000000, softTissueEarlyOffer := true,
      reportReceived := some (Date.ofYMD 2024 2 10) } = ⟨100000, 0⟩ := by decide

/-- r 36.23(4): the defendant's Protocol offer accepted after
the claim left the Protocol but on 1 February 2024, within a relevant period
ending that day: the claimant has only the Stage 1 and 2 costs (£800 here)
and the defendant the stage-at-acceptance costs less that sum. -/
example : FixedAcceptance.outcome toyTable
    { byDefendantOffer := true, accepted := Date.ofYMD 2024 2 1, expiry := Date.ofYMD 2024 2 1,
      amount := 1000000, protocolOfferAfterLeaving := true, stage12Costs := 80000 } =
    ⟨80000, 20000⟩ := by decide

end Examples

end Part36
end CPR
