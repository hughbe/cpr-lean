import CPR.Part47.Main
import CPR.Part47.Provisional
import CPR.Part47.Rest

/-!
# Practice Direction 47, paras 13–20: hearings, provisional assessment, certificates, funds and appeals

Supplements CPR Part 47. Source and paragraph table: `CPR/PD/PD47/Main.lean`.
This file covers paras 13–20 and type-checks on its own. Money is in pence.

Points in the text recorded here:

* [QA pd47-para14-2-r47-21] Para 14.2(1) applies r 47.21 (the right to appeal
  against a decision of an authorised court officer) to provisional
  assessments. It does not apply r 47.3, which lets an authorised court
  officer make an assessment, or rr 47.22 to 47.24, which say who hears the
  appeal and how (`para14_2_keeps_r47_21_alone`).
* [QA pd47-para17-4] Para 17.4 reads "the provisions of Part 23 applies";
  paras 13.7 and 18.8 read "apply" (`applicationsUnderPart23`).
* [QA pd47-para13-2-l] Para 13.2(l) reads "under arrangement made for the
  purposes of that Part of that Act"; paras 5.8(4) and 17.6 say
  "arrangements made" (`HearingRequest.legalAid`).
* [QA pd47-punctuation] Paras 5.8(1), 5.11(2), 5.12(7), 5.13(1), 5.13(3),
  13.2(b), 13.12(iv) and (v) and 18.7 have slips of punctuation
  (`Paper`, `fundHearingNoticeInTime`).
-/

namespace CPR
namespace PD47

open Date Part02

/-! ## Para 13: detailed assessment hearing (r 47.14) -/

/-- Para 13.1: the time for requesting a hearing is that of r 47.14(1). -/
def hearingRequestDeadline (t : Part47.Timetable) : Date := t.hearingRequestDeadline

/-- Para 13.1 repeats r 47.14(1). -/
theorem para13_1_matches_rule (t : Part47.Timetable) :
    hearingRequestDeadline t = (t.directedEnd.getD (t.source.trigger.addMonths 3)).addMonths 3 :=
  Part47.Timetable.hearingRequestDeadline_eq t

/-- Para 13.2: a request for a detailed assessment hearing (Form N258) and
what accompanies it. Fields for conditional items are ignored where the
condition does not hold. -/
structure HearingRequest where
  formN258 : Bool
  /-- (a) the notice of commencement. -/
  notice : Bool
  /-- (b) the bill. -/
  bill : Bool
  /-- (c) the document giving the right to detailed assessment. -/
  rightDocument : Bool
  /-- (d) the points of dispute, annotated. -/
  annotatedPoints : Bool
  /-- (e) one annotated copy for each person who served points of dispute:
  the number of such persons and the number of copies. -/
  pointsServers : Nat
  annotatedCopies : Nat
  /-- (f) any replies. -/
  replies : Bool
  /-- (g) all orders relating to the costs. -/
  orders : Bool
  /-- (h) fee notes and written evidence as served under para 5.2. -/
  feeNotes : Bool
  /-- (i) the retainer documents, if liability to the legal representatives
  is disputed. -/
  retainerDisputed : Bool
  retainerDocuments : Bool
  /-- (j) the signed statement of names, addresses and contact details, with
  a time estimate. -/
  statement : Bool
  /-- (l) the legal aid documents, where the court is to assess the costs of
  an assisted person, LSC funded client or person given civil legal
  services. [QA pd47-para13-2-l] The sub-paragraph reads "under arrangement
  made for the purposes of that Part of that Act". -/
  legalAid : Bool
  legalAidDocuments : Bool
  /-- (m) the phase breakdown, if a costs management order was made. -/
  costsManagementOrder : Bool
  breakdown : Bool
  deriving DecidableEq, Repr

