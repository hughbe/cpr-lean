import CPR.Part36.Acceptance

/-!
# CPR Part 36, rr 36.17–36.21: consequences following judgment, personal
injury offers, deduction of benefits, offerors limited to court fees

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/36>, compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part36>
(page "Updated: Tuesday, 17 October 2023") on 14 December 2026 (see "Source check" in
`CPR/Part36/Main.lean`). The rule-status table for the whole Part is in
`CPR/Part36/Main.lean`.

Money is in **pence**; interest rates are in **basis points** per annum
(1% = 100 bp, so "10% above base rate" is `base + 1000`).

Main results:

* r 36.17(2): "more advantageous" by one penny suffices; equality fails to
  beat a defendant's offer but equals a claimant's offer.
* r 36.17(4)(d): the additional amount (10% of the first £500,000, 5% of
  the excess, capped at £75,000) is monotone, never exceeds £75,000, is
  £50,000 on £500,000 and £75,000 on £1,000,000 or more.
* r 36.17(4): a claimant who obtains judgment at least as good as their own
  offer is never worse off, and with any award of 10p or more strictly
  better off, than under the ordinary costs rules.
* r 36.17(6): interest awarded under r 36.17 and another power together
  never exceeds interest at 10% above base rate.
-/

namespace CPR
namespace Part36

open Date Calendar Part02

/-! ## r 36.17(1)–(2): comparing the judgment with the offer -/

/-- The comparison of a judgment with an offer, from the claimant's point of
view (`.gt`: the judgment is better for the claimant than the offer).

`money` is the money element (judgment sum, offer sum), in pence.
`nonMoney` is the court's evaluation of any non-money element. Where the
two point in opposite directions, `overall` records the court's overall
evaluation. -/
structure Comparison where
  money : Option (Nat × Nat)
  nonMoney : Option Ordering := none
  overall : Ordering := .eq
  deriving DecidableEq, Repr

/-- r 36.17(2): in relation to a money claim or the money element of a
claim, "more advantageous" means better in money terms by any amount,
however small, and "at least as advantageous" is construed accordingly.

Modelling choice: the rule gives no test for non-money elements or for
claims mixing money and non-money relief. The model combines the
elements by dominance: if they agree, or one is neutral, that is the result; if they
conflict, the court's overall evaluation decides. -/
def Comparison.result (c : Comparison) : Ordering :=
  match c.money.map (fun p => compare p.1 p.2), c.nonMoney with
  | none, none => .eq
  | some a, none => a
  | none, some b => b
  | some a, some b => if a = b ∨ b = .eq then a else if a = .eq then b else c.overall

/-- A pure money comparison. -/
def Comparison.ofMoney (judgment offer : Nat) : Comparison := { money := some (judgment, offer) }

/-- r 36.17(1)(a): the claimant fails to obtain a judgment more advantageous
than the defendant's offer. -/
def Comparison.failsToBeat (c : Comparison) : Bool := c.result != .gt

/-- r 36.17(1)(b): judgment against the defendant is at least as
advantageous to the claimant as the claimant's offer. -/
def Comparison.atLeastAsGood (c : Comparison) : Bool := c.result != .lt

theorem result_ofMoney (j o : Nat) : (Comparison.ofMoney j o).result = compare j o := by
  simp [Comparison.ofMoney, Comparison.result]

/-- **r 36.17(2)**: in money terms the judgment is more advantageous than the
offer exactly when it is larger, by however little. -/
theorem moreAdvantageous_iff (j o : Nat) :
    (Comparison.ofMoney j o).failsToBeat = false ↔ o < j := by
  simp only [Comparison.failsToBeat, result_ofMoney, bne_eq_false_iff_eq]
  rw [Nat.compare_eq_gt]

/-- **r 36.17(2)**: one penny more than a defendant's offer is enough. -/
theorem one_penny_suffices (o : Nat) : (Comparison.ofMoney (o + 1) o).failsToBeat = false :=
  (moreAdvantageous_iff _ _).2 (Nat.lt_succ_self o)

/-- A judgment equal to a defendant's offer fails to beat it (r 36.17(1)(a)). -/
theorem equal_fails_to_beat (o : Nat) : (Comparison.ofMoney o o).failsToBeat = true := by
  simp [Comparison.failsToBeat, result_ofMoney]

/-- r 36.17(2): "at least as advantageous" in money terms means at least the
sum offered, so equalling a claimant's offer is enough (r 36.17(1)(b)). -/
theorem atLeastAsGood_iff (j o : Nat) : (Comparison.ofMoney j o).atLeastAsGood = true ↔ o ≤ j := by
  simp only [Comparison.atLeastAsGood, result_ofMoney, bne_iff_ne, ne_eq]
  rw [Nat.compare_eq_lt]
  omega

