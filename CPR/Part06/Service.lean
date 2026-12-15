import CPR.Basic.Calendar

/-!
# CPR Part 6: service of documents (within the UK)

* r 6.3(1): methods of serving a claim form.
* r 6.14: a claim form served within the UK is deemed served on the second
  business day after completion of the relevant step under r 7.5(1).
* r 6.26: deemed service of documents other than a claim form (the table).

Not in this file: service out of the jurisdiction (Section IV, in
`OutOfJurisdiction.lean`), r 6.15 alternative service (the court fixes the
deemed date itself, in `ClaimForm.lean`), and service on companies under the
Companies Act 2006.
-/

namespace CPR
namespace Part06

open Date Calendar

/-- A moment in time: a date and the minutes past midnight (0–1439). -/
structure Instant where
  date : Date
  minute : Nat
  deriving DecidableEq, Repr

/-- `Instant.at d h m` is `h:m` on day `d`. -/
def Instant.at (d : Date) (h m : Nat) : Instant := ⟨d, h * 60 + m⟩

/-- 4.30 p.m., the cut-off in rows 3–6 of the r 6.26 table. -/
def cutOff : Nat := 16 * 60 + 30

/-- r 6.3(1): methods of service within the jurisdiction. -/
inductive Method
  /-- r 6.3(1)(b): first class post, or another service providing for
  delivery on the next business day. -/
  | firstClassPost
  /-- r 6.3(1)(b): document exchange. -/
  | documentExchange
  /-- r 6.3(1)(c): delivering to or leaving at a permitted place (rr 6.7–6.10). -/
  | leavingAtPlace
  /-- r 6.3(1)(d): fax. -/
  | fax
  /-- r 6.3(1)(d): other electronic communication. -/
  | otherElectronic
  /-- r 6.3(1)(a), r 6.5: personal service. -/
  | personal
  deriving DecidableEq, Repr

/-! ## r 6.26: documents other than a claim form -/

/-- "If that day is a business day, that day; otherwise the next business day
after it." -/
def thatDayIfBusinessElseNext (cal : Calendar) (d : Date) : Option Date :=
  if cal.isBusinessDay d then some d else cal.nextBusinessDayAfter d

/-- "If before 4.30 p.m. on a business day, that day; otherwise the next
business day after that day." -/
def sameDayIfBeforeCutOff (cal : Calendar) (t : Instant) : Option Date :=
  if cal.isBusinessDay t.date && t.minute < cutOff then some t.date
  else cal.nextBusinessDayAfter t.date

/-- r 6.26: the deemed date of service of a document other than a claim form,
given the method and the moment the relevant act was done (posted, left with
the service provider, delivered, transmission completed, sent or served).

[QA r6-26] S.I. 2011/88 r 4(p) inserted "within the United Kingdom" after
"claim form, served". legislation.gov.uk prints "A document, other than a
claim form within the United Kingdom, served in accordance with these
Rules", so that the words qualify the excluded claim form. justice.gov.uk
prints "other than a claim form, served within the United Kingdom", which
is the text as amended. The function takes no place of service and is
unaffected. -/
def deemedServiceOther (cal : Calendar) : Method → Instant → Option Date
  | .firstClassPost, t   => thatDayIfBusinessElseNext cal (t.date + 2)
  | .documentExchange, t => thatDayIfBusinessElseNext cal (t.date + 2)
  | .leavingAtPlace, t   => sameDayIfBeforeCutOff cal t
  | .fax, t              => sameDayIfBeforeCutOff cal t
  | .otherElectronic, t  => sameDayIfBeforeCutOff cal t
  | .personal, t         => sameDayIfBeforeCutOff cal t

/-! ## r 6.14: claim forms

r 6.14 counts from "completion of the relevant step under rule 7.5(1)".

Modelling choice: the r 7.5(1) table has no row for fax (the fax row was
removed on 1 Oct 2022 by S.I. 2022/783 r 8(2)). Fax is treated as an
"electronic method", which is how r 6.3(1)(d) groups it ("fax or other means
of electronic communication"), so the step is sending the fax.
-/

/-- r 6.14: the deemed date of service of a claim form served within the UK,
given the date on which the relevant r 7.5(1) step was completed. -/
def deemedServiceClaimForm (cal : Calendar) (stepCompleted : Date) : Option Date :=
  cal.nthBusinessDayAfter 2 stepCompleted

/-! ## Properties -/

/-- `findAfter p d k _` returns the `k+1`-th day after `d` satisfying `p`, so
it is at least `k + 1` days after `d`. -/
theorem findAfter_ge (p : Date → Bool) :
    ∀ (fuel k : Nat) (d r : Date), findAfter p d k fuel = some r → d.num + k + 1 ≤ r.num
  | 0, _, _, _, h => by simp [findAfter] at h
  | fuel + 1, k, d, r, h => by
    unfold findAfter at h
    split at h
    · split at h
      · cases h; simp
      · have := findAfter_ge p fuel _ d.succ r h
        simp at this; omega
    · have := findAfter_ge p fuel k d.succ r h
      simp at this; omega

/-- Under r 6.26 (rows 3–6), deemed service is never earlier than the act. -/
theorem sameDayIfBeforeCutOff_not_early (cal : Calendar) (t : Instant) (d : Date)
    (h : sameDayIfBeforeCutOff cal t = some d) : t.date.num ≤ d.num := by
  unfold sameDayIfBeforeCutOff at h
  split at h
  · cases h; exact Nat.le_refl _
  · have := findAfter_ge _ _ _ _ _ h; omega

/-- Under r 6.26 (rows 3–6), an act done after 4.30 p.m. is deemed done on a
later day. -/
theorem after_cutOff_next_day (cal : Calendar) (t : Instant) (d : Date)
    (hlate : cutOff ≤ t.minute) (h : sameDayIfBeforeCutOff cal t = some d) :
    t.date.num < d.num := by
  unfold sameDayIfBeforeCutOff at h
  have : (cal.isBusinessDay t.date && decide (t.minute < cutOff)) = false := by
    simp; intro; omega
  simp only [this, Bool.false_eq_true, ite_false] at h
  have := findAfter_ge _ _ _ _ _ h; omega

/-- Under r 6.26 (rows 1–2), post and DX are deemed served at least two days
after posting. -/
theorem post_deemed_two_days (cal : Calendar) (m : Method) (t : Instant) (d : Date)
    (hm : m = .firstClassPost ∨ m = .documentExchange)
    (h : deemedServiceOther cal m t = some d) : t.date.num + 2 ≤ d.num := by
  rcases hm with rfl | rfl <;>
  · simp only [deemedServiceOther, thatDayIfBusinessElseNext] at h
    split at h
    · cases h; simp
    · have := findAfter_ge _ _ _ _ _ h; simp at this; omega

/-- r 6.14: a claim form is deemed served at least two days after the r 7.5(1)
step is completed (never the same day or the next day). -/
theorem claimForm_deemed_after (cal : Calendar) (step r : Date)
    (h : deemedServiceClaimForm cal step = some r) : step.num + 2 ≤ r.num :=
  findAfter_ge _ _ _ _ _ h

end Part06
end CPR
