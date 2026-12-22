import CPR.Part02.Time
import CPR.Part06.Service

/-!
# CPR Part 36: offers to settle

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/36> (see "Source check"
below), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part36>
(page "Updated: Tuesday, 17 October 2023"). The legislation.gov.uk text is modelled.

The Part is split over four files:

* `CPR/Part36/Main.lean` (this file): rr 36.1–36.12 (scope, definitions,
  form and content, the relevant period, time of making, clarification,
  withdrawal and change of terms, acceptance, split trials).
* `CPR/Part36/Acceptance.lean`: rr 36.13–36.16 (costs consequences of
  acceptance, stay and payment, offers by some defendants, disclosure).
* `CPR/Part36/Consequences.lean`: rr 36.17–36.21 (costs consequences
  following judgment, the "additional amount", personal injury offers,
  deduction of benefits, offerors limited to court fees).
* `CPR/Part36/FixedCosts.lean`: Section II (rr 36.22–36.24, fixed-costs
  claims under Part 45) and Section III (rr 36.25–36.31, RTA and EL/PL
  Protocol offers).

Each later file imports the earlier ones.

| Rule | Subject | Status |
|---|---|---|
| r 36.1 | Scope of this Part (self-contained code; Sections I–III) | formalised (which Section governs an offer) |
| r 36.2 | Scope of Section I; offers outside Part 36; what an offer may relate to | formalised |
| r 36.3 | Definitions (offeror, offeree, trial, in progress, decided, trial judge, relevant period) | formalised |
| r 36.4 | Application to appeals (term substitution table) | formalised |
| r 36.5 | Form and content of a Part 36 offer; interest | formalised |
| r 36.6 | Defendant's offer: single sum; payment within 14 days | formalised |
| r 36.7 | Time when an offer is made (on service) | formalised (linked to r 6.26 deemed service) |
| r 36.8 | Clarification (7 days; order; date treated as made) | formalised |
| r 36.9 | Withdrawing or changing terms generally | formalised |
| r 36.10 | Withdrawal or adverse change before expiry of the relevant period | formalised (r 36.10(3) grounds as a structure) |
| r 36.11 | Acceptance; when permission is needed | formalised |
| r 36.12 | Acceptance in a split-trial case (7 clear days) | formalised |
| r 36.13 | Costs consequences of acceptance | formalised (`Acceptance.lean`) |
| r 36.14 | Other effects of acceptance (stay; payment in 14 days; judgment) | formalised (`Acceptance.lean`) |
| r 36.15 | Offers by some but not all defendants | formalised (`Acceptance.lean`) |
| r 36.16 | Restriction on disclosure | formalised (`Acceptance.lean`) |
| r 36.17 | Costs consequences following judgment | formalised (`Consequences.lean`) |
| r 36.18 | Personal injury claims for future pecuniary loss | formalised (`Consequences.lean`) |
| r 36.19 | Provisional damages | formalised (`Consequences.lean`) |
| r 36.20 | Deduction of benefits and lump sum payments | formalised (`Consequences.lean`) |
| r 36.21 | Offeror's costs limited to court fees (50% rule) | formalised (`Consequences.lean`) |
| r 36.22 | Scope of Section II; deemed date of a Protocol offer | formalised (`FixedCosts.lean`) |
| r 36.23 | Section II: costs on acceptance | partial (`FixedCosts.lean`): the PD 45 Tables 10–15 are not reproduced; the stage-based scheme is modelled over an abstract table |
| r 36.24 | Section II: costs following judgment (35% additional costs) | partial (`FixedCosts.lean`): as for r 36.23; the r 36.24(7) soft-tissue time limit on costs is not modelled |
| r 36.25 | Scope of Section III | formalised (`FixedCosts.lean`) |
| r 36.26 | Form and content of a Protocol offer | formalised (`FixedCosts.lean`) |
| r 36.27 | Time when a Protocol offer is made (first business day) | formalised (`FixedCosts.lean`) |
| r 36.28 | Protocol offers exclusive of interest; Stage 3 costs only | formalised (`FixedCosts.lean`) |
| r 36.29 | Disclosure of a Protocol offer | formalised (`FixedCosts.lean`) |
| r 36.30 | Protocol offers: costs following judgment | partial (`FixedCosts.lean`): the r 45.30 and r 45.37 fixed sums are inputs |
| r 36.31 | Protocol offers: deduction of benefits | formalised (`FixedCosts.lean`) |

Counts over the whole Part: 28 formalised, 3 partial, 0 structural,
0 omitted.

Money is in **pence** (`Nat`) throughout Part 36, because the
consequences involve percentages; interest rates are in **basis points**
(1% = 100). Periods of days are counted with r 2.8 (`CPR.Part02.Time`):
every period in Section I is more than 5 days, so by the `_long` lemmas
weekends and bank holidays never affect the count.

## Source check

On legislation.gov.uk Part 36 is "up to date with all changes known to be
in force on or before 14 December 2026"; the last amendments shown are those
of 1 October 2023 by S.I. 2023/572 and S.I. 2023/788, and the "outstanding
changes" box lists only rr 77.1A(c) and 77.2A inserted by S.I. 2026/97,
which are not in Part 36. The justice.gov.uk
page (17 October 2023) already carries the 2023 fixed recoverable costs
restructuring (Section II = rr 36.22–36.24; Section III renumbered
rr 36.25–36.31; old rr 36.20 and 36.21 omitted and rr 36.22, 36.23
renumbered 36.20, 36.21). The r 36.17(4)(d) additional amount (10% / 5% bands, £75,000 cap)
is unchanged. Differences between the two sites (the model follows
legislation.gov.uk):