/-- One penny short of a claimant's offer is not enough. -/
theorem one_penny_short (o : Nat) : (Comparison.ofMoney o (o + 1)).atLeastAsGood = false := by
  cases h : (Comparison.ofMoney o (o + 1)).atLeastAsGood
  · rfl
  · have := (atLeastAsGood_iff _ _).1 h; omega

/-- When the elements agree, the overall evaluation is irrelevant: a
judgment better in money and no worse otherwise is more advantageous. -/
theorem dominance (j o : Nat) (h : o < j) (n : Ordering) (hn : n = .gt ∨ n = .eq) (ov : Ordering) :
    ({ money := some (j, o), nonMoney := some n, overall := ov } : Comparison).result = .gt := by
  have hc : compare j o = .gt := Nat.compare_eq_gt.2 h
  rcases hn with rfl | rfl <;> simp [Comparison.result, hc]

/-! ## r 36.17(4)(d): the additional amount -/

/-- £500,000 in pence. -/
def fiveHundredThousand : Nat := 50000000

/-- £75,000 in pence: the r 36.17(4)(d) cap. -/
def additionalCap : Nat := 7500000

/-- The r 36.17(4)(d) table before the cap: up to £500,000, 10% of the
amount awarded; above £500,000, 10% of the first £500,000 and 5% of the
excess.

Modelling choice: amounts are rounded down to the whole penny. -/
def prescribed (a : Nat) : Nat :=
  if a ≤ fiveHundredThousand then a / 10
  else fiveHundredThousand / 10 + (a - fiveHundredThousand) * 5 / 100

/-- r 36.17(4)(d): the additional amount, which "shall not exceed £75,000". -/
def additionalAmount (a : Nat) : Nat := min additionalCap (prescribed a)

/-- **r 36.17(4)(d)**: the additional amount never exceeds £75,000. -/
theorem additionalAmount_le_75000 (a : Nat) : additionalAmount a ≤ 7500000 :=
  Nat.min_le_left _ _

theorem prescribed_mono {a b : Nat} (h : a ≤ b) : prescribed a ≤ prescribed b := by
  unfold prescribed fiveHundredThousand
  split <;> split <;> omega

/-- **r 36.17(4)(d)**: the additional amount is monotone in the sum awarded;
a bigger award never earns a smaller additional amount. -/
theorem additionalAmount_mono {a b : Nat} (h : a ≤ b) : additionalAmount a ≤ additionalAmount b := by
  unfold additionalAmount
  have := prescribed_mono h
  omega

/-- On £500,000 the additional amount is £50,000. -/
theorem additionalAmount_500000 : additionalAmount 50000000 = 5000000 := by decide

/-- On £1,000,000 the additional amount is £75,000 (the cap is reached
exactly there). -/
theorem additionalAmount_1000000 : additionalAmount 100000000 = 7500000 := by decide

/-- Up to £500,000 the additional amount is 10% of the sum. -/
theorem additionalAmount_low (a : Nat) (h : a ≤ 50000000) : additionalAmount a = a / 10 := by
  unfold additionalAmount prescribed fiveHundredThousand additionalCap
  split <;> omega

/-- Between £500,000 and £1,000,000 the cap is not reached, and the
additional amount is £50,000 plus 5% of the excess. -/
theorem additionalAmount_mid (a : Nat) (h1 : 50000000 < a) (h2 : a ≤ 100000000) :
    additionalAmount a = 5000000 + (a - 50000000) * 5 / 100 := by
  unfold additionalAmount prescribed fiveHundredThousand additionalCap
  split <;> omega

/-- From £1,000,000 upwards the additional amount is always £75,000. -/
theorem additionalAmount_high (a : Nat) (h : 100000000 ≤ a) : additionalAmount a = 7500000 := by
  unfold additionalAmount prescribed fiveHundredThousand additionalCap
  split <;> omega

/-- The additional amount never exceeds 10% of the sum. -/
theorem additionalAmount_le_tenth (a : Nat) : additionalAmount a ≤ a / 10 := by
  unfold additionalAmount prescribed fiveHundredThousand additionalCap
  split <;> omega

/-- Any award of 10p or more earns a positive additional amount. -/
theorem additionalAmount_pos (a : Nat) (h : 10 ≤ a) : 0 < additionalAmount a := by
  unfold additionalAmount prescribed fiveHundredThousand additionalCap
  split <;> omega

