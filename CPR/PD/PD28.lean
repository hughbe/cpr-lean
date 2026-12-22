import CPR.Part28.Main

/-!
# Practice Direction 28: The Fast Track and the Intermediate Track

Supplements CPR Part 28.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part28/pd_part28>,
page "Updated: Thursday, 28 March 2024", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, Part 28 up to date to
17 Dec 2026).

| Para     | Subject                                                     | Status |
|----------|-------------------------------------------------------------|--------|
| 1        | Scope of the two Sections                                   | formalised (linked to r 28.1) |
| 2.1–2.7  | Case management stages; 3 days' notice of a directions hearing | formalised (2.2–2.4, 2.6–2.7 structural) |
| 3.1–3.11 | Directions on allocation; agreed directions; 30 weeks       | formalised (3.2–3.3, 3.7–3.8 structural) |
| 4.1–4.5  | Variation of directions; 14 days; appeal or reconsideration | formalised |
| 5.1–5.4  | Failure to comply with directions                           | formalised (5.2–5.3 structural) |
| 6.1–6.5  | Pre-trial check lists                                       | formalised (linked to r 28.4) |
| 7.1–7.3  | Directions on listing                                       | formalised (linked to r 28.5(2)) |
| 8.1–8.4  | The trial                                                   | structural |
| 9.1–9.6  | Fast track directions; typical timetable                    | formalised (9.4 structural) |
| 10.1–10.4| Fast track trial: 30 weeks, 3-week period, next court day, summary assessment | formalised |

Counts: 9 formalised, 0 partial, 1 structural, 0 omitted.

The 30-week standard period (paras 3.11, 10.1) and the typical timetable
(para 9.5) are also modelled in `CPR/Part28/Main.lean` (`withinStandardPeriod`,
`typical`, `weeksAfter`); this file reuses those definitions.

## Source check

The rules cited in the practice direction (rr 2.11, 3.8, 28.2, 28.4, 28.5,
28.7, 28.15, 31.5, 31.10(8), 31.13, 32.1, 32.5(2), 35.6, 35.12, 35.15, Part 45
Sections VI, VIII and IX, PD 44 para 9.2) are read from legislation.gov.uk and,
for PD 44, from its justice.gov.uk page. Points in the text:

* [QA pd28-para3-1] Para 3.1 refers to "the matters which are to be dealt
  with by directions under Rule 28.7 and Rule 28.15". r 28.15 is the
  intermediate track costs rule; the intermediate track directions are in
  r 28.14.
* [QA pd28-para7-1] Para 7.1(a), in Section I (which applies to both
  tracks), requires the case to be listed "on the footing that the hearing
  will end on the same calendar day as that on which it commenced". An
  intermediate track trial may last up to 3 days (r 26.9(7)(c)(i),
  r 28.14(2)(b)), so a claim with a proper 3-day estimate cannot be listed
  as para 7.1(a) requires (`intermediate_three_day_trial`).
* [QA pd28-para7-1-b] Para 7.1(b) requires notice of hearing "at least
  3 weeks before the hearing unless they agree to accept shorter notice or
  the court authorises shorter service under rule 28.5(2)". r 28.5(2)
  requires at least 3 weeks' notice of the date of the trial "unless, in
  exceptional circumstances, the court directs that shorter notice be
  given". The rule has no exception for agreement between the parties, and
  para 7.1(b) does not repeat "in exceptional circumstances"
  (`listingNoticeOk`, `agreed_short_notice_outside_r28_5`).
* [QA pd28-para10-4] Para 10.4 reads "Save where costs are fixed under
  Sections VI, Section VIII and Section IX of Part 45". The word "Section"
  is repeated after the plural "Sections" (`summaryAssessmentApplies`).
* [QA pd28-para3-9] Para 3.9(b), in Section I, gives the general approach as
  "to direct disclosure between the parties in accordance with rule 31.5",
  and para 4.5(1) lists "rule 31.5, 31.10(8) or 31.13 (agreements about
  disclosure)" among the rules under which a written agreement need not be
  filed. r 31.5(1) was omitted on 6 April 2024 (S.I. 2024/106 r 8(a)).
  r 31.5(2)–(9) apply only to intermediate and multi-track claims that
  include no claim for personal injuries, and the only agreement they
  mention is the proposals that the court may approve under r 31.5(6). For
  a fast track claim r 31.5 provides nothing (`GeneralApproach`,
  `AgreementBasis`).

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)). The
3 days of paras 2.5, 4.3(4)(b) and 6.3(1) are periods of 5 days or less, so
Saturdays, Sundays, bank holidays, Christmas Day and Good Friday do not count
(r 2.8(4)). The 14 days of para 4.2(2) and the 7 days of para 6.5(1) are
longer periods, in which every day counts. Periods in weeks are counted as 7
calendar days each.
-/