* [QA r36-17-8] r 36.17(8): legislation.gov.uk reads "a soft tissue injury
  claim to which rule 36.24 applies" (S.I. 2023/788 r 19(3)); the
  justice.gov.uk page still says "rule 36.21" (now "Cases in which the
  offeror’s costs have been limited to court fees"). In `Consequences.lean`
  the field `Exclusions.softTissue36_24` models the r 36.24 claim.
* [QA r36-28-b] r 36.28(b): Stage 3 fixed costs are those "provided for in
  rule 45.29" (S.I. 2023/572 r 12(14)); the justice.gov.uk page says "rule
  45.18".
* [QA r36-13-1-note] r 36.13(1): legislation.gov.uk omits the note "(Rule
  36.20 makes provision for the costs consequences of accepting a Part 36
  offer in certain personal injury claims where the claim no longer proceeds
  under the RTA or EL/PL Protocol.)" (S.I. 2023/572 r 12(6); annotation
  F15). The justice.gov.uk page still prints it, and r 36.20 is now
  "Deduction of benefits and lump sum payments". No effect on the model.
* [QA b3-part36] Footnote numbers run into years on the justice.gov.uk page,
  and Section and sub-heading capitals differ. The justice.gov.uk contents
  entry for r 36.22 reads "Scope of this Section", without the words "and
  definitions" that S.I. 2023/788 r 19(1) inserted in the contents table; the
  heading over the rule has them on both sites.

## Points in the official text

* [QA r36-14-6-7] r 36.14(7) times the claimant's right to enter judgment
  from acceptance even where, under r 36.14(6)(b), the sum is payable 14 days
  after a r 41.2 or r 41.8 order. See `Settlement.mayEnterJudgment` and
  `Settlement.literal_judgment_before_payment_due` in `Acceptance.lean`.
