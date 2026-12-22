import CPR.Part57A.Main
import CPR.Part15.Defence

/-!
# Practice Direction 57AB: Shorter and Flexible Trials Schemes

Supplements CPR Part 57A.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/practice-direction-57ab-shorter-and-flexible-trials-schemes>,
page "Updated: Tuesday, 7 February 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1–1.3   | The two schemes; where and when they operate; precedence    | formalised |
| 1.4       | 24 December to 2 January excluded from STS time limits      | formalised |
| 1.5       | Cooperation                                                 | structural |
| 2.1       | (omitted)                                                   | omitted |
| 2.2–2.3   | Suitability; trial of no more than 4 days                   | formalised |
| 2.4–2.6   | Designated judge; masters and district judges               | formalised |
| 2.7–2.8   | Issue and marking of the claim form                         | formalised |
| 2.9–2.15  | Transfer into and out of the scheme                         | formalised |
| 2.16–2.19 | Pre-action procedure; response within 14 days               | formalised |
| 2.20–2.24 | Particulars of claim; 20 pages; service                     | formalised |
| 2.25–2.34 | CMC date; acknowledgment; defence, extension and reply      | formalised (linked to r 15.4) |
| 2.35–2.38 | Case management conference                                  | formalised (trial within 8 months) |
| 2.39–2.43 | Disclosure                                                  | formalised |
| 2.44–2.46 | Witness statements; experts                                 | formalised |
| 2.47–2.50 | Applications without a hearing; extensions by agreement     | formalised |
| 2.51–2.55 | Pre-trial review; trial; judgment within six weeks          | formalised |
| 2.56–2.59 | Costs                                                       | formalised |
| 2.60      | Appeals                                                     | structural |
| 3.1       | (omitted)                                                   | omitted |
| 3.2–3.8   | Flexible Trials Scheme: purpose and adoption                | formalised |
| 3.9       | Flexible Trials Procedure                                   | formalised |

Counts: 17 formalised, 0 partial, 2 structural, 2 omitted.

## Source check

The rules cited (rr 3.12, 11, 15.4(1), 16.4, 31.5(2), (7), 31.6, 31.7,
31.10, 44.2(8), 44.7(1)(b), Part 47) are current on legislation.gov.uk to
14 December 2026. Practice Direction 57AD para 1.4(5) excludes the schemes
from PD 57AD, so the references to Part 31 apply. Points in the text:

* [QA pd57ab-para2-49] Para 2.49 says time limits "many only be extended
  beyond 7 days by order of the court"; "may" is meant
  (`extensionByAgreementOk`).
* [QA pd57ab-para2-8] Para 2.8 opens a quotation mark before "Shorter
  Trials Scheme" and does not close it (nor end the sentence); para 3.9(f)
  ends with a closing quotation mark that has no opening one.
* [QA pd57ab-para2-29] Para 2.29 requires the defence to be served "within
  28 days of acknowledgment of service" and also applies r 15.4(1), which
  fixes the time for filing the defence at 28 days after service of the
  particulars of claim. Since the particulars are served with the claim
  form (para 2.20), the r 15.4(1)(b) date comes first whenever the
  acknowledgment is filed after the day of service
  (`filing_due_before_service`).
* [QA pd57ab-para2-11] Para 2.5(c) lets a Master or a District Judge in a
  BPD DR case manage and try, with the parties' consent, a case in "a
  Business List, Property, Trusts and Probate List, Revenue List or
  Intellectual Property List". Para 2.11 lets a Master or District Judge
  hear an application to transfer a case into the scheme only "in a Business
  List, Property, Trusts and Probate List or Intellectual Property List",
  and its second sentence gives the power to give directions to "a judge or
  Master" (`revenue_transfer_to_judge`).
* [QA pd57ab-slips] Para 1.3 says "other practice Directions"; para 2.42(c)
  says "the document agreed or ordered to be disclosed", where para
  2.42(b)(ii) speaks of "the documents"; and the contents table gives the
  number of the third section as "Para .3".

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)). The
"2 business days" of para 2.48(c) is a period of 5 days or less, so
Saturdays, Sundays, bank holidays, Christmas Day and Good Friday do not
count (r 2.8(4)), and the count is of business days as r 6.2(b) defines
them. Para 1.4 adds 24 December to 2 January to the days excluded from time
fixed, extended or abridged by order in the Shorter Trials Scheme.
-/

