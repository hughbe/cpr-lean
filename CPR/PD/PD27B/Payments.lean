import CPR.Part27.Main
import CPR.Part46.Main

/-!
# Practice Direction 27B, Sections 7–11: interim payments, limitation, disputed fees and unpaid settlements

Paras 7.1–11.12 and Appendix C Tables D–G. The paragraph table, the sources
and the source check for the whole practice direction are in
`CPR/PD/PD27B/Main.lean`. This file type-checks on its own.

Each of these sections uses form RTASC O. Sections 7, 8, 10 and 11 share a
procedure: the court serves the form and the Court Pack; the defendant
acknowledges service on form RTAASO within 14 days, and may object to the
procedure on two grounds only; the claim is normally decided on paper, and a
decision without a hearing is treated as a disposal under r 27.10, so it
cannot be set aside under r 27.11. Section 9 is different: the form starts
proceedings to stop time running and the claim is stayed at once.

Money is in **pence**.

Points in the text of these sections: [QA pd27b-para7-1-2] (para 7.1(2)(a)
"or and admission"), [QA pd27b-para8-9] (para 8.9(3) asks whether the
defendant continues to dispute entitlement to an interim payment that the
parties have agreed), [QA pd27b-para10-2] (para 10.2(a)(ii) cites para 10.10
for the conduct of hearings), [QA pd27b-para10-4] (para 10.4(2)(a) cites
paras 10.13 and 10.14, which do not exist), [QA pd27b-para10-11] (para 10.11
has two sub-paragraphs (3)) and [QA pd27b-appc-table-g] (Table G(2) has a
stray quotation mark).
-/

namespace CPR
namespace PD27B
namespace Payments

open Date Part02 Calendar

/-- Sections 7 to 11. -/
inductive Sec
  | s7 | s8 | s9 | s10 | s11
  deriving DecidableEq, Repr

/-! ## Section 7: interim payment (paras 7.1–7.15) -/

/-- Para 7.1(2): the conditions, one of which must be met for an interim
payment.

[QA pd27b-para7-1-2] Para 7.1(2)(a) reads "an admission of liability in full
or and admission of liability in part". -/
inductive InterimCondition
  /-- (a) an admission of liability in full or in part (Appendix A
  para 3(2)–(3)). -/
  | admission
  /-- (b) the defendant is taken to have admitted liability under the
  Protocol. -/
  | deemedAdmission
  /-- (c) the defendant admitted fault in full or in part but disputes that
  the accident caused any injury. -/
  | faultWithoutCausation
  /-- (d) the court found against the defendant on liability and stayed the
  claim under para 2.16. -/
  | foundUnderSection2
  deriving DecidableEq, Repr

/-- Paras 7.1(2) and 7.3: when the claimant may use Section 7. -/
structure InterimClaim where
  /-- Para 7.1(2): the conditions that are met. -/
  conditions : List InterimCondition
  /-- Para 7.3(1): an interim payment for other protocol damages was requested
  under the Protocol. -/
  requested : Bool
  /-- Para 7.3(1)(a)–(b): the defendant disputed entitlement or did not agree
  to pay the sum requested. -/
  notAgreed : Bool
  /-- Para 7.3(2): the time for responding to the request under the Protocol
  has expired. -/
  responseTimeExpired : Bool
  deriving DecidableEq, Repr

abbrev InterimClaim.mayUse (c : InterimClaim) : Prop :=
  c.conditions ≠ [] ∧ c.requested = true ∧ c.notAgreed = true ∧ c.responseTimeExpired = true

/-- A claimant who has not yet had the Protocol response (or seen the time for
it expire) cannot use Section 7, however strong the claim. -/
theorem premature (c : InterimClaim) (h : c.responseTimeExpired = false) : ¬ c.mayUse := by
  simp [InterimClaim.mayUse, h]

/-- Para 7.14(2): other protocol damages after allowing for the claimant's own
share of responsibility for the accident (`claimantPercent`), which the court
must take into account. -/
def netOfContribution (gross claimantPercent : Nat) : Nat :=
  gross * (100 - min claimantPercent 100) / 100

/-- Para 7.14(1): the court may order an interim payment only if one of the
para 7.1(2) conditions is met and it is satisfied that the claimant would be
awarded other protocol damages of at least the amount.

