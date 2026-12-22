import CPR.Part02.Time
import CPR.Part83.Writs

/-!
# Practice Direction 2F: Court sittings

Supplements CPR Part 2.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part02/pd_part39b>,
page "Updated: Tuesday, 7 February 2023", as served on 18 December 2026.
The page's own heading reads "PRACTICE DIRECTION 2F – COURT SITTINGS", and
that number is used here; the address carries "pd_part39b", the number the
practice direction had when it supplemented Part 39. Practice directions are
not published on legislation.gov.uk, so the justice.gov.uk page is the only
published text. The rules it refers to are read from legislation.gov.uk
(SI 1998/3132, up to date to 14 Dec 2026).

| Para     | Subject                                                      | Status |
|----------|--------------------------------------------------------------|--------|
| 1.1(1)   | The four sittings of the Court of Appeal and the High Court   | formalised (dates computed) |
| 1.1(1A)  | Start and end dates falling on a weekend                      | formalised |
| 1.1(2)   | "Spring holiday"                                              | formalised |
| 2.1      | High Court vacation sittings in the Royal Courts of Justice   | formalised |
| 2.2      | Vacation arrangements outside the Royal Courts of Justice     | structural |
| 2.3      | Appeals and applications to a Judge in August and September   | formalised |
| 2.4      | Business and Property Division Masters: no vacation           | formalised |
| 2.5      | King's Bench Masters in August                                | formalised |

