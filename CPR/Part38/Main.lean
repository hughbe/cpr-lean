import CPR.Part03.Main
import CPR.Part06.Service
import CPR.Part44.QOCS

/-!
# CPR Part 38: Discontinuance

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/38>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part38>
(page "Updated: Sunday, 1 October 2023").

| Rule | Subject | Status |
|---|---|---|
| r 38.1 | Scope; abandoning one of several remedies is not discontinuance | formalised |
| r 38.2 | Right to discontinue; when permission or consent is needed | formalised |
| r 38.3 | Procedure: file and serve notice; contents; Form N279 | formalised |
| r 38.4 | Application to set aside a notice: not more than 28 days after service | formalised |
| r 38.5 | When discontinuance takes effect (no permission needed) | formalised |
| r 38.6 | Liability for costs | formalised (computable liability in pence); in a claim within Section II of Part 44 the liability is a costs order against the claimant (deemed by r 44.9(1)(c)) subject to qualified one-way costs shifting (`Part44.QOCS.Case`) |
| r 38.7 | Permission for a subsequent claim | formalised: when permission is needed, (2) claim proceeds only with permission, (4)–(5) route, (6) no acknowledgment until permission; (3), the defendant's duty to inform the court whether permission is said to be needed, is not modelled |
| r 38.8 | Stay of the remainder where costs unpaid within 14 days | formalised (when the power exists) |

Counts: 8 formalised, 0 partial, 0 structural, 0 omitted.

Tracks come from `CPR.Track`. Qualified one-way costs shifting
(rr 44.13–44.17) comes from `Part44.QOCS.Case` (`CPR.Part44.QOCS`). The facts
supplied by Part 25 (interim remedies) and by the rest of Part 44 are inputs:
`CPR.Part44.Orders` imports this file, so this file does not import it.

## Source check

