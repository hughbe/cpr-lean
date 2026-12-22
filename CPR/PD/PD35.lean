import CPR.Part35.Main
import CPR.Part45.Disbursements

/-!
# Practice Direction 35: Experts and Assessors

Supplements CPR Part 35.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part35/pd_part35>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                       | Status |
|-----------|---------------------------------------------------------------|--------|
| 1         | Purpose of Part 35; the 2014 Guidance                         | structural |
| 2.1–2.5   | Experts' duties: independence, objectivity, changes of view    | formalised |
| 2.6       | Soft tissue and whiplash claims: MedCo, further reports, definitions | formalised (linked to r 35.4(3B)–(3G), r 45.62(2)) |
| 3.1–3.3   | Form and content of an expert's report; statement of truth     | formalised (linked to r 35.10) |
| 4         | Information under r 35.9                                       | formalised |
| 5         | Cross-examination on instructions                              | formalised (linked to r 35.10(4)) |
| 6.1–6.2   | Written questions: copies; fees                                | formalised |
| 7         | Single joint expert: factors                                   | formalised (as a structure of factors) |
| 8         | Service of orders on experts                                   | formalised |
| 9.1–9.8   | Discussions between experts; joint statement; 7 and 14 days    | formalised |
| 10.1–10.4 | Assessors: 21 days' notice; 7-day objection                    | formalised |
| 11.1–11.4 | Concurrent expert evidence                                     | formalised |

Counts: 11 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The rules cited in the practice direction (Part 22, rr 32.14, 35.4, 35.6,
35.9, 35.12, 35.15 and 45.62(2)(b)) are current on legislation.gov.uk to
14 December 2026. The protocol definitions in para 2.6(3) are not on
legislation.gov.uk and are compared only with r 35.4(3G). Points in the
text:

* [QA pd35-para2-6-2] Para 2.6(2) refers to "an expert not listed in rule
  35.4(3C)(a) to (d) or (3C)(b)(i) to (iv)". r 35.4(3C) has no paragraphs
  (a) to (d) listing experts. The list for soft tissue injury claims is the
  list (i) to (iv) at the end of r 35.4(3B); since S.I. 2021/196
  r 7(a) (31 May 2021) r 35.4(3C)(b)(i) to (iv) is the list for whiplash
  claims. See `furtherReportItem`.
* [QA pd35-para2-6] In para 2.6(1A)(c) "a fixed costs medical report" is not
  the defined term "fixed cost medical report". Para 2.6(3)(a) ends with
  "; and.". In para 2.6(3)(b) the quotation mark after "MedCo" is missing,
  and the terms are listed as "‘fixed cost medical report’, ‘accredited
  medical expert’" against "paragraph 1.2(1), (17)", while r 35.4(3G)(b)
  gives "fixed cost medical report" as paragraph 1.2(17).
* [QA pd35-para3-3] The last paragraph of para 3.3 ends with a closing
  bracket that has no opening bracket.

r 2.8 applies to the periods in paras 9.6, 10.1 and 10.3. All are more than
5 days, so every day counts.
-/

namespace CPR
namespace PD35

open Date Part02 Part35

/-! ## Paras 2.1–2.5: experts' duties -/

/-- Paras 2.1–2.5: what an expert's evidence should be. -/
structure ExpertConduct where
  /-- 2.1: the independent product of the expert. -/
  independent : Bool
  /-- 2.2: objective and unbiased; not an advocate. -/
  objective : Bool
  /-- 2.3: considers all material facts, including adverse ones. -/
  allMaterialFacts : Bool
  /-- 2.4(a): says when a question is outside the expert's expertise. -/
  flagsOutsideExpertise : Bool
  /-- 2.4(b): says when no definite opinion can be reached. -/
  flagsNoDefiniteOpinion : Bool
  deriving DecidableEq, Repr

def ExpertConduct.complies (c : ExpertConduct) : Bool :=
  c.independent && c.objective && c.allMaterialFacts && c.flagsOutsideExpertise
    && c.flagsNoDefiniteOpinion

/-- Para 2.5: a change of view on a material matter after the report is to be
communicated to all parties without delay, and to the court when
appropriate. -/
def changeMustBeCommunicated (afterReport material : Bool) : Bool := afterReport && material

