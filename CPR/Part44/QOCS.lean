import CPR.Basic.Date

/-!
# CPR Part 44, Section II: qualified one-way costs shifting (rr 44.13–44.17)

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/44>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-44-general-rules-about-costs>
(page footer "Updated: Sunday, 1 October 2023"). The rule-status table for
the whole Part is in `CPR/Part44/Main.lean`; this file type-checks on its own
and does not import it. `CPR.Part38.Main` imports this file and applies
`Case` to the costs of discontinuance (r 38.6 with r 44.9(1)(c) and
r 44.14(2)).

| Rule | Subject | Status |
|---|---|---|
| r 44.13 | Scope and interpretation | formalised: the three kinds of claim, the pre-action disclosure and r 44.17 exclusions, "claimant" including counterclaimants and additional claimants |
| r 44.14 | Effect of QOCS | formalised: (1) the cap on enforcement without permission, (2) deemed orders count on both sides, (3) only after conclusion and assessment/agreement, (4) set-off (net position), (5) not an unsatisfied judgment |
| r 44.15 | Exceptions: permission not required | formalised: the three strike-out grounds, including (c)(ii) agent acting with the claimant's knowledge |
| r 44.16 | Exceptions: permission required | formalised: (1) fundamental dishonesty, (2)(a) third-party-benefit heads with their carve-outs, (2)(b) non-QOCS claims, "to the extent it considers just"; (3) when an order may be made against the beneficiary |
| r 44.17 | Transitional: pre-commencement funding arrangement | formalised |

The text served reflects the 2023 amendments (S.I. 2023/105 r 24, from
6 April 2023): the r 44.14(1) cap now counts orders for, *and agreements to
pay or settle a claim for*, damages, **costs** and interest in the
claimant's favour; deemed orders count (r 44.14(2)); and set-off is
permitted (r 44.14(4)). (Before those amendments r 44.14(1) counted only
orders for damages and interest.) "Claimant" has included a person making a counterclaim or
additional claim (r 44.13(2)) since 2013.

## Source check

