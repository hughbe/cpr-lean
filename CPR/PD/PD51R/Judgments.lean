import CPR.Part45.Commencement
import CPR.Part14.Main
import CPR.Part12.DefaultJudgment
import CPR.Part40.Main
import CPR.Part02.Time

/-!
# Practice Direction 51R, Sections 2B, 7, 11 and 15: fixed costs, admissions, default judgment and payment

Supplements CPR Part 51 (a pilot under r 51.2). The source, the paragraph
table and the source check are in `CPR/PD/PD51R/Main.lean`. This file covers
fixed costs on default and admission judgments (Section 2B), admissions and
repayment plans (Section 7), default judgment and the six-month stay (Section
11), and the form of judgments and the time for paying them (Section 15). It
type-checks on its own.

Money is in **pence**. The fixed costs figures are read from PD 45 Tables 2
and 3 through `Part45.Commencement`.

Annex A, which explains the formula for the affordability calculation (paras
7.10(4) and 7.42A(3)), is published as a separate PDF linked from the page
and is not part of the page text. The calculation is taken as an input
(`AffordabilityResult`).

Points in the text recorded here:

* [QA pd51r-para11] Section 11 opens with a heading and an unnumbered
  paragraph "11.(A1)" that para 11.1(1)(A1) repeats (`defaultBarred`).
* [QA pd51r-para7-46-4] Para 7.46(4) applies "paragraph 7.2 of Civil
  Procedure Rule Practice Direction 14", which is omitted
  (`withdrawalFactors`).
* [QA pd51r-para11-1-5-b] Para 11.1(5)(b) says nothing about instalments
  after the first (`termsFor`).
* [QA pd51r-para11-1-slips] Paras 11.1(6) and 11.1B(6) read "repaid in
  immediately" and "paid in immediately", and the note to para 11.1(7) has
  "fixed fees" (`noPlanTerms`).
* [QA pd51r-para7-slips] Section 7 has the slips "accepts the part admission
  and in full settlement", "if for repayment", "reject to" and "2A)"
  (`proposalOutcome`).
* [QA pd51r-para7-9-za] Condition (za) is printed after (a) in paras 7.9(1),
  7.41C(1) and 7.41D(1) (`settlementRoutePossible`).
* [QA pd51r-para7-4-note] The notes to paras 7.4(6) and 7.7(3) speak of
  "any costs other than court fees", although sub-paragraph (c) of each
  includes fixed costs under Section 2B (`JudgmentPara.includesFixedCosts`).
* [QA pd51r-para7-15-8] Paras 7.15(8) and 7.42F(8) count the 19 days for a
  request to redetermine the judge's plan from the date of the judgment,
  which is entered before the judge orders the plan
  (`no_time_after_late_plan`).
-/

namespace CPR
namespace PD51R
namespace Judgments

open Date Part02 Calendar

/-- `pounds n` is £`n` in pence. -/
def pounds (n : Nat) : Nat := n * 100

/-! ## Section 2B: fixed costs -/

/-- Para 2B.1(1)(b)–(c): the two kinds of judgment Section 2B covers. -/
inductive Kind
  /-- Judgment in default under Section 11. -/
  | default
  /-- Judgment on an admission under paras 7.4, 7.7, 7.40 or 7.41B. -/
  | admission
  deriving DecidableEq, Repr

/-- Para 2B.1(2): Section 2B applies where judgment is entered in default
or on an admission, the claim is worth more than £25 and the claim form
claims fixed commencement costs. -/
def section2BApplies (value : Nat) (claimsFixedCosts : Bool) : Bool :=
  decide (pounds 25 < value) && claimsFixedCosts

/-- Para 2B.1(3): the Table 3 row used. A default judgment takes the row for
judgment in default of an acknowledgment of service under r 12.4(1); a
judgment on an admission takes the row for judgment under r 14.2(5) where the
claimant accepts the defendant's proposal for payment. -/
def table3Row : Kind → Part45.Commencement.JudgmentKind
  | .default => .defaultOfAcknowledgment
  | .admission => .admissionProposalAccepted