/-! ## Para 2.6: soft tissue and whiplash claims -/

/-- Para 2.6(1), (1A)(a): the first report, where permission is given for a
fixed cost medical report, comes from an accredited medical expert selected
through the MedCo Portal. -/
def firstReportViaMedCo (fixedCostPermission accreditedViaMedCo : Bool) : Bool :=
  !fixedCostPermission || accreditedViaMedCo

/-- Para 2.6(1A)(b) and (d) restate r 35.4(3D) and (3F): a whiplash claimant
living outside England and Wales comes within the MedCo regime only by
choosing examination in England or Wales. -/
theorem abroad_outside_medco (f : ForeignWhiplash) (hl : f.livesOutsideEW = true)
    (he : f.examinedInEW = false) : ¬ f.rule3CApplies := by
  rintro (h | h) <;> simp_all

/-- Para 2.6(2): the r 45.62(2)(b) fee item for a further report from a
listed discipline (r 35.4(3B), (3C)(b)), or none for an unlisted one.

[QA pd35-para2-6-2] Para 2.6(2) cites "rule 35.4(3C)(a) to (d)"; the
soft-tissue list is in r 35.4(3B), as (i) to (iv). -/
def furtherReportItem : Discipline → Option Part45.Disbursements.MedicalItem
  | .consultantOrthopaedicSurgeon => some .orthopaedicReport
  | .consultantAandE => some .aAndEReport
  | .generalPractitioner => some .gpReport
  | .physiotherapist => some .physioReport
  | .other _ => none

/-- The item is fixed exactly for a listed discipline. -/
theorem item_iff_listed (d : Discipline) : (furtherReportItem d).isSome = d.listed := by
  cases d <;> rfl

/-- Para 2.6(2): the cost of a further report from an unlisted expert is not
fixed by r 45.62(2)(b); the recoverable cost is the cost justified, if the
expert is independent. -/
theorem unlisted_cost_not_fixed (n : String) (c : Nat)
    (e : Part45.Disbursements.ExpertIndependence)
    (h : Part45.Disbursements.feeAllowable e = true) :
    Part45.Disbursements.medicalEvidenceRecoverable (furtherReportItem (.other n)) c e = c := by
  simp [Part45.Disbursements.medicalEvidenceRecoverable, furtherReportItem, h]

/-- A further report from a consultant orthopaedic surgeon is fixed at £527
(from 6 April 2025), whatever it costs. -/
example (c : Nat) :
    Part45.Disbursements.medicalEvidenceRecoverable
      (furtherReportItem .consultantOrthopaedicSurgeon) c ⟨false, false, false, false⟩ = 52700 := by
  rfl

/-- A consultant psychiatrist's further report is recovered at its justified
cost, say £900. -/
example : Part45.Disbursements.medicalEvidenceRecoverable
    (furtherReportItem (.other "psychiatrist")) 90000 ⟨false, false, false, false⟩ = 90000 := by
  rfl

/-- Para 2.6(1A)(c) restates r 35.4(3E): a report on a more serious injury
from a doctor on the GMC Specialist Register that evidences the whiplash
injury may be used instead of a fixed cost medical report
([QA pd35-para2-6]: the paragraph says "fixed costs"). -/
theorem serious_injury_report_suffices (r : MedicalReport) (h : r.seriousInjuryException) :
    fixedCostRequirementMet .whiplash r := .inl h

/-- Para 2.6(3): where each defined term comes from. r 35.4(3G) gives the
paragraph numbers for "fixed cost medical report" and "soft tissue injury
claim" (1.1(10A), (16A)) and for "fixed cost medical report" and "whiplash
injury" (1.2(17), (38)). -/
inductive DefinedTerm
  | accreditedMedicalExpert
  | fixedCostMedicalReport
  | medCo
  | softTissueInjuryClaim
  | whiplashInjury
  deriving DecidableEq, Repr

/-- Para 2.6(3)(a): the RTA protocol paragraphs for soft tissue claims, read
"respectively". -/
def softTissueSource : DefinedTerm → Option String
  | .accreditedMedicalExpert => some "1.1(A1)"
  | .fixedCostMedicalReport => some "1.1(10A)"
  | .medCo => some "1.1(12A)"
  | .softTissueInjuryClaim => some "1.1(16A)"
  | .whiplashInjury => none

