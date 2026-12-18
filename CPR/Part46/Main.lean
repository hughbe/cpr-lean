import CPR.Part02.Time
import CPR.Part03.Main
import CPR.Part21.Main
import CPR.Part44.Main

/-!
# CPR Part 46: Costs – Special Cases

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/46>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-46-costs-special-cases>
(page "Updated: Sunday, 1 October 2023"). Practice Direction 46 (page
"Updated: Saturday, 6 April 2024") is used only where a rule cannot be applied
without it: the hourly rate of r 46.5(4)(b) (PD 46 para 3.4), the stage
maxima of r 46.21(3) (PD 46 para 11.1, Tables A and B), and the
wasted-costs conditions of PD 46 paras 5.5–5.8, which say when an order
under r 46.8 is appropriate. The whole of PD 46 is modelled in
`CPR/PD/PD46.lean`.

This file covers Sections I–IV (rr 46.1–46.14). Sections V–IX
(rr 46.15–46.28: judicial review interveners, judicial review costs capping,
IPEC scale costs, environmental review, Aarhus Convention claims) are in
`CPR/Part46/Review.lean`, which type-checks on its own and does not import
this file. The table covers the whole Part.

| Rule | Subject | Status | Where |
|---|---|---|---|
| r 46.1 | Pre-commencement / non-party disclosure costs | formalised: the four statutory powers, the general rule (costs of application and of compliance), the (3) factors; the different order itself is discretionary | Main |
| r 46.2 | Costs orders for or against non-parties | formalised: when the rule applies, joinder for costs only and reasonable opportunity to attend as preconditions, (3) disapplication of rr 19.4, 20.7 | Main |
| r 46.3 | Trustees and personal representatives | formalised: when it applies, unrecovered costs out of the fund, indemnity basis | Main |
| r 46.4 | Costs payable by or to a child or protected party | formalised: when it applies, mandatory detailed assessment and its exceptions (PD 46 para 2.1 as a flag), assessment of costs payable to the party, (4) certified amount only, (5) summary assessment | Main |
| r 46.5 | Litigants in person | formalised: two-thirds cap (disbursements outside it), recoverable categories, proven loss vs the PD rate (£24/h for time spent on or after 1 Oct 2025, £19/h before), no witness allowance, who is a litigant in person | Main |
| r 46.6 | Group litigation orders | formalised: common/individual costs, several liability for an equal share, paying group litigant's liability; (5) proportions modelled as a percentage; (6)–(7) structural | Main |
| r 46.7 | Pro bono orders | formalised: cap at Part 45 fixed costs or notional costs, payment to the prescribed charity, 7-day copy; (4) reading modifications structural | Main |
| r 46.8 | Wasted costs orders | formalised: reasonable opportunity as a precondition, (3) amount specified or referred, (4) notice to client; with the PD 46 para 5.5 conditions and para 5.7 two stages | Main |
| r 46.9 | Basis of solicitor and client assessment | formalised: scope, s 74(3) Solicitors Act 1974, indemnity basis and the (3) presumptions; (4) structural; plus the s 70(9) "one fifth" rule | Main |
| r 46.10 | Solicitor and client assessment procedure | formalised: 28/14/14-day steps and the 3-month hearing request; (6) contrary order as an override | Main |
| r 46.11 | — | omitted by S.I. 2023/572 r 16(3) (1 Oct 2023) | — |
| r 46.12 | — | omitted by S.I. 2023/572 r 16(4) (1 Oct 2023) | — |
| r 46.13 | Costs following allocation etc. | formalised: (1) pre-allocation orders unaffected, (3) restriction of unallocated standard-basis costs; (2) omitted by S.I. 2023/572 r 16(5) | Main |
| r 46.14 | Costs-only proceedings | formalised: when it applies, Part 8 claim with the agreement, (6) consequences of not following it, (7) r 44.5 disapplied | Main |
| r 46.15 | JR: costs against interveners | structural (who may apply) | Review |
| r 46.16 | JR costs capping orders: scope | formalised (CJCA 2015 orders only, not r 3.19) | Review |
| r 46.17 | Applications for JR costs capping orders | formalised: contents of the evidence, service and dispensation | Review |
| r 46.18 | Directions about members of a body corporate | formalised | Review |
| r 46.19 | Applications to vary JR costs capping orders | formalised | Review |
| r 46.20 | IPEC scale costs: scope | formalised | Review |
| r 46.21 | Amount of IPEC scale costs | formalised: £60,000 / £30,000 caps after set-off, stage maxima (PD Tables A and B), additional recoverable items, VAT | Review |
| r 46.22 | r 63.26(2) costs additional to the caps | formalised | Review |
| r 46.23 | Environmental review costs | formalised: no costs between parties unless unreasonable or improper conduct; 7-day notification | Review |
| r 46.24 | Aarhus: scope and interpretation | formalised: what is an Aarhus Convention claim; which appeals are in scope | Review |
| r 46.25 | Aarhus: opting out etc. | formalised (per claimant) | Review |
| r 46.26 | Aarhus: limits | formalised: £5,000 / £10,000 / £35,000, per party irrespective of receiving parties | Review |
| r 46.27 | Aarhus: varying the limits | formalised: "prohibitively expensive", the two conditions, how and when to apply | Review |
| r 46.28 | Aarhus: challenging Aarhus status | formalised: when the limits survive a denial, costs of the determination | Review |

Counts (28 rules): 25 formalised, 0 partial, 1 structural (r 46.15),
2 omitted (rr 46.11, 46.12, by S.I. 2023/572). Within formalised rules, r 46.1(3)
(the different order), r 46.6(6)–(7), r 46.7(4), r 46.9(4) and r 46.28(2)
are discretions or duties modelled only structurally.

Money: **pence** (`Nat`) in Sections I–IV, because r 46.5 involves an hourly
rate and a two-thirds fraction; **pounds** in `Review.lean`, where every sum
is in whole pounds.

The bases of assessment are those of r 44.3 (`Part44.Basis`, from
`CPR.Part44.Main`). `CPR.Track` and `Part21.Party` are reused.

**r 46.5 rate.** The rate under r 46.5(4)(b) is the one "set out in Practice
Direction 46"; PD 46 para 3.4 says **£24 per hour**. That figure applies
only to time spent on or after 1 October 2025 (186th PD Update, transitional
provision 1); time spent before that date is allowed at the earlier figure
of £19 per hour (`lipHourlyRateOn`).
`lipHourlyRate` is the £24 figure.

## Source check