* [QA r36-24-2] r 36.24(2) (order under r 36.17(3) on a defendant's offer)
  is "Subject to paragraphs (3), (4) and (5)", which deal with a claimant's
  offer. The paragraphs that qualify (2) are (6) and (7). See
  `FixedJudgment.outcome` in `FixedCosts.lean`.
* [QA r36-31] r 36.30(1)(a) applies where the judgment is "less than or
  equal to" the defendant's Protocol offer. r 36.31 treats the judgment as
  "less than" the offer where it is less once deductible amounts are
  deducted, and does not deal with a judgment that equals the offer once
  they are deducted. See `r36_30_a`, `r36_30_a_literal` and
  `r36_30_a_literal_differs` in `FixedCosts.lean`.
* [QA part36-contents] The contents table reads "Section 1 – Part 36 Offers
  to Settle", "PERSONAL INJURY CASES", "Deduction of benefits and Lump sum
  payments" and "Restrictions on disclosure of a Protocol offer". The
  headings in the body are "SECTION I", "PERSONAL INJURY CLAIMS", "Deduction
  of benefits and lump sum payments" and "Restrictions on the disclosure of a
  Protocol offer". The entries for rr 36.20 and 36.29 are as substituted by
  S.I. 2023/572 r 12(1). The justice.gov.uk contents table has the same
  wording for "Personal injury cases", r 36.20 and r 36.29. No effect on the
  model.

Modelling of r 36.23(4):

* the claimant's acceptance of a defendant's Protocol offer
  after the claim has left the RTA or EL/PL Protocol attracts (4)
  whenever it happens, not only after a relevant period has expired; the
  theorem `fixed_within_period` has the hypothesis
  `a.protocolOfferAfterLeaving = false` (see `FixedCosts.lean`).
-/

namespace CPR
namespace Part36

open Date Calendar Part02

/-! ## r 36.1–36.2: scope -/

/-- The three Sections of Part 36 (r 36.1(2)–(4)). -/
inductive Section
  /-- Section I: general rules about Part 36 offers. -/
  | general
  /-- Section II: claims to which Section VI, VII or VIII of Part 45 apply
  (fixed costs in the fast and intermediate tracks; noise-induced hearing
  loss). -/
  | fixedCosts
  /-- Section III: RTA Protocol and EL/PL Protocol offers in the Stage 3
  Procedure. -/
  | protocol
  deriving DecidableEq, Repr

/-- The facts that decide which Section governs an offer. -/
structure Regime where
  /-- r 36.1(3), r 36.22(1): Section VI, VII or VIII of Part 45 applies to
  the claim. -/
  part45FixedCosts : Bool
  /-- r 36.1(4), r 36.25(2): the parties followed the RTA or EL/PL Protocol
  and started Part 8 proceedings under PD 49F (the Stage 3 Procedure). -/
  stage3Procedure : Bool
  deriving DecidableEq, Repr

/-- The Section that primarily governs. Section III excludes Sections I
and II (r 36.25(1)). -/
def Regime.section (r : Regime) : Section :=
  if r.stage3Procedure then .protocol
  else if r.part45FixedCosts then .fixedCosts
  else .general

/-- r 36.2(1): Section I applies to Section II offers (unless otherwise
stated) but never to Section III offers. -/
def Regime.sectionIApplies (r : Regime) : Bool := !r.stage3Procedure

theorem sectionI_applies_iff (r : Regime) :
    r.sectionIApplies = true ↔ r.section ≠ .protocol := by
  unfold Regime.sectionIApplies Regime.section
  cases r.stage3Procedure <;> cases r.part45FixedCosts <;> simp

/-- What a Part 36 offer may relate to (r 36.2(3)). -/
inductive Proceeding
  /-- r 36.2(3)(a): a claim, counterclaim or other additional claim (a
  counterclaim is treated as a claim: r 20.2–20.3). -/
  | claim
  | counterclaim
  | additionalClaim
  /-- r 36.2(3)(b): an appeal or cross-appeal from a decision made at a
  trial. -/
  | appeal
  | crossAppeal
  deriving DecidableEq, Repr

/-- r 36.2(2): an offer that does not comply with r 36.5 may still be made,
but it does not have the Section I consequences; under r 44.2 the court
still considers it when deciding costs. -/
inductive OfferKind
  | part36
  /-- An offer made "in whatever way that party chooses". -/
  | other
  deriving DecidableEq, Repr

/-! ## r 36.3: definitions -/

/-- The two sides. By r 20.2–20.3 a party bringing an additional claim is a
claimant and the party defending it a defendant. -/
inductive Side
  | claimant
  | defendant
  deriving DecidableEq, Repr

def Side.other : Side → Side
  | .claimant => .defendant
  | .defendant => .claimant

@[simp] theorem Side.other_other (s : Side) : s.other.other = s := by cases s <;> rfl

theorem Side.other_ne (s : Side) : s.other ≠ s := by cases s <;> decide

/-- The case in which an offer is made, as far as Part 36 needs it.

`trialStart` is the day the (next) trial starts and `judgment` the day
judgment in it is given or handed down; `none` means there is no such
trial or judgment (yet).

Modelling choice: r 36.3(c) counts any trial (of all issues, liability,
quantum or another issue). The model records a single trial, the one by
reference to which the relevant period and r 36.5(2) are judged, namely
the next trial after the offer. -/
structure Case where
  cal : Calendar := Calendar.englandWales
  trialStart : Option Date
  judgment : Option Date

/-- r 36.3(d): a trial is "in progress" from the time it starts until
judgment is given or handed down.

Modelling choice: on the day judgment is given the trial is treated as no
longer in progress. -/
def Case.trialInProgress (c : Case) (d : Date) : Bool :=
  (c.trialStart.any fun t => decide (t ≤ d)) && (c.judgment.all fun j => decide (d < j))

/-- r 36.3(a)–(b): offeror and offeree. -/
structure Parties where
  offeror : Side
  /-- The offeree is the other side. -/
  offeree : Side := offeror.other

/-- r 36.3(e): a case is "decided" when all issues have been determined,
at one trial or more. -/
structure Issues where
  total : Nat
  determined : Nat

def Issues.decided (i : Issues) : Bool := decide (i.total ≤ i.determined)

/-- r 36.3(f): the "trial judge" includes a judge allocated in advance to
conduct the trial. -/
structure Judge where
  conductsTrial : Bool
  allocatedInAdvance : Bool

def Judge.isTrialJudge (j : Judge) : Bool := j.conductsTrial || j.allocatedInAdvance

/-! ## r 36.4: appeals -/

/-- The terms that r 36.4(2) re-reads in appeal proceedings. -/
inductive Term
  | claim | counterclaim | case_ | claimant | defendant | trial | trialJudge
  deriving DecidableEq, Repr

/-- Their appeal counterparts (the r 36.4(2) table). -/
inductive AppealTerm
  | appeal | crossAppeal | appealProceedings | appellant | respondent | appealHearing
  | appealJudge
  deriving DecidableEq, Repr

/-- r 36.4(2): the table of corresponding terms. -/
def Term.inAppeal : Term → AppealTerm
  | .claim => .appeal
  | .counterclaim => .crossAppeal
  | .case_ => .appealProceedings
  | .claimant => .appellant
  | .defendant => .respondent
  | .trial => .appealHearing
  | .trialJudge => .appealJudge

/-- The r 36.4(2) table is one-to-one. -/
theorem Term.inAppeal_injective (a b : Term) (h : a.inAppeal = b.inAppeal) : a = b := by
  cases a <;> cases b <;> first | rfl | (simp [Term.inAppeal] at h)

/-- r 36.4(1): an offer made in first-instance proceedings has its Section I
consequences only for the costs of those proceedings, never for the costs of
an appeal from a decision in them. -/
def consequencesReachAppealCosts (madeInAppeal : Bool) : Bool := madeInAppeal

/-! ## r 36.5–36.6: form and content -/

/-- What an offer relates to (r 36.5(1)(d)). -/
inductive Scope
  | whole
  | part
  | issue
  deriving DecidableEq, Repr

/-- A written offer, with the facts r 36.5 and r 36.6 look at. -/
structure Offer where
  offeror : Side
  /-- r 36.5(1)(a). -/
  inWriting : Bool
  /-- r 36.5(1)(b): makes clear that it is made pursuant to Part 36. -/
  statesPart36 : Bool
  /-- r 36.5(1)(c): the period specified, in days, within which the
  defendant will be liable for the claimant's costs under r 36.13 or 36.23
  if the offer is accepted; `none` if no period is specified. -/
  period : Option Nat
  /-- r 36.3(g)(i): a longer period agreed by the parties, if any. -/
  agreedPeriod : Option Nat := none
  scope : Scope
  /-- r 36.5(1)(d): states whether it relates to the whole claim, a part or
  an issue, and which. -/
  statesScope : Bool
  /-- r 36.5(1)(e): states whether it takes any counterclaim into account. -/
  statesCounterclaim : Bool
  /-- Whether it does take the counterclaim into account (r 36.13(7)). -/
  takesCounterclaimIntoAccount : Bool := false
  /-- r 36.5(3): where appropriate, the further information required by
  rr 36.18, 36.19 and 36.20 is given (see `Consequences.lean`). -/
  furtherInformation : Bool := true
  /-- r 36.7(2): the day the offer was served on the offeree (or the day the
  court ordered it treated as made, r 36.8(3)). -/
  made : Date
  /-- An offer to pay or accept a sum of money, in pence. -/
  sum : Option Nat := none
  /-- r 36.6(1): a defendant's money offer is for a single sum. -/
  singleSum : Bool := true
  /-- r 36.6(1): the r 36.18(3) (periodical payments) or r 36.19(1)
  (provisional damages) exceptions apply. -/
  r36_18or19 : Bool := false
  /-- r 36.6(2): the latest day for payment, counted in days after
  acceptance. -/
  paymentDaysAfterAcceptance : Nat := 14
  /-- r 36.5(5): an offer to accept money provides for interest to accrue
  after the r 36.5(4) date. -/
  interestAccrues : Bool := false

/-- The number of days of a r 36.3(g)(i) relevant period: the specified
period or such longer period as the parties agree. -/
def Offer.periodDays (o : Offer) : Nat := max (o.period.getD 0) (o.agreedPeriod.getD 0)

namespace Case

/-- r 36.5(2), r 36.3(g)(ii): the offer was made less than 21 days before
the start of a trial (including an offer made once the trial has started).

21 days is more than 5, so by r 2.8 it means 21 clear days of any kind. -/
def shortOfTrial (c : Case) (made : Date) : Bool :=
  c.trialStart.any fun t => decide (t.num < made.num + 22)

/-- `shortOfTrial` is exactly the negation of r 2.8's "at least 21 days
before" the start of the trial. -/
theorem shortOfTrial_iff (c : Case) (made t : Date) (ht : c.trialStart = some t) :
    c.shortOfTrial made = true ↔ ¬ atLeastDaysBefore c.cal 21 t made := by
  simp only [shortOfTrial, ht, Option.any_some, decide_eq_true_eq,
    atLeastDaysBefore_long c.cal (show 5 < 21 by decide)]
  omega

theorem not_shortOfTrial_of_none (c : Case) (made : Date) (h : c.trialStart = none) :
    c.shortOfTrial made = false := by
  simp [shortOfTrial, h]

/-- r 36.5(1)–(3) and r 36.6(1): the offer is in the r 36.5 form.

Modelling choice: r 36.5(1)(c) requires a period "of not less than 21
days"; an offer that specifies none, or a shorter one, fails (1)(c) unless
r 36.5(2) applies. -/
abbrev validForm (c : Case) (o : Offer) : Prop :=
  o.inWriting = true ∧ o.statesPart36 = true
    ∧ (c.shortOfTrial o.made = true ∨ 21 ≤ o.period.getD 0)
    ∧ o.statesScope = true ∧ o.statesCounterclaim = true
    ∧ o.furtherInformation = true
    ∧ (o.offeror = .defendant → o.sum.isSome = true → o.singleSum = true ∨ o.r36_18or19 = true)

/-- r 36.6(2): a defendant's offer under which some payment may fall later
than 14 days after acceptance is not treated as a Part 36 offer unless the
offeree accepts it. -/
abbrev isPart36 (c : Case) (o : Offer) (accepted : Bool) : Prop :=
  c.validForm o ∧ (o.offeror = .defendant → o.paymentDaysAfterAcceptance ≤ 14 ∨ accepted = true)

/-- **r 36.5(1)(c)**: an offer that specifies a relevant period of less
than 21 days is not a Part 36 offer, unless it was made less than 21 days
before the start of a trial (r 36.5(2)). -/
theorem short_period_not_part36 (c : Case) (o : Offer) (acc : Bool) (n : Nat)
    (hp : o.period = some n) (hn : n < 21) (hs : c.shortOfTrial o.made = false) :
    ¬ c.isPart36 o acc := by
  rintro ⟨⟨-, -, h, -⟩, -⟩
  rw [hs, hp] at h
  simp at h
  omega

/-- r 36.5(2): an offer made less than 21 days before trial needs no
period at all. -/
theorem short_of_trial_no_period_ok (c : Case) (o : Offer) (hs : c.shortOfTrial o.made = true)
    (hw : o.inWriting = true) (h36 : o.statesPart36 = true) (hsc : o.statesScope = true)
    (hcc : o.statesCounterclaim = true) (hfi : o.furtherInformation = true)
    (hsum : o.sum = none) : c.validForm o := by
  refine ⟨hw, h36, .inl hs, hsc, hcc, hfi, fun _ h => ?_⟩
  simp [hsum] at h

/-- r 36.6(2): a defendant's offer to pay by instalments over more than 14
days is not a Part 36 offer while it is unaccepted. -/
theorem late_payment_not_part36_unless_accepted (c : Case) (o : Offer)
    (hd : o.offeror = .defendant) (hl : 14 < o.paymentDaysAfterAcceptance) :
    ¬ c.isPart36 o false := by
  rintro ⟨-, h⟩
  rcases h hd with h | h
  · omega
  · cases h

/-! ### The relevant period (r 36.3(g)) -/

/-- The relevant period. -/
inductive RelevantPeriod
  /-- r 36.3(g)(i): the period specified under r 36.5(1)(c), or a longer
  agreed period, counted in days after the offer is made. -/
  | days (n : Nat)
  /-- r 36.3(g)(ii): the period up to the end of the trial. -/
  | untilEndOfTrial
  deriving DecidableEq, Repr

/-- r 36.3(g). -/
def relevantPeriod (c : Case) (o : Offer) : RelevantPeriod :=
  if c.shortOfTrial o.made then .untilEndOfTrial else .days o.periodDays

/-- A valid offer made not less than 21 days before trial has a relevant
period of at least 21 days. -/
theorem relevantPeriod_ge_21 (c : Case) (o : Offer) (hv : c.validForm o)
    (hs : c.shortOfTrial o.made = false) :
    ∃ n, c.relevantPeriod o = .days n ∧ 21 ≤ n := by
  obtain ⟨-, -, h, -⟩ := hv
  rw [hs] at h
  refine ⟨o.periodDays, by simp [relevantPeriod, hs], ?_⟩
  simp only [Bool.false_eq_true, false_or] at h
  unfold Offer.periodDays
  omega

/-- The last day of a day-counted relevant period: "within `n` days" of
the offer being made ends on day `made + n` (r 2.8, `withinDaysAfter_long`).

Modelling choice: r 36.3(g)(ii) says "the period up to the end of such
trial" and does not say when a trial ends. The day judgment is given (if
known) is taken as the end of the trial. -/
def lastDay (c : Case) (o : Offer) : Option Date :=
  match c.relevantPeriod o with
  | .days n => some (o.made + n)
  | .untilEndOfTrial => c.judgment