/-- The table is continuous at £500,000: both rows give £50,000. -/
theorem prescribed_continuous : prescribed 50000000 = 50000000 / 10 + (50000000 - 50000000) * 5 / 100 := by
  decide

example : additionalAmount 2000000 = 200000 := by decide        -- £20,000 → £2,000
example : additionalAmount 75000000 = 6250000 := by decide      -- £750,000 → £62,500
example : additionalAmount 500000000 = 7500000 := by decide     -- £5m → £75,000
example : additionalAmount 99999999 = 7499999 := by decide      -- just under £1m

/-- r 36.17(4)(d)(i)–(ii): the amount to which the percentage is applied is
the sum awarded or, where there is no monetary award, the sum awarded in
respect of costs.

Modelling choice: whether "the sum awarded" includes interest is left to
the caller: `moneyAward` is whatever the court treats as the sum awarded. -/
def additionalBase (moneyAward : Option Nat) (costsAwarded : Nat) : Nat :=
  moneyAward.getD costsAwarded

/-! ## r 36.17(5)–(8) -/

/-- r 36.17(5): in deciding whether the r 36.17(3)–(4) orders would be
unjust the court must consider all the circumstances, including these. -/
structure InjusticeFactors where
  /-- (a) the terms of any Part 36 offer. -/
  terms : String
  /-- (b) the stage at which the offer was made, in particular how long
  before trial (in days). -/
  daysBeforeTrial : Option Nat
  /-- (c) the information available to the parties when it was made. -/
  informationAvailable : String
  /-- (d) conduct about giving or refusing information to make or evaluate
  the offer. -/
  conductAboutInformation : String
  /-- (e) whether the offer was a genuine attempt to settle. -/
  genuineAttemptToSettle : Bool

/-- r 36.17(7)–(8): offers whose consequences are excluded. -/
structure Exclusions where
  /-- (7)(a) the offer has been withdrawn. -/
  withdrawn : Bool := false
  /-- (7)(b) changed to be less advantageous, and the offeree beat the less
  advantageous offer. -/
  changedAndBeaten : Bool := false
  /-- (7)(c) made less than 21 days before trial ... -/
  shortOfTrial : Bool := false
  /-- ... unless the court abridged the relevant period. -/
  periodAbridged : Bool := false
  /-- (8) a soft tissue injury claim to which r 36.24 applies.

  [QA r36-17-8] r 36.17(8) on legislation.gov.uk cross-refers to r 36.24
  (substituted by S.I. 2023/788 r 19(3)); the justice.gov.uk page still reads
  "rule 36.21", now the rule on offerors' costs limited to court fees. -/
  softTissue36_24 : Bool := false
  deriving DecidableEq, Repr

/-- r 36.17(7): paragraphs (3) and (4) do not apply. -/
def Exclusions.excludesBoth (e : Exclusions) : Bool :=
  e.withdrawn || e.changedAndBeaten || (e.shortOfTrial && !e.periodAbridged)

/-- r 36.17(7)–(8): paragraph (3) does not apply. -/
def Exclusions.excludesDefendants (e : Exclusions) : Bool := e.excludesBoth || e.softTissue36_24

/-- The r 36.17(7) facts read off the Section I model: whether the offer
stood withdrawn on the day of judgment and whether it was made short of
trial.

Modelling choice: `History.adverseNotice` covers both withdrawal and a
less advantageous change of terms. Use this constructor only where any
such notice was a notice of withdrawal; a change of terms falls under
r 36.17(7)(b) (`changedAndBeaten`) instead. -/
def Exclusions.ofCase (c : Case) (o : Offer) (h : History) (judgmentDay : Date)
    (changedAndBeaten periodAbridged softTissue : Bool) : Exclusions :=
  { withdrawn := c.withdrawnBy o h judgmentDay, changedAndBeaten,
    shortOfTrial := c.shortOfTrial o.made, periodAbridged, softTissue36_24 := softTissue }

/-- r 36.17(4): what the court must order in the claimant's favour, each
limb being subject to its own "unless it considers it unjust".

Modelling choice: the court may find some of the four orders unjust and
not others; the model records each separately. -/
structure Unjust where
  interest : Bool := false
  indemnityCosts : Bool := false
  interestOnCosts : Bool := false
  additional : Bool := false
  /-- For r 36.17(3) (both limbs). -/
  defendantOrder : Bool := false
  deriving DecidableEq, Repr