The legislation.gov.uk text
<https://www.legislation.gov.uk/uksi/1998/3132/part/46> is "up to date with
all changes known to be in force on or before 14 December 2026"; its
outstanding-changes box lists only S.I. 2026/97 r 7(3)(c), (4), inserting
rr 77.1A(c) and 77.2A, which do not touch Part 46. The justice.gov.uk text
served on 14 December 2026 contains every amendment shown on
legislation.gov.uk (despite its 2023 footer), so the two texts do not differ
in substance.
Cosmetic differences [QA b3-part46]: "district judge" in lower case,
"sub-sections", "(a )£5,000" spacing in rr 46.26 and 46.28, and footnote
numbers run into Act years.
Recent amendments, all modelled: r 46.2(3) (rr 19.4, 20.7 disapplied for
joinder for costs only), S.I. 2025/893 r 8, 1 October 2025; r 46.7(1) and
r 46.14(5) wording, S.I. 2024/839 r 12, 1 October 2024; r 46.4(2)(b)(ii)
("Section IV" of Part 45), rr 46.11, 46.12 and 46.13(2) omitted and
Section IX (Aarhus) inserted, S.I. 2023/572 r 16, 1 October 2023 (statuses
above name the instrument).

PD 46 (justice.gov.uk page footer still "Updated: Saturday, 6 April 2024",
text current): the £24 figure in para 3.4 was substituted for £19 by the
186th Practice Direction Update (signed 16 July 2025), in force 1 October
2025, with a transitional provision: the new figure "applies only to an
amount for the time reasonably spent by a self represented litigant doing
the work ... on or after" that date. That transitional provision is modelled
(`lipHourlyRateOn`, `WorkItem.amountOn`); `lipHourlyRate` (£24) and
`WorkItem.amount` use the current figure. [QA pd46-para3-4] The PD 46 page
prints "3.4 The amount, which may be allowed to a self represented litigant
under rule 46.5(4)(b), is £24 per hour." with no note of the transitional
provision, so time spent before 1 October 2025 appears to be allowed at
£24 rather than £19 an hour.
None of the 187th–199th PD Updates amends
PD 46 para 3.4 or the IPEC tables of para 11.1.

## Points in the official text

* [QA part46-contents] The contents table of Part 46 on legislation.gov.uk
  still lists "Costs on the small claims track and fast track 46.11" and
  "Limitation on amount court may allow where a claim allocated to the fast
  track settles before trial 46.12", though both rules were omitted from
  1 October 2023 by S.I. 2023/572 r 16(3), (4) and the body prints them as
  omitted. justice.gov.uk shows "Omitted" against both in its contents.
-/

namespace CPR
namespace Part46

open Date Part02

/-- Sum of a list of amounts. -/
def sumNat : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumNat xs

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-! # Section I: costs payable by or to particular persons -/

/-! ## r 46.1: pre-commencement disclosure and non-party disclosure -/

namespace PreCommencement

/-- r 46.1(1): the four statutory powers that bring the rule into play. -/
inductive Power
  /-- s 33 Senior Courts Act 1981 (before commencement). -/
  | sca33
  /-- s 52 County Courts Act 1984 (before commencement). -/
  | cca52
  /-- s 34 Senior Courts Act 1981 (against a non-party). -/
  | sca34
  /-- s 53 County Courts Act 1984 (against a non-party). -/
  | cca53
  deriving DecidableEq, Repr

/-- r 46.1(1)(a): powers exercisable before commencement of proceedings. -/
def Power.beforeCommencement : Power → Bool
  | .sca33 | .cca52 => true
  | .sca34 | .cca53 => false

/-- r 46.1(3): the circumstances the court has regard to (among all the
circumstances) when making a different order. -/
structure Factors where
  /-- r 46.1(3)(a): it was reasonable for the respondent to oppose. -/
  reasonableToOppose : Bool
  /-- r 46.1(3)(b): the parties complied with any relevant pre-action protocol. -/
  protocolComplied : Bool
  deriving Repr

/-- The costs the person against whom the order is sought (the respondent)
is awarded. -/
structure Award where
  /-- r 46.1(2)(a). -/
  costsOfApplication : Bool
  /-- r 46.1(2)(b). -/
  costsOfComplying : Bool
  deriving DecidableEq, Repr

/-- r 46.1(2): the general rule — the respondent gets both. -/
def generalRule : Award := ⟨true, true⟩

/-- r 46.1(2)–(3): the outcome is the general rule unless the court makes a
different order (`some a`). -/
def award (different : Option Award) : Award := different.getD generalRule

/-- Absent a different order, the respondent recovers both the costs of the
application and the costs of complying with any order, whoever "won". -/
theorem respondent_recovers_by_default :
    (award none).costsOfApplication = true ∧ (award none).costsOfComplying = true :=
  ⟨rfl, rfl⟩

end PreCommencement

/-! ## r 46.2: costs orders in favour of or against non-parties -/

namespace NonParty

/-- The court is considering, under s 51 Senior Courts Act 1981, a costs order
in favour of or against a person who is not a party. -/
structure Consideration where
  /-- r 46.2(2)(a)(i): an order against the Lord Chancellor where he provided
  legal aid to a party. -/
  lordChancellorLegalAid : Bool
  /-- r 46.2(2)(a)(ii): a wasted costs order (r 46.8). -/
  wastedCosts : Bool
  /-- r 46.2(2)(b): proceedings to which r 46.1 applies. -/
  rule46_1Proceedings : Bool
  /-- r 46.2(1)(a): the person has been added as a party for costs only. -/
  addedForCostsOnly : Bool
  /-- r 46.2(1)(b): the person has been given a reasonable opportunity to
  attend a hearing at which the court will consider the matter further. -/
  opportunityToAttend : Bool
  deriving Repr

/-- r 46.2(2): when the rule applies. -/
def Consideration.ruleApplies (c : Consideration) : Bool :=
  !(c.lordChancellorLegalAid || c.wastedCosts || c.rule46_1Proceedings)

/-- r 46.2(1): the procedural preconditions for a non-party costs order are
met. -/
abbrev Consideration.procedureMet (c : Consideration) : Prop :=
  c.ruleApplies = true → c.addedForCostsOnly = true ∧ c.opportunityToAttend = true

/-- A non-party who has not been joined for the purposes of costs cannot be
made subject to an order (where r 46.2 applies). -/
theorem no_order_without_joinder (c : Consideration) (h : c.ruleApplies = true)
    (hj : c.addedForCostsOnly = false) : ¬ c.procedureMet := by
  intro hp; have := (hp h).1; rw [hj] at this; cases this