/-- Para 2B.1(3): the only costs allowed for the claimant's legal
representative's charges, unless the court orders otherwise: the fixed
commencement costs (PD 45 Table 2; the court serves the claim, so the column
for service other than personal service by the claimant) and the Table 3
amount. -/
def fixedCosts (k : Kind) (value judgment : Nat) : Nat :=
  Part45.Commencement.commencementCosts (some value) false 0 +
    Part45.Commencement.table3 (table3Row k) judgment

/-- A £3,000 default judgment carries £80 commencement costs and £22 entry
costs. -/
example : fixedCosts .default (pounds 3000) (pounds 3000) = pounds 102 := by decide

/-- A £7,500 judgment on an admission carries £100 commencement costs and
£55 entry costs. -/
example : fixedCosts .admission (pounds 7500) (pounds 7500) = pounds 155 := by decide

/-- A pilot default judgment carries the Table 3 sum for default of an
acknowledgment of service, which is always lower than the sum for default of
a defence that r 45.19 would allow on a judgment for default of defence. -/
theorem default_row_lower (j : Nat) :
    Part45.Commencement.table3 (table3Row .default) j <
      Part45.Commencement.table3 .defaultOfDefence j := by
  simp only [table3Row, Part45.Commencement.table3]
  cases decide (Part45.Commencement.pounds 5000 < j) <;> decide

/-- Para 2B.2: a defendant who pays the sum claimed, the court fee and (for a
represented claimant) the fixed commencement costs within 28 days from issue
is liable for no further costs unless the court orders otherwise. -/
abbrev earlyPayment (cal : Calendar) (issued paid : Date) : Prop :=
  withinDaysAfter cal 28 issued paid

/-- Para 2B.2 counts 28 days from issue; r 45.18 counts 14 days from service
of the particulars of claim. For a claim issued on Monday 1 February 2027
and served with particulars deemed served on Thursday 4 February, payment on
Monday 1 March 2027 is early under para 2B.2 but not under r 45.18. -/
example : earlyPayment Calendar.englandWales (ofYMD 2027 2 1) (ofYMD 2027 3 1) ∧
    ¬ Part45.Commencement.noFurtherCosts Calendar.englandWales true (ofYMD 2027 2 4)
      (ofYMD 2027 3 1) := by decide

/-! ## Para 7.1: who may use which route -/

/-- Who is represented by a legal representative. -/
structure Representation where
  claimant : Bool
  defendant : Bool
  deriving DecidableEq, Repr

/-- No party is represented. -/
def Representation.none (r : Representation) : Bool := !r.claimant && !r.defendant

/-- Paras 7.1(1A)(a), 7.6(1), 7.8(1)(za), 7.9(1)(za), 7.41A, 7.41C(1)(za),
7.41D(1)(za): a claimant may propose a settlement agreement instead of
requesting judgment only where no party is represented.

[QA pd51r-para7-9-za] In paras 7.9(1), 7.41C(1) and 7.41D(1) the condition
lettered (za) stands after (a); in para 7.8(1) it stands first. -/
def settlementRoutePossible (r : Representation) : Bool := r.none

/-- Paras 7.3A and 7.38A: where the defendant is represented and the claimant
is not, the claim goes out of the pilot to the CTSC once the claimant has been
told of the admission or part admission. -/
def sentOutAfterNotice (r : Representation) : Bool := r.defendant && !r.claimant

/-- Paras 7.10(1)–(2A) and 7.42A(1): the affordability calculation is made
only for an individual defendant (including a sole trader) where the claimant
acts in person. Where the claimant is represented, the claimant's suggested
plan sends the claim out of the pilot (to the CTSC under para 7.10(2A)). -/
inductive OnRejection
  | affordabilityCalculation
  | sentOutToCTSC
  /-- Paras 7.16(3), 7.42G(3): a defendant that is not an individual. -/
  | sentOutToCNBC
  deriving DecidableEq, Repr

/-- What follows the claimant's rejection of the defendant's plan. -/
def onRejection (r : Representation) (defendantIndividual : Bool) : OnRejection :=
  if !defendantIndividual then .sentOutToCNBC
  else if r.claimant then .sentOutToCTSC else .affordabilityCalculation

