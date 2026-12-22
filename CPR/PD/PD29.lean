import CPR.Part29.Main

/-!
# Practice Direction 29: The Multi-Track

Supplements CPR Part 29.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part29/pd_part29>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, Part 29 up to date to
17 Dec 2026).

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1       | Reminders of other Parts                                    | structural |
| 2.1–2.7   | Case management in the Royal Courts of Justice; £100,000; transfer | formalised |
| 3.1–3.10  | General provisions; 3 and 7 days' notice; judges            | formalised (3.2, 3.4–3.6, 3.8–3.9 structural) |
| 3A        | Periodical payments                                         | structural |
| 4.1–4.13  | Directions on allocation; agreed directions; ADR statement 28 days before trial | formalised |
| 5.1–5.9   | Case management conferences; attendance; case summary       | formalised (5.1, 5.3, 5.6, 5.9 structural) |
| 6.1–6.5   | Variation of directions; 14 days; 3 days' notice            | formalised |
| 7.1–7.4   | Failure to comply with directions                           | formalised (7.1–7.3 structural) |
| 8.1–8.5   | Pre-trial check lists: 8 weeks, 14 days, 7 days, 3 days     | formalised (linked to rr 29.6–29.7) |
| 9.1–9.3   | Directions on listing                                       | formalised |
| 10.1–10.6 | The trial                                                   | formalised (10.1–10.4 structural) |

Counts: 9 formalised, 0 partial, 2 structural, 0 omitted.

## Source check

The rules cited in the practice direction (Parts 1, 3, 24, 25, 26, 30, 31,
32–35, rr 29.2–29.7, 35.1, 35.6, 35.7, 35.12, 35.15, 44.6, PD 35 paras 6, 7
and 9) are read from legislation.gov.uk or, for PD 35, from its
justice.gov.uk page. Points in the text:

* [QA pd29-para2-6] Para 2.6(2) lists "Fatal Accident Act claims"; the Act
  is the Fatal Accidents Act 1976.
* [QA pd29-county-court] Paras 2.3 and 3.10(1)(c) speak of transfer "to a
  county court" and of cases "proceeding in a county court". Since 22 April
  2014 there has been a single County Court, as para 2.2 recognises ("the
  County Court") and as Part 30 now reads.
* [QA pd29-contents] The contents table gives a paragraph number only
  against "Case management – consideration of periodical payments"
  ("Para. 3A"); every other entry has none.
* [QA pd29-drafting] Four slips of wording. Para 4.4 reads "its contents has
  been agreed" (PD 28 para 3.4 has "have"). Para 5.7 has a sub-paragraph
  "(1)" and no other. Para 9.3 reads "The principles set out in paragraph
  6 … applies equally" (PD 28 para 7.3 has "apply"). Para 10.4(2) reads "to
  rule 32.5(2) statements and reports to stand as evidence in chief", with
  no brackets round the description; PD 28 para 8.4(b) has "to rule 32.5(2)
  (witness statements to stand as evidence in chief)", and r 32.5(2) deals
  with witness statements only.
* [QA pd28-para3-9] Para 6.5(1) lists "rule 31.5, 31.10(8) or 31.13
  (agreements about disclosure)" among the rules under which the parties
  need not file their written agreement. r 31.5(1) was omitted on 6 April
  2024 (S.I. 2024/106 r 8(a)), and the remaining paragraphs of r 31.5 provide
  only for proposals that the court approves (`consentOrderRequired`).

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)). The
3 days of paras 3.7, 6.3(4)(b) and 8.4 are periods of 5 days or less, so
Saturdays, Sundays, bank holidays, Christmas Day and Good Friday do not
count (r 2.8(4)); the 7, 14 and 28 days of paras 3.7, 4.10(9), 6.2(2), 8.1(4)
and 8.5 are longer periods, in which every day counts.
-/

namespace CPR
namespace PD29