/-- Nor can the order be made without a reasonable opportunity to attend a
hearing. -/
theorem no_order_without_opportunity (c : Consideration) (h : c.ruleApplies = true)
    (ho : c.opportunityToAttend = false) : ¬ c.procedureMet := by
  intro hp; have := (hp h).2; rw [ho] at this; cases this

/-- r 46.2(2)(a)(ii): a wasted costs order against a legal representative
needs no joinder under r 46.2 (r 46.8 has its own procedure). -/
theorem wasted_costs_outside (c : Consideration) (h : c.wastedCosts = true) :
    c.ruleApplies = false := by
  simp [Consideration.ruleApplies, h]

/-- r 46.2(2)(b): r 46.1 disclosure proceedings need no joinder either. -/
theorem rule46_1_outside (c : Consideration) (h : c.rule46_1Proceedings = true) :
    c.ruleApplies = false := by
  simp [Consideration.ruleApplies, h]

/-- r 46.2(3): rules 19.4 and 20.7 (the usual conditions for adding a
party / for additional claims) apply to a joinder only if it is *not* a
joinder under r 46.2(1). -/
def rules19_4_20_7Apply (joinderUnder46_2 : Bool) : Bool := !joinderUnder46_2

end NonParty

/-! ## r 46.3: trustees and personal representatives -/

namespace Trustee

structure Case where
  /-- r 46.3(1)(a): party in the capacity of trustee or personal representative. -/
  trusteeOrPR : Bool
  /-- r 46.3(1)(b): r 44.5 (costs payable under a contract) applies. -/
  rule44_5Applies : Bool
  /-- The costs of the proceedings (pence). -/
  costs : Nat
  /-- The part recovered from or paid by any other person (pence). -/
  recoveredElsewhere : Nat
  deriving Repr

/-- r 46.3(1). -/
def Case.applies (c : Case) : Bool := c.trusteeOrPR && !c.rule44_5Applies

/-- r 46.3(2): the general rule — the unrecovered costs come out of the fund
or estate.

Modelling choice: PD 46 para 1.1 limits the indemnity to costs *properly*
incurred; `costs` is taken to be the costs properly incurred. -/
def Case.outOfFund (c : Case) : Nat :=
  if c.applies then c.costs - c.recoveredElsewhere else 0

/-- r 46.3(3): costs paid out of the fund are assessed on the indemnity
basis. -/
def basis : Part44.Basis := .indemnity

/-- Between the fund and the other payers, the trustee is made whole. -/
theorem trustee_made_whole (c : Case) (h : c.applies = true) :
    c.costs ≤ c.outOfFund + c.recoveredElsewhere := by
  simp [Case.outOfFund, h]; omega

/-- The fund never pays more than the costs. -/
theorem fund_le_costs (c : Case) : c.outOfFund ≤ c.costs := by
  unfold Case.outOfFund; split <;> omega

end Trustee

/-! ## r 46.4: costs where money is payable by or to a child or protected party -/

namespace ChildCosts

/-- r 46.4(1): "child" and "protected party" as in r 21.1(2), reusing
`Part21.Party` at the relevant date `t`. -/
def isChildOrProtected (p : Part21.Party) (t : Date) : Bool :=
  p.isChild t || p.isProtectedParty

structure Case where
  /-- r 46.4(1): a party is a child or protected party. -/
  childOrProtected : Bool
  /-- r 46.4(1)(a): money ordered or agreed to be paid to or for that party. -/
  moneyToParty : Bool
  /-- r 46.4(1)(b): money ordered to be paid by or on behalf of that party. -/
  moneyByParty : Bool
  /-- The child or protected party is the claimant (r 46.4(4)(a)). -/
  isClaimant : Bool
  /-- r 46.4(3) with PD 46 para 2.1(a)–(d): a circumstance in which the
  court need not order detailed assessment. PD 46 is modelled in
  `CPR/PD/PD46.lean`, where `PD46.withExceptions` sets this flag from the
  para 2.1 circumstances. -/
  pdException : Bool
  /-- r 46.4(5): the costs are only a CFA success fee or DBA balance. -/
  onlySuccessFeeOrDBA : Bool
  /-- r 46.4(5): the court has directed summary assessment. -/
  summaryDirected : Bool
  /-- r 46.4(2)(b)(i): a default costs certificate under r 47.11 has issued
  for the costs payable to the party. -/
  defaultCostsCertificate : Bool
  /-- r 46.4(2)(b)(ii): the costs are payable in proceedings under Section IV
  of Part 45. -/
  part45SectionIV : Bool
  deriving Repr

namespace Case

/-- r 46.4(1). -/
def applies (c : Case) : Bool :=
  c.childOrProtected && (c.moneyToParty || c.moneyByParty)

/-- r 46.4(5): the summary route for success fees / DBA balances. -/
def summaryRoute (c : Case) : Bool := c.onlySuccessFeeOrDBA && c.summaryDirected

/-- r 46.4(2)(a), (3): the court *must* order detailed assessment of the
costs payable by (or out of money belonging to) the party, unless a (3)
exception applies (in which case it *need not*). -/
def mustOrderDetailed (c : Case) : Bool :=
  c.applies && !(c.pdException || c.summaryRoute)

/-- r 46.4(2)(b): on that assessment the court must also assess the costs
payable *to* the party, unless (i) or (ii). -/
def mustAlsoAssessCostsPayableTo (c : Case) : Bool :=
  c.mustOrderDetailed && !(c.defaultCostsCertificate || c.part45SectionIV)

/-- r 46.4(4): where the claimant is a child or protected party and a
detailed assessment has taken place, the only amount payable by the claimant
is the amount certified. `none` means r 46.4(4) does not fix the amount. -/
def payableByClaimant (c : Case) (assessed : Bool) (certified : Nat) : Option Nat :=
  if c.childOrProtected && c.isClaimant && assessed then some certified else none

end Case

/-- Whatever the representative claims, an assessed child claimant pays
exactly the certified amount. -/
theorem child_pays_only_certified (c : Case) (hc : c.childOrProtected = true)
    (hcl : c.isClaimant = true) (certified : Nat) :
    c.payableByClaimant true certified = some certified := by
  simp [Case.payableByClaimant, hc, hcl]

/-- Where money passes to or from a child and no exception applies, detailed
assessment is mandatory. -/
theorem detailed_mandatory (c : Case) (h : c.applies = true)
    (h1 : c.pdException = false) (h2 : c.summaryRoute = false) :
    c.mustOrderDetailed = true := by
  simp [Case.mustOrderDetailed, h, h1, h2]

