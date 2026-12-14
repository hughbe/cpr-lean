/-
# Calendar dates

The CPR reason about calendar days (r 2.8), calendar months (r 2.10) and
weekdays (r 2.8(4), r 6.2). We model a date as a day number counted from
0000-03-01 in the proleptic Gregorian calendar, which makes day arithmetic
trivial, and convert to and from year/month/day with Howard Hinnant's
`days_from_civil` / `civil_from_days` algorithms (all in `Nat`).

Only dates from 0001-03-01 onwards are meaningful, which is ample.
-/

namespace CPR

/-- A calendar day, as a day number from 0000-03-01 (proleptic Gregorian). -/
structure Date where
  num : Nat
  deriving DecidableEq, Repr, Hashable

namespace Date

instance : LT Date := ⟨fun a b => a.num < b.num⟩
instance : LE Date := ⟨fun a b => a.num ≤ b.num⟩
instance (a b : Date) : Decidable (a < b) := inferInstanceAs (Decidable (a.num < b.num))
instance (a b : Date) : Decidable (a ≤ b) := inferInstanceAs (Decidable (a.num ≤ b.num))

/-- `d + n` is the day `n` days after `d`. -/
def addDays (d : Date) (n : Nat) : Date := ⟨d.num + n⟩
/-- `d - n` is the day `n` days before `d` (saturating at the epoch). -/
def subDays (d : Date) (n : Nat) : Date := ⟨d.num - n⟩

def succ (d : Date) : Date := d.addDays 1
def pred (d : Date) : Date := d.subDays 1

instance : HAdd Date Nat Date := ⟨addDays⟩
instance : HSub Date Nat Date := ⟨subDays⟩

@[simp] theorem add_num (d : Date) (n : Nat) : (d + n).num = d.num + n := rfl
@[simp] theorem sub_num (d : Date) (n : Nat) : (d - n).num = d.num - n := rfl
@[simp] theorem succ_num (d : Date) : d.succ.num = d.num + 1 := rfl

theorem lt_iff (a b : Date) : a < b ↔ a.num < b.num := Iff.rfl
theorem le_iff (a b : Date) : a ≤ b ↔ a.num ≤ b.num := Iff.rfl

/-! ## Year / month / day conversion -/

def isLeapYear (y : Nat) : Bool :=
  (y % 4 == 0 && y % 100 != 0) || y % 400 == 0

/-- Number of days in month `m` (1–12) of year `y`. -/
def daysInMonth (y m : Nat) : Nat :=
  match m with
  | 2 => if isLeapYear y then 29 else 28
  | 4 | 6 | 9 | 11 => 30
  | _ => 31

/-- Day number of the civil date `y`-`m`-`d` (Hinnant's `days_from_civil`). -/
def ofYMD (y m d : Nat) : Date :=
  let y' := if m ≤ 2 then y - 1 else y
  let era := y' / 400
  let yoe := y' % 400
  let mp := if m > 2 then m - 3 else m + 9
  let doy := (153 * mp + 2) / 5 + d - 1
  let doe := yoe * 365 + yoe / 4 - yoe / 100 + doy
  ⟨era * 146097 + doe⟩

/-- Year, month and day of a date (Hinnant's `civil_from_days`). -/
def toYMD (dt : Date) : Nat × Nat × Nat :=
  let z := dt.num
  let era := z / 146097
  let doe := z % 146097
  let yoe := (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365
  let doy := doe - (365 * yoe + yoe / 4 - yoe / 100)
  let mp := (5 * doy + 2) / 153
  let d := doy - (153 * mp + 2) / 5 + 1
  let m := if mp < 10 then mp + 3 else mp - 9
  let y := yoe + era * 400 + (if m ≤ 2 then 1 else 0)
  (y, m, d)

def year (dt : Date) : Nat := dt.toYMD.1
def month (dt : Date) : Nat := dt.toYMD.2.1
def day (dt : Date) : Nat := dt.toYMD.2.2

instance : ToString Date where
  toString dt :=
    let (y, m, d) := dt.toYMD
    let pad (n : Nat) := if n < 10 then s!"0{n}" else s!"{n}"
    s!"{y}-{pad m}-{pad d}"

/-! ## Weekdays -/

inductive Weekday
  | monday | tuesday | wednesday | thursday | friday | saturday | sunday
  deriving DecidableEq, Repr

/-- 0000-03-01 was a Wednesday, so Monday-indexed weekday is `(n + 2) % 7`. -/
def weekdayIndex (d : Date) : Nat := (d.num + 2) % 7

def weekday (d : Date) : Weekday :=
  match d.weekdayIndex with
  | 0 => .monday | 1 => .tuesday | 2 => .wednesday | 3 => .thursday
  | 4 => .friday | 5 => .saturday | _ => .sunday

def isWeekend (d : Date) : Bool := d.weekdayIndex ≥ 5

/-! ## Calendar months (CPR r 2.10)

r 2.10: "month" in any judgment, order, direction or other document means a
calendar month. The CPR do not say what happens when the corresponding day
does not exist (e.g. one month after 31 January). We follow the
*corresponding date rule* of *Dodds v Walker* [1981] 1 WLR 1027 (HL): the
period ends on the corresponding date of the later month, or, where there is
none, on the last day of that month. This is a modelling choice, recorded
here so it can be revisited.
-/

/-- The date `n` calendar months after `dt` (corresponding date rule). -/
def addMonths (dt : Date) (n : Nat) : Date :=
  let (y, m, d) := dt.toYMD
  let total := (m - 1) + n
  let y' := y + total / 12
  let m' := total % 12 + 1
  ofYMD y' m' (min d (daysInMonth y' m'))

/-- The last day of a period of `n` calendar months **beginning with** `start`
(e.g. r 83.3(3) "12 months beginning with the date of its issue").

Where the later month has the corresponding day, the period ends the day
before it (12 months beginning with 15 Jan 2026 ends 14 Jan 2027). Where it
has none, the period ends on the last day of that month (12 months beginning
with 29 Feb 2028 ends 28 Feb 2029; 1 month beginning with 31 Jan ends on the
last day of February), applying the *Dodds v Walker* rule.

Modelling choice: the naive `(start.addMonths n).pred` would end such periods
one day early (27 Feb 2029), because `addMonths` already falls back to the
last day of the month. Every "months beginning with" period in the library
uses this definition. -/
def lastDayOfMonthsBeginning (start : Date) (n : Nat) : Date :=
  let c := start.addMonths n
  if c.day == start.day then c.pred else c

end Date
end CPR