namespace CPR
namespace PD57AB

open Date Part02 Calendar Part07

/-! ## Para 1: general -/

/-- Para 1.1: the two schemes. -/
inductive Scheme
  | shorterTrials
  | flexibleTrials
  deriving DecidableEq, Repr

/-- Para 1.2(a): the schemes operate from 1 October 2018. -/
def operativeFrom : Date := Date.ofYMD 2018 10 1

/-- Para 1.2(c): the schemes apply to claims issued on or after 1 October
2015. -/
def issuedFrom : Date := Date.ofYMD 2015 10 1

/-- Para 1.2: a claim is eligible for a scheme on day `t` if it is in the
Business and Property Division, was issued on or after 1 October 2015, and
`t` is on or after 1 October 2018. -/
abbrev eligible (inBPD : Bool) (issued t : Date) : Prop :=
  inBPD = true ∧ issuedFrom.num ≤ issued.num ∧ operativeFrom.num ≤ t.num

/-- Para 1.3: where PD 57AB conflicts with the rules or another practice
direction, PD 57AB takes precedence. -/
def takesPrecedence {α : Type} (conflict : Bool) (pd57ab other : α) : α :=
  if conflict then pd57ab else other

/-- Para 1.4: 24 December to 2 January, both days included. -/
def isChristmasBreak (d : Date) : Bool :=
  (d.month == 12 && 24 ≤ d.day) || (d.month == 1 && d.day ≤ 2)

/-- Para 1.4 with r 2.8: whether day `d` counts towards a period of `n` days
fixed, extended or abridged by order in the Shorter Trials Scheme. -/
def stsCounts (cal : Calendar) (n : Nat) (d : Date) : Bool :=
  counts cal n d && !isChristmasBreak d

/-- Para 1.4: no day of the Christmas break counts. -/
theorem break_never_counts (cal : Calendar) (n : Nat) (d : Date) (h : isChristmasBreak d = true) :
    stsCounts cal n d = false := by
  simp [stsCounts, h]

/-- The last day for an act ordered to be done "within `n` days after `e`"
in the Shorter Trials Scheme (`n ≥ 1`). -/
def stsLastDayWithin (cal : Calendar) (n : Nat) (e : Date) : Option Date :=
  findAfter (stsCounts cal n) e (n - 1) defaultFuel

/-! ## Paras 2.2–2.6: suitability and judges -/

/-- Para 2.2: features that make a case not normally suitable. -/
structure SuitabilityFactors where
  /-- (a) an allegation of fraud or dishonesty. -/
  fraud : Bool
  /-- (b) extensive disclosure, or extensive witness or expert evidence. -/
  extensiveEvidence : Bool
  /-- (c) multiple issues and multiple parties (Part 20 counterclaims for
  revocation of an intellectual property right excepted). -/
  multipleIssuesAndParties : Bool
  /-- (d) a case in the Intellectual Property Enterprise Court. -/
  ipec : Bool
  /-- (e) a public procurement case. -/
  procurement : Bool
  /-- 2.3: the trial estimate in days, including reading time. -/
  trialDays : Nat
  deriving DecidableEq, Repr

/-- Para 2.3: a trial of no more than 4 days, including reading time. -/
def maxTrialDays : Nat := 4

/-- Para 2.3: a case needing a longer trial is not suitable. -/
def SuitabilityFactors.unsuitable (f : SuitabilityFactors) : Bool :=
  decide (maxTrialDays < f.trialDays)

/-- Para 2.2: the case is not normally suitable. -/
def SuitabilityFactors.normallyUnsuitable (f : SuitabilityFactors) : Bool :=
  f.fraud || f.extensiveEvidence || f.multipleIssuesAndParties || f.ipec || f.procurement

/-- A five-day trial is never suitable, whatever else is true. -/
theorem five_days_unsuitable (f : SuitabilityFactors) (h : f.trialDays = 5) :
    f.unsuitable = true := by
  simp [SuitabilityFactors.unsuitable, h, maxTrialDays]