/-- r 46.4(5): if the costs are only a success fee and the court directs
summary assessment, detailed assessment is not mandatory. -/
theorem success_fee_summary (c : Case) (h1 : c.onlySuccessFeeOrDBA = true)
    (h2 : c.summaryDirected = true) : c.mustOrderDetailed = false := by
  simp [Case.mustOrderDetailed, Case.summaryRoute, h1, h2]

/-- A 17-year-old on 1 June 2026 (born 2 June 2008) is a child for r 46.4;
the next day she is not (and is not a protected party). -/
example : isChildOrProtected ⟨ymd 2008 6 2, false, false⟩ (ymd 2026 6 1) = true := by decide
example : isChildOrProtected ⟨ymd 2008 6 2, false, false⟩ (ymd 2026 6 2) = false := by decide

end ChildCosts

/-! ## r 46.5: litigants in person -/

namespace LitigantInPerson

/-- PD 46 para 3.4 (applied by r 46.5(4)(b)): **£24 per hour**, in pence,
for time spent on or after 1 October 2025 (see `lipHourlyRateOn`).
(Before that date PD 46 para 3.4 gave £19 per hour.) -/
def lipHourlyRate : Nat := 2400

/-- 1 October 2025, when the 186th PD Update raised the PD 46 para 3.4 rate
from £19 to £24 an hour. [QA pd46-para3-4] The PD 46 page shows only the
£24 figure, with no note that time spent before this date is still allowed
at £19. -/
def lipRateChangeDate : Date := Date.ofYMD 2025 10 1

/-- The PD 46 para 3.4 rate for work done on day `d` (pence per hour):
£19 before 1 October 2025, £24 from then (186th PD Update, transitional
provision 1: the £24 figure applies only to time spent on or after that
date). [QA pd46-para3-4] The PD 46 page gives £24 alone; applied to time
spent before 1 October 2025 it over-allows by £5 an hour (`WorkItem.amountOn`
examples below). -/
def lipHourlyRateOn (d : Date) : Nat :=
  if d.num < lipRateChangeDate.num then 1900 else lipHourlyRate

/-- One item of work claimed by the litigant in person (r 46.5(4)). -/
structure WorkItem where
  /-- Time reasonably spent on the work, in minutes. -/
  minutes : Nat
  /-- r 46.5(4)(a): the financial loss the litigant proves for that time, if
  proved (pence). -/
  provenLoss : Option Nat
  deriving Repr

/-- r 46.5(4): proven loss, or else the PD rate for the time reasonably spent.

Modelling choice: time is measured in minutes and the PD rate pro-rated
(£24/h = 40p a minute, so no rounding arises). -/
def WorkItem.amount (w : WorkItem) : Nat :=
  match w.provenLoss with
  | some loss => loss
  | none => w.minutes * lipHourlyRate / 60

/-- r 46.5(4) for work done on day `d`: proven loss, or the PD rate in
force for that day.

Modelling choice: at £19 an hour the per-minute figure is not a whole
number of pence; the pro-rated amount is rounded down. -/
def WorkItem.amountOn (w : WorkItem) (d : Date) : Nat :=
  match w.provenLoss with
  | some loss => loss
  | none => w.minutes * lipHourlyRateOn d / 60

/-- For work done on or after 1 October 2025, `amountOn` is `amount`. -/
theorem WorkItem.amountOn_current (w : WorkItem) (d : Date)
    (h : lipRateChangeDate.num ≤ d.num) : w.amountOn d = w.amount := by
  have : ¬ d.num < lipRateChangeDate.num := by omega
  cases hp : w.provenLoss <;> simp [WorkItem.amountOn, WorkItem.amount, lipHourlyRateOn, this, hp]

/-- The rate rise never reduces what is allowed for a piece of work. -/
theorem WorkItem.amountOn_le (w : WorkItem) (d : Date) : w.amountOn d ≤ w.amount := by
  cases hp : w.provenLoss with
  | some l => simp [WorkItem.amountOn, WorkItem.amount, hp]
  | none =>
    simp only [WorkItem.amountOn, WorkItem.amount, hp, lipHourlyRateOn, lipHourlyRate]
    split
    · exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by decide))
    · exact Nat.le_refl _

/-- Ten hours' unproven work on 30 September 2025: £190; on 1 October 2025:
£240. [QA pd46-para3-4] Read without the transitional provision, the PD 46
page would give £240 for the September work. -/
example : (WorkItem.mk 600 none).amountOn (Date.ofYMD 2025 9 30) = 19000 := by decide
example : (WorkItem.mk 600 none).amountOn (Date.ofYMD 2025 10 1) = 24000 := by decide

/-- The litigant in person's claim (pence). -/
structure Claim where
  /-- r 46.5(3)(a)(i): items of work in categories a legal representative
  would have been allowed for. -/
  items : List WorkItem
  /-- r 46.5(3)(a)(ii): disbursements of a category a legal representative
  would have been allowed. -/
  disbursements : Nat
  /-- r 46.5(3)(b): payments reasonably made for legal services relating to
  the conduct of the proceedings. -/
  legalServices : Nat
  /-- r 46.5(3)(c): costs of expert assistance in assessing the costs claim. -/
  expertAssistance : Nat
  /-- r 46.5(2): the amount (excluding disbursements) which would have been
  allowed had the litigant been represented by a legal representative. -/
  representedAllowance : Nat
  deriving Repr

/-- Two-thirds, rounded down to the penny.

Modelling choice: rounded down, so the cap is never exceeded. -/
def twoThirds (n : Nat) : Nat := 2 * n / 3

namespace Claim

/-- r 46.5(4): the work items at proven loss or the PD rate. -/
def workCosts (c : Claim) : Nat := sumNat (c.items.map WorkItem.amount)

/-- r 46.5(2): the cap on everything except disbursements. -/
def cap (c : Claim) : Nat := twoThirds c.representedAllowance

/-- r 46.5(2)–(4): the costs allowed.

Modelling choice: (i) the two-thirds cap is applied to the aggregate of the
non-disbursement costs against the aggregate represented allowance, not item
by item; (ii) only r 46.5(3)(a)(ii) disbursements are outside the cap: the
(3)(b) payments for legal services and (3)(c) expert assistance are listed
separately from disbursements and are treated as within it. -/
def allowed (c : Claim) : Nat :=
  min (c.workCosts + c.legalServices + c.expertAssistance) c.cap + c.disbursements