/-- Para 13.2 is met by a request from the receiving party. (Para 13.2(k)
lets another party who requests the hearing file only the documents it
has.) -/
def HearingRequest.complete (r : HearingRequest) : Bool :=
  r.formN258 && r.notice && r.bill && r.rightDocument && r.annotatedPoints
    && decide (r.pointsServers ≤ r.annotatedCopies) && r.replies && r.orders && r.feeNotes
    && (!r.retainerDisputed || r.retainerDocuments) && r.statement
    && (!r.legalAid || r.legalAidDocuments) && (!r.costsManagementOrder || r.breakdown)

/-- Para 13.2(e): a request that is one annotated copy short is incomplete. -/
theorem copies_needed (r : HearingRequest) (h : r.annotatedCopies < r.pointsServers) :
    r.complete = false := by
  have : decide (r.pointsServers ≤ r.annotatedCopies) = false := by
    simp only [decide_eq_false_iff_not]; omega
  simp [HearingRequest.complete, this]

/-- Para 13.3: the documents giving the right to detailed assessment. -/
inductive RightDocument
  /-- (a) the judgment or order of the court or tribunal. -/
  | judgmentOrOrder
  /-- (b) the notice under PD 3B para 1 that a claim was struck out under
  r 3.7 or r 3.7A1 for non-payment of a fee. -/
  | strikeOutNotice
  /-- (c) the notice of acceptance of a Part 36 offer. -/
  | part36Acceptance
  /-- (d) the notice of discontinuance under Part 38. -/
  | noticeOfDiscontinuance
  /-- (e) an arbitration award with no enforcement order. -/
  | arbitrationAward
  /-- (f) the order, award or determination of a statutory tribunal or body. -/
  | statutoryDetermination
  deriving DecidableEq, Repr

/-- The para 13.3 document for each source of the right in the r 47.7 table. -/
def rightDocumentFor : Part47.Source → RightDocument
  | .judgment _ _ => .judgmentOrOrder
  | .discontinuance _ _ => .noticeOfDiscontinuance
  | .part36Acceptance _ => .part36Acceptance

/-- Para 13.4: what the court does on receipt of the request. -/
inductive AfterRequest
  /-- The court fixes a date for the hearing. -/
  | hearingDate
  /-- The costs officer decides to give directions. -/
  | directions
  /-- The costs officer decides to fix a date for a preliminary appointment. -/
  | preliminaryAppointment
  deriving DecidableEq, Repr

/-- Para 13.4: the court fixes a date for the hearing unless the costs officer
decides on directions or a preliminary appointment. -/
def afterRequest (costsOfficerDecision : Option AfterRequest) : AfterRequest :=
  costsOfficerDecision.getD .hearingDate

/-- Paras 13.7, 17.4 and 18.8: an application in the detailed assessment
proceedings is made under Part 23. Para 13.8(3) says the same of an
application to vary a direction.

[QA pd47-para17-4] Para 17.4 reads "the provisions of Part 23 applies". -/
def applicationsUnderPart23 : Bool := true

/-- Para 13.8(2): where the detailed assessment proceedings are settled after
a hearing date has been given, the receiving party gives notice to the court
immediately. -/
def settlementNoticeDue (hearingDateGiven settled : Bool) : Bool := hearingDateGiven && settled

/-- Para 13.5: unless the court orders otherwise, a dispute only about
disbursements is decided on the papers, without the parties. -/
def decidedOnPapers (onlyDisbursements courtOrdersOtherwise : Bool) : Bool :=
  onlyDisbursements && !courtOrdersOtherwise

/-- Para 13.6: the court gives at least 14 days' notice of the hearing. -/
abbrev hearingNoticeInTime (cal : Calendar) (hearing givenOn : Date) : Prop :=
  atLeastDaysBefore cal 14 hearing givenOn

theorem hearingNoticeInTime_iff (cal : Calendar) (h g : Date) :
    hearingNoticeInTime cal h g ↔ g.num + 15 ≤ h.num :=
  atLeastDaysBefore_long cal (by decide) h g

/-- Para 13.8(4): what the parties do to change a direction by agreement. -/
structure AgreedVariation where
  /-- (a) apply for an order by consent. -/
  consentApplication : Bool
  /-- (b) file the draft directions and an agreed statement of reasons. -/
  draftAndReasons : Bool
  deriving DecidableEq, Repr