The Section II text on
<https://www.legislation.gov.uk/uksi/1998/3132/part/44> (current to
14 December 2026) is identical to the justice.gov.uk text.
The model includes the S.I. 2023/105 r 1(3) transitional provision ("The amendments
made by rule 24 ... apply only to claims where proceedings are issued on or
after 6th April 2023"), shown on legislation.gov.uk as "(with rule 1(3))"
against each r 44.14 amendment. See `qocs2023Date`, `Case.capFor`,
`Case.enforceableFor` and `Case.enforceableFor_le`. r 44.13(2)
(counterclaimants) dates from 1 April 2013 (S.I. 2013/262).

Money is in **pence** (`Nat`).
-/

namespace CPR
namespace Part44
namespace QOCS

/-! ## r 44.13 and r 44.17: scope -/

/-- The facts that decide whether Section II applies. -/
structure Scope where
  /-- r 44.13(1)(a): the proceedings include a claim for damages for
  personal injuries. -/
  personalInjury : Bool
  /-- r 44.13(1)(b): a claim under the Fatal Accidents Act 1976. -/
  fatalAccidents : Bool
  /-- r 44.13(1)(c): a claim arising out of death or personal injury that
  survives for the estate under s 1(1) of the Law Reform (Miscellaneous
  Provisions) Act 1934. -/
  estateClaim : Bool
  /-- r 44.13(1): an application for pre-action disclosure under s 33 Senior
  Courts Act 1981 or s 52 County Courts Act 1984. -/
  preActionDisclosure : Bool
  /-- r 44.17: the claimant has entered into a pre-commencement funding
  arrangement (as defined in r 48.2). -/
  preCommencementFunding : Bool
  deriving DecidableEq, Repr

/-- r 44.13(1), r 44.17: Section II applies (computable form). -/
def Scope.inScope (s : Scope) : Bool :=
  (s.personalInjury || s.fatalAccidents || s.estateClaim) && !s.preActionDisclosure &&
    !s.preCommencementFunding

/-- r 44.13(1), r 44.17: Section II applies. -/
abbrev Scope.applies (s : Scope) : Prop := s.inScope = true

/-- The capacity in which a person is before the court (r 44.13(2)). -/
inductive Position
  | claimant
  /-- An estate on whose behalf a claim is brought. -/
  | estate
  /-- A person making a counterclaim.

  [QA r44-13-2] r 44.13(2) (unamended since S.I. 2013/262, 1 April 2013)
  ends "and includes a person making a counterclaim or an additional
  claim". The closing words are not limited to a counterclaim or
  additional claim to which Section II applies, so a defendant who
  counterclaims for anything is a "claimant". -/
  | counterclaimant
  /-- A person making an additional claim. -/
  | additionalClaimant
  /-- A party who makes no claim to which Section II applies. -/
  | defendantOnly
  deriving DecidableEq, Repr

/-- r 44.13(2): who is a "claimant" for Section II. -/
def Position.isClaimant : Position → Bool
  | .defendantOnly => false
  | _ => true

/-- **r 44.13(2)**: a person making a counterclaim is a "claimant" for
Section II. [QA r44-13-2] Read literally this is any counterclaim, not only
one for personal injury (e.g. a counterclaim for vehicle damage only).
Modelling choice: the model follows the literal text and does not ask what
the counterclaim is for. -/
example : Position.counterclaimant.isClaimant = true := rfl

/-- [QA r44-13-2] Whether a counterclaim (or additional claim) is itself a
claim to which Section II applies, i.e. one for damages for personal
injuries, under the Fatal Accidents Act 1976 or surviving for an estate
(r 44.13(1)). -/
structure CounterclaimFacts where
  inScope : Bool
  deriving DecidableEq, Repr

/-- [QA r44-13-2] r 44.13(2) as printed: every counterclaimant is a
"claimant", whatever the counterclaim is for. -/
def CounterclaimFacts.isClaimantLiteral (_ : CounterclaimFacts) : Bool :=
  Position.counterclaimant.isClaimant

/-- [QA r44-13-2] The reading with the closing words limited to "a
counterclaim or an additional claim to which this Section applies". -/
def CounterclaimFacts.isClaimantLimited (f : CounterclaimFacts) : Bool := f.inScope

/-- [QA r44-13-2] The two readings differ for a counterclaim outside
Section II (e.g. for vehicle damage only). -/
theorem counterclaim_readings_differ :
    (CounterclaimFacts.mk false).isClaimantLiteral = true ∧
      (CounterclaimFacts.mk false).isClaimantLimited = false := ⟨rfl, rfl⟩

/-- **r 44.17**: a claimant with a pre-commencement funding arrangement has
no QOCS protection, however the claim is framed. -/
theorem pcfa_excluded (s : Scope) (h : s.preCommencementFunding = true) : ¬ s.applies := by
  simp [Scope.applies, Scope.inScope, h]

/-- **r 44.13(1)**: an application for pre-action disclosure is outside
QOCS even in a personal injury case. -/
theorem preaction_disclosure_excluded (s : Scope) (h : s.preActionDisclosure = true) :
    ¬ s.applies := by
  simp [Scope.applies, Scope.inScope, h]

/-! ## r 44.15: exceptions where permission is not required -/

/-- Who engaged in obstructive conduct (r 44.15(c)). -/
inductive Obstructor
  /-- (c)(i). -/
  | claimant
  /-- (c)(ii): a person acting on the claimant's behalf and with the
  claimant's knowledge of such conduct. -/
  | agentWithKnowledge
  /-- A person acting on the claimant's behalf without the claimant's
  knowledge. This person is not within r 44.15(c). -/
  | agentWithoutKnowledge
  deriving DecidableEq, Repr

/-- The ground on which the proceedings were struck out. -/
inductive StrikeOutGround
  /-- r 44.15(a): no reasonable grounds for bringing the proceedings. -/
  | noReasonableGrounds
  /-- r 44.15(b): abuse of the court's process. -/
  | abuseOfProcess
  /-- r 44.15(c): conduct likely to obstruct the just disposal of the
  proceedings. -/
  | obstruction (who : Obstructor)
  /-- Any other ground (e.g. failure to comply with an unless order on
  some other basis). Such a ground is not within r 44.15. -/
  | other
  deriving DecidableEq, Repr

/-- r 44.15: a strike-out on this ground removes the protection without
permission. -/
def StrikeOutGround.qualifies : StrikeOutGround → Bool
  | .noReasonableGrounds | .abuseOfProcess => true
  | .obstruction .claimant | .obstruction .agentWithKnowledge => true
  | .obstruction .agentWithoutKnowledge | .other => false

/-! ## r 44.16: exceptions where permission is required -/

/-- Heads of claim made for the benefit of someone other than the claimant
or a Fatal Accidents Act dependant (r 44.16(2)(a)). -/
inductive ThirdPartyHead
  /-- Carved out: the gratuitous provision of care. -/
  | gratuitousCare
  /-- Carved out: earnings paid by an employer. -/
  | employerPaidEarnings
  /-- Carved out: medical expenses. -/
  | medicalExpenses
  /-- Any other claim made for the financial benefit of another person
  (e.g. a credit hire claim pursued for the hire company). -/
  | other
  deriving DecidableEq, Repr

/-- The facts that may engage r 44.16. -/
structure Rule44_16 where
  /-- r 44.16(1): the claim is found, on the balance of probabilities, to be
  fundamentally dishonest. -/
  fundamentallyDishonest : Bool
  /-- r 44.16(2)(a): heads of claim made for the benefit of others. -/
  thirdPartyHeads : List ThirdPartyHead
  /-- r 44.16(2)(b): a claim is made for the claimant's benefit other than a
  claim to which Section II applies (a "mixed" claim). -/
  nonQocsClaim : Bool
  deriving DecidableEq, Repr

/-- r 44.16(2)(a) is engaged. -/
def Rule44_16.ground2a (r : Rule44_16) : Bool := r.thirdPartyHeads.contains .other

/-- r 44.16(2) is engaged. -/
def Rule44_16.ground2 (r : Rule44_16) : Bool := r.ground2a || r.nonQocsClaim

/-- **r 44.16(2)(a)**: a claim for gratuitous care, employer-paid earnings
and medical expenses paid for by others never engages the exception. -/
theorem carved_out_heads :
    (⟨false, [.gratuitousCare, .employerPaidEarnings, .medicalExpenses], false⟩ :
      Rule44_16).ground2 = false := rfl

/-- The permission the court has given under r 44.16. -/
inductive Permission
  | none
  /-- Permission to enforce to the full extent. -/
  | full
  /-- r 44.16(2): permission up to a stated amount (pence), "to the extent
  it considers just". -/
  | upTo (pence : Nat)
  deriving DecidableEq, Repr

/-- r 44.16(3): where (2)(a) applies, the court may (subject to r 46.2,
non-party costs orders) order costs against a person other than the claimant
for whose financial benefit all or part of the claim was made. -/
abbrev mayOrderAgainstBeneficiary (r : Rule44_16) (beneficiaryIsOther : Bool) : Prop :=
  r.ground2a = true ∧ beneficiaryIsOther = true

/-! ## r 44.14: the effect of QOCS -/

/-- What a sum in the claimant's favour is for (r 44.14(1)). -/
inductive AwardKind | damages | costs | interest
  deriving DecidableEq, Repr

/-- An order for, or agreement to pay or settle a claim for, damages, costs
or interest in the claimant's favour. -/
structure Award where
  kind : AwardKind
  /-- Pence. -/
  amount : Nat
  /-- An agreement rather than an order (2023 amendment). -/
  byAgreement : Bool
  /-- A deemed order under r 44.9 (r 44.14(2)), e.g. on acceptance of a
  Part 36 offer. -/
  deemed : Bool
  deriving DecidableEq, Repr

/-- An order for costs against the claimant (possibly deemed, r 44.14(2)). -/
structure OrderAgainst where
  /-- Pence. -/
  amount : Nat
  deemed : Bool
  deriving DecidableEq, Repr

/-- Sum of a list of amounts. -/
def sum (l : List Nat) : Nat := l.foldr (· + ·) 0

/-- A QOCS case at the point a defendant seeks to enforce. -/
structure Case where
  scope : Scope
  orders : List OrderAgainst
  awards : List Award
  /-- r 44.14(3): the proceedings have been concluded. -/
  concluded : Bool
  /-- r 44.14(3): the costs have been assessed or agreed. -/
  assessedOrAgreed : Bool
  /-- r 44.15: the ground on which the proceedings were struck out, if
  they were. -/
  struckOut : Option StrikeOutGround
  r44_16 : Rule44_16
  permission : Permission
  deriving DecidableEq, Repr

/-- The aggregate of costs orders against the claimant (r 44.14(1)). -/
def Case.totalAgainst (c : Case) : Nat := sum (c.orders.map OrderAgainst.amount)

/-- **The r 44.14(1) cap**: the aggregate of orders for, and agreements to
pay or settle a claim for, damages, costs and interest in the claimant's
favour, deemed orders included (r 44.14(2)). -/
def Case.cap (c : Case) : Nat := sum (c.awards.map Award.amount)

/-- r 44.15 applies. -/
def Case.struckOutQualifies (c : Case) : Bool :=
  match c.struckOut with
  | some g => g.qualifies
  | none => false

/-- The amount the court has permitted under r 44.16.

Modelling choice: permission under r 44.16(1) (fundamental dishonesty) is
"to the full extent", so any grant on that ground is treated as full; under
r 44.16(2) the court may limit it to the extent it considers just. Permission
given where no r 44.16 ground is made out has no effect. -/
def Case.permitted (c : Case) : Nat :=
  if c.r44_16.fundamentallyDishonest && c.permission != .none then c.totalAgainst
  else if c.r44_16.ground2 then
    match c.permission with
    | .none => 0
    | .full => c.totalAgainst
    | .upTo p => min c.totalAgainst p
  else 0

/-- No exception in rr 44.15–44.16 is made out (the claimant keeps full
protection). -/
abbrev Case.noException (c : Case) : Prop :=
  c.struckOutQualifies = false ∧ c.r44_16.fundamentallyDishonest = false ∧
    c.r44_16.ground2 = false

/-- **The amount the defendant may enforce** against the claimant.

Modelling choice: the r 44.14(3) timing condition (proceedings concluded,
costs assessed or agreed) is applied to all enforcement under Section II,
including under the rr 44.15–44.16 exceptions; outside Section II the
ordinary rules apply and the whole sum is enforceable. -/
def Case.enforceable (c : Case) : Nat :=
  if !c.scope.inScope then c.totalAgainst
  else if !(c.concluded && c.assessedOrAgreed) then 0
  else if c.struckOutQualifies then c.totalAgainst
  else max (min c.totalAgainst c.cap) c.permitted

theorem Case.permitted_le (c : Case) : c.permitted ≤ c.totalAgainst := by
  unfold Case.permitted
  split
  · exact Nat.le_refl _
  · split
    · split
      · exact Nat.zero_le _
      · exact Nat.le_refl _
      · exact Nat.min_le_left _ _
    · exact Nat.zero_le _

/-- The enforceable amount is never more than the costs orders themselves. -/
theorem Case.enforceable_le_total (c : Case) : c.enforceable ≤ c.totalAgainst := by
  have := c.permitted_le
  unfold Case.enforceable
  split
  · exact Nat.le_refl _
  · split
    · exact Nat.zero_le _
    · split
      · exact Nat.le_refl _
      · omega

theorem Case.permitted_zero (c : Case) (h : c.noException) : c.permitted = 0 := by
  obtain ⟨-, h1, h2⟩ := h
  simp [Case.permitted, h1, h2]

/-- In scope and not struck out on a r 44.15 ground, the enforceable amount
is at most the cap-limited amount or what the court has permitted under
r 44.16, whichever is more. -/
theorem Case.enforceable_le_of (c : Case) (hs : c.scope.applies)
    (hso : c.struckOutQualifies = false) :
    c.enforceable ≤ max (min c.totalAgainst c.cap) c.permitted := by
  unfold Case.enforceable
  simp only [hs, hso, Bool.not_true, Bool.false_eq_true, ite_false]
  split
  · exact Nat.zero_le _
  · exact Nat.le_refl _

/-- **r 44.14(1)**: where no exception applies, the defendant can enforce no
more than the aggregate of damages, interest and costs ordered or agreed in
the claimant's favour. -/
theorem Case.enforceable_le_cap (c : Case) (hs : c.scope.applies) (h : c.noException) :
    c.enforceable ≤ c.cap := by
  have h1 := c.enforceable_le_of hs h.1
  rw [c.permitted_zero h] at h1
  omega

/-- **r 44.14(1)**: a protected claimant who recovers nothing can have nothing
enforced against them. -/
theorem Case.nothing_recovered (c : Case) (hs : c.scope.applies) (h : c.noException)
    (h0 : c.cap = 0) : c.enforceable = 0 := by
  have := c.enforceable_le_cap hs h
  omega

/-- **r 44.14(1), (4)**: a protected claimant is never out of pocket: what is
enforced (by set-off or otherwise) comes out of what the claimant is awarded,
leaving `cap - enforceable ≥ 0`. -/
theorem Case.never_out_of_pocket (c : Case) (hs : c.scope.applies) (h : c.noException) :
    (c.cap - c.enforceable) + c.enforceable = c.cap := by
  have := c.enforceable_le_cap hs h
  omega

/-- **r 44.14(1)**: up to the cap, enforcement is in full and needs no
permission. -/
theorem Case.enforceable_eq_min (c : Case) (hs : c.scope.applies) (h : c.noException)
    (hc : c.concluded = true) (ha : c.assessedOrAgreed = true) :
    c.enforceable = min c.totalAgainst c.cap := by
  have hp := c.permitted_zero h
  simp only [Case.enforceable, hs, hc, ha, h.1, hp, Bool.not_true, Bool.and_self,
    Bool.false_eq_true, ite_false]
  omega

/-- **r 44.14(3)**: nothing is enforceable before the proceedings are
concluded and the costs assessed or agreed. -/
theorem Case.not_before_conclusion (c : Case) (hs : c.scope.applies)
    (h : c.concluded = false ∨ c.assessedOrAgreed = false) : c.enforceable = 0 := by
  rcases h with h | h <;> simp [Case.enforceable, hs, h]

/-- **r 44.15**: after a strike-out on a listed ground, the orders are
enforceable in full without permission. -/
theorem Case.struck_out_full (c : Case) (g : StrikeOutGround) (hg : g.qualifies = true)
    (h : c.struckOut = some g) (hc : c.concluded = true) (ha : c.assessedOrAgreed = true) :
    c.enforceable = c.totalAgainst := by
  unfold Case.enforceable
  split
  · rfl
  · simp [hc, ha, Case.struckOutQualifies, h, hg]

/-- **r 44.15(c)(ii)**: obstruction by an agent acting without the claimant's
knowledge is not a listed ground. -/
theorem agent_without_knowledge :
    (StrikeOutGround.obstruction .agentWithoutKnowledge).qualifies = false := rfl

/-- **r 44.16(1)**: a finding of fundamental dishonesty alone, without the
court's permission, does not lift the cap. -/
theorem Case.dishonesty_needs_permission (c : Case) (hs : c.scope.applies)
    (hso : c.struckOutQualifies = false) (hg : c.r44_16.ground2 = false)
    (hp : c.permission = .none) : c.enforceable ≤ c.cap := by
  have hperm : c.permitted = 0 := by simp [Case.permitted, hp, hg]
  have h1 := c.enforceable_le_of hs hso
  rw [hperm] at h1
  omega

/-- **r 44.16(1)**: with a finding of fundamental dishonesty and permission,
the orders are enforceable in full. -/
theorem Case.dishonesty_with_permission (c : Case) (hs : c.scope.applies)
    (hd : c.r44_16.fundamentallyDishonest = true) (hp : c.permission ≠ .none)
    (hc : c.concluded = true) (ha : c.assessedOrAgreed = true) :
    c.enforceable = c.totalAgainst := by
  have hperm : c.permitted = c.totalAgainst := by
    simp [Case.permitted, hd, hp]
  unfold Case.enforceable
  simp only [hs, hc, ha, hperm, Bool.not_true, Bool.and_self, Bool.false_eq_true, ite_false]
  split
  · rfl
  · omega

/-- **r 44.16(2)**: permission limited to what the court considers just
never lets the defendant enforce more than that, beyond the cap. -/
theorem Case.mixed_limited (c : Case) (hs : c.scope.applies) (hso : c.struckOutQualifies = false)
    (hd : c.r44_16.fundamentallyDishonest = false) (p : Nat) (hp : c.permission = .upTo p) :
    c.enforceable ≤ max c.cap p := by
  have hperm : c.permitted ≤ p := by
    unfold Case.permitted
    simp only [hd, Bool.false_and, Bool.false_eq_true, ite_false, hp]
    split
    · exact Nat.min_le_right _ _
    · exact Nat.zero_le _
  have h1 := c.enforceable_le_of hs hso
  omega

/-- **r 44.13(1), r 44.17**: outside Section II the whole of the orders is
enforceable under the ordinary rules. -/
theorem Case.outside_scope (c : Case) (hs : ¬ c.scope.applies) :
    c.enforceable = c.totalAgainst := by
  simp only [Scope.applies, Bool.not_eq_true] at hs
  simp [Case.enforceable, hs]

/-! ## Transitional: S.I. 2023/105 r 1(3)

The 2023 amendments to r 44.14 (S.I. 2023/105 r 24) "apply
only to claims where proceedings are issued on or after 6th April 2023"
(r 1(3) of that instrument). For earlier proceedings r 44.14(1) in its
pre-2023 form caps enforcement at the aggregate of "orders for damages and
interest made in favour of the claimant": agreements and costs orders do not
count. -/

/-- 6 April 2023: proceedings issued on or after this date get the amended
r 44.14. -/
def qocs2023Date : Date := Date.ofYMD 2023 4 6

/-- The pre-2023 cap: orders (not agreements) for damages and interest
only. -/
def Case.capPre2023 (c : Case) : Nat :=
  sum ((c.awards.filter (fun a => a.kind != .costs && !a.byAgreement)).map Award.amount)

/-- The cap for proceedings issued on `issued`. -/
def Case.capFor (c : Case) (issued : Date) : Nat :=
  if issued.num < qocs2023Date.num then c.capPre2023 else c.cap

/-- The enforceable amount for proceedings issued on `issued` (as
`Case.enforceable`, with the cap for the date of issue).

Modelling choice: r 44.14(2)–(4) as inserted in 2023 do not apply to
earlier proceedings either; the only one that changes the arithmetic here is
the cap, so only the cap is varied. -/
def Case.enforceableFor (c : Case) (issued : Date) : Nat :=
  if !c.scope.inScope then c.totalAgainst
  else if !(c.concluded && c.assessedOrAgreed) then 0
  else if c.struckOutQualifies then c.totalAgainst
  else max (min c.totalAgainst (c.capFor issued)) c.permitted

theorem sum_filter_le (p : Award → Bool) (l : List Award) :
    sum ((l.filter p).map Award.amount) ≤ sum (l.map Award.amount) := by
  induction l with
  | nil => simp [sum]
  | cons a l ih =>
    simp only [List.filter_cons]
    split <;> simp only [List.map_cons, sum, List.foldr_cons] at * <;> omega

theorem Case.capPre2023_le (c : Case) : c.capPre2023 ≤ c.cap := sum_filter_le _ _

/-- Proceedings issued on or after 6 April 2023 are governed by the current
r 44.14. -/
theorem Case.enforceableFor_current (c : Case) (issued : Date)
    (h : qocs2023Date.num ≤ issued.num) : c.enforceableFor issued = c.enforceable := by
  have : ¬ issued.num < qocs2023Date.num := by omega
  simp [Case.enforceableFor, Case.enforceable, Case.capFor, this]

/-- The 2023 amendments can only increase what a defendant may enforce:
for any date of issue, enforcement is at most the current-rules amount. -/
theorem Case.enforceableFor_le (c : Case) (issued : Date) :
    c.enforceableFor issued ≤ c.enforceable := by
  have hc : c.capFor issued ≤ c.cap := by
    unfold Case.capFor; split
    · exact c.capPre2023_le
    · exact Nat.le_refl _
  unfold Case.enforceableFor Case.enforceable
  split
  · exact Nat.le_refl _
  · split
    · exact Nat.le_refl _
    · split
      · exact Nat.le_refl _
      · have h1 : min c.totalAgainst (c.capFor issued) ≤ min c.totalAgainst c.cap := by
          simp only [Nat.min_def]; split <;> split <;> omega
        omega

/-- r 44.14(5): an order enforced only to the extent permitted by r 44.14(1)
is not recorded as an unsatisfied or outstanding judgment. -/
def recordedAsUnsatisfied (enforcedOnlyToCap : Bool) (otherwiseRecorded : Bool) : Bool :=
  !enforcedOnlyToCap && otherwiseRecorded

/-! ## Worked examples -/

/-- A personal injury claim in scope. -/
def piScope : Scope := ⟨true, false, false, false, false⟩

/-- The claimant has orders for £10,000 damages and £500 interest, and a
deemed order for £6,000 costs (r 44.9(1)(c) with r 38.6: the defendant
discontinued a counterclaim). The defendant has an order for £20,000 costs
against the claimant (e.g. costs of an unsuccessful issue). The amount
enforceable without permission is £16,500. -/
def example1 : Case :=
  ⟨piScope, [⟨2000000, false⟩],
    [⟨.damages, 1000000, false, false⟩, ⟨.interest, 50000, false, false⟩,
     ⟨.costs, 600000, false, true⟩],
    true, true, none, ⟨false, [], false⟩, .none⟩

example : example1.enforceable = 1650000 := by decide

/-- Before the costs are assessed or agreed, nothing is enforceable. -/
example : ({ example1 with assessedOrAgreed := false } : Case).enforceable = 0 := by decide

/-- If the claim fails entirely, nothing is enforceable. -/
example : ({ example1 with awards := [] } : Case).enforceable = 0 := by decide

/-- If the claim is struck out as an abuse of process, the £20,000 is
enforceable in full. -/
example : ({ example1 with awards := [], struckOut := some .abuseOfProcess } : Case).enforceable
    = 2000000 := by decide

/-- If the claim is found fundamentally dishonest but the court has not yet
given permission, enforcement is still capped. -/
example : ({ example1 with awards := [], r44_16 := ⟨true, [], false⟩ } : Case).enforceable = 0 := by
  decide

/-- With permission, the order is enforceable in full. -/
example : ({ example1 with awards := [], r44_16 := ⟨true, [], false⟩, permission := .full } :
    Case).enforceable = 2000000 := by decide

/-- A credit-hire head pursued for a hire company: the court permits
enforcement up to £5,000 as just. -/
def creditHire : Case :=
  { example1 with awards := [], r44_16 := ⟨false, [.other], false⟩, permission := .upTo 500000 }

example : creditHire.enforceable = 500000 := by decide

/-- What a costs order against a party is enforceable for, given whether
that party is a "claimant" for Section II (r 44.13(2)): Section II limits
enforcement against a claimant only. -/
def enforceableAgainst (isClaimant : Bool) (c : Case) : Nat :=
  if isClaimant then c.enforceable else c.totalAgainst

/-- [QA r44-13-2] A defendant loses a personal injury claim brought against
it and is ordered to pay £20,000 costs; on its counterclaim for vehicle
damage only it recovers £1,500. -/
def vehicleCounterclaim : Case :=
  ⟨piScope, [⟨2000000, false⟩], [⟨.damages, 150000, false, false⟩],
    true, true, none, ⟨false, [], false⟩, .none⟩

/-- [QA r44-13-2] On the literal reading the counterclaiming defendant is a
"claimant", so the £20,000 order (costs of the personal injury claim it
lost) is enforceable without permission only up to its own £1,500
recovery; on the limited reading it is enforceable in full. -/
theorem vehicle_counterclaim_consequence :
    enforceableAgainst (CounterclaimFacts.mk false).isClaimantLiteral vehicleCounterclaim
        = 150000 ∧
      enforceableAgainst (CounterclaimFacts.mk false).isClaimantLimited vehicleCounterclaim
        = 2000000 := by decide

/-- `example1` in proceedings issued on 3 April 2023 (before the 2023
amendments): the £6,000 deemed costs order does not count towards the cap,
so only £10,500 is enforceable. In proceedings issued on 6 April 2023,
£16,500 is enforceable. -/
example : example1.enforceableFor (Date.ofYMD 2023 4 3) = 1050000 := by decide
example : example1.enforceableFor (Date.ofYMD 2023 4 6) = 1650000 := by decide

end QOCS
end Part44
end CPR