end Claim

/-- **r 46.5(2)**: a litigant in person's recoverable costs never exceed
two-thirds of what a legal representative would have been allowed, plus
disbursements. -/
theorem allowed_le_two_thirds (c : Claim) :
    c.allowed ≤ twoThirds c.representedAllowance + c.disbursements := by
  unfold Claim.allowed Claim.cap; omega

/-- Hence a litigant in person never recovers more than a represented party
would have been allowed. -/
theorem allowed_le_represented (c : Claim) :
    c.allowed ≤ c.representedAllowance + c.disbursements := by
  have := allowed_le_two_thirds c
  have : twoThirds c.representedAllowance ≤ c.representedAllowance := by
    unfold twoThirds; omega
  omega

/-- Disbursements are outside the cap: each extra penny of disbursement is
recovered in full. -/
theorem disbursements_recovered_in_full (c : Claim) (k : Nat) :
    ({ c with disbursements := c.disbursements + k } : Claim).allowed = c.allowed + k := by
  simp only [Claim.allowed, Claim.cap, Claim.workCosts]; omega

/-- Below the cap, the litigant recovers exactly what r 46.5(3)–(4) allows. -/
theorem below_cap_in_full (c : Claim)
    (h : c.workCosts + c.legalServices + c.expertAssistance ≤ c.cap) :
    c.allowed = c.workCosts + c.legalServices + c.expertAssistance + c.disbursements := by
  unfold Claim.allowed; omega

/-- r 46.5(4)(b): without proof of loss, `h` hours are worth exactly £24·h. -/
theorem unproven_hours (h : Nat) : (WorkItem.mk (60 * h) none).amount = 2400 * h := by
  simp only [WorkItem.amount, lipHourlyRate]; omega

/-- r 46.5(4)(a): proven loss replaces the PD rate, whether higher or lower. -/
theorem proven_loss_used (m l : Nat) : (WorkItem.mk m (some l)).amount = l := rfl

/-- r 46.5(5): a litigant allowed costs for attending court to conduct the
case is not also entitled to a witness allowance for that attendance. -/
def witnessAllowanceAlso (attendanceCostsAllowed : Bool) : Bool := !attendanceCostsAllowed

/-! ### r 46.5(6): who is a litigant in person -/

/-- The kinds of person named in r 46.5(6). -/
inductive Kind
  /-- An individual not otherwise listed. -/
  | individual
  /-- r 46.5(6)(a): a company or other corporation. -/
  | corporation
  /-- r 46.5(6)(b)(i). -/
  | barrister
  /-- r 46.5(6)(b)(ii). -/
  | solicitor
  /-- r 46.5(6)(b)(iii). -/
  | solicitorsEmployee
  /-- r 46.5(6)(b)(iv): manager of a body recognised under s 9 AJA 1985. -/
  | recognisedBodyManager
  /-- r 46.5(6)(b)(v): authorised person for the conduct of litigation under
  the Legal Services Act 2007. -/
  | authorisedLitigator
  deriving DecidableEq, Repr

def Kind.isLawyer : Kind → Bool
  | .individual | .corporation => false
  | _ => true

structure Litigant where
  kind : Kind
  /-- Acts (for a corporation: acts) without a legal representative. -/
  actsInPerson : Bool
  /-- r 46.5(6)(b): represented by a firm in which that person is a partner. -/
  representedByOwnFirm : Bool
  deriving Repr

/-- r 46.5(6): is the litigant a litigant in person for r 46.5? -/
def Litigant.isLiP (l : Litigant) : Bool :=
  l.actsInPerson && !(l.kind.isLawyer && l.representedByOwnFirm)

/-- A solicitor represented by her own firm is not a litigant in person (her
costs are not subject to the two-thirds cap). -/
example : (Litigant.mk .solicitor true true).isLiP = false := by decide
/-- A company acting without a lawyer is a litigant in person. -/
example : (Litigant.mk .corporation true false).isLiP = true := by decide

/-! ### Worked examples -/

/-- 10 hours' unproven work (£240), £50 disbursements, against a represented
allowance of £2,000: well under the £1,333.33 cap, so £290 is allowed. -/
def ex1 : Claim := ⟨[⟨600, none⟩], 5000, 0, 0, 200000⟩
example : ex1.allowed = 29000 := by decide
example : ex1.cap = 133333 := by decide

/-- 20 hours of proven loss at £150/h (£3,000), represented allowance £3,000:
the costs are capped at two-thirds, £2,000. -/
def ex2 : Claim := ⟨[⟨1200, some 300000⟩], 0, 0, 0, 300000⟩
example : ex2.allowed = 200000 := by decide

/-- As `ex2` but with £400 of court fees (disbursements): £2,400, because
the disbursements are outside the cap. -/
example : ({ ex2 with disbursements := 40000 } : Claim).allowed = 240000 := by decide

end LitigantInPerson

/-! ## r 46.6: costs where the court has made a group litigation order -/

namespace GroupLitigation

/-- r 46.6(2): kinds of costs. -/
inductive CostsKind
  /-- Costs of an individual claim on the group register. -/
  | individual
  /-- (i) GLO issues; (ii) a test claim's individual costs while it is a test
  claim; (iii) the lead representative's administration costs. -/
  | common
  deriving DecidableEq, Repr

/-- r 46.6(3): each of `n` group litigants is severally liable for an equal
proportion of common costs.

Modelling choice: the equal proportion is rounded down to the penny. -/
def equalShare (common n : Nat) : Nat := common / n

/-- The equal shares never add up to more than the common costs. -/
theorem shares_le (common n : Nat) : n * equalShare common n ≤ common :=
  Nat.mul_div_le common n

/-- And they add up exactly where the common costs divide evenly. -/
theorem shares_exact (common n : Nat) (h : n ∣ common) :
    n * equalShare common n = common := by
  unfold equalShare; exact Nat.mul_div_cancel' h

/-- r 46.6(4): the general rule for a paying group litigant: in addition to
any liability to the receiving party, its own individual costs and an equal
share of the common costs. -/
def payingLitigantLiability (individual common n : Nat) : Nat :=
  individual + equalShare common n

/-- r 46.6(5): the direction apportioning the costs of a mixed hearing
between common and individual costs, as a percentage to common costs. -/
structure Apportionment where
  commonPercent : Nat
  valid : commonPercent ≤ 100

def Apportionment.commonPart (a : Apportionment) (costs : Nat) : Nat :=
  costs * a.commonPercent / 100

