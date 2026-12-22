import CPR.Part02.Time
import CPR.Part06.Service

/-!
# Temporary Insolvency Practice Direction supporting the Insolvency Practice Direction

The practice direction has no number and supplements no CPR Part. It
applies to insolvency proceedings under the Insolvency Act 1986 ("the Act")
and the Insolvency (England and Wales) Rules 2016 (S.I. 2016/1024, "the
Rules"), alongside the Practice Direction – Insolvency Proceedings
(`CPR/PD/PDInsolvency/Main.lean`). It calls itself "MIPD 2021".

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/temporary-insolvency-practice-direction-supporting-the-insolvency-practice-direction>,
page "Updated: Thursday, 7 October 2021", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The Act and the Rules are
read from legislation.gov.uk (up to date to 14 December 2026).

**Status.** The practice direction is in force. Para 2 brings it into force
"on the lapse of the practice direction made on 30 June 2021" and keeps it in
force "unless amended or revoked by a further insolvency practice
direction". It sets no end date, and the justice.gov.uk rules index of
18 December 2026 still lists it. The introduction says that it keeps the
parts of the earlier temporary practice direction that are not about the
COVID-19 pandemic (out-of-hours appointment of administrators, remote
statutory declarations and the time of obtaining a moratorium) until they
are dealt with by rule changes, if they ever are. The text does not give the
date of the lapse; the introduction places the end of the earlier temporary
measures at the end of September 2021 (`inForce`).

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| Intro   | Purpose                                                       | structural |
| Definitions | Table of definitions, which has no paragraph number (the numbered paragraphs start at 2): Business Day, CE-File, Filing Submission Email, Rules | formalised (`businessDay`) |
| 2       | Scope and coming into force; no end date                      | formalised (`inForce`) |
| 3–4     | CE-filed notices treated as delivered at the time in the Filing Submission Email | formalised (`deemedDelivery`) |
| 5–6     | Para 27 and para 29 notices filed outside 10:00–16:00 on a court day | formalised (`deemedDelivery`, `lastAppointmentDay`) |
| 7       | Review of notices; delay in acceptance does not affect validity | formalised (`effectiveAt`) |
| 8       | Qualifying floating charge holders: no electronic filing out of hours | formalised (`qfchRoute`) |
| 9–10    | Statutory declarations made by video conference               | formalised (`RemoteDeclaration`; linked to r 12.64) |
| 11      | Moratorium documents under s A3: time of filing               | formalised (`moratoriumFiledAt`) |

Counts: 8 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

Rule 1.46(2) of the Rules treats a document delivered by electronic means as
delivered to the court "at the time it is recorded by the court as having
been received or otherwise as the CPR, a Practice Direction or these Rules
provide". Rule 3.20(1) lets the holder of a qualifying floating charge file
a notice of appointment by email "When (but only when) the court is
closed". Rule 12.64 is the rule on formal defects that para 9 restates
(`invalidated`). In Schedule B1 to the Act, para 14 is the power of the
holder of a qualifying floating charge to appoint, para 18 requires a
person appointing under para 14 to file a notice of appointment, para 27
requires a copy of a notice of intention to appoint to be filed, para 28(2)
sets the ten business days and para 29 requires a person appointing under
para 22 to file a notice of appointment. Section A3 of the Act lets
directors obtain a moratorium by filing the relevant documents with the
court (para 11). Points in the text:

* [QA pdtemporaryinsolvency-pd51o] The definitions and paras 3, 7 and 11 rest
  on Practice Direction 51O ("Electronic Working", "Filing Submission
  Email", "Acceptance"), printed "PD 510", "PD510" and "PD5 1O". The rules
  index lists PD 51O as omitted; PD 5C (CE-File) now governs electronic
  filing and uses "submission confirmation" and "accept"
  (`FilingSubmission`).
* [QA pdtemporaryinsolvency-para5] Para 5 refers to "the time period of ten
  days in para 28(2)"; Sch B1 para 28(2) sets a period of ten business days
  (`lastAppointmentDay`).
* [QA pdtemporaryinsolvency-para8] Para 8 uses "Normal Court Opening Hours",
  which the definitions do not define; paras 5 and 6 use "10:00 hours to
  16:00 hours on any day that the courts are open for business"
  (`qfchRoute`).
* [QA pdtemporaryinsolvency-para2] Para 2 applies the practice direction
  "throughout the Business and Property Courts". Since 1 October 2026 the
  High Court has a Business and Property Division (Part 57A, S.I. 2026/817)
  (`inForce`).
* [QA pdtemporaryinsolvency-slips] The table of definitions defines
  "Business Day", a term no paragraph uses. Para 11 and its heading say "the
  1986 Act", where the defined term is "Act". Para 5 says "Insolvency
  r 1.46(2)", where paras 3 and 6 say "r 1.46(2)". The table of definitions
  has no paragraph number, and the numbered paragraphs start at 2.

Modelling choice: "any day that the courts are open for business" is read as
a business day as the table of definitions defines it (any day other than a
Saturday, Sunday, Christmas Day, Good Friday or bank holiday in England and
Wales).
-/

namespace CPR
namespace PDTemporaryInsolvency

open Date Calendar Part02 Part06

/-! ## The table of definitions -/

/-- Table of definitions: "Business Day" is any day other than a Saturday, a
Sunday, Christmas Day, Good Friday or a bank holiday in any part of England
and Wales.

[QA pdtemporaryinsolvency-slips] No paragraph of the practice direction uses
the defined term. Paras 5 and 6 speak of "any day that the courts are open
for business", and para 5 of "ten days". -/
def businessDay (cal : Calendar) (d : Date) : Bool := cal.isBusinessDay d

/-- The business days of the table of definitions are the days that count
towards a CPR period of 5 days or less (r 2.8(4)). -/
theorem businessDay_eq_r2_8 (cal : Calendar) (d : Date) :
    businessDay cal d = !excludedFromShortPeriod cal d := by
  simp [businessDay, excludedFromShortPeriod_iff]

/-- Table of definitions: a CE-filing and its "Filing Submission Email".

[QA pdtemporaryinsolvency-pd51o] The email is defined as "the email referred
to at paragraph 5.3(1) of PD51O"; PD 51O is omitted, and PD 5C para 1.2(g)
calls the corresponding notification the "submission confirmation". -/
structure FilingSubmission where
  /-- The date and time recorded in the Filing Submission Email. -/
  recorded : Instant
  deriving DecidableEq, Repr

/-! ## Para 2: scope and coming into force -/

/-- Para 2: the practice direction is in force on day `d`, given the day
`lapse` on which the practice direction of 30 June 2021 lapsed. It has no
end date.

[QA pdtemporaryinsolvency-para2] Para 2 applies it "throughout the Business
and Property Courts". -/
def inForce (lapse d : Date) : Bool := decide (lapse.num ≤ d.num)

/-- Once in force, the practice direction stays in force on every later day:
there is no end date. -/
theorem no_end_date (lapse d e : Date) (h : inForce lapse d = true) (he : d.num ≤ e.num) :
    inForce lapse e = true := by
  simp [inForce] at h ⊢
  omega

/-- Read with the introduction (lapse at the end of September 2021), the
practice direction is in force on 18 December 2026. -/
example : inForce (Date.ofYMD 2021 10 1) (Date.ofYMD 2026 12 18) = true := by decide

/-! ## Paras 3–6: when a CE-filed notice is delivered -/

/-- Para 4: the notices to which para 3 applies. -/
inductive Notice
  /-- (1) a notice of intention to appoint an administrator filed by a
  company or its directors under Sch B1 para 27. -/
  | intentionPara27
  /-- (2) a notice of appointment filed by a qualifying floating charge
  holder under Sch B1 para 18. -/
  | qfchPara18
  /-- (3) a notice of appointment by a company or its directors under Sch B1
  para 29. -/
  | companyPara29
  deriving DecidableEq, Repr

/-- 10:00, in minutes after midnight. -/
def windowStart : Nat := 10 * 60

/-- 16:00, in minutes after midnight. -/
def windowEnd : Nat := 16 * 60

/-- Paras 5–6: a filing is within the period 10:00 to 16:00 on a day the
courts are open.

Modelling choice: both ends of the period are included. -/
def inWindow (cal : Calendar) (i : Instant) : Bool :=
  businessDay cal i.date && decide (windowStart ≤ i.minute) && decide (i.minute ≤ windowEnd)

/-- Paras 5–6: 10:00 on the day the courts are next open for business.

Modelling choice: a filing before 10:00 on a day the courts are open is
treated as delivered at 10:00 that day, the courts being next open for
business on that day. -/
def nextOpening (cal : Calendar) (i : Instant) : Option Instant :=
  if businessDay cal i.date && decide (i.minute < windowStart) then some ⟨i.date, windowStart⟩
  else (cal.nextBusinessDayAfter i.date).map (fun d => ⟨d, windowStart⟩)

/-- Paras 3, 5 and 6 (for the purposes of r 1.46(2)): when a CE-filed notice
is treated as delivered, given the time recorded in the Filing Submission
Email. A qualifying floating charge holder's notice is delivered at that
time (para 3); under para 8 such notices may not be filed electronically
out of hours. -/
def deemedDelivery (cal : Calendar) (n : Notice) (s : FilingSubmission) : Option Instant :=
  match n with
  | .qfchPara18 => some s.recorded
  | _ => if inWindow cal s.recorded then some s.recorded else nextOpening cal s.recorded

/-- Within the window, every notice is delivered at the time the email
records. -/
theorem in_window_as_recorded (cal : Calendar) (n : Notice) (s : FilingSubmission)
    (h : inWindow cal s.recorded = true) : deemedDelivery cal n s = some s.recorded := by
  cases n <;> simp [deemedDelivery, h]

/-- The next opening is always at 10:00. -/
theorem nextOpening_minute (cal : Calendar) (i j : Instant) (h : nextOpening cal i = some j) :
    j.minute = windowStart := by
  unfold nextOpening at h
  split at h
  · cases h; rfl
  · cases hn : cal.nextBusinessDayAfter i.date with
    | none => rw [hn] at h; cases h
    | some d => rw [hn] at h; cases h; rfl

/-- Outside the window a para 27 or para 29 notice is never delivered at the
recorded time, but at 10:00. -/
theorem outside_window_at_ten (cal : Calendar) (n : Notice) (h27 : n ≠ .qfchPara18)
    (s : FilingSubmission) (i : Instant) (h : deemedDelivery cal n s = some i)
    (hw : inWindow cal s.recorded = false) : i.minute = windowStart := by
  cases n with
  | qfchPara18 => exact absurd rfl h27
  | intentionPara27 | companyPara29 =>
    simp only [deemedDelivery, hw, Bool.false_eq_true, ite_false] at h
    exact nextOpening_minute cal _ _ h

/-- Para 5 and Sch B1 para 28(2): the last day on which an administrator may
be appointed after a notice of intention delivered on `delivered`: the last
of the ten business days beginning with that day.

[QA pdtemporaryinsolvency-para5] Para 5 speaks of "the time period of ten
days in para 28(2)"; Sch B1 para 28(2) sets "the period of ten business days
beginning with the date on which the notice of intention to appoint is
filed".

"Business day" in Sch B1 para 28(2) has the meaning in s 251 of the Act,
which leaves out a bank holiday in any part of Great Britain. The table of
definitions of the practice direction leaves out bank holidays in England
and Wales only. `cal` supplies the days counted; `Calendar.englandWales`,
used in the examples, has the England and Wales bank holidays, and the
example periods contain no day that is a bank holiday in Scotland alone. -/
def lastAppointmentDay (cal : Calendar) (delivered : Date) : Option Date :=
  findAfter (businessDay cal) delivered.pred 9 defaultFuel

/-! ## Para 7: review and acceptance -/

/-- Para 7: the time at which an appointment takes effect does not depend on
when the court accepts the notice. The argument `_accepted` is the time of
acceptance, if any. -/
def effectiveAt (delivered : Instant) (_accepted : Option Instant) : Instant := delivered

theorem acceptance_irrelevant (d : Instant) (a b : Option Instant) :
    effectiveAt d a = effectiveAt d b := rfl

/-! ## Para 8: qualifying floating charge holders out of hours -/

/-- Para 8: how a qualifying floating charge holder files a notice of
appointment under Sch B1 para 14. -/
inductive QFCHRoute
  | electronicWorking
  /-- The procedure of rr 3.20–3.22. -/
  | rules3_20to3_22
  deriving DecidableEq, Repr

/-- Para 8: outside "Normal Court Opening Hours" only rr 3.20–3.22 may be
used.

[QA pdtemporaryinsolvency-para8] The term "Normal Court Opening Hours" is not
defined. Modelling choice: it is read as the period in paras 5 and 6,
10:00 to 16:00 on a business day (`inWindow`). -/
def qfchRoute (cal : Calendar) (i : Instant) : QFCHRoute :=
  if inWindow cal i then .electronicWorking else .rules3_20to3_22

/-! ## Paras 9–10: statutory declarations made remotely -/

/-- Para 10.1–10.3: a statutory declaration made by video conference. -/
structure RemoteDeclaration where
  /-- 10.1: made by video conference with the person authorised to
  administer the oath. -/
  byVideo : Bool
  /-- 10.2: that person attests that it was made in that way. -/
  attested : Bool
  /-- 10.3: the declaration states that it was made in that way. -/
  statesManner : Bool
  deriving DecidableEq, Repr

def RemoteDeclaration.para10Met (d : RemoteDeclaration) : Bool :=
  d.byVideo && d.attested && d.statesManner

/-- Rule 12.64: insolvency proceedings are invalidated by a formal defect or
irregularity only if the court considers that substantial injustice has been
caused and that it cannot be remedied by any order of the court. -/
def invalidated (substantialInjustice irremediable : Bool) : Bool :=
  substantialInjustice && irremediable

/-- Para 10: whether the court may treat the remote making of a declaration,
by itself, as causing substantial injustice. Where paras 10.1–10.3 are met
it may not. -/
def remoteMakingInjustice (d : RemoteDeclaration) (courtFinds : Bool) : Bool :=
  !d.para10Met && courtFinds

/-- Paras 9–10 with r 12.64: where the only defect is that a declaration
made under paras 10.1–10.3 was not made in person, the proceedings are not
invalidated. -/
theorem para10_saves (d : RemoteDeclaration) (h : d.para10Met = true) (cf irr : Bool) :
    invalidated (remoteMakingInjustice d cf) irr = false := by
  simp [invalidated, remoteMakingInjustice, h]

/-! ## Para 11: moratorium under s A3 -/

/-- Para 11: documents filed electronically by directors to obtain a
moratorium under s A3 of the Act are filed at the date and time in the email
acknowledging submission. -/
def moratoriumFiledAt (s : FilingSubmission) : Instant := s.recorded

/-! ## Dated examples -/

namespace TemporaryExamples

local notation "ew" => Calendar.englandWales
local notation "ymd" => Date.ofYMD

/-- A notice of intention filed at 15:00 on Thursday 25 March 2027 is
delivered then. The ten business days beginning that day are 25, 30 and
31 March and 1, 2, 5, 6, 7, 8 and 9 April (26 March is Good Friday and
29 March Easter Monday), so they end on Friday 9 April 2027. -/
example : deemedDelivery ew .intentionPara27 ⟨Instant.at (ymd 2027 3 25) 15 0⟩
    = some (Instant.at (ymd 2027 3 25) 15 0) := by decide
example : lastAppointmentDay ew (ymd 2027 3 25) = some (ymd 2027 4 9) := by decide

/-- Filed at 17:00 the same day, it is delivered at 10:00 on Tuesday
30 March 2027, and the ten business days end on Monday 12 April 2027. -/
example : deemedDelivery ew .intentionPara27 ⟨Instant.at (ymd 2027 3 25) 17 0⟩
    = some (Instant.at (ymd 2027 3 30) 10 0) := by decide
example : lastAppointmentDay ew (ymd 2027 3 30) = some (ymd 2027 4 12) := by decide
example : (ymd 2027 4 9).weekday = .friday ∧ (ymd 2027 4 12).weekday = .monday := by decide

/-- A notice of intention filed at 17:00 on Friday 24 December 2027 is
delivered at 10:00 on Wednesday 29 December 2027: 25 to 28 December are not
days on which the courts are open. -/
example : deemedDelivery ew .intentionPara27 ⟨Instant.at (ymd 2027 12 24) 17 0⟩
    = some (Instant.at (ymd 2027 12 29) 10 0) := by decide

/-- A para 29 notice of appointment filed at 17:00 on Thursday 25 March 2027
is delivered at 10:00 on Tuesday 30 March 2027, after Good Friday, the
weekend and Easter Monday. -/
example : deemedDelivery ew .companyPara29 ⟨Instant.at (ymd 2027 3 25) 17 0⟩
    = some (Instant.at (ymd 2027 3 30) 10 0) := by decide

/-- A notice filed at 08:30 on a business day is delivered at 10:00 that
day. -/
example : deemedDelivery ew .companyPara29 ⟨Instant.at (ymd 2027 3 30) 8 30⟩
    = some (Instant.at (ymd 2027 3 30) 10 0) := by decide

/-- A qualifying floating charge holder's notice is delivered at its recorded
time, but under para 8 an out-of-hours filing must use rr 3.20–3.22. -/
example : deemedDelivery ew .qfchPara18 ⟨Instant.at (ymd 2027 3 25) 17 0⟩
    = some (Instant.at (ymd 2027 3 25) 17 0) := by decide
example : qfchRoute ew (Instant.at (ymd 2027 3 25) 17 0) = .rules3_20to3_22 := by decide

end TemporaryExamples

end PDTemporaryInsolvency
end CPR