Modelling choice: para 7.14(1) tests "the amount for which an interim
payment is sought", and para 7.11(2) lets the court order sums other than
those requested. The test is applied to the amount ordered. -/
abbrev mayOrderInterim (conditions : List InterimCondition) (likelyAward ordered : Nat) : Prop :=
  conditions ≠ [] ∧ ordered ≤ likelyAward

/-- An interim payment never exceeds the damages the court expects to award,
net of the claimant's share. -/
theorem interim_le_award (cs : List InterimCondition) (g p o : Nat)
    (h : mayOrderInterim cs (netOfContribution g p) o) : o ≤ netOfContribution g p := h.2

/-- £2,000 of other protocol damages with the claimant 25% to blame: the court
can order up to £1,500. -/
example : netOfContribution 200000 25 = 150000 := by decide
example : mayOrderInterim [.admission] (netOfContribution 200000 25) 150000 := by decide
example : ¬ mayOrderInterim [.admission] (netOfContribution 200000 25) 160000 := by decide

/-- Para 7.11(3)–(4): on making an order for an interim payment the court
"may order at the same time" that the defendant pay the court fee
(para 7.11(3)). It "will not normally order" this where the claimant has
failed to obtain an interim payment greater than any offer the defendant made
before the claim was started or continued under Section 7 (para 7.11(4)).
The function is `false` in the para 7.11(4) case and `true` where the
para 7.11(3) power is not so limited. Para 7.11(3) says "may", so `true`
does not mean that the court will make the order; para 8.11(2), for an
agreed interim payment, says "will normally order". -/
def interimFeeNormallyOrdered (obtained : Nat) (bestOffer : Option Nat) : Bool :=
  match bestOffer with
  | none => true
  | some o => decide (o < obtained)

/-- Where the interim payment ordered equals the defendant's earlier offer,
the court will not normally order the defendant to pay the court fee
(para 7.11(4)). -/
theorem fee_not_for_matching_offer (x : Nat) : interimFeeNormallyOrdered x (some x) = false := by
  simp [interimFeeNormallyOrdered]

/-- Paras 7.15 and 8.14: the court may order all or part of an interim
payment (by agreement or order) to be repaid, unless it was made or agreed to
cover specific items of damage, which are then treated as satisfied. -/
def mayOrderRepayment (paid forSpecificItems : Bool) : Bool := paid && !forSpecificItems

/-- Paras 7.15(3) and 8.14(3): the balance after the final assessment takes
the interim payment into account. -/
def balanceDue (finalAward interimPaid : Nat) : Nat := finalAward - interimPaid

theorem balance_plus_interim (a i : Nat) (h : i ≤ a) : balanceDue a i + i = a := by
  simp [balanceDue]; omega

/-- Para 7.13: once a Section 7 claim is decided the court must stay the
proceedings for the steps in sections 7 and 8 of the Protocol. Para 8.13(2):
the same after Section 8, unless those steps are already complete. -/
def stayAfterDetermination (s : Sec) (protocolStepsComplete : Bool) : Bool :=
  match s with
  | .s7 => true
  | .s8 => !protocolStepsComplete
  | _ => false

/-! ## Section 8: an agreed interim payment not paid (paras 8.1–8.14) -/

/-- Para 8.3: when the claimant may use Section 8. -/
structure UnpaidAgreement where
  /-- (1)(a) agreement in writing under the Protocol on the amount of an
  interim payment for other protocol damages (Section 8) or of damages, fees
  or disbursements to settle the claim (Section 11, para 11.3(1)–(2)). -/
  agreedInWriting : Bool
  /-- (1)(b) the defendant has not paid within the Protocol period. -/
  unpaid : Bool
  /-- The last day for payment under the Protocol. -/
  paymentDeadline : Date
  deriving DecidableEq, Repr

/-- Paras 8.3(2) and 11.3(4): the claim may not be started until the time for
payment has expired, so the earliest day is the day after the last day for
payment. -/
abbrev UnpaidAgreement.mayStart (u : UnpaidAgreement) (start : Date) : Prop :=
  u.agreedInWriting = true ∧ u.unpaid = true ∧ u.paymentDeadline.num < start.num

/-- Paras 8.11(1) and 11.11(1): the court may decide the claim once the
period for acknowledging service has expired, without fixing a date.
Para 10.11(1): in Section 10 it may then fix a date. -/
abbrev mayDetermineFrom (formServed day : Date) : Prop := formServed.num + 14 < day.num