/-- Para 2.6(3)(b) and r 35.4(3G)(b): the whiplash protocol paragraphs.

Modelling choice: [QA pd35-para2-6] para 2.6(3)(b) lists the terms in an
order that pairs "fixed cost medical report" with para 1.2(1). The model
follows r 35.4(3G)(b), which gives para 1.2(17), and assigns para 1.2(1) to
"accredited medical expert". -/
def whiplashSource : DefinedTerm → Option String
  | .accreditedMedicalExpert => some "1.2(1)"
  | .fixedCostMedicalReport => some "1.2(17)"
  | .medCo => some "1.2(19)"
  | .whiplashInjury => some "1.2(38)"
  | .softTissueInjuryClaim => none

/-- The PD and r 35.4(3G) agree on the source of the soft tissue
definitions. -/
example : softTissueSource .fixedCostMedicalReport = some "1.1(10A)" ∧
    softTissueSource .softTissueInjuryClaim = some "1.1(16A)" := ⟨rfl, rfl⟩

/-! ## Paras 3.1–3.3: the expert's report -/

/-- Para 3.2: what an expert's report must contain. -/
structure ReportItems where
  /-- 3.1: addressed to the court, not the instructing party. -/
  addressedToCourt : Bool
  /-- 3.2(1): the expert's qualifications. -/
  qualifications : Bool
  /-- 3.2(2): literature and other material relied on. -/
  literature : Bool
  /-- 3.2(3): the substance of all material facts and instructions. -/
  factsAndInstructions : Bool
  /-- 3.2(4): which facts are within the expert's own knowledge. -/
  ownKnowledge : Bool
  /-- 3.2(5): who carried out any test, their qualifications, and whether
  under supervision. -/
  testsAttributed : Bool
  /-- Whether there is a range of opinion on the matters dealt with. -/
  rangeOfOpinion : Bool
  /-- 3.2(6): a summary of the range and reasons for the expert's own
  opinion. -/
  rangeSummarised : Bool
  /-- 3.2(7): a summary of conclusions. -/
  conclusionsSummary : Bool
  /-- Whether the opinion is qualified. -/
  qualifiedOpinion : Bool
  /-- 3.2(8): the qualification is stated. -/
  qualificationStated : Bool
  /-- 3.2(9)(a): understands and has complied with the duty to the court. -/
  dutyStatement : Bool
  /-- 3.2(9)(b): aware of Part 35, PD 35 and the 2014 Guidance. -/
  awarenessStatement : Bool
  /-- 3.3: the statement of truth in the prescribed form. -/
  statementOfTruth : Bool
  deriving DecidableEq, Repr

/-- Paras 3.2–3.3 ("must") are met. Para 3.1 is a "should" and is not a
condition. -/
def ReportItems.complete (r : ReportItems) : Bool :=
  r.qualifications && r.literature && r.factsAndInstructions && r.ownKnowledge
    && r.testsAttributed && (!r.rangeOfOpinion || r.rangeSummarised) && r.conclusionsSummary
    && (!r.qualifiedOpinion || r.qualificationStated) && r.dutyStatement
    && r.awarenessStatement && r.statementOfTruth

/-- r 35.10(1) requires compliance with PD 35. A report complete under
paras 3.2–3.3, with the r 35.10(2) and (3) matters, is complete under
r 35.10. -/
def toRule (r : ReportItems) (dutyStatementAtEnd : Bool) : ReportContents :=
  ⟨r.complete, dutyStatementAtEnd, r.factsAndInstructions⟩

theorem complete_meets_r35_10 (r : ReportItems) (h : r.complete = true) :
    (toRule r true).complete := by
  refine ⟨h, rfl, ?_⟩
  simp only [ReportItems.complete, Bool.and_eq_true] at h
  exact h.1.1.1.1.1.1.1.1.2

/-- A report with no statement of truth never complies with r 35.10(1). -/
theorem no_statement_of_truth (r : ReportItems) (b : Bool) (h : r.statementOfTruth = false) :
    ¬ (toRule r b).complete := by
  rintro ⟨h', -⟩; simp [toRule, ReportItems.complete, h] at h'