def AgreedVariation.complies (v : AgreedVariation) : Bool :=
  v.consentApplication && v.draftAndReasons

/-- Para 13.10(2): permission is not needed to vary a bill, points of
dispute or a reply; the amended document is filed and served (13.10(1)). -/
def variationNeedsPermission : Bool := false

/-- Para 13.11: unless the court directs otherwise, the papers in support of
the bill are filed not less than 7 days and not more than 14 days before the
hearing.

Modelling choice: both limits count clear days (r 2.8(3)). "Not more than
14 days before" is read as no more than 14 clear days between filing and the
hearing. -/
abbrev papersInTime (cal : Calendar) (hearing filed : Date) : Prop :=
  atLeastDaysBefore cal 7 hearing filed ∧ hearing.num ≤ filed.num + 15

/-- Para 13.11: the papers may be filed on any of the 8 days from the 15th
to the 8th day before the hearing. -/
theorem papersInTime_iff (cal : Calendar) (h f : Date) :
    papersInTime cal h f ↔ f.num + 8 ≤ h.num ∧ h.num ≤ f.num + 15 := by
  rw [papersInTime, atLeastDaysBefore_long cal (by decide)]

/-- Para 13.12: the papers in support of the bill, in the order they are
arranged. -/
inductive Paper
  /-- (i) instructions and briefs to counsel, with advices and drafts. -/
  | counsel
  /-- (ii) reports and opinions of experts. -/
  | experts
  /-- (iii) any other relevant papers. -/
  | otherRelevant
  /-- (iv) statements of case. [QA pd47-punctuation] Item (iv) has no
  punctuation after "statements of case". -/
  | statementsOfCase
  /-- (v) correspondence, file notes and attendance notes. Item (v) is the
  last and ends with a semicolon [QA pd47-punctuation]. -/
  | correspondence
  deriving DecidableEq, Repr

def Paper.rank : Paper → Nat
  | .counsel => 1
  | .experts => 2
  | .otherRelevant => 3
  | .statementsOfCase => 4
  | .correspondence => 5

/-- Para 13.12: a bundle is arranged in the prescribed order. -/
def inOrder : List Paper → Bool
  | a :: b :: rest => decide (a.rank ≤ b.rank) && inOrder (b :: rest)
  | _ => true

example : inOrder [.counsel, .experts, .statementsOfCase, .correspondence] = true := by decide
example : inOrder [.correspondence, .counsel] = false := by decide

/-- Para 13.13: where the court directs the receiving party to produce a
document, it may ask the receiving party to choose between these courses. -/
inductive ProductionElection
  /-- Disclose the document to the paying party and rely on its contents. -/
  | discloseAndRely
  /-- Decline disclosure and rely on other evidence. -/
  | declineAndUseOtherEvidence
  deriving DecidableEq, Repr

/-- Para 13.14: once the hearing has ended the receiving party removes the
papers filed in support of the bill. -/
def papersRemovedBy : Part47.Participant := .receivingParty

/-- The paragraph numbers in the body under the heading "Detailed assessment
hearing". -/
def para13Numbers : List String :=
  ["13.1", "13.2", "13.3", "13.4", "13.5", "13.6", "13.7", "13.8", "13.10", "13.11",
    "13.12", "13.13", "13.14"]

/-! ## Para 14: provisional assessment (r 47.15) -/

/-- Para 14.1: the r 47.15(1) amount, £75,000, in pounds. -/
def para14_1Pounds : Nat := 75000

/-- Para 14.1 is the figure used by the Part 47 model. -/
theorem para14_1_matches_part47 : para14_1Pounds * 100 = Part47.provisionalAssessmentLimit := rfl

/-- Para 14.2(1): the rules of Part 47 that apply to a provisional
assessment (r 47.14 without paragraphs (6) and (7)). -/
def para14_2Rules : List String :=
  ["47.1", "47.2", "47.4", "47.5", "47.6", "47.7", "47.8", "47.9", "47.10", "47.11", "47.12",
    "47.13", "47.14", "47.16", "47.17", "47.20", "47.21"]