/-- The r 36.17(4) package: `none` where the limb is not ordered. Interest
rates are maxima; the court chooses the rate within them. -/
structure Enhancement where
  /-- (a) interest on the sum (excluding interest) at up to 10% above base
  rate, for some or all of the period from expiry of the relevant period. -/
  enhancedInterestFrom : Option Date
  /-- (b) indemnity costs from expiry of the relevant period. -/
  indemnityCostsFrom : Option Date
  /-- (c) interest on those costs at up to 10% above base rate.

  Modelling choice: (c) gives "interest on those costs", the costs ordered
  under (b). Where the court finds the (b) order unjust there are no such
  costs, and (c) is recorded as not ordered. -/
  interestOnCosts : Bool
  /-- (d) the additional amount, in pence. -/
  additional : Nat
  deriving DecidableEq, Repr

/-- The outcome of r 36.17. -/
inductive Outcome
  /-- r 36.17 does not apply (no trigger, or excluded by (7)–(8)); costs
  follow r 44.2, which takes the offer into account. -/
  | notApplicable
  /-- r 36.17(3): the defendant is entitled to costs (including recoverable
  pre-action costs) from expiry of the relevant period, and interest on
  them. -/
  | defendantCosts (fromExpiry : Date)
  /-- r 36.17(3) applies but the court considers it unjust. -/
  | defendantOrderUnjust
  /-- r 36.17(4). -/
  | claimantEnhanced (e : Enhancement)
  deriving DecidableEq, Repr