/-- Para 3.3: the two paragraphs of the expert's statement of truth. -/
def statementOfTruth : List String :=
  ["I confirm that I have made clear which facts and matters referred to in this report are " ++
    "within my own knowledge and which are not. Those that are within my own knowledge I " ++
    "confirm to be true. The opinions I have expressed represent my true and complete " ++
    "professional opinions on the matters to which they refer.",
   "I understand that proceedings for contempt of court may be brought against anyone who " ++
    "makes, or causes to be made, a false statement in a document verified by a statement of " ++
    "truth without an honest belief in its truth."]

/-! ## Paras 4–8 -/

/-- Para 4: the document served under a r 35.9 direction must give enough of
the facts, tests, experiments and assumptions underlying the information to
let the recipient interpret it and assess its significance. -/
structure InformationDocument where
  facts : Bool
  tests : Bool
  experiments : Bool
  assumptions : Bool
  deriving DecidableEq, Repr

def InformationDocument.sufficient (d : InformationDocument) : Bool :=
  d.facts && d.tests && d.experiments && d.assumptions

/-- Para 4 applies to a document served under a r 35.9 direction. No such
direction can be given where the information is reasonably available to the
other party, even if the first party has access to it. -/
theorem para4_needs_direction : ¬ mayDirectInformation true true := by
  rintro ⟨-, h⟩; cases h

/-- Para 5: an expert may be cross-examined on the contents of the
instructions if the instructing party consents or the court permits. The court
may permit only if satisfied that there are reasonable grounds to consider
the statement of the instructions inaccurate or incomplete (r 35.10(4)), and
then allows it where it appears in the interests of justice. -/
abbrev mayCrossExamineOnInstructions (instructingPartyConsents reasonableGrounds
    interestsOfJustice : Bool) : Prop :=
  instructingPartyConsents = true ∨ (reasonableGrounds = true ∧ interestsOfJustice = true)

/-- Para 5 and r 35.10(4) agree: without reasonable grounds, and without
consent, there is no cross-examination on the instructions. -/
theorem para5_matches_rule (j : Bool) :
    ¬ mayCrossExamineOnInstructions false false j ∧
      ¬ courtMayOrderOnInstructions false .questioningByOtherParty := by
  refine ⟨?_, no_instructions_disclosure_without_grounds.2⟩
  rintro (h | ⟨h, -⟩) <;> cases h

/-- Para 6.1: questions sent direct to an expert under r 35.6 are copied to
the other parties at the same time. -/
def questionsCopiedInTime (sentOn copiedOn : Date) : Bool := copiedOn == sentOn

/-- Para 6.2: who pays the expert's fees for answering questions, subject to
the court's later decision on costs. -/
inductive FeePayer
  | instructingParty
  | questioningParty
  deriving DecidableEq, Repr

def answerFeePayer : FeePayer := .instructingParty

/-- Para 7: the circumstances the court takes into account when deciding on
permission and on a single joint expert. -/
structure SJEFactors where
  /-- (a) proportionality of separate experts: amount, importance,
  complexity. -/
  amountInDispute : Nat
  importance : String
  complexity : String
  /-- (b) a single joint expert would resolve the issue more speedily and
  cost-effectively. -/
  sjeMoreEfficient : Bool
  /-- (c) whether the evidence goes to liability, causation or quantum. -/
  issueKind : String
  /-- (d) established area of knowledge, or a range of opinion likely. -/
  establishedArea : Bool
  /-- (e) a party has already instructed an expert, and whether properly. -/
  alreadyInstructed : Bool
  /-- (f) r 35.6 questions may remove the need for a second expert. -/
  questionsSuffice : Bool
  /-- (g) questions to a single joint expert may not deal with all issues. -/
  questionsMayNotSuffice : Bool
  /-- (h) a conference may be needed that makes a single joint expert
  impractical. -/
  conferenceNeeded : Bool
  /-- (i) a claim to privilege makes a single joint expert inappropriate. -/
  privilegeClaim : Bool

/-- Para 8: who serves an order affecting an expert on that expert. -/
inductive OrderServer
  | instructingParty
  | claimant
  deriving DecidableEq, Repr