/-- Day `d` falls within the relevant period (the offeree acts on or
after the day the offer was made and on or before its last day). -/
def within (c : Case) (o : Offer) (d : Date) : Bool :=
  decide (o.made ≤ d) && (c.lastDay o).all fun l => decide (d ≤ l)

/-- The relevant period has expired before day `d` begins. -/
def expired (c : Case) (o : Offer) (d : Date) : Bool :=
  (c.lastDay o).any fun l => decide (l < d)

/-- For a day-counted period, "within" agrees with r 2.8's "within `n`
days after the offer is made". -/
theorem within_iff_withinDaysAfter (c : Case) (o : Offer) (n : Nat) (h21 : 21 ≤ n)
    (hp : c.relevantPeriod o = .days n) (d : Date) :
    c.within o d = true ↔ withinDaysAfter c.cal n o.made d := by
  rw [withinDaysAfter_long c.cal (by omega)]
  simp only [within, lastDay, hp, Option.all_some, Bool.and_eq_true, decide_eq_true_eq]
  simp only [Date.le_iff, Date.add_num]

/-- Once the offer has been made, each day is either within the relevant
period or after it has expired, never both. -/
theorem within_or_expired (c : Case) (o : Offer) (d : Date) (hm : o.made ≤ d) :
    (c.within o d = true ∨ c.expired o d = true) ∧ ¬ (c.within o d = true ∧ c.expired o d = true) := by
  simp only [within, expired, Bool.and_eq_true, decide_eq_true_eq, hm, true_and]
  cases c.lastDay o with
  | none => simp
  | some l =>
    simp only [Option.all_some, Option.any_some, decide_eq_true_eq, Date.le_iff, Date.lt_iff]
    omega