/-- Para 14.2(2): the paragraphs of this practice direction that apply
(para 13 without the exceptions listed). -/
def para14_2Paras : List String := ["1", "2", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13",
  "15", "16"]

/-- Para 14.2(2): the parts of para 13 excepted. -/
def para14_2Exceptions : List String := ["13.4", "13.5", "13.6", "13.7", "13.9", "13.11", "13.14"]

/-- Para 14.2: neither r 47.3 nor para 3 (authorised court officers) applies
to a provisional assessment. -/
theorem no_authorised_officer : "47.3" ∉ para14_2Rules ∧ "3" ∉ para14_2Paras := by decide

/-- [QA pd47-para14-2-r47-21] Para 14.2(1) applies r 47.21, the right to
appeal against a decision of an authorised court officer. It does not apply
r 47.3, under which an authorised court officer makes an assessment, or
rr 47.22 to 47.24 and para 20, which govern the appeal. -/
theorem para14_2_keeps_r47_21_alone :
    "47.21" ∈ para14_2Rules ∧ "47.3" ∉ para14_2Rules ∧ "47.22" ∉ para14_2Rules ∧
      "47.23" ∉ para14_2Rules ∧ "47.24" ∉ para14_2Rules ∧ "20" ∉ para14_2Paras := by decide

/-- [QA pd47-para13-9] Para 14.2(2) excepts para 13.9, which the practice
direction does not contain. -/
theorem para14_2_cites_missing_13_9 : "13.9" ∈ para14_2Exceptions ∧ "13.9" ∉ para13Numbers := by
  decide

/-- The parts of para 13 that apply to a provisional assessment. -/
def para13Applying : List String := para13Numbers.filter (fun p => !para14_2Exceptions.contains p)

example : para13Applying = ["13.1", "13.2", "13.3", "13.8", "13.10", "13.12", "13.13"] := by decide

/-- Para 14.3: what the receiving party files with a request where r 47.15
applies. -/
structure ProvisionalFiling where
  /-- (a) Form N258. -/
  formN258 : Bool
  /-- (b) the documents in paras 8.3 and 13.2. -/
  documents8_3And13_2 : Bool
  /-- (c) an additional copy of any paper bill. -/
  extraPaperBill : Bool
  /-- (c) a statement of the costs, including those of the assessment on the
  assumption that there is no hearing after it. -/
  costsStatement : Bool
  /-- (d) the offers made, with "without prejudice save as to costs" and
  Part 36 offers in a sealed envelope that does not say who made them. -/
  offersSealed : Bool
  /-- (e) Precedent G completed (points of dispute and any reply). -/
  precedentG : Bool
  deriving DecidableEq, Repr

def ProvisionalFiling.complete (f : ProvisionalFiling) (paperBill : Bool) : Bool :=
  f.formN258 && f.documents8_3And13_2 && (!paperBill || f.extraPaperBill) && f.costsStatement
    && f.offersSealed && f.precedentG

/-- Para 14.4(1): the court uses its best endeavours to carry out the
provisional assessment within 6 weeks of receipt of the request. This is a
target, not a time limit; the last day of the target is the corresponding
day 6 weeks later. -/
def provisionalTarget (received : Date) : Date := received + 42

/-- Para 14.4(2): the parties agree the total within 14 days of receipt of
Precedent G returned with the provisional assessment.

Modelling choice: "within 14 days of receipt" is read as within 14 days
after receipt. -/
abbrev totalAgreedInTime (cal : Calendar) (received agreed : Date) : Prop :=
  withinDaysAfter cal 14 received agreed

theorem totalAgreedInTime_iff (cal : Calendar) (r a : Date) :
    totalAgreedInTime cal r a ↔ r.num ≤ a.num ∧ a.num ≤ r.num + 14 :=
  withinDaysAfter_long cal (by decide) r a

/-- Para 14.4(1): no party attends a provisional assessment. -/
def partiesAttendProvisional : Bool := false

