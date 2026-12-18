import CPR.Part71.Main

/-!
# Practice Direction 71: Orders to Obtain Information from Judgment Debtors

Supplements CPR Part 71.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part71/pd_part71>,
page "Updated: Tuesday, 6 April 2021", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026),
through `CPR/Part71/Main.lean`.

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| 1.1     | Forms N316 and N316A                                          | formalised |
| 1.2     | Contents of the application notice                            | formalised |
| 1.3     | Reference by the court officer to a judge                     | formalised |
| 2.1–2.2 | Where the debtor attends; questioning before a judge          | formalised |
| 3       | Who may serve the order                                       | formalised |
| 4.1–4.3 | Questioning by a court officer: standard questions, record    | formalised |
| 5.1–5.2 | Questioning before a judge                                    | formalised |
| 6       | Certificate of the failure referred under r 71.8(1)           | formalised |
| 7.1–7.2 | Suspended order punishing non-compliance                      | formalised |
| 8.1–8.6 | Breach of the terms of suspension; discharge                  | formalised |
| Appendices A–B | Forms EX140 and EX141                                  | structural |

Counts: 10 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The rules cited (rr 3.2, 71.2, 71.3, 71.5(1)(a) and (2), 71.6, 71.8(1)–(3),
81.9 and 81.10) exist on legislation.gov.uk and say what the practice
direction attributes to them. Points in the text:

* [QA pd71-para5-1] Para 5.1 reads "Where the hearing takes places before a
  judge" (`questionedBy`).
-/

namespace CPR
namespace PD71

open Date Part71

/-! ## Para 1: the application notice -/

/-- Para 1.1: the practice forms. -/
inductive Form
  /-- N316: to question an individual judgment debtor. -/
  | n316
  /-- N316A: to question an officer of a company or other corporation. -/
  | n316A
  deriving DecidableEq, Repr

/-- Para 1.1: the form for the person to be questioned (r 71.2(1)). -/
def formFor : Attendee → Form
  | .debtor => .n316
  | .officer => .n316A

/-- Para 1.2: what the application notice contains. -/
structure Notice where
  debtorKind : DebtorKind
  /-- (1) name and address of the judgment debtor. -/
  debtorNameAddress : Bool
  /-- (2) the judgment or order to be enforced. -/
  judgmentIdentified : Bool
  /-- Whether the judgment is for the payment of money. -/
  money : Bool
  /-- (3) the amount presently owed. -/
  amountOwed : Bool
  /-- (4)(a)–(b) name, address and position of the officer to attend. -/
  officerDetails : Bool
  /-- (5) whether questioning before a judge is sought. -/
  beforeJudgeSought : Bool
  /-- (5) the reasons for that request. -/
  beforeJudgeReasons : Bool
  /-- (6) whether specific documents are to be produced. -/
  documentsSought : Bool
  /-- (6) the documents identified. -/
  documentsIdentified : Bool
  /-- (7) for a non-money judgment, the matters for questioning. -/
  matters : Bool
  deriving DecidableEq, Repr

/-- Para 1.2: the notice contains what the case requires. -/
def Notice.complete (n : Notice) : Bool :=
  n.debtorNameAddress && n.judgmentIdentified
    && (!n.money || n.amountOwed)
    && (n.debtorKind != .corporation || n.officerDetails)
    && (!n.beforeJudgeSought || n.beforeJudgeReasons)
    && (!n.documentsSought || n.documentsIdentified)
    && (n.money || n.matters)

/-- A request to be questioned before a judge without reasons is incomplete. -/
theorem judge_needs_reasons (n : Notice) (h : n.beforeJudgeSought = true)
    (hr : n.beforeJudgeReasons = false) : n.complete = false := by
  simp [Notice.complete, h, hr]

/-- r 71.2(3) and (5): a notice in the PD 71 form with the para 1.2
information leads to an order. -/
def ruleApplication (n : Notice) (a : Attendee) (f : Form) (topics : List Topic) : Application :=
  ⟨n.debtorKind, a, topics, n.complete && f == formFor a⟩

theorem complete_notice_order (n : Notice) (h : n.complete = true) :
    (ruleApplication n .debtor .n316 [.means]).orderIssued = true := by
  simp [ruleApplication, Application.orderIssued, h, formFor, mayBeOrdered, Topic.permitted]