/-! ### r 36.5(4)–(5): interest -/

/-- r 36.5(4): a money offer is inclusive of all interest until the day the
r 36.5(1)(c) period expires or, where r 36.5(2) applies, 21 days after the
offer was made. -/
def interestInclusiveUntil (c : Case) (o : Offer) : Date :=
  if c.shortOfTrial o.made then o.made + 21 else o.made + o.period.getD 0

/-- r 36.5(4)–(5): the date up to which an accepted money offer includes
interest. r 36.5(5) applies only to "A Part 36 offer to accept a sum of
money" (a claimant's offer): if it makes no provision for interest to accrue
"after the date specified in paragraph (4)", it is "treated as inclusive of
all interest up to the date of acceptance if it is later accepted". An offer
to pay, and an offer to accept that does make such provision, stay on the
r 36.5(4) date.

Modelling choice: "later accepted" is read as accepted after the r 36.5(4)
date. An acceptance on or before that date leaves the r 36.5(4) date in
place, so r 36.5(5) never shortens the period for which interest is
included. -/
def interestInclusiveOnAcceptance (c : Case) (o : Offer) (accepted : Date) : Date :=
  if o.offeror = .claimant && !o.interestAccrues && decide (c.interestInclusiveUntil o < accepted)
  then accepted
  else c.interestInclusiveUntil o

end Case

/-! ## r 36.7: when an offer is made -/

/-- r 36.7(2): an offer is made when it is served on the offeree, which for
a document other than a claim form is the r 6.26 deemed date of service. -/
def madeOn (cal : Calendar) (m : Part06.Method) (t : Part06.Instant) : Option Date :=
  Part06.deemedServiceOther cal m t

/-- r 36.7(1): an offer may be made at any time, including before
proceedings start. -/
def mayBeMadeAt (_d : Date) (_proceedingsStarted : Bool) : Bool := true

/-! ## r 36.8: clarification -/

/-- r 36.8(1): the offeree may request clarification within 7 days of the
offer being made. -/
abbrev clarificationRequestInTime (cal : Calendar) (made d : Date) : Prop :=
  withinDaysAfter cal 7 made d

/-- r 36.8(2): the offeree may apply for an order that the offeror clarify
if clarification was not given within 7 days of receiving the request,
unless the trial has started. `clarified` is the day clarification was
given, if ever; `d` is the day of the application. -/
abbrev mayApplyForClarification (c : Case) (requestReceived : Date) (clarified : Option Date)
    (d : Date) : Prop :=
  (c.trialStart.all fun t => decide (d < t)) = true
    ∧ requestReceived.num + 7 < d.num
    ∧ (clarified.all fun x => decide (requestReceived.num + 7 < x.num)) = true

/-- r 36.8(3): an order under r 36.8(2) must specify the date the offer is
treated as made; the offer is then re-dated. -/
def Offer.clarifiedByOrder (o : Offer) (treatedMade : Date) : Offer := { o with made := treatedMade }

/-- No application for clarification is possible during the 7 days the
offeror has to respond. -/
theorem no_clarification_application_early (c : Case) (r : Date) (x : Option Date) (d : Date)
    (h : d.num ≤ r.num + 7) : ¬ mayApplyForClarification c r x d := by
  rintro ⟨-, h', -⟩
  omega

