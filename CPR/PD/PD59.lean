import CPR.Part59.Main
import CPR.Part57A.Main
import CPR.Part23.Main

/-!
# Practice Direction 59: Circuit Commercial Courts

Supplements CPR Part 59.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part59/pd_part59>,
page "Updated: Wednesday, 6 April 2022", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026)
through `CPR/Part59/Main.lean`, `CPR/Part58/Main.lean` and
`CPR/Part57A/Main.lean`.

| Para      | Subject                                                        | Status |
|-----------|----------------------------------------------------------------|--------|
| 1.1       | Scope: Circuit Commercial claims                               | formalised |
| 1.2       | Where Circuit Commercial Courts are established                | formalised (linked to r 57A.1) |
| 1.3       | Who hears Circuit Commercial claims; urgent applications; enforcement | formalised |
| 1.4       | References to a master or district judge read as a Circuit Commercial judge | formalised |
| 2.1       | Claims to be started only if they benefit from a Circuit Commercial judge's expertise | formalised (linked to r 59.1(2)) |
| 2.2       | Marking of the claim form                                      | formalised |
| 2.3–2.4   | Omitted                                                        | omitted (no text) |
| 3.1–3.2   | Applications before issue                                      | formalised |
| 4.1–4.3   | Transfer into a Circuit Commercial Court; letter application with consent | formalised |
| 5         | PD 12 and PD 14 read as referring to the claim form            | formalised (as a reading of the references) |
| 6.1–6.2   | Variation of time limits by agreement                          | formalised (linked to r 2.11) |
| 7.1       | Parts of PD 29 that apply                                      | formalised |
| 7.2–7.6   | Applying for a case management conference: 14 days; 7 days' notice | formalised |
| 7.7       | Documents for the case management conference: 7 days; case management file; draft order | formalised |
| 7.8–7.9   | Agreed directions; objection to alterations within 7 days      | formalised |
| 7.10–7.11 | Content of directions; progress monitoring                     | formalised (7.10 structural) |
| 8.1–8.4   | Pre-trial review and pre-trial check list: 7 days or 6 weeks   | formalised (8.4 structural) |
| 9.1–9.4   | Evidence for applications: 14 and 7 days, or 28 and 14 days     | formalised |
| 10        | Files for applications                                         | formalised |
| 11.1–11.4 | Draft orders: who draws them up, 3 clear days, service, dating | formalised (linked to r 59.12) |
| Annexes A–C | Case management information sheet, standard directions, pre-trial check list | structural (forms published as PDF files) |

Counts (rows of the table): 19 formalised, 0 partial, 1 structural, 1
omitted (paras 2.3–2.4).

## Source check

The rules cited (rr 2.11, 23.7(3), 59.3) are current on legislation.gov.uk
to 14 December 2026. The texts of PD 12 and PD 14 cited in para 5 are not
published as open pages on justice.gov.uk, so para 5 is modelled only as a
reading of the references it makes. Points in the text:

* [QA pd59-para1-2-1] Para 1.2(1) says Circuit Commercial Courts are
  established in "the BPD DRS". r 57A.1(b) defines "BPD DR", and its plural
  is "BPD DRs" (`hasCircuitCommercialCourt`).
* [QA pd59-para7-7-appendix] Paras 7.7(1)(a), 7.7(2)(b) and 8.2 refer to
  forms "set out at Appendix A", "Appendix B" and "Appendix C" to the
  practice direction. The practice direction has no appendices; the forms
  are its Annexes A, B and C, as the contents table and the body headings
  call them (`Annex`).
* [QA pd59-para1-3-2] Para 1.3(2) gives all proceedings for the
  enforcement of a Circuit Commercial Court money judgment to "a district
  judge". Para 1.2(2) establishes a Circuit Commercial Court in the
  Commercial Court at the Rolls Building, and for the Commercial Court
  r 58.16 and PD 58 para 1.2(2) give that enforcement to "a Master of the
  King's Bench Division or a District Judge" (`enforcementJudges`).
* [QA pd59-para8-heading] The heading above para 8, and the contents
  table, read "Pre-trial review and questionnaire". Paras 8.2 and 8.3 and
  Annex C call the document a "pre-trial check list" (`para8Heading`).