namespace CPR
namespace PD28

open Date Part02 Calendar Part28

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- The weekdays named in the dated examples below. -/
example : [ymd 2027 6 7, ymd 2027 6 1, ymd 2027 6 2, ymd 2027 5 26, ymd 2027 5 31,
    ymd 2027 6 4, ymd 2027 5 28, ymd 2027 1 4, ymd 2027 1 18, ymd 2027 1 19, ymd 2027 7 12,
    ymd 2027 7 30, ymd 2027 8 2, ymd 2027 8 3].map Date.weekday
    = [.monday, .tuesday, .wednesday, .wednesday, .monday, .friday, .friday, .monday,
       .monday, .tuesday, .monday, .friday, .monday, .tuesday] := by decide

/-! ## Para 1: the two Sections -/

/-- The two Sections of PD 28. -/
inductive PDSection
  /-- Section I: both tracks. -/
  | general
  /-- Section II: the fast track only. -/
  | fastOnly
  deriving DecidableEq, Repr

/-- Para 1.1: the Sections of PD 28 that apply on each track. -/
def pdSectionsFor : Track → List PDSection
  | .fast => [.general, .fastOnly]
  | .intermediate => [.general]
  | _ => []

/-- PD 28 applies on exactly the tracks Part 28 governs (r 28.1). -/
theorem applies_with_part28 (t : Track) (b : Bool) :
    pdSectionsFor t ≠ [] ↔ sectionsFor t b ≠ [] := by
  cases t <;> cases b <;> simp [pdSectionsFor, sectionsFor]

/-! ## Para 2: case management -/

/-- Para 2.1: the stages at which directions are generally given. -/
inductive DirectionsStage
  /-- (a) allocation, on paper or at a case management conference. -/
  | allocation
  /-- (b) filing of pre-trial check lists. -/
  | checklists
  /-- (c) a pre-trial review. -/
  | pretrialReview
  deriving DecidableEq, Repr

/-- Paras 2.5, 4.3(4)(b) and 6.3(1): at least 3 days' notice of a hearing. -/
abbrev threeDaysNotice (cal : Calendar) (notice hearing : Date) : Prop :=
  atLeastDaysBefore cal 3 hearing notice

/-- The last day for giving 3 days' notice. -/
def lastNoticeDay (cal : Calendar) (hearing : Date) : Option Date := lastDayBefore cal 3 hearing

/-- For a hearing on Monday 7 June 2027 the 3 clear days are Wednesday 2 to
Friday 4 June, so notice must be given by Tuesday 1 June. For a hearing on
Wednesday 2 June 2027 the spring bank holiday (Monday 31 May) and the
weekend do not count, so notice must be given by Wednesday 26 May. -/
example : lastNoticeDay ew (ymd 2027 6 7) = some (ymd 2027 6 1) := by decide
example : lastNoticeDay ew (ymd 2027 6 2) = some (ymd 2027 5 26) := by decide
example : threeDaysNotice ew (ymd 2027 5 26) (ymd 2027 6 2) := by decide
example : ¬ threeDaysNotice ew (ymd 2027 5 27) (ymd 2027 6 2) := by decide

/-! ## Para 3: directions on allocation -/

/-- Para 3.1: the rules setting the matters for directions on each track.

[QA pd28-para3-1] Para 3.1 cites "Rule 28.7 and Rule 28.15"; r 28.15 is
about costs, and the intermediate track directions are in r 28.14. -/
def directionsRule : Track → Option String
  | .fast => some "28.7"
  | .intermediate => some "28.14"
  | _ => none

