import CPR.Part34.Main

/-!
# Practice Direction 34B: Fees for Examiners of the Court

Supplements CPR Part 34.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part34/pd_part34b>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1.1     | Scope                                                       | structural |
| 1.2     | The party who obtained the order pays                       | formalised (linked to r 34.14) |
| 2.1–2.3 | Examination fee: hourly rate for each hour or part          | formalised |
| 3.1     | Hourly rate: Group 7 minimum salary ÷ 220 ÷ 6               | formalised |
| 4.1–4.3 | Appointment fee of twice the hourly rate; retention         | formalised |
| 5.1–5.2 | Expenses; no room charge at the usual business address      | formalised |

Counts: 5 formalised, 0 partial, 1 structural, 0 omitted.

Money is in pence. The Group 7 minimum salary is an input: the practice
direction takes it from the annual report of the Review Body on Senior
Salaries (footnote 1).

## Source check

The rules cited (rr 34.8(3)(b), 34.14(2), (4), (5) and 34.15) say what the
practice direction says of them (`Part34.Examiner.examinerOfCourt`,
`Part34.mustSendDeposition`, `Part34.examinerPaidBy`). Points on the page:

* [QA pd34b-page-link] Between the heading and "This Practice Direction
  supplements CPR Part 34" the page shows a link whose text is
  "pd_part34a", pointing to the PD 34A page.
-/

namespace CPR
namespace PD34B

/-! ## Paras 1.2 and 2: who pays, and the examination fee -/

/-- Para 1.2 restates r 34.14(3): the party who obtained the order for the
examination pays the examiner's fees and expenses. -/
theorem payer_is_obtaining_party : Part34.examinerPaidBy = .obtainingParty := rfl

/-- Para 3.1: the hourly rate, from the minimum annual salary of a post in
Group 7 of the judicial salary structure (pence). The salary is divided by
220 to give "x", and x is divided by 6.

Modelling choice: each division is taken to whole pence, rounding down. The
practice direction does not say how to round. -/
def hourlyRate (minSalary : Nat) : Nat := minSalary / 220 / 6

/-- Rounding down at each step gives the same figure as dividing once by
1,320. -/
theorem hourlyRate_eq (s : Nat) : hourlyRate s = s / 1320 := by
  simp [hourlyRate, Nat.div_div_eq_div_mul]

/-- Para 2.1: the hours charged for an examination lasting `minutes`
minutes. Each hour or part of an hour counts as an hour. -/
def hoursCharged (minutes : Nat) : Nat := (minutes + 59) / 60

/-- Para 2.3: the examination fee is the hourly rate multiplied by the number
of hours the examination has taken. -/
def examinationFee (minSalary minutes : Nat) : Nat :=
  hourlyRate minSalary * hoursCharged minutes

/-- Para 2.1: a part of an hour is charged as a full hour. -/
theorem part_hour_counts (k : Nat) : hoursCharged (60 * k + 1) = k + 1 := by
  simp only [hoursCharged]; omega

/-- An examination of exactly `k` hours is charged as `k` hours. -/
theorem whole_hours (k : Nat) : hoursCharged (60 * k) = k := by
  simp only [hoursCharged]; omega

/-! ## Para 4: the appointment fee -/

/-- Para 4.1: the appointment fee, chargeable when the appointment is made,
is twice the hourly rate. -/
def appointmentFee (minSalary : Nat) : Nat := 2 * hourlyRate minSalary

/-- What happened at an appointment. -/
inductive Attendance
  /-- The examination took place. -/
  | held
  /-- Para 4.2: the witness failed to attend at the arranged date and time. -/
  | witnessAbsent
  /-- Para 4.3: the examiner failed to attend. -/
  | examinerAbsent
  deriving DecidableEq, Repr

/-- Paras 4.2–4.3: whether the examiner may charge an appointment fee for
arranging the next appointment, after an appointment with the outcome
given.

Modelling choice: para 4.3 forbids a further fee only where the examiner
failed to attend; para 4.2 lets the examiner keep the fee where the witness
failed to attend, and nothing stops a new fee for a new appointment in that
case. -/
def furtherFeeAllowed : Attendance → Bool
  | .examinerAbsent => false
  | _ => true

/-- Para 4.2: the examiner keeps the appointment fee where the witness fails
to attend. Para 4.3 does not say whether an examiner who fails to attend
keeps the first fee, so that case is left open (`none`). -/
def retainsFee : Attendance → Option Bool
  | .examinerAbsent => none
  | _ => some true

theorem witness_absent_fee_kept : retainsFee .witnessAbsent = some true := rfl

theorem examiner_absent_no_new_fee : furtherFeeAllowed .examinerAbsent = false := rfl

/-! ## Para 5: expenses -/

/-- Para 5.1: the expenses claimed (pence). -/
structure Expenses where
  /-- (1) reasonable travelling expenses. -/
  travel : Nat
  /-- (2) other expenses reasonably incurred. -/
  other : Nat
  /-- (3) a reasonable charge for the room where the examination takes place. -/
  room : Nat
  /-- Para 5.2: the examination took place at the examiner's usual business
  address. -/
  atUsualBusinessAddress : Bool
  deriving DecidableEq, Repr

/-- Paras 5.1–5.2: the expenses recoverable. Reasonableness is taken as
already reflected in the amounts. -/
def Expenses.recoverable (e : Expenses) : Nat :=
  e.travel + e.other + (if e.atUsualBusinessAddress then 0 else e.room)

/-- Para 5.2: no room charge is recoverable for an examination at the
examiner's usual business address. -/
theorem no_room_at_own_office (e : Expenses) (h : e.atUsualBusinessAddress = true) :
    e.recoverable = e.travel + e.other := by
  simp [Expenses.recoverable, h]

/-- The total due for an examination that took place, with its appointment
fee (paras 2.3, 4.1 and 5.1). -/
def totalDue (minSalary minutes : Nat) (e : Expenses) : Nat :=
  appointmentFee minSalary + examinationFee minSalary minutes + e.recoverable

/-- Note to para 4.3, restating r 34.14(2): the examiner need not send the
deposition to the court until the fees are paid. -/
theorem deposition_waits_for_fee :
    Part34.mustSendDeposition ⟨false, false, false⟩ = false := rfl

/-! ## Examples

The salary figure below is illustrative only. -/

/-- On a minimum salary of £132,000, x is £600 and the hourly rate £100. -/
example : hourlyRate 13200000 = 10000 := by decide

/-- An examination of 2 hours 10 minutes is charged as 3 hours: £300. The
appointment fee is £200. With £45 travel and a £120 room at a hotel, the
total is £665. -/
example : examinationFee 13200000 130 = 30000 := by decide
example : appointmentFee 13200000 = 20000 := by decide
example : totalDue 13200000 130 ⟨4500, 0, 12000, false⟩ = 66500 := by decide

/-- If the examination is held at the examiner's own office, no room charge is
recoverable. -/
example : totalDue 13200000 130 ⟨4500, 0, 12000, true⟩ = 54500 := by decide

end PD34B
end CPR