/-- Para 2.5: who hears proceedings in the scheme. -/
inductive Hearer
  | designatedJudge
  /-- (a) another judge, for urgent or vacation applications when the
  designated judge is not available. -/
  | otherJudge
  /-- (b) a Master or District Judge, for enforcement of money judgments. -/
  | masterOrDJForEnforcement
  /-- (c) a Master of the Division or a District Judge in a BPD DR, with the
  parties' consent, in the listed lists. -/
  | masterOrDJByConsent
  deriving DecidableEq, Repr

/-- Paras 2.5(c) and 2.11: the lists in which a Master or District Judge may
act. Para 2.5(c) includes the Revenue List; para 2.11 does not. -/
inductive MasterList
  | business
  | propertyTrustsProbate
  | revenue
  | intellectualProperty
  | other
  deriving DecidableEq, Repr

/-- Para 2.5(c): case management and trial by a Master or District Judge, with
the parties' consent. -/
def masterMayTry (l : MasterList) (consent : Bool) : Bool :=
  consent && (l != .other)

/-- Para 2.11: a Master or District Judge may hear an application to transfer
into the scheme. -/
def masterMayHearTransferIn : MasterList → Bool
  | .business | .propertyTrustsProbate | .intellectualProperty => true
  | _ => false

/-- [QA pd57ab-para2-11] A Revenue List case may be tried by a Master with
consent (para 2.5(c)), but the application to transfer it into the scheme
goes to a judge (para 2.11). -/
theorem revenue_transfer_to_judge :
    masterMayTry .revenue true = true ∧ masterMayHearTransferIn .revenue = false := by decide

/-- Para 2.6: references in other rules and practice directions to a Master
or District Judge are read as references to a judge. -/
inductive JudgeRef
  | masterOrDistrictJudge
  | judge
  deriving DecidableEq, Repr

def JudgeRef.readInSTS : JudgeRef → JudgeRef
  | _ => .judge

/-! ## Paras 2.7–2.15: issue and transfer -/

/-- Para 2.8: the marking at the top right of the claim form. -/
structure Marking where
  businessAndPropertyDivision : Bool
  courtListOrSubList : Bool
  shorterTrialsScheme : Bool
  deriving DecidableEq, Repr

/-- Para 2.8 is met.

[QA pd57ab-para2-8] The quotation around "Shorter Trials Scheme" is not
closed on the page. -/
def Marking.complete (m : Marking) : Bool :=
  m.businessAndPropertyDivision && m.courtListOrSubList && m.shorterTrialsScheme

/-- Paras 2.9 and 2.12: an application to transfer into or out of the scheme
should be made promptly and normally not later than the first CMC. -/
def transferApplicationTimely (madeOn firstCMC : Date) (promptly : Bool) : Bool :=
  promptly && decide (madeOn.num ≤ firstCMC.num)

/-- Para 2.10: after a transfer out, the case proceeds in the court in which
it was issued unless a judge orders otherwise. -/
def courtAfterTransferOut {α : Type} (issuedIn : α) (judgeOrders : Option α) : α :=
  judgeOrders.getD issuedIn

/-- Para 2.14: the matters the court considers on transfer, besides the
overriding objective. -/
structure TransferMatters where
  typeOfCase : Bool
  suitability : Bool
  wishesOfParties : Bool
  deriving DecidableEq, Repr

/-! ## Paras 2.16–2.24: pre-action steps and particulars of claim -/

/-- Paras 2.17–2.19: the scheme's pre-action procedure, which replaces any
pre-action protocol (2.16). -/
structure PreAction where
  /-- 2.17: there is good reason (such as urgency) not to send a letter. -/
  goodReasonNoLetter : Bool
  letterSent : Option Date
  /-- 2.18: the letter gives notice of the intention to adopt the scheme. -/
  notifiesScheme : Bool
  /-- 2.19: when the proposed defendant responded. -/
  responseOn : Option Date
  deriving DecidableEq, Repr

/-- Para 2.19: the proposed defendant responds within 14 days (of the
letter of claim). -/
abbrev responseInTime (cal : Calendar) (p : PreAction) : Prop :=
  match p.letterSent, p.responseOn with
  | some l, some r => withinDaysAfter cal 14 l r
  | _, _ => False