/-- Para 3.4: a document of further information filed with the directions
questionnaire. The second sentence of para 3.4 (in a noise induced hearing
loss claim a defendant who asks for a preliminary trial on limitation must
file a document identifying the evidence and legal argument relied on) is
not modelled. -/
structure FurtherInformation where
  /-- It states that its contents have been agreed with every other party. -/
  statesAgreed : Bool
  /-- It states that it has been served on every other party, and when. -/
  statesServedAndWhen : Bool
  deriving DecidableEq, Repr

/-- Para 3.4: the court may have regard to the document only if it states
agreement or service and the date of service. -/
def FurtherInformation.mayBeConsidered (f : FurtherInformation) : Bool :=
  f.statesAgreed || f.statesServedAndWhen

/-- Para 3.6(1): agreed directions the court may approve. -/
structure AgreedDirections where
  /-- (a) a timetable by calendar dates. -/
  calendarTimetable : Bool
  /-- (b) a trial date or trial period. -/
  trialDateOrPeriod : Bool
  /-- (c) provision about disclosure of documents. -/
  disclosure : Bool
  /-- (d) provision about factual evidence. -/
  factualEvidence : Bool
  /-- (d) provision about expert evidence (which may be that none is
  needed, para 3.6(2)). -/
  expertEvidence : Bool
  deriving DecidableEq, Repr

def AgreedDirections.complete (d : AgreedDirections) : Bool :=
  d.calendarTimetable && d.trialDateOrPeriod && d.disclosure && d.factualEvidence &&
    d.expertEvidence

/-- Paras 3.5–3.6: the court may approve agreed directions only if they are
filed, complete and considered suitable. -/
abbrev mayApprove (filed suitable : Bool) (d : AgreedDirections) : Prop :=
  filed = true ∧ suitable = true ∧ d.complete = true

/-- Agreed directions without a trial date or period are never approved. -/
theorem no_trial_date_no_approval (f s : Bool) (d : AgreedDirections)
    (h : d.trialDateOrPeriod = false) : ¬ mayApprove f s d := by
  rintro ⟨-, -, hc⟩
  simp [AgreedDirections.complete, h] at hc

/-- Para 3.9: the court's general approach where it knows of no steps beyond
service of the statements of case. -/
structure GeneralApproach where
  /-- (a) further information to clarify either party's case. -/
  furtherInformation : Bool
  /-- (b) disclosure "in accordance with rule 31.5".

  [QA pd28-para3-9] r 31.5(1) was omitted on 6 April 2024; r 31.5(2)–(9)
  do not apply to fast track claims. -/
  disclosure : Bool
  /-- (c) simultaneous exchange of witness statements. -/
  witnessStatements : Bool
  /-- (d) a single joint expert unless there is good reason not to. -/
  singleJointExpert : Bool
  /-- (e)(i) where directions for a single expert are not given, simultaneous
  exchange of experts' reports. -/
  expertExchange : Bool
  /-- (e)(ii) where experts' reports are not agreed, a discussion between the
  experts for the purpose in r 35.12(1) and a report under r 35.12(3). -/
  expertsDiscussion : Bool
  deriving DecidableEq, Repr

/-- Para 3.9(d)–(e): the directions on expert evidence under the general
approach. A single joint expert is directed unless there is good reason not
to; otherwise reports are exchanged simultaneously and, if they are not
agreed, the experts hold a discussion and prepare a report. -/
def generalApproach (singleExpertDirected reportsAgreed : Bool) : GeneralApproach :=
  { furtherInformation := true, disclosure := true, witnessStatements := true,
    singleJointExpert := singleExpertDirected,
    expertExchange := !singleExpertDirected,
    expertsDiscussion := !singleExpertDirected && !reportsAgreed }

/-- Para 3.9(e) applies only where a single joint expert is not directed. -/
theorem single_expert_no_exchange (a : Bool) :
    (generalApproach true a).expertExchange = false ∧
      (generalApproach true a).expertsDiscussion = false := by
  cases a <;> exact ⟨rfl, rfl⟩

/-- Para 3.10: where the court proposes on its own initiative to appoint an
assessor under r 35.15, it must list a directions hearing unless the parties
consented in writing. -/
abbrev assessorHearingRequired (writtenConsent : Bool) : Prop := writtenConsent = false

/-- Para 3.11: the standard period between directions and trial is not more
than 30 weeks (`Part28.withinStandardPeriod`, 210 days). -/
theorem standard_period_days (d : Date) (t : TrialFixing) :
    withinStandardPeriod d t ↔ t.finish.num ≤ d.num + 210 := Iff.rfl