/-- Para 8.11(2): with an order to pay an agreed interim payment, the court
will normally order the defendant to pay the court fee. -/
def unpaidInterimFeeNormallyOrdered (orderMade : Bool) : Bool := orderMade

/-! ## Section 9: starting proceedings because of limitation (paras 9.1–9.7) -/

/-- Para 9.2(1)–(2): the claimant may use Section 9 where it believes the
Protocol cannot be completed before the limitation period expires, but need
not where a claim for a determination on liability or for an interim payment
has already been started (that claim stops time running). -/
def section9Needed (cannotCompleteInTime existingLiabilityOrInterimClaim : Bool) : Bool :=
  cannotCompleteInTime && !existingLiabilityOrInterimClaim

/-- Para 9.3: what form RTASC O states for a limitation claim. -/
structure LimitationStatements where
  /-- (a) no other claim has been started under the practice direction. -/
  noOtherClaim : Bool
  /-- (b) the claim is for damages. -/
  forDamages : Bool
  /-- (c) the Small Claim Notification Form has been submitted. -/
  notificationSubmitted : Bool
  /-- (d) a stay is sought to comply with the Protocol. -/
  staySought : Bool
  deriving DecidableEq, Repr

def LimitationStatements.complete (l : LimitationStatements) : Bool :=
  l.noOtherClaim && l.forDamages && l.notificationSubmitted && l.staySought

/-- Paras 9.5–9.7: the state of a Section 9 claim. -/
inductive LimitationStage
  /-- Para 9.5(1): stayed on receipt of the form; the court then serves the
  form and the order (9.5(2)). -/
  | stayed
  /-- Para 9.6: the stay is lifted automatically when the form for another
  section is received. -/
  | continuedUnder (s : Nat)
  /-- Para 9.7: on the defendant's application, the stay is lifted and further
  directions are given. -/
  | liftedOnApplication
  deriving DecidableEq, Repr

/-- Paras 9.5–9.7: the stage after the events so far. `otherForm` is the
section number of any later form; `defendantApplied` records an application
under para 9.7 (available only if no other form has been filed). -/
def limitationStage (otherForm : Option Nat) (defendantApplied : Bool) : LimitationStage :=
  match otherForm with
  | some s => .continuedUnder s
  | none => if defendantApplied then .liftedOnApplication else .stayed

/-- Para 9.5(1): unless another form is received or the defendant applies,
a Section 9 claim remains stayed. -/
theorem stays_stayed : limitationStage none false = .stayed := rfl

/-! ## Section 10: dispute over fees for medical reports or other disbursements (paras 10.1–10.12) -/

/-- Para 10.3: the dispute after a written settlement. -/
inductive FeesDispute
  /-- (a) the amount payable for a medical report or other disbursement. -/
  | amount
  /-- (b) whether the defendant should pay for a medical report or other
  disbursement at all. -/
  | liabilityToPay
  deriving DecidableEq, Repr

/-- Paras 10.1(2) and 10.3: whether a Section 10 claim is needed. Where the
court assesses the value of the claim under Sections 3–6, it deals with any
dispute over fees at the same time. -/
def section10Needed (settledInWriting : Bool) (disputes : List FeesDispute)
    (assessedUnder3to6 : Bool) : Bool :=
  settledInWriting && !disputes.isEmpty && !assessedUnder3to6

/-- Para 10.11(3) (second): r 44.5 does not apply to a claim decided under
Section 10, as r 46.14(7) disapplies it in costs-only proceedings. -/
def r44_5Applies : Bool := false

theorem r44_5_as_in_costs_only : r44_5Applies = Part46.CostsOnly.rule44_5Applies := rfl

/-- r 46.14(1A): a dispute to which the Section 10 procedure applies is not a
costs-only claim under r 46.14, even where every condition of r 46.14(1) is
met. -/
theorem section10_not_costs_only (d : Part46.CostsOnly.Dispute) (h : d.pd27BSection10 = true) :
    d.applies = false := by
  simp [Part46.CostsOnly.Dispute.applies, h]

/-- Para 10.4(2)(a) requires compliance with the Section 10 paragraphs that
follow para 10.4.

