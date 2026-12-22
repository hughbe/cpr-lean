import CPR.Part02.Time

/-!
# CPR Part 52, Section IV: additional rules (rr 52.12–52.22)

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/52>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part52>,
page "Updated: Sunday, 1 October 2023". The rule-status table for the whole
Part is in `CPR/Part52/Main.lean`; this file type-checks on its own and
shares no definitions with it (names are kept distinct so the files can be
imported together).

Covered here: the appellant's notice and its time limit (r 52.12), the
respondent's notice (r 52.13), transcripts at public expense (r 52.14),
variation of time (rr 52.15, 52.15A), stay (r 52.16), amendment (r 52.17),
striking out and setting aside permission (r 52.18), costs-limiting orders
(rr 52.19, 52.19A), the appeal court's powers (r 52.20), the hearing of
appeals (r 52.21) and non-disclosure of Part 36 offers (r 52.22).
-/

namespace CPR
namespace Part52

open Date Part02

/-! ## Deadlines and the court-office-closed rule -/

/-- The last day of a period of `n` days after `e` (r 2.8). For periods of
more than 5 days (all of Part 52's own periods) this is `e + n`; a period
of 5 days or less (possible only by a lower-court direction) uses the r 2.8(4)
count of `Part02.lastDayWithin`, falling back to `e + n` only if that search
runs out of fuel, which never happens for real dates. -/
def lastDayAfter (cal : Calendar) (n : Nat) (e : Date) : Date :=
  if 5 < n then e + n else (lastDayWithin cal n e).getD (e + n)

theorem lastDayAfter_long (cal : Calendar) {n : Nat} (h : 5 < n) (e : Date) :
    lastDayAfter cal n e = e + n := by
  simp [lastDayAfter, h]

/-- For periods over 5 days, being "within `n` days after `e`" is being
on or after `e` and on or before `lastDayAfter`. -/
theorem withinDaysAfter_iff_lastDay (cal : Calendar) {n : Nat} (h : 5 < n) (e d : Date) :
    withinDaysAfter cal n e d ↔ e.num ≤ d.num ∧ d.num ≤ (lastDayAfter cal n e).num := by
  rw [withinDaysAfter_long cal h, lastDayAfter_long cal h]; simp

/-! ## r 52.12: appellant's notice -/

/-- The facts that fix whether an appellant's notice was filed in time. -/
structure AppellantsNotice where
  /-- The date of the decision of the lower court (r 52.12(2)(b)). -/
  decisionDate : Date
  /-- r 52.12(2)(a): a period directed by the lower court at the decision
  hearing (or an adjournment of it), longer or shorter than 21 days.

  Modelling choice: a directed period is a number of days after the
  decision date (a direction fixing a calendar date can be expressed so). -/
  lowerCourtPeriod : Option Nat
  /-- r 52.12(2)(b): a specific period fixed by rr 52.8–52.11 or Practice
  Direction 52D, displacing the 21 days where the lower court has given no
  direction. -/
  specialPeriod : Option Nat
  /-- An extension of time by the appeal court (r 52.15(1), r 3.1(2)(a)),
  as the new last day. -/
  appealCourtExtension : Option Date
  /-- An extension agreed between the parties: of no effect (r 52.15(2)). -/
  agreedExtension : Option Date
  /-- The date of filing at the appeal court. -/
  filed : Date
  /-- The appellant seeks permission from the appeal court. -/
  seeksPermissionFromAppealCourt : Bool
  /-- The notice requests permission (r 52.12(1)). -/
  requestsPermission : Bool
  deriving Repr

namespace AppellantsNotice

/-- r 52.12(2): the filing period in days. -/
def period (a : AppellantsNotice) : Nat :=
  match a.lowerCourtPeriod with
  | some n => n
  | none => a.specialPeriod.getD 21

/-- The last day for filing, before any r 2.8(5) or extension. -/
def lastDay (cal : Calendar) (a : AppellantsNotice) : Date :=
  lastDayAfter cal a.period a.decisionDate

/-- r 52.12(2) with r 2.8(5) (the notice is filed at the appeal court office,
so if the last day is one on which the office is closed, filing on the next
open day is in time) and any extension by the appeal court (r 52.15(1)).
The parties' agreement plays no part (r 52.15(2)).

Modelling choice: an extension is a calendar date fixed by the appeal
court, and r 2.8(5) is not applied to it. The r 62.10A(3) exception
(certain arbitration appeals) is out of scope. -/
abbrev inTime (cal : Calendar) (isOpen : Date → Bool) (a : AppellantsNotice) : Prop :=
  inTimeAtCourtOffice isOpen (a.lastDay cal) a.filed
    ∨ a.appealCourtExtension.any (fun x => a.filed.num ≤ x.num) = true

/-- r 52.12(1): where the appellant seeks permission from the appeal court,
the notice must request it. -/
abbrev requestsPermissionIfNeeded (a : AppellantsNotice) : Prop :=
  a.seeksPermissionFromAppealCourt = true → a.requestsPermission = true

/-- A lower-court direction prevails over both the 21 days and any special
period. -/
theorem period_direction (a : AppellantsNotice) (n : Nat) (h : a.lowerCourtPeriod = some n) :
    a.period = n := by simp [period, h]

/-- With no direction and no special provision, the period is 21 days. -/
theorem period_default (a : AppellantsNotice) (h : a.lowerCourtPeriod = none)
    (h' : a.specialPeriod = none) : a.period = 21 := by simp [period, h, h']

/-- With no direction or special period, the last day is 21 days after the
decision. -/
theorem lastDay_default (cal : Calendar) (a : AppellantsNotice) (h : a.lowerCourtPeriod = none)
    (h' : a.specialPeriod = none) : a.lastDay cal = a.decisionDate + 21 := by
  simp [lastDay, period_default a h h', lastDayAfter_long cal (by decide : 5 < 21)]

/-- The parties' agreement to extend never affects whether the notice is in
time (r 52.15(2)). -/
theorem agreement_irrelevant (cal : Calendar) (isOpen : Date → Bool) (a : AppellantsNotice)
    (x : Option Date) :
    inTime cal isOpen { a with agreedExtension := x } ↔ inTime cal isOpen a := Iff.rfl

/-- Filing on or before the 21st day after the decision is always in time
(absent a lower-court direction or special period). -/
theorem in_time_within_21 (cal : Calendar) (isOpen : Date → Bool) (a : AppellantsNotice)
    (h : a.lowerCourtPeriod = none) (h' : a.specialPeriod = none)
    (hf : a.filed.num ≤ a.decisionDate.num + 21) : inTime cal isOpen a := by
  left; left
  rw [lastDay_default cal a h h']; simpa using hf

/-- Where the period is the default one, being "within 21 days after the
decision" (`Part02.withinDaysAfter`) is in time. -/
theorem withinDaysAfter_in_time (cal : Calendar) (isOpen : Date → Bool) (a : AppellantsNotice)
    (h : a.lowerCourtPeriod = none) (h' : a.specialPeriod = none)
    (hw : withinDaysAfter cal 21 a.decisionDate a.filed) : inTime cal isOpen a :=
  in_time_within_21 cal isOpen a h h' ((withinDaysAfter_long cal (by decide) _ _).mp hw).2

/-- **An appellant's notice filed later than 21 days after the decision is out
of time** where the lower court gave no direction, no special period applies,
the appeal court has granted no extension, and the court office was open on
the 21st day (so r 2.8(5) does not help). In particular a notice filed on the
22nd day is out of time. -/
theorem late_after_21 (cal : Calendar) (isOpen : Date → Bool) (a : AppellantsNotice)
    (h : a.lowerCourtPeriod = none) (h' : a.specialPeriod = none)
    (he : a.appealCourtExtension = none)
    (hopen : isOpen (a.decisionDate + 21) = true)
    (hf : a.decisionDate.num + 21 < a.filed.num) : ¬ inTime cal isOpen a := by
  rw [inTime, lastDay_default cal a h h', he]
  rintro (h1 | h1)
  · rcases h1 with h1 | ⟨h1, -⟩
    · simp at h1; omega
    · simp_all
  · simp at h1

theorem late_on_day_22 (cal : Calendar) (isOpen : Date → Bool) (a : AppellantsNotice)
    (h : a.lowerCourtPeriod = none) (h' : a.specialPeriod = none)
    (he : a.appealCourtExtension = none)
    (hopen : isOpen (a.decisionDate + 21) = true)
    (hf : a.filed.num = a.decisionDate.num + 22) : ¬ inTime cal isOpen a :=
  late_after_21 cal isOpen a h h' he hopen (by omega)

/-- An extension by the appeal court cures lateness. -/
theorem extension_cures (cal : Calendar) (isOpen : Date → Bool) (a : AppellantsNotice) (x : Date)
    (he : a.appealCourtExtension = some x) (hf : a.filed.num ≤ x.num) : inTime cal isOpen a := by
  right; simp [he, hf]

end AppellantsNotice

/-- A court office open on the business days of England and Wales.

Modelling choice: for the examples, the appeal court office is taken to be
open exactly on r 6.2 business days (not on weekends, bank holidays,
Good Friday or Christmas Day). The theorems take the office's opening days
as a parameter. -/
def ewOfficeOpen (d : Date) : Bool := Calendar.englandWales.isBusinessDay d

/-- For a decision on Friday 1 March 2024 with no direction, the last day is
Friday 22 March 2024, and filing on Saturday 23 March or on Monday 25 March
is late (the office was open on the last day, so r 2.8(5) gives no extra
time). -/
def exampleNotice (filed : Date) : AppellantsNotice :=
  { decisionDate := Date.ofYMD 2024 3 1, lowerCourtPeriod := none, specialPeriod := none,
    appealCourtExtension := none, agreedExtension := none, filed := filed,
    seeksPermissionFromAppealCourt := true, requestsPermission := true }

example : (exampleNotice (Date.ofYMD 2024 3 22)).lastDay Calendar.englandWales
    = Date.ofYMD 2024 3 22 := by decide
example : (exampleNotice (Date.ofYMD 2024 3 22)).inTime Calendar.englandWales ewOfficeOpen := by
  decide
example : ¬ (exampleNotice (Date.ofYMD 2024 3 23)).inTime Calendar.englandWales ewOfficeOpen := by
  decide
example : ¬ (exampleNotice (Date.ofYMD 2024 3 25)).inTime Calendar.englandWales ewOfficeOpen := by
  decide
/-- The parties' agreement to a later date does not help (r 52.15(2)). -/
example : ¬ ({ exampleNotice (Date.ofYMD 2024 3 25) with
    agreedExtension := some (Date.ofYMD 2024 4 5) }).inTime Calendar.englandWales ewOfficeOpen := by
  decide
/-- But an extension by the appeal court does. -/
example : ({ exampleNotice (Date.ofYMD 2024 3 25) with
    appealCourtExtension := some (Date.ofYMD 2024 4 5) }).inTime Calendar.englandWales
      ewOfficeOpen := by
  decide

/-- For a decision on Monday 11 March 2024, day 21 is Easter Monday,
1 April 2024, a bank holiday when the court office is closed, so by r 2.8(5)
a notice filed on Tuesday 2 April (day 22) is in time; one filed on
Wednesday 3 April is not. This is why `late_on_day_22` needs the office to
be open on day 21. -/
def easterNotice (filed : Date) : AppellantsNotice :=
  { exampleNotice filed with decisionDate := Date.ofYMD 2024 3 11 }

example : (easterNotice (Date.ofYMD 2024 4 2)).inTime Calendar.englandWales ewOfficeOpen := by
  decide
example : ¬ (easterNotice (Date.ofYMD 2024 4 3)).inTime Calendar.englandWales ewOfficeOpen := by
  decide

/-- A lower-court direction of 42 days (decision 1 March 2024) makes
12 April 2024 the last day. -/
example : ({ exampleNotice (Date.ofYMD 2024 4 12) with lowerCourtPeriod := some 42 }).inTime
    Calendar.englandWales ewOfficeOpen := by decide
example : ¬ ({ exampleNotice (Date.ofYMD 2024 4 15) with lowerCourtPeriod := some 42 }).inTime
    Calendar.englandWales ewOfficeOpen := by decide

/-- r 52.12(3)–(4): service of the sealed appellant's notice on a respondent. -/
structure AppellantsNoticeService where
  sealed : Date
  served : Date
  /-- Served as soon as practicable (r 52.12(3)(a)); a finding of fact. -/
  asSoonAsPracticable : Bool
  /-- The notice is served by the appellant (and not by the court). The
  14-day limit in r 52.12(3)(b) applies only "where it is served by the
  appellant". -/
  servedByAppellant : Bool
  /-- The appeal court ordered otherwise (r 52.12(3)). -/
  appealCourtOrderedOtherwise : Bool
  /-- r 52.12(4): appeal against refusal of an interim injunction under s 41
  Policing and Crime Act 2009 (no service required). -/
  policingAndCrimeS41 : Bool
  deriving Repr

/-- r 52.12(3): the sealed copy must be served (a) as soon as practicable
and (b) in any event, where it is served by the appellant, not later than
14 days after it is sealed. Where the court serves, only (a) applies. -/
abbrev AppellantsNoticeService.complies (cal : Calendar) (s : AppellantsNoticeService) : Prop :=
  s.policingAndCrimeS41 = true ∨ s.appealCourtOrderedOtherwise = true
    ∨ (s.asSoonAsPracticable = true
        ∧ (s.servedByAppellant = true → withinDaysAfter cal 14 s.sealed s.served))

/-- Service by the appellant more than 14 days after sealing is
non-compliant unless the appeal court ordered otherwise or r 52.12(4)
applies. -/
theorem service_late (cal : Calendar) (s : AppellantsNoticeService)
    (h1 : s.policingAndCrimeS41 = false) (h2 : s.appealCourtOrderedOtherwise = false)
    (ha : s.servedByAppellant = true)
    (h : s.sealed.num + 14 < s.served.num) : ¬ s.complies cal := by
  rintro (h' | h' | ⟨-, hw⟩)
  · simp_all
  · simp_all
  · have hw := hw ha
    rw [withinDaysAfter_long cal (by decide)] at hw; omega

/-- The 14-day limit does not bind where the court, not the appellant,
serves the notice: service as soon as practicable is then enough. -/
theorem service_by_court (cal : Calendar) (s : AppellantsNoticeService)
    (ha : s.servedByAppellant = false) (hp : s.asSoonAsPracticable = true) : s.complies cal :=
  Or.inr (Or.inr ⟨hp, fun h => by simp_all⟩)

/-! ## r 52.13: respondent's notice -/

/-- r 52.13(2): a respondent *must* file a notice if seeking permission from
the appeal court or wishing the decision to be upheld for different or
additional reasons; otherwise filing is optional (r 52.13(1)). -/
def respondentMustFile (seekingPermission upholdForOtherReasons : Bool) : Bool :=
  seekingPermission || upholdForOtherReasons

/-- r 52.13(5): the state of the appeal fixing the date from which time runs. -/
inductive PermissionPosition
  /-- (5)(a)(i): permission was given by the lower court. -/
  | grantedByLowerCourt
  /-- (5)(a)(ii): permission is not required. -/
  | notRequired
  /-- (5)(b): the appeal court has given the appellant permission. -/
  | grantedByAppealCourt
  /-- (5)(c): permission and the appeal are to be heard together. -/
  | heardTogether
  /-- None of these yet (a permission application is pending): no time
  limit is running. -/
  | pending
  deriving DecidableEq, Repr

structure RespondentsNotice where
  position : PermissionPosition
  /-- Date the respondent is served with the appellant's notice. -/
  appellantsNoticeServed : Date
  /-- Date the respondent is served with the notification under (5)(b) or (c). -/
  notificationServed : Date
  /-- r 52.13(4)(a): a period directed by the lower court.

  Modelling choice: the directed period is counted from the r 52.13(5)
  date, like the default 14 days (the rule does not say). -/
  lowerCourtPeriod : Option Nat
  filed : Date
  deriving Repr

namespace RespondentsNotice

/-- r 52.13(5): the date from which time runs. -/
def triggerDate (r : RespondentsNotice) : Option Date :=
  match r.position with
  | .grantedByLowerCourt | .notRequired => some r.appellantsNoticeServed
  | .grantedByAppealCourt | .heardTogether => some r.notificationServed
  | .pending => none

def period (r : RespondentsNotice) : Nat := r.lowerCourtPeriod.getD 14

/-- r 52.13(4): the last day for filing, if time is running. -/
def lastDay (cal : Calendar) (r : RespondentsNotice) : Option Date :=
  r.triggerDate.map (lastDayAfter cal r.period)

/-- r 52.13(4) with r 2.8(5).

Modelling choice: the limit is an end point only; a respondent's notice
filed before the r 52.13(5) date (or while no limit is running) is not
late. -/
abbrev inTime (cal : Calendar) (isOpen : Date → Bool) (r : RespondentsNotice) : Prop :=
  (r.lastDay cal).all (fun dl => decide (inTimeAtCourtOffice isOpen dl r.filed)) = true

/-- Where the lower court gave permission and gave no direction, the last
day is 14 days after service of the appellant's notice. -/
theorem lastDay_lower_permission (cal : Calendar) (r : RespondentsNotice)
    (h : r.position = .grantedByLowerCourt) (h' : r.lowerCourtPeriod = none) :
    r.lastDay cal = some (r.appellantsNoticeServed + 14) := by
  simp [lastDay, triggerDate, h, period, h', lastDayAfter_long cal (by decide : 5 < 14)]

/-- Where the appeal court gives permission, time runs from notification of
that, not from service of the appellant's notice. -/
theorem lastDay_appeal_court_permission (cal : Calendar) (r : RespondentsNotice)
    (h : r.position = .grantedByAppealCourt) (h' : r.lowerCourtPeriod = none) :
    r.lastDay cal = some (r.notificationServed + 14) := by
  simp [lastDay, triggerDate, h, period, h', lastDayAfter_long cal (by decide : 5 < 14)]

end RespondentsNotice

/-- Where the lower court gave permission and the appellant's notice is
served on Monday 8 April 2024, the respondent's notice is due by Monday
22 April 2024. -/
def exampleRN (filed : Date) : RespondentsNotice :=
  { position := .grantedByLowerCourt, appellantsNoticeServed := Date.ofYMD 2024 4 8,
    notificationServed := Date.ofYMD 2024 4 8, lowerCourtPeriod := none, filed := filed }

example : (exampleRN (Date.ofYMD 2024 4 22)).inTime Calendar.englandWales ewOfficeOpen := by decide
example : ¬ (exampleRN (Date.ofYMD 2024 4 23)).inTime Calendar.englandWales ewOfficeOpen := by
  decide
/-- Where the appeal court later gives permission (notified Friday 3 May
2024), time runs to Friday 17 May 2024. -/
def exampleRN2 : RespondentsNotice :=
  { exampleRN (Date.ofYMD 2024 5 17) with
    position := .grantedByAppealCourt
    notificationServed := Date.ofYMD 2024 5 3 }

example : exampleRN2.inTime Calendar.englandWales ewOfficeOpen := by decide
example : ¬ ({ exampleRN2 with filed := Date.ofYMD 2024 5 20 }).inTime Calendar.englandWales
    ewOfficeOpen := by decide

/-- r 52.13(6)–(7): service of the respondent's notice on the appellant and
any other respondent. -/
structure RespondentsNoticeService where
  filed : Date
  served : Date
  asSoonAsPracticable : Bool
  appealCourtOrderedOtherwise : Bool
  /-- r 52.13(7): r 52.12(4) applies, so r 52.13 does not. -/
  policingAndCrimeS41 : Bool
  deriving Repr

/-- r 52.13(6): as soon as practicable and in any event not later than 7
days after filing. -/
abbrev RespondentsNoticeService.complies (cal : Calendar) (s : RespondentsNoticeService) : Prop :=
  s.policingAndCrimeS41 = true ∨ s.appealCourtOrderedOtherwise = true
    ∨ (s.asSoonAsPracticable = true ∧ withinDaysAfter cal 7 s.filed s.served)

theorem respondents_service_iff (cal : Calendar) (s : RespondentsNoticeService)
    (h1 : s.policingAndCrimeS41 = false) (h2 : s.appealCourtOrderedOtherwise = false) :
    s.complies cal ↔ s.asSoonAsPracticable = true ∧ s.filed.num ≤ s.served.num
      ∧ s.served.num ≤ s.filed.num + 7 := by
  simp only [RespondentsNoticeService.complies, h1, h2, withinDaysAfter_long cal (by decide : 5 < 7)]
  simp

/-! ## r 52.14: transcripts at public expense -/

structure TranscriptRequest where
  /-- Made by a party to the proceedings. -/
  byParty : Bool
  /-- r 52.14(3): made on the approved form. -/
  onApprovedForm : Bool
  /-- r 52.14(2)(a): the party qualifies for fee remission or is otherwise in
  such poor financial circumstances that the cost would be an excessive
  burden. -/
  financialCondition : Bool
  /-- r 52.14(2)(b): a transcript is necessary in the interests of justice. -/
  necessaryInInterestsOfJustice : Bool
  deriving Repr

/-- r 52.14: when the lower court or appeal court may direct a transcript at
public expense. -/
abbrev TranscriptRequest.mayDirect (t : TranscriptRequest) : Prop :=
  t.byParty = true ∧ t.onApprovedForm = true ∧ t.financialCondition = true
    ∧ t.necessaryInInterestsOfJustice = true

/-! ## rr 52.15, 52.15A: variation of time -/

/-- The court to which an application is made. -/
inductive ApplicationForum
  | lowerCourt
  | appealCourt
  deriving DecidableEq, Repr

/-- r 52.15(1): an application to vary the time for filing an appeal notice
must be made to the appeal court. (A lower-court direction under
r 52.12(2)(a) or r 52.13(4)(a), given at the decision hearing, is not such
an application.) -/
def mayHearTimeVariation : ApplicationForum → Bool
  | .appealCourt => true
  | .lowerCourt => false

/-- r 52.15(2): the parties may not agree to extend any date or time set by
the Rules, Practice Directions 52A–52E or an order of the appeal court or the
lower court. -/
def partiesMayAgreeExtension : Bool := false

/-- r 52.15A: a defendant in contempt proceedings may apply to extend the
r 52.3A(1) time (structural: the power is r 3.1(2)(a)'s).

[QA r52-15a] The rule says "the time set out at rule 52.3A(1)(a) and (b)".
r 52.3A(1)(a) names the court to which the application for permission must
be made and sets no time; the only time is the 28 days in r 52.3A(1)(b). -/
def mayApplyToExtendContemptTime (isDefendant : Bool) : Bool := isDefendant

/-! ## r 52.16: stay -/

/-- r 52.16: an appeal does not operate as a stay of the lower court's order
or decision unless the appeal court or the lower court orders otherwise or
the appeal is from the Immigration and Asylum Chamber of the Upper Tribunal. -/
def operatesAsStay (stayOrdered fromUTIAC : Bool) : Bool := stayOrdered || fromUTIAC

/-- **Bringing an appeal is not by itself a stay.** -/
theorem appeal_not_a_stay : operatesAsStay false false = false := rfl

/-! ## rr 52.17–52.18: amendment; striking out and setting aside permission -/

/-- r 52.17: an appeal notice may be amended only with the appeal court's
permission. -/
def mayAmendAppealNotice (permissionOfAppealCourt : Bool) : Bool := permissionOfAppealCourt

/-- r 52.18(1): the appeal court's powers. -/
inductive ControlPower
  /-- (a) strike out the whole or part of an appeal notice. -/
  | strikeOutAppealNotice
  /-- (b) set aside permission to appeal in whole or in part. -/
  | setAsidePermission
  /-- (c) impose or vary conditions on which an appeal may be brought. -/
  | imposeOrVaryConditions
  deriving DecidableEq, Repr

/-- r 52.18(2): the powers are exercised only where there is a compelling
reason. -/
abbrev mayExerciseControlPower (compellingReason : Bool) : Prop := compellingReason = true

/-- r 52.18(3): a party present at the hearing at which permission was given
may not later apply for an order under (1)(b) or (1)(c). -/
abbrev mayApplyForControlPower (p : ControlPower) (presentWhenPermissionGiven : Bool) : Prop :=
  presentWhenPermissionGiven = true → p = .strikeOutAppealNotice

/-- A respondent who attended the permission hearing cannot later apply to
have permission set aside. -/
theorem present_cannot_set_aside : ¬ mayApplyForControlPower .setAsidePermission true := by
  decide

/-! ## rr 52.19, 52.19A: orders limiting recoverable costs -/

/-- r 52.19: the case for an order limiting the recoverable costs of an appeal. -/
structure CostsLimitCase where
  /-- r 52.19(1): costs recovery is normally limited or excluded at first
  instance in these proceedings. -/
  firstInstanceRecoveryLimited : Bool
  /-- r 52.19(2): the court had regard to (a) the means of both parties,
  (b) all the circumstances, and (c) the need to facilitate access to
  justice. -/
  regardToMeans : Bool
  regardToCircumstances : Bool
  regardToAccessToJustice : Bool
  /-- r 52.19(3): the appeal raises an issue of principle or practice on
  which substantial sums may turn (an order "may not be appropriate":
  a consideration, not a bar). -/
  principleWithSubstantialSums : Bool
  deriving Repr

/-- r 52.19(1): the power exists only where costs recovery is normally
limited or excluded at first instance. -/
abbrev CostsLimitCase.powerExists (c : CostsLimitCase) : Prop :=
  c.firstInstanceRecoveryLimited = true

/-- r 52.19(2): an order properly made has regard to all three matters. -/
abbrev CostsLimitCase.orderProperlyMade (c : CostsLimitCase) : Prop :=
  c.powerExists ∧ c.regardToMeans = true ∧ c.regardToCircumstances = true
    ∧ c.regardToAccessToJustice = true

/-- r 52.19(4): determined without a hearing unless the court orders
otherwise. -/
def costsLimitHearing (courtOrdersHearing : Bool) : Bool := courtOrdersHearing

/-- r 52.19A: an appeal in an Aarhus Convention claim to which rr 46.26–46.28
apply.

[QA part52-contents] The contents table of Part 52 has no entry for
r 52.19A on either site. -/
structure AarhusAppeal where
  /-- (2)(a): the costs would be prohibitively expensive for a party who was
  a claimant (having regard, by (3), to financial support provided or likely
  to be provided). -/
  prohibitivelyExpensiveForClaimant : Bool
  /-- The court made an order limiting recoverable costs to the extent
  necessary. -/
  limitingOrderMade : Bool
  deriving Repr

/-- r 52.19A(2)(b): the court *must* make a limiting order if the costs would
be prohibitively expensive. -/
abbrev AarhusAppeal.complies (a : AarhusAppeal) : Prop :=
  a.prohibitivelyExpensiveForClaimant = true → a.limitingOrderMade = true

/-! ## r 52.20: the appeal court's powers -/

/-- The appeal courts of Part 52 (r 52.1(1)(a)–(c)). -/
inductive AppealCourt
  | countyCourt
  | highCourt
  | courtOfAppeal
  deriving DecidableEq, Repr

/-- r 52.20(2)–(3): the listed powers (r 52.20(1), all the powers of the
lower court, is structural). -/
inductive AppealPower
  | affirmSetAsideOrVary   -- (2)(a)
  | referToLowerCourt      -- (2)(b)
  | newTrialOrHearing      -- (2)(c)
  | orderInterest          -- (2)(d)
  | costsOrder             -- (2)(e)
  | juryDamagesOrder       -- (3)(a)
  | varyJuryAward          -- (3)(b)
  deriving DecidableEq, Repr

/-- r 52.20(3): the jury powers belong to the Court of Appeal, in an appeal
from a claim tried with a jury, as an alternative to a new trial. -/
def AppealPower.available (c : AppealCourt) (juryTrial : Bool) : AppealPower → Bool
  | .juryDamagesOrder | .varyJuryAward => c == .courtOfAppeal && juryTrial
  | _ => true

theorem jury_powers_only_CA (c : AppealCourt) (j : Bool) (p : AppealPower)
    (hp : p = .juryDamagesOrder ∨ p = .varyJuryAward) (h : p.available c j = true) :
    c = .courtOfAppeal := by
  rcases hp with rfl | rfl <;> simp_all [AppealPower.available]

/-- r 52.20(5): the disposals that can attract a TWM finding. -/
inductive TWMDisposal
  | refusePermission
  | strikeOutAppellantsNotice
  | dismissAppeal
  | other
  deriving DecidableEq, Repr

structure TWMOrder where
  disposal : TWMDisposal
  /-- The court considers the application, notice or appeal totally without
  merit. -/
  consideredTWM : Bool
  /-- (6)(a) the order records the fact. -/
  recordsTWM : Bool
  /-- (6)(b) the court at the same time considered a civil restraint order. -/
  consideredCRO : Bool
  deriving Repr

/-- r 52.20(5)–(6). -/
def TWMOrder.complies (o : TWMOrder) : Bool :=
  !(o.disposal != .other && o.consideredTWM) || (o.recordsTWM && o.consideredCRO)

theorem twm_dismissal_duties (o : TWMOrder) (hd : o.disposal = .dismissAppeal)
    (ht : o.consideredTWM = true) (h : o.complies = true) :
    o.recordsTWM = true ∧ o.consideredCRO = true := by
  simpa [TWMOrder.complies, hd, ht] using h

/-! ## r 52.21: hearing of appeals -/

/-- r 52.21(1): the nature of the hearing. -/
inductive HearingMode
  | review
  | rehearing
  /-- (1)(a): a practice direction makes different provision for the
  category of appeal. -/
  | asPracticeDirectionProvides
  deriving DecidableEq, Repr

/-- r 52.21(1): every appeal is a review unless (a) a PD provides otherwise
or (b) the court considers a re-hearing in the interests of justice. -/
def hearingMode (pdDifferent rehearingInInterestsOfJustice : Bool) : HearingMode :=
  if pdDifferent then .asPracticeDirectionProvides
  else if rehearingInInterestsOfJustice then .rehearing
  else .review

theorem review_by_default : hearingMode false false = .review := rfl

/-- r 52.21(2): unless it orders otherwise, the appeal court will not receive
oral evidence or evidence not before the lower court. -/
def mayReceiveEvidence (oral notBeforeLowerCourt courtOrdered : Bool) : Bool :=
  courtOrdered || (!oral && !notBeforeLowerCourt)

theorem no_fresh_evidence_without_order : mayReceiveEvidence false true false = false := rfl

/-- The appeal court's assessment of the lower court's decision. -/
structure LowerDecisionAssessment where
  /-- r 52.21(3)(a): the decision was wrong. -/
  wrong : Bool
  /-- There was a serious procedural or other irregularity in the
  proceedings in the lower court. -/
  seriousIrregularity : Bool
  /-- r 52.21(3)(b): the decision was unjust because of that irregularity. -/
  unjustBecauseOfIrregularity : Bool
  deriving Repr

/-- r 52.21(3): the grounds on which an appeal is allowed. -/
abbrev LowerDecisionAssessment.groundMade (a : LowerDecisionAssessment) : Prop :=
  a.wrong = true ∨ (a.seriousIrregularity = true ∧ a.unjustBecauseOfIrregularity = true)

inductive AppealOutcome
  | allowed
  | dismissed
  deriving DecidableEq, Repr

/-- r 52.21(3): "will allow" where a ground is made out.

Modelling choice: r 52.21(3) is read as exhaustive as well as mandatory:
the appeal court allows the appeal if, *and only if*, the decision was wrong
or unjust because of a serious procedural or other irregularity. (The rule
says "will allow where" and does not say "only where"; the two grounds are
taken to be the only ones because r 52.21(1) limits the appeal to a review
of the decision.) -/
def outcome (a : LowerDecisionAssessment) : AppealOutcome :=
  if a.wrong || (a.seriousIrregularity && a.unjustBecauseOfIrregularity) then .allowed
  else .dismissed

theorem allowed_iff (a : LowerDecisionAssessment) : outcome a = .allowed ↔ a.groundMade := by
  unfold outcome LowerDecisionAssessment.groundMade
  cases a.wrong <;> cases a.seriousIrregularity <;> cases a.unjustBecauseOfIrregularity <;> decide

/-- **An appeal is allowed only on one of the two r 52.21(3) grounds.** -/
theorem allowed_only_on_ground (a : LowerDecisionAssessment) (h : outcome a = .allowed) :
    a.wrong = true ∨ (a.seriousIrregularity = true ∧ a.unjustBecauseOfIrregularity = true) :=
  (allowed_iff a).mp h

/-- An irregularity that did not make the decision unjust, in a decision that
was not wrong, never founds a successful appeal. -/
theorem harmless_irregularity (a : LowerDecisionAssessment) (hw : a.wrong = false)
    (hu : a.unjustBecauseOfIrregularity = false) : outcome a = .dismissed := by
  simp [outcome, hw, hu]

/-- Nor does an irregularity that was not serious. -/
theorem minor_irregularity (a : LowerDecisionAssessment) (hw : a.wrong = false)
    (hs : a.seriousIrregularity = false) : outcome a = .dismissed := by
  simp [outcome, hw, hs]

/-- An appeal against a wrong decision is always allowed ("will allow"). -/
theorem wrong_allowed (a : LowerDecisionAssessment) (hw : a.wrong = true) :
    outcome a = .allowed := by simp [outcome, hw]

/-- r 52.21(5): at the hearing a party may rely on a matter not in its
appeal notice only with the court's permission. -/
def mayRelyOn (inAppealNotice courtPermission : Bool) : Bool := inAppealNotice || courtPermission

/-! ## r 52.22: non-disclosure of Part 36 offers and payments -/

structure Part36Disclosure where
  /-- Disclosure is to a judge of the appeal court who is to hear or
  determine an application for permission to appeal or the appeal. -/
  toHearingJudge : Bool
  appealCourtOrderedOtherwise : Bool
  /-- All questions other than costs have been determined. -/
  nonCostsQuestionsDetermined : Bool
  /-- r 52.22(2): the offer or payment is relevant to the substance of the
  appeal. -/
  relevantToSubstance : Bool
  /-- r 52.22(3): disclosure is properly relevant to an application in the
  appeal proceedings. -/
  properlyRelevantToApplication : Bool
  deriving Repr

/-- r 52.22(1)–(3): the fact of a Part 36 offer or payment into court must
not be disclosed. -/
def Part36Disclosure.prohibited (d : Part36Disclosure) : Bool :=
  d.toHearingJudge && !d.appealCourtOrderedOtherwise && !d.nonCostsQuestionsDetermined
    && !d.relevantToSubstance && !d.properlyRelevantToApplication

/-- Once everything but costs is decided, the offer may be disclosed. -/
theorem disclose_for_costs (d : Part36Disclosure) (h : d.nonCostsQuestionsDetermined = true) :
    d.prohibited = false := by simp [Part36Disclosure.prohibited, h]

end Part52
end CPR
