import CPR.Part38.Main
import CPR.Part40.Main
import CPR.Part42.Main
import CPR.Part06.Service
import CPR.Part02.Time

/-!
# Practice Direction 51R, Sections 10A, 14 and 16 to 21: settlement, submission, applications, sending out, legal advisers

Supplements CPR Part 51 (a pilot under r 51.2). The source, the paragraph
table and the source check are in `CPR/PD/PD51R/Main.lean`. This file covers
settlement and discontinuance (Section 10A), when documents are treated as
submitted (Section 14), stays (Section 16), referrals (Section 16A),
applications (Section 16B), requests the pilot does not cater for (Section
17), sending a claim out of the pilot (Sections 18 and 19), legal advisers
(Section 20 and its Schedule) and notices of change (Section 21). It
type-checks on its own.

Points in the text recorded here:

* [QA pd51r-para20-2-3-b] Paras 20.2(3)(b) and 20.3(2A)(c) refer to
  "paragraph 10.3", which does not exist (`reconsiderationDays`,
  `always_seven_days`).
* [QA pd51r-para14-1-2] Para 14.1(2) has no consequence; the words that
  complete it are printed in para 14.1A(2) (`MalfunctionFacts`).
* [QA pd51r-para14-4-1] Para 14.4(1)(b) reads "the all parties are
  unrepresented", and the two limbs of para 14.4(1) cover every claim
  (`para14_4_always`).
* [QA pd51r-schedule-table-a] The Schedule to Section 20 has no entry 4
  (`TableAEntry`).
* [QA pd51r-para10-1-brackets] Para 10A.2(1) opens with a stray ")"
  (`discontinuanceOnline`).
-/

namespace CPR
namespace PD51R
namespace Court

open Date Part02 Calendar Part06

/-! ## Section 10A: settlement -/

/-- Where a claim goes when it is sent out under Section 10A, 18 or 21: the
CNBC, unless the parties have an order from a judge or legal adviser at a
County Court hearing centre or have been told the claim is to be managed
there. -/
inductive Destination
  | cnbc
  | hearingCentre
  deriving DecidableEq, Repr

def destination (managedAtHearingCentre : Bool) : Destination :=
  if managedAtHearingCentre then .hearingCentre else .cnbc

/-- Para 10A.1(4): the claimant notifies settlement only if every matter in
dispute is settled, including who pays the court fee and the costs. -/
def mayNotifySettlement (allSettled feeAgreed costsAgreed : Bool) : Bool :=
  allSettled && feeAgreed && costsAgreed

/-- Para 10A.1(1)–(3): after the claimant notifies settlement the
proceedings are stayed. The defendant may object within 19 days after the
court's notification; an objection in time sends the claim out. -/
abbrev objectionInTime (cal : Calendar) (notified objected : Date) : Prop :=
  withinDaysAfter cal 19 notified objected

/-- Para 10A.2(3): the claims in which a claimant discontinues online. -/
structure DiscontinuanceFacts where
  /-- The number of parties. -/
  parties : Nat
  /-- (a) the discontinuing claimant is legally represented. -/
  claimantRepresented : Bool
  /-- (b)(i)–(ii) with more than two parties, the claimants discontinue to
  the same extent (two claimants against one defendant), or the claimant
  discontinues to the same extent against both defendants. -/
  sameExtent : Bool
  deriving DecidableEq, Repr

/-- Para 10A.2(3).

[QA pd51r-para10-1-brackets] Para 10A.2(1) opens with a stray ")". -/
def discontinuanceOnline (f : DiscontinuanceFacts) : Bool :=
  (f.parties == 2 && f.claimantRepresented) || (decide (2 < f.parties) && f.sameExtent)

/-- Para 10A.2(1)–(2): outside para 10A.2(3), the claimant files the notice
of discontinuance at the CNBC (or the hearing centre), and the claim leaves
the pilot to continue as if started under Part 7. Para 10A.2(5): inside it,
the claim stays in the pilot until a step cannot be supported. -/
def discontinuanceSendsOut (f : DiscontinuanceFacts) : Bool := !discontinuanceOnline f

/-- Para 10A.2(4)(b): for online discontinuance, discontinuance takes effect
for r 38.5(1) on the day the website sends the defendant notification of the
claimant's completed screens (para 3.1(3)). Rule 38.5(1) itself uses the day
the notice is served on the defendant. -/
def pilotEffectiveDate (notificationSent : Date) : Date := notificationSent

