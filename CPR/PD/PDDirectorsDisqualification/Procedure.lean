import CPR.Part02.Time
import CPR.Part06.ClaimForm
import CPR.Part08.Main

/-!
# Practice Direction: Directors Disqualification Proceedings – procedure on an application

The track (para 2), the Part 8 procedure as modified (paras 4.2, 7.1 and
27.3), the date of the first hearing (para 4.3), service of the claim form
(paras 6 and 27.5), the acknowledgment of service (para 7), evidence (paras 8
and 29), the first hearing (para 9), the trial (para 10), uncontested
disposals (para 11), the making and setting aside of orders (para 13) and
the cross-references in paras 11.1 and 29.

The module docstring of `CPR/PD/PDDirectorsDisqualification/Main.lean` has
the source, the paragraph status table and the other points in the text.
This file type-checks on its own (it imports neither `Main` nor
`Applications`) and shares the namespace `CPR.PDDirectorsDisqualification`,
using names that those files do not use.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/disqualification_proceedings>,
page "Updated: Monday, 30 January 2017", as served on 22 December 2026.

## Source check

CPR rr 8.1 to 8.4 are read on legislation.gov.uk (up to date to 18 December
2026), and rr 6.14 and 6.17 (up to date to 22 December 2026) and r 6.14 as
made. The periods in paras 4.3, 6.2, 8.4 and 8.6 are those of rr 7(1), 5(1),
6(1) and 6(2) of the Insolvent Companies (Disqualification of Unfit
Directors) Proceedings Rules 1987 ("the Disqualification Rules"), as amended
by S.I. 1999/1023, and para 13 repeats r 8 of those Rules. Points in the
text:

* [QA pddisqualification-para4-2] Paras 4.2 and 27.3 disapply "CPR rule
  8.1(3)" as the power to order the application to continue as if the Part 8
  procedure had not been used. Since r 8.1 was substituted on 1 October 2022
  (S.I. 2022/783), that power is r 8.1(4), and r 8.1(3) says that in the
  County Court a Part 8 claim may be made at any hearing centre. Both
  paragraphs also disapply "CPR rule 8.2 (contents of the claim form)"; r 8.2
  has a second paragraph, which applies rr 7.5 and 7.6 to service of the
  claim form (`Part8Rule.disapplied`, `continuation_power_not_disapplied`).
* [QA pddisqualification-para6-2] Para 6.2 draws attention to "CPR 16.17" and
  para 27.5 to "CPR r 6.14(2)" for the certificate of service. Part 16 ends
  at r 16.8. Rule 6.14(2) as made required the claimant who served the claim
  form to file a certificate of service; since Part 6 was substituted on
  1 October 2008 (S.I. 2008/2178), r 6.14 is a single paragraph on deemed
  service and the certificate of service of a claim form is in r 6.17(2)
  (`certificateCited`, `certificate_citations_fail`).
* [QA pddisqualification-para11-1] Para 11.1 refers to "the time set out in
  paragraph 9.4 above" for the defendant's evidence. Para 9 ends at 9.2, and
  the time is set by para 8.4 (`paraExists`, `Default`,
  `defendantEvidenceDeadline`).
* [QA pddisqualification-para29-2] Paras 29.2(4), 29.3 and 29.4 refer to
  lodging exhibits "in accordance with 28.2(2)", "28.3(2)" and "28.4(2)".
  The requirements are in paras 29.2(2), 29.3(2) and 29.4(2)
  (`exhibitsCrossReference`).

Periods: the 14 and 28 days of paras 7.2, 8.4, 8.6, 28.1, 29.3 and 29.4
exceed 5 days, so every day counts (r 2.8). The 3 days and 2 days of paras
11.2 and 11.3 are periods of 5 days or less, to which r 2.8(4) applies.
-/

namespace CPR
namespace PDDirectorsDisqualification

open Date Calendar Part02

/-! ## Para 2: track -/

/-- Para 2.1: all disqualification proceedings are allocated to the
multi-track. -/
def track : Track := .multi

/-- Para 2.1 gives the track that r 8.9(c) gives any claim under the Part 8
procedure. -/
theorem track_agrees_with_part8 (s : Part08.Status) (h : s.part8Applies = true) (t : Track) :
    Part08.track s t = track := Part08.part8_multi_track s h t

