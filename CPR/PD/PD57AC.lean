import CPR.Part22.Main
import CPR.Part32.Main

/-!
# Practice Direction 57AC: Trial Witness Statements in the Business and Property Division

Supplements CPR Part 57A.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-57a-business-and-property-courts/practice-direction-57ac-trial-witness-statements-in-the-business-and-property-courts>,
page "Updated: Saturday, 6 April 2024", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para          | Subject                                                   | Status |
|---------------|-----------------------------------------------------------|--------|
| 1.1           | Application: trial witness statements signed on or after 6 April 2021 | formalised |
| 1.2           | Definitions                                               | formalised |
| 1.3           | Proceedings excluded unless the court directs             | formalised |
| 1.4–1.5       | Other requirements still apply; precedence                | formalised |
| 2.1–2.2       | Purpose of a trial witness statement                      | structural |
| 3.1–3.4       | Content; PD 32 paras 18.1–18.2; Statement of Best Practice | formalised |
| 4.1–4.2       | Statement of truth and witness confirmation               | formalised (linked to r 22.1(1)(b)) |
| 4.3–4.4       | Certificate of compliance                                 | formalised |
| 5.1–5.3       | Sanctions                                                 | formalised |
| Appendix 1–2  | Best practice: memory; principles                         | formalised (2.3, 2.6); rest structural |
| Appendix 3    | Best practice: documents, drafts, interviews, litigants in person | formalised |

Counts: 10 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The rules cited (rr 1.1, 2.3, 8.5, 8.6, 22.1, 32.1, 32.2, 32.4, 32.5, 32.6,
32.15) are current on legislation.gov.uk to 14 December 2026, and PD 32
paras 18.1, 18.2, 20.2 and 23 say what PD 57AC says they say. Points in the
text:

* [QA pd57ac-para1-2] Para 1.2 defines "relevant court guide" by reference to
  "paragraph 1.7 of Practice Direction 57AA". PD 57AA has no para 1.7; the
  court guides are in para 1.6.
* [QA pd57ac-para1-3] Para 1.3(1) names the "Financial Service and Markets
  Act 2000" and para 1.3(6) the "Inheritance (Provision for Family
  Dependants) Act 1975"; the short titles are the Financial Services and
  Markets Act 2000 and the Inheritance (Provision for Family and Dependants)
  Act 1975.
* [QA pd57ac-para1-3-4] Para 1.3(4) refers to claims "listed in Part II of
  Practice Direction 49A" and claims under Council Regulation (EC)
  No 2157/2001 "listed in Part III of Practice Direction 49A". PD 49A is
  divided into Sections, not Parts; its Section III lists only applications
  under s 59 of the Criminal Justice and Police Act 2001 (paras 19 to 25 are
  "Omitted"), and nothing in PD 49A now refers to that Regulation.
* [QA pd57ac-para1-3-5] Para 1.3(5) excludes "an application under Part II
  of The Companies (Cross-Border Mergers) Regulations 2007". Those
  Regulations were revoked on 31 December 2020 by S.I. 2019/348, regs 2 and
  5(a), before the practice direction first applied (6 April 2021).
* [QA pd57ac-para4-1] Para 4.1 refers to "rule 22.1(b)"; the requirement for
  a witness statement to be verified is r 22.1(1)(b).
* [QA pd57ac-slips] Para 1.4 has no full stop. Appendix para 3.10 is printed
  "3.10Wherever", joins sub-paragraphs (1) and (2) without "and", and ends
  sub-paragraph (2) with a comma before a new sentence.
-/

namespace CPR
namespace PD57AC

open Date

/-! ## Para 1: application and definitions -/

/-- Para 1.1: the practice direction applies only to trial witness statements
signed on or after 6 April 2021. -/
def commencement : Date := Date.ofYMD 2021 4 6

/-- Para 1.2: how a witness statement comes to be a trial witness
statement. -/
inductive Source
  /-- Served under an order made under r 32.4(2). -/
  | r32_4_2Order
  /-- Served under r 8.5 (Part 8 evidence). -/
  | r8_5
  /-- Served under an order under r 8.6(1)(b) (permission to rely on
  evidence). -/
  | r8_6_1_bOrder
  /-- Prepared for the trial of an unfair prejudice petition (s 994
  Companies Act 2006) or a contributory's just and equitable winding-up
  petition (s 122(1)(g) Insolvency Act 1986). -/
  | petitionTrial
  /-- Any other witness statement (for example for an interim
  application, r 32.6). -/
  | other
  deriving DecidableEq, Repr