* [QA pd58-pd59-pd12-pd14] Para 5 is in the same words as PD 58 para 6. It
  modifies PD 12 para 4.1(1) and PD 14 paras 2.1, 3.1 and 3.2, and the civil
  rules index on justice.gov.uk lists PD 12 and PD 14 as omitted.

r 2.8 applies to periods in practice directions (r 2.8(1)(b)), so the "3
clear days" of para 11.2 is a period of 5 days or less: Saturdays, Sundays,
bank holidays, Christmas Day and Good Friday do not count (r 2.8(4)). The
other periods expressed in days (7, 14 and 28 days) are longer than 5 days,
so every day counts. The "6 weeks" of para 8.2(2) is not expressed as a
number of days and is counted as 42 calendar days (`checkListInTime`).
-/

namespace CPR
namespace PD59

open Date Part02 Calendar

/-! ## Para 1: scope, courts and judges -/

/-- Para 1.1: the practice direction applies to Circuit Commercial claims
(r 59.1(3)(b), `Part59.CircuitCommercialClaim`). -/
abbrev applies (isCircuitCommercialClaim : Bool) : Prop := isCircuitCommercialClaim = true

/-- Para 1.2: the High Court seats at which a Circuit Commercial Court is
established: (1) each BPD DR and (2) the Commercial Court at the Rolls
Building, called the London Circuit Commercial Court.

[QA pd59-para1-2-1] Para 1.2(1) prints "BPD DRS" for the defined term
"BPD DR" of r 57A.1(b) in the plural. -/
def hasCircuitCommercialCourt (s : Part57A.HighCourtSeat) : Bool :=
  s.isBPDDR || s.isRollsBuildingBPD

/-- Para 1.2 with r 57A.1(c): there is a Circuit Commercial Court at every
seat of the Business and Property Division and nowhere else. -/
theorem hasCircuitCommercialCourt_iff_inBPD (s : Part57A.HighCourtSeat) :
    hasCircuitCommercialCourt s = s.inBPD := by
  simp [hasCircuitCommercialCourt, Part57A.HighCourtSeat.inBPD, Bool.or_comm]

/-- The judges who may deal with a Circuit Commercial claim. -/
inductive Judge
  /-- A Circuit Commercial judge (r 59.1(3)(c)). -/
  | circuitCommercialJudge
  /-- A judge who would have jurisdiction if the claim were not a Circuit
  Commercial claim. -/
  | otherJudgeWithJurisdiction
  /-- A master of the King's Bench Division. -/
  | kbdMaster
  /-- A district judge. -/
  | districtJudge
  /-- Any other judge. -/
  | other
  deriving DecidableEq, Repr

/-- The facts for para 1.3. -/
structure Matter where
  /-- 1.3(1): the matter is an application. -/
  application : Bool
  /-- 1.3(1)(a): the application is urgent. -/
  urgent : Bool
  /-- 1.3(1)(a): no Circuit Commercial judge is available to hear it. -/
  noCCJudgeAvailable : Bool
  /-- 1.3(1)(b): a Circuit Commercial judge directs it to be heard by
  another judge. -/
  ccJudgeDirectsOther : Bool
  /-- 1.3(2): proceedings for the enforcement of a Circuit Commercial Court
  judgment or order for the payment of money. -/
  moneyEnforcement : Bool
  /-- 1.3(2): the court has ordered otherwise. -/
  courtOrderedOtherwise : Bool
  deriving DecidableEq, Repr

/-- Para 1.3(2): the judges named for money enforcement.

[QA pd59-para1-3-2] Only a district judge is named, including for the
London Circuit Commercial Court at the Rolls Building, where r 58.16 and
PD 58 para 1.2(2) name a master of the King's Bench Division as well. -/
def enforcementJudges : List Judge := [.districtJudge]

/-- Para 1.3: whether judge `j` hears or determines matter `m`.

Modelling choice: as for r 58.16, para 1.3(2) is read as adding the
district judge, not as removing the Circuit Commercial judge's power. -/
abbrev mayHear (j : Judge) (m : Matter) : Prop :=
  j = .circuitCommercialJudge
    ∨ (j = .otherJudgeWithJurisdiction ∧ m.application = true ∧
        ((m.urgent = true ∧ m.noCCJudgeAvailable = true) ∨ m.ccJudgeDirectsOther = true))
    ∨ (j ∈ enforcementJudges ∧ m.moneyEnforcement = true ∧ m.courtOrderedOtherwise = false)

