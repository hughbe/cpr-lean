import CPR.Basic.Date

/-!
# Holidays and business days

* r 6.2(a): "bank holiday" means a bank holiday under the Banking and Financial
  Dealings Act 1971 in the part of the United Kingdom where service is to take
  place.
* r 6.2(b): "business day" means any day except Saturday, Sunday, a bank
  holiday, Good Friday or Christmas Day.
* r 2.8(4) excludes the same five kinds of day from short periods.

Bank holidays differ between the parts of the UK and are partly fixed by
royal proclamation, so the model takes a `Calendar` as a parameter.
`Calendar.englandWales` is computed from the standing rules plus the one-off
changes listed in `ewOneOffAdded` / `ewOneOffRemoved`, which cover 1999 to
2029. For 2021 to 2029 the result agrees day for day with the England and
Wales list published at <https://www.gov.uk/bank-holidays.json> (read 15 Dec
2026), apart from Good Friday, which that list includes and the model
excludes separately under r 6.2(b) (`isGoodFriday`). A bank holiday appointed
by a later proclamation has to be added to those lists.

Where 26 December falls on a Saturday, the proclamation for the year appoints
the following Monday "in place of" it under s 1(2) of the 1971 Act (for 2026:
proclamation of 9 July 2025, appointing Monday 28 December), so the Saturday
is not a bank holiday and only the Monday is recorded.
-/

namespace CPR

open Date

/-- The parts of the United Kingdom whose bank holidays differ (r 6.2(a)). -/
inductive UKPart
  | englandAndWales | scotland | northernIreland
  deriving DecidableEq, Repr

/-- A source of bank holidays for one part of the UK. -/
structure Calendar where
  isBankHoliday : Date → Bool

/-- Easter Sunday of year `y` (anonymous Gregorian algorithm, Meeus/Jones/Butcher). -/
def easterSunday (y : Nat) : Date :=
  let a := y % 19
  let b := y / 100
  let c := y % 100
  let d := b / 4
  let e := b % 4
  let f := (b + 8) / 25
  let g := (b - f + 1) / 3
  let h := (19 * a + b - d - g + 15) % 30
  let i := c / 4
  let k := c % 4
  let l := (32 + 2 * e + 2 * i - h - k) % 7
  let m := (a + 11 * h + 22 * l) / 451
  let n := h + l - 7 * m + 114
  Date.ofYMD y (n / 31) (n % 31 + 1)

def goodFriday (y : Nat) : Date := easterSunday y - 2

def isGoodFriday (d : Date) : Bool := d == goodFriday d.year
def isChristmasDay (d : Date) : Bool := d.month == 12 && d.day == 25

/-- First Monday on or after `d`. -/
def mondayOnOrAfter (d : Date) : Date := d + ((7 - d.weekdayIndex) % 7)
/-- Last Monday on or before `d`. -/
def mondayOnOrBefore (d : Date) : Date := d - d.weekdayIndex
/-- First weekday (Mon–Fri) on or after `d`. -/
def weekdayOnOrAfter (d : Date) : Date :=
  match d.weekdayIndex with
  | 5 => d + 2
  | 6 => d + 1
  | _ => d

/-- One-off additional bank holidays in England and Wales (by proclamation). -/
def ewOneOffAdded : List Date :=
  [ Date.ofYMD 1999 12 31   -- Millennium
  , Date.ofYMD 2002 6 3     -- Golden Jubilee
  , Date.ofYMD 2002 6 4     -- Spring bank holiday moved (Golden Jubilee)
  , Date.ofYMD 2011 4 29    -- Royal wedding
  , Date.ofYMD 2012 6 4     -- Spring bank holiday moved (Diamond Jubilee)
  , Date.ofYMD 2012 6 5     -- Diamond Jubilee
  , Date.ofYMD 2020 5 8     -- Early May bank holiday moved (VE Day 75)
  , Date.ofYMD 2022 6 2     -- Spring bank holiday moved (Platinum Jubilee)
  , Date.ofYMD 2022 6 3     -- Platinum Jubilee
  , Date.ofYMD 2022 9 19    -- State funeral of Queen Elizabeth II
  , Date.ofYMD 2023 5 8 ]   -- Coronation of King Charles III