def orderServer (singleJoint : Bool) : OrderServer :=
  if singleJoint then .claimant else .instructingParty

/-! ## Paras 9.1–9.8: discussions between experts -/

/-- Para 9.2: what the discussion is to identify. -/
structure DiscussionOutcome where
  /-- (i) the extent of agreement. -/
  agreement : Bool
  /-- (ii) the points of and short reasons for disagreement. -/
  disagreement : Bool
  /-- (iii) action to resolve outstanding disagreement. -/
  action : Bool
  /-- (iv) further material issues and the extent of agreement on them. -/
  furtherIssues : Bool
  deriving DecidableEq, Repr

def DiscussionOutcome.complete (o : DiscussionOutcome) : Bool :=
  o.agreement && o.disagreement && o.action && o.furtherIssues

/-- Para 9.4: who may attend the experts' discussion besides the experts:
parties and their representatives only by court order or with the agreement
of all parties and the experts. -/
def othersMayAttend (courtOrders allPartiesAndExpertsAgree : Bool) : Bool :=
  courtOrders || allPartiesAndExpertsAgree

/-- Para 9.6: the dates for the joint statement. -/
structure JointStatementDates where
  cal : Calendar
  /-- The end of the discussion. -/
  discussionEnded : Date
  /-- The date the statement was signed. -/
  signedOn : Date
  /-- The date copies were provided to the parties. -/
  providedOn : Date

/-- Para 9.6: signed within 7 days of the end of the discussion, and provided
to the parties no later than 14 days after signing. -/
abbrev JointStatementDates.inTime (j : JointStatementDates) : Prop :=
  withinDaysAfter j.cal 7 j.discussionEnded j.signedOn ∧
    withinDaysAfter j.cal 14 j.signedOn j.providedOn

/-- Para 9.6 as arithmetic: both periods exceed 5 days, so every day counts;
the parties have the statement at most 21 days after the discussion. -/
theorem inTime_iff (j : JointStatementDates) :
    j.inTime ↔ (j.discussionEnded.num ≤ j.signedOn.num ∧
      j.signedOn.num ≤ j.discussionEnded.num + 7) ∧
      (j.signedOn.num ≤ j.providedOn.num ∧ j.providedOn.num ≤ j.signedOn.num + 14) := by
  unfold JointStatementDates.inTime
  rw [withinDaysAfter_long j.cal (by decide), withinDaysAfter_long j.cal (by decide)]

theorem provided_within_21 (j : JointStatementDates) (h : j.inTime) :
    j.providedOn.num ≤ j.discussionEnded.num + 21 := by
  have := (inTime_iff j).mp h; omega

/-- Para 9.6 fills in r 35.12(3): the joint statement must cover the
disagreements with reasons (`Part35.JointStatement.compliant`). Para 9.8: an
expert who significantly alters an opinion adds a note or addendum
explaining the change. -/
def addendumRequired (significantChange : Bool) : Bool := significantChange

/-- Para 9.7: the experts do not need the parties' authority to sign. -/
def partiesAuthorityNeeded : Bool := false

/-! ## Paras 10.1–10.4: assessors -/

/-- Paras 10.1–10.3: the dates in the appointment of an assessor. -/
structure AssessorAppointment where
  cal : Calendar
  /-- 10.1: the date the court notifies the parties. -/
  notifiedOn : Date
  /-- The date the court makes the appointment. -/
  appointedOn : Date
  /-- 10.3: the date a party received the notification. -/
  receivedOn : Date
  /-- 10.3: the date any objection was filed. -/
  objectionFiledOn : Option Date

/-- Para 10.1: the notice is given not less than 21 days before the
appointment. -/
abbrev AssessorAppointment.noticeInTime (a : AssessorAppointment) : Prop :=
  atLeastDaysBefore a.cal 21 a.appointedOn a.notifiedOn

/-- Para 10.3: an objection is in time if filed within 7 days of receipt. -/
abbrev AssessorAppointment.objectionInTime (a : AssessorAppointment) : Prop :=
  ∃ d, a.objectionFiledOn = some d ∧ withinDaysAfter a.cal 7 a.receivedOn d