/-- A master never deals with a Circuit Commercial claim under para 1.3,
even for money enforcement, while r 58.16 lets a master enforce a
Commercial Court money judgment. -/
theorem master_never (m : Matter) : ¬ mayHear .kbdMaster m := by
  rintro (h | ⟨h, -⟩ | ⟨h, -⟩) <;> simp_all [enforcementJudges]

example : Part58.mayExerciseEnforcement .kbdMaster true false := by decide

/-- Para 1.3(1)(b): a Circuit Commercial judge may send any application to
another judge with jurisdiction, urgent or not. -/
theorem direction_suffices (m : Matter) (ha : m.application = true)
    (hd : m.ccJudgeDirectsOther = true) : mayHear .otherJudgeWithJurisdiction m :=
  .inr (.inl ⟨rfl, ha, .inr hd⟩)

/-- Para 1.4: in relation to Circuit Commercial claims, a reference in
another practice direction to a master or district judge is read as a
reference to a Circuit Commercial judge. -/
def readReference : Judge → Judge
  | .kbdMaster | .districtJudge => .circuitCommercialJudge
  | j => j

/-! ## Para 2: starting proceedings -/

/-- Para 2.1: a claim should be started in a Circuit Commercial Court only
if it may be started there under r 59.1(2) and will benefit from the
expertise of a Circuit Commercial judge. -/
abbrev shouldStart (c : Part59.ClaimFacts) (benefitsFromExpertise : Bool) : Prop :=
  Part59.mayStart c ∧ benefitsFromExpertise = true

/-- Para 2.1 adds a condition to r 59.1(2) and never widens it. -/
theorem shouldStart_mayStart (c : Part59.ClaimFacts) (b : Bool) (h : shouldStart c b) :
    Part59.mayStart c := h.1

/-- Where a Circuit Commercial Court sits, for the marking in para 2.2. -/
inductive Location
  /-- (a) a BPD DR, by the name of its place. -/
  | districtRegistry (place : String)
  /-- (b) the London Circuit Commercial Court. -/
  | london
  deriving DecidableEq, Repr

/-- Para 2.2: the words with which the claim form must be marked in the top
right hand corner. -/
def claimFormMarking : Location → String
  | .districtRegistry p =>
    "In the High Court of Justice, Business and Property Division in " ++ p ++
      ", Circuit Commercial Court"
  | .london => "In the High Court of Justice, Business and Property Division, London Circuit Commercial Court"

example : claimFormMarking (.districtRegistry "Leeds") =
    "In the High Court of Justice, Business and Property Division in Leeds, Circuit Commercial Court" :=
  rfl

/-! ## Para 3: applications before issue -/

/-- Para 3: an application made before issue by a party who intends to
bring a claim in a Circuit Commercial Court. -/
structure PreIssueApplication where
  /-- 3.1: made to a judge of that court. -/
  toJudgeOfThatCourt : Bool
  /-- 3.2: the written evidence shows why the claim is suitable to proceed
  as a Circuit Commercial claim. -/
  evidenceShowsSuitability : Bool
  deriving DecidableEq, Repr

def PreIssueApplication.complies (a : PreIssueApplication) : Bool :=
  a.toJudgeOfThatCourt && a.evidenceShowsSuitability

/-! ## Para 4: transfer -/

/-- Para 4.1(2): a transfer application made by letter where all parties
consent. -/
structure LetterApplication where
  /-- Addressed to the Circuit Commercial listing officer of the court to
  which transfer is sought. -/
  toListingOfficer : Bool
  /-- States why the case is suitable to be transferred to that court. -/
  statesSuitability : Bool
  /-- Encloses the written consents of the parties. -/
  writtenConsents : Bool
  /-- Encloses the claim form. -/
  claimForm : Bool
  /-- Encloses the statements of case. -/
  statementsOfCase : Bool
  deriving DecidableEq, Repr

def LetterApplication.complete (l : LetterApplication) : Bool :=
  l.toListingOfficer && l.statesSuitability && l.writtenConsents && l.claimForm
    && l.statementsOfCase