open Date Part02 Calendar Part29

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- The weekdays named in the dated examples below. -/
example : [ymd 2027 10 4, ymd 2027 9 5, ymd 2027 9 6, ymd 2027 6 7, ymd 2027 5 30,
    ymd 2027 5 31, ymd 2027 5 26, ymd 2027 6 2, ymd 2027 4 12, ymd 2027 3 28, ymd 2027 3 29,
    ymd 2027 3 15, ymd 2027 3 22, ymd 2027 3 23, ymd 2027 3 25, ymd 2027 3 26,
    ymd 2027 3 30].map Date.weekday
    = [.monday, .sunday, .monday, .monday, .sunday, .monday, .wednesday, .wednesday, .monday,
       .sunday, .monday, .monday, .monday, .tuesday, .thursday, .friday, .tuesday] := by decide

/-! ## Para 2: case management in the Royal Courts of Justice -/

/-- Para 2.2: facts about a claim issued at the Royal Courts of Justice
(the Central Office of the King's Bench Division, or the Business and
Property Division at the Rolls Building, para 2.1). Value in pounds. -/
structure RCJClaim where
  estimatedValue : Nat
  /-- (a) an enactment requires trial in the High Court. -/
  enactmentRequiresHighCourt : Bool
  /-- (b) the claim is in a specialist list. -/
  specialistList : Bool
  /-- (c) complexity or public importance requires a High Court Judge. -/
  needsHighCourtJudge : Bool
  deriving DecidableEq, Repr

/-- Para 2.2: a claim under £100,000 will generally be transferred to the
County Court unless (a), (b) or (c) applies. -/
def RCJClaim.generallyTransferred (c : RCJClaim) : Bool :=
  decide (c.estimatedValue < 100000) &&
    !(c.enactmentRequiresHighCourt || c.specialistList || c.needsHighCourtJudge)

/-- A claim of £100,000 or more is outside para 2.2. Para 2.3 keeps the
Part 30 power to transfer a claim "with an estimated value that exceeds
£100,000". Neither paragraph mentions a claim of exactly £100,000; Part 30
applies to it in any case, because para 2.3 preserves a power and does not
confer one. -/
theorem large_claim_not_presumed (c : RCJClaim) (h : 100000 ≤ c.estimatedValue) :
    c.generallyTransferred = false := by
  have : ¬ c.estimatedValue < 100000 := Nat.not_lt.mpr h
  simp [RCJClaim.generallyTransferred, this]

example : (RCJClaim.mk 60000 false false false).generallyTransferred = true := rfl
example : (RCJClaim.mk 60000 false true false).generallyTransferred = false := rfl

/-- Para 2.4: the decision to transfer should be made no later than the date
for filing pre-trial check lists (subject to para 2.5). -/
abbrev transferDecisionTimely (decided checklistDate : Date) : Prop :=
  decided.num ≤ checklistDate.num

/-- Para 2.6: claims suitable for trial at the Royal Courts of Justice. -/
inductive SuitableForRCJ
  /-- (1) professional negligence. -/
  | professionalNegligence
  /-- (2) claims under the Fatal Accidents Act 1976.

  [QA pd29-para2-6] Para 2.6(2) reads "Fatal Accident Act claims". -/
  | fatalAccidents
  /-- (3) fraud or undue influence. -/
  | fraudOrUndueInfluence
  /-- (4) defamation. -/
  | defamation
  /-- (5) malicious prosecution or false imprisonment. -/
  | maliciousProsecutionOrFalseImprisonment
  /-- (6) claims against the police. -/
  | againstPolice
  /-- (7) contentious probate. -/
  | contentiousProbate
  deriving DecidableEq, Repr

/-- Para 2.6A: a specialist claim about a dispute arising outside London must
explain in the questionnaire why it is unsuitable for the regional
specialist court. -/
def regionalExplanationRequired (specialist outsideLondon : Bool) : Bool :=
  specialist && outsideLondon

/-! ## Para 3: case management – general provisions -/

/-- Para 3.1: where case management takes place. -/
inductive CMVenue
  /-- 3.1(1): claims proceeding at the Royal Courts of Justice. -/
  | rcj
  /-- 3.1(2)(a): normally a Civil Trial Centre. -/
  | civilTrialCentre
  /-- 3.1(2)(b): as PD 26 para 18 provides, which may keep a claim at a
  feeder court. -/
  | asPD26Provides
  deriving DecidableEq, Repr

