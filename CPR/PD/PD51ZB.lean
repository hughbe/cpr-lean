import CPR.Part51.Main
import CPR.Part15.Defence
import CPR.Part26.Procedure
import CPR.Part40.Main
import CPR.Part03.Costs

/-!
# Practice Direction 51ZB: The Damages Claims Pilot

Supplements CPR Part 51 (a pilot scheme under r 51.2), with Parts 7, 10, 12,
15, 26, 28, 29, 38, 40 and 42 and Practice Directions 2E, 7A, 28 and 29.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part51/practice-direction-51zb-the-damages-claims-pilot>,
page "Updated: Thursday, 21 March 2024", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026)
through the Part files; the practice directions it refers to (PD 2A, 2E,
3C, 7A, 26, 28, 29, 40B, 49C, 57AA) are read from their justice.gov.uk
pages as served on 18 December 2026.

| Para       | Subject                                                     | Status |
|------------|-------------------------------------------------------------|--------|
| 1.1        | Definitions; the notification longstop date                 | formalised (`longstop`, linked to `Part07.lastDayForStep`) |
| 1.2–1.3    | The pilot, in the County Court, 28 May 2021 to 6 April 2027 | formalised (`pilot` as a `Part51.TemporaryPD`) |
| 1.4–1.4A   | Precedence until transfer; PD 49C disapplied                | formalised |
| 1.5        | Guidance and specifications not part of the PD              | structural |
| 1.6        | Conditions for using the DCP                                | formalised (`Conditions.met`) |
| 1.7        | Deadlines on weekends and public holidays                   | formalised (`extend`) |
| 1.8–1.8A   | Statements of truth; uploading as filing and service        | formalised |
| 1.9        | Represented defendants: registration and notification      | formalised |
| 2          | Starting a claim; issue; limitation                         | formalised (`broughtOn`) |
| 3.1–3.9    | Notifying the claim and its details (represented defendant) | formalised |
| 3.10–3.11  | Unrepresented defendant: paper service; transfer            | formalised |
| 3.12       | Two defendants, one unrepresented                           | structural |
| 3.13–3.15  | Notifying service; notice of representation; extensions     | formalised (as transfer triggers) |
| 4          | Automatic dismissal for failure to notify                   | formalised |
| 5          | Acknowledgement of the claim                                | formalised (linked to `Part10.deadline`) |
| 6.1–6.5    | Response; agreed extension; admission or counterclaim       | formalised (linked to `Part15.deadline`) |
| 6.6        | Default judgment through the DCP                            | formalised |
| 6.7        | Automatic dismissal after 6 months                          | formalised |
| 6A         | Settlement and discontinuance                               | formalised |
| 7.1–7.5    | Hearing information; r 26.6 disapplied; budgets             | formalised (linked to Part 26 and r 3.13) |
| 7.6        | Fast track: trial readiness certificates; notice of trial   | formalised |
| 7.6A–7.7   | Pre-trial checklists on the other tracks; bundles           | structural |
| 7A         | Applications                                                | formalised (linked to r 40.6(7)) |
| 8–8A       | Transfer out of the DCP; notices of change                  | formalised |
| 9          | Fees                                                        | formalised |
| 10         | Timing of submissions; failures of the DCP                  | formalised |

Counts: 23 formalised, 0 partial, 3 structural, 0 omitted.

## Source check

The rules cited are current on legislation.gov.uk to 14 December 2026:
r 7.5(1) (claim form served before midnight on the calendar day four months
after issue), r 10.3, r 15.4–15.5, r 12.11, r 21.1(2)(d), r 25.1(1),
r 26.4(1), r 3.13(1), rr 28.4–28.5, 29.6–29.7, r 38.3(5), r 38.5(1),
r 40.6(7)(c), r 42.2(2)(a), r 45.64. PD 2E para 1.2(b), PD 3C para 1,
PD 7A para 6.1, PD 28 paras 6.1, 7.2 and 9.4, PD 29 paras 8.1–8.4 and 9.2,
PD 40B para 3.4(3) and PD 49C para 3.1(5) say what PD 51ZB says they say.
Points in the text:

* [QA pd51zb-para1-1] The definition of "DCP postal address" lists "(b)" and
  "(c)" with no "(a)".
* [QA pd51zb-para1-6-3-a] Para 1.6(3)(a) begins "(a) “(a) the claim is …",
  with a repeated letter and an opening quotation mark that is never closed;
  para 2.1(1)(c) ends "Civil Proceedings Fees Order 2008.”." with a closing
  mark that has no opening one.
* [QA pd51zb-para1-6-3-bd] Para 1.6(3)(bd) excludes Other Remedy claims of
  "the type of specialist work undertaken by the Business and Property
  Courts in accordance with paragraph 4.2 of Practice Direction 57AA". PD
  57AA is headed "Business and Property Division"; its para 4.2 lists
  routine claims that "must not be started in the Business and Property
  Division", and para 4.1 is the paragraph on specialist work in the County
  Court. The limb also ends with an unmatched ")" (`Conditions`).
* [QA pd51zb-para3-11] Para 3.11(1) refers to "sub-paragraphs (1A) and
  1(B)" and (1A)(b)(i) ends "and;". Para 3.11(1B) says how a claimant
  "complies with paragraph 3.6(1) (notification of details of claim)", but
  para 3.6(1) is the duty to provide the details through the DCP; the duty
  to notify them is para 3.9(1), to which para 4.3(1) links para 3.11(1B)(b)
  (`paperDetailsDeadline`).