/-- Para 4.1: how a party may apply to transfer a claim that is suitable to
continue as a Circuit Commercial claim. A letter is available only where
all parties consent. -/
inductive TransferRoute
  /-- 4.1(1): an application to the court to which transfer is sought. -/
  | application
  /-- 4.1(2): a letter. -/
  | letter (l : LetterApplication)
  deriving DecidableEq, Repr

abbrev TransferRoute.available (allConsent : Bool) : TransferRoute → Prop
  | .application => True
  | .letter l => allConsent = true ∧ l.complete = true

/-- Para 4.2: a court without power to make the transfer order may adjourn
the application to a Circuit Commercial judge or dismiss it. -/
inductive NoPowerDisposal
  | adjourn
  | dismiss
  deriving DecidableEq, Repr

/-- Para 4.3: a Circuit Commercial judge may make an order under r 59.3 of
the judge's own initiative. With r 59.3(a), this covers a transfer between
Circuit Commercial Courts (`Part59.TransferKind.betweenCircuitCommercialCourts`). -/
theorem own_initiative_transfer_valid (g : Part30.ListTransfer) :
    Part59.Transfer.valid ⟨g, .betweenCircuitCommercialCourts true⟩ :=
  .inr (.inl rfl)

/-! ## Para 5: PD 12 and PD 14 -/

/-- The document to whose service a provision refers. -/
inductive ServedDocument
  | particularsOfClaim
  | claimForm
  deriving DecidableEq, Repr

/-- Para 5: for Circuit Commercial claims, a reference in PD 12 para 4.1(1),
or in PD 14 paras 2.1, 3.1 and 3.2, to the particulars of claim is read as a
reference to the claim form. This matches r 59.4(3). -/
def readServed (circuitCommercial : Bool) : ServedDocument → ServedDocument
  | .particularsOfClaim => if circuitCommercial then .claimForm else .particularsOfClaim
  | .claimForm => .claimForm

theorem readServed_cc (d : ServedDocument) : readServed true d = .claimForm := by
  cases d <;> rfl

/-! ## Para 6: variation of time limits by agreement -/

/-- Para 6.1: a written agreement under r 2.11 obliges the claimant to
notify the court in writing with brief written reasons. -/
abbrev mustNotify (t : TimeLimit) (agreedInWriting : Bool) : Prop :=
  agreedInWriting = true ∧ t.variableByAgreement = true

/-- Every Part 59 time limit, varied by written agreement, needs a para 6.1
notice. -/
theorem part59_limits_notify : ∀ t ∈ Part59.ownTimeLimits, mustNotify t true := by
  decide

/-- Para 6.2: once the court overrides the agreement, r 2.11 no longer
applies to the time limit. -/
theorem override_ends_variation (t : TimeLimit) (h : t.courtOrderedOtherwise = true) :
    ¬ mustNotify t true := by
  rintro ⟨-, h'⟩
  simp [TimeLimit.variableByAgreement, h] at h'

/-! ## Para 7: case management -/

/-- Para 7.1: the paragraphs of PD 29 that apply: para 5 other than 5.9,
and para 7. -/
def pd29Applied : List String :=
  ["5.1", "5.2", "5.3", "5.4", "5.5", "5.6", "5.7", "5.8", "7.1", "7.2", "7.3", "7.4"]

def pd29Applies (p : String) : Bool := pd29Applied.contains p

example : pd29Applies "5.9" = false ∧ pd29Applies "7.1" = true := by decide

/-- Paras 7.2–7.3: the event from which the claimant's 14 days to apply for
a case management conference run. -/
inductive CMCTrigger
  /-- 7.2(1): Part 7 claim: all defendants who intend to file and serve a
  defence have done so. -/
  | part7DefencesServed (d : Date)
  /-- 7.2(2): Part 8 claim: all defendants who intend to serve evidence
  have done so. -/
  | part8EvidenceServed (d : Date)
  /-- 7.3: transfer in: the claimant receives an acknowledgment of the
  transfer from the receiving court. -/
  | transferAcknowledged (d : Date)
  deriving DecidableEq, Repr