/-- The facts of a judgment relevant to r 36.17. -/
structure JudgmentFacts where
  offeror : Side
  /-- The last day of the relevant period ("the date on which the relevant
  period expired"). -/
  expiry : Date
  comparison : Comparison
  exclusions : Exclusions := {}
  unjust : Unjust := {}
  /-- r 36.17(4)(d): the case has been decided (r 36.3(e)). -/
  decided : Bool := true
  /-- r 36.17(4)(d): there has been a previous order under (4)(d). -/
  previousAdditionalOrder : Bool := false
  /-- The sum awarded, in pence (`none` if no monetary award). -/
  moneyAward : Option Nat
  /-- Costs awarded, in pence (used only when there is no money award). -/
  costsAwarded : Nat := 0

namespace JudgmentFacts

/-- r 36.17(4)(d): the additional amount payable. -/
def additional (f : JudgmentFacts) : Nat :=
  if f.decided && !f.previousAdditionalOrder && !f.unjust.additional then
    additionalAmount (additionalBase f.moneyAward f.costsAwarded)
  else 0

/-- The r 36.17(4) package. -/
def enhancement (f : JudgmentFacts) : Enhancement :=
  { enhancedInterestFrom := if f.unjust.interest then none else some f.expiry
    indemnityCostsFrom := if f.unjust.indemnityCosts then none else some f.expiry
    interestOnCosts := !f.unjust.indemnityCosts && !f.unjust.interestOnCosts
    additional := f.additional }

/-- r 36.17(1), (3), (4), (7), (8). -/
def outcome (f : JudgmentFacts) : Outcome :=
  match f.offeror with
  | .defendant =>
    if f.comparison.failsToBeat && !f.exclusions.excludesDefendants then
      if f.unjust.defendantOrder then .defendantOrderUnjust else .defendantCosts f.expiry
    else .notApplicable
  | .claimant =>
    if f.comparison.atLeastAsGood && !f.exclusions.excludesBoth then .claimantEnhanced f.enhancement
    else .notApplicable

/-- **r 36.17(1)(a), (3)**: a claimant who fails to beat a defendant's
(unwithdrawn, timely) offer pays the defendant's costs from expiry of the
relevant period, unless that is unjust. -/
theorem defendant_offer_not_beaten (f : JudgmentFacts) (hd : f.offeror = .defendant)
    (hb : f.comparison.failsToBeat = true) (he : f.exclusions = {}) (hu : f.unjust.defendantOrder = false) :
    f.outcome = .defendantCosts f.expiry := by
  simp [outcome, hd, hb, he, hu, Exclusions.excludesDefendants, Exclusions.excludesBoth]

/-- **r 36.17(7)(a)**: a withdrawn offer never attracts r 36.17(3) or (4). -/
theorem withdrawn_no_consequences (f : JudgmentFacts) (hw : f.exclusions.withdrawn = true) :
    f.outcome = .notApplicable := by
  cases ho : f.offeror <;>
    simp [outcome, ho, hw, Exclusions.excludesDefendants, Exclusions.excludesBoth]

/-- **r 36.17(7)(c)**: an offer made less than 21 days before trial has no
r 36.17 consequences unless the court abridged the relevant period. -/
theorem short_offer_no_consequences (f : JudgmentFacts) (hs : f.exclusions.shortOfTrial = true)
    (ha : f.exclusions.periodAbridged = false) : f.outcome = .notApplicable := by
  cases ho : f.offeror <;>
    simp [outcome, ho, hs, ha, Exclusions.excludesDefendants, Exclusions.excludesBoth]

/-- **r 36.17(8)**: in a soft tissue injury claim to which r 36.24 applies
(r 36.24, not r 36.21, since S.I. 2023/788 r 19(3); [QA r36-17-8]), the
defendant gets no r 36.17(3) order. -/
theorem soft_tissue_no_defendant_order (f : JudgmentFacts) (h : f.exclusions.softTissue36_24 = true) :
    ∀ d, f.outcome ≠ .defendantCosts d := by
  intro d
  cases ho : f.offeror <;>
    simp [outcome, ho, h, Exclusions.excludesDefendants] <;> split <;> simp

/-- **r 36.17(2), (3)**: beating a defendant's money offer by one penny
avoids r 36.17(3). -/
theorem beat_by_penny (f : JudgmentFacts) (o : Nat) (hd : f.offeror = .defendant)
    (hc : f.comparison = .ofMoney (o + 1) o) : f.outcome = .notApplicable := by
  simp [outcome, hd, hc, one_penny_suffices]

/-- **r 36.17(1)(b), (4)**: a claimant who matches their own (unwithdrawn,
timely) offer gets the full r 36.17(4) package where nothing is unjust. -/
theorem claimant_offer_equalled (f : JudgmentFacts) (o : Nat) (hd : f.offeror = .claimant)
    (hc : f.comparison = .ofMoney o o) (he : f.exclusions = {}) (hu : f.unjust = {}) :
    f.outcome = .claimantEnhanced
      { enhancedInterestFrom := some f.expiry, indemnityCostsFrom := some f.expiry,
        interestOnCosts := true, additional := f.additional } := by
  have : (Comparison.ofMoney o o).atLeastAsGood = true := (atLeastAsGood_iff o o).2 (Nat.le_refl o)
  simp [outcome, hd, hc, he, hu, this, enhancement, Exclusions.excludesBoth]

/-- The additional amount payable never exceeds £75,000. -/
theorem additional_le (f : JudgmentFacts) : f.additional ≤ 7500000 := by
  unfold additional; split
  · exact additionalAmount_le_75000 _
  · exact Nat.zero_le _

/-- r 36.17(4)(d): only one additional amount per case. -/
theorem no_second_additional (f : JudgmentFacts) (h : f.previousAdditionalOrder = true) :
    f.additional = 0 := by
  simp [additional, h]

end JudgmentFacts

/-! ## r 36.17(4)(a), (c), (6): interest -/

/-- Simple interest in pence on `principal` pence at `rateBp` basis points
per annum for `days` days (365-day year), rounded down. -/
def simpleInterest (principal rateBp days : Nat) : Nat := principal * rateBp * days / 3650000

/-- r 36.17(4)(a), (c): the highest rate allowed, 10% above base rate. -/
def maxEnhancedRate (baseBp : Nat) : Nat := baseBp + 1000

/-- r 36.17(6): rates are lawful where the r 36.17 rate and any rate awarded
on the same sum for the same period under another power together do not
exceed 10% above base rate. -/
abbrev ratesLawful (baseBp otherBp r36Bp : Nat) : Prop := otherBp + r36Bp ≤ maxEnhancedRate baseBp

theorem simpleInterest_mono_rate (p d : Nat) {r s : Nat} (h : r ≤ s) :
    simpleInterest p r d ≤ simpleInterest p s d := by
  unfold simpleInterest
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ h)

/-- **r 36.17(6)**: with lawful rates, the total interest on a sum for a
period never exceeds interest at 10% above base rate. -/
theorem total_interest_capped (p d baseBp otherBp r36Bp : Nat) (h : ratesLawful baseBp otherBp r36Bp) :
    simpleInterest p otherBp d + simpleInterest p r36Bp d ≤ simpleInterest p (maxEnhancedRate baseBp) d := by
  unfold simpleInterest
  have hsum : p * otherBp * d + p * r36Bp * d ≤ p * maxEnhancedRate baseBp * d := by
    rw [← Nat.add_mul, ← Nat.mul_add]
    exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ h)
  generalize p * otherBp * d = A at hsum
  generalize p * r36Bp * d = B at hsum
  generalize p * maxEnhancedRate baseBp * d = C at hsum
  omega

/-! ## r 36.17(4): the claimant is never worse off

This section compares the claimant's recovery under the ordinary rules (standard
costs throughout, ordinary interest) with the recovery under an
r 36.17(4) order. -/

/-- The costs of the period after expiry of the relevant period, assessed on
each basis.