/-- Standing-rule bank holidays displaced in particular years. -/
def ewOneOffRemoved : List Date :=
  [ Date.ofYMD 2002 5 27, Date.ofYMD 2012 5 28, Date.ofYMD 2020 5 4, Date.ofYMD 2022 5 30 ]

/-- Bank holidays in England and Wales in year `y` under the standing rules.
Paragraph 1 of Schedule 1 to the Banking and Financial Dealings Act 1971
lists Easter Monday, the last Monday in May, the last Monday in August,
26 December "if it be not a Sunday" and 27 December "in a year in which 25th
or 26th December is a Sunday". New Year's Day and the first Monday in May
are not in that paragraph. They are appointed by proclamation under s 1(3)
(for 2026, 1 January and 4 May, by the proclamation of 9 July 2025). Where
New Year's Day falls on a weekend the model takes the following Monday, and
at Christmas it takes the first two weekdays on or after 25 December, as the
gov.uk list does. Christmas Day and Good Friday are not in paragraph 1;
r 6.2(b) excludes them separately, so it does not matter that the Christmas
pair below may include 25 December itself. Where 26 December is a Saturday
the pair is 25 and 28 December: the Monday is appointed in place of the
Saturday (1971 Act s 1(2)). -/
def ewStandingHolidays (y : Nat) : List Date :=
  let newYear := weekdayOnOrAfter (Date.ofYMD y 1 1)
  let easterMonday := easterSunday y + 1
  let earlyMay := mondayOnOrAfter (Date.ofYMD y 5 1)
  let spring := mondayOnOrBefore (Date.ofYMD y 5 31)
  let summer := mondayOnOrBefore (Date.ofYMD y 8 31)
  -- Christmas Day and Boxing Day fall on the first two weekdays on or after 25 Dec.
  let christmas := ([25, 26, 27, 28].map (Date.ofYMD y 12 ·)).filter (!·.isWeekend) |>.take 2
  [newYear, easterMonday, earlyMay, spring, summer] ++ christmas

def ewIsBankHoliday (d : Date) : Bool :=
  (ewStandingHolidays d.year).contains d && !ewOneOffRemoved.contains d
    || ewOneOffAdded.contains d

/-- England and Wales bank holidays (standing rules plus listed one-offs). -/
def Calendar.englandWales : Calendar := ⟨ewIsBankHoliday⟩

/-- A calendar with no bank holidays: useful for statements that should hold
whatever the bank holidays are. -/
def Calendar.noHolidays : Calendar := ⟨fun _ => false⟩

namespace Calendar

/-- r 6.2(b): a business day is any day except Saturday, Sunday, a bank
holiday, Good Friday or Christmas Day. -/
def isBusinessDay (cal : Calendar) (d : Date) : Bool :=
  !(d.weekday == .saturday || d.weekday == .sunday
    || cal.isBankHoliday d || isGoodFriday d || isChristmasDay d)

/-- The `k+1`-th day strictly after `d` satisfying `p`, looking at no more
than `fuel` days. `none` only if no such day exists within `fuel` days,
which for any real calendar and the default fuel cannot happen. -/
def findAfter (p : Date → Bool) (d : Date) : (k fuel : Nat) → Option Date
  | _, 0 => none
  | k, fuel + 1 =>
    if p d.succ then
      match k with
      | 0 => some d.succ
      | k + 1 => findAfter p d.succ k fuel
    else findAfter p d.succ k fuel

/-- Default search bound: ten years of days. -/
def defaultFuel : Nat := 3660

/-- The `n`-th business day after `d` (`n ≥ 1`). -/
def nthBusinessDayAfter (cal : Calendar) (n : Nat) (d : Date) : Option Date :=
  findAfter cal.isBusinessDay d (n - 1) defaultFuel

/-- The first business day after `d`. -/
def nextBusinessDayAfter (cal : Calendar) (d : Date) : Option Date :=
  cal.nthBusinessDayAfter 1 d

end Calendar
end CPR