/-! ## r 36.9–36.10: withdrawing or changing the terms -/

/-- What happened to an offer after it was made. Dates are days on which
the relevant notice was served. -/
structure History where
  /-- r 36.9(2): written notice of withdrawal, or of a change of terms
  less advantageous to the offeree, served on this day. -/
  adverseNotice : Option Date := none
  /-- r 36.9(4)(b): the offer's own terms provide that it is withdrawn
  after this day. -/
  automaticWithdrawal : Option Date := none
  /-- r 36.11(1): written notice of acceptance served on this day. -/
  acceptance : Option Date := none
  /-- r 36.10(2)(b): the offeror applied for permission to withdraw or
  change the terms on this day. -/
  permissionApplication : Option Date := none
  /-- r 36.10(3): the court gave that permission. -/
  permissionGranted : Bool := false

namespace Case

/-- On day `d` the offer stands withdrawn (or its original terms replaced).

* A notice served after the relevant period has expired takes effect when
  served (r 36.9(3), (4)(a)).
* A notice served before expiry takes effect only on expiry
  (r 36.10(2)(a)).
* An automatic withdrawal term operates only after expiry
  (r 36.9(4)(b)).

The three cases reduce to one test: the withdrawal date has passed *and*
the relevant period has expired.

Modelling choice: an acceptance served on the same day as a notice of
withdrawal is treated as served first (r 36.9(1) bars withdrawal only
once acceptance has "previously" been served, and the rules give no
time-of-day ordering). Modelling choice: an automatic withdrawal term
that names a day within the relevant period is read as operating at
expiry, by analogy with r 36.10(2)(a). -/
def withdrawnBy (c : Case) (o : Offer) (h : History) (d : Date) : Bool :=
  ((h.adverseNotice.any fun n => decide (n < d)) || (h.automaticWithdrawal.any fun w => decide (w < d)))
    && c.expired o d

/-- r 36.10(2)(b): an application for permission is in time if made within
7 days of the notice of acceptance or, if earlier, before the first day of
trial. -/
def permissionApplicationInTime (c : Case) (accepted p : Date) : Bool :=
  decide (withinDaysAfter c.cal 7 accepted p) && (c.trialStart.all fun t => decide (p < t))

/-- r 36.10(1): the rule applies because a notice of withdrawal or adverse
change was served before expiry of the relevant period, and r 36.10(2)(b)
because the offeree then accepted the original offer before expiry. -/
def rule36_10_2b (c : Case) (o : Offer) (h : History) (a : Date) : Bool :=
  (h.adverseNotice.any fun n => decide (n < a) && !c.expired o n) && !c.expired o a

/-- Acceptance served on day `a` has effect (r 36.9(1), 36.10(2)(b),
36.11(2)): the offer has not already been withdrawn, and it is not the case
that, under r 36.10(2)(b), the offeror applied in time and the court gave
permission to withdraw or change the terms. -/
def acceptanceHasEffect (c : Case) (o : Offer) (h : History) (a : Date) : Bool :=
  !c.withdrawnBy o h a
    && !(c.rule36_10_2b o h a
          && (h.permissionApplication.any fun p => c.permissionApplicationInTime a p)
          && h.permissionGranted)

/-- **r 36.9(3)–(4), 36.10(2)(a)**: however and whenever the offeror tries
to withdraw, an offer is never withdrawn while the relevant period is
running. -/
theorem not_withdrawn_within_period (c : Case) (o : Offer) (h : History) (d : Date)
    (hd : c.within o d = true) : c.withdrawnBy o h d = false := by
  have hm : o.made ≤ d := by
    simp only [within, Bool.and_eq_true, decide_eq_true_eq] at hd; exact hd.1
  have := (c.within_or_expired o d hm).2
  have he : c.expired o d = false := by
    cases h' : c.expired o d
    · rfl
    · exact absurd ⟨hd, h'⟩ this
  simp [withdrawnBy, he]

/-- **r 36.11(2)**: an offer that has not been withdrawn (no notice, no
automatic withdrawal) may be accepted at any time. -/
theorem accept_any_time_unless_withdrawn (c : Case) (o : Offer) (h : History) (a : Date)
    (hn : h.adverseNotice = none) (hw : h.automaticWithdrawal = none) :
    c.acceptanceHasEffect o h a = true := by
  simp [acceptanceHasEffect, withdrawnBy, rule36_10_2b, hn, hw]

/-- **r 36.10(2)(b)**: an acceptance served within the relevant period has
effect, even after a notice of withdrawal, unless the court gives the
offeror permission to withdraw. -/
theorem acceptance_within_period_stands (c : Case) (o : Offer) (h : History) (a : Date)
    (hw : c.within o a = true) (hp : h.permissionGranted = false) :
    c.acceptanceHasEffect o h a = true := by
  simp [acceptanceHasEffect, not_withdrawn_within_period c o h a hw, hp]

/-- **r 36.9(4)(a)**: after expiry, a notice of withdrawal takes effect on
service, without permission, so a later acceptance is ineffective. -/
theorem notice_after_expiry_defeats_later_acceptance (c : Case) (o : Offer) (h : History)
    (n a : Date) (hn : h.adverseNotice = some n) (hlt : n < a) (he : c.expired o n = true) :
    c.acceptanceHasEffect o h a = false := by
  have hea : c.expired o a = true := by
    revert he
    simp only [expired]
    cases c.lastDay o with
    | none => simp
    | some l =>
      simp only [Option.any_some, decide_eq_true_eq, Date.lt_iff]
      rw [Date.lt_iff] at hlt
      omega
  simp [acceptanceHasEffect, withdrawnBy, hn, hlt, hea]