/-- Where the website notification is the service of the notice, the two
dates are the same. -/
theorem effective_dates_agree (d : Date) : pilotEffectiveDate d = Part38.effectiveDate d := rfl

/-- In a two-party claim a claimant in person discontinues by filing at the
CNBC, which takes the claim out of the pilot; a represented claimant
discontinues online. -/
example : discontinuanceSendsOut ⟨2, false, false⟩ = true ∧
    discontinuanceSendsOut ⟨2, true, false⟩ = false := by decide

/-! ## Section 14: when a document is submitted -/

/-- 4pm, in minutes after midnight. -/
def fourPm : Nat := 16 * 60

/-- How a document reaches the court. -/
inductive Channel
  /-- The OCMC website. -/
  | website
  /-- Email to the OCMC email address. -/
  | email
  /-- Paper to the OCMC postal address. -/
  | paper
  deriving DecidableEq, Repr

/-- Paras 14.1(A1), (A2), (1), (2A) and (2B): the day a document received at
instant `i` is treated as submitted. A document received before 4pm is
treated as submitted that day, and one received from 4pm to 11.59pm on the
next day the court office is open. The rule is the same for
every channel (for electronic channels, while the system works normally).

Modelling choice: the court office is taken to be open on business days
(r 6.2(b)); PD 2A para 3.2(d)'s further day over Christmas is not
modelled. -/
def treatedSubmitted (cal : Calendar) (_c : Channel) (i : Instant) : Option Date :=
  if i.minute < fourPm then some i.date else cal.nextBusinessDayAfter i.date

/-- Para 14.1(3): a time limit ending on a day the CTSC is closed ends on the
next day the court office is open, before 4pm. -/
def lastDay (cal : Calendar) (limit : Date) : Option Date :=
  if cal.isBusinessDay limit then some limit else cal.nextBusinessDayAfter limit

/-- A document received at instant `i` meets a time limit ending on
`limit`. -/
def onTime (cal : Calendar) (c : Channel) (limit : Date) (i : Instant) : Bool :=
  match treatedSubmitted cal c i, lastDay cal limit with
  | some d, some l => decide (d.num ≤ l.num)
  | _, _ => false

/-- A document received at 5pm on Thursday 24 December 2026 is treated as
submitted on Tuesday 29 December 2026: Christmas Day, the weekend and the
Boxing Day holiday on Monday 28 December are not days the court office is
open. -/
example : treatedSubmitted Calendar.englandWales .website (Instant.at (ofYMD 2026 12 24) 17 0)
    = some (ofYMD 2026 12 29) := by decide

/-- A time limit ending on Saturday 2 January 2027 is met by a document
received at 3pm on Monday 4 January 2027. -/
example : onTime Calendar.englandWales .email (ofYMD 2027 1 2) (Instant.at (ofYMD 2027 1 4) 15 0)
    = true := by decide

/-- A document received at or after 4pm is never treated as submitted that
day. -/
theorem after_four_not_same_day (cal : Calendar) (c : Channel) (i : Instant)
    (h : fourPm ≤ i.minute) : treatedSubmitted cal c i ≠ some i.date := by
  simp only [treatedSubmitted, Nat.not_lt.mpr h, ↓reduceIte]
  intro he
  have := Part06.findAfter_ge cal.isBusinessDay defaultFuel 0 i.date i.date he
  omega

/-- Para 14.1(2C): a paper document sent to the wrong address is treated as
submitted when it reached that first address, even if the court forwards
it. -/
def submittedAt (firstAddressReceipt _forwardedReceipt : Instant) : Instant := firstAddressReceipt

/-- Para 14.1(2): a malfunction of the website or email software.

[QA pd51r-para14-1-2] Para 14.1(2) states conditions (a)–(c) and stops. The
words that state the consequence ("a judge must give directions to alter the
time limit for submitting that form, document or email, so that the time
limit does not expire until after the website or email software (as
appropriate) is again functioning normally", with the sentence on general
directions) are printed inside para 14.1A(2), between its (c) and (d). They
are modelled here as the consequence of para 14.1(2), which is where their
words ("website or email software", "form, document or email") belong. -/
structure MalfunctionFacts where
  /-- (a) the website or email software cannot receive documents. -/
  malfunction : Bool
  /-- (b) the malfunction starts before and continues up to or beyond 4pm on
  a particular day. -/
  continuesTo4pm : Bool
  /-- (c) the malfunction alone prevents a person from submitting within a
  time limit set by the practice direction or in directions. -/
  alonePrevents : Bool
  deriving DecidableEq, Repr