/-- Para 14.5: what the court takes into account in deciding whether to
depart from the order in r 47.15(10). -/
structure DepartureFactors where
  conduct : String
  offers : List Nat
  deriving DecidableEq, Repr

/-- Para 14.6: a party who wishes to be heard only on the costs of the
initial provisional assessment is dealt with on written submissions, with no
hearing. -/
def hearingOnProvisionalCostsOnly : Bool := false

/-! ## Para 15: interim certificate (r 47.16) -/

/-- Para 15: an interim certificate is applied for under Part 23; r 47.16(1)
gives the power only after a hearing has been requested. -/
abbrev interimApplicationAvailable (hearingRequestFiled : Option Date) (t : Date) : Prop :=
  Part47.mayIssueInterim hearingRequestFiled t

/-! ## Para 16: final costs certificate (r 47.17) -/

/-- Para 16.3 repeats r 47.17(2): the completed bill is filed no later than
14 days after the hearing. -/
abbrev completedBillInTime (cal : Calendar) (hearingEnded filed : Date) : Prop :=
  Part47.completedBillInTime cal hearingEnded filed

/-- Paras 16.4 and 16.5: the facts about receipts and court fees when the
completed bill is filed. -/
structure FinalCertificatePD where
  /-- 16.4: receipted fee notes and receipted accounts are produced for the
  disbursements. -/
  receiptsProduced : Bool
  /-- 16.4: the disbursements are covered by a certificate in Precedent
  F(5). -/
  coveredByF5 : Bool
  /-- 16.5: all relevant court fees payable on the assessment are paid. -/
  feesPaid : Bool
  deriving DecidableEq, Repr

/-- Para 16.4: with the completed bill, the party whose bill it is produces
receipted fee notes and receipted accounts for all disbursements except those
covered by a certificate in Precedent F(5). -/
def FinalCertificatePD.receiptsDutyMet (p : FinalCertificatePD) : Bool :=
  p.receiptsProduced || p.coveredByF5

/-- Para 16.5 with r 47.17(3)–(4): the court issues a final costs
certificate. Para 16.5 withholds the certificate only while court fees are
unpaid. A failure to produce receipts under para 16.4 is not stated to stop
the certificate; para 16.8 leaves unreceipted counsel's fees out of it
(`counselFeesIncluded`). -/
def finalCertificateIssues (f : Part47.FinalCertificateFacts) (p : FinalCertificatePD) : Bool :=
  f.courtWillIssue && p.feesPaid

theorem unpaid_fees_no_certificate (f : Part47.FinalCertificateFacts) (p : FinalCertificatePD)
    (h : p.feesPaid = false) : finalCertificateIssues f p = false := by
  simp [finalCertificateIssues, h]

/-- Once the fees are paid, the receipts do not decide whether the
certificate issues. -/
theorem receipts_do_not_stop_certificate (f : Part47.FinalCertificateFacts) (r c : Bool) :
    finalCertificateIssues f ⟨r, c, true⟩ = f.courtWillIssue := by
  simp [finalCertificateIssues]

/-- Para 16.6: where the receiving party does not file a completed bill in
accordance with r 47.17, the paying party may apply under Part 23 for an
order under r 3.1. -/
def payingPartyMayApply (completedBillFiledInTime : Bool) : Bool := !completedBillFiledInTime

/-- Para 16.8: counsel's fees are included only if receipted, and only to the
extent of the receipts (pence). -/
def counselFeesIncluded (allowed : Nat) (receipted : Option Nat) : Nat :=
  match receipted with
  | some r => min allowed r
  | none => 0

theorem counselFees_le_receipts (a r : Nat) : counselFeesIncluded a (some r) ≤ r :=
  Nat.min_le_right a r

/-- Para 16.9: between parties, one certificate is issued for each party
entitled to costs. -/
def certificatesIssued (partiesEntitled : Nat) : Nat := partiesEntitled

/-- Para 16.10: the model forms. -/
def interimCertificateForm : String := "N257"
def finalCertificateForm : String := "N256"

/-! ## Para 17: legal aid assessments (r 47.18) -/