/-- Para 1.3: whether the court officer refers the notice to a judge (r 3.2).
Under (1) the officer may refer in any appropriate case; under (2) the
officer must refer where questioning before a judge is requested. -/
def noticeReferred (n : Notice) (officerChoosesToRefer : Bool) : Bool :=
  n.beforeJudgeSought || officerChoosesToRefer

theorem judge_request_always_referred (n : Notice) (h : n.beforeJudgeSought = true) (b : Bool) :
    noticeReferred n b = true := by
  simp [noticeReferred, h]

/-! ## Para 2: the order to attend -/

/-- Para 2.1: where the person attends. -/
inductive AttendanceCentre
  /-- The County Court hearing centre serving the address where the debtor
  resides or carries on business. -/
  | debtorLocal
  /-- Another place the judge decides on. -/
  | judgeDirected
  deriving DecidableEq, Repr

def attendanceCentre (judgeDecidesOtherwise : Bool) : AttendanceCentre :=
  if judgeDecidesOtherwise then .judgeDirected else .debtorLocal

/-- Para 2.2: the order provides for questioning before a judge only if the
judge considering the request finds compelling reasons. -/
def beforeJudge (requested compellingReasons : Bool) : Bool := requested && compellingReasons

/-! ## Para 3: service of the order (r 71.3) -/

/-- Para 3: who may serve an order to attend court for questioning. r 71.3(1)
requires personal service. -/
inductive Server
  /-- (a) the judgment creditor or someone acting for them. -/
  | creditor
  /-- (b) a High Court enforcement officer. -/
  | highCourtEnforcementOfficer
  /-- (c) a County Court bailiff. -/
  | countyCourtBailiff
  deriving DecidableEq, Repr

/-! ## Paras 4–5: the questioning (r 71.6) -/

/-- Para 4.1: the record-of-examination forms in the appendices. -/
inductive RecordForm
  /-- Appendix A, EX140: individual. -/
  | ex140
  /-- Appendix B, EX141: officer of a company or corporation. -/
  | ex141
  deriving DecidableEq, Repr

/-- How the questioning is conducted. -/
structure Questioning where
  /-- A court officer asks the questions. -/
  byCourtOfficer : Bool
  /-- The standard questions are used, in this form. -/
  standardForm : Option RecordForm
  /-- The court makes a written record of the evidence. -/
  writtenRecord : Bool
  /-- The proceedings are tape recorded. -/
  recorded : Bool
  deriving DecidableEq, Repr

/-- Paras 4.1, 4.3 and 5.1–5.2: how the questioning is conducted, by where it
takes place and whom it concerns.

[QA pd71-para5-1] Para 5.1 reads "Where the hearing takes places before a
judge". -/
def questionedBy (beforeAJudge : Bool) (a : Attendee) (tapeRecorded : Bool) : Questioning :=
  if beforeAJudge then
    -- 5.1: by the creditor or representative; no standard questions.
    -- 5.2: tape recorded; no written record.
    ⟨false, none, false, true⟩
  else
    -- 4.1: standard questions in EX140 or EX141.
    -- 4.3(1): a written record unless tape recorded.
    ⟨true, some (match a with | .debtor => .ex140 | .officer => .ex141), !tapeRecorded, tapeRecorded⟩

/-- Before a judge the standard questions are never used. -/
theorem judge_no_standard_questions (a : Attendee) (t : Bool) :
    (questionedBy true a t).standardForm = none := rfl

/-- Before a court officer, there is always either a written record or a
recording. -/
theorem officer_always_records (a : Attendee) (t : Bool) :
    ((questionedBy false a t).writtenRecord || (questionedBy false a t).recorded) = true := by
  cases t <;> rfl

/-- Para 4.2: the creditor's options at a hearing before a court officer. -/
inductive CreditorRole
  /-- (1) attend and ask questions. -/
  | attendAndAsk
  /-- (2) attach a list of additional questions to the application notice. -/
  | listOfQuestions
  deriving DecidableEq, Repr

/-- Para 4.3(2)–(3): at the end, the record is read to the person, who is
asked to sign it; a refusal is noted on it. -/
def recordCompleted (readOver signed refusalNoted : Bool) : Bool :=
  readOver && (signed || refusalNoted)

/-! ## Para 6: reference to a judge (r 71.8(1)) -/

/-- Para 6: on referring a failure under r 71.8(1), the judge or court officer
certifies in writing the respect in which the debtor failed to comply. The
certificate names the `Failure` that r 71.8(1) refers. -/
def certificate (c : Compliance) : Option Failure := c.failure

