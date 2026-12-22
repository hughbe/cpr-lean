import CPR.Basic.Calendar

/-!
# CPR Part 2: time (rr 2.8–2.11)

| Rule | Title | Status |
|---|---|---|
| 2.8 | Time | formalised: clear days ((2)–(3)), periods of 5 days or less ((4)), court office closed ((5)); the examples printed in (3) and (4) are checked in `CPR/Examples.lean` |
| 2.9 | Dates for compliance to be calendar dates and to include time of day | structural (how orders and documents state a date; `lastDayWithin`, `lastDayBefore` and `earliestDayAfter` return calendar dates) |
| 2.10 | Meaning of "month" in judgments, etc. | formalised in `CPR/Basic/Date.lean` (`Date.addMonths`, calendar months) |
| 2.11 | Time limits may be varied by parties | formalised (`TimeLimit.variableByAgreement`) |

r 2.8(2)–(3): a period expressed as a number of days is computed as *clear
days*: the day on which the period begins is not counted, nor, where the end
of the period is defined by reference to an event, the day of that event.

r 2.8(4): where the period is 5 days or less and includes a Saturday, Sunday,
Bank Holiday, Christmas Day or Good Friday, that day does not count.

The rules phrase time limits in three forms, each of which is modelled as a
predicate saying whether doing the act on a given day complies:

* `withinDaysAfter n e d`   "within n days after e" (e.g. r 7.4(1)(b))
* `atLeastDaysBefore n e d` "at least n days before e" (e.g. notice of a hearing)
* `atLeastDaysAfter n e d`  "at least n days after e" (e.g. earliest hearing date)

Source check (14 Dec 2026): rr 2.8–2.11 on
<https://www.legislation.gov.uk/uksi/1998/3132/part/2> (up to date to
13 Dec 2026) and on the justice.gov.uk page have no differences of substance.
On both, r 2.8(5) opens "When the period specified" ("When" substituted for
"Where" by S.I. 2025/893, 1 Oct 2025), and the r 2.11 note cites r 28.3 as
covering the fast track and intermediate track (S.I. 2023/572). The rest of
Part 2 and its source check are in `CPR/Part02/Interpretation.lean`.
-/

namespace CPR
namespace Part02

open Date Calendar

/-- r 2.8(4): the days that do not count in a period of 5 days or less. -/
def excludedFromShortPeriod (cal : Calendar) (d : Date) : Bool :=
  d.weekday == .saturday || d.weekday == .sunday
    || cal.isBankHoliday d || isChristmasDay d || isGoodFriday d

/-- Whether day `d` counts towards a period of `n` days (r 2.8(3)–(4)). -/
def counts (cal : Calendar) (n : Nat) (d : Date) : Bool :=
  if n ≤ 5 then !excludedFromShortPeriod cal d else true

/-- The number of days strictly between `a` and `b` that count towards a
period of `n` days. Excluding both end points is what makes them *clear*
days (r 2.8(3)). -/
def clearDays (cal : Calendar) (n : Nat) (a b : Date) : Nat :=
  ((List.range (b.num - a.num - 1)).filter (fun i => counts cal n (a + (i + 1)))).length

/-- "Within `n` days after `e`": doing the act on day `d` is in time iff
`d` is not before `e` and fewer than `n` counting days lie strictly between. -/
abbrev withinDaysAfter (cal : Calendar) (n : Nat) (e d : Date) : Prop :=
  e.num ≤ d.num ∧ clearDays cal n e d < n

/-- "At least `n` days before `e`": doing the act on day `d` is in time iff
`d` is before `e` with at least `n` clear counting days in between. -/
abbrev atLeastDaysBefore (cal : Calendar) (n : Nat) (e d : Date) : Prop :=
  d.num < e.num ∧ n ≤ clearDays cal n d e

/-- "At least `n` days after `e`": a date `d` (typically a hearing date) is
permissible iff it is after `e` with at least `n` clear counting days in
between. -/
abbrev atLeastDaysAfter (cal : Calendar) (n : Nat) (e d : Date) : Prop :=
  e.num < d.num ∧ n ≤ clearDays cal n e d

/-! ## Periods of more than 5 days

For such periods r 2.8(4) does not apply, every day counts, and each of the
three forms reduces to simple arithmetic on day numbers. These lemmas are
what later Parts use to state their deadlines as calendar dates (r 2.9).
-/

theorem clearDays_long (cal : Calendar) {n : Nat} (h : 5 < n) (a b : Date) :
    clearDays cal n a b = b.num - a.num - 1 := by
  have : ¬ n ≤ 5 := by omega
  simp only [clearDays, counts, this, ite_false]
  rw [List.filter_eq_self.mpr (by simp), List.length_range]

/-- For periods over 5 days, "within `n` days after `e`" means on or before `e + n`. -/
theorem withinDaysAfter_long (cal : Calendar) {n : Nat} (h : 5 < n) (e d : Date) :
    withinDaysAfter cal n e d ↔ e.num ≤ d.num ∧ d.num ≤ e.num + n := by
  simp only [withinDaysAfter, clearDays_long cal h]
  omega