Modelling choice: an indemnity assessment never yields less than a
standard one. The proportionality requirement of r 44.3(2)(a) applies only
on the standard basis, and on the indemnity basis r 44.3(3) resolves doubts
in the receiving party's favour, so every item allowed on the standard basis
is allowed on the indemnity basis. -/
structure PostExpiryCosts where
  standard : Nat
  indemnity : Nat
  standard_le : standard ≤ indemnity

/-- The money at stake for the claimant after judgment. -/
structure ClaimantPosition where
  damages : Nat
  /-- Interest that would be awarded in any event (e.g. s 35A Senior Courts
  Act 1981). -/
  ordinaryInterest : Nat
  /-- The additional interest attributable to r 36.17(4)(a).

  Modelling choice: r 36.17(4)(a) interest is in addition to ordinary
  interest, subject to the r 36.17(6) overall cap (see
  `total_interest_capped`); so the enhancement is a non-negative top-up. -/
  enhancedInterestTopUp : Nat
  preExpiryCosts : Nat
  postExpiry : PostExpiryCosts
  /-- r 36.17(4)(c) interest on costs. -/
  interestOnCosts : Nat

/-- The claimant's recovery under the ordinary rules: standard costs
throughout. -/
def ClaimantPosition.ordinary (p : ClaimantPosition) : Nat :=
  p.damages + p.ordinaryInterest + p.preExpiryCosts + p.postExpiry.standard

/-- The claimant's recovery under an r 36.17(4) order `e`. -/
def ClaimantPosition.under (p : ClaimantPosition) (e : Enhancement) : Nat :=
  p.damages + p.ordinaryInterest
    + (if e.enhancedInterestFrom.isSome then p.enhancedInterestTopUp else 0)
    + p.preExpiryCosts
    + (if e.indemnityCostsFrom.isSome then p.postExpiry.indemnity else p.postExpiry.standard)
    + (if e.interestOnCosts then p.interestOnCosts else 0)
    + e.additional

/-- **r 36.17(4)**: whatever parts of the r 36.17(4) package the court
orders (some limbs may be found unjust), a claimant who beats or equals
their own offer is at least as well off as under the ordinary rules. -/
theorem enhanced_ge_ordinary (p : ClaimantPosition) (e : Enhancement) : p.ordinary ≤ p.under e := by
  have := p.postExpiry.standard_le
  unfold ClaimantPosition.ordinary ClaimantPosition.under
  split <;> split <;> split <;> omega

/-- **r 36.17(4)(d)**: where the case is decided, there has been no earlier
additional-amount order, the additional amount is not unjust, and at least
10p is awarded, the claimant is strictly better off. -/
theorem enhanced_gt_ordinary (p : ClaimantPosition) (f : JudgmentFacts) (a : Nat)
    (hm : f.moneyAward = some a) (ha : 10 ≤ a) (hd : f.decided = true)
    (hp : f.previousAdditionalOrder = false) (hu : f.unjust.additional = false) :
    p.ordinary < p.under f.enhancement := by
  have hpos : 0 < f.enhancement.additional := by
    simp only [JudgmentFacts.enhancement, JudgmentFacts.additional, hd, hp, hu, hm,
      additionalBase, Option.getD_some]
    exact additionalAmount_pos a ha
  have := p.postExpiry.standard_le
  unfold ClaimantPosition.ordinary ClaimantPosition.under
  split <;> split <;> split <;> omega

/-! ## r 36.18: personal injury claims for future pecuniary loss -/

/-- r 36.18(3)–(4): the content of an offer in a claim including future
pecuniary loss. -/
structure FutureLossOffer where
  /-- (3)(a)–(b): some damages offered as a lump sum ... -/
  hasLumpSum : Bool
  /-- ... and/or future pecuniary loss as periodical payments. -/
  hasPeriodicalPayments : Bool
  /-- (4)(a): the amount of any lump sum is stated. -/
  lumpSumAmountStated : Bool
  /-- (4)(c): what part relates to periodical payments, and (i) their
  amount and duration, (ii) any payments for substantial capital
  purchases and when, (iii) indexation (RPI, another named index, or none). -/
  ppPartStated : Bool := false
  ppAmountAndDuration : Bool := false
  ppCapitalPurchases : Bool := false
  ppIndexation : Bool := false
  /-- (4)(d): that funding is reasonably secure under s 2(4) Damages Act
  1996, or how payments are to be secured. -/
  ppSecurity : Bool := false