/-- Para 17.1 repeats r 47.18(2): the request is due within 3 months after
the right to assessment arose. -/
def legalAidRequestDeadline (rightArose : Date) : Date := Part47.fundRequestDeadline rightArose

/-- Paras 5.2(d), 17.2(1)(e): written evidence is needed for any other
disbursement that exceeds £500. -/
def disbursementEvidenceRequired (amount : Nat) : Bool := decide (50000 < amount)

example : disbursementEvidenceRequired 50000 = false := by decide
example : disbursementEvidenceRequired 50001 = true := by decide

/-- Para 17.2(1): a request for a legal aid assessment (Form N258A). -/
structure LegalAidRequestPD where
  formN258A : Bool
  /-- (a) the bill. -/
  bill : Bool
  /-- (b) the document giving the right to assessment. -/
  rightDocument : Bool
  /-- (c) the orders relating to the costs. -/
  orders : Bool
  /-- (d) the fee notes of counsel and experts. -/
  feeNotes : Bool
  /-- (e) the other disbursements claimed (pence) and whether written
  evidence is filed for each. -/
  otherDisbursements : List (Nat × Bool)
  /-- (f) the certificates, authorities and discharges. -/
  certificates : Bool
  /-- (g) the legal representative's signed statement. -/
  statement : Bool
  deriving DecidableEq, Repr

def LegalAidRequestPD.complete (r : LegalAidRequestPD) : Bool :=
  r.formN258A && r.bill && r.rightDocument && r.orders && r.feeNotes
    && r.otherDisbursements.all (fun d => !disbursementEvidenceRequired d.1 || d.2)
    && r.certificates && r.statement

/-- Para 17.2(2): the papers in support are lodged only if the costs officer
asks for them. -/
def papersLodged (requested : Bool) : Bool := requested

/-- Para 17.3: where the court has provisionally assessed the bill, it sends
the legal representative a notice in Form N253 with the bill.

[QA pd47-para17-3] Para 17.3 describes Form N253 as "annexed to this
practice direction"; the schedule annexed contains Precedents A to T and no
Form N253. -/
def provisionalNoticeForm : String := "N253"

/-- Para 17.5: the legal representative completes the bill and the Community
Legal Service assessment certificate, which is in this form. -/
def legalAidAssessmentCertificateForm : String := "EX80A"

/-- Paras 17.6–17.8: a legal aid schedule at prescribed rates. -/
structure LegalAidSchedule where
  /-- 17.6: the costs are payable by another person but can be claimed
  against the LSC or Lord Chancellor at prescribed rates. -/
  required : Bool
  /-- 17.6: a paper schedule (otherwise electronic). -/
  paper : Bool
  /-- 17.8: the number of changes in the prescribed rates during the period
  of the bill. -/
  rateChanges : Nat
  /-- 17.8: the number of parts into which the bill is divided. -/
  billParts : Nat
  deriving DecidableEq, Repr

/-- Para 17.8: a paper schedule has a separate part for each rate in force
during the period, and is also divided to match the bill. The model takes
the larger of the two counts as the least number of parts.

Modelling choice: each change of rate starts a new part, so there is one
more rate period than changes of rate. -/
def LegalAidSchedule.minParts (s : LegalAidSchedule) : Nat :=
  if s.paper then max (s.rateChanges + 1) s.billParts else 1

example : (LegalAidSchedule.mk true true 2 1).minParts = 3 := rfl

/-- Para 17.9: where the bill claims costs against the LSC or Lord
Chancellor only, the schedule may be a separate document or form part of the
bill, shown separately.

[QA pd47-para17-9] The paragraph reads "If the bill of costs sets costs
claimed against the LSC or Lord Chancellor only", with "out" missing after
"sets", and ends with two full stops. -/
inductive ScheduleForm
  | separateDocument
  | inBillShownSeparately
  deriving DecidableEq, Repr

/-- Para 17.10: the legal aid schedule is usually assessed straight after the
bill, but separately where, for example, a default costs certificate between
the parties has not been set aside. -/
def scheduleAssessedSeparately (dccStandsBetweenParties courtSoDecides : Bool) : Bool :=
  dccStandsBetweenParties || courtSoDecides