/-- Para 1.2: a "trial witness statement", including supplemental and reply
statements that the court allows. -/
def Source.isTrialStatement : Source → Bool
  | .other => false
  | _ => true

/-- Para 1.3: the proceedings excluded unless the court directs that the
practice direction applies.

[QA pd57ac-para1-3] [QA pd57ac-para1-3-4] The model reads items (1) and (6)
with the Acts' correct short titles, and item (4) with the Sections of PD 49A
in place of the "Parts" it names. -/
inductive Exclusion
  /-- (1) Part VII Financial Services and Markets Act 2000 transfer
  schemes. -/
  | fsmaPartVII
  /-- (2) Part XXV FSMA injunctions or restitution. -/
  | fsmaPartXXV
  /-- (3) insolvency applications (other than a contributory's just and
  equitable petition), special insolvency regimes and the Cross-Border
  Insolvency Regulations 2006. -/
  | insolvency
  /-- (4) Companies Act 2006 claims in PD 49A, Part 26A, restoration under
  s 1029, Regulation (EC) 2157/2001. -/
  | companies
  /-- (5) the Companies (Cross-Border Mergers) Regulations 2007.

  [QA pd57ac-para1-3-5] The Regulations were revoked on 31 December 2020
  (S.I. 2019/348, regs 2 and 5(a)). -/
  | crossBorderMergers
  /-- (6) proceedings within CPR Part 57. -/
  | part57
  /-- (7) IPEC proceedings within Section V of PD 63. -/
  | ipecSectionV
  /-- (8) proceedings under CPR Part 64. -/
  | part64
  /-- (9) TCC adjudication proceedings (Section 9 of the TCC Guide). -/
  | tccAdjudication
  /-- (10) rectification of pension scheme documents. -/
  | pensionRectification
  deriving DecidableEq, Repr

/-- The facts about a witness statement relevant to para 1. -/
structure Statement where
  /-- The proceedings are in the Business and Property Division. -/
  inBPD : Bool
  source : Source
  signedOn : Date
  /-- Para 1.3: the proceedings fall within an exclusion. -/
  exclusion : Option Exclusion
  /-- Para 1.3: the court has directed that the practice direction apply. -/
  courtDirectsApplication : Bool
  deriving DecidableEq, Repr

/-- Paras 1.1–1.3: the practice direction applies to the statement. -/
def Statement.pdApplies (s : Statement) : Bool :=
  s.inBPD && s.source.isTrialStatement && decide (commencement.num ≤ s.signedOn.num) &&
    (s.exclusion.isNone || s.courtDirectsApplication)

/-- A statement signed on 5 April 2021 is outside the practice direction,
whatever proceedings it is in. -/
theorem signed_before_outside (s : Statement) (h : s.signedOn = Date.ofYMD 2021 4 5) :
    s.pdApplies = false := by
  simp [Statement.pdApplies, h, commencement, Date.ofYMD]

/-- A witness statement for an interim application is outside the practice
direction (para 1.1(2)). -/
theorem interim_outside (s : Statement) (h : s.source = .other) : s.pdApplies = false := by
  simp [Statement.pdApplies, h, Source.isTrialStatement]

/-- Probate and other Part 57 proceedings are outside the practice direction
unless the court directs otherwise (para 1.3(6)). -/
theorem part57_outside (s : Statement) (h : s.exclusion = some .part57)
    (hc : s.courtDirectsApplication = false) : s.pdApplies = false := by
  simp [Statement.pdApplies, h, hc]

/-- Para 1.2: a "trial" is a final trial hearing, of all issues or some, in
Part 7 or Part 8 proceedings or on the two kinds of petition. -/
inductive TrialKind
  | part7
  | part8
  | unfairPrejudicePetition
  | justAndEquitablePetition
  deriving DecidableEq, Repr

/-- Para 1.2: the relevant legal representative is one authorised to conduct
litigation who has had responsibility for explaining the purpose and proper
content of trial witness statements to the witness. -/
abbrev isRelevantLegalRepresentative (authorisedToConductLitigation responsibleForExplaining :
    Bool) : Prop :=
  authorisedToConductLitigation = true ∧ responsibleForExplaining = true

/-- Para 1.5: where PD 57AC and another practice direction are
inconsistent, PD 57AC prevails. -/
def prevails {α : Type} (inconsistent : Bool) (pd57ac other : α) : α :=
  if inconsistent then pd57ac else other

/-! ## Para 3: content -/