/-- r 36.18(4): the offer contains what it must. (4)(b) is optional. -/
abbrev FutureLossOffer.complete (o : FutureLossOffer) : Prop :=
  (o.hasLumpSum = true → o.lumpSumAmountStated = true)
    ∧ (o.hasPeriodicalPayments = true →
        o.ppPartStated = true ∧ o.ppAmountAndDuration = true ∧ o.ppCapitalPurchases = true
          ∧ o.ppIndexation = true ∧ o.ppSecurity = true)

/-- r 36.18(6): an offer of both a lump sum and periodical payments may only
be accepted as a whole. -/
def FutureLossOffer.acceptOnlyAsWhole (o : FutureLossOffer) : Bool := o.hasLumpSum && o.hasPeriodicalPayments

/-- r 36.18(7), r 36.19(5): after accepting an offer including periodical
payments (or provisional damages) the claimant must apply to the court
within 7 days of acceptance. -/
abbrev applicationAfterAcceptanceInTime (cal : Calendar) (accepted d : Date) : Prop :=
  withinDaysAfter cal 7 accepted d

theorem applicationAfterAcceptance_iff (cal : Calendar) (a d : Date) :
    applicationAfterAcceptanceInTime cal a d ↔ a.num ≤ d.num ∧ d.num ≤ a.num + 7 :=
  withinDaysAfter_long cal (by decide) a d

/-- r 36.18(2): in such a claim an offer has the Section I consequences only
if made as a Part 36 offer under this rule. -/
abbrev futureLossConsequences (c : Case) (o : Offer) (f : FutureLossOffer) : Prop :=
  c.validForm o ∧ f.complete

/-! ## r 36.19: provisional damages -/

/-- r 36.19(2)–(3). -/
structure ProvisionalOffer where
  /-- (2) specifies whether a provisional damages award is proposed. -/
  specifiesWhether : Bool
  proposesProvisional : Bool
  /-- (3)(a) the sum is on the assumption that the disease or deterioration
  specified does not occur. -/
  statesAssumption : Bool := false
  /-- (3)(b) further damages must be claimed within a limited period ... -/
  statesCondition : Bool := false
  /-- (3)(c) ... and what that period is. -/
  statesPeriod : Bool := false

abbrev ProvisionalOffer.complete (o : ProvisionalOffer) : Prop :=
  o.specifiesWhether = true ∧
    (o.proposesProvisional = true →
      o.statesAssumption = true ∧ o.statesCondition = true ∧ o.statesPeriod = true)

/-! ## r 36.20: deduction of benefits and lump sum payments -/

/-- r 36.20(3): what a defendant's offer must state, where relevant. -/
inductive BenefitsStatement
  /-- (3)(a): made without regard to liability for recoverable amounts. -/
  | withoutRegard
  /-- (3)(b): intended to include deductible amounts. -/
  | includesDeductibles
  deriving DecidableEq, Repr

/-- A defendant's offer in a case where a payment would be a compensation
payment under s 1(4)(b) or 1A(5)(b) of the 1997 Act (r 36.20(2)). -/
structure BenefitsOffer where
  statement : Option BenefitsStatement
  /-- r 36.20(5): the offeror applied for a certificate before making the
  offer. -/
  certificateAppliedFor : Bool
  /-- The day of the offer and the day the certificate was received. -/
  offerMade : Date
  certificateReceived : Option Date
  /-- r 36.20(6): gross compensation, the deductible amounts (name and
  amount), and net compensation, all in pence. -/
  gross : Nat
  deductibles : List (String × Nat)
  net : Nat
  /-- r 36.20(6)–(7): the day the (6)(b)–(c) particulars were stated (the
  offer day, or a later clarification). -/
  particularsStated : Option Date

namespace BenefitsOffer

def totalDeductibles (b : BenefitsOffer) : Nat := (b.deductibles.map Prod.snd).sum

/-- r 36.20(6)–(7): the particulars were stated in time: with the offer, or,
where the certificate had been applied for but not received when the offer
was made, not more than 7 days after receipt. -/
abbrev particularsInTime (cal : Calendar) (b : BenefitsOffer) : Prop :=
  match b.particularsStated with
  | none => False
  | some s =>
    s = b.offerMade ∨
      (match b.certificateReceived with
        | none => False
        | some r => b.offerMade < r ∧ withinDaysAfter cal 7 r s)

/-- r 36.20(3)–(7): the offer complies. The net figure must be the gross
less the deductible amounts. -/
abbrev complies (cal : Calendar) (b : BenefitsOffer) : Prop :=
  match b.statement with
  | none => False
  | some .withoutRegard => True
  | some .includesDeductibles =>
    b.certificateAppliedFor = true ∧ b.particularsInTime cal ∧ b.net + b.totalDeductibles = b.gross

end BenefitsOffer

