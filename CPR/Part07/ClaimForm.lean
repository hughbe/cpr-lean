import CPR.Part02.Time
import CPR.Part06.Service

/-!
# CPR Part 7: the claim form (rr 7.4–7.6)

* r 7.4: particulars of claim must be contained in or served with the claim
  form, or served within 14 days after service of the claim form, and in any
  case no later than the latest time for serving a claim form.
* r 7.5(1): within the jurisdiction, the claimant must complete the relevant
  step before 12.00 midnight on the calendar day four months after the date of
  issue.
* r 7.5(2): out of the jurisdiction, the claim form must be served within
  6 months of the date of issue.
* r 7.6: extension of time for serving a claim form.
-/

namespace CPR
namespace Part07

open Date Part02 Part06

/-! ## r 7.5: time for serving the claim form -/

/-- r 7.5(1): the last calendar day on which the relevant step may be
completed for service within the jurisdiction (r 2.10: calendar months). -/
def lastDayForStep (issued : Date) : Date := issued.addMonths 4

/-- r 7.5(1): was the relevant step completed in time? -/
abbrev stepInTime (issued step : Date) : Prop :=
  step.num ≤ (lastDayForStep issued).num

/-- r 7.5(2): the last day for serving out of the jurisdiction.

Modelling choice: "within 6 months of the date of issue" is read as on or
before the corresponding date six calendar months later (r 2.10), the same
reading as the r 7.5(1) period of four months "after the date of issue". -/
def lastDayOutOfJurisdiction (issued : Date) : Date := issued.addMonths 6

/-! ## r 7.4: particulars of claim -/

/-- How the particulars of claim were dealt with. -/
inductive Particulars
  /-- r 7.4(1)(a): contained in or served with the claim form. -/
  | withClaimForm
  /-- r 7.4(1)(b): served separately, on the given date of service. -/
  | servedLater (servedOn : Date)
  deriving DecidableEq, Repr

/-- r 7.4: were the particulars of claim served in time?

`claimFormServed` is the date of service of the claim form (its deemed date
under r 6.14).

Modelling choice: r 7.4(2) caps service at "the latest time for serving a
claim form". The particulars' date of service is compared with the last day
for the r 7.5(1) step (four months after issue). Where the claim form is to
be served out of the jurisdiction the latest time is the six months of
r 7.5(2) (`lastDayOutOfJurisdiction`); that case, and any extension under
r 7.6, is not modelled here. -/
abbrev particularsInTime (cal : Calendar) (issued claimFormServed : Date) : Particulars → Prop
  | .withClaimForm => True
  | .servedLater d =>
      withinDaysAfter cal 14 claimFormServed d ∧ d.num ≤ (lastDayForStep issued).num

/-- r 7.4 with r 2.8: separately served particulars are in time iff served
no earlier than the claim form, no later than 14 days after it, and not
after the r 7.5 deadline. -/
theorem particularsInTime_iff (cal : Calendar) (issued cf d : Date) :
    particularsInTime cal issued cf (.servedLater d) ↔
      cf.num ≤ d.num ∧ d.num ≤ cf.num + 14 ∧ d.num ≤ (lastDayForStep issued).num := by
  simp only [particularsInTime, withinDaysAfter_long cal (by decide : 5 < 14)]
  omega

/-! ## r 7.6: extending time for serving the claim form -/

/-- An application under r 7.6(1). -/
structure ExtensionApplication where
  /-- The day the application is made. -/
  madeOn : Date
  /-- The end of the period for service under r 7.5, or under an earlier
  r 7.6 order (r 7.6(2)). -/
  periodEnds : Date
  /-- r 7.6(3)(a): the court has failed to serve the claim form. -/
  courtFailedToServe : Bool
  /-- r 7.6(3)(b): the claimant has taken all reasonable steps to comply
  with r 7.5 but has been unable to do so. -/
  claimantTookAllReasonableSteps : Bool
  /-- r 7.6(3)(c): the claimant has acted promptly in making the application. -/
  actedPromptly : Bool
  deriving Repr

/-- Whether the court *has power* to extend time. An application within
time (r 7.6(2)) leaves the matter to the court's discretion; one made after
the period has ended may be granted only if r 7.6(3) is satisfied.

r 7.6(4) (the application "must be supported by evidence" and "may be made
without notice") is not modelled. -/
abbrev ExtensionApplication.courtMayExtend (a : ExtensionApplication) : Prop :=
  a.madeOn.num ≤ a.periodEnds.num ∨
    ((a.courtFailedToServe ∨ a.claimantTookAllReasonableSteps) ∧ a.actedPromptly)

/-- r 7.6(3): a late application by a claimant who did not act promptly
cannot succeed, however good the reason for the failure to serve. -/
theorem late_and_not_prompt_fails (a : ExtensionApplication)
    (hlate : a.periodEnds.num < a.madeOn.num) (hslow : a.actedPromptly = false) :
    ¬ a.courtMayExtend := by
  simp only [ExtensionApplication.courtMayExtend, hslow, Bool.false_eq_true, and_false, or_false]
  omega

/-- r 7.6(3): a late application fails where the court did not fail to serve
and the claimant did not take all reasonable steps. -/
theorem late_without_excuse_fails (a : ExtensionApplication)
    (hlate : a.periodEnds.num < a.madeOn.num)
    (hc : a.courtFailedToServe = false) (hr : a.claimantTookAllReasonableSteps = false) :
    ¬ a.courtMayExtend := by
  simp only [ExtensionApplication.courtMayExtend, hc, hr, Bool.false_eq_true, or_self,
    false_and, or_false]
  omega

end Part07
end CPR