theorem commonPart_le (a : Apportionment) (costs : Nat) : a.commonPart costs ≤ costs := by
  unfold Apportionment.commonPart
  have := a.valid
  have : costs * a.commonPercent ≤ costs * 100 := Nat.mul_le_mul_left _ this
  omega

/-- 300 group litigants and £1,500,000 of common costs: £5,000 each. -/
example : equalShare 150000000 300 = 500000 := by decide

end GroupLitigation

/-! ## r 46.7: pro bono representation -/

namespace ProBono

inductive Payee
  | prescribedCharity
  | other
  deriving DecidableEq, Repr

/-- An order under s 194(3) Legal Services Act 2007 (pence). -/
structure Order where
  /-- Whether Part 45 (fixed costs) would have applied. -/
  part45Applies : Bool
  /-- r 46.7(1)(a): the Part 45 costs the party would have been entitled to. -/
  fixedCosts : Nat
  /-- r 46.7(1)(b): the costs the paying party would have been ordered to pay
  had the representation not been free. -/
  notionalCosts : Nat
  sum : Nat
  payee : Payee
  deriving Repr

/-- r 46.7(1): the ceiling on the sum. -/
def Order.ceiling (o : Order) : Nat := if o.part45Applies then o.fixedCosts else o.notionalCosts

/-- r 46.7(1)–(2): the order is within the court's power. -/
abbrev Order.valid (o : Order) : Prop := o.payee = .prescribedCharity ∧ o.sum ≤ o.ceiling

theorem must_pay_charity (o : Order) (h : o.valid) : o.payee = .prescribedCharity := h.1

/-- Where Part 45 applies, the sum never exceeds the fixed costs. -/
theorem le_fixed (o : Order) (hp : o.part45Applies = true) (h : o.valid) :
    o.sum ≤ o.fixedCosts := by
  have := h.2; simp [Order.ceiling, hp] at this; exact this

/-- r 46.7(3): the receiving party sends a copy of the order to the prescribed
charity within 7 days of receiving it. -/
abbrev copySentInTime (cal : Calendar) (received sent : Date) : Prop :=
  withinDaysAfter cal 7 received sent

theorem copySentInTime_iff (cal : Calendar) (r s : Date) :
    copySentInTime cal r s ↔ r.num ≤ s.num ∧ s.num ≤ r.num + 7 :=
  withinDaysAfter_long cal (by decide) r s

/-- Order received Friday 18 December 2026: Friday 25 December is the last
day (r 2.8(4) does not apply to a 7-day period). -/
example : copySentInTime ew (ymd 2026 12 18) (ymd 2026 12 25) := by decide
example : ¬ copySentInTime ew (ymd 2026 12 18) (ymd 2026 12 29) := by decide

end ProBono

/-! # Section II: costs relating to legal representatives -/

/-! ## r 46.8: wasted costs orders -/

namespace WastedCosts

/-- r 46.8(3): the order either specifies the amount or refers it. -/
inductive Amount
  /-- r 46.8(3)(a): the amount to be disallowed or paid (pence). -/
  | specified (pence : Nat)
  /-- r 46.8(3)(b): a costs judge or district judge is to decide it. -/
  | referred
  deriving DecidableEq, Repr

/-- r 46.8(2): the representative may make written submissions or, if they
prefer, attend a hearing. -/
inductive Representation
  | written
  | hearing
  deriving DecidableEq, Repr

/-- The court is considering an order under s 51(6) Senior Courts Act 1981
(r 46.8(1)). -/
structure Case where
  /-- r 46.8(2): the representative has had a reasonable opportunity to make
  written submissions or (if preferred) attend a hearing. -/
  reasonableOpportunity : Bool
  /-- PD 46 para 5.5(a): acted improperly, unreasonably or negligently. -/
  improperUnreasonableOrNegligent : Bool
  /-- PD 46 para 5.5(b): that conduct caused a party to incur unnecessary
  costs, or wasted costs already incurred. -/
  causation : Bool
  /-- PD 46 para 5.5(c): it is just in all the circumstances to order
  compensation for all or part of those costs. -/
  just : Bool
  /-- PD 46 para 5.7(a)(i): material which, if unanswered, would be likely to
  lead to an order. -/
  primaFacieCase : Bool
  /-- PD 46 para 5.7(a)(ii): the proceedings are justified notwithstanding
  the likely costs. -/
  proportionate : Bool
  deriving Repr

namespace Case

/-- PD 46 para 5.5: the three conditions. -/
abbrev threeConditions (c : Case) : Prop :=
  c.improperUnreasonableOrNegligent = true ∧ c.causation = true ∧ c.just = true

/-- PD 46 para 5.7(a): the first ("show cause") stage. -/
abbrev firstStage (c : Case) : Prop := c.primaFacieCase = true ∧ c.proportionate = true

/-- r 46.8(2) with PD 46 para 5.5: the court may make a wasted costs order. -/
abbrev mayMakeOrder (c : Case) : Prop :=
  c.reasonableOpportunity = true ∧ c.threeConditions

end Case

/-- **r 46.8(2)**: no wasted costs order can be made without first giving the
legal representative a reasonable opportunity to make representations. -/
theorem no_order_without_opportunity (c : Case) (h : c.reasonableOpportunity = false) :
    ¬ c.mayMakeOrder := by
  intro hm; have := hm.1; rw [h] at this; cases this

/-- Nor can an order be made without improper, unreasonable or negligent
conduct, however much cost was wasted (PD 46 para 5.5(a)). -/
theorem no_order_without_fault (c : Case) (h : c.improperUnreasonableOrNegligent = false) :
    ¬ c.mayMakeOrder := by
  intro hm; have := hm.2.1; rw [h] at this; cases this

/-- Nor can an order be made where the conduct caused no wasted costs
(PD 46 para 5.5(b)). -/
theorem no_order_without_causation (c : Case) (h : c.causation = false) :
    ¬ c.mayMakeOrder := by
  intro hm; have := hm.2.2.1; rw [h] at this; cases this

/-- PD 46 para 5.7–5.8: the general two-stage procedure. Passing the first
stage never dispenses with the opportunity to be heard; para 5.8 lets the
court go straight to the second stage only where that opportunity has
already been given. -/
def mayProceedToSecondStage (c : Case) (adjourned : Bool) : Bool :=
  c.primaFacieCase && c.proportionate && (adjourned || c.reasonableOpportunity)