def cmVenue (atRCJ issuedAtOrSentToCivilTrialCentre : Bool) : CMVenue :=
  if atRCJ then .rcj else if issuedAtOrSentToCivilTrialCentre then .civilTrialCentre
  else .asPD26Provides

/-- Para 3.3: what the court may do on allocation. -/
inductive AllocationOption
  /-- 3.3(1): directions without a hearing, including the trial date or
  period. -/
  | directionsOnPaper
  /-- 3.3(2)(a): directions for steps, then a CMC or pre-trial review. -/
  | stepsThenConference
  /-- 3.3(2)(b): fix a CMC. -/
  | fixCMC
  deriving DecidableEq, Repr

/-- Para 3.7: notice of a hearing to give directions: at least 3 days, or for
a pre-trial review under r 29.7 at least 7 days. -/
abbrev directionsHearingNoticeOk (cal : Calendar) (pretrialReview : Bool) (notice hearing : Date) :
    Prop :=
  if pretrialReview then ptrNoticeOk cal hearing notice else atLeastDaysBefore cal 3 hearing notice

/-- Para 3.7 agrees with r 29.7 for a pre-trial review. -/
theorem ptr_notice_is_r29_7 (cal : Calendar) (n h : Date) :
    directionsHearingNoticeOk cal true n h ↔ n.num + 8 ≤ h.num := by
  simp only [directionsHearingNoticeOk, ite_true]; exact ptrNoticeOk_iff cal h n

/-- For a hearing on Wednesday 2 June 2027, the spring bank holiday (Monday
31 May) and the weekend do not count, so 3 days' notice must be given by
Wednesday 26 May. A pre-trial review on Monday 7 June 2027 needs 7 clear
days' notice, so notice on Sunday 30 May is in time and notice on Monday
31 May is not. -/
example : directionsHearingNoticeOk ew false (ymd 2027 5 26) (ymd 2027 6 2) := by decide
example : ¬ directionsHearingNoticeOk ew false (ymd 2027 5 27) (ymd 2027 6 2) := by decide
example : directionsHearingNoticeOk ew true (ymd 2027 5 30) (ymd 2027 6 7) := by decide
example : ¬ directionsHearingNoticeOk ew true (ymd 2027 5 31) (ymd 2027 6 7) := by decide

/-- Para 3.10(1): where a case proceeds. -/
inductive Court
  | rcj
  | districtRegistry
  /-- The County Court.

  [QA pd29-county-court] Para 3.10(1)(c) reads "in a county court". -/
  | countyCourt
  deriving DecidableEq, Repr

/-- Para 3.10(1): judges who generally deal with case management. -/
inductive Judge
  | master
  | districtJudge
  | circuitJudge
  | highCourtJudge
  deriving DecidableEq, Repr

/-- Para 3.10(1): the judges who generally deal with case management in each
court. -/
def generalCaseManagers : Court → List Judge
  | .rcj => [.master]
  | .districtRegistry => [.districtJudge]
  | .countyCourt => [.districtJudge, .circuitJudge]

/-! ## Para 4: directions on allocation -/

/-- Para 4.4: further information filed with the questionnaire may be
considered if the document states that its contents are agreed or that it
has been served on every other party, and when. -/
def furtherInformationConsidered (statesAgreed statesServedAndWhen : Bool) : Bool :=
  statesAgreed || statesServedAndWhen

/-- Para 4.7(1): agreed directions the court may approve. -/
structure AgreedDirections where
  /-- (a) a timetable by calendar dates. -/
  calendarTimetable : Bool
  /-- (b) a trial date or trial period. -/
  trialDateOrPeriod : Bool
  /-- (c) provision about disclosure (which may limit it, 4.7(3)). -/
  disclosure : Bool
  /-- (d) provision about factual evidence. -/
  factualEvidence : Bool
  /-- (d) provision about expert evidence (which may be that none is
  needed, 4.7(4)). -/
  expertEvidence : Bool
  deriving DecidableEq, Repr