def CMCTrigger.date : CMCTrigger → Date
  | .part7DefencesServed d | .part8EvidenceServed d | .transferAcknowledged d => d

/-- Paras 7.2–7.3: the application is made within 14 days of the trigger.
Para 7.3 does not apply where the transferring judge held, or gave
directions for, a case management conference. -/
abbrev applicationInTime (cal : Calendar) (t : CMCTrigger) (appliedOn : Date) : Prop :=
  withinDaysAfter cal 14 t.date appliedOn

theorem applicationInTime_iff (cal : Calendar) (t : CMCTrigger) (d : Date) :
    applicationInTime cal t d ↔ t.date.num ≤ d.num ∧ d.num ≤ t.date.num + 14 :=
  withinDaysAfter_long cal (by decide) t.date d

/-- Paras 7.4–7.5: another party may apply earlier in writing, or if the
claimant has not applied in time. -/
abbrev otherPartyMayApply (early claimantDefaulted : Bool) : Prop :=
  early = true ∨ claimantDefaulted = true

/-- Para 7.6: notice of a conference fixed on the court's own initiative is
at least 7 days, unless there are compelling reasons for shorter notice. -/
abbrev ownInitiativeNoticeSufficient (cal : Calendar) (cmc noticeGiven : Date)
    (compellingReasons : Bool) : Prop :=
  atLeastDaysBefore cal 7 cmc noticeGiven ∨ compellingReasons = true

/-- The annexes to the practice direction.

[QA pd59-para7-7-appendix] Paras 7.7 and 8.2 call them "Appendix A", "B"
and "C". -/
inductive Annex
  /-- Annex A: case management information sheet. -/
  | a
  /-- Annex B: standard directions. -/
  | b
  /-- Annex C: pre-trial check list. -/
  | c
  deriving DecidableEq, Repr

/-- Para 7.7(2)(a): a schedule to a statement of case is included in the
case management file unless it is more than 15 pages long. -/
def scheduleIncluded (pages : Nat) : Bool := pages ≤ 15

/-- Para 7.7(2)(a): the contents of the case management file. -/
structure CMFile where
  claimForm : Bool
  /-- The statements of case, excluding schedules of more than 15 pages. -/
  statementsOfCase : Bool
  ordersMade : Bool
  informationSheets : Bool
  /-- A short list of the principal issues, prepared by the claimant. -/
  principalIssues : Bool
  deriving DecidableEq, Repr

def CMFile.complete (f : CMFile) : Bool :=
  f.claimForm && f.statementsOfCase && f.ordersMade && f.informationSheets && f.principalIssues

/-- Para 7.7: what a party files and serves before the conference. -/
structure CMCFiling where
  /-- 7.7(1)(a): an information sheet substantially in the Annex A form. -/
  informationSheet : Bool
  /-- The party intends to seek an order other than directions referred to
  in the information sheet. -/
  seeksOtherOrder : Bool
  /-- 7.7(1)(b): an application notice for that order. -/
  applicationNotice : Bool
  /-- 7.7(2): the party is the claimant or the other party applying for the
  conference. -/
  isApplicant : Bool
  /-- 7.7(2)(a): the case management file. -/
  file : CMFile
  /-- 7.7(2)(b): a draft order substantially in the Annex B form. -/
  draftOrder : Bool
  deriving DecidableEq, Repr

def CMCFiling.complete (c : CMCFiling) : Bool :=
  c.informationSheet && (!c.seeksOtherOrder || c.applicationNotice)
    && (!c.isApplicant || (c.file.complete && c.draftOrder))

/-- A party other than the applicant need not file the case management
file or draft order. -/
theorem non_applicant_no_file (c : CMCFiling) (h : c.isApplicant = false) :
    c.complete = (c.informationSheet && (!c.seeksOtherOrder || c.applicationNotice)) := by
  simp [CMCFiling.complete, h]

/-- Para 7.7: the documents are in time if filed and served not less than
7 days before the conference; para 7.8(1): agreed directions are submitted
not less than 7 days before the date fixed. -/
abbrev sevenDaysBefore (cal : Calendar) (cmc d : Date) : Prop :=
  atLeastDaysBefore cal 7 cmc d

/-- Para 7.8(2): what the judge does with agreed directions. -/
inductive AgreedDirectionsOutcome
  | made
  | madeWithAlterations
  | conferenceProceeds
  deriving DecidableEq, Repr

