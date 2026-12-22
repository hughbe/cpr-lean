import CPR.Part84.Main

/-!
# CPR Part 84 (continued): rr 84.9–84.20

This file covers warrants, sale otherwise than by auction, abandoned
goods, the debtor's remedy, exceptional disbursements, co-owners' shares, fee assessment and
Section IV (certificates under s 64 of the 2007 Act). See
`CPR/Part84/Main.lean` for the sources, the rule-status table and the
differences between justice.gov.uk and legislation.gov.uk.
-/

namespace CPR
namespace Part84

open Date Part02 Calendar

/-! ## rr 84.9–84.10: warrants -/

/-- The warrants for which the enforcement agent must satisfy the court. -/
inductive WarrantKind
  /-- r 84.9(1)(a): warrant under Sch 12 para 15(1). -/
  | para15
  /-- r 84.9(1)(b): warrant under para 20(2) allowing reasonable force to
  enter premises. -/
  | para20
  /-- r 84.9(1)(c): power under para 21(2) included in a warrant. -/
  | para21
  /-- r 84.10: warrant under para 31(1) for reasonable force in relation to
  goods on the highway. -/
  | para31
  deriving DecidableEq, Repr

/-- Where the conditions the court must be satisfied of are found. -/
inductive ConditionsIn
  | schedule12Para15_2 | tcgReg28_2 | tcgReg29_2
  deriving DecidableEq, Repr

/-- rr 84.9(2)–(3), 84.10(2). -/
def WarrantKind.conditionsIn : WarrantKind → ConditionsIn
  | .para15 => .schedule12Para15_2
  | .para20 | .para21 => .tcgReg28_2
  | .para31 => .tcgReg29_2

/-- rr 84.9–84.10: the warrant may issue only if the agent's evidence and
information satisfy the court of the relevant conditions (structural: the
conditions themselves are not modelled). -/
abbrev mayIssueWarrant (_k : WarrantKind) (conditionsShown : Bool) : Prop :=
  conditionsShown = true

/-! ## r 84.11: sale otherwise than by public auction -/

structure AlternativeSaleApplication where
  /-- Statement made under Sch 12 para 41(4) (reason to believe another
  creditor has an exercisable enforcement power). -/
  otherCreditorStatement : Bool
  /-- (2)(a): list of names and addresses of other creditors, with an
  explanation of the belief. -/
  creditorList : Bool
  /-- (2)(b): copy of the para 41(5) notice of application. -/
  noticeCopy : Bool
  /-- (2)(b): proof of service of that notice. -/
  proofOfService : Bool
  /-- The last day on which the notice was served on any of the other
  creditors. -/
  lastServedOn : Date
  /-- The day fixed for the hearing. -/
  hearing : Date

/-- r 84.11(2): the application is accompanied by the required documents,
the notice having been served "not less than 4 days before" the hearing.
That is a CPR period of 5 days or less, so r 2.8(4) excludes weekends,
bank holidays, Christmas Day and Good Friday. -/
abbrev AlternativeSaleApplication.compliant (cal : Calendar) (a : AlternativeSaleApplication) :
    Prop :=
  a.otherCreditorStatement = false ∨
    (a.creditorList = true ∧ a.noticeCopy = true ∧ a.proofOfService = true ∧
      atLeastDaysBefore cal 4 a.hearing a.lastServedOn)

/-- Without a para 41(4) statement, r 84.11(2) imposes no requirement. -/
theorem no_statement_no_extra_requirements (cal : Calendar) (a : AlternativeSaleApplication)
    (h : a.otherCreditorStatement = false) : a.compliant cal := Or.inl h

/-- Notice served on the day before the hearing is never enough. -/
theorem day_before_never_enough (cal : Calendar) (a : AlternativeSaleApplication)
    (hs : a.otherCreditorStatement = true) (hd : a.lastServedOn.num + 1 = a.hearing.num) :
    ¬ a.compliant cal := by
  rintro (h | ⟨_, _, _, h1, h2⟩)
  · simp_all
  · have := Part02.clearDays_le cal 4 a.lastServedOn a.hearing
    omega

/-- r 84.11(3): every person given notice of the application may attend and
be heard. -/
def mayBeHeard (givenNotice : Bool) : Bool := givenNotice