/-- Para 2.1: "The CPR relating to direction questionnaires and track
allocation shall not apply", as r 8.9(c) provides for Part 26. -/
theorem allocation_rules_do_not_apply : Part08.appliesInPart8 .part26Allocation = false := rfl

/-! ## Paras 4.2, 7.1 and 27.3: Part 8 as modified -/

/-- The provisions of Part 8 that paras 4.2, 7.1 and 27.3 name, and those
beside them. -/
inductive Part8Rule
  /-- r 8.1(3): County Court hearing centres. -/
  | r8_1_3
  /-- r 8.1(4): the court may order the claim to continue as if the claimant
  had not used the Part 8 procedure. -/
  | r8_1_4
  /-- r 8.2(1): contents of the claim form. -/
  | r8_2_1
  /-- r 8.2(2): rr 7.5 and 7.6 apply to service of the claim form, except
  where another rule or practice direction applies. -/
  | r8_2_2
  /-- r 8.3(2): contents of the acknowledgment of service. -/
  | r8_3_2
  /-- r 8.3(3)(a): r 10.3(2) applies. -/
  | r8_3_3a
  /-- Any other provision of Part 8. -/
  | other
  deriving DecidableEq, Repr

/-- Paras 4.2 and 7.1 (and para 27.3 for applications under s 8A): the
provisions of Part 8 that do not apply, as printed.

Modelling choice: "CPR rule 8.2 (contents of the claim form) shall not
apply" is read as the whole of r 8.2, including r 8.2(2). On the other
reading the words in brackets confine the disapplication to r 8.2(1), which
alone deals with contents. The readings differ at `r8_2_2`; under either,
paras 6 and 27.5 make their own provision for service.

[QA pddisqualification-para4-2] The list names r 8.1(3) and not r 8.1(4). -/
def Part8Rule.disapplied : Part8Rule → Bool
  | .r8_1_3 | .r8_2_1 | .r8_2_2 | .r8_3_2 | .r8_3_3a => true
  | _ => false

/-- [QA pddisqualification-para4-2] As printed, paras 4.2 and 27.3 do not
disapply the r 8.1(4) power to order the application to continue as an
ordinary claim. -/
theorem continuation_power_not_disapplied : Part8Rule.disapplied .r8_1_4 = false := rfl

/-! ## Para 4.3: the first hearing date -/

/-- Para 4.3: the earliest date for the first hearing, "not less than eight
weeks from the date of issue of the claim form" (Disqualification Rules
r 7(1)).

Modelling choice: eight weeks from the date of issue is the same weekday 56
days later, and the hearing may be on that day. If the eight weeks were
counted as clear days the earliest date would be one day later. -/
def earliestFirstHearing (issued : Date) : Date := issued + 56

/-- Para 4.3: the date given for the first hearing is permitted. -/
abbrev firstHearingDateAllowed (issued hearing : Date) : Prop :=
  (earliestFirstHearing issued).num ≤ hearing.num

/-! ## Paras 6 and 27.5: service of the claim form -/