/-! ## Para 4: variation of directions -/

/-- Para 4.2(2): a party who neither appealed nor applied to vary within
14 days of service of the order is assumed to have been content with the
directions. -/
abbrev assumedContent (cal : Calendar) (served : Date) (challenged : Option Date) : Prop :=
  ∀ d, challenged = some d → ¬ withinDaysAfter cal 14 served d

/-- An order served on Monday 4 January 2027: an application on Monday
18 January is within 14 days; one on Tuesday 19 January is not. -/
example : ¬ assumedContent ew (ymd 2027 1 4) (some (ymd 2027 1 18)) := by decide
example : assumedContent ew (ymd 2027 1 4) (some (ymd 2027 1 19)) := by decide

/-- Para 4.3(2)–(3): the route for challenging a direction. -/
inductive Challenge
  | appeal
  | reconsideration
  deriving DecidableEq, Repr

/-- Para 4.3(2)–(3): appeal if the direction was given at a hearing the party
attended, was represented at, or had due notice of; otherwise apply to the
court to reconsider. -/
def challengeRoute (presentRepresentedOrNotified : Bool) : Challenge :=
  if presentRepresentedOrNotified then .appeal else .reconsideration

/-- Para 4.5(1): the agreements the parties need not file. -/
inductive AgreementBasis
  /-- r 2.11: variation by written agreement of a date set by the court. -/
  | r2_11
  /-- r 3.8(4): extension by written agreement within r 3.8(3). -/
  | r3_8_4
  /-- r 31.5, 31.10(8) or 31.13: agreements about disclosure.

  [QA pd28-para3-9] Since 6 April 2024 r 31.5 has not provided for an
  agreement between the parties that takes effect without the court. -/
  | disclosureRule
  /-- Any other agreed change. -/
  | other
  deriving DecidableEq, Repr

/-- Para 4.5(2): for any other agreed change the parties apply for a consent
order, filing a draft and an agreed statement of reasons. -/
def consentOrderNeeded : AgreementBasis → Bool
  | .other => true
  | _ => false

/-! ## Para 5: failure to comply with directions -/

/-- Para 5.4(1): non-compliance leads to postponement of the trial only in
exceptional circumstances. -/
abbrev mayPostponeForNoncompliance (exceptional : Bool) : Prop := exceptional = true

/-- Para 5.4(4): where some issues are ready and others are not. -/
inductive SplitTrialCosts
  /-- No costs allowed for a later trial of the remaining issues. -/
  | noCosts
  /-- Those costs paid by the party in default. -/
  | defaulterPays
  deriving DecidableEq, Repr

/-! ## Para 6: pre-trial check lists -/

/-- Para 6.1(1): the check list form. -/
def checklistForm : String := "N170"

/-- Para 6.1(2): unless it has dispensed with check lists, the court sends
Forms N170 and N171 no later than 2 weeks before the return date. -/
abbrev formsSentInTime (sent returnDate : Date) : Prop := sent.num + 14 ≤ returnDate.num

/-- The typical fast track timetable (para 9.5) sends check lists at 20
weeks and has them filed at 22 weeks, which meets para 6.1(2). -/
theorem typical_forms_in_time (a : Date) :
    formsSentInTime (weeksAfter a typical.checklistsSent) (weeksAfter a typical.checklistsFiled) := by
  simp [formsSentInTime, weeksAfter, typical, HAdd.hAdd, Date.addDays]

/-- Para 6.5: the court's general approach after the check list date. -/
inductive ChecklistOutcome
  /-- 6.5(1), r 28.4(3): where no party filed, an unless order with a 7-day
  period. -/
  | unlessOrder
  /-- 6.5(2), r 28.4(4)(a): where only some parties filed, directions,
  normally fixing or confirming the trial date. -/
  | directions
  /-- Where every party filed, listing under r 28.5. -/
  | listing
  deriving DecidableEq, Repr

/-- Para 6.5: the general approach, from the check lists filed. -/
def checklistOutcome (filed : List Bool) : ChecklistOutcome :=
  if filed.any id = false then .unlessOrder
  else if filed.all id then .listing
  else .directions

