import CPR.Part07.ClaimForm

/-!
# CPR Part 10: acknowledgment of service

* r 10.1(3): a defendant must file an acknowledgment of service if unable to
  file a defence within the r 15.4 period, or if disputing jurisdiction.
* r 10.3(1): the period for filing an acknowledgment of service is
  (a) where the claim form states that particulars of claim are to follow,
      14 days after service of the particulars of claim;
  (b) in any other case, 14 days after service of the claim form.

Out of scope: the r 10.3(2) variations for service out of the jurisdiction
(rr 6.35, 6.12(3), 6.37(5)).
-/

namespace CPR
namespace Part10

open Date Part02 Part07

/-- r 10.3(1): the day from which the acknowledgment period runs. -/
def periodStart (claimFormServed : Date) : Particulars → Date
  | .withClaimForm => claimFormServed   -- r 10.3(1)(b)
  | .servedLater d => d                 -- r 10.3(1)(a)

/-- r 10.3(1): the last day for filing an acknowledgment of service. -/
def deadline (claimFormServed : Date) (p : Particulars) : Date :=
  periodStart claimFormServed p + 14

/-- r 10.3 read with r 2.8: filing on day `d` is within the 14-day period iff
it is no earlier than the start and no later than `deadline`. -/
theorem inTime_iff (cal : Calendar) (cf d : Date) (p : Particulars) :
    withinDaysAfter cal 14 (periodStart cf p) d ↔
      (periodStart cf p).num ≤ d.num ∧ d.num ≤ (deadline cf p).num := by
  rw [withinDaysAfter_long cal (by decide)]
  simp [deadline]

end Part10
end CPR