/-! ## r 84.12 with reg 47: abandoned goods -/

/-- The orders available under reg 47(6). -/
inductive DisposalOrder
  /-- (a) further period for collection. -/
  | furtherCollection
  /-- (b)(i) given to a charitable organisation. -/
  | charity
  /-- (b)(ii) destroyed. -/
  | destruction
  /-- (c) further period, then charity or destruction. -/
  | furtherThenDispose
  deriving DecidableEq, Repr

/-- r 84.12(2): an application for donation or destruction must explain why
the agent does not want a further period of collection.

Modelling choice: the combined order in reg 47(6)(c) still asks for
donation or destruction, but includes a further period, so r 84.12(2)'s
explanation is not needed for it. -/
def DisposalOrder.needsExplanation : DisposalOrder → Bool
  | .charity | .destruction => true
  | _ => false

def disposalApplicationCompliant (o : DisposalOrder) (explained : Bool) : Bool :=
  !o.needsExplanation || explained

/-- reg 47(5): the agent must apply once the debtor has failed to collect
within 28 days from when the goods were made available.

Modelling choice: "within 28 days from" excludes the day the goods were made
available, so the duty arises on the 29th day after it. -/
def mustApplyForDisposal (madeAvailable today : Date) (collected : Bool) : Bool :=
  !collected && decide (madeAvailable.num + 28 < today.num)

/-! ## r 84.13: debtor's remedy under Sch 12 para 66 -/

inductive RemedyGround
  /-- (1)(a) breach of a provision of Schedule 12. -/
  | breach
  /-- (1)(b) enforcement action under a defective instrument. -/
  | defectiveInstrument
  deriving DecidableEq, Repr

/-- r 84.13(2)–(3): proceedings by application, with evidence of how the
Schedule was breached or the instrument is defective. -/
structure DebtorRemedyApplication where
  ground : RemedyGround
  evidenceOfGround : Bool

def DebtorRemedyApplication.compliant (a : DebtorRemedyApplication) : Bool := a.evidenceOfGround

/-! ## r 84.14: exceptional disbursements -/

structure ExceptionalDisbursementsApplication where
  /-- (2)(a) evidence of the creditor's consent. -/
  creditorConsent : Bool
  /-- (2)(b) evidence the disbursements are necessary for effective
  enforcement, having regard to all the circumstances. -/
  necessity : Bool
  /-- (2)(b)(i) the amount of the sum to be recovered is addressed. -/
  addressesSum : Bool
  /-- (2)(b)(ii) the nature and value of the goods are addressed. -/
  addressesGoods : Bool
  /-- Goods have already been taken into control. -/
  goodsTakenIntoControl : Bool
  withoutNotice : Bool

/-- r 84.14(2)–(3).

[QA r84-14-2-b] r 84.14(2)(b) reads "evidence that the disbursements to
which the application relate are necessary": the subject of "relate" is
"the application", so it should read "relates". The slip has no effect.

Modelling choice: (i) r 84.14(2)(b) asks for evidence of necessity "having
regard to all the circumstances including" (i) the sum to be recovered and
(ii) the nature and value of the goods; the evidence is treated as
sufficient only if it addresses both. (ii) r 84.14(3) says only that an
application made before the goods are taken into control "may be made
without notice". It is read as the only permission for a without-notice
application under this rule, so that one made after control is taken must
be on notice; r 23.4(2) would still let a practice direction or court order
permit otherwise, and that is not modelled. -/
def ExceptionalDisbursementsApplication.compliant (a : ExceptionalDisbursementsApplication) :
    Bool :=
  a.creditorConsent && a.necessity && a.addressesSum && a.addressesGoods &&
    (!a.withoutNotice || !a.goodsTakenIntoControl)

/-- r 84.14(3), on the reading in `compliant`: once goods have been taken
into control, the application must be on notice. -/
theorem after_control_on_notice (a : ExceptionalDisbursementsApplication)
    (hg : a.goodsTakenIntoControl = true) (hc : a.compliant = true) :
    a.withoutNotice = false := by
  simp [ExceptionalDisbursementsApplication.compliant, hg] at hc
  exact hc.2