* [QA pd51zb-para3-14] The note to para 3.14 says "Paragraph 8.7 sets out
  how else notice of change of representation can be given". There is no
  para 8.7 (paras 8.5 and 8.6 are omitted); the provision is para 8A.1,
  printed "8.A1".
* [QA pd51zb-para4-1] Paras 4.1(1) and 4.3(1) refer to "sub-section 3B".
  Section 3 has a "Sub-section B" (paras 3.10–3.11); there is no
  sub-section 3B.
* [QA pd51zb-para7-4] Para 7.4(c) says that "an order will be made under
  CPR 26.4(9)". r 26.4(9) provides for a further notice and for the
  statement of case to be struck out "without further order of the court";
  it provides for no order. The orders listed in r 26.4(10) are available
  only in claims to which r 26.2 applies, which are High Court claims
  (`Para7_4`).
* [QA pd51zb-para7-6a] Para 7.6A has no sub-paragraph "(1)", and the page
  prints the stray numbers "12" and "13" (page numbers of a printed copy)
  as paragraphs between its sub-paragraphs. Para 7.6A(5)(b)(i) ends "; and"
  although (ii) and (iii) follow it.
* [QA pd51zb-para8-4] Para 8.4 treats a party's DCP questionnaire or hearing
  information after transfer as "their completed directions questionnaire
  form N180". Form N180 is the small claims questionnaire (PD 51ZC para 4.2;
  PD 26 para 2(1) names Forms N180 and N181). A DCP claim may be suitable
  for the fast, intermediate or multi-track (paras 6.5(1)(b), 7.1(1)(b)),
  for which the questionnaire is Form N181.
* [QA pd51zb-para10-1] Para 10.1(4)(c) refers to time limits imposed "in
  “directions” (as defined)". No definition of "directions" appears in the
  practice direction (`submittedOn`).