/-- Para 14.1(2), with its consequence: a judge must give directions
extending the time limit until after the system works again. -/
def MalfunctionFacts.judgeMustExtend (m : MalfunctionFacts) : Bool :=
  m.malfunction && m.continuesTo4pm && m.alonePrevents

/-- Para 14.1A(2): a failed upload. -/
structure FailedUpload where
  /-- (a) the party correctly attempted the upload within the time limit. -/
  attemptedInTime : Bool
  /-- (b) the upload failed solely because the website did not permit it. -/
  websiteSolelyAtFault : Bool
  /-- (c) the party repeated the upload as soon as practicable until the
  website confirmed it. -/
  repeatedPromptly : Bool
  /-- (d) the successful upload came after the time limit. -/
  succeededLate : Bool
  deriving DecidableEq, Repr

/-- Para 14.1A(2)(d): the party is treated as having uploaded on time. -/
def FailedUpload.treatedOnTime (f : FailedUpload) : Bool :=
  f.attemptedInTime && f.websiteSolelyAtFault && f.repeatedPromptly && f.succeededLate

/-- Para 14.1A(1): otherwise the party bears the risk of a late submission.
A party who did not attempt the upload in time is never saved by para
14.1A(2). -/
theorem late_attempt_not_saved (f : FailedUpload) (h : f.attemptedInTime = false) :
    f.treatedOnTime = false := by
  simp [FailedUpload.treatedOnTime, h]

/-- Paras 14.2 and 14.3: a scan by the bulk scanning provider sent to the
HMCTS digital platform is treated as a true copy of the original, and in a
pilot claim PD 32 para 27.6 (as substituted by para 14.3(2)) does not require
the original at trial. -/
def originalNeededAtTrial (scannedByBulkProvider : Bool) : Bool := !scannedByBulkProvider

/-- Para 14.4(1): who must upload documents.

[QA pd51r-para14-4-1] Limb (b) reads "the all parties are unrepresented or
one of the parties is represented". Limb (a) covers claims where the parties
are represented, so the two limbs together cover every claim. -/
def para14_4Applies (allRepresented allUnrepresented oneRepresented : Bool) : Bool :=
  allRepresented || allUnrepresented || oneRepresented

/-- [QA pd51r-para14-4-1] Every combination of representation is within
para 14.4(1). -/
theorem para14_4_always (claimantRep defendantRep : Bool) :
    para14_4Applies (claimantRep && defendantRep) (!claimantRep && !defendantRep)
      (claimantRep != defendantRep) = true := by
  cases claimantRep <;> cases defendantRep <;> rfl

/-! ## Sections 16 and 16A: stays and referrals (structural) -/

/-- Para 16.1(2), (4): where the proceedings are stayed and all parties act
in person, any party may apply to lift the stay; the court refers the
application to a judge for directions. Other provisions on resuming
particular stayed claims prevail (para 16.1(1)), for example the automatic
lifting in paras 7.17 and 7.44. -/
def mayApplyToLift (stayed allInPerson : Bool) : Bool := stayed && allInPerson

/-- Para 16A.1: a legal adviser may consider a matter only if a provision
elsewhere in the Rules enables legal advisers to consider matters of that
type. -/
def legalAdviserMayConsider (enabledElsewhere : Bool) : Bool := enabledElsewhere

/-! ## Section 16B: applications -/

/-- The kinds of application para 16B.1(10) requires on paper. -/
inductive AppKind
  /-- (a) made before the claim is issued. -/
  | beforeIssue
  /-- (b) default judgment under para 11.1(2A) or 11.1B(8) during a Mental
  Health Crisis Moratorium. -/
  | defaultDuringMHCrisis
  /-- (ba) determination of costs under r 45.64. -/
  | r45_64
  /-- (c) relating to an appeal, enforcement or insolvency. -/
  | appealEnforcementInsolvency
  /-- (d) against a respondent who is not a party. -/
  | nonPartyRespondent
  /-- Para 7.45(2A): a claimant's application on Form N294. -/
  | n294
  /-- Any other application. -/
  | other
  deriving DecidableEq, Repr

/-- Para 16B.1(10) (with para 7.45(2A)): the application must be made on
paper. -/
def onPaper : AppKind → Bool
  | .other => false
  | _ => true

