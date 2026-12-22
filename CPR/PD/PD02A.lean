import CPR.Part02.Time
import CPR.Part06.Service

/-!
# Practice Direction 2A: Court offices

Supplements CPR Part 2.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part02/pd_part02a>,
page "Updated: Monday, 14 August 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| 1       | Departments of the Central Office (King's Bench Division Guide) | structural |
| 2.1(1)  | Days on which the offices of the Senior Courts are closed     | formalised |
| 2.1(2)  | Public opening hours at the Royal Courts of Justice and the Principal Registry | formalised |
| 2.1(3)  | District Registries: days and hours                           | formalised |
| 2.2     | Omitted                                                       | omitted (printed as "Omitted") |
| 3.1     | County Court offices and what they include                   | formalised |
| 3.2     | Days on which County Court offices are closed                 | formalised |
| 3.3     | County Court office hours (published by HMCTS)                | structural |
| 3.4     | Identifying the hearing centre by postcode                    | structural |
| Annex   | Christmas and New Year closures, by weekday of Christmas Day  | formalised (matches `Calendar.englandWales`: `annex_matches_calendar`) |

Counts: 6 formalised, 0 partial, 3 structural, 1 omitted.

## Source check

PD 2A cites no rule by number. The days on which an office is closed matter
under r 2.8(5): where the period for doing an act at the court office ends
on a day on which the office is closed, the act is in time if done on the
next day on which the office is open (`Part02.inTimeAtCourtOffice`).

The Annex gives, for each weekday on which Christmas Day can fall, the bank
holidays, the "further day" of para 2.1(1)(d) and para 3.2(d), and the New
Year bank holiday. The bank holiday and New Year columns agree with the
standing rules of the Banking and Financial Dealings Act 1971 as computed by
`Calendar.englandWales` for a year with each weekday (`annex_matches_calendar`).

Points in the text:

* [QA pd02a-contents] The contents table names the third heading "County
  courts", but the heading in the body, before para 3.1, is "The County
  Court". There has been a single County Court since 22 April 2014.
-/

namespace CPR
namespace PD02A

open Date Calendar Part02 Part06

/-! ## The Annex: closures at Christmas and New Year -/

/-- A row of the Annex, keyed by the weekday on which Christmas Day falls.
Days are given as day numbers of December (bank holidays, further day) and
of the following January (New Year bank holiday). -/
structure AnnexRow where
  christmas : Weekday
  /-- The December bank holidays shown in the "Bank Holiday" column. -/
  bankHolidays : List Nat
  /-- The "Further day" column (a day of December). -/
  furtherDay : Nat
  /-- The "New Year Bank Holiday" column (a day of January). -/
  newYear : Nat
  deriving DecidableEq, Repr

/-- The Annex as printed, in its order of rows. -/
def annex : List AnnexRow :=
  [ ⟨.sunday, [26, 27], 28, 2⟩
  , ⟨.monday, [26], 27, 1⟩
  , ⟨.tuesday, [26], 24, 1⟩
  , ⟨.wednesday, [26], 27, 1⟩
  , ⟨.thursday, [26], 24, 1⟩
  , ⟨.friday, [28], 24, 1⟩
  , ⟨.saturday, [27, 28], 24, 3⟩ ]

/-- The Annex has a row for each of the seven weekdays. -/
theorem annex_length : annex.length = 7 := rfl

/-- The Annex row for year `y` (the row for the weekday of 25 December). -/
def rowFor (y : Nat) : Option AnnexRow :=
  annex.find? (fun r => r.christmas == (Date.ofYMD y 12 25).weekday)

/-- Paras 2.1(1)(d) and 3.2(d): the further day over the Christmas period
on which offices are closed in year `y`, as determined by the Annex. -/
def furtherDay (y : Nat) : Option Date :=
  (rowFor y).map fun r => Date.ofYMD y 12 r.furtherDay

/-- The days of December 26–28 that `Calendar.englandWales` makes bank
holidays in year `y`. -/
def calendarDecemberHolidays (y : Nat) : List Nat :=
  [26, 27, 28].filter fun d => Calendar.englandWales.isBankHoliday (Date.ofYMD y 12 d)

/-- The day of January of year `y + 1` that `Calendar.englandWales` makes
the New Year bank holiday. -/
def calendarNewYear (y : Nat) : List Nat :=
  [1, 2, 3].filter fun d => Calendar.englandWales.isBankHoliday (Date.ofYMD (y + 1) 1 d)