/-- Paras 3.1–3.4: the content requirements. -/
structure Content where
  /-- 3.1(1) only evidence of facts to be proved at trial by witnesses on the
  issues of fact. -/
  onlyFactsInIssue : Bool
  /-- 3.1(2) only evidence the witness would be asked to give, and would be
  allowed to give, in chief. -/
  onlyEvidenceInChief : Bool
  /-- 3.2 only matters of which the witness has personal knowledge. -/
  personalKnowledgeOnly : Bool
  /-- 3.2 a list of documents the witness referred to or was referred to. -/
  documentList : Bool
  /-- 3.3 compliance with PD 32 paras 18.1 and 18.2. -/
  pd32_18 : Bool
  deriving DecidableEq, Repr

def Content.complies (c : Content) : Bool :=
  c.onlyFactsInIssue && c.onlyEvidenceInChief && c.personalKnowledgeOnly && c.documentList &&
    c.pd32_18

/-- Para 3.3: a witness's "own language" includes any language in which the
witness is fluent enough to give oral evidence, including under
cross-examination, and is not limited to a first or native language. -/
def isOwnLanguage (firstLanguage fluentForCrossExamination : Bool) : Bool :=
  firstLanguage || fluentForCrossExamination

/-- A witness fluent in English may give a statement in English though it is
not their first language. -/
theorem second_language_ok : isOwnLanguage false true = true := rfl

/-! ## Para 4: confirmation and certificate -/

/-- Paras 4.1–4.4: the verification of a trial witness statement. -/
structure Verification where
  /-- 4.1: a statement of truth (r 22.1(1)(b), PD 32 para 20.2). -/
  statementOfTruth : Bool
  /-- 4.1: the witness confirmation, signed by the witness. -/
  witnessConfirmation : Bool
  /-- 4.2: the court has given permission to vary or depart from the
  confirmation. -/
  confirmationVaried : Bool
  /-- 4.3: the certificate of compliance, signed by the relevant legal
  representative. -/
  certificate : Bool
  /-- 4.3: the relevant party was a litigant in person when the statement was
  signed. -/
  partyInPerson : Bool
  /-- 4.3–4.4: the court has dispensed with the certificate. -/
  certificateDispensed : Bool
  deriving DecidableEq, Repr

/-- Paras 4.1 and 4.3: the statement is properly verified. -/
def Verification.complies (v : Verification) : Bool :=
  v.statementOfTruth && (v.witnessConfirmation || v.confirmationVaried) &&
    (v.certificate || v.partyInPerson || v.certificateDispensed)

/-- A litigant in person's statement needs no certificate. -/
theorem lip_no_certificate (v : Verification) (h : v.partyInPerson = true) :
    v.complies = (v.statementOfTruth && (v.witnessConfirmation || v.confirmationVaried)) := by
  simp [Verification.complies, h]

/-- Para 4.1 and r 22.1(1)(b): a trial witness statement is a witness
statement and must be verified by a statement of truth.

[QA pd57ac-para4-1] Para 4.1 cites "rule 22.1(b)"; the provision is
r 22.1(1)(b). -/
theorem trial_statement_verified (o : Bool) :
    (Part22.Document.mk .witnessStatement false o).mustBeVerified = true :=
  Part22.witnessStatement_must_be_verified _ rfl

/-- Paras 4.2 and 4.4: applications to vary the confirmation or the
certificate may be, and generally should be, made without notice for
decision without a hearing. -/
def variationApplicationWithoutNotice : Bool := true

/-! ## Para 5: sanctions -/

/-- Para 5.2: the orders the court may make where a party fails to comply. -/
inductive Sanction
  /-- (1) refuse or withdraw permission to rely on, or strike out, part or
  all of a statement. -/
  | refuseOrStrikeOut
  /-- (2) order the statement to be re-drafted. -/
  | redraft
  /-- (3) an adverse costs order. -/
  | adverseCosts
  /-- (4) order evidence in chief to be given orally. -/
  | oralEvidenceInChief
  deriving DecidableEq, Repr

/-- Para 5.2: a para 5.2 sanction is available, on application or of the
court's own motion, only where a party has failed to comply with the
practice direction. Para 5.1 preserves the court's other powers. -/
abbrev maySanction (partyFailedToComply : Bool) (_s : Sanction) : Prop :=
  partyFailedToComply = true

/-- Para 5.3: a statement without a certificate may be struck out where
there is reason to consider that the party acted in person when it was
signed in order to avoid para 4.3. -/
abbrev mayStrikeOutUncertified (certificate reasonToConsiderAvoidance : Bool) : Prop :=
  certificate = false ∧ reasonToConsiderAvoidance = true

