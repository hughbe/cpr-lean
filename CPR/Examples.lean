import CPR.Part12.DefaultJudgment

/-!
# Worked examples

Each `example` is checked by Lean's kernel (`decide`). The first four
sections are the examples printed in r 2.8(3) and (4), on legislation.gov.uk
<https://www.legislation.gov.uk/uksi/1998/3132/part/2>; the rules give the
day and month only, and the years (2017 and 2014) are chosen so that
20 October falls on the weekday the rule names. The Easter 2025 example and
the remaining sections use dates that the rules do not print, under
rr 2.8(4), 2.10, 6.14, 6.26, 7.5(1), 10.3, 12.3 and 15.4.
-/

namespace CPR.Examples

open CPR Date Part02 Part06 Part07

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-! ## r 2.8(3), example (i)
Notice of an application must be served at least 3 days before the hearing.
The application is listed for Friday 20 October (2017). The last date for
service is Monday 16 October. -/

example : (ymd 2017 10 20).weekday = .friday := by decide
example : lastDayBefore ew 3 (ymd 2017 10 20) = some (ymd 2017 10 16) := by decide
example : atLeastDaysBefore ew 3 (ymd 2017 10 20) (ymd 2017 10 16) := by decide
example : ¬ atLeastDaysBefore ew 3 (ymd 2017 10 20) (ymd 2017 10 17) := by decide

/-! ## r 2.8(3), example (ii)
The hearing must be at least 28 days after the date of notice. Notice is
given on 1 October. The earliest hearing date is 30 October. -/

example : earliestDayAfter ew 28 (ymd 2017 10 1) = some (ymd 2017 10 30) := by decide
example : atLeastDaysAfter ew 28 (ymd 2017 10 1) (ymd 2017 10 30) := by decide
example : ¬ atLeastDaysAfter ew 28 (ymd 2017 10 1) (ymd 2017 10 29) := by decide

/-! ## r 2.8(3), example (iii)
Particulars of claim must be served within 14 days of service of the claim
form. The claim form is served on 2 October. The last day for service of the
particulars is 16 October. -/

example : lastDayWithin ew 14 (ymd 2017 10 2) = some (ymd 2017 10 16) := by decide
example : withinDaysAfter ew 14 (ymd 2017 10 2) (ymd 2017 10 16) := by decide
example : ¬ withinDaysAfter ew 14 (ymd 2017 10 2) (ymd 2017 10 17) := by decide

/-! ## r 2.8(4) example
Notice of an application must be served at least 3 days before the hearing.
The application is to be heard on Monday 20 October (2014). The last date for
service is Tuesday 14 October: the intervening weekend does not count. -/

example : (ymd 2014 10 20).weekday = .monday := by decide
example : lastDayBefore ew 3 (ymd 2014 10 20) = some (ymd 2014 10 14) := by decide
example : ¬ atLeastDaysBefore ew 3 (ymd 2014 10 20) (ymd 2014 10 15) := by decide

/-- r 2.8(4) over Easter 2025: a 2-day period after Thursday 17 April skips
Good Friday, the weekend and Easter Monday, ending on Wednesday 23 April. -/
example : lastDayWithin ew 2 (ymd 2025 4 17) = some (ymd 2025 4 23) := by decide

/-! ## r 2.10 and r 7.5(1): calendar months

A claim form issued on 31 October 2025 must have the r 7.5(1) step completed
by 28 February 2026 (February has no 31st day, so the corresponding date
rule applies). In a leap year
the date is 29 February. -/

example : lastDayForStep (ymd 2025 10 31) = ymd 2026 2 28 := by decide
example : lastDayForStep (ymd 2023 10 31) = ymd 2024 2 29 := by decide
example : lastDayForStep (ymd 2026 1 15) = ymd 2026 5 15 := by decide

/-! ## r 6.14: deemed service of a claim form

A claim form posted on Thursday 18 December 2025 is deemed served on the
second business day after, Monday 22 December. For one posted on Tuesday
23 December 2025, Christmas Day and Boxing Day (Thursday and Friday) and the
weekend do not count, so the claim form is deemed served on Monday
29 December. -/

example : deemedServiceClaimForm ew (ymd 2025 12 18) = some (ymd 2025 12 22) := by decide
example : deemedServiceClaimForm ew (ymd 2025 12 23) = some (ymd 2025 12 29) := by decide

/-! ## r 6.26: deemed service of other documents -/

/-- An email sent at 4.29 p.m. on a business day is deemed served that day. -/
example : deemedServiceOther ew .otherElectronic (.at (ymd 2025 3 12) 16 29)
    = some (ymd 2025 3 12) := by decide
/-- An email sent at 4.30 p.m. is not sent "before 4.30 p.m.", so it is deemed
served on the next business day. -/
example : deemedServiceOther ew .otherElectronic (.at (ymd 2025 3 12) 16 30)
    = some (ymd 2025 3 13) := by decide
/-- A document served personally on a Friday evening is deemed served on the
Monday. -/
example : deemedServiceOther ew .personal (.at (ymd 2025 3 14) 18 0)
    = some (ymd 2025 3 17) := by decide
/-- A document sent by first class post on a Thursday is deemed served on the
Monday, because the second day after posting is a Saturday and service is
then deemed on the next business day. -/
example : deemedServiceOther ew .firstClassPost (.at (ymd 2025 3 13) 10 0)
    = some (ymd 2025 3 17) := by decide
/-- A document sent by first class post on a Monday is deemed served on the
Wednesday. -/
example : deemedServiceOther ew .firstClassPost (.at (ymd 2025 3 10) 10 0)
    = some (ymd 2025 3 12) := by decide

/-! ## Part 12: a worked default judgment timeline

The claim form, with particulars, is issued on 3 March 2025, posted on
4 March and deemed served on Thursday 6 March (r 6.14). The defendant files
no acknowledgment and no defence. -/

def silentDefendant : Part12.Claim where
  cal := ew
  issued := ymd 2025 3 3
  claimFormServed := ymd 2025 3 6
  particulars := .withClaimForm
  aosFiledOn := none
  defenceFiledOn := none
  defenceExtension := .none
  moneyClaim := true
  exclusions := ⟨false, false, false⟩
  bars := ⟨false, false, false, false⟩
  claimantServed := true
  certificateOfServiceFiled := true

example : deemedServiceClaimForm ew (ymd 2025 3 4) = some (ymd 2025 3 6) := by decide
/-- The acknowledgment is due by 20 March (r 10.3(1)(b)). -/
example : silentDefendant.aosDeadline = ymd 2025 3 20 := by decide
/-- Default judgment is not available on 20 March … -/
example : ¬ silentDefendant.mayObtainDefaultJudgment (ymd 2025 3 20) := by decide
/-- … but is available from 21 March. -/
example : silentDefendant.mayObtainDefaultJudgment (ymd 2025 3 21) := by decide

/-- If the same defendant files an acknowledgment on 19 March, the defence is
due by 3 April (r 15.4(1)(b)), and default judgment is unavailable until
4 April. -/
def acknowledgingDefendant : Part12.Claim :=
  { silentDefendant with aosFiledOn := some (ymd 2025 3 19) }

example : acknowledgingDefendant.defenceDeadline = ymd 2025 4 3 := by decide
example : ¬ acknowledgingDefendant.mayObtainDefaultJudgment (ymd 2025 4 3) := by decide
example : acknowledgingDefendant.mayObtainDefaultJudgment (ymd 2025 4 4) := by decide

end CPR.Examples