[QA pd27b-para10-4] The text reads "paragraphs 10.5 to 10.14"; Section 10
ends at para 10.12. -/
def section10Paras : List Nat := [5, 6, 7, 8, 9, 10, 11, 12]

/-- Para 10.2(a)(ii) refers for the conduct of any hearing to the paragraphs
on determination and hearings.

[QA pd27b-para10-2] The text says "paragraph 10.10 onwards"; para 10.10
deals with objections, and determination and hearings are in paras
10.11–10.12. -/
def section10HearingParas : List Nat := [11, 12]

/-- The last paragraph of each section. -/
def Sec.lastPara : Sec → Nat
  | .s7 => 15 | .s8 => 14 | .s9 => 7 | .s10 => 12 | .s11 => 12

/-- The ranges in paras 7.4(2)(a), 8.4(2)(a), 9.2(3)(a) and 11.4(2)(a) end at
the section's last paragraph; the range in para 10.4(2)(a) ends at 14. -/
def printedRangeEnd : Sec → Nat
  | .s7 => 15 | .s8 => 14 | .s9 => 7 | .s10 => 14 | .s11 => 12

theorem only_section10_overruns (s : Sec) : printedRangeEnd s ≠ s.lastPara ↔ s = .s10 := by
  cases s <;> decide

/-! ## Section 11: an agreed settlement not paid (paras 11.1–11.12) -/

/-- Para 11.3(2)–(3): the claimant may use Section 11 where agreed fees or
disbursements are unpaid, whether or not the damages are; "the amount
payable to settle the claim" covers damages, fees and disbursements. -/
def amountPayable (damages fees disbursements : Nat) : Nat := damages + fees + disbursements

/-! ## The common procedure of Sections 7, 8, 10 and 11 -/

/-- Paras 7.5–7.6, 8.5–8.6, 10.5–10.6, 11.5–11.6: what form RTASC O states.
The section-specific statement is one field. -/
structure FormStatements where
  /-- A claim has already been started under another section. -/
  alreadyStarted : Bool
  /-- (a): that a claim has been started, or that no other claim has. -/
  startedStatement : Bool
  /-- (b) of the "already started" paragraph: the claim number. -/
  claimNumber : Bool
  /-- Sections 7 and 8 (paras 7.5(1)(c), 7.6(b), 8.5(1)(c), 8.6(b)): that the
  claim is for damages. -/
  forDamages : Bool
  /-- Section 7: which para 7.1(2) condition is met and that the interim
  request was disputed or not agreed; Section 8: the written agreement on an
  interim payment and the failure to pay; Section 10: the written settlement
  and the failure to agree fees; Section 11: the written agreement to settle
  and the failure to pay. -/
  sectionFacts : Bool
  /-- Sections 8 and 11: the sum payable; Section 10: the fees or
  disbursements in dispute. -/
  sumOrItems : Bool
  deriving DecidableEq, Repr

def FormStatements.complete (s : Sec) (f : FormStatements) : Bool :=
  f.startedStatement && (!f.alreadyStarted || f.claimNumber) && f.sectionFacts
    && ((s != .s7 && s != .s8) || f.forDamages)
    && (s == .s7 || f.sumOrItems)

/-- Paras 7.9(1), 8.9(1), 10.9(1), 11.9(1): the acknowledgment on form
RTAASO is filed and served within 14 days after service of form RTASC O. -/
abbrev ackInTime (cal : Calendar) (formServed filed : Date) : Prop :=
  withinDaysAfter cal 14 formServed filed

theorem ackInTime_iff (cal : Calendar) (s f : Date) :
    ackInTime cal s f ↔ s.num ≤ f.num ∧ f.num ≤ s.num + 14 :=
  withinDaysAfter_long cal (by decide) s f

/-- Paras 7.9(3), 8.9(3), 10.9(3), 11.9(3): what the defendant must state in
form RTAASO. -/
inductive AckStatement
  /-- Paras 7.9(3) and 8.9(3): whether the defendant (a) continues to dispute
  entitlement to an interim payment or (b) agrees to pay the sum requested. -/
  | interimPosition
  /-- Para 10.9(3): the reasons why the defendant should not pay the fees or
  other disbursements claimed. -/
  | reasonsAgainstPayingFees
  /-- Para 11.9(3): the reasons why an order should not be made. -/
  | reasonsAgainstOrder
  deriving DecidableEq, Repr