/-- A certificate is given exactly when r 71.8(1) requires a referral. -/
theorem certificate_iff_referred (c : Compliance) :
    (certificate c).isSome = Part71.referredToJudge c := rfl

/-! ## Paras 7–8: suspended orders -/

/-- Para 7.1: before whom the person attends under the suspended order. -/
inductive SuspendedAttendance
  | judge
  /-- Only if the judge making the suspended order so directs. -/
  | courtOfficer
  deriving DecidableEq, Repr

def attendanceBefore (judgeDirectsOfficer : Bool) : SuspendedAttendance :=
  if judgeDirectsOfficer then .courtOfficer else .judge

/-- Para 7.2: r 71.3 and para 3 (service), and r 71.5(1)(a) and (2)
(affidavit of service), apply to the suspended order with the necessary
changes. -/
def rulesAppliedToSuspendedOrder : List String := ["71.3", "PD 71 para 3", "71.5(1)(a)", "71.5(2)"]

/-- Paras 8.1–8.2: what the judge or court officer certifies on a breach. -/
inductive BreachCertificate
  /-- 8.1: failure to attend, where the debtor appears to have been duly
  served. -/
  | nonAttendance
  /-- 8.2: non-compliance with another term, with details. -/
  | otherTerm
  deriving DecidableEq, Repr

/-- Paras 8.1–8.2 with r 71.8(3): the certificate that follows conduct under
the suspended order. A failure to attend is certified only if the debtor
appears to have been duly served. -/
def breachCertificate (c : SuspensionConduct) (appearsServed : Bool) : Option BreachCertificate :=
  if !c.attended then (if appearsServed then some .nonAttendance else none)
  else if !c.compliedWithAllTerms then some .otherTerm
  else none

/-- A person who attends and complies with every term gives no ground for a
certificate, and the order stays suspended (r 71.8(3)). -/
theorem full_compliance_no_certificate (b : Bool) :
    breachCertificate ⟨true, true⟩ b = none ∧
      SuspensionConduct.result ⟨true, true⟩ = .remainsSuspended := ⟨rfl, rfl⟩

/-- Para 8.3: a warrant to bring the debtor before a judge may issue only on a
para 8.1 or 8.2 certificate. -/
def warrantMayIssue (cert : Option BreachCertificate) : Bool := cert.isSome

/-- Para 8.4: the r 71.8(3)(b) hearing may be before a Master or District
Judge (as well as a High Court judge or Circuit Judge). -/
inductive HearingJudge
  | highCourtJudge
  | circuitJudge
  | master
  | districtJudge
  deriving DecidableEq, Repr

/-- Para 8.5: what must be proved beyond reasonable doubt at the hearing. -/
structure Proof where
  /-- (1)(a) failure to comply with the original order to attend. -/
  originalBreach : Bool
  /-- (1)(b) failure to comply with the terms of suspension. -/
  suspensionBreach : Bool
  /-- (2) both orders duly served. -/
  bothServed : Bool
  deriving DecidableEq, Repr

/-- Para 8.5: the judge discharges the order unless every matter is proved
beyond reasonable doubt. Para 8.6: otherwise it is enforceable immediately. -/
def discharged (p : Proof) : Bool := !(p.originalBreach && p.suspensionBreach && p.bothServed)

theorem unserved_order_discharged (a b : Bool) : discharged ⟨a, b, false⟩ = true := by
  cases a <;> cases b <;> rfl

theorem enforceable_only_if_all_proved (p : Proof) (h : discharged p = false) :
    p.originalBreach = true ∧ p.suspensionBreach = true ∧ p.bothServed = true := by
  cases p with
  | mk a b c => cases a <;> cases b <;> cases c <;> simp_all [discharged]

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 7.2 applies r 71.3 to a suspended order. For attendance on Tuesday
9 March 2027, personal service (by any of the para 3 servers) on Monday
22 February 2027 leaves 14 clear days and is in time; service on Tuesday
23 February is too late unless the court orders otherwise. -/
example : (Service.mk (ymd 2027 3 9) (some (ymd 2027 2 22)) false true none).inTime ew := by
  decide
example : ¬ (Service.mk (ymd 2027 3 9) (some (ymd 2027 2 23)) false true none).inTime ew := by
  decide
example : (ymd 2027 3 9).weekday = .tuesday ∧ (ymd 2027 2 22).weekday = .monday := by decide

end PD71
end CPR
