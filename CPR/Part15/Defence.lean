import CPR.Part10.Acknowledgment

/-
# CPR Part 15: defence (rr 15.4–15.5)

* r 15.4(1): the period for filing a defence is
  (a) 14 days after service of the particulars of claim; or
  (b) if the defendant files an acknowledgment of service under Part 10,
      28 days after service of the particulars of claim.
* r 15.5: the parties may agree to extend that period by up to 28 days; the
  defendant must notify the court in writing.

Out of scope: the r 15.4(2) variations (rr 3.4(7), 6.12(3), 6.35, Part 11,
r 24.4(4)).
-/

namespace CPR
namespace Part15

open Date Part02 Part07

/-- The date of service of the particulars of claim. -/
def particularsServed (claimFormServed : Date) : Particulars → Date
  | .withClaimForm => claimFormServed
  | .servedLater d => d

/-- r 15.4(1): the length of the defence period in days. -/
def period (aosFiled : Bool) : Nat := if aosFiled then 28 else 14

/-- r 15.5(1): an agreed extension of the defence period. -/
structure Extension where
  days : Nat
  /-- No more than 28 days may be agreed. -/
  le_28 : days ≤ 28
  /-- r 15.5(2): the defendant has notified the court in writing. -/
  courtNotified : Bool

def Extension.none : Extension := ⟨0, by decide, false⟩

/-- r 15.4 with r 15.5: the last day for filing a defence. -/
def deadline (claimFormServed : Date) (p : Particulars) (aosFiled : Bool)
    (ext : Extension) : Date :=
  particularsServed claimFormServed p + (period aosFiled + ext.days)

/-- The acknowledgment period and the defence period run from the same day. -/
theorem particularsServed_eq_aosStart (cf : Date) (p : Particulars) :
    particularsServed cf p = Part10.periodStart cf p := by
  cases p <;> rfl

/-- Filing an acknowledgment of service gives the defendant 14 more days. -/
theorem aos_adds_fourteen (cf : Date) (p : Particulars) (ext : Extension) :
    (deadline cf p true ext).num = (deadline cf p false ext).num + 14 := by
  simp [deadline, period]; omega

/-- Without an order of the court, the defence can never be due more than
56 days after service of the particulars (r 15.4(1)(b) plus r 15.5). -/
theorem deadline_le_56 (cf : Date) (p : Particulars) (aos : Bool) (ext : Extension) :
    (deadline cf p aos ext).num ≤ (particularsServed cf p).num + 56 := by
  have := ext.le_28
  cases aos <;> simp [deadline, period] <;> omega

/-- The defence deadline is never earlier than the acknowledgment deadline. -/
theorem aosDeadline_le (cf : Date) (p : Particulars) (aos : Bool) (ext : Extension) :
    (Part10.deadline cf p).num ≤ (deadline cf p aos ext).num := by
  rw [Part10.deadline, ← particularsServed_eq_aosStart]
  cases aos <;> simp [deadline, period] <;> omega

end Part15
end CPR