def AgreedDirections.complete (d : AgreedDirections) : Bool :=
  d.calendarTimetable && d.trialDateOrPeriod && d.disclosure && d.factualEvidence &&
    d.expertEvidence

/-- Para 4.7(3)(b): disclosure by copies without a list needs either a
disclosure statement or the parties' agreement to do without one. -/
abbrev copyDisclosureOk (statementRequired agreedWithout : Bool) : Prop :=
  statementRequired = true ∨ agreedWithout = true

/-- Para 4.10: the general approach where the court gives directions without
a CMC and knows of no steps beyond exchange of statements of case. -/
structure GeneralApproach where
  /-- (1) further information to clarify either party's case. -/
  furtherInformation : Bool
  /-- (2) standard disclosure. -/
  standardDisclosure : Bool
  /-- (3) simultaneous exchange of witness statements. -/
  witnessStatements : Bool
  /-- (4) a single joint expert on any appropriate issue. -/
  singleJointExpert : Bool
  /-- (5) simultaneous exchange of experts' reports where there is no
  single joint expert, unless para 4.11 applies. -/
  expertExchange : Bool
  /-- (6) a discussion between experts and a statement under r 35.12(3). -/
  expertsDiscussion : Bool
  /-- (7) a CMC after the date for compliance. -/
  laterCMC : Bool
  /-- (8) a trial period. -/
  trialPeriod : Bool
  deriving DecidableEq, Repr

/-- Para 4.10(9): the court may give directions ordering or encouraging the
parties to engage in ADR. The paragraph gives a form of words as an example
("Such directions may be, for example, in the following terms"). Under that
form, a party who considers the case unsuitable for ADR files a witness
statement giving its reasons "not less than 28 days before the commencement
of the trial". The 28 days bind a party only where the court makes a
direction in those terms. -/
abbrev adrStatementInTime (cal : Calendar) (trial filed : Date) : Prop :=
  atLeastDaysBefore cal 28 trial filed

theorem adrStatementInTime_iff (cal : Calendar) (t f : Date) :
    adrStatementInTime cal t f ↔ f.num + 29 ≤ t.num :=
  atLeastDaysBefore_long cal (by decide) t f

/-- For a trial beginning on Monday 4 October 2027, the statement must be
filed by Sunday 5 September; filing on Monday 6 September is late. -/
example : adrStatementInTime ew (ymd 2027 10 4) (ymd 2027 9 5) := by decide
example : ¬ adrStatementInTime ew (ymd 2027 10 4) (ymd 2027 9 6) := by decide

/-- Para 4.11: where expert evidence goes to liability and to quantum, the
court may direct simultaneous exchange on liability and sequential
exchange on quantum. -/
inductive Exchange
  | simultaneous
  | sequential
  deriving DecidableEq, Repr

/-- Para 4.12–4.13: the court must list a CMC where it cannot give or approve
directions, or where it proposes on its own initiative a single joint
expert (r 35.7) or an assessor (r 35.15) without the parties' written
consent. -/
def cmcRequired (cannotDirect proposesR35_7OrR35_15 writtenConsent : Bool) : Bool :=
  cannotDirect || (proposesR35_7OrR35_15 && !writtenConsent)

/-! ## Para 5: case management conferences -/

/-- Para 5.2(1) restates r 29.3(2) (`Part29.attendanceOk`). Para 5.2(2) adds
that the representative should be personally involved in the conduct of
the case. -/
abbrev attendancePD (hasLegalRep : Bool) (attending : List Attendee)
    (personallyInvolved : Bool) : Prop :=
  attendanceOk hasLegalRep attending ∧ (hasLegalRep = true → personallyInvolved = true)

/-- Meeting para 5.2 always meets r 29.3(2). -/
theorem pd_attendance_meets_rule (h : Bool) (as : List Attendee) (p : Bool)
    (hp : attendancePD h as p) : attendanceOk h as := hp.1

/-- Para 5.5(1): permission for expert evidence at a CMC. -/
structure ExpertPermission where
  /-- Each expert is identified by name or field. -/
  identified : Bool
  /-- The order says whether the evidence is oral or by report. -/
  modeStated : Bool
  deriving DecidableEq, Repr