/-- **r 36.20(8)**: for r 36.17(1)(a), the claimant fails to beat a
defendant's offer if the judgment, less the deductible amounts identified
in it, is not greater than the net amount offered. -/
def failsToBeatNet (judgment deductiblesInJudgment net : Nat) : Bool :=
  decide (judgment - deductiblesInJudgment ≤ net)

/-- The r 36.20(8) comparison as an r 36.17(2) money comparison. -/
theorem failsToBeatNet_iff (j d n : Nat) :
    failsToBeatNet j d n = (Comparison.ofMoney (j - d) n).failsToBeat := by
  cases h : (Comparison.ofMoney (j - d) n).failsToBeat
  · have := (moreAdvantageous_iff _ _).1 h
    simp [failsToBeatNet]; omega
  · cases h' : failsToBeatNet j d n
    · simp only [failsToBeatNet, decide_eq_false_iff_not] at h'
      have := (moreAdvantageous_iff (j - d) n).2 (by omega)
      rw [h] at this; cases this
    · rfl

/-- r 36.20(9): where further deductible amounts have accrued and the court
gives permission to accept, it may reduce the sum payable by the amount paid
to the claimant since the offer. This is the maximum reduced figure. -/
def reducedPayable (net furtherDeductiblesPaid : Nat) : Nat := net - furtherDeductiblesPaid

/-! ## r 36.21: offeror's costs limited to court fees -/

/-- r 36.21(2): where the offeror's costs are limited to court fees (e.g.
under r 3.14), "costs" in rr 36.13(5)(b), 36.17(3)(a) and 36.17(4)(b) means
50% of the limited costs assessed without the limitation, plus any other
recoverable costs. Amounts are in pence, rounded down. -/
def limitedOfferorCosts (assessedWithoutLimitation otherRecoverable : Nat) : Nat :=
  assessedWithoutLimitation / 2 + otherRecoverable

/-- r 36.21: the limited offeror recovers at least half of the unlimited
assessment, and never more than the whole. -/
theorem limitedOfferorCosts_bounds (a o : Nat) :
    a / 2 + o ≤ limitedOfferorCosts a o ∧ limitedOfferorCosts a o ≤ a + o := by
  unfold limitedOfferorCosts; omega

/-! ## Worked examples -/

section Examples

/-- A defendant offers £100,000 with a relevant period ending 29 January
2024; judgment for £99,999.99: the claimant pays costs from 29 January. -/
example : JudgmentFacts.outcome
    { offeror := .defendant, expiry := Date.ofYMD 2024 1 29,
      comparison := .ofMoney 9999999 10000000, moneyAward := some 9999999 }
    = .defendantCosts (Date.ofYMD 2024 1 29) := by decide

/-- Judgment for £100,000.01 beats it. -/
example : JudgmentFacts.outcome
    { offeror := .defendant, expiry := Date.ofYMD 2024 1 29,
      comparison := .ofMoney 10000001 10000000, moneyAward := some 10000001 }
    = .notApplicable := by decide

/-- A claimant offers to accept £400,000 and recovers £400,000: the full
r 36.17(4) package with an additional amount of £40,000. -/
example : JudgmentFacts.outcome
    { offeror := .claimant, expiry := Date.ofYMD 2024 1 29,
      comparison := .ofMoney 40000000 40000000, moneyAward := some 40000000 }
    = .claimantEnhanced
        { enhancedInterestFrom := some (Date.ofYMD 2024 1 29),
          indemnityCostsFrom := some (Date.ofYMD 2024 1 29),
          interestOnCosts := true, additional := 4000000 } := by decide

/-- A non-money claim (an injunction better than offered), with costs of
£80,000 awarded: the additional amount is 10% of the costs, £8,000. -/
example : JudgmentFacts.outcome
    { offeror := .claimant, expiry := Date.ofYMD 2024 1 29,
      comparison := { money := none, nonMoney := some .gt },
      moneyAward := none, costsAwarded := 8000000 }
    = .claimantEnhanced
        { enhancedInterestFrom := some (Date.ofYMD 2024 1 29),
          indemnityCostsFrom := some (Date.ofYMD 2024 1 29),
          interestOnCosts := true, additional := 800000 } := by decide

/-- r 36.20(8): judgment £50,000 with £8,000 deductible benefits identified,
against a net offer of £42,000: the claimant has not beaten the offer. -/
example : failsToBeatNet 5000000 800000 4200000 = true := by decide

/-- One year's interest on £100,000 at base 5.25% + 10% = 15.25%: £15,250. -/
example : simpleInterest 10000000 (maxEnhancedRate 525) 365 = 1525000 := by decide

end Examples

end Part36
end CPR