/-- Para 2.21: the particulars of claim. -/
structure Particulars where
  /-- r 16.4 contents. -/
  r16_4 : Bool
  /-- (a) a brief summary and the anticipated issues. -/
  summaryAndIssues : Bool
  /-- (b) a full statement of all relief or remedies. -/
  allRemedies : Bool
  /-- (c) detailed calculations of sums claimed. -/
  calculations : Bool
  /-- 2.22: length in pages. -/
  pages : Nat
  /-- 2.22: the court has given permission for a longer statement of case. -/
  longerPermitted : Bool
  /-- 2.23: accompanied by a bundle of core documents. -/
  coreDocuments : Bool
  deriving DecidableEq, Repr

/-- Paras 2.21–2.23: the particulars comply. -/
def Particulars.complies (p : Particulars) : Bool :=
  p.r16_4 && p.summaryAndIssues && p.allRemedies && p.calculations &&
    (decide (p.pages ≤ 20) || p.longerPermitted) && p.coreDocuments

/-- Twenty-one pages need the court's permission. -/
theorem twentyOne_pages_need_permission (p : Particulars) (h : p.pages = 21)
    (hp : p.longerPermitted = false) : p.complies = false := by
  simp [Particulars.complies, h, hp]

/-! ## Paras 2.25–2.34: CMC, acknowledgment and defence -/

/-- Para 2.25: the CMC is fixed for a date approximately, but not less than,
twelve weeks after the defendant is due to acknowledge service.

Modelling choice: "not less than twelve weeks after" is read as on or after
the day 84 days after the acknowledgment is due. -/
abbrev cmcNotTooEarly (aosDue cmc : Date) : Prop := aosDue.num + 84 ≤ cmc.num

/-- Para 2.26: the defendant acknowledges service within the periods of the
rules: for particulars served with the claim form, 14 days after service
(r 10.3(1)). -/
def aosDue (claimFormServed : Date) : Date := Part10.deadline claimFormServed .withClaimForm

/-- Para 2.29, first sentence: the last day for serving the defence and any
counterclaim, 28 days after the acknowledgment of service, plus any agreed
extension of up to 14 days under para 2.33. -/
def defenceServiceDeadline (aosFiled : Date) (agreedDays : Nat) : Date :=
  aosFiled + (28 + min agreedDays 14)

/-- Para 2.29, second sentence: r 15.4(1) governs the period for filing the
defence. With the particulars served with the claim form (para 2.20) and an
acknowledgment filed, that is 28 days after service of the claim form
(r 15.4(1)(b)), plus any para 2.33 extension. -/
def defenceFilingDeadline (claimFormServed : Date) (agreedDays : Nat) : Date :=
  claimFormServed + (28 + min agreedDays 14)

/-- The filing date is the r 15.4 date of `Part15.deadline`. -/
theorem defenceFilingDeadline_eq (cf : Date) :
    defenceFilingDeadline cf 0 = Part15.deadline cf .withClaimForm true Part15.Extension.none := by
  simp [defenceFilingDeadline, Part15.deadline, Part15.period, Part15.particularsServed,
    Part15.Extension.none]

/-- [QA pd57ab-para2-29] Where the acknowledgment is filed on any day after
service of the claim form, the defence must be filed (r 15.4(1)) before the
day by which para 2.29 requires it to be served. -/
theorem filing_due_before_service (cf aos : Date) (k : Nat) (h : cf.num < aos.num) :
    (defenceFilingDeadline cf k).num < (defenceServiceDeadline aos k).num := by
  simp [defenceFilingDeadline, defenceServiceDeadline]; omega

/-- Para 2.27: where the acknowledgment disputes jurisdiction, the defence
is due 28 days after filing the acknowledgment, unless an application under
Part 11 is made on or before that day; then none is due before the hearing
(r 11(9)). `none` means no defence is due before the hearing. -/
def jurisdictionDefenceDeadline (aosFiled : Date) (part11ApplicationOn : Option Date) :
    Option Date :=
  match part11ApplicationOn with
  | some d => if d.num ≤ aosFiled.num + 28 then none else some (aosFiled + 28)
  | none => some (aosFiled + 28)