/-- Para 7.9: a party may apply for the directions to be varied only where
the judge made them with alterations, and within 7 days of receiving the
order. -/
abbrev mayApplyToVary (cal : Calendar) (o : AgreedDirectionsOutcome) (received appliedOn : Date) :
    Prop :=
  o = .madeWithAlterations ∧ withinDaysAfter cal 7 received appliedOn

/-- Para 7.11: after a progress monitoring date the court may of its own
initiative fix a further conference or a pre-trial review if no or
insufficient information was provided, or if it is appropriate in view of
the information provided. -/
abbrev mayFixFurtherHearing (afterMonitoringDate insufficientInfo appropriate : Bool) : Prop :=
  afterMonitoringDate = true ∧ (insufficientInfo = true ∨ appropriate = true)

/-! ## Para 8: pre-trial review and check list -/

/-- The heading above para 8 and the contents table.

[QA pd59-para8-heading] Both read "Pre-trial review and questionnaire".
Paras 8.2 and 8.3 and Annex C call the document a "pre-trial check list";
the word "questionnaire" appears nowhere else in the practice direction. -/
def para8Heading : String := "Pre-trial review and questionnaire"

/-- Para 8.2: the pre-trial check list is in time if filed and served not
less than 7 days before the review or, if no review has been ordered, not
less than 6 weeks before the trial date.

Modelling choice: r 2.8 computes periods "expressed as a number of days"
(r 2.8(2)), so the 7 days before a review are clear days. The words "not
less than 6 weeks before the trial date" are not expressed in days and are
read as a filing date at least 42 calendar days before the trial date, as
`PD29.checklistDateOk` reads the 8 weeks of PD 29 para 8.1(3). If the
6 weeks were counted as 42 clear days, the last day would be one day
earlier (`checkListInTime_of_clear`). -/
abbrev checkListInTime (cal : Calendar) (review : Option Date) (trial filed : Date) : Prop :=
  match review with
  | some r => atLeastDaysBefore cal 7 r filed
  | none => filed.num + 42 ≤ trial.num

theorem checkListInTime_none_iff (cal : Calendar) (trial d : Date) :
    checkListInTime cal none trial d ↔ d.num + 42 ≤ trial.num :=
  Iff.rfl

/-- A check list filed 42 clear days before the trial date is in time on the
reading modelled. -/
theorem checkListInTime_of_clear (cal : Calendar) (trial d : Date)
    (h : atLeastDaysBefore cal 42 trial d) : checkListInTime cal none trial d := by
  have h' := (atLeastDaysBefore_long cal (by decide) trial d).mp h
  show d.num + 42 ≤ trial.num
  omega

/-- Para 8.3: on check lists filed without a review, the judge decides
whether to order a review, and if not may give directions of the judge's
own initiative. -/
abbrev mayGiveDirectionsOnCheckLists (reviewOrdered : Bool) : Prop := reviewOrdered = false

/-! ## Para 9: evidence for applications -/

/-- Paras 9.1–9.2: the periods for evidence in answer and in reply, in days,
by whether the application is likely to need an oral hearing of more than
half a day. These are the periods of PD 58 para 13. -/
def answerDays (longHearing : Bool) : Nat := if longHearing then 28 else 14
def replyDays (longHearing : Bool) : Nat := if longHearing then 14 else 7

abbrev answerInTime (cal : Calendar) (longHearing : Bool) (appServed d : Date) : Prop :=
  withinDaysAfter cal (answerDays longHearing) appServed d

abbrev replyInTime (cal : Calendar) (longHearing : Bool) (answerServed d : Date) : Prop :=
  withinDaysAfter cal (replyDays longHearing) answerServed d

theorem answerInTime_iff (cal : Calendar) (b : Bool) (s d : Date) :
    answerInTime cal b s d ↔ s.num ≤ d.num ∧ d.num ≤ s.num + answerDays b := by
  cases b <;> exact withinDaysAfter_long cal (by decide) s d