/-- A wasted costs order as made. -/
structure Order where
  /-- r 46.8(3). -/
  amount : Amount
  /-- r 46.8(4): the court has directed notice to the representative's
  client (of the proceedings or of the order). -/
  clientNoticeDirected : Bool
  deriving Repr

/-- r 46.8(3): every order either fixes the amount or refers it to a costs
judge or district judge. -/
theorem order_fixes_or_refers (o : Order) :
    (∃ n, o.amount = .specified n) ∨ o.amount = .referred := by
  cases o.amount with
  | specified n => exact Or.inl ⟨n, rfl⟩
  | referred => exact Or.inr rfl

end WastedCosts

/-! ## r 46.9: basis of detailed assessment of solicitor and client costs -/

namespace SolicitorClient

/-- A solicitor's bill to a client. -/
structure Bill where
  /-- r 46.9(1): to be paid out of the CLS Fund (LAA 1988 / AJA 1999) or by
  the Lord Chancellor under Part 1 LASPO 2012. -/
  publiclyFunded : Bool
  /-- r 46.9(2): a written agreement expressly permits payment of more than
  could have been recovered from another party. -/
  writtenAgreementPermitsMore : Bool
  deriving Repr

/-- r 46.9(1). -/
def Bill.ruleApplies (b : Bill) : Bool := !b.publiclyFunded

/-- r 46.9(2): s 74(3) Solicitors Act 1974 applies. -/
def Bill.s74_3Applies (b : Bill) : Bool := b.ruleApplies && !b.writtenAgreementPermitsMore

/-- s 74(3) Solicitors Act 1974 (as applied by r 46.9(2)): an item relating
to county court proceedings is allowed at no more than could have been
allowed between the parties. -/
def allowedItem (b : Bill) (claimed interPartes : Nat) : Nat :=
  if b.s74_3Applies then min claimed interPartes else claimed

theorem s74_cap (b : Bill) (h : b.s74_3Applies = true) (c i : Nat) :
    allowedItem b c i ≤ i := by
  simp [allowedItem, h]; omega

/-- r 46.9(3): the indemnity basis. -/
def basis : Part44.Basis := .indemnity

/-- The facts about one item of costs relevant to the r 46.9(3) presumptions. -/
structure Item where
  /-- (a): incurred with the express or implied approval of the client. -/
  approvedIncurring : Bool
  /-- (b): amount expressly or impliedly approved by the client. -/
  approvedAmount : Bool
  /-- (c)(i): of an unusual nature or amount. -/
  unusual : Bool
  /-- (c)(ii): the solicitor told the client the costs might not be recovered
  from the other party. -/
  warned : Bool
  deriving Repr

/-- The (rebuttable, PD 46 para 6.2) presumption that arises. -/
inductive Presumption
  | reasonable
  | unreasonable
  | none
  deriving DecidableEq, Repr

/-- r 46.9(3)(a), (c): presumption about whether the item was reasonably
incurred.

Modelling choice: where (a) and (c) both apply (an unusual item the client
approved without a warning), (c) prevails as the more specific; this matches
PD 46 para 6.1, under which unusual costs are presumed unreasonably incurred
unless the client was told. -/
def Item.incurred (i : Item) : Presumption :=
  if i.unusual && !i.warned then .unreasonable
  else if i.approvedIncurring then .reasonable
  else .none

/-- r 46.9(3)(b): presumption about the amount. -/
def Item.amount (i : Item) : Presumption :=
  if i.approvedAmount then .reasonable else .none

/-- Client approval does not save an unusual item the client was not warned
about. -/
theorem unusual_unwarned (i : Item) (hu : i.unusual = true) (hw : i.warned = false) :
    i.incurred = .unreasonable := by
  simp [Item.incurred, hu, hw]

/-- An approved, warned item is presumed reasonably incurred. -/
theorem approved_warned (i : Item) (ha : i.approvedIncurring = true) (hw : i.warned = true) :
    i.incurred = .reasonable := by
  simp [Item.incurred, ha, hw]

/-! ### The "one fifth" rule (s 70(9) Solicitors Act 1974)

This is not a CPR rule. It decides who pays the costs of an assessment
under Part III of the Act (to which r 46.10 applies). -/

inductive Payer
  | solicitor
  | client
  deriving DecidableEq, Repr

/-- The outcome of a solicitor–client assessment (pence). -/
structure Outcome where
  billed : Nat
  assessed : Nat
  /-- s 70(9)(a): the order was made on the solicitor's application and the
  client did not attend. -/
  solicitorAppliedClientAbsent : Bool
  /-- s 70(9)(b), (10): the order otherwise provides. -/
  orderOtherwise : Option Payer
  deriving Repr

/-- s 70(9): the bill is "reduced by one fifth".

Modelling choice: the model reads this as reduced by *at least* one fifth. -/
def Outcome.reducedByFifth (o : Outcome) : Bool := decide (o.billed ≤ 5 * (o.billed - o.assessed))

/-- s 70(9): who pays the costs of the assessment; `none` where s 70(9)(a)
takes the case outside the event rule and the order does not say. -/
def Outcome.payer (o : Outcome) : Option Payer :=
  match o.orderOtherwise with
  | some p => some p
  | none =>
    if o.solicitorAppliedClientAbsent then none
    else if o.reducedByFifth then some .solicitor else some .client

/-- A bill of £10,000 assessed at £8,000 is reduced by exactly one fifth: the
solicitor pays. At £8,001 the client pays. -/
example : (Outcome.mk 1000000 800000 false none).payer = some .solicitor := by decide
example : (Outcome.mk 1000000 800100 false none).payer = some .client := by decide

/-- A bill upheld in full is never paid for by the solicitor under the event
rule. -/
theorem upheld_client_pays (o : Outcome) (h0 : 0 < o.billed) (h : o.billed ≤ o.assessed)
    (hn : o.orderOtherwise = none) (ha : o.solicitorAppliedClientAbsent = false) :
    o.payer = some .client := by
  have : o.billed - o.assessed = 0 := by omega
  simp [Outcome.payer, Outcome.reducedByFifth, hn, ha, this]; omega

end SolicitorClient

/-! ## r 46.10: solicitor and client assessment procedure -/

namespace AssessmentProcedure

/-- The dates of the r 46.10 steps after an order under Part III of the
Solicitors Act 1974. -/
structure Steps where
  order : Date
  breakdownServed : Date
  pointsOfDisputeServed : Date
  replyServed : Option Date
  hearingRequested : Date
  deriving Repr

namespace Steps

/-- r 46.10(2): breakdown within 28 days of the order. -/
abbrev breakdownInTime (cal : Calendar) (s : Steps) : Prop :=
  withinDaysAfter cal 28 s.order s.breakdownServed