/-- Para 2.33: an agreed extension of the time for the defence of no more
than 14 days, which does not require the CMC date to move, evidenced in
writing with brief reasons and notified to the court. -/
abbrev agreedDefenceExtensionOk (days : Nat) (movesFixedCMC inWritingWithReasons notified : Bool) :
    Prop :=
  days ≤ 14 ∧ movesFixedCMC = false ∧ inWritingWithReasons = true ∧ notified = true

/-- Para 2.34: any reply and defence to counterclaim within 14 days after the
defence. -/
abbrev replyInTime (cal : Calendar) (defenceServed reply : Date) : Prop :=
  withinDaysAfter cal 14 defenceServed reply

/-- Paras 2.30–2.32: the defence. -/
structure Defence where
  /-- 2.30(a) whether the scheme is agreed to be appropriate and, if not,
  why not. -/
  statesSchemeView : Bool
  /-- 2.30(b) a summary and the issues, if different. -/
  summaryIfDifferent : Bool
  pages : Nat
  longerPermitted : Bool
  /-- 2.32 any additional core documents. -/
  additionalCoreDocuments : Bool
  deriving DecidableEq, Repr

def Defence.complies (d : Defence) : Bool :=
  d.statesSchemeView && d.summaryIfDifferent && (decide (d.pages ≤ 20) || d.longerPermitted) &&
    d.additionalCoreDocuments

/-! ## Paras 2.35–2.38: the CMC -/

/-- Para 2.38: what the court does at the CMC. -/
structure CMCOrders where
  reviewIssues : Bool
  approveListOfIssues : Bool
  considerADR : Bool
  directionsForTrial : Bool
  /-- (e) the trial date, unless already fixed. -/
  trialDate : Date
  /-- (e) the trial length in days, including reading time. -/
  trialDays : Nat
  /-- (f) a date for a pre-trial review. -/
  ptrFixed : Bool
  deriving DecidableEq, Repr

/-- Para 2.38(e): the trial date should be not more than 8 months after the
CMC, with a trial of not more than 4 days including reading time. -/
abbrev trialTimetableOk (cmc : Date) (o : CMCOrders) : Prop :=
  o.trialDate.num ≤ (cmc.addMonths 8).num ∧ o.trialDays ≤ maxTrialDays

/-! ## Paras 2.39–2.43: disclosure -/

/-- Para 2.39: rr 31.5(2) and 31.7 do not apply. -/
def disappliedDisclosureRules : List String := ["31.5(2)", "31.7"]

/-- Para 2.40: a request for disclosure is written to the other party not
less than 14 days before the CMC. -/
abbrev disclosureRequestInTime (cal : Calendar) (cmc request : Date) : Prop :=
  atLeastDaysBefore cal 14 cmc request

/-- Para 2.42(a): the disclosure list is served within 4 weeks of the CMC. -/
abbrev disclosureListInTime (cal : Calendar) (cmc served : Date) : Prop :=
  withinDaysAfter cal 28 cmc served

/-- Para 2.42(b)–(c): the default disclosure list and statement. -/
structure DisclosureList where
  /-- (b)(i) documents relied on. -/
  reliedOn : Bool
  /-- (b)(ii) documents requested under para 2.40 that were agreed or
  ordered. -/
  agreedOrOrdered : Bool
  /-- (a) copies served of every listed document whose inspection is not
  objected to. -/
  copiesServed : Bool
  /-- (c) a disclosure statement describing the steps taken to locate the
  documents agreed or ordered. -/
  statement : Bool
  deriving DecidableEq, Repr

def DisclosureList.complete (l : DisclosureList) : Bool :=
  l.reliedOn && l.agreedOrOrdered && l.copiesServed && l.statement

/-- Para 2.40: for a CMC on Monday 7 June 2027, the request must be written
on or before Sunday 23 May 2027, 14 clear days before. -/
example : disclosureRequestInTime Calendar.englandWales (Date.ofYMD 2027 6 7)
    (Date.ofYMD 2027 5 23) := by decide
example : ¬ disclosureRequestInTime Calendar.englandWales (Date.ofYMD 2027 6 7)
    (Date.ofYMD 2027 5 24) := by decide

/-! ## Paras 2.44–2.50: witnesses, experts, applications, extensions -/