/-- The statement each section requires in form RTAASO. Section 9 has no
acknowledgment of service. -/
def ackStatement : Sec → Option AckStatement
  | .s7 | .s8 => some .interimPosition
  | .s9 => none
  | .s10 => some .reasonsAgainstPayingFees
  | .s11 => some .reasonsAgainstOrder

/-- [QA pd27b-para8-9] Para 8.9(3) has the words of para 7.9(3): the defendant
states whether they "continue to dispute entitlement to an interim payment"
or "agree to pay the sum requested". A Section 8 claim is brought where the
parties have agreed the amount of an interim payment in writing and the
defendant has not paid it (para 8.3(1)), so there is no earlier dispute about
entitlement for the defendant to continue. Para 11.9(3), for an agreed
settlement sum that has not been paid, asks for "the reasons why an order
should not be made". -/
theorem section8_ack_same_as_section7 :
    ackStatement .s8 = ackStatement .s7 ∧ ackStatement .s8 ≠ ackStatement .s11 := by decide

/-- Paras 7.9(4), 8.9(4), 10.9(4), 11.9(4): the defendant's insurer may sign
and file the acknowledgment and give its address for service. -/
def insurerMaySign (s : Sec) : Bool := s != .s9

/-- Paras 7.10(2), 8.10(2), 10.10(2), 11.10(2): the only grounds of objection
to the procedure. Para 3.12(1)(c) (new evidence) is not among them. -/
inductive ObjectionGround
  /-- (a) the Protocol procedure for producing the Court Pack was not
  followed. -/
  | packProcedureNotFollowed
  /-- (b) material evidence provided under the Protocol, which the defendant
  asked to be included, was left out. -/
  | materialEvidenceOmitted
  deriving DecidableEq, Repr

/-- Paras 7.10(3), 8.10(3), 10.10(3), 11.10(3): what the court may do on an
objection. -/
inductive ObjectionOutcome
  /-- (a) dismiss the claim under the section. -/
  | dismiss
  /-- (a) give directions. -/
  | directions
  /-- (b) stay the proceedings, where a claim had already been started under
  another section. -/
  | stay
  deriving DecidableEq, Repr

def ObjectionOutcome.available (alreadyStarted : Bool) : ObjectionOutcome → Bool
  | .stay => alreadyStarted
  | _ => true