def ExpertPermission.mayGrant (e : ExpertPermission) : Bool := e.identified && e.modeStated

/-- Para 5.7: a case summary. -/
structure CaseSummary where
  words : Nat
  /-- (b) a brief chronology, agreed and disputed facts, and the evidence
  needed. -/
  contentsIncluded : Bool
  /-- (d) prepared by the claimant. -/
  byClaimant : Bool
  deriving DecidableEq, Repr

/-- Para 5.7(1): a case summary should not normally exceed 500 words and
should be prepared by the claimant. -/
def CaseSummary.normal (c : CaseSummary) : Bool :=
  decide (c.words ≤ 500) && c.contentsIncluded && c.byClaimant

example : (CaseSummary.mk 501 true true).normal = false := rfl

/-- Para 5.8: a party who wishes to obtain an order not routinely made at a
case management conference, and believes the application will be opposed,
should issue and serve it in time to be heard at the conference
(para 5.8(1)). If the time allowed for the conference is likely to be
insufficient for the application to be heard, the party should inform the
court at once (para 5.8(2)). A costs sanction may be imposed on a party who
fails to comply with either sub-paragraph (para 5.8(3)). The function
applies to a party within para 5.8(1). -/
def costsSanctionAvailable (issuedInTime timeLikelyInsufficient informedCourt : Bool) : Bool :=
  !issuedInTime || (timeLikelyInsufficient && !informedCourt)

/-- A party who issued in time, where the time allowed is sufficient, has
complied with para 5.8 without informing the court of anything. -/
theorem no_sanction_when_time_sufficient (informed : Bool) :
    costsSanctionAvailable true false informed = false := by cases informed <;> rfl

/-! ## Para 6: variation of directions -/

/-- Para 6.2(2): a party who neither appealed nor applied to vary within
14 days of service of the order is assumed to have been content. -/
abbrev assumedContent (cal : Calendar) (served : Date) (challenged : Option Date) : Prop :=
  ∀ d, challenged = some d → ¬ withinDaysAfter cal 14 served d

/-- Para 6.3(2)–(3): appeal or reconsideration. -/
inductive Challenge
  | appeal
  | reconsideration
  deriving DecidableEq, Repr

/-- Para 6.3(2)–(3): unless para 6.4 (change of circumstances) applies, a
party present at, or given due notice of, the hearing appeals; otherwise it
applies to the court to reconsider. -/
def challengeRoute (changeOfCircumstances presentOrNotified : Bool) : Challenge :=
  if !changeOfCircumstances && presentOrNotified then .appeal else .reconsideration

/-- Para 6.3(4)(b): at least 3 days' notice of a reconsideration hearing. -/
abbrev reconsiderationNoticeOk (cal : Calendar) (notice hearing : Date) : Prop :=
  atLeastDaysBefore cal 3 hearing notice

/-- Para 6.5: where the parties agree changes to the directions, they must
apply for an order by consent, filing a draft of the order and an agreed
statement of the reasons (para 6.5(2)), unless r 2.11, r 3.8(4) or "rule
31.5, 31.10(8) or 31.13 (agreements about disclosure)" applies, in which
case they need not file the written agreement (para 6.5(1)).

[QA pd28-para3-9] r 31.5(1) was omitted on 6 April 2024. Since then r 31.5
has not provided for an agreement between the parties that takes effect
without the court. -/
def consentOrderRequired (withinPara6_5_1Rules : Bool) : Bool := !withinPara6_5_1Rules

/-! ## Para 7: failure to comply -/

/-- Para 7.4(1), (7): failure to comply does not lead to postponement of the
trial unless the circumstances are exceptional, and is not a good reason for
postponing any other hearing. -/
abbrev mayPostpone (trial exceptional otherGoodReason : Bool) : Prop :=
  if trial then exceptional = true else otherGoodReason = true

/-! ## Para 8: pre-trial check lists -/

/-- Para 8.1(1): the form. -/
def checklistForm : String := "N170"

/-- Para 8.1(3): the filing date is not later than 8 weeks before the trial
date or the start of the trial period.