/-! ## Paras 7.3 and 7.38: payment within 5 days -/

/-- Paras 7.3(a), 7.4(1), 7.38(a), 7.40: the defendant offers payment that
the claimant receives within 5 days of the date of the admission. The period
is 5 days or less, so Saturdays, Sundays, bank holidays, Christmas Day and
Good Friday do not count (r 2.8(4)). -/
abbrev paidWithinFiveDays (cal : Calendar) (admission received : Date) : Prop :=
  withinDaysAfter cal 5 admission received

/-- For an admission on Friday 18 December 2026, the five counting days are
21, 22, 23, 24 and 29 December (Christmas Day, the weekend and the Boxing Day
holiday on 28 December do not count), so payment received on Tuesday 29
December is in time and on Wednesday 30 December is not. -/
example : lastDayWithin Calendar.englandWales 5 (ofYMD 2026 12 18) = some (ofYMD 2026 12 29) := by
  decide
example : paidWithinFiveDays Calendar.englandWales (ofYMD 2026 12 18) (ofYMD 2026 12 29) := by
  decide
example : ¬ paidWithinFiveDays Calendar.englandWales (ofYMD 2026 12 18) (ofYMD 2026 12 30) := by
  decide

/-! ## The amount of a judgment on an admission or in default -/

/-- The paragraphs that state the amount of a judgment. -/
inductive JudgmentPara
  | p7_4 | p7_7 | p7_8 | p7_9 | p7_12 | p7_13 | p7_14 | p7_15
  | p7_40 | p7_41B | p7_41C | p7_41D | p7_42C | p7_42D | p7_42E | p7_42F
  | p11_1 | p11_1B
  deriving DecidableEq, Repr

namespace JudgmentPara

def all : List JudgmentPara :=
  [p7_4, p7_7, p7_8, p7_9, p7_12, p7_13, p7_14, p7_15, p7_40, p7_41B, p7_41C, p7_41D, p7_42C,
    p7_42D, p7_42E, p7_42F, p11_1, p11_1B]

/-- Whether the judgment includes fixed costs under Section 2B (paras
7.4(6)(c), 7.7(3)(c), 7.40(8)(c), 7.41B(3)(c), 11.1(7)(c), 11.1B(7)(c)).

[QA pd51r-para7-4-note] The notes to paras 7.4(6) and 7.7(3) say that a
claimant must apply for "any costs other than court fees". The model follows
sub-paragraph (c) of each paragraph, which includes fixed costs, as the
notes to paras 7.40(8) and 7.41B(3) do ("court fees or fixed costs"). -/
def includesFixedCosts : JudgmentPara → Bool
  | p7_4 | p7_7 | p7_40 | p7_41B | p11_1 | p11_1B => true
  | _ => false

/-- Whether the paragraph can apply where the claimant is represented. The
settlement agreement paragraphs (7.8, 7.9, 7.41C, 7.41D) need every party in
person; the affordability paragraphs (7.12–7.15, 7.42C–7.42F) are reached
only where the claimant acts in person (paras 7.1(1A)(b), 7.10(2A),
7.42A(1)(a)). -/
def claimantMayBeRepresented : JudgmentPara → Bool
  | p7_8 | p7_9 | p7_41C | p7_41D | p7_12 | p7_13 | p7_14 | p7_15
  | p7_42C | p7_42D | p7_42E | p7_42F => false
  | _ => true

/-- Whether the judgment is for the whole claim (as against the amount
admitted). -/
def wholeClaim : JudgmentPara → Bool
  | p7_4 | p7_7 | p7_8 | p7_9 | p7_12 | p7_13 | p7_14 | p7_15 | p11_1 | p11_1B => true
  | _ => false

end JudgmentPara

/-- Para 2B.1(1)(b)–(c) lists exactly the paragraphs whose judgments include
fixed costs. -/
theorem fixed_costs_paras :
    JudgmentPara.all.filter JudgmentPara.includesFixedCosts =
      [.p7_4, .p7_7, .p7_40, .p7_41B, .p11_1, .p11_1B] := by decide