/-- **r 36.9(4)(b)**: an automatic withdrawal term operates once the
relevant period has expired and its date has passed. -/
theorem automatic_withdrawal_after_expiry (c : Case) (o : Offer) (h : History) (w a : Date)
    (hw : h.automaticWithdrawal = some w) (hlt : w < a) (he : c.expired o a = true) :
    c.acceptanceHasEffect o h a = false := by
  simp [acceptanceHasEffect, withdrawnBy, hw, hlt, he]

end Case

/-- r 36.9(5): an offer changed to be *more* advantageous to the offeree is
a new Part 36 offer on the improved terms, made when the notice is served,
with a period of 21 days or the longer period stated in the notice
(subject to r 36.5(2)). -/
def Offer.improve (o : Offer) (noticeServed : Date) (newSum : Option Nat)
    (longerPeriod : Option Nat) : Offer :=
  { o with made := noticeServed, sum := newSum,
           period := some (max 21 (longerPeriod.getD 21)), agreedPeriod := none }

theorem Offer.improve_period_ge_21 (o : Offer) (d : Date) (s l : Option Nat) :
    21 ≤ ((o.improve d s l).period.getD 0) := by
  simp only [Offer.improve, Option.getD_some]
  omega

/-- r 36.10(3): the court may give permission only if satisfied of both. -/
structure WithdrawalGrounds where
  changeOfCircumstances : Bool
  interestsOfJustice : Bool

def WithdrawalGrounds.mayPermit (g : WithdrawalGrounds) : Bool :=
  g.changeOfCircumstances && g.interestsOfJustice

/-! ## r 36.11: acceptance -/

/-- The circumstances in which r 36.11(3) requires permission to accept. -/
structure AcceptanceFacts where
  /-- r 36.11(3)(a): r 36.15(4) applies (offer by some defendants only, in a
  case that is neither joint/alternative nor several). -/
  r36_15_4 : Bool := false
  /-- r 36.11(3)(b): r 36.20(3)(b) applies (offer intended to include
  deductible amounts) ... -/
  r36_20_3b : Bool := false
  /-- ... and further deductible amounts have been paid to the claimant
  since the date of the offer. -/
  furtherDeductiblesPaid : Bool := false
  /-- r 36.11(3)(c): an apportionment is required under r 41.3A (Fatal
  Accidents Act 1976 and Law Reform (Miscellaneous Provisions) Act 1934). -/
  apportionment41_3A : Bool := false

/-- r 36.11(3): the court's permission is required to accept on day `a`. -/
def Case.permissionNeeded (c : Case) (o : Offer) (x : AcceptanceFacts) (a : Date) : Bool :=
  x.r36_15_4 || (x.r36_20_3b && c.expired o a && x.furtherDeductiblesPaid)
    || x.apportionment41_3A || c.trialInProgress a

/-- **r 36.11(3)(d)**: once a trial is in progress, no Part 36 offer can be
accepted without the court's permission. -/
theorem permission_needed_during_trial (c : Case) (o : Offer) (x : AcceptanceFacts) (a : Date)
    (h : c.trialInProgress a = true) : c.permissionNeeded o x a = true := by
  simp [Case.permissionNeeded, h]

/-- In an ordinary case (none of r 36.11(3)(a)–(c)), before the trial
starts no permission is needed. -/
theorem no_permission_before_trial (c : Case) (o : Offer) (a : Date)
    (h : (c.trialStart.all fun t => decide (a < t)) = true) :
    c.permissionNeeded o {} a = false := by
  simp only [Case.permissionNeeded, Bool.false_and, Bool.or_false, Bool.false_or,
    Case.trialInProgress]
  cases ht : c.trialStart with
  | none => simp
  | some t =>
    rw [ht] at h
    simp only [Option.all_some, decide_eq_true_eq, Date.lt_iff] at h
    simp only [Option.any_some, Bool.and_eq_false_iff, decide_eq_false_iff_not, Date.le_iff]
    left; omega

/-- r 36.11(4): where permission is given, the court must make an order
about costs unless the parties have agreed them, and may apply r 36.13. -/
def mustMakeCostsOrderOnPermission (costsAgreed : Bool) : Bool := !costsAgreed

/-! ## r 36.12: split trials -/

/-- r 36.12: where there has been a trial but the case is not decided, an
offer relating only to decided parts or issues can no longer be accepted;
any other offer cannot be accepted earlier than 7 clear days after
judgment in that trial, unless the parties agree. -/
abbrev splitTrialMayAccept (cal : Calendar) (judgment : Date) (onlyDecidedIssues agreed : Bool)
    (a : Date) : Prop :=
  onlyDecidedIssues = false ∧ (agreed = true ∨ atLeastDaysAfter cal 7 judgment a)

/-- r 36.12(3): absent agreement, acceptance after a split trial is
possible from the 8th day after judgment. -/
theorem splitTrial_iff (cal : Calendar) (j a : Date) :
    splitTrialMayAccept cal j false false a ↔ j.num + 8 ≤ a.num := by
  simp only [splitTrialMayAccept, atLeastDaysAfter_long cal (show 5 < 7 by decide), true_and,
    Bool.false_eq_true, false_or]

/-! ## Dated examples -/

section Examples

/-- A claimant's offer to accept £20,000 served by email at 5 p.m. on
Friday 5 January 2024, with the minimum 21-day period; trial fixed for
3 June 2024. -/
def exCase : Case := { trialStart := some (Date.ofYMD 2024 6 3), judgment := some (Date.ofYMD 2024 6 7) }