Modelling choice: "not later than 8 weeks before" is read as a filing date
at least 56 calendar days before the start of the trial. -/
abbrev checklistDateOk (checklistDate trialStart : Date) : Prop :=
  checklistDate.num + 56 ≤ trialStart.num

/-- Para 8.1(4): the court serves the check lists at least 14 days before
the filing date. -/
abbrev checklistServedInTime (cal : Calendar) (served checklistDate : Date) : Prop :=
  atLeastDaysBefore cal 14 checklistDate served

/-- Paras 8.1(3)–(4) together: the check lists are served at least 71 days
before the trial starts. -/
theorem served_well_before_trial (cal : Calendar) (s c t : Date)
    (h1 : checklistServedInTime cal s c) (h2 : checklistDateOk c t) : s.num + 71 ≤ t.num := by
  rw [checklistServedInTime, atLeastDaysBefore_long cal (by decide)] at h1
  simp only [checklistDateOk] at h2; omega

/-- A trial beginning on Monday 7 June 2027: the check list date may be no
later than Monday 12 April, and check lists for that date must be served by
Sunday 28 March. -/
example : checklistDateOk (ymd 2027 4 12) (ymd 2027 6 7) := by decide
example : ¬ checklistDateOk (ymd 2027 4 13) (ymd 2027 6 7) := by decide
example : checklistServedInTime ew (ymd 2027 3 28) (ymd 2027 4 12) := by decide
example : ¬ checklistServedInTime ew (ymd 2027 3 29) (ymd 2027 4 12) := by decide

/-- Para 8.3(1) is r 29.6(3) (`Part29.UnlessOrder.struckOut`): an order served
on Monday 15 March 2027 is met by filing on Monday 22 March, and not by
filing on Tuesday 23 March. -/
example : ¬ (UnlessOrder.mk (ymd 2027 3 15) (some (ymd 2027 3 22))).struckOut ew := by decide
example : (UnlessOrder.mk (ymd 2027 3 15) (some (ymd 2027 3 23))).struckOut ew := by decide

/-- Para 8.4: a hearing under r 29.6(4) is fixed as early as possible on at
least 3 days' notice. Para 8.5: a pre-trial review needs at least 7 days'
notice, as r 29.7. -/
abbrev listingHearingNoticeOk (cal : Calendar) (pretrialReview : Bool) (notice hearing : Date) :
    Prop :=
  directionsHearingNoticeOk cal pretrialReview notice hearing

/-! ## Para 9: directions on listing -/

/-- Para 9.1: the directions the court must give on listing. -/
structure ListingDirections where
  /-- The trial date or week. -/
  trialDateOrWeek : Bool
  /-- A time estimate. -/
  timeEstimate : Bool
  /-- The place of trial. -/
  place : Bool
  deriving DecidableEq, Repr

def ListingDirections.complete (d : ListingDirections) : Bool :=
  d.trialDateOrWeek && d.timeEstimate && d.place

/-- Para 9.2(4): a direction permitting expert evidence says whether oral
evidence, reports or both are permitted and names the experts, unless an
earlier direction has done so. -/
def expertDirectionComplete (earlierDirection modeStated expertsNamed : Bool) : Bool :=
  earlierDirection || (modeStated && expertsNamed)

/-! ## Para 10: the trial -/

/-- Para 10.6: once a multi-track trial has begun, the judge normally sits on
consecutive court days until it ends.

Modelling choice: a court day is a business day under the calendar. -/
def nextSittingDay (cal : Calendar) (d : Date) : Option Date := cal.nextBusinessDayAfter d

/-- A trial sitting on Thursday 25 March 2027 resumes on Tuesday 30 March:
Good Friday (26 March), the weekend and Easter Monday (29 March) are not
court days. -/
example : nextSittingDay ew (ymd 2027 3 25) = some (ymd 2027 3 30) := by decide

/-- Para 10.5: the judge may summarily assess costs in an appropriate case
(r 44.6). -/
inductive Assessment
  | summary
  | detailed
  deriving DecidableEq, Repr

end PD29
end CPR