/-- For periods over 5 days, "at least `n` days before `e`" means on or before `e - (n+1)`. -/
theorem atLeastDaysBefore_long (cal : Calendar) {n : Nat} (h : 5 < n) (e d : Date) :
    atLeastDaysBefore cal n e d ↔ d.num + n + 1 ≤ e.num := by
  simp only [atLeastDaysBefore, clearDays_long cal h]
  omega

/-- For periods over 5 days, "at least `n` days after `e`" means on or after `e + (n+1)`. -/
theorem atLeastDaysAfter_long (cal : Calendar) {n : Nat} (h : 5 < n) (e d : Date) :
    atLeastDaysAfter cal n e d ↔ e.num + n + 1 ≤ d.num := by
  simp only [atLeastDaysAfter, clearDays_long cal h]
  omega

/-- r 2.8(4) never shortens time: excluding days can only reduce the count,
so anything in time under the plain count is in time under r 2.8(4). -/
theorem clearDays_le (cal : Calendar) (n : Nat) (a b : Date) :
    clearDays cal n a b ≤ b.num - a.num - 1 := by
  unfold clearDays
  exact Nat.le_trans (List.length_filter_le _ _) (by simp)

/-- The r 2.8(4) count agrees with the business days of r 6.2(b). -/
theorem excludedFromShortPeriod_iff (cal : Calendar) (d : Date) :
    excludedFromShortPeriod cal d = !cal.isBusinessDay d := by
  simp only [excludedFromShortPeriod, Calendar.isBusinessDay, Bool.not_not]
  cases d.weekday == .saturday <;> cases d.weekday == .sunday <;>
    cases cal.isBankHoliday d <;> cases isChristmasDay d <;> cases isGoodFriday d <;> rfl

/-! ## Computing deadlines

The predicates above are the specification. These functions compute the
actual dates (r 2.9 asks for calendar dates). They return `none` only if no
such day exists within `Calendar.defaultFuel` days.
-/

/-- The last day for an act required "within `n` days after `e`" (`n ≥ 1`):
the `n`-th counting day after `e`. -/
def lastDayWithin (cal : Calendar) (n : Nat) (e : Date) : Option Date :=
  findAfter (counts cal n) e (n - 1) defaultFuel

/-- The `k+1`-th day strictly before `d` satisfying `p`. -/
def findBefore (p : Date → Bool) (d : Date) : (k fuel : Nat) → Option Date
  | _, 0 => none
  | k, fuel + 1 =>
    if p d.pred then
      match k with
      | 0 => some d.pred
      | k + 1 => findBefore p d.pred k fuel
    else findBefore p d.pred k fuel

/-- The last day for an act required "at least `n` days before `e`" (`n ≥ 1`):
the day before the `n`-th counting day before `e`. -/
def lastDayBefore (cal : Calendar) (n : Nat) (e : Date) : Option Date :=
  (findBefore (counts cal n) e (n - 1) defaultFuel).map Date.pred

/-- The earliest permissible date "at least `n` days after `e`" (`n ≥ 1`):
the day after the `n`-th counting day after `e`. -/
def earliestDayAfter (cal : Calendar) (n : Nat) (e : Date) : Option Date :=
  (findAfter (counts cal n) e (n - 1) defaultFuel).map Date.succ

/-! ## r 2.8(5): court office closed

Where the period for doing an act at the court office ends on a day on which
the office is closed, the act is in time if done on the next day on which the
office is open.
-/

/-- Is doing an act at the court office on day `d` in time, where the period
ends on `deadline` and `isOpen` says when the office is open? -/
abbrev inTimeAtCourtOffice (isOpen : Date → Bool) (deadline d : Date) : Prop :=
  d.num ≤ deadline.num ∨
    (isOpen deadline = false ∧ deadline.num < d.num ∧ isOpen d = true ∧
      ∀ k, k < d.num - deadline.num - 1 → isOpen (deadline + (k + 1)) = false)

/-! ## r 2.11: variation of time limits by written agreement

Unless the Rules or a practice direction provide otherwise, or the court
orders otherwise, the time specified by a rule or by the court for doing an
act may be varied by the written agreement of the parties. The explanatory
note names rr 3.8, 28.3 and 29.5 as limits that cannot be so varied.
-/

/-- Where a time limit comes from. -/
inductive LimitSource
  | rule (r : String)   -- e.g. "15.4"
  | courtOrder
  deriving DecidableEq, Repr

structure TimeLimit where
  source : LimitSource
  /-- The Rules or a practice direction provide otherwise (r 2.11). -/
  rulesProvideOtherwise : Bool
  /-- The court has ordered otherwise (r 2.11). -/
  courtOrderedOtherwise : Bool

/-- Rules named in the explanatory note to r 2.11 whose limits the parties
cannot vary by agreement. -/
def nonVariableRules : List String := ["3.8", "28.3", "29.5"]

def TimeLimit.variableByAgreement (t : TimeLimit) : Bool :=
  !t.rulesProvideOtherwise && !t.courtOrderedOtherwise &&
    match t.source with
    | .rule r => !nonVariableRules.contains r
    | .courtOrder => true

end Part02
end CPR