/-! ## Para 18: assessment out of another fund (r 47.19) -/

/-- Para 18.2: a person interested in a fund. -/
structure FundInterest where
  /-- The assessment will or may affect what the person is or may become
  entitled to out of the fund. -/
  affected : Bool
  /-- The interest is held by a trustee (including a personal representative,
  receiver or other fiduciary) for someone else. -/
  heldByTrustee : Bool
  /-- It is not appropriate to treat the trustee as the interested person. -/
  trusteeInappropriate : Bool
  deriving DecidableEq, Repr

/-- Para 18.2: who has the financial interest. -/
inductive Interested
  | beneficiary
  | trustee
  | nobody
  deriving DecidableEq, Repr

def FundInterest.whoIsInterested (f : FundInterest) : Interested :=
  if !f.affected then .nobody
  else if f.heldByTrustee && !f.trusteeInappropriate then .trustee
  else .beneficiary

/-- Para 18.3: the request (Form N258B) is accompanied by the para 17.2(1)(a)
to (e) documents, a signed statement of the receiving party's details, the
postal address of every person with a financial interest, and a statement if
any such person is a child or protected party. -/
structure FundRequestPD where
  formN258B : Bool
  documents17_2 : Bool
  statement : Bool
  interestedAddresses : Bool
  childOrProtected : Bool
  childStatement : Bool
  deriving DecidableEq, Repr

def FundRequestPD.complete (r : FundRequestPD) : Bool :=
  r.formN258B && r.documents17_2 && r.statement && r.interestedAddresses
    && (!r.childOrProtected || r.childStatement)

/-- Para 18.6(2) repeats r 47.19(6): a hearing is fixed if the receiving party
asks for one within 14 days after receiving the notice in Form N253. -/
abbrev fundHearingAskedInTime (cal : Calendar) (received informed : Date) : Prop :=
  Part47.hearingAskedInTime cal received informed

theorem fundHearingAskedInTime_iff (cal : Calendar) (r i : Date) :
    fundHearingAskedInTime cal r i ↔ r.num ≤ i.num ∧ i.num ≤ r.num + 14 :=
  withinDaysAfter_long cal (by decide) r i

/-- Para 18.7: at least 14 days' notice of the hearing, as under para 13.6.

[QA pd47-punctuation] Para 18.7 prints "14 days notice" with no apostrophe;
para 13.6 prints "14 days’ notice". -/
abbrev fundHearingNoticeInTime (cal : Calendar) (hearing givenOn : Date) : Prop :=
  hearingNoticeInTime cal hearing givenOn

/-! ## Para 19: offers in detailed assessment proceedings (r 47.20) -/

/-- Para 19: an offer to settle the costs. `none` means the offer does not
say. -/
structure AssessmentOfferTerms where
  /-- Made under Part 36. -/
  part36 : Bool
  /-- Whether it includes the cost of preparing the bill. -/
  billPreparation : Option Bool
  /-- Whether it includes VAT. -/
  vat : Option Bool
  /-- Whether it includes interest (to be stated where not a Part 36 offer). -/
  interest : Option Bool
  deriving DecidableEq, Repr

/-- Para 19: unless the offer states otherwise it is treated as inclusive of
the cost of preparing the bill, VAT and interest. A Part 36 offer is
inclusive of interest (r 36.5(4)). -/
def AssessmentOfferTerms.includes (o : AssessmentOfferTerms) : Bool × Bool × Bool :=
  (o.billPreparation.getD true, o.vat.getD true, if o.part36 then true else o.interest.getD true)

/-- Para 19: the matters the offer should specify. -/
def AssessmentOfferTerms.specifiesAll (o : AssessmentOfferTerms) : Bool :=
  o.billPreparation.isSome && o.vat.isSome && (o.part36 || o.interest.isSome)

/-- Para 19: an offer silent on everything is treated as inclusive of all of
them. -/
theorem silent_offer_inclusive (p : Bool) :
    (AssessmentOfferTerms.mk p none none none).includes = (true, true, true) := by
  cases p <;> rfl