/-- An email sent after 4.30 p.m. on Friday 5 January 2024 is served on
Monday 8 January 2024 (r 6.26), so the offer is made that day (r 36.7(2)). -/
example : madeOn Calendar.englandWales .otherElectronic (Part06.Instant.at (Date.ofYMD 2024 1 5) 17 0)
    = some (Date.ofYMD 2024 1 8) := by decide

def exOffer : Offer :=
  { offeror := .claimant, inWriting := true, statesPart36 := true, period := some 21,
    scope := .whole, statesScope := true, statesCounterclaim := true,
    made := Date.ofYMD 2024 1 8, sum := some 2000000 }

example : exCase.validForm exOffer := by decide
example : exCase.isPart36 exOffer false := by decide
example : exCase.relevantPeriod exOffer = .days 21 := by decide
/-- The relevant period ends on Monday 29 January 2024. -/
example : exCase.lastDay exOffer = some (Date.ofYMD 2024 1 29) := by decide
example : exCase.within exOffer (Date.ofYMD 2024 1 29) = true := by decide
example : exCase.expired exOffer (Date.ofYMD 2024 1 30) = true := by decide

/-- r 36.5(4)–(5): the claimant's offer made on 8 January 2024 with a 21-day
period includes interest to 29 January 2024. Accepted on 20 February 2024
with no provision for interest to accrue, it includes interest to 20
February; with such provision, to 29 January. A defendant's offer to pay
stays on 29 January (r 36.5(5) covers only an offer to accept). -/
example : exCase.interestInclusiveUntil exOffer = Date.ofYMD 2024 1 29 := by decide
example : exCase.interestInclusiveOnAcceptance exOffer (Date.ofYMD 2024 2 20)
    = Date.ofYMD 2024 2 20 := by decide
example : exCase.interestInclusiveOnAcceptance { exOffer with interestAccrues := true }
    (Date.ofYMD 2024 2 20) = Date.ofYMD 2024 1 29 := by decide
example : exCase.interestInclusiveOnAcceptance { exOffer with offeror := .defendant }
    (Date.ofYMD 2024 2 20) = Date.ofYMD 2024 1 29 := by decide
example : exCase.interestInclusiveOnAcceptance exOffer (Date.ofYMD 2024 1 15)
    = Date.ofYMD 2024 1 29 := by decide

/-- The same offer with a 14-day period is not a Part 36 offer. -/
example : ¬ exCase.isPart36 { exOffer with period := some 14 } false := by decide

/-- Made on 20 May 2024 (14 days before the 3 June trial), the 14-day
period no longer matters: r 36.5(2). The relevant period then runs to the
end of the trial (r 36.3(g)(ii)). -/
example : exCase.isPart36 { exOffer with period := some 14, made := Date.ofYMD 2024 5 20 } false := by
  decide
example : exCase.relevantPeriod { exOffer with made := Date.ofYMD 2024 5 20 } = .untilEndOfTrial := by
  decide
/-- 12 May 2024 is exactly 21 clear days before 3 June: not "less than 21
days before" trial, so the 21-day period is required. -/
example : exCase.shortOfTrial (Date.ofYMD 2024 5 12) = false := by decide
example : exCase.shortOfTrial (Date.ofYMD 2024 5 13) = true := by decide

/-- Notice of withdrawal served on 15 January 2024 (inside the period):
an acceptance on 29 January still has effect ... -/
example : exCase.acceptanceHasEffect exOffer { adverseNotice := some (Date.ofYMD 2024 1 15) }
    (Date.ofYMD 2024 1 29) = true := by decide
/-- ... but one on 30 January does not: the notice took effect on expiry. -/
example : exCase.acceptanceHasEffect exOffer { adverseNotice := some (Date.ofYMD 2024 1 15) }
    (Date.ofYMD 2024 1 30) = false := by decide
/-- If the offeree accepted on 29 January and the offeror applied for
permission on 2 February (within 7 days) and obtained it, the acceptance
has no effect (r 36.10(2)(b), (3)). -/
example : exCase.acceptanceHasEffect exOffer
    { adverseNotice := some (Date.ofYMD 2024 1 15), permissionApplication := some (Date.ofYMD 2024 2 2),
      permissionGranted := true } (Date.ofYMD 2024 1 29) = false := by decide
/-- An application on 6 February is out of time (more than 7 days). -/
example : exCase.acceptanceHasEffect exOffer
    { adverseNotice := some (Date.ofYMD 2024 1 15), permissionApplication := some (Date.ofYMD 2024 2 6),
      permissionGranted := true } (Date.ofYMD 2024 1 29) = true := by decide

/-- Clarification request of 15 January 2024 (7 days after 8 January) is in
time; 16 January is not. -/
example : clarificationRequestInTime Calendar.englandWales (Date.ofYMD 2024 1 8) (Date.ofYMD 2024 1 15) := by
  decide
example : ¬ clarificationRequestInTime Calendar.englandWales (Date.ofYMD 2024 1 8) (Date.ofYMD 2024 1 16) := by
  decide

/-- Split trial: liability judgment on 1 March 2024; acceptance possible from
9 March. -/
example : splitTrialMayAccept Calendar.englandWales (Date.ofYMD 2024 3 1) false false (Date.ofYMD 2024 3 9) := by
  decide
example : ¬ splitTrialMayAccept Calendar.englandWales (Date.ofYMD 2024 3 1) false false (Date.ofYMD 2024 3 8) := by
  decide

/-- The trial is in progress from 3 June until judgment on 7 June 2024. -/
example : exCase.trialInProgress (Date.ofYMD 2024 6 5) = true := by decide
example : exCase.trialInProgress (Date.ofYMD 2024 6 7) = false := by decide

end Examples

end Part36
end CPR