/-- r 46.10(3): points of dispute within 14 days after service of the
breakdown. -/
abbrev podInTime (cal : Calendar) (s : Steps) : Prop :=
  withinDaysAfter cal 14 s.breakdownServed s.pointsOfDisputeServed

/-- r 46.10(4): any reply within 14 days of service of the points of dispute. -/
abbrev replyInTime (cal : Calendar) (s : Steps) : Prop :=
  ∀ r, s.replyServed = some r → withinDaysAfter cal 14 s.pointsOfDisputeServed r

/-- r 46.10(5): a request for a hearing date after points of dispute are
served but no later than 3 months after the order.

Modelling choice: "after points of dispute have been served" is satisfied on
the day of service itself. -/
abbrev requestInTime (s : Steps) : Prop :=
  s.pointsOfDisputeServed ≤ s.hearingRequested ∧ s.hearingRequested ≤ s.order.addMonths 3

/-- r 46.10(6): the timetable applies subject to any contrary order;
`override = true` records such an order. -/
abbrev compliant (cal : Calendar) (s : Steps) (override : Bool) : Prop :=
  override = true ∨
    (s.breakdownInTime cal ∧ s.podInTime cal ∧ s.replyInTime cal ∧ s.requestInTime)

end Steps

/-- If both the solicitor and the client use all their time, points of
dispute are served no later than 42 days after the order. -/
theorem pod_within_42_days (cal : Calendar) (s : Steps)
    (h1 : s.breakdownInTime cal) (h2 : s.podInTime cal) :
    s.pointsOfDisputeServed.num ≤ s.order.num + 42 := by
  have a := (withinDaysAfter_long cal (by decide : 5 < 28) _ _).mp h1
  have b := (withinDaysAfter_long cal (by decide : 5 < 14) _ _).mp h2
  omega

/-- A hearing cannot properly be requested before points of dispute exist. -/
theorem no_request_before_pod (s : Steps) (h : s.hearingRequested < s.pointsOfDisputeServed) :
    ¬ s.requestInTime := fun hr => by
  have := hr.1; simp only [Date.lt_iff, Date.le_iff] at h this; omega

/-- Order of Monday 2 February 2026: breakdown by Monday 2 March; points of
dispute (breakdown served 2 March) by Monday 16 March; hearing request by
Saturday 2 May 2026. -/
def ex : Steps := ⟨ymd 2026 2 2, ymd 2026 3 2, ymd 2026 3 16, none, ymd 2026 5 1⟩
example : ex.breakdownInTime ew ∧ ex.podInTime ew ∧ ex.requestInTime := by decide
example : ex.order.addMonths 3 = ymd 2026 5 2 := by decide
example : ¬ ({ ex with breakdownServed := ymd 2026 3 3 } : Steps).breakdownInTime ew := by decide
example : ¬ ({ ex with hearingRequested := ymd 2026 5 4 } : Steps).requestInTime := by decide

end AssessmentProcedure

/-! # Section III: costs on allocation and re-allocation

rr 46.11 and 46.12 and r 46.13(2) were omitted by S.I. 2023/572 r 16(3)–(5)
(1 October 2023). -/

namespace Allocation

/-- r 46.13(1): allocation does not affect costs orders made before it. The
amount of a pre-allocation order after allocation is the same amount. -/
def preAllocationOrderAfterAllocation (amount : Nat) : Nat := amount

/-- r 46.13(3): an assessment of a claim that concluded without allocation. -/
structure UnallocatedAssessment where
  concludedWithoutAllocation : Bool
  basis : Part44.Basis
  /-- The track to which the claim would have been allocated. -/
  notionalTrack : Track
  deriving Repr

/-- r 46.13(3): the power to restrict costs to those allowable on the
notional track exists only on a standard-basis assessment of a claim that
concluded unallocated. -/
def UnallocatedAssessment.mayRestrict (u : UnallocatedAssessment) : Bool :=
  u.concludedWithoutAllocation && u.basis == .standard

/-- If the court restricts, the costs are no more than the notional-track
allowance (pence). -/
def restricted (claimed trackAllowance : Nat) : Nat := min claimed trackAllowance

theorem no_restriction_on_indemnity (u : UnallocatedAssessment) (h : u.basis = .indemnity) :
    u.mayRestrict = false := by
  simp [UnallocatedAssessment.mayRestrict, h]

end Allocation

/-! # Section IV: costs-only proceedings (r 46.14) -/

namespace CostsOnly

structure Dispute where
  /-- r 46.14(1)(a): agreement on all issues, including who pays costs, made
  or confirmed in writing. -/
  writtenAgreementAllIssues : Bool
  /-- r 46.14(1)(b) negated: the parties agreed the amount of costs. -/
  amountAgreed : Bool
  /-- r 46.14(1)(c) negated: proceedings have been started. -/
  proceedingsStarted : Bool
  /-- r 46.14(1A): the PD 27B section 10 procedure applies. PD 27B is
  modelled in `CPR/PD/PD27B/`; `PD27B.section10_not_costs_only` restates
  r 46.14(1A) from that side. -/
  pd27BSection10 : Bool
  deriving Repr

/-- r 46.14(1), (1A). -/
def Dispute.applies (d : Dispute) : Bool :=
  d.writtenAgreementAllIssues && !d.amountAgreed && !d.proceedingsStarted && !d.pd27BSection10

/-- r 46.14(3)–(4): the claim. -/
structure ClaimForm where
  part8 : Bool
  containsOrAccompaniedByAgreement : Bool
  deriving Repr

def ClaimForm.valid (c : ClaimForm) : Bool := c.part8 && c.containsOrAccompaniedByAgreement

/-- r 46.14(6)(a): a party who did not follow the procedure is allowed no more
than it would have been allowed had it done so (pence). -/
def allowedIfNotFollowed (claimed wouldHaveBeen : Nat) : Nat := min claimed wouldHaveBeen

theorem not_followed_no_gain (c w : Nat) : allowedIfNotFollowed c w ≤ w := Nat.min_le_right _ _

/-- r 46.14(7): r 44.5 (contractual costs) does not apply to costs-only
claims. -/
def rule44_5Applies : Bool := false

/-- Once proceedings have been started, r 46.14 is not available. -/
theorem not_after_proceedings (d : Dispute) (h : d.proceedingsStarted = true) :
    d.applies = false := by
  simp [Dispute.applies, h]

end CostsOnly

end Part46
end CPR