/-- Para 19 with r 36.5(4): a Part 36 offer is inclusive of interest even if
it says otherwise. -/
theorem part36_includes_interest (b v i : Option Bool) :
    (AssessmentOfferTerms.mk true b v i).includes.2.2 = true := rfl

/-! ## Para 20: appeals from authorised court officers (rr 47.21–47.24) -/

/-- Para 20.2: no permission to appeal and no written reasons are needed. -/
def acoAppealNeedsPermission : Bool := false

/-- Para 20.3: the appellant's notice should be in Form N161. -/
def acoAppealForm : String := "N161"

/-- Para 20.4 repeats r 47.22 and r 47.24(a): a costs judge or a District
Judge of the High Court hears the appeal, and it is a re-hearing. -/
theorem para20_4_matches_rules :
    Part47.acoAppealJudges = [.costsJudge, .districtJudgeOfHighCourt] ∧
      Part47.acoAppealMode = .rehearing := ⟨rfl, rfl⟩

/-- Para 20.5: who must make a note of the officer's reasons available where
there is no official record. -/
inductive NoteDuty
  /-- The respondent's advocate, free of charge to an unrepresented
  appellant. -/
  | respondentsAdvocate
  /-- The appellant's own former advocate. -/
  | appellantsFormerAdvocate
  /-- No duty arises (there is an official record and no direction). -/
  | none
  deriving DecidableEq, Repr

/-- Para 20.5. -/
def noteDuty (appellantRepresented officialRecord courtDirects : Bool) : NoteDuty :=
  if appellantRepresented then .appellantsFormerAdvocate
  else if !officialRecord || courtDirects then .respondentsAdvocate
  else .none

/-- Para 20.6: a notice completed without a record may be amended later with
the permission of the costs judge or District Judge hearing the appeal. -/
def mayAmendNotice (permission : Bool) : Bool := permission

/-! ## Dated examples -/

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- Para 13.11: for a hearing on Tuesday 16 March 2027 the papers may be filed
from Monday 1 March to Monday 8 March 2027. -/
example : papersInTime ew (ymd 2027 3 16) (ymd 2027 3 1) := by decide
example : papersInTime ew (ymd 2027 3 16) (ymd 2027 3 8) := by decide
example : ¬ papersInTime ew (ymd 2027 3 16) (ymd 2027 2 28) := by decide
example : ¬ papersInTime ew (ymd 2027 3 16) (ymd 2027 3 9) := by decide
example : (ymd 2027 3 16).weekday = .tuesday ∧ (ymd 2027 3 1).weekday = .monday ∧
    (ymd 2027 3 8).weekday = .monday := by decide

/-- Para 14.4: a request received on Monday 4 January 2027 has a target date
for the provisional assessment of Monday 15 February 2027. If Precedent G is
returned and received on Friday 19 February 2027, the parties agree the total
by Friday 5 March 2027. -/
example : provisionalTarget (ymd 2027 1 4) = ymd 2027 2 15 := by decide
example : totalAgreedInTime ew (ymd 2027 2 19) (ymd 2027 3 5) := by decide
example : ¬ totalAgreedInTime ew (ymd 2027 2 19) (ymd 2027 3 6) := by decide
example : (ymd 2027 1 4).weekday = .monday ∧ (ymd 2027 2 15).weekday = .monday ∧
    (ymd 2027 2 19).weekday = .friday ∧ (ymd 2027 3 5).weekday = .friday := by decide

/-- Para 17.1: where the right to a legal aid assessment arose on 30 November
2026, the request is due by 28 February 2027. -/
example : legalAidRequestDeadline (ymd 2026 11 30) = ymd 2027 2 28 := by decide

/-- Para 13.1: after judgment on 15 January 2027, the period for commencing
ends on 15 April 2027 and a hearing must be requested by 15 July 2027. -/
example : hearingRequestDeadline ⟨.judgment (ymd 2027 1 15) none, none⟩ = ymd 2027 7 15 := by decide

end PD47
end CPR