/-! ## Appendix: the Statement of Best Practice -/

/-- Appendix para 2.3(1): the ways a witness may have witnessed a matter
personally. -/
inductive Perception
  | sight
  | hearing
  | smell
  | touch
  | taste
  /-- A matter internal to the witness's mind (what they thought, or why they
  acted). -/
  | internal
  /-- Learned from documents or from others. -/
  | secondHand
  deriving DecidableEq, Repr

/-- Appendix para 2.3(1): a matter is witnessed personally only if it was
perceived through the five primary senses or is internal to the witness's
mind. -/
def Perception.personal : Perception → Bool
  | .secondHand => false
  | _ => true

/-- Appendix para 2.3(2): evidence of something said to the witness may be
given if the fact that it was said is itself relevant, or if its truth is
relevant and it is relied on as hearsay. -/
def statementToWitnessAdmissible (factOfStatementRelevant truthRelevant reliedOnAsHearsay : Bool) :
    Bool :=
  factOfStatementRelevant || (truthRelevant && reliedOnAsHearsay)

/-- Appendix para 2.6: memory may be refreshed by a document only if the
witness created or saw it while the facts were fresh in their mind. -/
def mayRefreshFrom (createdOrSawWhileFresh : Bool) : Bool := createdOrSawWhileFresh

/-- Appendix para 3.1: which paragraphs of section 3 apply. Paras 3.2–3.8
always apply; paras 3.9–3.13 apply only where the relevant party is
represented; and paras 3.14–3.16 apply only where it is a litigant in person
when the statement is prepared and signed. -/
def appendixParaApplies (partyInPerson : Bool) (para : Nat) : Bool :=
  if 2 ≤ para ∧ para ≤ 8 then true
  else if 9 ≤ para ∧ para ≤ 13 then !partyInPerson
  else if 14 ≤ para ∧ para ≤ 16 then partyInPerson
  else false

/-- No paragraph of Appendix section 3 after 3.8 applies both to a
represented party and to a litigant in person. -/
theorem represented_and_lip_disjoint (p : Nat) (h : 9 ≤ p) :
    ¬ (appendixParaApplies true p = true ∧ appendixParaApplies false p = true) := by
  unfold appendixParaApplies
  by_cases h1 : p ≤ 8
  · omega
  · by_cases h2 : p ≤ 13
    · simp [h1, h2, h]
    · by_cases h3 : p ≤ 16 <;> simp [h1, h2, h3, h] <;> omega

/-- Appendix para 3.4: the cases in which a statement may refer to a
document beyond the para 3.2 list. -/
inductive DocumentReference
  /-- (1) to prove or disprove its content, date or authenticity. -/
  | contentDateAuthenticity
  /-- (2) to explain how the witness understood it at the time. -/
  | understanding
  /-- (3) to confirm whether the witness saw it at the relevant time. -/
  | sawAtTime
  /-- Para 3.7: recollection refreshed by the document. -/
  | refreshment
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Appendix para 3.4: a reference to a document is permitted only in the
listed cases and, for (1) to (3), only if the evidence is relevant. -/
def referencePermitted (r : DocumentReference) (relevant : Bool) : Bool :=
  match r with
  | .refreshment => true
  | .other => false
  | _ => relevant

/-- Appendix para 3.11: the conduct of an interview. -/
structure Interview where
  /-- (1) no leading questions on important contentious matters. -/
  noLeadingOnContentious : Bool
  /-- (2) open questions as much as possible. -/
  openQuestions : Bool
  /-- (3) recorded, dated and retained. -/
  recorded : Bool
  deriving DecidableEq, Repr

def Interview.complies (i : Interview) : Bool :=
  i.noLeadingOnContentious && i.openQuestions && i.recorded

/-- Appendix para 3.12: a statement not based on an interview says so at the
beginning and describes the process used. -/
def processStated (basedOnInterview statesProcess : Bool) : Bool :=
  basedOnInterview || statesProcess

/-! ## Dated example -/

/-- A trial witness statement in a Business List claim, served under a
r 32.4(2) order and signed on Tuesday 6 April 2021, is within the practice
direction. -/
example : (Statement.mk true .r32_4_2Order (Date.ofYMD 2021 4 6) none false).pdApplies = true := by
  decide
example : (Date.ofYMD 2021 4 6).weekday = .tuesday := by decide

end PD57AC
end CPR