/-- Every judgment without fixed costs is one that a represented claimant
cannot obtain, so no legal representative's charges are lost by leaving the
costs out. -/
theorem no_fixed_costs_only_in_person (p : JudgmentPara)
    (h : p.includesFixedCosts = false) : p.claimantMayBeRepresented = false := by
  cases p <;> simp_all [JudgmentPara.includesFixedCosts, JudgmentPara.claimantMayBeRepresented]

/-- The sums making up a judgment (pence). -/
structure Sums where
  /-- The claim, or the amount admitted. -/
  principal : Nat
  /-- Interest claimed on the claim form to which the claimant is entitled
  (on the amount admitted, for a part admission). -/
  interest : Nat
  courtFees : Nat
  /-- Fixed costs under Section 2B. -/
  fixedCosts : Nat
  /-- Payments the defendant has already made. -/
  paid : Nat
  deriving DecidableEq, Repr

/-- The amount of the judgment: the claim (or amount admitted), interest,
court fees and, where the paragraph allows them, fixed costs, less payments
already made. Other costs (for example of expert evidence) need an
application. -/
def judgmentSum (p : JudgmentPara) (s : Sums) : Nat :=
  s.principal + s.interest + s.courtFees + (if p.includesFixedCosts then s.fixedCosts else 0) - s.paid

/-- For a £2,000 admitted claim with £60 interest, an £115 court fee, £70
fixed costs and £500 paid, judgment under para 7.7 is for £1,745, and under
para 7.8 (a settlement agreement that broke down, all parties in person) for
£1,675. -/
example : judgmentSum .p7_7 ⟨pounds 2000, pounds 60, pounds 115, pounds 70, pounds 500⟩
    = pounds 1745 := by decide
example : judgmentSum .p7_8 ⟨pounds 2000, pounds 60, pounds 115, pounds 70, pounds 500⟩
    = pounds 1675 := by decide

/-! ## Repayment terms in the judgment -/

/-- A repayment plan: payment of the whole by a date, or by instalments
from a first date. -/
inductive Plan
  | lumpSum (due : Date)
  | instalments (first : Date)
  deriving DecidableEq, Repr

/-- What the judgment states about payment. -/
inductive Terms
  /-- Payment of the whole immediately. -/
  | immediately
  /-- Payment in accordance with the plan. -/
  | asPlan (p : Plan)
  /-- The first instalment by the given date; `laterMonthly` if the
  judgment also requires later instalments at monthly intervals after
  that. -/
  | firstInstalmentBy (d : Date) (laterMonthly : Bool)
  /-- Para 7.15(5), 7.42F(5): the plan is to be determined by a judge. -/
  | toBeDetermined
  deriving DecidableEq, Repr

/-- The repayment terms where the judgment follows a plan whose dates may
have passed (paras 7.7(4)–(5), 7.8(5)–(6), 7.9(5)–(6), 7.12(4)–(4A),
7.13(7)–(8), 7.14(5)–(5A), 7.40(6)–(6A), 7.41B(4)–(5), 7.41C(5)–(6),
7.41D(5)–(6), 7.42C(4)–(4A), 7.42D(7)–(8), 7.42E(5)–(5A), and 11.1(4)–(5)).
A lump sum due before the judgment becomes payable immediately; where the
first instalment date has passed, the first instalment is due one calendar
month after the judgment.