/-- The Annex row for year `y` agrees with the bank holiday calendar. -/
def rowMatchesCalendar (y : Nat) : Bool :=
  match rowFor y with
  | some r => r.bankHolidays == calendarDecemberHolidays y && [r.newYear] == calendarNewYear y
  | none => false

/-- For a year with Christmas Day on each weekday (2022 Sunday, 2023
Monday, 2029 Tuesday, 2024 Wednesday, 2025 Thursday, 2026 Friday, 2027
Saturday), the Annex's bank holiday and New Year columns agree with the
bank holidays in England and Wales. -/
theorem annex_matches_calendar :
    [2022, 2023, 2029, 2024, 2025, 2026, 2027].all rowMatchesCalendar = true := by decide

/-- The seven years used cover all seven rows. -/
example : [2022, 2023, 2029, 2024, 2025, 2026, 2027].map (fun y => (Date.ofYMD y 12 25).weekday)
    = [.sunday, .monday, .tuesday, .wednesday, .thursday, .friday, .saturday] := by decide

/-- In 2026, Christmas Day is a Friday, so the further day is Thursday
24 December. -/
example : furtherDay 2026 = some (Date.ofYMD 2026 12 24) := by decide
/-- In 2027, Christmas Day is a Saturday, so the further day is Friday
24 December. -/
example : furtherDay 2027 = some (Date.ofYMD 2027 12 24) := by decide
/-- In 2028, Christmas Day is a Monday, so the further day is Wednesday
27 December. -/
example : furtherDay 2028 = some (Date.ofYMD 2028 12 27) := by decide

/-- The further day never falls on a weekend, Christmas Day or a bank
holiday in the years 2022 to 2029, so it always adds a closed day. -/
theorem furtherDay_adds_a_day :
    [2022, 2023, 2024, 2025, 2026, 2027, 2028, 2029].all (fun y =>
      match furtherDay y with
      | some d => Calendar.englandWales.isBusinessDay d
      | none => false) = true := by decide

/-! ## Paras 2.1(1) and 3.2: days on which offices are closed -/

/-- Days that the Lord Chancellor (with the concurrence of the Heads of
Division, for the Senior Courts) has directed to be closed: paras 2.1(1)(f)
and 3.2(f). -/
abbrev Directed := Date → Bool

/-- Paras 2.1(1)(a)–(e) and 3.2(a)–(e): the closures common to the offices
of the Senior Courts and County Court offices. -/
def standardClosed (cal : Calendar) (d : Date) : Bool :=
  d.isWeekend || isGoodFriday d || isChristmasDay d || furtherDay d.year == some d
    || cal.isBankHoliday d

/-- Para 2.1(1): the offices of the Senior Courts are open on every day
except those listed. -/
def seniorCourtsOfficeOpen (cal : Calendar) (directed : Directed) (d : Date) : Bool :=
  !(standardClosed cal d || directed d)

/-- Para 3.2: every County Court office or hearing centre is open on every
day except those listed. -/
def countyCourtOfficeOpen (cal : Calendar) (directed : Directed) (d : Date) : Bool :=
  !(standardClosed cal d || directed d)

/-- Paras 2.1(1) and 3.2 list the same days, so the two kinds of office are
open on the same days when the Lord Chancellor's directions are the same. -/
theorem same_days (cal : Calendar) (dir : Directed) (d : Date) :
    seniorCourtsOfficeOpen cal dir d = countyCourtOfficeOpen cal dir d := rfl

/-- An office is open only on business days (r 6.2(b)): every day that is
not a business day is in the list of closures. -/
theorem open_only_on_business_days (cal : Calendar) (dir : Directed) (d : Date)
    (h : countyCourtOfficeOpen cal dir d = true) : cal.isBusinessDay d = true := by
  have h' : standardClosed cal d = false := by
    unfold countyCourtOfficeOpen at h
    cases hs : standardClosed cal d <;> simp_all
  unfold standardClosed at h'
  have hw : d.isWeekend = false := by cases hx : d.isWeekend <;> simp_all
  have hg : isGoodFriday d = false := by cases hx : isGoodFriday d <;> simp_all
  have hc : isChristmasDay d = false := by cases hx : isChristmasDay d <;> simp_all
  have hb : cal.isBankHoliday d = false := by cases hx : cal.isBankHoliday d <;> simp_all
  have hi : d.weekdayIndex < 5 := by
    unfold Date.isWeekend at hw
    cases hx : decide (d.weekdayIndex ≥ 5) <;> simp_all
  have h5 : d.weekdayIndex = 0 ∨ d.weekdayIndex = 1 ∨ d.weekdayIndex = 2 ∨
      d.weekdayIndex = 3 ∨ d.weekdayIndex = 4 := by omega
  have hsat : (d.weekday == .saturday) = false ∧ (d.weekday == .sunday) = false := by
    rcases h5 with h | h | h | h | h <;> simp [Date.weekday, h]
  simp [Calendar.isBusinessDay, hsat.1, hsat.2, hb, hg, hc]