/-- Para 9.3: if the date fixed for the hearing means that the periods of
paras 9.1(2) and (3) cannot both be achieved, the evidence must be filed and
served as soon as possible and in sufficient time for the application to
proceed fairly on the date fixed. Whether each condition is met is an
input. -/
abbrev shortTimetableMet (periodsAchievable asSoonAsPossible inSufficientTime : Bool) : Prop :=
  periodsAchievable = false → asSoonAsPossible = true ∧ inSufficientTime = true

/-- Para 9.4: the parties may agree different periods under r 2.11, provided
the agreement does not affect the ability to proceed on the hearing date. -/
abbrev agreedPeriodsPermitted (t : TimeLimit) (affectsHearing : Bool) : Prop :=
  t.variableByAgreement = true ∧ affectsHearing = false

/-! ## Para 10: files for applications -/

/-- Para 10: what the applicant provides before the hearing. -/
structure ApplicationFile where
  /-- (1) an indexed file provided to the court and each other party. -/
  indexed : Bool
  /-- (1) with consecutively numbered pages. -/
  consecutivelyNumbered : Bool
  /-- (2) an estimate of the judge's reading time attached. -/
  readingTimeEstimate : Bool
  deriving DecidableEq, Repr

def ApplicationFile.complete (f : ApplicationFile) : Bool :=
  f.indexed && f.consecutivelyNumbered && f.readingTimeEstimate

/-! ## Para 11: judgments and orders -/

/-- Who made the application on which the decision was given. -/
inductive DecisionOn
  | claimantsApplication
  | otherPartysApplication (party : String)
  | other
  deriving DecidableEq, Repr

/-- Para 11.1: the party who draws up the draft order after a hearing: the
claimant, unless the decision was made on the application of another party,
in which case that party. -/
def draftingParty : DecisionOn → String
  | .otherPartysApplication p => p
  | _ => "claimant"

/-- Para 11.1 identifies the party within r 59.12(1), under which the
parties draw up the order (`Part59.drafter`). -/
theorem drawn_by_parties (x : Part40.DrawingUp) (h1 : x.ownInitiative = false)
    (h2 : x.courtOrderedOtherwise = false) (h3 : x.dispensed = false) :
    Part59.drafter x = .party :=
  Part59.parties_draw_by_default x h1 h2 h3

/-- Para 11.2: the draft order is submitted within 3 clear days of the
decision. Three days is a period of 5 days or less, so weekends and bank
holidays do not count (r 2.8(4)). -/
abbrev draftOrderInTime (cal : Calendar) (decision submitted : Date) : Prop :=
  withinDaysAfter cal 3 decision submitted

/-- The last day for submitting the draft order. -/
def draftOrderLastDay (cal : Calendar) (decision : Date) : Option Date :=
  lastDayWithin cal 3 decision

/-- Para 11.4: orders are dated with the date of the decision; consent
orders submitted for approval are left undated. -/
def orderDate (consentOrderForApproval : Bool) (decision : Date) : Option Date :=
  if consentOrderForApproval then none else some decision

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- A decision on Thursday 23 December 2027: Christmas and Boxing Day 2027
fall at the weekend, and the substitute bank holidays are Monday 27 and
Tuesday 28 December, so the draft order is due by Thursday 30 December. -/
example : draftOrderLastDay ew (ymd 2027 12 23) = some (ymd 2027 12 30) := by decide
example : draftOrderInTime ew (ymd 2027 12 23) (ymd 2027 12 30) ∧
    ¬ draftOrderInTime ew (ymd 2027 12 23) (ymd 2027 12 31) := by decide

/-- A trial on Monday 7 June 2027 with no pre-trial review: the check list
is due by Monday 26 April 2027, six weeks before the trial date. A check
list filed on Tuesday 27 April is late. -/
example : checkListInTime ew none (ymd 2027 6 7) (ymd 2027 4 26) ∧
    ¬ checkListInTime ew none (ymd 2027 6 7) (ymd 2027 4 27) := by decide

/-- Acknowledgment of a transfer received on Monday 1 February 2027: the
claimant applies for a case management conference by Monday 15 February. -/
example : applicationInTime ew (.transferAcknowledged (ymd 2027 2 1)) (ymd 2027 2 15) ∧
    ¬ applicationInTime ew (.transferAcknowledged (ymd 2027 2 1)) (ymd 2027 2 16) := by decide

end PD59
end CPR