[QA pd51r-para11-1-5-b] Every Section 7 paragraph adds "and with
subsequent instalments to be paid at one calendar month intervals after
that" (`laterMonthly = true`). Para 11.1(5)(b) does not (`laterMonthly =
false`), and para 11.1B has no rule for passed dates at all. -/
def termsFor (judgment : Date) (p : Plan) (laterMonthly : Bool) : Terms :=
  match p with
  | .lumpSum d => if d.num < judgment.num then .immediately else .asPlan p
  | .instalments f =>
    if f.num < judgment.num then .firstInstalmentBy (judgment.addMonths 1) laterMonthly
    else .asPlan p

/-- [QA pd51r-para11-1-5-b] A plan of monthly instalments from 1 January
2027, with judgment on 20 February 2027. Under para 7.7(5)(b) the first
instalment is due on 20 March 2027 and the rest monthly after that. Under
para 11.1(5)(b) the first instalment is due on 20 March 2027 and nothing is
said about the rest, whose dates under the plan (1 February, 1 March, …) are
not moved. Under para 11.1B(5) the judgment follows the plan as it stands,
with two instalments already overdue. -/
example : termsFor (ofYMD 2027 2 20) (.instalments (ofYMD 2027 1 1)) true
    = .firstInstalmentBy (ofYMD 2027 3 20) true := by decide
example : termsFor (ofYMD 2027 2 20) (.instalments (ofYMD 2027 1 1)) false
    = .firstInstalmentBy (ofYMD 2027 3 20) false := by decide

/-- A lump sum due on 31 January 2027, with judgment on 20 February 2027, is
payable immediately. -/
example : termsFor (ofYMD 2027 2 20) (.lumpSum (ofYMD 2027 1 31)) true = .immediately := by decide

/-- A lump sum that fell due before the judgment is always payable
immediately, whichever paragraph applies. -/
theorem overdue_lump_sum_immediate (j d : Date) (b : Bool) (h : d.num < j.num) :
    termsFor j (.lumpSum d) b = .immediately := by
  simp [termsFor, h]

/-- A plan whose dates have not passed is followed as it stands. -/
theorem future_plan_followed (j f : Date) (b : Bool) (h : j.num ≤ f.num) :
    termsFor j (.instalments f) b = .asPlan (.instalments f) := by
  simp [termsFor, Nat.not_lt.mpr h]

/-- Paras 7.4(5), 7.40(7), 11.1(6) and 11.1B(6): where the claimant's request
names no plan, the judgment requires payment of the whole immediately.

[QA pd51r-para11-1-slips] Para 11.1(6) reads "repaid in immediately", para
11.1B(6) "paid in immediately", and the note to para 11.1(7) speaks of
"court fees or fixed fees" where para 11.1B(7) has "fixed costs". -/
def noPlanTerms : Terms := .immediately

/-! ## Redetermination of the plan -/

/-- Paras 7.12(6), 7.14(8), 7.15(8), 7.42C(6), 7.42E(8), 7.42F(8): a request
for redetermination is on time if received within 19 days after the date of
the judgment. On time, it sends the claim out to the defendant's home
court. -/
abbrev redeterminationInTime (cal : Calendar) (judgment received : Date) : Prop :=
  withinDaysAfter cal 19 judgment received

/-- The pilot allows 19 days where r 14.6(5) allows 14, so a request in time
under r 14.6(5) is in time in the pilot. -/
theorem r14_6_5_in_time_in_pilot (cal : Calendar) (j d : Date)
    (h : Part14.redeterminationInTime cal j d) : redeterminationInTime cal j d := by
  rw [Part14.redeterminationInTime_iff] at h
  rw [redeterminationInTime, withinDaysAfter_long cal (by decide)]
  omega

/-- Where judgment is given on Friday 18 December 2026, a request received on
Wednesday 6 January 2027 is in time; one received on 7 January is not. -/
example : redeterminationInTime Calendar.englandWales (ofYMD 2026 12 18) (ofYMD 2027 1 6) := by
  decide
example : ¬ redeterminationInTime Calendar.englandWales (ofYMD 2026 12 18) (ofYMD 2027 1 7) := by
  decide

/-- [QA pd51r-para7-15-8] Under paras 7.15(5)–(6) and 7.42F(5)–(6) the
judgment states that the plan "is to be determined" and a judge orders the
plan afterwards. Paras 7.15(8) and 7.42F(8) count the 19 days from the date
of the judgment. Where the judge orders the plan more than 19 days after the
judgment, no request made on or after the day of that order is on time. -/
theorem no_time_after_late_plan (cal : Calendar) (judgment planOrdered received : Date)
    (hp : judgment.num + 19 < planOrdered.num) (hr : planOrdered.num ≤ received.num) :
    ¬ redeterminationInTime cal judgment received := by
  rw [redeterminationInTime, withinDaysAfter_long cal (by decide)]
  omega

/-- Judgment is entered on Friday 18 December 2026 and the judge orders the
plan on Monday 11 January 2027. A request received on Tuesday 12 January
2027 is out of time under para 7.15(8). -/
example : ¬ redeterminationInTime Calendar.englandWales (ofYMD 2026 12 18) (ofYMD 2027 1 12) := by
  decide
example : (ofYMD 2027 1 11).weekday = .monday ∧ (ofYMD 2027 1 12).weekday = .tuesday := by decide

/-! ## Settlement agreements and the claimant's silence -/

/-- What the defendant does with a proposed settlement agreement (paras 7.8,
7.9, 7.13, 7.14, 7.41C, 7.41D, 7.42D, 7.42E). -/
inductive Answer
  | accepts
  | rejects
  deriving DecidableEq, Repr

/-- The outcome of a proposal for a settlement agreement. -/
inductive ProposalOutcome
  /-- The court stays the proceedings, with liberty to the claimant to
  request judgment if the agreement breaks down. -/
  | stayedWithLiberty
  /-- The claimant may request judgment on admission. -/
  | claimantMayRequestJudgment
  deriving DecidableEq, Repr

/-- The defendant accepts within 7 days of the proposal; a rejection, a late
acceptance or silence lets the claimant request judgment.

Modelling choice: an acceptance after the 7 days is treated as silence.

[QA pd51r-para7-slips] Paras 7.42D(1)(a)(iii) and 7.42E(1)(a)(iii) read "the
settlement agreement if for repayment", para 7.42E(1)(b) reads "reject to the
settlement agreement", para 7.41(1) reads "accepts the part admission and in
full settlement", and para 7.45 numbers a sub-paragraph "2A)". -/
def proposalOutcome (cal : Calendar) (proposed : Date) (answer : Option (Answer × Date)) :
    ProposalOutcome :=
  match answer with
  | some (.accepts, d) =>
    if decide (withinDaysAfter cal 7 proposed d) then .stayedWithLiberty
    else .claimantMayRequestJudgment
  | _ => .claimantMayRequestJudgment

/-- Paras 7.17 and 7.44: if the claimant does not answer within 33 days the
court stays the proceedings; a later answer lifts the stay automatically. -/
inductive ClaimantSilence
  | proceeds
  | stayed
  | stayLifted
  deriving DecidableEq, Repr

def claimantSilence (cal : Calendar) (asked : Date) (answered : Option Date) : ClaimantSilence :=
  match answered with
  | none => .stayed
  | some d => if decide (withinDaysAfter cal 33 asked d) then .proceeds else .stayLifted

/-- Para 7.43: a rejected part admission is treated as a defence of the
whole claim under Section 6 where no party is represented, and goes under
Section 6A where the claimant is represented. -/
inductive DefenceSection
  | section6
  | section6A
  deriving DecidableEq, Repr

def afterRejectedPartAdmission (r : Representation) : Option DefenceSection :=
  if r.none then some .section6 else if r.claimant then some .section6A else none

/-! ## Para 7.45: change of circumstances -/

/-- A repayment schedule for the comparison in para 7.45(3): payment of the
whole by a day, or monthly instalments of an amount (pence). -/
inductive Schedule
  | lumpSum (dueDay : Nat)
  | instalments (amount : Nat)
  deriving DecidableEq, Repr

/-- Para 7.45(3): a plan is more favourable to the defendant if it requires
a lump sum later, or payment by instalments, or smaller instalments. -/
def moreFavourable : Schedule → Schedule → Bool
  | .lumpSum d, .lumpSum d' => decide (d < d')
  | .lumpSum _, .instalments _ => true
  | .instalments a, .instalments a' => decide (a' < a)
  | .instalments _, .lumpSum _ => false

/-- Who applies. -/
inductive Applicant
  | claimant
  | defendant
  deriving DecidableEq, Repr

/-- Para 7.45, Table A: the form. -/
inductive ChangeForm
  | n294 | n244 | n245
  deriving DecidableEq, Repr

/-- Para 7.45(2), Table A. A defendant asks only for a more favourable
plan. -/
def changeForm : Applicant → Bool → Option ChangeForm
  | .claimant, true => some .n294
  | .claimant, false => some .n244
  | .defendant, true => some .n245
  | .defendant, false => none

/-- Paras 7.45(2A)–(2B): Forms N294 (on paper) and N245 send the claim out of
the pilot. -/
def changeSendsOut : ChangeForm → Bool
  | .n294 | .n245 => true
  | .n244 => false

/-- Only a claimant's application to make the plan less favourable to the
defendant can keep the claim in the pilot. -/
theorem only_n244_stays (a : Applicant) (fav : Bool) (f : ChangeForm)
    (h : changeForm a fav = some f) (hs : changeSendsOut f = false) :
    a = .claimant ∧ fav = false := by
  cases a <;> cases fav <;> simp [changeForm] at h <;> subst h <;> simp_all [changeSendsOut]

/-- Para 7.45(1): an application to change the plan needs a judgment on
admission, the end of any 19-day redetermination period, and a change of
circumstances. -/
abbrev mayApplyToChange (cal : Calendar) (judgment today : Date) (changed : Bool) : Prop :=
  ¬ redeterminationInTime cal judgment today ∧ judgment.num ≤ today.num ∧ changed = true

/-! ## Para 7.46: withdrawing an admission -/

/-- Para 7.46(3)–(4): an application for permission to withdraw an admission
sends the claim out of the pilot, with a direction that the court consider
the circumstances in "paragraph 7.2 of Civil Procedure Rule Practice
Direction 14".

[QA pd51r-para7-46-4] The rules index marks PD 14 "OMITTED". The
circumstances the court considers on an application to withdraw an admission
are in r 14.5, as substituted from 1 October 2023; they are modelled as
`Part14.WithdrawalFactors`. -/
abbrev withdrawalFactors := Part14.WithdrawalFactors

/-! ## Paras 7.47 and 7.48 -/

/-- Para 7.47: an informal admission (made electronically, on time, without
the admission screens, and with no other response). The claimant requests
judgment on Form N225 with a copy of the admission, and a judge gives
directions. -/
structure InformalAdmission where
  electronic : Bool
  onTime : Bool
  admissionScreensUsed : Bool
  otherResponse : Bool
  deriving DecidableEq, Repr

def InformalAdmission.applies (i : InformalAdmission) : Bool :=
  i.electronic && i.onTime && !i.admissionScreensUsed && !i.otherResponse

/-- Para 7.48: claims over £25,000 between represented parties with more
than one defendant whose responses differ go out to the CNBC on the last
response. -/
def section7G (amount : Nat) (allRepresented : Bool) (defendants : Nat) (responsesDiffer : Bool) :
    Bool :=
  decide (pounds 25000 < amount) && allRepresented && decide (1 < defendants) && responsesDiffer

/-! ## Section 11: default judgment -/

/-- Para 11.1A: the facts at the date judgment would be entered that bar a
default judgment against a defendant in person. -/
structure InPersonBars where
  /-- (1) the defendant has satisfied the whole claim, including costs. -/
  satisfied : Bool
  /-- (2) the court has received a paper or electronic response, or a
  notice or application from the defendant or another person. -/
  somethingReceived : Bool
  deriving DecidableEq, Repr

/-- Paras 11.1(1), (2A), (3) and 11.1A: default judgment against a defendant
in person on the claimant's request. A moratorium under the Debt Respite
Scheme Regulations 2020 requires an application instead (para 11.1(2A)); if
something has been received the claim goes to a judge (para 11.1A(3)).

[QA pd51r-para11] The heading "Defendant acting in person – when default
judgment cannot be made", which the contents table gives as para 11.1A,
stands at the start of Section 11 before an unnumbered paragraph "11.(A1)",
and para 11.1(1)(A1) repeats that paragraph. -/
def defaultBarred (moratorium : Bool) (b : InPersonBars) : Bool :=
  moratorium || b.satisfied || b.somethingReceived

/-- Para 11.1B(4): the facts at the date of the request against a
represented defendant. -/
structure RepresentedFacts where
  /-- (a) the defendant has responded. -/
  responded : Bool
  /-- (b) the defendant's application to strike out is pending. -/
  strikeOutPending : Bool
  /-- (c) any party's application for summary judgment is pending. -/
  summaryJudgmentPending : Bool
  /-- (d) the defendant has satisfied the whole claim, including costs. -/
  satisfied : Bool
  deriving DecidableEq, Repr

/-- Para 11.1B(4): judgment is entered. -/
def RepresentedFacts.entered (f : RepresentedFacts) : Bool :=
  !f.responded && !f.strikeOutPending && !f.summaryJudgmentPending && !f.satisfied

/-- The para 11.1B(4) facts from the r 12.3(3) bars, with whether the
defendant has responded and whether the claimant has a pending application
for summary judgment. -/
def ofBars (b : Part12.Bars) (responded claimantSJ : Bool) : RepresentedFacts :=
  ⟨responded, b.pendingStrikeOutOrSummaryJudgment, b.pendingStrikeOutOrSummaryJudgment || claimantSJ,
    b.claimSatisfied⟩

/-- Every bar in r 12.3(3)(a)–(b) also bars judgment under para 11.1B(4). -/
theorem r12_3_3_bars_pilot (b : Part12.Bars) (resp cSJ : Bool)
    (h : b.pendingStrikeOutOrSummaryJudgment = true ∨ b.claimSatisfied = true) :
    (ofBars b resp cSJ).entered = false := by
  rcases h with h | h <;> simp [ofBars, RepresentedFacts.entered, h]

/-- Para 11.1B(4)(c) bars judgment while the claimant's own summary judgment
application is pending, which r 12.3(3)(a) (an application by the defendant)
does not. -/
example : (ofBars ⟨false, false, false, false⟩ false true).entered = false ∧
    (Part12.Bars.any ⟨false, false, false, false⟩ true) = false := by decide

/-- Para 11.1B(8): where r 12.11 would apply to a Part 7 claim, or a
moratorium is in place, the claimant must apply for default judgment rather
than request it online. -/
def needsApplication (r12_11 moratorium : Bool) : Bool := r12_11 || moratorium

/-- Para 11.2: six months after issue, with no response and no application
for default or summary judgment, the court stays the proceedings.

Modelling choice: six months are counted by the corresponding date rule
(r 2.10). -/
def sixMonthStayDue (issued today : Date) (responded applied : Bool) : Bool :=
  decide ((issued.addMonths 6).num ≤ today.num) && !responded && !applied

example : sixMonthStayDue (ofYMD 2026 6 18) (ofYMD 2026 12 18) false false = true := by decide
example : sixMonthStayDue (ofYMD 2026 6 19) (ofYMD 2026 12 18) false false = false := by decide

/-! ## Section 15: judgments and payment -/

/-- Para 15.1(1): every judgment, order or direction under the practice
direction states the name and judicial title or official role of its
maker. -/
def formOk (nameStated roleStated : Bool) : Bool := nameStated && roleStated

/-- Para 15.1(2): the last day for paying a money judgment or order: 19 days
after its date, unless the judgment sets another date, the practice
direction specifies another time, or the proceedings or judgment are stayed.
The pilot replaces the 14 days of r 40.11. -/
def lastDayToPay (j : Part40.MoneyJudgment) : Option Date :=
  if j.stayed then none
  else match j.specifiedDate, j.ruleDate with
    | some d, _ => some d
    | none, some d => some d
    | none, none => some (j.date + 19)

/-- Where neither the judgment nor the practice direction sets a date, the
pilot gives five days more than r 40.11. -/
theorem five_more_days (j : Part40.MoneyJudgment) (hs : j.specifiedDate = none)
    (hr : j.ruleDate = none) (hst : j.stayed = false) :
    lastDayToPay j = some (j.date + 19) ∧ j.lastDay = some (j.date + 14) := by
  simp [lastDayToPay, Part40.MoneyJudgment.lastDay, hs, hr, hst]

/-- A judgment on Friday 18 December 2026 is payable by Wednesday 6 January
2027 in the pilot, against Friday 1 January 2027 under r 40.11. -/
example : lastDayToPay ⟨ofYMD 2026 12 18, none, none, false⟩ = some (ofYMD 2027 1 6) ∧
    Part40.MoneyJudgment.lastDay ⟨ofYMD 2026 12 18, none, none, false⟩ = some (ofYMD 2027 1 1) := by
  decide

end Judgments
end PD51R
end CPR