/-- Para 6.5(1) is r 28.4(3): an unless order is made only when no party
filed (`ChecklistState.noneFiled`). -/
theorem unless_iff_none_filed (c : ChecklistState) :
    checklistOutcome c.filed = .unlessOrder ↔ c.noneFiled := by
  unfold checklistOutcome ChecklistState.noneFiled
  constructor
  · intro h
    cases h1 : c.filed.any id
    · rfl
    · rw [h1] at h
      by_cases h2 : c.filed.all id = true
      · simp [h2] at h
      · simp [h2] at h
  · intro h; rw [h]; rfl

/-! ## Para 7: directions on listing -/

/-- Para 7.1(a): the trial date is fixed and the case listed on the footing
that the hearing ends on the day it begins. -/
abbrev sameDayListingPossible (estimateDays : Nat) : Prop := estimateDays ≤ 1

/-- [QA pd28-para7-1] Para 7.1(a) is in Section I and so governs the
intermediate track. A 3-day trial estimate is within r 28.14(2)(b), but a
3-day trial cannot be listed to end on the day it begins. -/
theorem intermediate_three_day_trial :
    trialEstimateOk 3 ∧ ¬ sameDayListingPossible 3 := by decide

/-- On the fast track para 7.1(a) can always be met: a claim within the
r 26.9(6) criteria has a trial estimate of no more than one day. -/
theorem fast_same_day (t : Part26.TrialEstimate) (h : t.fastCriteria = true) :
    sameDayListingPossible t.days :=
  ((fastCriteria_iff t).1 h).1

/-- Para 7.1(b): the court serves notice of hearing at least 3 weeks before
the hearing "unless they agree to accept shorter notice or the court
authorises shorter service under rule 28.5(2)". The 3 weeks and the court's
authority are those of r 28.5(2) (`Part28.noticeOk`); the parties' agreement
is a separate exception that para 7.1(b) adds.

[QA pd28-para7-1-b] r 28.5(2) allows shorter notice only where "in
exceptional circumstances, the court directs that shorter notice be given". -/
abbrev listingNoticeOk (notice trial : Date) (partiesAgreeShorter courtAuthorisesShorter : Bool) :
    Prop :=
  partiesAgreeShorter = true ∨ noticeOk notice trial courtAuthorisesShorter

/-- Notice that satisfies r 28.5(2) satisfies para 7.1(b). -/
theorem rule_notice_meets_para7_1 (n t : Date) (c a : Bool) (h : noticeOk n t c) :
    listingNoticeOk n t a c := Or.inr h

/-- [QA pd28-para7-1-b] Notice given 14 days before the trial, which the
parties agree to accept and for which the court has given no direction,
meets para 7.1(b) and does not meet r 28.5(2). -/
theorem agreed_short_notice_outside_r28_5 :
    listingNoticeOk (ymd 2027 6 7) (ymd 2027 6 21) true false ∧
      ¬ noticeOk (ymd 2027 6 7) (ymd 2027 6 21) false := by decide

/-- Para 7.1(c): the notice of hearing form. -/
def hearingNoticeForm : String := "N172"

/-- Para 7.2(2): agreed listing directions. -/
structure ListingDirections where
  evidence : Bool
  trialTimetableAndEstimate : Bool
  trialBundle : Bool
  otherMatters : Bool
  deriving DecidableEq, Repr

def ListingDirections.complete (d : ListingDirections) : Bool :=
  d.evidence && d.trialTimetableAndEstimate && d.trialBundle && d.otherMatters

/-- Para 7.2(4)(b): permission for oral expert evidence only if necessary in
the interests of justice. -/
abbrev mayPermitOralExpert (necessaryInInterestsOfJustice : Bool) : Prop :=
  necessaryInInterestsOfJustice = true

/-! ## Section II, para 9: fast track directions -/

/-- Para 9.2(1): where the court cannot give or approve directions on paper. -/
inductive PaperFailureRoute
  /-- (a) allocate, fix the trial date or period, and list a case management
  hearing. -/
  | allocateAndList
  /-- (b) list an allocation hearing. -/
  | allocationHearing
  deriving DecidableEq, Repr

/-- Para 9.3: disclosure by copies without a list needs either a direction
for a disclosure statement or a record that the parties agreed to do
without one. -/
abbrev copyDisclosureOk (statementDirected agreedWithout : Bool) : Prop :=
  statementDirected = true ∨ agreedWithout = true