/-- Without the creditor's consent the application cannot be in order. -/
theorem no_consent_not_compliant (a : ExceptionalDisbursementsApplication)
    (h : a.creditorConsent = false) : a.compliant = false := by
  simp [ExceptionalDisbursementsApplication.compliant, h]

/-! ## r 84.15: co-owner's share of proceeds -/

/-- r 84.15(2): what must be filed with the application. -/
structure CoOwnerFiling where
  /-- (a) -/ enforcementPower : Bool
  /-- (b) itemised list, Fees Regulations reg 14(1)(a). -/ itemisedList : Bool
  /-- (c) sums per item, reg 14(1)(b)(i). -/ sumPerItem : Bool
  /-- (d) proceeds, reg 14(1)(b)(ii). -/ proceeds : Bool
  /-- (e) application of proceeds, reg 14(1)(b)(iii). -/ applicationOfProceeds : Bool
  /-- (f) share not proportionate to the co-owner's interest. -/ disproportion : Bool

def CoOwnerFiling.complete (f : CoOwnerFiling) : Bool :=
  f.enforcementPower && f.itemisedList && f.sumPerItem && f.proceeds &&
    f.applicationOfProceeds && f.disproportion

/-- r 84.15(3), Table 1: those to be served with the application notice.
`coOwner` in the result of a co-owner's application means "any other
co-owners". -/
def table1 : Person → List Person
  | .coOwner => [.coOwner, .creditor, .debtor, .enforcementAgent]
  | .creditor => [.coOwner, .debtor, .enforcementAgent]
  | .debtor => [.coOwner, .creditor, .enforcementAgent]
  | .enforcementAgent => [.coOwner, .creditor, .debtor]

/-- Table 1: whoever applies, every other class of person is served. -/
theorem table1_serves_all_others (a p : Person) (h : p ≠ a) : p ∈ table1 a := by
  cases a <;> cases p <;> simp_all [table1]

/-- Table 1: an applicant's own class is served only where it is a
co-owner (serving the other co-owners). -/
theorem table1_self (a : Person) : a ∈ table1 a ↔ a = .coOwner := by
  cases a <;> simp [table1]

/-! ## r 84.16: assessment of fees and disbursements -/

/-- r 84.16(3): the evidence that may accompany an application under
Fees Regulations reg 16. -/
structure FeeAssessmentEvidence where
  /-- (a) the amount in dispute. -/ amountInDispute : Bool
  /-- (b) debt settled before the stage. -/ settledBeforeStage : Bool
  /-- (c) reg 11 should have applied (several powers exercisable together). -/
  regulation11 : Bool
  /-- (d) not recoverable under reg 12. -/ regulation12 : Bool
  /-- (e) percentage fee dispute: the sum to be recovered. -/ sumToBeRecovered : Bool

/-- r 84.16(3).