/-- Para 2.1(3): a District Registry is open on the days and during the
hours the Lord Chancellor directs; absent directions, on the same days and
during the same hours as the county court offices of which it forms part.
The function models the days; para 2.1(3) applies the same rule to the
hours. -/
def districtRegistryOpen (lcDirection : Option (Date → Bool)) (countyOfficeOpen : Date → Bool)
    (d : Date) : Bool :=
  match lcDirection with
  | some f => f d
  | none => countyOfficeOpen d

/-! ## Para 2.1(2): opening hours -/

/-- 10 am, in minutes after midnight. -/
def opens : Nat := 10 * 60
/-- 4.30 pm, in minutes after midnight. -/
def closes : Nat := 16 * 60 + 30

/-- Para 2.1(2)(a): the offices at the Royal Courts of Justice and the
Principal Registry of the Family Division are open to the public from 10 am
to 4.30 pm, unless other hours are directed under para 2.1(2)(b).

Modelling choice: the office is open from 10.00 up to but not including
4.30 pm. -/
def openToPublic (otherHours : Option (Nat → Bool)) (i : Instant) (dayOpen : Bool) : Bool :=
  dayOpen && match otherHours with
    | some f => f i.minute
    | none => decide (opens ≤ i.minute ∧ i.minute < closes)

example : openToPublic none (Instant.at (Date.ofYMD 2027 3 9) 10 0) true = true := by decide
example : openToPublic none (Instant.at (Date.ofYMD 2027 3 9) 16 30) true = false := by decide

/-! ## Para 3.1: County Court offices -/

/-- Para 3.1(b): what "County Court office" includes. The body heading is
"The County Court" [QA pd02a-contents]. -/
inductive CountyCourtOffice
  /-- (i) an office serving a County Court hearing centre. -/
  | hearingCentreOffice
  /-- (ii) the Civil National Business Centre. -/
  | civilNationalBusinessCentre
  /-- (iii) the Production Centre. -/
  | productionCentre
  deriving DecidableEq, Repr

/-! ## r 2.8(5): acts at a closed court office -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD
/-- No directed closures. -/
def noDirections : Directed := fun _ => false

/-- In 2026 the County Court offices close on Thursday 24 December (the
further day), Friday 25 (Christmas Day), the weekend and Monday 28 December
(bank holiday in place of Boxing Day). They reopen on Tuesday 29 December. -/
example : [24, 25, 26, 27, 28, 29].map (fun d => countyCourtOfficeOpen ew noDirections (ymd 2026 12 d))
    = [false, false, false, false, false, true] := by decide

/-- So, under r 2.8(5), an act to be done at the court office by Thursday
24 December 2026 is in time on Tuesday 29 December, but not on Wednesday
30 December. -/
example : inTimeAtCourtOffice (countyCourtOfficeOpen ew noDirections) (ymd 2026 12 24) (ymd 2026 12 29) := by
  decide
example : ¬ inTimeAtCourtOffice (countyCourtOfficeOpen ew noDirections) (ymd 2026 12 24) (ymd 2026 12 30) := by
  decide

/-- The further day matters under r 2.8(5): on business days alone, an act
due on Thursday 24 December 2026 and done on 29 December would be late. -/
example : ¬ inTimeAtCourtOffice ew.isBusinessDay (ymd 2026 12 24) (ymd 2026 12 29) := by decide

/-- In 2027 (Christmas Day a Saturday) the offices close from Friday
24 December to Tuesday 28 December and reopen on Wednesday 29 December. -/
example : [24, 27, 28, 29].map (fun d => countyCourtOfficeOpen ew noDirections (ymd 2027 12 d))
    = [false, false, false, true] := by decide

end PD02A
end CPR