/-- Paras 7.2(b), 8.2(b), 10.2(b), 11.2(b): the claim is decided on paper
unless the court orders otherwise (Sections 7 and 8 say "on paper without
directions"). -/
def decidedOnPaper (s : Sec) (courtOrdersOtherwise : Bool) : Bool := s != .s9 && !courtOrdersOtherwise

/-- Paras 7.11(1), 10.11(3): at least 21 days' notice of the date of a hearing
or determination. Sections 8 and 11 need no date (paras 8.11(1), 11.11(1)).

[QA pd27b-para10-11] Para 10.11 has two sub-paragraphs numbered (3); this
is the first. -/
abbrev noticeOk (cal : Calendar) (noticeGiven date : Date) : Prop :=
  atLeastDaysBefore cal 21 date noticeGiven

/-- Sections in which a date must be notified 21 days ahead. -/
def needsNotice (s : Sec) : Bool := s == .s7 || s == .s10

/-- Paras 7.12(2), 8.12(2), 10.12(2), 11.12(2): a decision without a hearing
is treated as a disposal without a hearing under r 27.10, so r 27.11(5)
bars an application to set it aside (`Part27.paper_disposal_no_set_aside`). -/
theorem paper_decision_not_set_aside (cal : Calendar) (a : Part27.SetAside)
    (h : a.disposedWithoutHearing = true) : ¬ a.mayGrant cal :=
  Part27.paper_disposal_no_set_aside cal a h

/-! ## Appendix C Tables D–G -/

/-- The documents named in Tables D–G. -/
inductive Doc
  | notificationForm
  | compensatorResponse
  /-- Table E: the date stamped Interim Request Form. -/
  | interimRequestForm
  /-- Table E: the items of other protocol damages claimed to date. -/
  | itemsClaimed
  /-- Table E: documents uploaded in support of those damages. -/
  | supportingDocs
  /-- Table E: a medical report, if relevant. -/
  | medicalReport
  /-- Table F. -/
  | courtValuationForm
  | listOfLosses
  | lossDocuments
  | fixedCostReport
  | otherMedicalReports
  | recordsOrInjuryPhotos
  /-- Table F: invoices the compensator has not paid. -/
  | invoices
  /-- Table F: the compensator's reasons for not paying. -/
  | compensatorReasons
  /-- Table G(1): the date stamped Record of Offer and Acceptance Interim
  Payment. -/
  | interimRecord
  /-- Table G(2): the date stamped Record of Offer and Acceptance. -/
  | settlementRecord
  deriving DecidableEq, Repr

/-- Table D (limitation): Section 9. -/
def tableD : List Doc := [.notificationForm, .compensatorResponse]

/-- Table E (interim payment): Section 7. The medical report is relevant only
where it shows that treatment has been recommended or sets out its cost and
that cost is part of the interim request. -/
def tableE (reportRelevant : Bool) : List Doc :=
  [.notificationForm, .compensatorResponse, .interimRequestForm, .itemsClaimed, .supportingDocs]
    ++ (if reportRelevant then [.medicalReport] else [])

/-- Table F (dispute over fees or other disbursements): Section 10. -/
def tableF : List Doc :=
  [.notificationForm, .compensatorResponse, .courtValuationForm, .listOfLosses, .lossDocuments,
   .fixedCostReport, .otherMedicalReports, .recordsOrInjuryPhotos, .invoices, .compensatorReasons]

/-- Table G(1) (failure to pay an agreed interim payment): Section 8. -/
def tableG1 : List Doc := [.notificationForm, .interimRecord]

/-- Table G(2) (failure to pay an agreed settlement): Section 11.

[QA pd27b-appc-table-g] The note column reads "Section 11”". -/
def tableG2 : List Doc := [.notificationForm, .settlementRecord]

/-- Paras 7.7(1), 8.7(1), 9.4(1), 10.7(1), 11.7(1): the table for each
section. -/
def required (s : Sec) (reportRelevant : Bool) : List Doc :=
  match s with
  | .s7 => tableE reportRelevant
  | .s8 => tableG1
  | .s9 => tableD
  | .s10 => tableF
  | .s11 => tableG2

def packComplete (s : Sec) (reportRelevant : Bool) (sent : List Doc) : Bool :=
  (required s reportRelevant).all sent.contains

/-- Every Court Pack under Sections 7–11 contains the Small Claim
Notification Form. -/
theorem notification_always (s : Sec) (r : Bool) :
    (required s r).contains .notificationForm = true := by
  cases s <;> cases r <;> decide

/-- Para 9.4(2): where para 12.4(1)(a) of the Protocol applies, the claimant
sends the Court Pack to the compensator no later than to the court. -/
abbrev packToCompensatorInTime (sentToCourt sentToCompensator : Date) : Prop :=
  sentToCompensator.num ≤ sentToCourt.num

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Form RTASC O served on Friday 24 December 2027: the acknowledgment is due
by Friday 7 January 2028 (14 days, every day counting). A Section 8 or 11
claim can be decided from Saturday 8 January 2028. -/
example : ackInTime ew (ymd 2027 12 24) (ymd 2028 1 7) := by decide
example : ¬ ackInTime ew (ymd 2027 12 24) (ymd 2028 1 8) := by decide
example : mayDetermineFrom (ymd 2027 12 24) (ymd 2028 1 8) := by decide
example : ¬ mayDetermineFrom (ymd 2027 12 24) (ymd 2028 1 7) := by decide

/-- A Section 7 determination fixed for Wednesday 5 May 2027 needs notice by
Tuesday 13 April 2027. -/
example : noticeOk ew (ymd 2027 4 13) (ymd 2027 5 5) := by decide
example : ¬ noticeOk ew (ymd 2027 4 14) (ymd 2027 5 5) := by decide

/-- An agreed interim payment due by Friday 5 February 2027 and not paid: a
Section 8 claim may be started on Saturday 6 February, not on 5 February. -/
example : (UnpaidAgreement.mk true true (ymd 2027 2 5)).mayStart (ymd 2027 2 6) := by decide
example : ¬ (UnpaidAgreement.mk true true (ymd 2027 2 5)).mayStart (ymd 2027 2 5) := by decide

end Payments
end PD27B
end CPR