The legislation.gov.uk text,
<https://www.legislation.gov.uk/uksi/1998/3132/part/38>, is "up to date with
all changes known to be in force on or before 14 December 2026"; the only
outstanding changes listed are rr 77.1A(c) and 77.2A, S.I. 2026/97, outside
this Part. There are no differences of substance. The justice.gov.uk page
(1 October 2023) already carries the 2023 amendments (S.I. 2023/105 r 21:
"claim" includes a cause of action or part of one, r 38.1(1); "At any
time", r 38.2(1); r 38.2(3) omitted; "discontinued part", r 38.6(2)(a);
substituted r 38.7; and S.I. 2023/788 r 20: "against one or more
defendants", r 38.2(1); Form N279, r 38.3(5)). No amendment to Part 38 after
1 October 2023 is recorded. r 38.6 itself says nothing about QOCS; the
link is through Part 44 (r 44.9(1)(c) deems a costs order on a r 38.6
liability, and r 44.14(2) brings deemed orders within the r 44.14(1) cap).

* [QA b3-part38] justice.gov.uk prints r 38.5(2) without "the" ("claim is
  brought") and prints the label of r 38.7(1)(a) as "(a )they".

## Points in the official text

The same on both sites:

* [QA r38-7-2] r 38.7(2) ends "shall be included in the claim form and claim
  will proceed only if permission is granted", with no "the" before "claim
  will proceed" (r 38.7 as substituted by S.I. 2023/105 r 21(7), 6 April
  2023). See `SubsequentClaim.mayProceed`.
-/

namespace CPR
namespace Part38

open Date Part02

/-! ## r 38.1: scope -/

/-- What a claimant does with a claim (r 38.1). -/
structure Abandonment where
  /-- The claim (cause of action, or part of one) is given up in whole or
  part. -/
  causeOfActionDropped : Bool
  /-- The number of remedies claimed, and how many are abandoned. -/
  remediesClaimed : Nat
  remediesAbandoned : Nat
  deriving DecidableEq, Repr

/-- r 38.1(2): a claimant who claims more than one remedy, abandons some and
continues with the others is not discontinuing (Part 17 amendment applies
instead). Otherwise, dropping a cause of action or part of one is a
discontinuance (r 38.1(1)).

Modelling choice: an `Abandonment` describes one step by the claimant. A
step in which some of several remedies are abandoned and the others are
continued is treated as within r 38.1(2) whatever the value of
`causeOfActionDropped`. -/
abbrev Abandonment.isDiscontinuance (a : Abandonment) : Prop :=
  a.causeOfActionDropped = true ∧
    ¬ (2 ≤ a.remediesClaimed ∧ 1 ≤ a.remediesAbandoned ∧ a.remediesAbandoned < a.remediesClaimed)

/-- **r 38.1(2)**: dropping a claim for damages while pursuing an injunction
on the same cause of action is an amendment, not a discontinuance. -/
example : ¬ (⟨true, 2, 1⟩ : Abandonment).isDiscontinuance := by decide

/-! ## r 38.2: the right to discontinue -/

/-- The facts that restrict the right to discontinue (r 38.2(2)). -/
structure Restrictions where
  /-- (a)(i) the court has granted an interim injunction in relation to the
  claim. -/
  interimInjunction : Bool
  /-- (a)(ii) any party has given an undertaking to the court. -/
  undertakingToCourt : Bool
  /-- (b) the claimant has received an interim payment (voluntary or under
  Part 25). -/
  interimPaymentReceived : Bool
  /-- (b)(i) the paying defendant consents in writing. -/
  payerConsentsInWriting : Bool
  /-- (c) there is more than one claimant. -/
  severalClaimants : Bool
  /-- (c)(i) every other claimant consents in writing. -/
  otherClaimantsConsentInWriting : Bool
  /-- The court gives permission. -/
  courtPermission : Bool
  deriving DecidableEq, Repr

/-- r 38.2(2)(a): the court's permission is the only route. -/
abbrev Restrictions.needsCourtPermission (r : Restrictions) : Prop :=
  r.interimInjunction = true ∨ r.undertakingToCourt = true

/-- r 38.2: the claimant may discontinue (all or part of the claim, against
one or more defendants). The right exists "At any time" (r 38.2(1)), so no
date enters into it. -/
abbrev Restrictions.mayDiscontinue (r : Restrictions) : Prop :=
  (r.needsCourtPermission → r.courtPermission = true) ∧
    (r.interimPaymentReceived = true →
      r.payerConsentsInWriting = true ∨ r.courtPermission = true) ∧
    (r.severalClaimants = true →
      r.otherClaimantsConsentInWriting = true ∨ r.courtPermission = true)

/-- Whether any consent or permission is needed at all. -/
abbrev Restrictions.unrestricted (r : Restrictions) : Prop :=
  r.interimInjunction = false ∧ r.undertakingToCourt = false ∧
    r.interimPaymentReceived = false ∧ r.severalClaimants = false

/-- **r 38.2(1)**: a sole claimant with no interim injunction, undertaking or
interim payment may discontinue as of right, without consent or permission. -/
theorem Restrictions.as_of_right (r : Restrictions) (h : r.unrestricted) : r.mayDiscontinue := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨?_, ?_, ?_⟩
  · rintro (h | h) <;> simp_all
  · intro h; simp_all
  · intro h; simp_all

/-- **r 38.2(2)(a)**: where an interim injunction has been granted, consent
from the other parties is never enough; only the court's permission is. -/
theorem Restrictions.injunction_needs_court (r : Restrictions)
    (hi : r.interimInjunction = true) (hp : r.courtPermission = false) : ¬ r.mayDiscontinue :=
  fun h => by have := h.1 (.inl hi); simp_all

/-- **r 38.2(2)(b)**: a claimant who has had an interim payment cannot
discontinue without the paying defendant's written consent or permission. -/
theorem Restrictions.interim_payment_needs_consent (r : Restrictions)
    (hi : r.interimPaymentReceived = true) (hc : r.payerConsentsInWriting = false)
    (hp : r.courtPermission = false) : ¬ r.mayDiscontinue := by
  rintro ⟨-, h, -⟩
  rcases h hi with h | h <;> simp_all

/-- **r 38.2(2)(c)**: one of several claimants needs every other claimant's
written consent or permission. -/
theorem Restrictions.co_claimant_consent (r : Restrictions)
    (hs : r.severalClaimants = true) (hc : r.otherClaimantsConsentInWriting = false)
    (hp : r.courtPermission = false) : ¬ r.mayDiscontinue := by
  rintro ⟨-, -, h⟩
  rcases h hs with h | h <;> simp_all

/-- The court's permission satisfies every limb of r 38.2(2). -/
theorem Restrictions.permission_suffices (r : Restrictions) (hp : r.courtPermission = true) :
    r.mayDiscontinue :=
  ⟨fun _ => hp, fun _ => .inr hp, fun _ => .inr hp⟩

/-! ## r 38.3: procedure -/

/-- A notice of discontinuance and the steps taken with it. -/
structure Notice where
  /-- r 38.3(1)(a): filed. -/
  filed : Bool
  /-- Every other party to the proceedings (identifiers). -/
  otherParties : List Nat
  /-- r 38.3(1)(b): the parties served with a copy. -/
  servedOn : List Nat
  /-- r 38.3(2): states that it has been served on every other party. -/
  statesServiceOnAll : Bool
  /-- r 38.3(3): a consent of another party is needed (r 38.2(2)(b)–(c)). -/
  consentNeeded : Bool
  /-- r 38.3(3): a copy of the necessary consent is attached. -/
  consentAttached : Bool
  /-- r 38.3(4): there is more than one defendant. -/
  severalDefendants : Bool
  /-- r 38.3(4): it specifies against which defendants the claim is
  discontinued. -/
  specifiesDefendants : Bool
  /-- r 38.3(5): it is in Form N279. -/
  formN279 : Bool
  /-- r 38.3(5): the court permits another form. -/
  courtPermitsOtherForm : Bool
  deriving DecidableEq, Repr

/-- r 38.3: the procedural requirements are met. -/
abbrev Notice.compliant (n : Notice) : Prop :=
  n.filed = true ∧ (∀ p ∈ n.otherParties, p ∈ n.servedOn) ∧ n.statesServiceOnAll = true ∧
    (n.consentNeeded = true → n.consentAttached = true) ∧
    (n.severalDefendants = true → n.specifiesDefendants = true) ∧
    (n.formN279 = true ∨ n.courtPermitsOtherForm = true)

/-- r 38.3(1)(b): a notice not served on some other party (a co-defendant
against whom the claim continues, say) does not comply. -/
theorem Notice.must_serve_all (n : Notice) (p : Nat) (hp : p ∈ n.otherParties)
    (hs : p ∉ n.servedOn) : ¬ n.compliant :=
  fun h => hs (h.2.1 p hp)

/-! ## r 38.4: application to set aside a notice -/

/-- r 38.4: a defendant's application to set aside a notice of
discontinuance. -/
structure SetAsideApplication where
  /-- The date the notice was served on this defendant. -/
  noticeServed : Date
  /-- The date of the application. -/
  appliedOn : Date
  /-- The discontinuance was with the court's permission. -/
  courtGavePermission : Bool
  deriving DecidableEq, Repr

/-- r 38.4(1)–(2): the defendant may apply where the claimant discontinued
under r 38.2(1), and not "more than 28 days after" the date the notice was
served on that defendant.

Modelling choice: "discontinues under rule 38.2(1)" is read as excluding a
discontinuance for which the court gave permission (the defendant's remedy
then lies against the order), but including one made with a co-claimant's or
paying defendant's written consent. -/
abbrev SetAsideApplication.mayApply (a : SetAsideApplication) : Prop :=
  a.courtGavePermission = false ∧ a.appliedOn.num ≤ a.noticeServed.num + 28

/-- r 38.4(2) and r 2.8: for an application made on or after service, "not
more than 28 days after" coincides with "within 28 days after". -/
theorem SetAsideApplication.window_iff (cal : Calendar) (a : SetAsideApplication)
    (hafter : a.noticeServed.num ≤ a.appliedOn.num) :
    a.appliedOn.num ≤ a.noticeServed.num + 28 ↔ withinDaysAfter cal 28 a.noticeServed a.appliedOn := by
  rw [withinDaysAfter_long cal (by decide)]
  omega

/-- **r 38.4(2)**: an application made on the 29th day after service or later
can never be made under r 38.4. -/
theorem SetAsideApplication.late_barred (a : SetAsideApplication)
    (h : a.noticeServed.num + 28 < a.appliedOn.num) : ¬ a.mayApply := by
  rintro ⟨-, h'⟩; omega

/-- Dated example. A notice of discontinuance is sent by first class post on
Friday 20 December 2024. By r 6.26 it is deemed served on the second day
after posting if a business day, else the next business day: Sunday 22
December is not, so service is Monday 23 December 2024. -/
example : Part06.deemedServiceOther Calendar.englandWales .firstClassPost
    (Part06.Instant.at (Date.ofYMD 2024 12 20) 15 0) = some (Date.ofYMD 2024 12 23) := by decide

/-- ... and the last day to apply to set it aside is Monday 20 January 2025;
an application on Tuesday 21 January is too late. -/
example : (⟨Date.ofYMD 2024 12 23, Date.ofYMD 2025 1 20, false⟩ : SetAsideApplication).mayApply := by
  decide
example : ¬ (⟨Date.ofYMD 2024 12 23, Date.ofYMD 2025 1 21, false⟩ : SetAsideApplication).mayApply := by
  decide

/-! ## r 38.5: when discontinuance takes effect -/

/-- r 38.5(1): discontinuance (not needing permission) takes effect against a
defendant on the date the notice is served on that defendant. With several
defendants it can therefore take effect on different days. -/
def effectiveDate (servedOnThisDefendant : Date) : Date := servedOnThisDefendant

/-- r 38.5(2): on day `d` the claim has been brought to an end as against the
defendant, subject to r 38.4 (if the notice is set aside the claim revives). -/
abbrev claimEndedAgainst (servedOn : Date) (noticeSetAside : Bool) (d : Date) : Prop :=
  (effectiveDate servedOn).num ≤ d.num ∧ noticeSetAside = false

/-- r 38.5(3): ending the claim does not affect proceedings to deal with any
question of costs. In the model, costs proceedings remain available whether
or not the claim has ended. -/
abbrev costsProceedingsAvailable (_servedOn : Date) (_d : Date) : Prop := True

/-- **r 38.5(1)–(2)**: before the notice is served on a defendant the claim
against that defendant continues, even if it was filed earlier. -/
theorem not_ended_before_service (servedOn d : Date) (s : Bool) (h : d.num < servedOn.num) :
    ¬ claimEndedAgainst servedOn s d := by
  rintro ⟨h', -⟩; simp only [effectiveDate] at h'; omega

/-- **r 38.5(2) "subject to rule 38.4"**: a notice that is set aside never
ends the claim. -/
theorem set_aside_revives (servedOn d : Date) : ¬ claimEndedAgainst servedOn true d := by
  rintro ⟨-, h⟩; cases h

/-! ## r 38.6: liability for costs -/

/-- A head of costs incurred by a defendant against whom the claimant
discontinues. -/
structure CostItem where
  incurredOn : Date
  /-- pence -/
  amount : Nat
  /-- r 38.6(2)(a): it relates to the discontinued part of the proceedings. -/
  relatesToDiscontinuedPart : Bool
  deriving DecidableEq, Repr

/-- The facts relevant to r 38.6. -/
structure CostsCase where
  /-- Date the notice of discontinuance was served on the defendant. -/
  noticeServed : Date
  /-- r 38.6(2): the proceedings are only partly discontinued. -/
  partlyDiscontinued : Bool
  /-- r 38.6(3): the track to which the claim is allocated (`none` if not
  allocated). -/
  allocatedTrack : Option Track
  /-- r 38.6(1) applies "Unless the court orders otherwise". This is the
  sum the court has ordered instead (pence), if it has. -/
  courtOrderedSum : Option Nat
  items : List CostItem
  deriving DecidableEq, Repr

/-- Whether an item falls within r 38.6(1)–(2)(a): incurred on or before the
date of service and, on a partial discontinuance, relating to the
discontinued part. -/
def CostsCase.within (c : CostsCase) (i : CostItem) : Bool :=
  decide (i.incurredOn.num ≤ c.noticeServed.num) &&
    (!c.partlyDiscontinued || i.relatesToDiscontinuedPart)

/-- The sum of the item amounts. -/
def total (l : List CostItem) : Nat := (l.map CostItem.amount).foldr (· + ·) 0

/-- The default r 38.6 liability (pence) before any contrary order. -/
def CostsCase.defaultLiability (c : CostsCase) : Nat := total (c.items.filter c.within)

/-- r 38.6: the claimant's liability for the defendant's costs (pence), or
`none` where r 38.6 does not apply because the claim is allocated to the
small claims track (r 38.6(3); the small claims costs rules govern
instead). -/
def CostsCase.liability (c : CostsCase) : Option Nat :=
  if c.allocatedTrack = some .smallClaims then none
  else match c.courtOrderedSum with
    | some s => some s
    | none => some c.defaultLiability

/-- **r 38.6(1)**: absent a contrary order (and off the small claims track),
the claimant is liable for exactly the costs incurred on or before service
of the notice. -/
theorem CostsCase.default_rule (c : CostsCase) (ht : c.allocatedTrack ≠ some .smallClaims)
    (ho : c.courtOrderedSum = none) : c.liability = some c.defaultLiability := by
  simp [CostsCase.liability, ht, ho]

/-- **r 38.6(3)**: r 38.6 never applies to a small claims track claim. -/
theorem CostsCase.small_claims_excluded (c : CostsCase)
    (h : c.allocatedTrack = some .smallClaims) : c.liability = none := by
  simp [CostsCase.liability, h]

/-- **r 38.6(1)**: costs a defendant incurs after the notice was served are
never part of the default liability. -/
theorem CostsCase.later_costs_irrelevant (c : CostsCase) (i : CostItem)
    (h : c.noticeServed.num < i.incurredOn.num) :
    ({ c with items := i :: c.items } : CostsCase).defaultLiability = c.defaultLiability := by
  have : ¬ i.incurredOn.num ≤ c.noticeServed.num := by omega
  show total ((i :: c.items).filter c.within) = total (c.items.filter c.within)
  simp [CostsCase.within, this]

theorem total_filter_le (p q : CostItem → Bool) (h : ∀ i, p i = true → q i = true)
    (l : List CostItem) : total (l.filter p) ≤ total (l.filter q) := by
  induction l with
  | nil => simp [total]
  | cons x xs ih =>
    simp only [total] at *
    by_cases hp : p x = true
    · have hq := h x hp
      simp [hp, hq]
      omega
    · by_cases hq : q x = true
      · simp [hp, hq]
        omega
      · simpa [List.filter_cons, hp, hq] using ih

/-- **r 38.6(2)(a)**: on the same facts, a partial discontinuance never costs
the claimant more (by default) than discontinuing the whole. -/
theorem CostsCase.partial_le_whole (c : CostsCase) :
    ({ c with partlyDiscontinued := true } : CostsCase).defaultLiability ≤
      ({ c with partlyDiscontinued := false } : CostsCase).defaultLiability := by
  apply total_filter_le
  intro i h
  simp only [CostsCase.within, Bool.and_eq_true, Bool.not_true, Bool.false_or] at h
  simp [CostsCase.within, h.1]

/-- r 38.6(2)(b): on a partial discontinuance, unless the court orders
otherwise, the costs may not be assessed until the rest of the proceedings
have concluded. -/
abbrev mayAssessNow (partlyDiscontinued restConcluded courtOrderedOtherwise : Bool) : Prop :=
  partlyDiscontinued = false ∨ restConcluded = true ∨ courtOrderedOtherwise = true

/-- Dated example. Defence costs: £2,000 on 10 February 2025, £1,500 on 2 May
2025; notice served 1 May 2025. The claimant is liable for £2,000 only. -/
example : (⟨Date.ofYMD 2025 5 1, false, some .fast, none,
    [⟨Date.ofYMD 2025 2 10, 200000, true⟩, ⟨Date.ofYMD 2025 5 2, 150000, true⟩]⟩ : CostsCase).liability
    = some 200000 := by decide

/-- On a partial discontinuance, of £2,000 + £3,000 incurred before service,
only the £3,000 relating to the discontinued cause of action is due. -/
example : (⟨Date.ofYMD 2025 5 1, true, some .multi, none,
    [⟨Date.ofYMD 2025 2 10, 200000, false⟩, ⟨Date.ofYMD 2025 3 2, 300000, true⟩]⟩ : CostsCase).liability
    = some 300000 := by decide

/-- On the small claims track r 38.6 gives nothing. -/
example : (⟨Date.ofYMD 2025 5 1, false, some .smallClaims, none,
    [⟨Date.ofYMD 2025 2 10, 50000, true⟩]⟩ : CostsCase).liability = none := by decide

/-! ### r 38.6 in a claim to which qualified one-way costs shifting applies

r 38.6 does not mention QOCS. A right to costs under r 38.6 carries a costs
order deemed made on the standard basis (r 44.9(1)(c)), and for Section II of
Part 44 "orders for costs" include deemed orders against the claimant
(r 44.14(2)). So in a claim within Section II (r 44.13, r 44.17) the r 38.6
liability is one of the orders for costs against the claimant in
`Part44.QOCS.Case`: it shares the r 44.14(1) cap (the aggregate of damages,
costs and interest ordered or agreed in the claimant's favour) with every
other costs order against the claimant, may be enforced only after the
proceedings have concluded and the costs have been assessed or agreed
(r 44.14(3)), and is subject to the exceptions in r 44.15 (no permission
needed) and r 44.16 (permission needed). -/

/-- The costs order against the claimant that a r 38.6 liability gives, or
`none` where r 38.6 does not apply (small claims track, r 38.6(3)). Without a
contrary order it is the order deemed made by r 44.9(1)(c); where the court
has ordered otherwise under r 38.6(1), it is that order. -/
def CostsCase.qocsOrder (c : CostsCase) : Option Part44.QOCS.OrderAgainst :=
  c.liability.map fun s => ⟨s, c.courtOrderedSum.isNone⟩

/-- The QOCS case `q` with the r 38.6 order added to the other orders for
costs against the claimant (r 44.14(1)–(2)). -/
def CostsCase.withQocs (c : CostsCase) (q : Part44.QOCS.Case) : Part44.QOCS.Case :=
  { q with orders := c.qocsOrder.toList ++ q.orders }

/-- The r 38.6 order adds exactly the r 38.6 liability to the aggregate of
the orders for costs against the claimant. -/
theorem CostsCase.withQocs_totalAgainst (c : CostsCase) (q : Part44.QOCS.Case) :
    (c.withQocs q).totalAgainst = (c.liability.getD 0) + q.totalAgainst := by
  unfold CostsCase.withQocs CostsCase.qocsOrder Part44.QOCS.Case.totalAgainst
  cases c.liability <;> simp [Part44.QOCS.sum]

/-- **r 38.6(3)**: on the small claims track there is no r 38.6 order to add,
so the QOCS position is unchanged. -/
theorem CostsCase.withQocs_small_claims (c : CostsCase) (q : Part44.QOCS.Case)
    (h : c.allocatedTrack = some .smallClaims) : c.withQocs q = q := by
  simp [CostsCase.withQocs, CostsCase.qocsOrder, c.small_claims_excluded h]

/-- **r 38.6 with r 44.14(1)**: a claimant who discontinues a claim within
Section II having recovered nothing, where no exception in rr 44.15–44.16 is
made out, cannot have the r 38.6 costs (or any other costs order) enforced
against them. -/
theorem CostsCase.qocs_nothing_recovered (c : CostsCase) (q : Part44.QOCS.Case)
    (hs : q.scope.applies) (h : q.noException) (h0 : q.cap = 0) :
    (c.withQocs q).enforceable = 0 :=
  Part44.QOCS.Case.nothing_recovered (c.withQocs q) hs h h0

/-- **r 44.14(1)**: where no exception is made out, the r 38.6 costs and all
the other costs orders against the claimant together are enforceable only up
to the one aggregate cap; the r 38.6 liability does not get a cap of its
own. -/
theorem CostsCase.qocs_le_cap (c : CostsCase) (q : Part44.QOCS.Case)
    (hs : q.scope.applies) (h : q.noException) :
    (c.withQocs q).enforceable ≤ q.cap :=
  Part44.QOCS.Case.enforceable_le_cap (c.withQocs q) hs h

/-- The enforceable amount is never more than the r 38.6 liability and the
other costs orders together. -/
theorem CostsCase.qocs_le_liability (c : CostsCase) (q : Part44.QOCS.Case) :
    (c.withQocs q).enforceable ≤ (c.liability.getD 0) + q.totalAgainst := by
  rw [← c.withQocs_totalAgainst q]
  exact (c.withQocs q).enforceable_le_total

/-- **r 38.6(2)(b) with r 44.14(3)**: on a partial discontinuance in a
claim within Section II, nothing is enforceable while the rest of the
proceedings continue. -/
theorem CostsCase.qocs_not_before_conclusion (c : CostsCase) (q : Part44.QOCS.Case)
    (hs : q.scope.applies) (h : q.concluded = false) : (c.withQocs q).enforceable = 0 :=
  Part44.QOCS.Case.not_before_conclusion (c.withQocs q) hs (.inl h)

/-- Dated example: the defendant's £2,000 r 38.6 costs from the first worked
example above. -/
def qocsDiscontinuance : CostsCase :=
  ⟨Date.ofYMD 2025 5 1, false, some .fast, none,
    [⟨Date.ofYMD 2025 2 10, 200000, true⟩, ⟨Date.ofYMD 2025 5 2, 150000, true⟩]⟩

/-- A personal injury claim within Section II, concluded by the
discontinuance with the costs assessed, no other orders either way and no
exception made out. -/
def qocsPI : Part44.QOCS.Case :=
  ⟨Part44.QOCS.piScope, [], [], true, true, none, ⟨false, [], false⟩, .none⟩

/-- **r 44.14(1)**: having recovered nothing, the claimant need pay none of
the £2,000. -/
example : (qocsDiscontinuance.withQocs qocsPI).enforceable = 0 := by decide

/-- **r 44.16(1)**: if the claim is found fundamentally dishonest, nothing is
enforceable until the court gives permission; with permission, the full
£2,000. -/
example : (qocsDiscontinuance.withQocs { qocsPI with r44_16 := ⟨true, [], false⟩ }).enforceable
    = 0 := by decide
example : (qocsDiscontinuance.withQocs
    { qocsPI with r44_16 := ⟨true, [], false⟩, permission := .full }).enforceable = 200000 := by
  decide

/-- **r 38.6(2) with r 44.14(1)**: a single cap applies to all the orders.
The claimant
discontinues one cause of action (the £2,000 relates to that part), is
awarded £4,000 damages on the rest, and has a £3,000 costs order against them
on an interim application. Once the proceedings have concluded and the costs
are assessed, the £2,000 r 38.6 costs and the £3,000 order together are
enforceable only up to £4,000, not £2,000 + £3,000. -/
example : ({ qocsDiscontinuance with partlyDiscontinued := true }.withQocs
    { qocsPI with orders := [⟨300000, false⟩],
                  awards := [⟨.damages, 400000, false, false⟩] }).enforceable = 400000 := by
  decide

/-- ... and while the rest of the proceedings continue, nothing is
enforceable (r 38.6(2)(b), r 44.14(3)). -/
example : ({ qocsDiscontinuance with partlyDiscontinued := true }.withQocs
    { qocsPI with orders := [⟨300000, false⟩], concluded := false, assessedOrAgreed := false }
    ).enforceable = 0 := by
  decide

/-- **r 44.13(1), r 44.17**: if the claimant has a pre-commencement funding
arrangement, Section II does not apply and the £2,000 is enforceable in
full. -/
example : (qocsDiscontinuance.withQocs
    { qocsPI with scope := ⟨true, false, false, false, true⟩ }).enforceable = 200000 := by
  decide

/-! ## r 38.7: discontinuance and subsequent proceedings -/

/-- A later claim brought after a discontinuance. -/
structure SubsequentClaim where
  /-- The date the discontinuance took effect (r 38.5). -/
  discontinuedOn : Date
  /-- The discontinued claim was a Part 8 claim. -/
  part8 : Bool
  /-- Date a defence was filed in the discontinued claim, if any. -/
  defenceFiled : Option Date
  /-- Part 8: date an acknowledgment of service or written evidence was
  filed, if any. -/
  aosOrEvidenceFiled : Option Date
  /-- The new claim is against the same defendant. -/
  sameDefendant : Bool
  /-- r 38.7(1)(b): it arises out of facts which are the same or
  substantially the same. -/
  sameFacts : Bool
  /-- The court has granted permission. -/
  permissionGranted : Bool
  deriving DecidableEq, Repr

/-- `o` happened on or before `d`. -/
def filedBy (o : Option Date) (d : Date) : Bool := o.any (·.num ≤ d.num)

/-- r 38.7(1)(a): the claim was discontinued "after the defendant filed a
defence" (or, in a Part 8 claim, an acknowledgment of service or written
evidence).

Modelling choice: a defence filed on the same day as the discontinuance took
effect counts as filed before it (the rule gives no intra-day ordering, and
the defendant has by then incurred the cost of defending). -/
def SubsequentClaim.discontinuedAfterDefence (s : SubsequentClaim) : Bool :=
  if s.part8 then filedBy s.aosOrEvidenceFiled s.discontinuedOn
  else filedBy s.defenceFiled s.discontinuedOn

/-- r 38.7(1): permission is needed for the new claim. -/
abbrev SubsequentClaim.permissionNeeded (s : SubsequentClaim) : Prop :=
  s.sameDefendant = true ∧ s.discontinuedAfterDefence = true ∧ s.sameFacts = true

/-- r 38.7(2): the new claim may proceed. Where permission is needed, it
"will proceed only if permission is granted".

[QA r38-7-2] r 38.7(2) reads "the application for permission shall be
included in the claim form and claim will proceed only if permission is
granted", on both sites. The word "the" is missing before "claim will
proceed". No effect on the model. -/
abbrev SubsequentClaim.mayProceed (s : SubsequentClaim) : Prop :=
  s.permissionNeeded → s.permissionGranted = true

/-- r 38.7(6): the defendant must file an acknowledgment of service only if
permission is not needed or has been granted. -/
abbrev SubsequentClaim.aosRequired (s : SubsequentClaim) : Prop := s.mayProceed

/-- **r 38.7(1)(a)**: a claimant who discontinued before any defence was
filed may sue again on the same facts without permission. -/
theorem SubsequentClaim.no_permission_before_defence (s : SubsequentClaim)
    (hp : s.part8 = false) (hd : s.defenceFiled = none) : ¬ s.permissionNeeded := by
  rintro ⟨-, h, -⟩
  simp [SubsequentClaim.discontinuedAfterDefence, hp, hd, filedBy] at h

/-- **r 38.7(1)(b)**: a new claim on different facts needs no permission. -/
theorem SubsequentClaim.different_facts_free (s : SubsequentClaim) (h : s.sameFacts = false) :
    s.mayProceed := by
  rintro ⟨-, -, h'⟩; simp_all

/-- **r 38.7(1)–(2)**: discontinuing after a defence and then suing the same
defendant on the same facts: the new claim cannot proceed without
permission. -/
theorem SubsequentClaim.blocked_without_permission (s : SubsequentClaim)
    (hn : s.permissionNeeded) (hp : s.permissionGranted = false) : ¬ s.mayProceed :=
  fun h => by simp_all

/-- Dated example. Defence filed 14 March 2025; claim discontinued 2 June
2025; fresh claim on the same facts against the same defendant: permission is
needed, and until it is granted the defendant need not acknowledge service. -/
example : (⟨Date.ofYMD 2025 6 2, false, some (Date.ofYMD 2025 3 14), none, true, true, false⟩ :
    SubsequentClaim).permissionNeeded := by decide
example : ¬ (⟨Date.ofYMD 2025 6 2, false, some (Date.ofYMD 2025 3 14), none, true, true, false⟩ :
    SubsequentClaim).aosRequired := by decide
/-- Had the claimant discontinued on 13 March 2025, the day before the
defence, no permission would be needed. -/
example : ¬ (⟨Date.ofYMD 2025 3 13, false, some (Date.ofYMD 2025 3 14), none, true, true, false⟩ :
    SubsequentClaim).permissionNeeded := by decide

/-- r 38.7(4)–(5): how the court deals with the permission question. -/
inductive PermissionRoute
  /-- (4) the parties agree: an order on the papers (or such other order as
  the court thinks fit). -/
  | orderOnPapers
  /-- (5) the parties disagree: a hearing or, in the court's discretion, the
  papers after written representations. -/
  | hearingOrWrittenRepresentations
  deriving DecidableEq, Repr

/-- r 38.7(4)–(5): the route depends on whether the parties agree that
permission should be granted. -/
def permissionRoute (partiesAgree : Bool) : PermissionRoute :=
  if partiesAgree then .orderOnPapers else .hearingOrWrittenRepresentations

/-! ## r 38.8: stay of the remainder where costs are unpaid -/

/-- The facts for r 38.8. -/
structure UnpaidCosts where
  /-- (1)(a) the proceedings are partly discontinued. -/
  partlyDiscontinued : Bool
  /-- (1)(b) the claimant is liable to pay r 38.6 costs or a payment under an
  order under s 194(3) Legal Services Act 2007. -/
  liable : Bool
  /-- (1)(c)(i)–(ii) the date the sum was agreed or the court ordered
  payment. -/
  baseDate : Date
  /-- When the claimant paid in full, if at all. -/
  paidOn : Option Date
  deriving DecidableEq, Repr

/-- r 38.8(1)(c): the claimant paid within 14 days of the base date. -/
abbrev UnpaidCosts.paidInTime (cal : Calendar) (u : UnpaidCosts) : Prop :=
  match u.paidOn with
  | some p => withinDaysAfter cal 14 u.baseDate p
  | none => False

/-- r 38.8(2): the court may stay the remainder of the proceedings on day `t`
if the conditions in (1) are met and the claimant has still not paid; the
stay lasts "until the claimant pays".

Modelling choice: the power is judged on day `t`, so it requires the 14 days
to have run out by `t` and payment not to have been made by `t`. -/
abbrev UnpaidCosts.mayStay (u : UnpaidCosts) (t : Date) : Prop :=
  u.partlyDiscontinued = true ∧ u.liable = true ∧ u.baseDate.num + 14 < t.num ∧
    ¬ (filedBy u.paidOn t = true)

/-- **r 38.8**: a claimant who pays within the 14 days can never have the rest
of the claim stayed under r 38.8. -/
theorem UnpaidCosts.paid_in_time_no_stay (cal : Calendar) (u : UnpaidCosts) (t : Date)
    (h : u.paidInTime cal) : ¬ u.mayStay t := by
  rintro ⟨-, -, ht, hp⟩
  unfold UnpaidCosts.paidInTime at h
  split at h
  · rename_i p hpo
    rw [withinDaysAfter_long cal (by decide)] at h
    apply hp
    simp [filedBy, hpo]
    omega
  · exact h

/-- **r 38.8**: a whole discontinuance leaves nothing to stay. -/
theorem UnpaidCosts.whole_no_stay (u : UnpaidCosts) (t : Date)
    (h : u.partlyDiscontinued = false) : ¬ u.mayStay t := by
  rintro ⟨h', -⟩; simp_all

/-- Dated example. Costs ordered on Monday 3 February 2025 and unpaid: the
14 days end on Monday 17 February, so the power to stay exists from Tuesday
18 February. -/
example : ¬ (⟨true, true, Date.ofYMD 2025 2 3, none⟩ : UnpaidCosts).mayStay (Date.ofYMD 2025 2 17) := by
  decide
example : (⟨true, true, Date.ofYMD 2025 2 3, none⟩ : UnpaidCosts).mayStay (Date.ofYMD 2025 2 18) := by
  decide
/-- Payment on 1 March 2025 (late) ends the power to stay from that day. -/
example : ¬ (⟨true, true, Date.ofYMD 2025 2 3, some (Date.ofYMD 2025 3 1)⟩ : UnpaidCosts).mayStay
    (Date.ofYMD 2025 3 1) := by decide

end Part38
end CPR