/-- Para 2.44: witness statements stand as evidence in chief unless
otherwise ordered, and should not exceed 25 pages without good reason. -/
def witnessStatementLengthOk (pages : Nat) (goodReason : Bool) : Bool :=
  decide (pages ≤ 25) || goodReason

/-- Para 2.48(b): the respondent answers in writing within 7 days of service
of the application notice. -/
abbrev answerInTime (cal : Calendar) (served answer : Date) : Prop :=
  withinDaysAfter cal 7 served answer

/-- Para 2.48(c): the applicant replies within 2 business days of service of
the response. -/
abbrev applicantReplyInTime (cal : Calendar) (responseServed reply : Date) : Prop :=
  withinDaysAfter cal 2 responseServed reply

/-- Para 2.48(e): applications are dealt with without a hearing unless the
court considers a hearing necessary; the CMC and pre-trial review are
hearings. -/
def withoutHearing (isCMCOrPTR courtConsidersHearingNecessary : Bool) : Bool :=
  !isCMCOrPTR && !courtConsidersHearingNecessary

/-- Para 2.49: time limits may be extended by agreement by up to 7 days;
beyond that only by order of the court for good reason.

[QA pd57ab-para2-49] The page reads "such time limits many only be
extended"; the model reads "may". -/
abbrev extensionOk (days : Nat) (byAgreement byOrderForGoodReason : Bool) : Prop :=
  (byAgreement = true ∧ days ≤ 7) ∨ byOrderForGoodReason = true

/-- Para 2.49: an agreed extension of up to 7 days needs no order. -/
abbrev extensionByAgreementOk (days : Nat) : Prop := extensionOk days true false

theorem eight_days_needs_order : ¬ extensionOk 8 true false := by decide

/-! ## Paras 2.51–2.59: trial, judgment and costs -/

/-- Para 2.55: the court will endeavour to hand down judgment within six
weeks of the trial or, if later, final written submissions. -/
def judgmentTarget (trialEnded : Date) (finalSubmissions : Option Date) : Date :=
  match finalSubmissions with
  | some s => if trialEnded.num ≤ s.num then s + 42 else trialEnded + 42
  | none => trialEnded + 42

/-- Para 2.56: r 3.12 (costs management) does not apply unless the parties
agree. -/
def costsManagementApplies (partiesAgree : Bool) : Bool := partiesAgree

/-- Para 2.57: costs schedules are filed and exchanged within 21 days of the
end of the trial, unless the court orders another period. -/
abbrev costsSchedulesInTime (cal : Calendar) (trialEnded filed : Date) (orderedDays : Option Nat) :
    Prop :=
  withinDaysAfter cal (orderedDays.getD 21) trialEnded filed

/-- Para 2.59: save in exceptional circumstances, the court assesses the
costs summarily, and rr 44.2(8), 44.7(1)(b) and Part 47 do not apply. -/
inductive Assessment
  | summary
  | detailed
  deriving DecidableEq, Repr

def assessment (exceptional : Bool) : Assessment :=
  if exceptional then .detailed else .summary

/-! ## Para 3: the Flexible Trials Scheme -/

/-- Paras 3.6–3.7: adoption, and any variation of the procedure, is agreed
before the first CMC and the court is told. -/
abbrev adoptedInTime (agreedOn firstCMC : Date) (courtInformed : Bool) : Prop :=
  agreedOn.num < firstCMC.num ∧ courtInformed = true

/-- Para 3.9: the standard directions of the Flexible Trials Procedure. -/
structure FlexibleDirections where
  /-- (a) disclosure of documents relied on and those known to fall within
  r 31.6(b) or (c), without a search. -/
  limitedDisclosure : Bool
  /-- (c) witness evidence is given by written statements, and oral
  evidence is limited. -/
  writtenWitnessEvidence : Bool
  /-- (d) expert evidence is given by written reports, and oral evidence is
  limited. -/
  writtenExpertEvidence : Bool
  /-- (e) submissions are made in writing, and oral submissions and
  cross-examination are time-limited. -/
  writtenSubmissions : Bool
  deriving DecidableEq, Repr

def FlexibleDirections.standard : FlexibleDirections := ⟨true, true, true, true⟩