/-- Para 10.1: 21 clear days, so notice must be given at least 22 days before
the appointment. -/
theorem noticeInTime_iff (a : AssessorAppointment) :
    a.noticeInTime ↔ a.notifiedOn.num + 22 ≤ a.appointedOn.num :=
  atLeastDaysBefore_long a.cal (by decide) _ _

/-- Paras 10.1 and 10.3: a party that receives the notice when it is given
and objects in time objects before the appointment. -/
theorem objection_before_appointment (a : AssessorAppointment) (h1 : a.noticeInTime)
    (h2 : a.objectionInTime) (hr : a.receivedOn = a.notifiedOn) :
    ∃ d, a.objectionFiledOn = some d ∧ d.num < a.appointedOn.num := by
  obtain ⟨d, hd, hw⟩ := h2
  have h1' := (noticeInTime_iff a).mp h1
  have hw' := (withinDaysAfter_long a.cal (by decide) _ _).mp hw
  rw [hr] at hw'
  exact ⟨d, hd, by omega⟩

/-- Para 10.4 (r 35.15(4)): the assessor's report goes to the parties; the
assessor gives no oral evidence and is not cross-examined. -/
def assessorCrossExaminable : Bool := false

/-! ## Paras 11.1–11.4: concurrent expert evidence -/

/-- Para 11.4: the stages of concurrent evidence on each agenda issue, after
the experts have taken the oath or affirmed. -/
inductive ConcurrentStage
  /-- (1) the judge asks each expert in turn and may invite comment and
  questions between experts. -/
  | judgeQuestions
  /-- (2) the parties' representatives question the experts. -/
  | representativesQuestions
  /-- (3) the judge may summarise and ask the experts to confirm or
  correct. -/
  | judgeSummary
  deriving DecidableEq, Repr

/-- Para 11.4: the default order of the stages, subject to the judge's
discretion to modify it. -/
def defaultOrder : List ConcurrentStage := [.judgeQuestions, .representativesQuestions, .judgeSummary]

/-- Para 11.4(2): what the representatives' questions are directed to. -/
inductive QuestionPurpose
  | testingCorrectness
  | seekingClarification
  | elicitingOmittedEvidence
  deriving DecidableEq, Repr

/-- Para 11.4: the judge's questioning comes before the representatives'. -/
theorem judge_first : defaultOrder.head? = some .judgeQuestions := rfl

/-- Para 11.3: the agenda is based on the areas of disagreement in the
joint statements under r 35.12. -/
def agendaFrom (s : JointStatement) : List String := s.disagreed

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 9.6: after a discussion ending on Friday 17 December 2027, the joint
statement must be signed by Friday 24 December 2027. If it is signed on that
day, copies are due to the parties by Friday 7 January 2028, 14 days after
signing. The Christmas bank holidays count, as both periods exceed 5 days. -/
example : (JointStatementDates.mk ew (ymd 2027 12 17) (ymd 2027 12 24) (ymd 2028 1 7)).inTime := by
  decide
example : ¬ (JointStatementDates.mk ew (ymd 2027 12 17) (ymd 2027 12 24) (ymd 2028 1 8)).inTime := by
  decide
example : ¬ (JointStatementDates.mk ew (ymd 2027 12 17) (ymd 2027 12 27) (ymd 2028 1 7)).inTime := by
  decide

/-- Para 10.1: for an appointment on Monday 7 June 2027, notice must be given
by Sunday 16 May 2027 (21 clear days, 17 May to 6 June). -/
example : lastDayBefore ew 21 (ymd 2027 6 7) = some (ymd 2027 5 16) := by decide

/-- Para 10.3: notice received on Monday 17 May 2027; an objection filed on
Monday 24 May is in time, and one filed on Tuesday 25 May is late. -/
example : (AssessorAppointment.mk ew (ymd 2027 5 14) (ymd 2027 6 7) (ymd 2027 5 17)
    (some (ymd 2027 5 24))).objectionInTime := by decide
example : ¬ (AssessorAppointment.mk ew (ymd 2027 5 14) (ymd 2027 6 7) (ymd 2027 5 17)
    (some (ymd 2027 5 25))).objectionInTime := by decide

end PD35
end CPR