/-- Para 9.5: the steps of the typical timetable come in order, each after
the last. -/
theorem typical_in_order :
    typical.disclosure < typical.witnessStatements ∧
      typical.witnessStatements < typical.expertReports ∧
      typical.expertReports < typical.checklistsSent ∧
      typical.checklistsSent < typical.checklistsFiled ∧
      typical.checklistsFiled < typical.hearing := by decide

/-- Allocation on Monday 4 January 2027: disclosure by 1 February, witness
statements by 15 March, experts' reports by 12 April, check lists sent on
24 May and filed by 7 June, hearing on Monday 2 August 2027. -/
example : [typical.disclosure, typical.witnessStatements, typical.expertReports,
    typical.checklistsSent, typical.checklistsFiled, typical.hearing].map (weeksAfter (ymd 2027 1 4))
    = [ymd 2027 2 1, ymd 2027 3 15, ymd 2027 4 12, ymd 2027 5 24, ymd 2027 6 7, ymd 2027 8 2] := by
  decide

/-- Para 9.6: the court may omit steps and direct an earlier trial, and may
dispense with a check list where an application heard before allocation
leaves little preparation. -/
abbrev mayShorten (protocolCompliedOrStepsTaken earlierApplication : Bool) : Prop :=
  protocolCompliedOrStepsTaken = true ∨ earlierApplication = true

/-! ## Section II, para 10: the fast track trial -/

/-- Para 10.1: the trial date, or end of the trial period, is no later than
30 weeks from the directions order (`Part28.withinStandardPeriod`). Para 10.2:
the trial period is no longer than 3 weeks (`Part28.TrialFixing.valid`,
r 28.2(4)(b)(ii)). -/
abbrev fastTrialFixingOk (directionsOrder : Date) (t : TrialFixing) : Prop :=
  withinStandardPeriod directionsOrder t ∧ t.valid

/-- Directions on Monday 4 January 2027: a trial window from Monday 12 to
Friday 30 July 2027 is within paras 10.1–10.2. 30 weeks end on Monday
2 August 2027, so a trial fixed for that day is in time and one fixed for
Tuesday 3 August is not. -/
example : fastTrialFixingOk (ymd 2027 1 4) (.period (ymd 2027 7 12) (ymd 2027 7 30)) := by decide
example : fastTrialFixingOk (ymd 2027 1 4) (.date (ymd 2027 8 2)) := by decide
example : ¬ fastTrialFixingOk (ymd 2027 1 4) (.date (ymd 2027 8 3)) := by decide

/-- Para 10.3: a trial not finished on its listed day normally continues on
the next court day.

Modelling choice: a court day is a business day under the calendar
(no weekend, bank holiday, Christmas Day or Good Friday). -/
def continuationDay (cal : Calendar) (listed : Date) : Option Date :=
  cal.nextBusinessDayAfter listed

/-- A trial listed on Friday 4 June 2027 continues on Monday 7 June; one
listed on Friday 28 May 2027 continues on Tuesday 1 June, after the spring
bank holiday. -/
example : continuationDay ew (ymd 2027 6 4) = some (ymd 2027 6 7) := by decide
example : continuationDay ew (ymd 2027 5 28) = some (ymd 2027 6 1) := by decide

/-- Para 10.4: PD 44 para 9.2 (summary assessment at the end of a fast track
trial) applies "Save where costs are fixed under Sections VI, Section VIII
and Section IX of Part 45".

Modelling choice: the three Sections are read as alternatives, so costs
fixed under any one of them take the case out of PD 44 para 9.2. Section VI
(fast track) and Section VIII (noise induced hearing loss) apply to
different claims, so no claim has costs fixed under all three.

[QA pd28-para10-4] The word "Section" is repeated after "Sections". -/
def summaryAssessmentApplies (fixedUnder : List Nat) : Bool :=
  !(fixedUnder.any (fun s => s == 6 || s == 8 || s == 9))

/-- The Part 45 Sections that limit fast track costs (r 28.8, r 28.11) are all
among those para 10.4 names. -/
theorem fast_costs_sections_named :
    summaryAssessmentApplies (costsSections .fastTrack) = false ∧
      summaryAssessmentApplies (costsSections .nihl) = false := by decide

end PD28
end CPR