* [QA pd51zb-contents] The contents table gives Section 8A as "Paragraph
  8A.1"; the body numbers the paragraph "8.A1". The table also prints "Trial
  readinesscertificate" and "legaladvisers".

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)). Most
time limits of PD 51ZB are fixed times on stated days ("4pm on the 14th day
after"), which para 1.7 moves to the next business day when they fall on a
weekend or public holiday. The notification longstop date is not moved.

Modelling choice: the periods that PD 51ZB states in days or weeks without a
time of day (paras 1.9(2)(a), 5.1(4), 6A.1(2), 7.6(3)–(4) and 7A.1A(3)(a))
are computed under r 2.8 with `withinDaysAfter` and `atLeastDaysBefore`.
Para 1.7 speaks of a limit that falls "at 4pm" or "at midnight", and the
model does not apply it to these periods.
-/

namespace CPR
namespace PD51ZB

open Date Part02 Calendar Part06

abbrev ymd := Date.ofYMD
abbrev ew := Calendar.englandWales

/-! ## Times -/

/-- 4pm, in minutes after midnight. -/
def fourPm : Nat := 16 * 60

/-- Midnight at the end of a day, in minutes after its start. -/
def endOfDay : Nat := 24 * 60

/-- A single number ordering instants. Midnight at the end of one day and
midnight at the start of the next have the same key. -/
def key (i : Instant) : Nat := i.date.num * (24 * 60) + i.minute

/-- `a` is no later than `b`. -/
abbrev atOrBefore (a b : Instant) : Prop := key a ≤ key b

/-- The earlier of two instants. -/
def earlier (a b : Instant) : Instant := if key a ≤ key b then a else b

/-- Para 1.7(a)–(b): a time limit (other than the notification longstop date)
that falls on a weekend or public holiday (Christmas Day, Good Friday or a
bank holiday) moves to the same time on the next business day. -/
def extend (cal : Calendar) (i : Instant) : Instant :=
  if cal.isBusinessDay i.date then i
  else match cal.nextBusinessDayAfter i.date with
    | some d => ⟨d, i.minute⟩
    | none => i

/-- A time limit is never brought forward by para 1.7. -/
theorem extend_ge (cal : Calendar) (i : Instant) : key i ≤ key (extend cal i) := by
  unfold extend
  cases hb : cal.isBusinessDay i.date with
  | true => exact Nat.le_refl _
  | false =>
    cases hd : cal.nextBusinessDayAfter i.date with
    | none => exact Nat.le_refl _
    | some d =>
      have h1 := Part06.findAfter_ge cal.isBusinessDay Calendar.defaultFuel 0 i.date d hd
      show i.date.num * (24 * 60) + i.minute ≤ d.num * (24 * 60) + i.minute
      exact Nat.add_le_add_right (Nat.mul_le_mul_right _ (by omega)) _

/-- "4pm on the `n`th day after `d`", moved under para 1.7. -/
def fourPmDayAfter (cal : Calendar) (n : Nat) (d : Date) : Instant :=
  extend cal ⟨d + n, fourPm⟩

/-! ## Para 1: scope -/

/-- Para 1.1: the notification longstop date is 12 midnight at the end of the
calendar day four months after the date of issue. It is the r 7.5(1) date
(`Part07.lastDayForStep`) and, under para 1.7, it is never moved. -/
def longstop (issued : Date) : Date := Part07.lastDayForStep issued

def longstopInstant (issued : Date) : Instant := ⟨longstop issued, endOfDay⟩

/-- Para 1.3: the pilot runs from 28 May 2021 until 6 April 2027. -/
def pilotPeriod : Part51.Period := ⟨ymd 2021 5 28, ymd 2027 4 6⟩

/-- Para 1.2(2): the pilot applies in the County Court. -/
inductive Court
  | countyCourt
  | other
  deriving DecidableEq, Repr

/-- The provisions the pilot modifies (para 1.4: any provision of the Rules
or practice directions that conflicts with it). -/
inductive Provision
  | conflicting
  | other
  deriving DecidableEq, Repr

/-- Paras 1.2–1.4: the pilot as a practice direction under r 51.2. The date
it was made is a parameter. -/
def pilot (made : Date) : Part51.TemporaryPD Court Provision where
  ground := .pilot
  purpose := ⟨true, false⟩
  made := made
  periods := [pilotPeriod]
  courts := fun c => c == .countyCourt
  provides := fun
    | .conflicting => .modified
    | .other => .unchanged

/-- Para 1.4: the practice direction governs a claim only until it is
transferred out of the DCP, and transfer does not affect steps already
taken. -/
def governs (transferredOut : Bool) : Bool := !transferredOut

/-- Para 1.4A: PD 49C does not apply to a DCP claim under s 140B(2)(a) of the
Consumer Credit Act 1974 (PD 49C para 3.1(5)). -/
def pd49CApplies (dcpClaim s140B2a : Bool) : Bool := !(dcpClaim && s140B2a)

/-! ## Para 1.6: conditions for using the DCP -/

/-- Para 1.1: the remedies a DCP claim may include. -/
inductive Remedy
  /-- Damages only. -/
  | damagesOnly
  /-- Damages with an Other Remedy (an injunction, a declaration,
  rescission or specific performance). -/
  | damagesAndOther
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Para 1.6(3): the conditions. Each `Bool` is `true` when the condition is
met. -/
structure Conditions where
  /-- (a) damages only, or damages with an Other Remedy. -/
  remedy : Remedy
  /-- (b) the claim would not ordinarily follow Part 8. -/
  notPart8 : Bool
  /-- (ba) not a claim that could be started through the Production Centre
  (PD 7B). -/
  notProductionCentre : Bool
  /-- (bb) not a claim that could be started on Money Claim Online
  (PD 7C). -/
  notMCO : Bool
  /-- (bc) no application for an interim remedy before or at issue. -/
  noInterimRemedyAtIssue : Bool
  /-- (bd) with an Other Remedy, not specialist Business and Property work
  [QA pd51zb-para1-6-3-bd]. Modelling choice: read as the specialist work
  described in PD 57AA para 4.1; the reference to para 4.2 is not
  followed. -/
  notBPDSpecialist : Bool
  /-- (c) not a Consumer Credit Act 1974 claim, other than under
  s 140B(2)(a). -/
  notCCA : Bool
  /-- (d) the claimant is legally represented. -/
  claimantRepresented : Bool
  /-- (e) an individual claimant is 18 or over, or has a litigation friend
  (with a statement of suitability). -/
  claimantAdultOrFriend : Bool
  /-- (f) the claimant is not a protected party (r 21.1(2)(d)). -/
  claimantNotProtected : Bool
  /-- (g) the issue fee is paid in full. -/
  feePaid : Bool
  /-- (ga) no application for fee remission before submitting. -/
  noRemission : Bool
  /-- (h) conducted in English. -/
  english : Bool
  /-- (i) no civil proceedings order, all proceedings order or civil
  restraint order against the claimant. -/
  noRestraint : Bool
  /-- (j) the claimant believes the defendant has an address for service in
  England and Wales, is 18 or over, is not a protected party and is not the
  Crown. -/
  defendantOk : Bool
  /-- (k) PD 27B does not apply. -/
  notPD27B : Bool
  /-- (l) the number of claimants. -/
  claimants : Nat
  /-- (l) the number of defendants. -/
  defendants : Nat
  deriving DecidableEq, Repr

/-- Para 1.6(3)(l): one claimant against one or two defendants, or two
claimants against one defendant. -/
def partiesOk (claimants defendants : Nat) : Bool :=
  (claimants == 1 && (defendants == 1 || defendants == 2)) || (claimants == 2 && defendants == 1)

/-- Para 1.6(3): all the conditions are met. -/
def Conditions.met (c : Conditions) : Bool :=
  (c.remedy == .damagesOnly || (c.remedy == .damagesAndOther && c.notBPDSpecialist))
    && c.notPart8 && c.notProductionCentre && c.notMCO && c.noInterimRemedyAtIssue
    && c.notCCA && c.claimantRepresented && c.claimantAdultOrFriend && c.claimantNotProtected
    && c.feePaid && c.noRemission && c.english && c.noRestraint && c.defendantOk && c.notPD27B
    && partiesOk c.claimants c.defendants

/-- Para 1.6(2): where the conditions are met, the DCP must be used. -/
def mustUseDCP (c : Conditions) : Bool := c.met

/-- Para 1.6(3)(d): a claimant acting in person is never within the pilot. -/
theorem litigant_in_person_outside (c : Conditions) (h : c.claimantRepresented = false) :
    c.met = false := by
  simp [Conditions.met, h]

/-- Para 1.6(3)(l): two claimants against two defendants are outside the
pilot. -/
theorem two_against_two (c : Conditions) (h1 : c.claimants = 2) (h2 : c.defendants = 2) :
    c.met = false := by
  simp [Conditions.met, partiesOk, h1, h2]

/-! ## Paras 1.8–1.9: statements of truth, uploading, notice to a represented defendant -/

/-- Para 1.8: a statement of truth for a document uploaded to the DCP is
signed by typing the name or ticking the checkbox. -/
def signedForDCP (typedName ticked : Bool) : Bool := typedName || ticked

/-- Para 1.8A(2)–(3): a document that can be uploaded may only be served by
uploading it, and service is deemed at the moment the DCP sends its
notification to the party served. -/
def deemedServed (notificationSent : Instant) : Instant := notificationSent

/-- Para 1.9(2): the conditions under which the defendant's representative
must register and the claim is notified through the DCP. -/
abbrev para1_9Applies (cal : Calendar) (intentionNotice claimStarted : Date)
    (defendantInstructedRep : Bool) : Prop :=
  atLeastDaysBefore cal 14 claimStarted intentionNotice ∧ defendantInstructedRep = true

/-! ## Para 2: starting a claim -/

/-- Para 2.2(4): a DCP claim is "brought" for the Limitation Act 1980 when it
is issued; PD 7A para 6.1, under which a claim is brought on the earlier day
the claim form was received, does not apply. -/
def broughtOn (dcp : Bool) (received issued : Date) : Date :=
  if dcp then issued else if received.num ≤ issued.num then received else issued

/-- A DCP claim is never brought earlier than it would be under PD 7A
para 6.1. -/
theorem dcp_brought_no_earlier (r i : Date) : (broughtOn false r i).num ≤ (broughtOn true r i).num := by
  show (if r.num ≤ i.num then r else i).num ≤ i.num
  split
  · assumption
  · exact Nat.le_refl _

/-! ## Paras 3–4: notifying the claim and its details -/

/-- Paras 3.4 and 4.1: the claim is notified in time if notified on or before
the longstop day (before midnight at its end). This is r 7.5(1)'s test. -/
abbrev claimNotifiedInTime (issued notified : Date) : Prop :=
  Part07.stepInTime issued notified

/-- Para 3.9: the details must be notified by 4pm on the 14th day after the
claim was notified (moved under para 1.7), and in any case by the longstop
date. -/
def detailsDeadline (cal : Calendar) (issued claimNotified : Date) : Instant :=
  earlier (fourPmDayAfter cal 14 claimNotified) (longstopInstant issued)

/-- The details deadline is never after the longstop. -/
theorem detailsDeadline_le_longstop (cal : Calendar) (i n : Date) :
    atOrBefore (detailsDeadline cal i n) (longstopInstant i) := by
  unfold detailsDeadline earlier atOrBefore
  split <;> omega

/-- Para 3.11(1B)(b) [QA pd51zb-para3-11]: where Sub-section B applies, the
court must be notified of paper service of the details before the earlier of
4pm on the 14th day after that service and the longstop date. The same form
of deadline applies to the claim form under para 3.11(1A)(b). -/
def paperDetailsDeadline (cal : Calendar) (issued servedOn : Date) : Instant :=
  earlier (fourPmDayAfter cal 14 servedOn) (longstopInstant issued)

/-- Paras 4.1(1) and 4.3(1): the claim is dismissed automatically if the
claim or its details are not notified in time [QA pd51zb-para4-1], unless
the parties' agreed extension was notified to the court in time, in which
case the claim is transferred out (paras 4.1(2), 4.3(2)). -/
inductive NotificationOutcome
  | continues
  | dismissed
  | transferredOut
  deriving DecidableEq, Repr

def notificationOutcome (inTime agreedExtensionNotified : Bool) : NotificationOutcome :=
  if inTime then .continues else if agreedExtensionNotified then .transferredOut else .dismissed

/-- Para 3.11(2)–(3): what follows paper service of the details on an
unrepresented defendant, at the end of the 14 days. -/
def subsectionBOutcome (paperNotificationFromDefendant representationNotice : Bool) :
    NotificationOutcome :=
  if paperNotificationFromDefendant then .transferredOut
  else if representationNotice then .continues
  else .transferredOut

/-- Para 3.11(3): an unrepresented defendant who does nothing takes the claim
out of the DCP; it never stays in the pilot by default. -/
theorem silent_defendant_transferred : subsectionBOutcome false false = .transferredOut := rfl

/-! ## Para 5: acknowledgement -/

/-- Para 5.2: the time for acknowledging the claim ends at 4pm on the 14th day
after notification of the details. -/
def ackDeadline (cal : Calendar) (details : Date) : Instant := fourPmDayAfter cal 14 details

/-- Para 5.2 and r 10.3(1)(a): on a business day, the last day for
acknowledging is the day r 10.3 gives where the particulars are served on the
day the details are notified. -/
theorem ack_matches_r10_3 (cal : Calendar) (cf details : Date)
    (h : cal.isBusinessDay (details + 14) = true) :
    (ackDeadline cal details).date = Part10.deadline cf (.servedLater details) := by
  simp [ackDeadline, fourPmDayAfter, extend, h, Part10.deadline, Part10.periodStart]

/-- Para 5.1(4): a jurisdiction challenge must be made within 14 days after
acknowledging, as under r 11(4). -/
abbrev jurisdictionChallengeInTime (cal : Calendar) (acknowledged applied : Date) : Prop :=
  withinDaysAfter cal 14 acknowledged applied

/-! ## Para 6: the response -/

/-- Para 6.2(1): at most one agreed extension, of 28 days. -/
def agreedExtensionDays (agreed : Bool) : Nat := if agreed then 28 else 0

/-- Para 6.3(a)–(c): the response deadline, 4pm on the 14th day after the
details (28th if acknowledged), plus any agreed extension, moved under para
1.7.

Modelling choice: para 6.2(1) allows one agreed extension "of 28 days" and
para 6.3(c) refers to the "date stated on the DCP" after the agreement. The
model adds the 28 days to the 14th or 28th day and applies para 1.7 once, to
the resulting day. -/
def responseDeadline (cal : Calendar) (details : Date) (acknowledged agreedExtension : Bool) :
    Instant :=
  fourPmDayAfter cal (Part15.period acknowledged + agreedExtensionDays agreedExtension) details

/-- The r 15.5 extension of 28 days, the most r 15.5(1) allows. -/
def fullExtension : Part15.Extension := ⟨28, by decide, true⟩

/-- Para 6.3 and r 15.4–15.5: on a business day, the DCP response day is the
r 15.4 day for particulars served on the day the details are notified, with
the extension the parties agree under para 6.2 matching the largest r 15.5
extension. -/
theorem response_matches_r15 (cal : Calendar) (cf details : Date) (aos : Bool)
    (h : cal.isBusinessDay (details + (Part15.period aos + 28)) = true) :
    (responseDeadline cal details aos true).date =
      Part15.deadline cf (.servedLater details) aos fullExtension := by
  simp [responseDeadline, fourPmDayAfter, extend, agreedExtensionDays, h, Part15.deadline,
    Part15.particularsServed, fullExtension]

/-- Para 6.4(2): an admission or counterclaim takes the claim out of the
DCP. -/
inductive Response
  | defendAll
  | admitAllOrPart
  | counterclaim
  deriving DecidableEq, Repr

def Response.transfers : Response → Bool
  | .defendAll => false
  | _ => true

/-- Para 6.5(1): a full defence submits the defence details and the
directions questionnaire (with proposed directions if the claim appears
suitable for the fast, intermediate or multi-track). -/
structure DefenceSubmission where
  defenceDetails : Bool
  directionsQuestionnaire : Bool
  proposedDirections : Bool
  /-- 6.5(2): the information required by r 16.5. -/
  r16_5Info : Bool
  deriving DecidableEq, Repr

def DefenceSubmission.complete (d : DefenceSubmission) (track : Track) : Bool :=
  d.defenceDetails && d.directionsQuestionnaire && d.r16_5Info
    && (track == .smallClaims || d.proposedDirections)

/-- Para 6.6(3)–(4): the facts for a request for default judgment through the
DCP. -/
structure DefaultRequest where
  /-- (3)(a) no response. -/
  noResponse : Bool
  /-- (3)(b) no undisposed strike-out application by the defendant. -/
  noPendingStrikeOut : Bool
  /-- (3)(c) no undisposed summary judgment application. -/
  noPendingSummaryJudgment : Bool
  /-- (3)(d) the defendant has not satisfied the whole claim and costs. -/
  notSatisfied : Bool
  /-- (4)(a) r 12.11 would apply under Part 7. -/
  r12_11Case : Bool
  /-- (4)(aa) an Other Remedy is claimed and not abandoned. -/
  otherRemedyKept : Bool
  /-- (4)(b) a Debt Respite Scheme moratorium is in place. -/
  moratorium : Bool
  deriving DecidableEq, Repr

/-- Para 6.6(4): the cases in which default judgment needs an application. -/
def DefaultRequest.needsApplication (r : DefaultRequest) : Bool :=
  r.r12_11Case || r.otherRemedyKept || r.moratorium

/-- Para 6.6(1)–(3): judgment is entered on a DCP request. -/
def DefaultRequest.judgmentEntered (r : DefaultRequest) : Bool :=
  !r.needsApplication && r.noResponse && r.noPendingStrikeOut && r.noPendingSummaryJudgment
    && r.notSatisfied

/-- Para 6.6(4)(aa): a claimant who keeps an injunction claim cannot obtain
default judgment through the DCP. -/
theorem other_remedy_needs_application (r : DefaultRequest) (h : r.otherRemedyKept = true) :
    r.judgmentEntered = false := by
  simp [DefaultRequest.judgmentEntered, DefaultRequest.needsApplication, h]

/-- Para 6.7(1): the claim is dismissed automatically if there is no response
by midnight on the date 6 months after notification of the details (or that
time as extended), the claimant has not requested or applied for judgment,
and no para 8.1 application has been made. Para 1.7(b) moves a limit that
falls at midnight at the end of a weekend or public holiday to midnight at
the end of the next business day.

Modelling choice: "midnight on the date 6 months after" is read as midnight
at the end of that date. -/
def sixMonthLimit (cal : Calendar) (details : Date) : Instant :=
  extend cal ⟨details.addMonths 6, endOfDay⟩

def automaticallyDismissed (cal : Calendar) (now : Instant) (details : Date)
    (responded judgmentSought transferApplied : Bool) : Bool :=
  decide (key (sixMonthLimit cal details) < key now) && !responded && !judgmentSought
    && !transferApplied

/-! ## Para 6A: settlement and discontinuance -/

/-- Para 6A.1(2): the defendant objects in time if it contacts the court
within 19 days after the court's notification. -/
abbrev settlementObjectionInTime (cal : Calendar) (notified contacted : Date) : Prop :=
  withinDaysAfter cal 19 notified contacted

/-- Para 6A.2(3): discontinuance through the DCP is available with two parties,
or where both claimants (or one claimant against both defendants) discontinue
to the same extent. Otherwise the notice is filed on paper and the claim is
transferred out (6A.2(1)–(2)). -/
def discontinueInDCP (parties : Nat) (sameExtent : Bool) : Bool :=
  parties == 2 || (parties > 2 && sameExtent)

/-! ## Para 7: initial case management -/

/-- Para 7.1: the claimant gives hearing information before 4pm on the 28th
day after notification of the response. -/
def hearingInfoDeadline (cal : Calendar) (responseNotified : Date) : Instant :=
  fourPmDayAfter cal 28 responseNotified

/-- Para 7.2: r 26.6 does not apply to a DCP claim, so neither the rule nor
the rule as modified by the PD 51ZE pilot refers it to mediation. -/
abbrev referredToMediation (dcp : Bool) (m : Part26.PilotMediationFacts) : Prop :=
  dcp = false ∧ m.referredUnderPilot

/-- A specified-sum small claim that PD 51ZE refers to mediation is not
referred if it is a DCP claim (para 7.2 with para 1.4). -/
theorem dcp_not_referred (m : Part26.PilotMediationFacts) : ¬ referredToMediation true m := by
  intro ⟨h, _⟩; cases h

example : referredToMediation false Part26.debtClaim2025 := by decide
example : ¬ referredToMediation true Part26.debtClaim2025 := by decide

/-- Para 7.4: the consequences of a claimant's failure to comply with para
7.1 in time [QA pd51zb-para7-4]. -/
structure Para7_4 where
  /-- (a) transfer out of the DCP to a County Court hearing centre. -/
  transferred : Bool
  /-- (b) treated as a failure to comply with a notice under r 26.4(1). -/
  treatedAsR26_4Default : Bool
  /-- (c) "an order will be made under CPR 26.4(9)". r 26.4(9) provides a
  further 7-day notice and an automatic strike-out, and no order; this field
  records whether the r 26.4(9) steps were taken. -/
  r26_4_9Steps : Bool
  deriving DecidableEq, Repr

/-- Para 7.5: where Section II of Part 3 applies, budgets are filed 21 days
before the first CMC whatever the value of the claim (r 3.13(1)(a) is
disapplied). -/
def budgetTimeDCP (_statedValue : Option Nat) : Part03.CostsManagement.BudgetTime :=
  .before21DaysOfFirstCMC

/-- Para 7.5 changes the r 3.13(1) result only for claims stated at under
£50,000. -/
theorem budget_time_changes_below_50k :
    Part03.CostsManagement.budgetTime (some 40000) = .withDirectionsQuestionnaire ∧
      budgetTimeDCP (some 40000) = .before21DaysOfFirstCMC := by decide

/-- Para 7.6(3): trial readiness certificates are submitted within 2 weeks of
the court's notice. Para 7.6(4): the court gives at least 3 weeks' notice of
the trial unless, in exceptional circumstances, it directs shorter notice. -/
abbrev readinessInTime (cal : Calendar) (notice submitted : Date) : Prop :=
  withinDaysAfter cal 14 notice submitted

abbrev trialNoticeOk (cal : Calendar) (noticeGiven trial : Date) (exceptional : Bool) : Prop :=
  exceptional = true ∨ atLeastDaysBefore cal 21 trial noticeGiven

/-! ## Para 7A: applications -/

/-- Para 7A.1(10): the applications that must be made on paper. -/
inductive PaperOnly
  /-- (a) before issue. -/
  | beforeIssue
  /-- (b) default judgment during a Mental Health Crisis Moratorium. -/
  | mentalHealthMoratorium
  /-- (ba) r 45.64 costs determination. -/
  | r45_64
  /-- (c) appeal, enforcement or insolvency. -/
  | appealEnforcementInsolvency
  /-- (d) a respondent who is not a party. -/
  | nonPartyRespondent
  /-- (e) an interim remedy before the claimant has complied with para 7.1. -/
  | earlyInterimRemedy
  deriving DecidableEq, Repr

/-- Para 7A.1(1)–(2), (10): an application must be made online when all
parties are represented and it is not one of the paper-only kinds. -/
def mustApplyOnline (allRepresented : Bool) (paperOnly : Option PaperOnly) : Bool :=
  allRepresented && paperOnly.isNone

/-- Para 7A.1(9): respondent information is due before 4pm on the 5th day
after notification of the application, unless another limit is notified. -/
def respondentInfoDeadline (cal : Calendar) (notified : Date) : Instant :=
  fourPmDayAfter cal 5 notified

/-- Para 7A.1(8): where the respondent consented before the application was
made, the application is treated as one for a consent order and r 40.6(7)(c)
(signatures) is disapplied. -/
def consentOrderFormDCP (c : Part40.ConsentOrder) (priorConsent : Bool) : Bool :=
  c.agreedTerms && c.byConsent && (priorConsent || c.signedByEach)

/-- Para 7A.1(8) removes only the signature requirement. -/
theorem dcp_consent_needs_terms (c : Part40.ConsentOrder) (h : c.byConsent = false) :
    consentOrderFormDCP c true = false := by
  simp [consentOrderFormDCP, h]

theorem dcp_consent_without_prior (c : Part40.ConsentOrder) :
    consentOrderFormDCP c false = c.formComplete := by
  simp [consentOrderFormDCP, Part40.ConsentOrder.formComplete]

/-- Para 7A.1A(3)(a): a request to reconsider a legal adviser's decision
within 7 days after notification of it. -/
abbrev reconsiderationInTime (cal : Calendar) (notified requested : Date) : Prop :=
  withinDaysAfter cal 7 notified requested

/-! ## Paras 8–8A: transfer out of the DCP -/

/-- The events on which a claim leaves the DCP. Para 8.4: it then continues as
if started under Part 7, and the DCP questionnaire or hearing information
counts as the party's directions questionnaire [QA pd51zb-para8-4]. -/
inductive TransferTrigger
  /-- 3.11(2): paper notification from an unrepresented defendant. -/
  | paperNotification
  /-- 3.11(3): no notice of representation within 14 days. -/
  | noRepresentation
  /-- 3.13(4): paper certificates of service. -/
  | paperCertificates
  /-- 3.15: an order extending notification time. -/
  | extensionOrder
  /-- 4.1(2), 4.3(2): an agreed extension notified to the court. -/
  | agreedExtension
  /-- 5.1(5): a jurisdiction challenge. -/
  | jurisdictionChallenge
  /-- 6.4(2): an admission or counterclaim. -/
  | admissionOrCounterclaim
  /-- 6A.1(3): an objection to settlement. -/
  | settlementObjection
  /-- 6A.2(2): discontinuance on paper. -/
  | paperDiscontinuance
  /-- 7.4(a): late hearing information. -/
  | lateHearingInfo
  /-- 7A.2(4): certain paper applications. -/
  | paperApplication
  /-- 8.1, 8.3A: an order, or unsuitability. -/
  | orderOrUnsuitability
  /-- 8A.1(2): a new representative not on MyHMCTS. -/
  | changeOfRepresentation
  deriving DecidableEq, Repr

/-- Para 8A.1(2) [QA pd51zb-para3-14]: a notice of change keeps the claim in
the DCP only where the new representative is registered with MyHMCTS and
has access to the DCP. -/
def staysAfterNoticeOfChange (registered hasAccess : Bool) : Bool := registered && hasAccess

/-! ## Paras 9–10: fees and the timing of submissions -/

/-- Para 9.1(2): a fee is paid in time if paid before 4pm on the day it is
due. -/
def feeInTime (due : Date) (paid : Instant) : Bool := decide (key paid < key ⟨due, fourPm⟩)

/-- The next day the court office is open after `d`. -/
def nextOpen (isOpen : Date → Bool) (d : Date) : Option Date :=
  findAfter isOpen d 0 defaultFuel

/-- Para 10.1(2)–(3), (5)–(6): the day on which a form, document or email
received at `received` is treated as submitted, while the DCP or email
software works normally. A receipt before 4pm counts that day; a receipt at
or after 4pm counts on the next day the office is open. -/
def submittedOn (isOpen : Date → Bool) (received : Instant) : Option Date :=
  if received.minute < fourPm then some received.date else nextOpen isOpen received.date

/-- Para 10.1(8): a time limit (set by the practice direction or in
"directions" [QA pd51zb-para10-1]) that expires on a day when the CNBC is
closed is met by submission before 4pm on the next open day. -/
abbrev submittedInTime (isOpen : Date → Bool) (limitDay : Date) (received : Instant) : Prop :=
  ∃ d, submittedOn isOpen received = some d ∧
    (d.num ≤ limitDay.num ∨
      (isOpen limitDay = false ∧ ∃ n, nextOpen isOpen limitDay = some n ∧ d.num ≤ n.num))

/-- Para 10.2(2): a submission attempted correctly and in time, refused only
because the DCP would not accept it, and repeated as soon as practicable, is
treated as made in time. -/
def treatedAsInTime (attemptedInTime refusedByDCPOnly repeatedPromptly : Bool) : Bool :=
  attemptedInTime && refusedByDCPOnly && repeatedPromptly

/-! ## Dated examples -/

/-- The office-open days of PD 2A para 3.2, without the extra Christmas day,
which the model omits. -/
def ewOpen : Date → Bool := ew.isBusinessDay

/-- Para 3.4, first example: a claim issued on 31 May 2021 must be notified
before midnight at the end of 30 September 2021. -/
example : longstop (ymd 2021 5 31) = ymd 2021 9 30 := by decide
/-- Para 3.4, second example: for a claim issued on 9 June 2021, the limit is
midnight at the end of Saturday 9 October 2021, and para 1.7 does not move
it. -/
example : longstop (ymd 2021 6 9) = ymd 2021 10 9 ∧ (ymd 2021 10 9).weekday = .saturday := by
  decide
/-- Para 3.4, third example: for a claim issued on 28 February 2022, the
limit is 28 June 2022. -/
example : longstop (ymd 2022 2 28) = ymd 2022 6 28 := by decide

example : claimNotifiedInTime (ymd 2021 6 9) (ymd 2021 10 9) := by decide
example : ¬ claimNotifiedInTime (ymd 2021 6 9) (ymd 2021 10 10) := by decide

/-- For a claim issued on 1 March 2027 and notified on Monday 12 April 2027,
the details are due by 4pm on Monday 26 April. -/
example : detailsDeadline ew (ymd 2027 3 1) (ymd 2027 4 12) = ⟨ymd 2027 4 26, fourPm⟩ := by decide

/-- If the same claim is notified on Thursday 24 June 2027, 4pm on 8 July
would be after the longstop date (1 July 2027), so the details are due by
midnight at the end of 1 July. -/
example : detailsDeadline ew (ymd 2027 3 1) (ymd 2027 6 24) = ⟨ymd 2027 7 1, endOfDay⟩ := by
  decide

/-- Where the details are notified on Monday 13 December 2027, 14 days later
is Monday 27 December, a bank holiday (substitute for Christmas Day), so the
acknowledgement may be given until 4pm on Wednesday 29 December (28 December
is the substitute for Boxing Day). -/
example : ackDeadline ew (ymd 2027 12 13) = ⟨ymd 2027 12 29, fourPm⟩ := by decide

/-- Where the details are notified on Monday 1 March 2027 and the claim is
acknowledged, the 28th day is Easter Monday, 29 March 2027, so para 1.7 moves
the response deadline to 4pm on Tuesday 30 March. With the agreed 28-day
extension it is 4pm on Monday 26 April 2027. -/
example : responseDeadline ew (ymd 2027 3 1) true false = ⟨ymd 2027 3 30, fourPm⟩ := by decide
example : responseDeadline ew (ymd 2027 3 1) true true = ⟨ymd 2027 4 26, fourPm⟩ := by decide

/-- Where the details are notified on 31 August 2026, the date 6 months
later is Sunday 28 February 2027, so para 1.7(b) moves the limit of para 6.7
to midnight at the end of Monday 1 March 2027. Where they are notified on
1 September 2026, the limit is midnight at the end of Monday 1 March 2027
without any move. -/
example : sixMonthLimit ew (ymd 2026 8 31) = ⟨ymd 2027 3 1, endOfDay⟩ := by decide
example : sixMonthLimit ew (ymd 2026 9 1) = ⟨ymd 2027 3 1, endOfDay⟩ := by decide
example : (ymd 2027 2 28).weekday = .sunday ∧ (ymd 2027 3 1).weekday = .monday := by decide

/-- A document uploaded at 4.30pm on Friday 5 March 2027 is treated as
submitted on Monday 8 March; one uploaded at 3.59pm counts on the Friday. -/
example : submittedOn ewOpen (Instant.at (ymd 2027 3 5) 16 30) = some (ymd 2027 3 8) := by decide
example : submittedOn ewOpen (Instant.at (ymd 2027 3 5) 15 59) = some (ymd 2027 3 5) := by decide

/-- A time limit expiring on Saturday 6 March 2027 is met by a document
received at 10am on Monday 8 March (para 10.1(8)). -/
example : submittedInTime ewOpen (ymd 2027 3 6) (Instant.at (ymd 2027 3 8) 10 0) := by decide
example : ¬ submittedInTime ewOpen (ymd 2027 3 6) (Instant.at (ymd 2027 3 8) 16 0) := by decide
example : submittedInTime ewOpen (ymd 2027 3 6) (Instant.at (ymd 2027 3 7) 10 0) := by decide

/-- [QA pd51zb-para1-1] [QA pd51zb-para1-6-3-a] [QA pd51zb-para7-6a]
[QA pd51zb-contents] The lettering, quotation marks, stray numbers and
contents entries do not change the model. A claim by one represented
claimant against two defendants, otherwise within para 1.6(3), is in the
pilot. -/
example : (Conditions.mk .damagesOnly true true true true true true true true true true true
    true true true true 1 2).met = true := by decide

/-- The weekdays named in the examples above. -/
example : (ymd 2027 4 12).weekday = .monday ∧ (ymd 2027 4 26).weekday = .monday ∧
    (ymd 2027 6 24).weekday = .thursday ∧ (ymd 2027 12 13).weekday = .monday ∧
    (ymd 2027 12 29).weekday = .wednesday ∧ (ymd 2027 3 30).weekday = .tuesday ∧
    (ymd 2027 3 5).weekday = .friday ∧ (ymd 2027 3 6).weekday = .saturday := by decide
/-- 27 and 28 December 2027 and 29 March 2027 are bank holidays. -/
example : ew.isBankHoliday (ymd 2027 12 27) = true ∧ ew.isBankHoliday (ymd 2027 12 28) = true ∧
    ew.isBankHoliday (ymd 2027 3 29) = true := by decide

end PD51ZB
end CPR