/-- Paras 6.1 and 27.5: the claimant serves the claim form, which is the case
of r 6.4(1)(a) ("a rule or practice direction provides that the claimant must
serve it"). -/
def whoServes : Part06.WhoServesFacts := ⟨true, false, false⟩

theorem court_does_not_serve : Part06.courtServesClaimForm whoServes = false := rfl

/-- Paras 6.2 and 27.5: a claim form sent by first class post to the
defendant's last known address is deemed served on "the 7th day next
following that on which the claim form was posted", unless the contrary is
shown (Disqualification Rules r 5(1)). `contraryShown` is the day of service
that is proved, if any.

Modelling choice: the 7th day is counted in calendar days, so the deemed day
is the same weekday one week after posting. Rule 2.8(4) is not applied,
because the paragraph names a day and does not set a period for doing an
act. -/
def deemedServiceByPost (posted : Date) (contraryShown : Option Date := none) : Date :=
  contraryShown.getD (posted + 7)

/-- The rule cited for the certificate of service of the claim form. -/
inductive CertificateRule
  /-- "CPR 16.17" (para 6.2). -/
  | r16_17
  /-- "CPR r 6.14(2)" (para 27.5): the provision of Part 6 as made under
  which the claimant who served the claim form had to file a certificate of
  service within 7 days. -/
  | r6_14_2
  /-- r 6.17(2): the claimant who serves the claim form must file a
  certificate of service. -/
  | r6_17_2
  deriving DecidableEq, Repr

/-- Whether the provision is in the CPR. Part 16 has rr 16.1 to 16.8, and
r 6.14 is a single paragraph. -/
def CertificateRule.inRules : CertificateRule → Bool
  | .r6_17_2 => true
  | _ => false

/-- Whether the provision was in Part 6 before that Part was substituted on
1 October 2008. -/
def CertificateRule.inPart6Before2008 : CertificateRule → Bool
  | .r6_14_2 => true
  | _ => false

/-- Paras 6.2 and 27.5: the rule to which attention is drawn. -/
def certificateCited (section8A : Bool) : CertificateRule :=
  if section8A then .r6_14_2 else .r16_17

/-- [QA pddisqualification-para6-2] Neither paragraph cites a provision that
is in the CPR. The citation in para 27.5 is the number the provision had
before 1 October 2008; the citation in para 6.2 is not. -/
theorem certificate_citations_fail (b : Bool) :
    (certificateCited b).inRules = false ∧ ((certificateCited b).inPart6Before2008 = b) := by
  cases b <;> exact ⟨rfl, rfl⟩

/-- Para 6.3 (and para 27.7): the claim form served on the defendant is
accompanied by a form of acknowledgment of service. -/
def claimFormPackComplete (acknowledgmentFormEnclosed : Bool) : Bool := acknowledgmentFormEnclosed

/-! ## Para 7: acknowledgment of service -/

/-- Paras 7.2(1) and 28.1(1): the acknowledgment of service is filed "not
more than 14 days after service of the claim form", the period of
r 8.3(1)(a). Para 7.2(1) is "subject to any directions to the contrary given
under paragraph 6.4": `directed` is the last day allowed by such a
direction, where the court has given one for a defendant who is not in
England and Wales (para 27.6 gives the same power on a s 8A application). -/
abbrev acknowledgmentInTime (cal : Calendar) (served d : Date)
    (directed : Option Date := none) : Prop :=
  match directed with
  | some last => d.num ≤ last.num
  | none => Part08.aosInTime cal served d

/-- Paras 7.2(2) and 28.1(2): the defendant serves a copy of the
acknowledgment of service "on the claimant and any other party". -/
def acknowledgmentServed (onClaimant onEveryOtherParty : Bool) : Bool :=
  onClaimant && onEveryOtherParty

/-- Para 7.3: a defendant at the hearing of a disqualification application. -/
structure DefendantAtHearing where
  /-- The facts r 8.4 uses: service, acknowledgment, hearing, permission. -/
  base : Part08.DefendantAtHearing
  /-- The defendant undertakes to file and serve an acknowledgment. -/
  undertakes : Bool
  /-- The court orders otherwise. -/
  courtOrdersOtherwise : Bool
  deriving DecidableEq, Repr

/-- Para 7.3: a defendant who has not acknowledged service in time may attend,
but may take part only if the court orders otherwise, or gives permission and
the defendant gives the undertaking. -/
abbrev DefendantAtHearing.mayTakePart (d : DefendantAtHearing) : Prop :=
  d.base.r84Applies →
    (d.courtOrdersOtherwise = true ∨ (d.base.permission = true ∧ d.undertakes = true))

/-- Unless the court orders otherwise, para 7.3 asks for everything r 8.4(2)
asks for, and for the undertaking as well. -/
theorem para7_3_stricter_than_r8_4 (d : DefendantAtHearing) (h : d.courtOrdersOtherwise = false)
    (hp : d.mayTakePart) : d.base.mayTakePart := by
  intro hr
  rcases hp hr with h' | ⟨h', -⟩
  · simp [h] at h'
  · exact h'

/-! ## Paras 8 and 29: evidence -/

/-- Para 8.1: the forms of evidence. -/
inductive EvidenceForm
  | affidavit
  /-- A written report of the official receiver, treated as affidavit
  evidence and as prima facie evidence of any matter contained in it. -/
  | officialReceiverReport
  deriving DecidableEq, Repr

/-- Para 8.1: evidence is by affidavit, except that where the official
receiver is a party "his evidence" may be a report. `fromOfficialReceiver` is
true for the official receiver's own evidence. Para 29.1 allows affidavits
only on an application under s 8A. -/
def EvidenceForm.allowed (officialReceiverIsParty fromOfficialReceiver section8A : Bool) :
    EvidenceForm → Bool
  | .affidavit => true
  | .officialReceiverReport => officialReceiverIsParty && fromOfficialReceiver && !section8A

/-- A report is not allowed as the evidence of any other party. -/
theorem report_only_from_official_receiver (p s : Bool) :
    EvidenceForm.allowed p false s .officialReceiverReport = false := by
  simp [EvidenceForm.allowed]

/-- Paras 8.2–8.3 (and 29.1–29.2): the claimant's evidence when the claim
form is issued. -/
structure SupportingEvidence where
  /-- 8.2: it states the matters by reference to which an order is sought
  (29.1: on an application under s 8A, the undertaking or a copy is
  exhibited). -/
  statesMatters : Bool
  /-- 8.3(1): the affidavit or report is filed in court. -/
  filed : Bool
  /-- The court requires otherwise as to exhibits. -/
  courtRequiresOtherwise : Bool
  /-- 8.3(2): the exhibits are lodged with the court. -/
  exhibitsLodged : Bool
  /-- 8.3(3): copies are served with the claim form on the defendant. -/
  servedWithClaimForm : Bool
  /-- 8.3(4): exhibits not lodged are available at the trial and at any
  other hearing at which they may be referred to. -/
  exhibitsAvailable : Bool
  deriving DecidableEq, Repr

/-- Paras 8.2–8.3 are met. -/
def SupportingEvidence.complete (e : SupportingEvidence) : Bool :=
  e.statesMatters && e.filed && e.servedWithClaimForm
    && (if e.courtRequiresOtherwise then e.exhibitsAvailable else e.exhibitsLodged)

/-- Unless the court requires otherwise, evidence whose exhibits are not
lodged does not comply. -/
theorem exhibits_must_be_lodged (e : SupportingEvidence) (hc : e.courtRequiresOtherwise = false)
    (hl : e.exhibitsLodged = false) : e.complete = false := by
  simp [SupportingEvidence.complete, hc, hl]

/-- Paras 8.4 to 8.6 (and 29.3 to 29.4): the defendant's evidence in
opposition and the claimant's evidence in reply. -/
structure ResponseEvidence where
  /-- (1): the affidavit (or, in reply under para 8.6, the report) is filed
  in court. -/
  filed : Bool
  /-- The court requires otherwise as to exhibits. -/
  courtRequiresOtherwise : Bool
  /-- (2): the exhibits are lodged with the court. -/
  exhibitsLodged : Bool
  /-- Exhibits not lodged are available at the trial and at any other
  hearing at which they may be referred to. -/
  exhibitsAvailable : Bool
  /-- (3): a copy of the affidavits and exhibits is served on the other side
  "at the same time". -/
  servedOnOtherSideAtSameTime : Bool
  /-- 8.5: there is more than one defendant. -/
  severalDefendants : Bool
  /-- 8.5: the evidence is served on the other defendants at the same time
  as on the claimant. -/
  servedOnOtherDefendants : Bool
  /-- 8.5: the court otherwise orders. -/
  courtOrdersOtherwise : Bool
  deriving DecidableEq, Repr

/-- Paras 8.4 to 8.6 are met. `fromDefendant` is true for evidence under
para 8.4; para 8.5 applies to that evidence only, and Part Eight has no
matching paragraph. -/
def ResponseEvidence.complete (fromDefendant : Bool) (e : ResponseEvidence) : Bool :=
  e.filed && e.servedOnOtherSideAtSameTime
    && (if e.courtRequiresOtherwise then e.exhibitsAvailable else e.exhibitsLodged)
    && (!(fromDefendant && e.severalDefendants) || e.courtOrdersOtherwise
      || e.servedOnOtherDefendants)

/-- Para 8.5: unless the court otherwise orders, one of several defendants
who does not serve the other defendants has not complied. -/
theorem co_defendants_must_be_served (e : ResponseEvidence) (hs : e.severalDefendants = true)
    (ho : e.courtOrdersOtherwise = false) (hn : e.servedOnOtherDefendants = false) :
    e.complete true = false := by
  simp [ResponseEvidence.complete, hs, ho, hn]

/-- Para 8.5 does not apply to the claimant's evidence in reply. -/
example : (ResponseEvidence.mk true false true false true true false false).complete false = true ∧
    (ResponseEvidence.mk true false true false true true false false).complete true = false := by
  decide

/-- Paras 8.4 and 29.3: the last day for the defendant's evidence, "within 28
days from the date of service of the claim form". -/
def defendantEvidenceDeadline (served : Date) : Date := served + 28

abbrev defendantEvidenceInTime (cal : Calendar) (served d : Date) : Prop :=
  withinDaysAfter cal 28 served d

theorem defendantEvidenceInTime_iff (cal : Calendar) (served d : Date) :
    defendantEvidenceInTime cal served d ↔
      served.num ≤ d.num ∧ d.num ≤ (defendantEvidenceDeadline served).num := by
  simp only [defendantEvidenceInTime, withinDaysAfter_long cal (by decide : 5 < 28),
    defendantEvidenceDeadline, add_num]

/-- Paras 8.6 and 29.4: the last day for the claimant's evidence in reply,
"within 14 days from receiving the copy of the defendant's evidence". -/
def replyDeadline (received : Date) : Date := received + 14

abbrev replyInTime (cal : Calendar) (received d : Date) : Prop :=
  withinDaysAfter cal 14 received d

theorem replyInTime_iff (cal : Calendar) (received d : Date) :
    replyInTime cal received d ↔
      received.num ≤ d.num ∧ d.num ≤ (replyDeadline received).num := by
  simp only [replyInTime, withinDaysAfter_long cal (by decide : 5 < 14), replyDeadline, add_num]

/-- Paras 4.3, 6.2, 8.4, 8.6 and 8.8 together: where the claim form is posted
on the day of issue, each side takes its whole period and the claimant
receives the defendant's evidence on the day it is due, the evidence closes
7 days before the earliest date for the first hearing. -/
theorem evidence_closes_before_first_hearing (issued : Date) :
    (replyDeadline (defendantEvidenceDeadline (deemedServiceByPost issued))).num + 7
      = (earliestFirstHearing issued).num := by
  simp [replyDeadline, defendantEvidenceDeadline, deemedServiceByPost, earliestFirstHearing]

/-- Paras 8.7 and 29.5: before the first hearing the parties may extend the
time for serving evidence by written agreement. After it, rr 2.11 and 29.5
govern: the limit must be one the parties may vary (r 2.11) and the change
must not make it necessary to vary a date listed in r 29.5(1). -/
def mayExtendByAgreement (inWriting beforeFirstHearing : Bool) (limit : TimeLimit)
    (wouldMoveProtectedDate : Bool) : Bool :=
  inWriting && (beforeFirstHearing || (limit.variableByAgreement && !wouldMoveProtectedDate))

theorem agreement_suffices_before_first_hearing (limit : TimeLimit) (m : Bool) :
    mayExtendByAgreement true true limit m = true := by simp [mayExtendByAgreement]

theorem no_agreed_extension_moving_protected_date (w : Bool) (limit : TimeLimit) :
    mayExtendByAgreement w false limit true = false := by simp [mayExtendByAgreement]

/-! ## Para 9: the first hearing -/

/-- Para 9.1 (and para 30.1 for a s 8A application): at the first hearing the
registrar "shall either determine the case at the first hearing or give
directions and adjourn it" (Disqualification Rules r 7(3)). Para 9.2 asks the
parties to seek all directions at that hearing so far as possible. -/
inductive FirstHearingOutcome
  | determined
  | directionsAndAdjournment
  deriving DecidableEq, Repr

/-! ## Para 10: the trial -/

/-- Paras 10.1 and 11.2: the contents of the bundles. Para 10.1(5), "such
other documents as the parties consider necessary", sets no fixed
requirement. -/
structure Bundle where
  /-- (1) the claim form. -/
  claimForm : Bool
  /-- (2) the acknowledgment of service. -/
  acknowledgment : Bool
  /-- (3) the evidence filed, with the exhibits: by every party for a trial
  (10.1(3)), by the claimant for an uncontested disposal (11.2(3)). -/
  evidence : Bool
  /-- (4) the relevant correspondence. -/
  correspondence : Bool
  /-- 10.6 and 11.4: the court has ordered differently. -/
  courtOrdersDifferently : Bool
  deriving DecidableEq, Repr

def Bundle.complete (b : Bundle) : Bool :=
  b.courtOrdersDifferently || (b.claimForm && b.acknowledgment && b.evidence && b.correspondence)

/-- Paras 10.2 to 10.5: the other documents for the trial. The Chancery
Guide, with which skeleton arguments "should comply", is not modelled. -/
structure TrialDocuments where
  /-- 10.2: every party has prepared a skeleton argument, "whether the case
  is to be heard by a registrar or a judge". -/
  skeletonsFromAllParties : Bool
  /-- 10.3: a chronology and a list of persons are appropriate. -/
  chronologyAppropriate : Bool
  /-- 10.3: the advocate for the claimant has provided both. -/
  chronologyAndListOfPersons : Bool
  /-- 10.4: the bundles and these documents are delivered to the appropriate
  court office. -/
  deliveredToCourtOffice : Bool
  /-- 10.5: it is possible to provide copies to each of the other parties. -/
  copiesPossible : Bool
  /-- 10.5: copies are provided to each of the other parties. -/
  copiesToOtherParties : Bool
  /-- 10.6: the court has ordered differently. -/
  courtOrdersDifferently : Bool
  deriving DecidableEq, Repr

/-- Paras 10.2 to 10.6 are met. -/
def TrialDocuments.complete (t : TrialDocuments) : Bool :=
  t.courtOrdersDifferently ||
    (t.skeletonsFromAllParties && (!t.chronologyAppropriate || t.chronologyAndListOfPersons)
      && t.deliveredToCourtOffice && (!t.copiesPossible || t.copiesToOtherParties))

/-- A skeleton argument is needed from every party whoever hears the trial,
unless the court orders differently. -/
theorem skeletons_needed (t : TrialDocuments) (hc : t.courtOrdersDifferently = false)
    (hs : t.skeletonsFromAllParties = false) : t.complete = false := by
  simp [TrialDocuments.complete, hc, hs]

/-! ## Para 11: uncontested disposals -/

/-- Para 11.1: the steps that lead to an uncontested disposal hearing.

[QA pddisqualification-para11-1] The paragraph gives the time for the
defendant's evidence as that "set out in paragraph 9.4 above"; it is the
time in para 8.4 (`defendantEvidenceDeadline`). -/
structure Default where
  /-- The defendant has not filed evidence within the time of para 8.4 or
  any extension granted by the court. -/
  evidenceLate : Bool
  /-- The court has made an order debarring the defendant from filing
  evidence without permission unless it is filed by a specified date. -/
  unlessOrder : Bool
  /-- The defendant filed evidence by the specified date. -/
  filedByUnlessDate : Bool
  /-- A further court order provides otherwise. -/
  furtherOrder : Bool
  deriving DecidableEq, Repr

/-- Para 11.1: the court may make the debarring order. -/
def Default.mayMakeUnlessOrder (d : Default) : Bool := d.evidenceLate

/-- Para 11.1: the application is determined at an uncontested disposal
hearing. -/
def Default.uncontestedDisposal (d : Default) : Bool :=
  d.evidenceLate && d.unlessOrder && !d.filedByUnlessDate && !d.furtherOrder

/-- Late evidence alone does not lead to an uncontested disposal; a debarring
order must first be made and not complied with. -/
theorem no_disposal_without_unless_order (d : Default) (h : d.unlessOrder = false) :
    d.uncontestedDisposal = false := by simp [Default.uncontestedDisposal, h]

/-- Para 11.2: the bundles are lodged "not less than 3 days prior to" the
uncontested disposal hearing.

Modelling choice: the period is counted under r 2.8, which applies to a
period specified by a practice direction: 3 clear days, and because the
period is 5 days or less, Saturdays, Sundays and bank holidays do not count
(r 2.8(4)). Counted in calendar days the last day would often be later; the
example for a Monday hearing below shows a difference of two days. -/
abbrev bundleLodgedInTime (cal : Calendar) (hearing lodged : Date) : Prop :=
  atLeastDaysBefore cal 3 hearing lodged

/-- Para 11.3: the claimant's skeleton argument is lodged "no later than 2
days before the hearing", counted in the same way. -/
abbrev skeletonLodgedInTime (cal : Calendar) (hearing lodged : Date) : Prop :=
  atLeastDaysBefore cal 2 hearing lodged

/-! ## Para 13: making and setting aside of a disqualification order -/

/-- Para 13.1 (Disqualification Rules r 8(1)): the court may make a
disqualification order "whether or not the defendant appears, and whether or
not he has completed and returned the acknowledgment of service of the claim
form, or filed evidence". -/
def mayMakeOrder (_appears _acknowledged _filedEvidence : Bool) : Bool := true

/-- Para 13.2 (r 8(2)): an order "made in the absence of the defendant may be
set aside or varied by the court on such terms as it thinks just". -/
def maySetAsideOrVary (madeInAbsenceOfDefendant : Bool) : Bool := madeInAbsenceOfDefendant

/-- A defendant who did not acknowledge service or file evidence, but who
appeared when the order was made, has no application under para 13.2. -/
example : mayMakeOrder true false false = true ∧ maySetAsideOrVary false = false := by decide

/-! ## Cross-references between paragraphs (paras 11.1 and 29) -/

/-- The number of numbered paragraphs in each of paras 1 to 32 (para 8 runs
from 8.1 to 8.8, para 9 from 9.1 to 9.2, and so on). -/
def paragraphCounts : List Nat :=
  [3, 1, 1, 3, 1, 4, 3, 8, 2, 6, 4, 3, 2, 1, 3, 3, 3, 2, 1, 3, 1, 1, 2, 1, 2, 1, 7, 2, 6, 1, 1, 2]

/-- Paragraph `p.s` exists in the practice direction. -/
def paraExists (p s : Nat) : Bool :=
  decide (1 ≤ p) && decide (1 ≤ s) && decide (s ≤ paragraphCounts.getD (p - 1) 0)

/-- [QA pddisqualification-para11-1] Para 11.1 refers to "the time set out in
paragraph 9.4 above". There is no para 9.4; the time for the defendant's
evidence is set by para 8.4. -/
theorem para9_4_does_not_exist : paraExists 9 4 = false ∧ paraExists 8 4 = true := by decide

/-- Paras 8.3(4), 8.4, 8.6, 29.2(4), 29.3 and 29.4: the paragraph each names
as the requirement to lodge exhibits, as printed. The argument and the result
are (paragraph, sub-paragraph); item (2) is meant in each case.

[QA pddisqualification-para29-2] In Part Eight each reference is to para 28. -/
def exhibitsCrossReference : Nat × Nat → Nat × Nat
  | (29, s) => (28, s)
  | p => p

/-- In Part Two each reference is to its own paragraph. In Part Eight none
is, paras 28.3 and 28.4 do not exist, and para 28.2 is about the defendant's
part in the hearing. -/
theorem part_eight_exhibit_references :
    [(8, 3), (8, 4), (8, 6)].all (fun p => exhibitsCrossReference p == p) = true ∧
      [(29, 2), (29, 3), (29, 4)].all (fun p => exhibitsCrossReference p != p) = true ∧
        paraExists 28 3 = false ∧ paraExists 28 4 = false := by decide

/-! ## Dated examples -/

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- Para 4.3: for a claim form issued on Monday 4 January 2027 the earliest
first hearing date is Monday 1 March 2027. -/
example : earliestFirstHearing (ymd 2027 1 4) = ymd 2027 3 1 := by decide
example : firstHearingDateAllowed (ymd 2027 1 4) (ymd 2027 3 1) := by decide
example : ¬ firstHearingDateAllowed (ymd 2027 1 4) (ymd 2027 2 26) := by decide

/-- Para 6.2: a claim form posted on Monday 4 January 2027 is deemed served
on Monday 11 January 2027. Under r 6.14 it would be deemed served on
Wednesday 6 January 2027, the second business day after posting. -/
example : deemedServiceByPost (ymd 2027 1 4) = ymd 2027 1 11 := by decide
example : Part06.deemedServiceClaimForm ew (ymd 2027 1 4) = some (ymd 2027 1 6) := by decide

/-- Posted on Thursday 24 December 2026, the claim form is deemed served on
Thursday 31 December 2026. Under r 6.14 the day would be Wednesday
30 December 2026, because 25 and 28 December 2026 are bank holidays. -/
example : deemedServiceByPost (ymd 2026 12 24) = ymd 2026 12 31 := by decide
example : Part06.deemedServiceClaimForm ew (ymd 2026 12 24) = some (ymd 2026 12 30) := by decide

/-- If it is shown that the claim form arrived on Friday 8 January 2027, that
is the day of service. -/
example : deemedServiceByPost (ymd 2027 1 4) (some (ymd 2027 1 8)) = ymd 2027 1 8 := by decide

/-- Paras 7.2, 8.4 and 8.6: on service on Monday 11 January 2027 the
acknowledgment is due by Monday 25 January 2027 and the defendant's evidence
by Monday 8 February 2027. If the claimant receives it that day, the reply is
due by Monday 22 February 2027, 7 days before the first hearing on Monday
1 March 2027. -/
example : acknowledgmentInTime ew (ymd 2027 1 11) (ymd 2027 1 25) := by decide
example : ¬ acknowledgmentInTime ew (ymd 2027 1 11) (ymd 2027 1 26) := by decide
example : defendantEvidenceDeadline (ymd 2027 1 11) = ymd 2027 2 8 := by decide
example : replyDeadline (ymd 2027 2 8) = ymd 2027 2 22 := by decide

/-- Paras 6.4 and 7.2(1): where the court has directed that a defendant
served abroad on Monday 11 January 2027 may acknowledge service by Monday
1 March 2027, an acknowledgment filed on Friday 26 February 2027 is in
time. Without the direction it would be late. -/
example : acknowledgmentInTime ew (ymd 2027 1 11) (ymd 2027 2 26) (some (ymd 2027 3 1)) := by
  decide
example : ¬ acknowledgmentInTime ew (ymd 2027 1 11) (ymd 2027 2 26) := by decide

/-- Para 7.3: a defendant who has permission but gives no undertaking may
take part under r 8.4(2) and may not under para 7.3. -/
example :
    let b : Part08.DefendantAtHearing := ⟨ymd 2027 1 11, none, ymd 2027 3 1, true⟩
    b.mayTakePart ∧ ¬ (DefendantAtHearing.mk b false false).mayTakePart := by decide

/-- Paras 11.2–11.3: for an uncontested disposal hearing on Monday 14 June
2027 the bundles are lodged by Tuesday 8 June (the clear days are Wednesday
9, Thursday 10 and Friday 11 June) and the skeleton by Wednesday 9 June. -/
example : Part02.lastDayBefore ew 3 (ymd 2027 6 14) = some (ymd 2027 6 8) := by decide
example : bundleLodgedInTime ew (ymd 2027 6 14) (ymd 2027 6 8) := by decide
example : ¬ bundleLodgedInTime ew (ymd 2027 6 14) (ymd 2027 6 9) := by decide
example : Part02.lastDayBefore ew 2 (ymd 2027 6 14) = some (ymd 2027 6 9) := by decide
example : skeletonLodgedInTime ew (ymd 2027 6 14) (ymd 2027 6 9) := by decide

/-- Counted in calendar days, bundles lodged on Thursday 10 June 2027 would
have 3 clear days (Friday, Saturday, Sunday) before the hearing. Under
r 2.8(4) they are two days late. -/
example : (ymd 2027 6 10).num + 3 + 1 ≤ (ymd 2027 6 14).num := by decide
example : ¬ bundleLodgedInTime ew (ymd 2027 6 14) (ymd 2027 6 10) := by decide

/-- For a hearing on Wednesday 31 March 2027, Good Friday (26 March), the
weekend and Easter Monday (29 March) do not count: the bundles are lodged by
Tuesday 23 March and the skeleton by Wednesday 24 March. -/
example : Part02.lastDayBefore ew 3 (ymd 2027 3 31) = some (ymd 2027 3 23) := by decide
example : Part02.lastDayBefore ew 2 (ymd 2027 3 31) = some (ymd 2027 3 24) := by decide

end PDDirectorsDisqualification
end CPR