/-- Paras 3.8–3.9: where the scheme is adopted, the court gives the standard
directions as varied by agreement, unless there is good reason otherwise. -/
def directionsGiven (adopted goodReasonOtherwise : Bool) (agreed : Option FlexibleDirections) :
    Option FlexibleDirections :=
  if adopted && !goodReasonOtherwise then some (agreed.getD .standard) else none

/-- Paras 3.4 and 3.9(f): where an issue is to be decided on written
evidence, a party need not put its case on that issue to the other side's
witnesses; on oral evidence, only the principal parts, unless the court
directs otherwise. -/
inductive PuttingCase
  | notNecessary
  | principalParts
  deriving DecidableEq, Repr

def puttingCase (writtenEvidence : Bool) : PuttingCase :=
  if writtenEvidence then .notNecessary else .principalParts

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 1.4: the break is ten days long. Of the twelve days from 23 December
2027 to 3 January 2028, ten fall in it. -/
example : ((List.range 12).filter (fun i => isChristmasBreak (ymd 2027 12 23 + i))).length = 10 := by
  decide

/-- Para 1.4: an order made on Monday 20 December 2027 gives 7 days. Without
the exclusion the last day would be Monday 27 December 2027; with it, the
days counted are 21–23 December and 3–6 January, so the last day is
Thursday 6 January 2028. -/
example : lastDayWithin ew 7 (ymd 2027 12 20) = some (ymd 2027 12 27) := by decide
example : stsLastDayWithin ew 7 (ymd 2027 12 20) = some (ymd 2028 1 6) := by decide

/-- [QA pd57ab-para2-29] Where the claim form and particulars are served on
Monday 7 June 2027 and the acknowledgment is filed on Monday 21 June 2027,
the defence must be filed by Monday 5 July 2027 (r 15.4(1)(b)) but need not
be served until Monday 19 July 2027 (para 2.29). -/
example : defenceFilingDeadline (ymd 2027 6 7) 0 = ymd 2027 7 5 ∧
    defenceServiceDeadline (ymd 2027 6 21) 0 = ymd 2027 7 19 := by decide

/-- Para 2.48(c): a response served on Friday 23 April 2027 must be answered
by Tuesday 27 April 2027 (the weekend does not count). -/
example : applicantReplyInTime ew (ymd 2027 4 23) (ymd 2027 4 27) := by decide
example : ¬ applicantReplyInTime ew (ymd 2027 4 23) (ymd 2027 4 28) := by decide

/-- Para 2.25: with the acknowledgment due on Monday 15 March 2027, the CMC
may not be before Monday 7 June 2027. -/
example : cmcNotTooEarly (ymd 2027 3 15) (ymd 2027 6 7) ∧
    ¬ cmcNotTooEarly (ymd 2027 3 15) (ymd 2027 6 6) := by decide

/-- Para 2.38(e): after a CMC on Monday 7 June 2027 the trial should be no
later than Monday 7 February 2028. -/
example : (ymd 2027 6 7).addMonths 8 = ymd 2028 2 7 := by decide

/-- Para 2.55: a trial ending on Friday 9 July 2027, with final written
submissions on Friday 23 July, has a target for judgment of Friday
3 September 2027. -/
example : judgmentTarget (ymd 2027 7 9) (some (ymd 2027 7 23)) = ymd 2027 9 3 := by decide

/-- The weekdays named above. -/
example : (ymd 2027 12 20).weekday = .monday ∧ (ymd 2027 12 27).weekday = .monday ∧
    (ymd 2028 1 6).weekday = .thursday ∧ (ymd 2027 6 21).weekday = .monday ∧
    (ymd 2027 3 15).weekday = .monday ∧ (ymd 2027 7 5).weekday = .monday ∧
    (ymd 2027 7 19).weekday = .monday ∧ (ymd 2027 4 23).weekday = .friday ∧
    (ymd 2027 4 27).weekday = .tuesday ∧ (ymd 2027 6 7).weekday = .monday ∧
    (ymd 2027 5 23).weekday = .sunday ∧ (ymd 2028 2 7).weekday = .monday ∧
    (ymd 2027 7 9).weekday = .friday ∧ (ymd 2027 7 23).weekday = .friday ∧
    (ymd 2027 9 3).weekday = .friday := by decide

end PD57AB
end CPR