/-- Para 16B.1(2): a represented party must make an online application, and
a party in person may, unless para 16B.1(10) requires paper. -/
inductive Mode
  | mustOnline
  | mayOnline
  | mustPaper
  deriving DecidableEq, Repr

def mode (represented : Bool) (k : AppKind) : Mode :=
  if onPaper k then .mustPaper else if represented then .mustOnline else .mayOnline

/-- Para 16B.2(3): two paper applications send the claim out of the
pilot. -/
def applicationSendsOut : AppKind → Bool
  | .defaultDuringMHCrisis | .r45_64 => true
  | _ => false

/-- Para 16B.1(9): the respondent gives its information before 4pm on the 5th
day after notification of the application.

Modelling choice: "before 4pm on the 5th day after the date of notification"
is read as a period of 5 days under r 2.8. The period is 5 days or less, so
r 2.8(4) leaves out weekends and holidays. Read as a fixed time on the 5th
calendar day, the limit for an application notified on Friday 18 December
2026 would fall on Wednesday 23 December 2026. -/
def respondentInfoLastDay (cal : Calendar) (notified : Date) : Option Date :=
  lastDayWithin cal 5 notified

/-- Where the application is notified on Friday 18 December 2026, the
respondent has until 4pm on Tuesday 29 December 2026. -/
example : respondentInfoLastDay Calendar.englandWales (ofYMD 2026 12 18)
    = some (ofYMD 2026 12 29) := by decide

/-- Where the application is notified on Monday 1 March 2027, the respondent
has until 4pm on Monday 8 March 2027. -/
example : respondentInfoLastDay Calendar.englandWales (ofYMD 2027 3 1)
    = some (ofYMD 2027 3 8) := by decide