Counts: 7 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The one rule cited is r 83.13(3) (para 2.3(2): urgent applications "for
possession under rule 83.13(3)"), which requires permission to issue a writ
of possession against trespassers more than 3 months after the order
(`Part83.trespasserNeedsPermission`). It is current on legislation.gov.uk.

The "spring holiday" of para 1.1(2) is the bank holiday on the last Monday
in May, or a day appointed instead under s 1(2) of the Banking and
Financial Dealings Act 1971. In the years covered by
`Calendar.englandWales` (1999–2029) a day was appointed instead in 2002
(4 June), 2012 (4 June) and 2022 (2 June).

Points in the text:

* [QA pd02f-justice-url] The page for PD 2F is at
  `.../rules/part02/pd_part39b`, and the text "pd_part39a" is printed above
  "This Practice Direction supplements CPR Part 2".
* [QA pd02f-para1-1-1a] Para 1.1(1A) letters its sub-paragraphs "(a) (a)"
  and "(b) (b)".
* [QA pd02f-para1-1-1-c] Para 1.1(1)(c) says the Easter sittings begin on
  the second Tuesday after Easter Sunday "subject to sub-paragraph (3)".
  Para 1.1 has no sub-paragraph (3).
* [QA pd02f-para2-2-b] Para 2.2(b) requires "the concurrence of the
  Business and Property Division". A Division cannot give concurrence;
  para 2.2(a) requires the concurrence of an office-holder (the Senior
  Presiding Judge).
* [QA pd02f-para2-5-1-debt] Para 2.5(1) lists an application "for third
  party debtor order". Part 72 calls the order a "third party debt order".
* [QA pd02f-para2-5-1] Para 2.5(1) allows an application in August "for
  transfer to a county court". Since 22 April 2014 there has been a single
  County Court.
-/

namespace CPR
namespace PD02F

open Date Calendar Part02

/-! ## Para 1.1: the sittings -/

/-- Para 1.1(1A)(a): a start date on a Saturday or Sunday moves to the first
Monday after it. [QA pd02f-para1-1-1a] The text letters this "(a) (a)". -/
def adjustStart (d : Date) : Date :=
  match d.weekdayIndex with
  | 5 => d + 2
  | 6 => d + 1
  | _ => d

/-- Para 1.1(1A)(b): an end date on a Saturday or Sunday moves to the Friday
immediately before it. -/
def adjustEnd (d : Date) : Date :=
  match d.weekdayIndex with
  | 5 => d - 1
  | 6 => d - 2
  | _ => d

/-- The first Tuesday strictly after `d` (Monday has index 0, Tuesday 1). -/
def tuesdayAfter (d : Date) : Date := d + ((7 - d.weekdayIndex) % 7 + 1)

/-- The second Tuesday strictly after `d`. -/
def secondTuesdayAfter (d : Date) : Date := tuesdayAfter d + 7

/-- The last Friday strictly before `d` (Friday has index 4). -/
def fridayBefore (d : Date) : Date := d - ((d.weekdayIndex + 2) % 7 + 1)

/-- Days appointed under s 1(2) of the Banking and Financial Dealings Act
1971 instead of the last Monday in May, as recorded in
`Calendar.englandWales`. -/
def springAppointedInstead : List (Nat × Date) :=
  [(2002, Date.ofYMD 2002 6 4), (2012, Date.ofYMD 2012 6 4), (2022, Date.ofYMD 2022 6 2)]

/-- Para 1.1(2): the spring holiday of year `y`. -/
def springHoliday (y : Nat) : Date :=
  match springAppointedInstead.find? (·.1 == y) with
  | some (_, d) => d
  | none => mondayOnOrBefore (Date.ofYMD y 5 31)

/-- The spring holiday is a bank holiday in England and Wales in each year
from 2020 to 2029, including 2022 when it was moved. -/
theorem springHoliday_is_bank_holiday :
    (List.range 10).all (fun i => Calendar.englandWales.isBankHoliday (springHoliday (2020 + i)))
      = true := by decide

/-- The four sittings. -/
inductive Sittings
  | michaelmas
  | hilary
  | easter
  | trinity
  deriving DecidableEq, Repr

/-- Para 1.1(1) and (1A): the first and last day of sittings `s` in year `y`.
[QA pd02f-para1-1-1-c] The Easter sittings are computed without the
reservation "subject to sub-paragraph (3)", since para 1.1 has no
sub-paragraph (3). -/
def Sittings.span (y : Nat) : Sittings → Date × Date
  /- (a): 1 October to 21 December. -/
  | .michaelmas => (adjustStart (Date.ofYMD y 10 1), adjustEnd (Date.ofYMD y 12 21))
  /- (b): 11 January to the Wednesday before Easter Sunday. -/
  | .hilary => (adjustStart (Date.ofYMD y 1 11), easterSunday y - 4)
  /- (c): the second Tuesday after Easter Sunday to the Friday before the
  spring holiday. -/
  | .easter => (secondTuesdayAfter (easterSunday y), fridayBefore (springHoliday y))
  /- (d): the second Tuesday after the spring holiday to 31 July. -/
  | .trinity => (secondTuesdayAfter (springHoliday y), adjustEnd (Date.ofYMD y 7 31))

/-- Day `d` falls within sittings `s` of its year. -/
def Sittings.contains (s : Sittings) (d : Date) : Bool :=
  let (a, b) := s.span d.year
  decide (a.num ≤ d.num ∧ d.num ≤ b.num)

def Sittings.all : List Sittings := [.michaelmas, .hilary, .easter, .trinity]

/-- Day `d` is in term (within any of the four sittings). -/
def inSittings (d : Date) : Bool := Sittings.all.any (·.contains d)

/-- Day `d` is in vacation. -/
def inVacation (d : Date) : Bool := !inSittings d

abbrev ymd := Date.ofYMD

/-- The sittings of 2027. Easter Sunday is 28 March and the spring holiday
31 May. Hilary: Monday 11 January to Wednesday 24 March. Easter: Tuesday
6 April to Friday 28 May. Trinity: Tuesday 8 June to Friday 30 July (31 July
is a Saturday). Michaelmas: Friday 1 October to Tuesday 21 December. -/
example : Sittings.span 2027 .hilary = (ymd 2027 1 11, ymd 2027 3 24) := by decide
example : Sittings.span 2027 .easter = (ymd 2027 4 6, ymd 2027 5 28) := by decide
example : Sittings.span 2027 .trinity = (ymd 2027 6 8, ymd 2027 7 30) := by decide
example : Sittings.span 2027 .michaelmas = (ymd 2027 10 1, ymd 2027 12 21) := by decide

/-- In 2028, 1 October is a Sunday, so the Michaelmas sittings begin on
Monday 2 October. 11 January 2026 was a Sunday, so the Hilary sittings of
2026 began on Monday 12 January. -/
example : (Sittings.span 2028 .michaelmas).1 = ymd 2028 10 2 := by decide
example : (Sittings.span 2026 .hilary).1 = ymd 2026 1 12 := by decide

/-- 21 December 2025 was a Sunday, so the Michaelmas sittings of 2025 ended
on Friday 19 December. -/
example : (Sittings.span 2025 .michaelmas).2 = ymd 2025 12 19 := by decide

/-- In 2022 the spring holiday was Thursday 2 June. The Easter sittings ran
to Friday 27 May; the second Tuesday after 2 June is 14 June. -/
example : Sittings.span 2022 .easter = (ymd 2022 4 26, ymd 2022 5 27) := by decide
example : (Sittings.span 2022 .trinity).1 = ymd 2022 6 14 := by decide

/-- 1 August and 30 September 2027 are in vacation; Easter Monday 2027
(29 March) falls between the Hilary and Easter sittings. -/
example : inVacation (ymd 2027 8 1) = true ∧ inVacation (ymd 2027 9 30) = true ∧
    inVacation (ymd 2027 3 29) = true ∧ inVacation (ymd 2027 7 30) = false := by decide

/-! ## Paras 2.1–2.4: vacation business -/

/-- Para 2.1(2): the court may order a claim to be heard in vacation if
satisfied that it requires to be immediately or promptly heard. -/
def mayOrderVacationHearing (requiresPromptHearing : Bool) : Bool := requiresPromptHearing

/-- Para 2.2: who may arrange vacation sittings outside the Royal Courts of
Justice, and whose concurrence each needs. -/
inductive VacationArranger
  /-- (a) the senior Presiding Judge of a Circuit, with the concurrence of
  the Senior Presiding Judge. -/
  | presidingJudge
  /-- (b) the Vice-Chancellor of the County Palatine of Lancaster and the
  Business and Property Division Supervising Judge for the Midland, Wales
  and Western Circuits. [QA pd02f-para2-2-b] The concurrence required is
  stated as that of "the Business and Property Division". -/
  | bpdSupervisingJudge
  deriving DecidableEq, Repr

/-- Para 2.3(3): how papers may be marked for vacation hearing. -/
inductive Marking
  | fitForAugust
  | fitForVacation
  deriving DecidableEq, Repr

/-- Para 2.3(2): the business brought before a Judge in vacation. -/
inductive JudgeBusiness
  /-- An appeal to a Judge. `onPara2_5Matter` records that it concerns a
  matter set out in para 2.5(1). -/
  | appeal (onPara2_5Matter : Bool)
  /-- An application to a Judge. `realUrgency` records that it is an
  application of real urgency. -/
  | application (realUrgency : Bool)
  deriving DecidableEq, Repr

/-- Para 2.3: whether a Judge will normally hear an appeal or application
to a Judge in month `m` (8 for August, 9 for September).

Para 2.3(1): any appeal or application normally made to a Judge may be made
in September, subject to the Judge's discretion. Para 2.3(2): in August,
appeals are limited to the para 2.5(1) matters and only applications of
real urgency are dealt with, unless a Judge gives permission. Para 2.3(3):
papers marked "fit for August" are normally heard in August, and papers
marked "fit for vacation" in September.

Para 2.3(2) also excepts business "under arrangements for vacation sittings
in courts outside the Royal Courts of Justice" (para 2.2); the function
does not cover those arrangements. -/
def judgeHearsInVacationMonth (m : Nat) (marking : Option Marking) (b : JudgeBusiness)
    (permission : Bool) : Bool :=
  match m with
  | 8 =>
    permission || marking == some .fitForAugust ||
      match b with
      | .appeal onPara2_5Matter => onPara2_5Matter
      | .application realUrgency => realUrgency
  | 9 => true
  | _ => false

/-- An application for permission to issue a writ of possession against
trespassers, needed under r 83.13(3) once 3 months have passed since the
order, is an example given by para 2.3(2) of an application of real urgency
in August. -/
example : Part83.trespasserNeedsPermission (ymd 2027 4 15) (ymd 2027 8 2) = true ∧
    judgeHearsInVacationMonth 8 none (.application true) false = true := by decide

/-- Para 2.3(2): in August an appeal on a para 2.5(1) matter is heard
without permission; an appeal on any other matter is not, however urgent,
unless a Judge gives permission or the papers are marked "fit for August". -/
example : judgeHearsInVacationMonth 8 none (.appeal true) false = true ∧
    judgeHearsInVacationMonth 8 none (.appeal false) false = false ∧
    judgeHearsInVacationMonth 8 none (.appeal false) true = true := by decide

/-- Para 2.3(2): in August an application that is not of real urgency is
not dealt with unless a Judge gives permission or the papers are marked
"fit for August". -/
theorem august_application_needs_urgency (mk : Option Marking)
    (h : mk ≠ some .fitForAugust) :
    judgeHearsInVacationMonth 8 mk (.application false) false = false := by
  cases mk with
  | none => rfl
  | some x => cases x <;> simp_all [judgeHearsInVacationMonth]

/-- Para 2.4: business before the Masters of the Business and Property
Division continues through vacation. -/
def bpdMasterSits (_d : Date) : Bool := true

theorem bpd_masters_sit_in_vacation (d : Date) : bpdMasterSits d = true := rfl

/-! ## Para 2.5: King's Bench Masters in August -/

/-- Para 2.5(1): the purposes for which an application notice may be made
to a King's Bench Master in August without permission. -/
inductive AugustPurpose
  /-- To set aside a claim form or particulars of claim, or service of them. -/
  | setAsideClaimForm
  /-- To set aside judgment. -/
  | setAsideJudgment
  /-- For stay of execution. -/
  | stayOfExecution
  /-- For any order by consent. -/
  | consentOrder
  /-- For judgment or permission to enter judgment. -/
  | judgment
  /-- For approval of settlements. -/
  | approvalOfSettlement
  /-- For interim payment. -/
  | interimPayment
  /-- For relief from forfeiture. -/
  | reliefFromForfeiture
  /-- For a charging order. -/
  | chargingOrder
  /-- For a third party debt order. [QA pd02f-para2-5-1-debt] The text
  reads "for third party debtor order". -/
  | thirdPartyDebtOrder
  /-- For appointment or discharge of a receiver. -/
  | receiver
  /-- For interpleader relief by a sheriff or High Court enforcement officer. -/
  | interpleader
  /-- [QA pd02f-para2-5-1] For transfer to the County Court ("a county
  court" in the text) or for trial by Master. -/
  | transferOrTrialByMaster
  /-- For time where time is running in August. -/
  | time
  deriving DecidableEq, Repr

/-- Para 2.5: an application to a King's Bench Master in August is
permitted. `purpose` is `none` for a purpose outside para 2.5(1); such an
application needs urgency and the Master's permission (para 2.5(2)). -/
def augustApplicationAllowed (purpose : Option AugustPurpose) (urgent masterPermits : Bool) :
    Bool :=
  purpose.isSome || (urgent && masterPermits)

/-- An urgent application outside the list still needs a Master's
permission. -/
theorem august_needs_permission (u : Bool) : augustApplicationAllowed none u false = false := by
  cases u <;> rfl

example : augustApplicationAllowed (some .consentOrder) false false = true := rfl

end PD02F
end CPR