[QA r84-16-3] The paragraph lists (a)–(e) joined by "or" ("(d) … under
regulation 12 of the Fees Regulations; or (e) where the dispute concerns the
amount of the percentage fee …"), which read literally means any one
suffices (`sufficientLiteral`); but (a), "evidence of the amount of fees or
disbursements in dispute", is needed whatever the dispute is about, since
under reg 16 of the Fees Regulations the court assesses the amounts
recoverable. Items (b)–(e) are alternative grounds. (b) also speaks of "fees
or expenses" where the rest of the rule says "fees or disbursements".

Modelling choice: the model requires (a) and at least one of (b)–(e) (the
grounds of dispute). -/
def FeeAssessmentEvidence.sufficient (e : FeeAssessmentEvidence) : Bool :=
  e.amountInDispute &&
    (e.settledBeforeStage || e.regulation11 || e.regulation12 || e.sumToBeRecovered)

/-- [QA r84-16-3] r 84.16(3) read literally: any one of (a)–(e) suffices. -/
def FeeAssessmentEvidence.sufficientLiteral (e : FeeAssessmentEvidence) : Bool :=
  e.amountInDispute || e.settledBeforeStage || e.regulation11 || e.regulation12 ||
    e.sumToBeRecovered

/-- [QA r84-16-3] An application under item (b) alone, with no evidence of
the amount in dispute, complies with r 84.16(3) as written but not as
modelled. -/
theorem fee_assessment_readings_differ :
    (FeeAssessmentEvidence.mk false true false false false).sufficientLiteral = true ∧
      (FeeAssessmentEvidence.mk false true false false false).sufficient = false := ⟨rfl, rfl⟩

/-- r 84.16(1)(a): exceptional disbursements are outside r 84.16 (they are
dealt with under r 84.14). -/
def assessableUnder84_16 (exceptional : Bool) : Bool := !exceptional

/-! ## Section IV (rr 84.17–84.20): certificates under s 64 of the 2007 Act -/

/-- Where a certificate application may be made (r 84.18(2)). -/
inductive Office
  | civilNationalBusinessCentre
  | other
  deriving DecidableEq, Repr

structure CertificateApplication where
  madeTo : Office
  approvedForm : Bool
  /-- (3) names a hearing centre listed in PD 84. -/
  hearingCentreListed : Bool
  /-- (4) the r 23.6 matters. -/
  rule23_6Matters : Bool
  /-- (4)(a) documents specified in PD 84 accompany the application. -/
  pdDocuments : Bool
  hearing : Date
  /-- (5) whether reasons were submitted in response to the reg 4(5)
  notice, and the day a copy was sent to the applicant. -/
  reasonsSentOn : Option Date

/-- r 84.18(2)–(4)(a): the application as made. -/
def CertificateApplication.formallyValid (a : CertificateApplication) : Bool :=
  a.madeTo == .civilNationalBusinessCentre && a.approvedForm && a.hearingCentreListed &&
    a.rule23_6Matters && a.pdDocuments

/-- r 84.18(5): reasons must be sent to the applicant "at least 7 days
before the hearing" (r 2.8: over 5 days, so every day counts). -/
def reasonsInTime (cal : Calendar) (a : CertificateApplication) : Bool :=
  match a.reasonsSentOn with
  | none => true
  | some d => decide (atLeastDaysBefore cal 7 a.hearing d)

/-- r 84.18(5): reasons sent on day `d` are in time iff `d + 8 ≤ hearing`. -/
theorem reasons_in_time_iff (cal : Calendar) (a : CertificateApplication) (d : Date)
    (h : a.reasonsSentOn = some d) :
    reasonsInTime cal a = true ↔ d.num + 8 ≤ a.hearing.num := by
  simp only [reasonsInTime, h, decide_eq_true_eq]
  rw [atLeastDaysBefore_long cal (by decide)]

/-- r 84.18(8): the Part 23 rules that do not apply to a certificate
application. -/
def disappliedPart23Rules : List String := ["23.2", "23.4", "23.7", "23.8", "23.9", "23.10"]

/-- r 84.18(4) still requires the r 23.6 contents. -/
example : "23.6" ∉ disappliedPart23Rules := by decide

/-- r 84.19: changes are notified, certificates produced and surrendered,
at the County Court hearing centre that issued the certificate. -/
def certificateVenue (issuingCentre : Nat) : Nat := issuingCentre

/-- r 84.20: a complaint as to fitness. -/
structure Complaint where
  /-- (2) submitted to the issuing hearing centre. -/
  submittedToIssuingCentre : Bool
  /-- (2) on the approved form. -/
  approvedForm : Bool
  hearing : Date
  /-- (3) the day a copy was sent to "the applicant".

  [QA r84-20-3] r 84.20(3) reads "A copy of the complaint must be sent to the
  applicant at least 14 days before the hearing, and the applicant may
  respond both in writing and at the hearing". r 84.17(b) gives "applicant"
  its meaning in reg 2 of the Certification Regulations ("a person applying
  for a certificate to be issued under section 64 of the Act"), who has no
  part in a complaint under reg 9(1); reg 9(4) requires the certificated
  person to be given a copy and an opportunity to respond, and r 84.20(4)–(5)
  also refer to "the certificated person" (`complaintCopyRecipient`).
  Modelling choice: the copy is taken to go to the certificated person
  complained of. -/
  copySentOn : Date
  /-- (5)(a) the complaint discloses no reasonable grounds. -/
  noReasonableGrounds : Bool
  /-- (5)(b) the complaint is an abuse of the court's process. -/
  abuseOfProcess : Bool

/-- Persons concerned in Section IV proceedings (r 84.17(b)). -/
inductive CertificationRole
  /-- A person applying for a certificate. -/
  | applicant
  /-- A person to whom a certificate has been issued. -/
  | certificatedPerson
  /-- A person making a complaint under reg 9(1). -/
  | complainant
  deriving DecidableEq, Repr

/-- [QA r84-20-3] Who receives the copy of a complaint and may respond:
`literal` for the words of r 84.20(3), otherwise the modelled reading. -/
def complaintCopyRecipient (literal : Bool) : CertificationRole :=
  if literal then .applicant else .certificatedPerson

/-- [QA r84-20-3] Read literally, r 84.20(3) sends the copy to, and gives the
right to respond to, an applicant for a certificate, not the certificated
person against whom the complaint is made. -/
theorem complaint_copy_readings_differ :
    complaintCopyRecipient true = .applicant ∧
      complaintCopyRecipient false = .certificatedPerson ∧
      complaintCopyRecipient true ≠ complaintCopyRecipient false := by decide

/-- r 84.20(3): copy sent "at least 14 days before the hearing". -/
abbrev Complaint.copyInTime (cal : Calendar) (c : Complaint) : Prop :=
  atLeastDaysBefore cal 14 c.hearing c.copySentOn

/-- r 84.20(4)–(5): the court may order the complainant to pay costs only
if the complaint both discloses no reasonable grounds and is an abuse. -/
def Complaint.mayOrderCosts (c : Complaint) : Bool := c.noReasonableGrounds && c.abuseOfProcess

/-- r 84.20(4): a complaint with reasonable grounds never exposes the
complainant to costs, however it was conducted. -/
theorem reasonable_complaint_no_costs (c : Complaint) (h : c.noReasonableGrounds = false) :
    c.mayOrderCosts = false := by
  simp [Complaint.mayOrderCosts, h]

/-- r 84.20(3): a copy sent on day `d` is in time iff `d + 15 ≤ hearing`. -/
theorem complaint_copy_iff (cal : Calendar) (c : Complaint) :
    c.copyInTime cal ↔ c.copySentOn.num + 15 ≤ c.hearing.num := by
  rw [Complaint.copyInTime, atLeastDaysBefore_long cal (by decide)]

/-! ## Dated examples -/

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- r 84.11(2)(b): hearing Monday 14 December 2026; the 4 clear days must
be business days (r 2.8(4)), so notice must be served by Monday 7 December. -/
example : lastDayBefore ew 4 (ymd 2026 12 14) = some (ymd 2026 12 7) := by decide
def saleApp (served : Date) : AlternativeSaleApplication :=
  ⟨true, true, true, true, served, ymd 2026 12 14⟩
example : (saleApp (ymd 2026 12 7)).compliant ew := by decide
example : ¬ (saleApp (ymd 2026 12 8)).compliant ew := by decide

/-- r 84.18(5): hearing Friday 15 January 2027; reasons must be sent by
Thursday 7 January. -/
def certApp (sent : Date) : CertificateApplication :=
  ⟨.civilNationalBusinessCentre, true, true, true, true, ymd 2027 1 15, some sent⟩
example : reasonsInTime ew (certApp (ymd 2027 1 7)) = true := by decide
example : reasonsInTime ew (certApp (ymd 2027 1 8)) = false := by decide

/-- r 84.20(3): hearing Monday 1 March 2027; the copy must be sent by
Sunday 14 February. -/
def complaint (sent : Date) : Complaint := ⟨true, true, ymd 2027 3 1, sent, false, false⟩
example : (complaint (ymd 2027 2 14)).copyInTime ew := by decide
example : ¬ (complaint (ymd 2027 2 15)).copyInTime ew := by decide

/-- reg 47(5): goods made available on 1 December 2026 and not collected:
the duty to apply arises on 30 December. -/
example : mustApplyForDisposal (ymd 2026 12 1) (ymd 2026 12 29) false = false := by decide
example : mustApplyForDisposal (ymd 2026 12 1) (ymd 2026 12 30) false = true := by decide

end Part84
end CPR