/-- Para 16B.1(8): where the respondent consented before the application was
made, the application is treated as one for a consent order, and r 40.6(7)(c)
(signature by each party's representative) and PD 40B para 3.4(3) are
disapplied. The form then needs only the agreed terms and the words "By
Consent". -/
def pilotConsentForm (c : Part40.ConsentOrder) : Bool := c.agreedTerms && c.byConsent

/-- Any order in r 40.6(7) form is in pilot form. -/
theorem r40_6_7_suffices (c : Part40.ConsentOrder) (h : c.formComplete = true) :
    pilotConsentForm c = true := by
  simp only [Part40.ConsentOrder.formComplete, Bool.and_eq_true] at h
  simp [pilotConsentForm, h.1.1, h.1.2]

/-- An unsigned order in the agreed terms, expressed "By Consent", is in
pilot form but not in r 40.6(7) form. -/
example : pilotConsentForm ⟨.other, false, false, true, true, false⟩ = true ∧
    Part40.ConsentOrder.formComplete ⟨.other, false, false, true, true, false⟩ = false := by
  decide

/-! ## Sections 17 to 19: requests and sending out -/

/-- The office that a party notifies of a request under para 17.1, or to
which an application under para 16B.2(2) is made: the CTSC, unless the
parties have an order from a judge or legal adviser at a County Court
hearing centre or have been told the claim is to be managed there. -/
inductive RequestOffice
  | ctsc
  | hearingCentre
  deriving DecidableEq, Repr

/-- Para 17.1 (and para 16B.2(2)): a request the practice direction does not
cater for, but that another provision or an order permits, goes to the CTSC
or the hearing centre. -/
def requestGoesTo (managedAtHearingCentre : Bool) : RequestOffice :=
  if managedAtHearingCentre then .hearingCentre else .ctsc

/-- A request in a claim that is not managed at a hearing centre goes to the
CTSC (para 17.1). A claim sent out under para 18.2(2) goes to the CNBC. -/
example : requestGoesTo false = .ctsc ∧ destination false = .cnbc := by decide

/-- Para 18.2(1): why the court concludes that a claim is not suitable for
the pilot. -/
inductive Unsuitability
  /-- (a) a party wishes to take a step the pilot does not cater for. -/
  | stepNotCatered
  /-- (b) any other reason. -/
  | other
  deriving DecidableEq, Repr

/-- Para 18.2(1): who transfers the claim out. -/
inductive Transferor
  | court
  | judge
  deriving DecidableEq, Repr

def transferor : Unsuitability → Transferor
  | .stepNotCatered => .court
  | .other => .judge

/-- Para 18.2(2): under para 18.2(1)(a) the court transfers to the CNBC
unless the claim had already gone to a hearing centre. -/
def transferTo (atHearingCentre : Bool) : Destination := destination atHearingCentre

/-- Para 18.1: a party's request to leave the pilot goes to a judge, who must
direct that the claim be sent out. -/
def requestGranted (_requested : Bool) : Bool := true

/-- Para 19.1(5): after sending out, each party's Form N180, N181 or online
directions questionnaire is treated as its completed questionnaire under
Part 26. -/
inductive Questionnaire
  | n180 | n181 | online
  deriving DecidableEq, Repr

/-- Para 19.1(5): every kind of questionnaire counts. -/
def treatedAsCompleted (_q : Questionnaire) : Bool := true

/-! ## Section 20: legal advisers -/

/-- Paras 20.2(3)(b) and 20.3(2A)(c) refer to "paragraph 10.3". Section 10 has
no such paragraph. -/
def para10_3Exists : Bool := false

/-- Para 20.2(3)–(4): the facts that limit a legal adviser. -/
structure AdviserFacts where
  /-- (a) the decision would be final. -/
  finalDecision : Bool
  /-- (b) the defendant's response was on paper. -/
  paperResponse : Bool
  /-- (b) the paper response is a defence of the whole claim. -/
  wholeDefence : Bool
  /-- (4)(a) a substantial point of law. -/
  pointOfLaw : Bool
  /-- (4)(b) a complicated factual background. -/
  complicatedFacts : Bool
  /-- (4)(c) the number of experts per claim. -/
  experts : Nat
  /-- (5) the legal adviser considers the claim complicated for another
  reason. -/
  otherComplication : Bool
  deriving DecidableEq, Repr

/-- Para 20.2(4)–(5): the claim is complicated and must be sent out to the
preferred court. -/
def AdviserFacts.complicated (a : AdviserFacts) : Bool :=
  a.pointOfLaw || a.complicatedFacts || decide (1 < a.experts) || a.otherComplication

/-- Para 20.2(3)(a)–(b): the legal adviser may exercise a power at all. The
exception in (b) needs "paragraph 10.3" to apply. -/
def AdviserFacts.mayAct (a : AdviserFacts) : Bool :=
  !a.finalDecision && (!a.paperResponse || (a.wholeDefence && para10_3Exists))

/-- [QA pd51r-para20-2-3-b] No legal adviser may exercise any power on a
claim with a paper response, even a defence of the whole claim. -/
theorem no_power_after_paper_response (a : AdviserFacts) (h : a.paperResponse = true) :
    a.mayAct = false := by
  simp [AdviserFacts.mayAct, h, para10_3Exists]

/-- Para 20.3(2A)–(3): the days within which a party may ask for a legal
adviser's decision to be reconsidered by a judge: 12 days where the response
was a paper defence of the whole claim and para 10.3 applies, and 7 days in
all other cases.

[QA pd51r-para20-2-3-b] There is no para 10.3, so the 12-day period never
applies. -/
def reconsiderationDays (paperResponse wholeDefence : Bool) : Nat :=
  if paperResponse && wholeDefence && para10_3Exists then 12 else 7

/-- [QA pd51r-para20-2-3-b] Every request for reconsideration must be made
within 7 days. -/
theorem always_seven_days (p w : Bool) : reconsiderationDays p w = 7 := by
  simp [reconsiderationDays, para10_3Exists]

/-- Para 20.3(3): the request is in time. -/
abbrev reconsiderationInTime (cal : Calendar) (paper whole : Bool) (decision submitted : Date) :
    Prop :=
  withinDaysAfter cal (reconsiderationDays paper whole) decision submitted

/-- For a decision on Friday 18 December 2026, a request on Friday
25 December is within 7 days (every day counts in a period over 5 days). -/
example : reconsiderationInTime Calendar.englandWales false false (ofYMD 2026 12 18)
    (ofYMD 2026 12 25) := by decide
example : ¬ reconsiderationInTime Calendar.englandWales true true (ofYMD 2026 12 18)
    (ofYMD 2026 12 26) := by decide

/-- Para 20.2(3)(e): a legal adviser must not send a claim out before the
later of the end of the time for requesting reconsideration and the
determination of any reconsideration (`none` if no request was made). -/
def earliestSendOut (decision : Date) (days : Nat) (determined : Option Date) : Date :=
  match determined with
  | some d => if (decision + days).num ≤ d.num then d else decision + days
  | none => decision + days

/-! ## Schedule to Section 20, Table A -/

/-- The entries of Table A, by the numbers printed.

[QA pd51r-schedule-table-a] The entries are numbered 1, 2, 3, 5, 6, 7 and 8.
There is no entry 4 and no "Omitted" marker. -/
inductive TableAEntry
  /-- 1: consider online directions questionnaires, give standard directions
  and send the claim out after directions. -/
  | e1
  /-- 2: the power and duty in para 18.2; send to the preferred court without
  directions (or, for accessibility requirements, to either party's
  specified court). -/
  | e2
  /-- 3: refer a claim to a judge (subject to entry 2). -/
  | e3
  /-- 5: direct the parties to supply additional information. -/
  | e5
  /-- 6: directions about management, including listing for a hearing. -/
  | e6
  /-- 7: propose to a judge that a claim or defence be considered for strike
  out. -/
  | e7
  /-- 8: the functions in PD 2E, so far as they arise in the pilot. -/
  | e8
  deriving DecidableEq, Repr

namespace TableAEntry

def all : List TableAEntry := [e1, e2, e3, e5, e6, e7, e8]

def number : TableAEntry → Nat
  | e1 => 1 | e2 => 2 | e3 => 3 | e5 => 5 | e6 => 6 | e7 => 7 | e8 => 8

/-- Whether the second column of Table A limits the power. -/
def limited : TableAEntry → Bool
  | e2 | e3 | e8 => true
  | _ => false

end TableAEntry

/-- [QA pd51r-schedule-table-a] The numbers run 1, 2, 3, 5, 6, 7, 8. -/
theorem table_a_numbers : TableAEntry.all.map TableAEntry.number = [1, 2, 3, 5, 6, 7, 8] ∧
    4 ∉ TableAEntry.all.map TableAEntry.number := by decide

/-! ## Section 21: notices of change -/

/-- The party whose representation changes. -/
inductive Party
  | claimant
  | defendant
  deriving DecidableEq, Repr

/-- The facts that decide whether MyHMCTS may be used for a notice of change
(para 21.1(2)). -/
structure ChangeFacts where
  party : Party
  change : Part42.Change
  /-- The claimant is legally represented (before the change, where the
  change is the claimant's). -/
  claimantRepresented : Bool
  /-- The incoming representative is registered with MyHMCTS and has access
  to the claim. -/
  incomingRegistered : Bool
  deriving DecidableEq, Repr

/-- Para 21.1(2): MyHMCTS may be used where (a) the claimant is represented
and (i) one representative replaces another or (ii) a defendant in person
becomes represented; (b) a claimant in person becomes represented; or (c)
the claimant is in person and a defendant in person becomes represented by a
representative registered with MyHMCTS.

Modelling choice: the closing words of (2)(c), "in circumstances where the
incoming legal representative is registered with MyHMCTS …", are read as
part of (c) only. -/
def myHMCTSAllowed (f : ChangeFacts) : Bool :=
  match f.party, f.change with
  | _, .newSolicitor => f.claimantRepresented
  | .defendant, .appointsSolicitor false => f.claimantRepresented || f.incomingRegistered
  | .claimant, .appointsSolicitor false => !f.claimantRepresented
  | _, _ => false

/-- Para 21.1(1), (3): a notice of change not filed through MyHMCTS is filed
at the CNBC (or the hearing centre) under r 42.2(2)(a), and the claim leaves
the pilot to continue as if started under Part 7. -/
def changeSendsOut (f : ChangeFacts) (usedMyHMCTS : Bool) : Bool :=
  f.change.ruleApplies && !(usedMyHMCTS && myHMCTSAllowed f)

/-- A party who stops being represented and acts in person always takes the
claim out of the pilot: para 21.1(2) does not let that change be filed
through MyHMCTS. -/
theorem acting_in_person_sends_out (p : Party) (cr ir u : Bool) :
    changeSendsOut ⟨p, .actInPerson, cr, ir⟩ u = true := by
  cases p <;> cases u <;> rfl

/-- Para 21.1(4): after a notice under para 21.1(2)(a)(ii) filed through
MyHMCTS, the claim is treated as one in which all parties are
represented. -/
def allRepresentedAfter (f : ChangeFacts) (usedMyHMCTS : Bool) : Bool :=
  usedMyHMCTS && f.party == .defendant && f.change == .appointsSolicitor false &&
    f.claimantRepresented

end Court
end PD51R
end CPR
