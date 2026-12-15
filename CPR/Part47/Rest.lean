import CPR.Part02.Time

/-!
# CPR Part 47, Sections V–VIII (rr 47.16–47.24)

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/47>
(the definitive text, up to date to 11 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-47-procedure-for-detailed-assessment>
(page "Updated: Wednesday, 6 April 2022").

Separate from `CPR/Part47/Main.lean` for length; this file type-checks on its
own. The rule-status table for the whole Part is in `Main.lean`; the rules
in this file are:

| Rule | Subject | Status |
|---|---|---|
| r 47.16 | Interim costs certificate: only after a request for a hearing; order to pay; payment into court; copy to charity | formalised |
| r 47.17 | Final costs certificate: completed bill within 14 days; issue; withholding order; order to pay; copy to charity | formalised |
| r 47.18 | Legal aid assessments: request within 3 months; service on client; hearing or provisional assessment; 14 days to ask for a hearing | formalised (with a gap the rule leaves; see `LegalAidRequest.firstStep`) |
| r 47.19 | Assessment of costs payable out of another fund: 3 months; service; provisional assessment; 14 days | formalised |
| r 47.20 | Costs of the assessment: receiving party entitled; pro bono; factors; Part 36 as modified; summary assessment; interest; independent claim | partial (Part 36 is not importable: rr 36.11(3)(d), 36.14(7), 36.17(1)–(4), (7)(a), (7)(c) are local stand-ins; r 36.17(7)(b) and the rest of Part 36 are not modelled) |
| r 47.21 | Right of any party to appeal a decision of an authorised court officer | formalised |
| r 47.22 | Appeal lies to a costs judge or a district judge of the High Court | formalised |
| r 47.23 | Appeal notice within 21 days; court serves it and gives notice of the hearing | formalised |
| r 47.24 | Re-hearing; any order and directions | structural |

Money is in pence.

Source check (14 December 2026): rr 47.16–47.24 compared with
<https://www.legislation.gov.uk/uksi/1998/3132/part/47> (current to
11 December 2026): no differences of substance. r 47.18(5) still reads
"Where paragraph (3) does not apply" there; see `LegalAidRequest.firstStep`.
-/

namespace CPR
namespace Part47

open Date Part02

/-! ## Section V: interim and final costs certificates -/

/-! ### r 47.16: power to issue an interim certificate -/

/-- r 47.16(1): the court may issue, amend or cancel an interim costs
certificate on day `t` only once the receiving party has filed a request for
a detailed assessment hearing (filed on `hearingRequestFiled`, if at all).

Modelling choice: "at any time after the receiving party has filed" is read
as from the day of filing onwards. (Interim certificates for agreed costs are
available separately under r 47.10.) -/
abbrev mayIssueInterim (hearingRequestFiled : Option Date) (t : Date) : Prop :=
  hearingRequestFiled.any (fun r => decide (r.num ≤ t.num)) = true

/-- **r 47.16(1)**: no interim certificate under r 47.16 before a hearing has
been requested. -/
theorem no_interim_without_request (t : Date) : ¬ mayIssueInterim none t := by
  simp [mayIssueInterim]

/-- An interim costs certificate. -/
structure InterimCertificate where
  /-- The sum certified, "such sum as it considers appropriate" (pence). -/
  sum : Nat
  /-- r 47.16(2): the court has ordered that it is not to include an order to
  pay. -/
  courtOrderedNoPayment : Bool
  /-- r 47.16(3): the court has ordered the sum to be paid into court. -/
  paymentIntoCourtOrdered : Bool
  /-- r 47.16(4): the assessment is of a pro bono sum under s 194(3) Legal
  Services Act 2007. -/
  proBono : Bool
  deriving DecidableEq, Repr

/-- r 47.16(2): an interim certificate includes an order to pay unless the
court orders otherwise. -/
def InterimCertificate.includesOrderToPay (c : InterimCertificate) : Bool :=
  !c.courtOrderedNoPayment

/-- r 47.16(4): in a pro bono assessment the receiving party must send the
prescribed charity a copy of the certificate (or of the order amending or
cancelling it). -/
def InterimCertificate.copyToCharityRequired (c : InterimCertificate) : Bool := c.proBono

/-! ### r 47.17: final costs certificate -/

/-- r 47.17(2): the completed bill (the bill recalculated to show the amount
due after assessment, r 47.17(1)) is filed in time on day `filed` if within
14 days after the end of the detailed assessment hearing. -/
abbrev completedBillInTime (cal : Calendar) (hearingEnded filed : Date) : Prop :=
  withinDaysAfter cal 14 hearingEnded filed

/-- **r 47.17(2)**: the completed bill is due by the 14th day after the
hearing ends. -/
theorem completedBillInTime_iff (cal : Calendar) (e f : Date) :
    completedBillInTime cal e f ↔ e.num ≤ f.num ∧ f.num ≤ e.num + 14 :=
  withinDaysAfter_long cal (by decide) e f

/-- Dated example: the hearing ends on Monday 18 November 2024; the completed
bill is due by Monday 2 December 2024. -/
example : completedBillInTime Calendar.englandWales (Date.ofYMD 2024 11 18) (Date.ofYMD 2024 12 2) := by
  decide
example : ¬ completedBillInTime Calendar.englandWales (Date.ofYMD 2024 11 18) (Date.ofYMD 2024 12 3) := by
  decide

/-- The facts that decide whether and in what form a final costs certificate
is issued. -/
structure FinalCertificateFacts where
  /-- r 47.17(3): a completed bill has been filed. -/
  completedBillFiled : Bool
  /-- r 47.17(4): the court has ordered that no certificate is to issue until
  other costs have been paid, and they have not been. -/
  withholdingOrderInForce : Bool
  /-- r 47.17(5): the court has ordered that the certificate is not to
  include an order to pay. -/
  courtOrderedNoPayment : Bool
  /-- r 47.17(6): a pro bono assessment under s 194(3). -/
  proBono : Bool
  deriving DecidableEq, Repr

/-- r 47.17(3)–(4): the court will issue a final costs certificate (and
serve it on the parties) when a completed bill is filed, unless an order
under r 47.17(4) withholds it. -/
def FinalCertificateFacts.courtWillIssue (f : FinalCertificateFacts) : Bool :=
  f.completedBillFiled && !f.withholdingOrderInForce

/-- r 47.17(5): the final certificate includes an order to pay unless the
court orders otherwise. -/
def FinalCertificateFacts.includesOrderToPay (f : FinalCertificateFacts) : Bool :=
  !f.courtOrderedNoPayment

/-- r 47.17(6): copy to the prescribed charity in pro bono assessments. -/
def FinalCertificateFacts.copyToCharityRequired (f : FinalCertificateFacts) : Bool := f.proBono

/-- **r 47.17(3)**: no completed bill, no final certificate. -/
theorem no_final_certificate_without_bill (f : FinalCertificateFacts)
    (h : f.completedBillFiled = false) : f.courtWillIssue = false := by
  simp [FinalCertificateFacts.courtWillIssue, h]

/-! ## Section VI: legal aid and other fund assessments -/

/-- r 47.18(2), r 47.19(2): the request for assessment must be filed within
3 months after the date the right to detailed assessment arose.

Modelling choice: on or before the corresponding date 3 calendar months later
(`Date.addMonths`, r 2.10). -/
def fundRequestDeadline (rightArose : Date) : Date := rightArose.addMonths 3

/-- Dated example: right arose 31 August 2024; November has no 31st, so the
request must be filed by 30 November 2024. -/
example : fundRequestDeadline (Date.ofYMD 2024 8 31) = Date.ofYMD 2024 11 30 := by decide

/-- How the court first deals with a request for assessment out of a fund. -/
inductive FirstStep
  /-- The court fixes a date for an assessment hearing. -/
  | hearing
  /-- The court provisionally assesses without attendance and returns the
  bill. -/
  | provisionalAssessment
  /-- The rule, read literally, does not say. -/
  | notSpecified
  deriving DecidableEq, Repr

/-- r 47.18: a request by the solicitor of an LSC-funded client, assisted
person or legally aided person for assessment of costs payable out of the
Community Legal Service Fund or by the Lord Chancellor (LASPO Part 1). -/
structure LegalAidRequest where
  /-- The date the right to detailed assessment arose. -/
  rightArose : Date
  /-- r 47.18(1): the date the solicitor filed the request in the practice
  form. -/
  filed : Date
  /-- r 47.18(3): notice of the client's interest has been given to the
  court under the regulations (so the solicitor must serve the client). -/
  clientInterestNotified : Bool
  /-- r 47.18(3): the solicitor served a copy of the request on the client. -/
  clientServed : Bool
  /-- r 47.18(4): the solicitor has certified that the client wishes to
  attend an assessment hearing. -/
  certifiedClientWishesToAttend : Bool
  /-- r 47.18(5): the court considers that a hearing is necessary. -/
  hearingNecessary : Bool
  deriving DecidableEq, Repr

/-- r 47.18(2): the request was filed in time. -/
abbrev LegalAidRequest.inTime (r : LegalAidRequest) : Prop :=
  r.filed.num ≤ (fundRequestDeadline r.rightArose).num

/-- r 47.18(3): the solicitor's duty to serve the client is met (it arises
only if notice of the client's interest has been given). -/
abbrev LegalAidRequest.serviceDutyMet (r : LegalAidRequest) : Prop :=
  r.clientInterestNotified = true → r.clientServed = true

/-- r 47.18(4)–(5): the court's first step on receipt of the request.

Modelling choice: r 47.18(5) begins "Where paragraph (3) does not apply",
i.e. where no notice of the client's interest has been given. Read
literally, that leaves unprovided the case where notice of interest *has*
been given but the solicitor has not certified that the client wishes to
attend (`notSpecified`); it may be a slip for "paragraph (4)", which would
make that case a provisional assessment. Where (4) and (5) both apply, the
certificate under (4) is given priority (the court fixes a hearing).
Source check: legislation.gov.uk (current to 11 Dec 2026) has the same
"paragraph (3)" wording, which dates from old r 47.17(5) and was re-made
unchanged by S.I. 2013/262; S.I. 2013/534 amended only r 47.18(1) and (3)
(QA note: A1). -/
def LegalAidRequest.firstStep (r : LegalAidRequest) : FirstStep :=
  if r.certifiedClientWishesToAttend then .hearing
  else if r.clientInterestNotified then .notSpecified
  else if r.hearingNecessary then .hearing
  else .provisionalAssessment

/-- **r 47.18(4)**: if the solicitor certifies that the client wishes to
attend, there is always a hearing. -/
theorem LegalAidRequest.attend_means_hearing (r : LegalAidRequest)
    (h : r.certifiedClientWishesToAttend = true) : r.firstStep = .hearing := by
  simp [firstStep, h]

/-- r 47.18(7), r 47.19(6): after provisional assessment the court fixes a
hearing if told, within 14 days after the provisionally assessed bill is
received, that a hearing is wanted. -/
abbrev hearingAskedInTime (cal : Calendar) (billReceived informed : Date) : Prop :=
  withinDaysAfter cal 14 billReceived informed

/-- r 47.19: a request for assessment of costs payable out of a fund other
than the Community Legal Service Fund. -/
structure OtherFundRequest where
  /-- The date the right to detailed assessment arose. -/
  rightArose : Date
  /-- r 47.19(1): the date the receiving party filed the request. -/
  filed : Date
  /-- r 47.19(3): the court has directed service on persons with a financial
  interest in the outcome. -/
  serviceDirected : Bool
  /-- The request was served as directed. -/
  served : Bool
  /-- r 47.19(4): the court considers that a hearing is necessary. -/
  hearingNecessary : Bool
  deriving DecidableEq, Repr

/-- r 47.19(2): the request was filed in time. -/
abbrev OtherFundRequest.inTime (r : OtherFundRequest) : Prop :=
  r.filed.num ≤ (fundRequestDeadline r.rightArose).num

/-- r 47.19(4): provisional assessment without attendance unless the court
considers a hearing necessary. -/
def OtherFundRequest.firstStep (r : OtherFundRequest) : FirstStep :=
  if r.hearingNecessary then .hearing else .provisionalAssessment

/-- **r 47.19(4)**: under r 47.19 the court always knows what to do first. -/
theorem OtherFundRequest.firstStep_specified (r : OtherFundRequest) :
    r.firstStep ≠ .notSpecified := by
  unfold OtherFundRequest.firstStep
  split <;> decide

/-! ## Section VII: costs of detailed assessment proceedings -/

/-- The facts that decide who gets the costs of the assessment (r 47.20(1)–(2)). -/
structure AssessmentCostsFacts where
  /-- r 47.20(1)(a): an Act, a rule or a practice direction provides
  otherwise. -/
  otherwiseProvided : Bool
  /-- r 47.20(1)(b): the court makes some other order. -/
  otherOrder : Bool
  /-- r 47.20(2): the receiving party has pro bono representation in the
  assessment. -/
  proBono : Bool
  deriving DecidableEq, Repr

/-- The resulting position on the costs of the assessment. -/
inductive AssessmentCostsPosition
  /-- r 47.20(1): the receiving party is entitled to them. -/
  | receivingPartyEntitled
  /-- r 47.20(1)(a)–(b): as provided or ordered. -/
  | asProvidedOrOrdered
  /-- r 47.20(2): no entitlement under (1), but the receiving party may apply
  for an order under s 194(3) Legal Services Act 2007. -/
  | proBonoApplication
  deriving DecidableEq, Repr

/-- r 47.20(1)–(2).

Modelling choice: where the receiving party is pro bono, (2) displaces (1)
entirely, so a court "other order" is subsumed in the s 194(3) application. -/
def AssessmentCostsFacts.position (f : AssessmentCostsFacts) : AssessmentCostsPosition :=
  if f.proBono then .proBonoApplication
  else if f.otherwiseProvided || f.otherOrder then .asProvidedOrOrdered
  else .receivingPartyEntitled

/-- **r 47.20(1)**: the default is that the receiving party gets the costs of
the assessment. -/
example : (AssessmentCostsFacts.mk false false false).position = .receivingPartyEntitled := by decide

/-- r 47.20(3): the circumstances the court must have regard to in deciding
whether to make some other order (with all the circumstances). -/
structure OtherOrderFactors where
  /-- (a) a description of the conduct of all the parties. -/
  conduct : String
  /-- (b) the total of the bill as claimed (pence). -/
  billClaimed : Nat
  /-- (b) the total as assessed (pence). -/
  billAssessed : Nat
  /-- (c) items the receiving party unreasonably claimed. -/
  itemsUnreasonablyClaimed : List String
  /-- (c) items a party unreasonably disputed. -/
  itemsUnreasonablyDisputed : List String
  deriving DecidableEq, Repr

/-- r 47.20(3)(b): the amount (if any) by which the bill has been reduced. -/
def OtherOrderFactors.reduction (f : OtherOrderFactors) : Nat := f.billClaimed - f.billAssessed

/-! ### r 47.20(4) and (7): Part 36 in detailed assessment

Part 36 is not importable, so this is a
**local stand-in** for the parts that r 47.20(4) modifies: r 36.11(3)(d)
(permission to accept while a trial is in progress), r 36.14(7)
(non-payment after acceptance), and r 36.17(1)–(4), (7)(a), (7)(c) (costs
consequences following judgment). Read with r 47.20(4)(a)–(e): claimant =
receiving party, defendant = paying party, trial = detailed assessment
hearing, judgment = completion of the assessment. By r 47.20(7) the
assessment is an independent claim for r 36.17, so the additional amount is
computed on the assessed costs alone.
-/

/-- Who made the offer (r 47.20(4)(a)). -/
inductive Offeror
  /-- The receiving party (the "claimant"). -/
  | receivingParty
  /-- The paying party (the "defendant"). -/
  | payingParty
  deriving DecidableEq, Repr

/-- A Part 36 offer in detailed assessment proceedings, to settle the bill at
`amount` (pence). -/
structure AssessmentOffer where
  offeror : Offeror
  amount : Nat
  /-- r 36.17(7)(a): the offer has been withdrawn. -/
  withdrawn : Bool
  /-- r 36.17(7)(c) with r 47.20(4)(b): made less than 21 days before the
  detailed assessment hearing, and the court has not abridged the relevant
  period. -/
  lateWithoutAbridgment : Bool
  deriving DecidableEq, Repr

/-- r 36.17(1)(a), (2) as modified: the receiving party "fails to obtain a
judgment more advantageous" than the paying party's offer when the bill is
assessed at no more than the offer ("more advantageous" means better in money
terms by any amount, however small).

Modelling choice: the assessed sum and the offer are compared on the same
basis (the input is the figure the court treats as the outcome of the
assessment, r 47.20(4)(e)). -/
abbrev failsToBeat (assessed offer : Nat) : Prop := assessed ≤ offer

/-- r 36.17(1)(b) as modified: the outcome is at least as advantageous to the
receiving party as its own offer. -/
abbrev atLeastAsGood (assessed offer : Nat) : Prop := offer ≤ assessed

/-- **r 36.17(2)**: a bill assessed at exactly the paying party's offer has
not beaten it. -/
theorem equal_not_beaten (x : Nat) : failsToBeat x x := Nat.le_refl x

/-- r 36.17(4)(d) (local stand-in): the additional amount, 10% of the sum
awarded up to £500,000 and 5% of any excess, capped at £75,000; by
r 47.20(4)(e) and (7) the sum is the assessed costs (pence).

Modelling choice: fractions of a penny are rounded down. -/
def additionalAmount (x : Nat) : Nat :=
  if x ≤ 50000000 then x / 10 else min (5000000 + (x - 50000000) / 20) 7500000

/-- **r 36.17(4)(d)**: the additional amount never exceeds £75,000. -/
theorem additionalAmount_le_cap (x : Nat) : additionalAmount x ≤ 7500000 := by
  unfold additionalAmount
  split <;> omega

/-- **r 36.17(4)(d)(i)**: on bills up to £500,000 the additional amount is
10%. -/
theorem additionalAmount_small (x : Nat) (h : x ≤ 50000000) : additionalAmount x = x / 10 := by
  simp [additionalAmount, h]

/-- A bill assessed at £40,000 attracts an additional amount of £4,000; one
at £2,000,000 hits the £75,000 cap. -/
example : additionalAmount 4000000 = 400000 := by decide
example : additionalAmount 200000000 = 7500000 := by decide

/-- The orders r 36.17(3)–(4) require (unless unjust), as modified. -/
structure OfferConsequences where
  /-- r 36.17(3)(a): the paying party gets its costs from the expiry of the
  relevant period. -/
  payingPartyCostsFromExpiry : Bool
  /-- r 36.17(3)(b): interest on those costs. -/
  interestOnPayingPartyCosts : Bool
  /-- r 36.17(4)(a): interest on the sum (excluding interest) at up to 10%
  above base rate from expiry of the relevant period. -/
  enhancedInterest : Bool
  /-- r 36.17(4)(b): the receiving party's costs on the indemnity basis from
  expiry of the relevant period. -/
  indemnityCosts : Bool
  /-- r 36.17(4)(c): interest on those costs at up to 10% above base rate. -/
  interestOnIndemnityCosts : Bool
  /-- r 36.17(4)(d): the additional amount (pence). -/
  additional : Nat
  deriving DecidableEq, Repr

/-- No Part 36 consequences. -/
def OfferConsequences.none : OfferConsequences := ⟨false, false, false, false, false, 0⟩

/-- r 36.17 as modified by r 47.20(4): the consequences of an offer once the
bill has been assessed at `assessed`. `unjust` records the court's finding
under r 36.17(3)–(5); `previousAdditional` a previous order under
r 36.17(4)(d). -/
def AssessmentOffer.consequences (o : AssessmentOffer) (assessed : Nat)
    (unjust previousAdditional : Bool) : OfferConsequences :=
  if o.withdrawn || o.lateWithoutAbridgment || unjust then .none
  else match o.offeror with
    | .payingParty =>
      if assessed ≤ o.amount then ⟨true, true, false, false, false, 0⟩ else .none
    | .receivingParty =>
      if o.amount ≤ assessed then
        ⟨false, false, true, true, true, if previousAdditional then 0 else additionalAmount assessed⟩
      else .none

/-- **r 36.17(1)(a), (3)** in assessment: where the bill is assessed at no
more than the paying party's (live, timely) offer, the paying party gets its
costs from expiry of the relevant period unless that is unjust. -/
theorem payingParty_offer_not_beaten (o : AssessmentOffer) (assessed : Nat)
    (hp : o.offeror = .payingParty) (hw : o.withdrawn = false) (hl : o.lateWithoutAbridgment = false)
    (h : failsToBeat assessed o.amount) :
    (o.consequences assessed false false).payingPartyCostsFromExpiry = true := by
  have h' : assessed ≤ o.amount := h
  simp [AssessmentOffer.consequences, hp, hw, hl, h']

/-- **r 36.17(7)(a)**: a withdrawn offer has no r 36.17 consequences. -/
theorem withdrawn_no_consequences (o : AssessmentOffer) (assessed : Nat) (u p : Bool)
    (hw : o.withdrawn = true) : o.consequences assessed u p = .none := by
  simp [AssessmentOffer.consequences, hw]

/-- Example: the receiving party offers to accept £30,000; the bill is
assessed at £32,000: indemnity costs, enhanced interest and an additional
amount of £3,200. -/
example : (AssessmentOffer.mk .receivingParty 3000000 false false).consequences 3200000 false false
    = ⟨false, false, true, true, true, 320000⟩ := by decide

/-- Example: the paying party offers £25,000; the bill is assessed at exactly
£25,000: the receiving party has failed to beat it. -/
example : ((AssessmentOffer.mk .payingParty 2500000 false false).consequences 2500000 false
    false).payingPartyCostsFromExpiry = true := by decide

/-- r 47.20(4)(c): a detailed assessment hearing is in progress from when it
starts until the bill has been assessed or agreed.

Modelling choice: dates only; it is in progress on the day it starts and
not on the day the bill is assessed or agreed. -/
abbrev hearingInProgress (started : Option Date) (assessedOrAgreed : Option Date) (t : Date) : Prop :=
  started.any (fun s => decide (s.num ≤ t.num)) = true ∧
    assessedOrAgreed.all (fun e => decide (t.num < e.num)) = true

/-- r 36.11(3)(d) with r 47.20(4)(b)–(c) (local stand-in): permission is
needed to accept a Part 36 offer while the detailed assessment hearing is in
progress. (The other r 36.11(3) grounds are not modelled.) -/
abbrev acceptanceNeedsPermission (started assessedOrAgreed : Option Date) (t : Date) : Prop :=
  hearingInProgress started assessedOrAgreed t

/-- Dated example: hearing starts 9 October 2024 and is adjourned part-heard
to 6 November 2024, when the bill is assessed. An acceptance on 21 October
needs permission. -/
example : acceptanceNeedsPermission (some (Date.ofYMD 2024 10 9)) (some (Date.ofYMD 2024 11 6))
    (Date.ofYMD 2024 10 21) := by decide
example : ¬ acceptanceNeedsPermission (some (Date.ofYMD 2024 10 9)) (some (Date.ofYMD 2024 11 6))
    (Date.ofYMD 2024 10 8) := by decide

/-- An accepted offer in assessment proceedings (r 36.14(7) as substituted by
r 47.20(4)(d)). -/
structure AcceptedOffer where
  /-- The date of acceptance. -/
  accepted : Date
  /-- The last day of any other period the parties agreed for payment. -/
  agreedPeriodEnd : Option Date
  /-- The date the sum was paid, if it has been. -/
  paid : Option Date
  deriving DecidableEq, Repr

/-- The last day for payment: 14 days after acceptance, or the agreed
period. -/
def AcceptedOffer.payBy (a : AcceptedOffer) : Date := a.agreedPeriodEnd.getD (a.accepted + 14)

/-- r 36.14(7) as substituted by r 47.20(4)(d): if the sum is not paid within
14 days of acceptance (or the agreed period), the receiving party may apply
for a final costs certificate for the unpaid sum. -/
abbrev AcceptedOffer.mayApplyForFinalCertificate (a : AcceptedOffer) (t : Date) : Prop :=
  a.payBy.num < t.num ∧ a.paid.all (fun p => decide (a.payBy.num < p.num)) = true

/-- **r 47.20(4)(d)**: if the sum is paid in time, there is no application
for a final costs certificate. -/
theorem AcceptedOffer.paid_in_time (a : AcceptedOffer) (p t : Date) (hp : a.paid = some p)
    (hle : p.num ≤ a.payBy.num) : ¬ a.mayApplyForFinalCertificate t := by
  intro ⟨_, h⟩
  simp only [hp, Option.all_some, decide_eq_true_eq] at h
  omega

/-- Dated example: offer accepted on 2 September 2024 and not paid: the
receiving party may apply on 17 September 2024 but not on 16 September. -/
example : (AcceptedOffer.mk (Date.ofYMD 2024 9 2) none none).mayApplyForFinalCertificate
    (Date.ofYMD 2024 9 17) := by decide
example : ¬ (AcceptedOffer.mk (Date.ofYMD 2024 9 2) none none).mayApplyForFinalCertificate
    (Date.ofYMD 2024 9 16) := by decide

/-- r 47.20(5): the court will usually assess the costs of the assessment
summarily at its conclusion (structural: "usually"). -/
def assessmentCostsUsuallySummary : Bool := true

/-- The certificate from whose date interest on the costs of the assessment
runs (r 47.20(6)). -/
inductive CostsCertificateType
  | default
  | interim
  | final
  deriving DecidableEq, Repr

/-- r 47.20(6): unless the court orders otherwise, interest on the costs of
the assessment runs from the date of the default, interim or final costs
certificate. -/
def assessmentCostsInterestFrom (certificateDate : Date) (courtOrderedDate : Option Date) : Date :=
  courtOrderedDate.getD certificateDate

/-! ## Section VIII: appeals from authorised court officers -/

/-- An appeal against a decision made in detailed assessment proceedings. -/
structure AcoAppeal where
  /-- The appellant is a party to the detailed assessment proceedings. -/
  appellantIsParty : Bool
  /-- The decision was made by an authorised court officer. -/
  decisionByAco : Bool
  /-- The date of the decision. -/
  decisionDate : Date
  /-- The date the appeal notice was filed. -/
  noticeFiled : Date
  deriving DecidableEq, Repr

/-- r 47.21: any party may appeal against a decision of an authorised court
officer. The rule confers the right without any requirement of permission. -/
abbrev AcoAppeal.lies (a : AcoAppeal) : Prop :=
  a.appellantIsParty = true ∧ a.decisionByAco = true

/-- The judges to whom an appeal from an authorised court officer lies. -/
inductive AcoAppealJudge
  | costsJudge
  | districtJudgeOfHighCourt
  deriving DecidableEq, Repr

/-- r 47.22: the appeal lies to a costs judge or a district judge of the
High Court (and so, unlike other appeals, not under Part 52 routes). -/
def acoAppealJudges : List AcoAppealJudge := [.costsJudge, .districtJudgeOfHighCourt]

/-- r 47.23(1): the last day for filing the appeal notice, 21 days after the
decision. -/
def AcoAppeal.lastDay (a : AcoAppeal) : Date := a.decisionDate + 21

/-- r 47.23(1): the appeal notice is filed within 21 days after the decision. -/
abbrev AcoAppeal.noticeInTime (cal : Calendar) (a : AcoAppeal) : Prop :=
  withinDaysAfter cal 21 a.decisionDate a.noticeFiled

/-- **r 47.23(1)**: the notice is due by the 21st day after the decision. -/
theorem AcoAppeal.noticeInTime_iff (cal : Calendar) (a : AcoAppeal) :
    a.noticeInTime cal ↔ a.decisionDate.num ≤ a.noticeFiled.num ∧
      a.noticeFiled.num ≤ a.lastDay.num :=
  withinDaysAfter_long cal (by decide) _ _

/-- r 47.23(1) with r 2.8(5): filing the notice is an act done at the court
office, so if the office is closed on the last day it is in time on the next
day it is open. -/
abbrev AcoAppeal.noticeInTimeAtOffice (isOpen : Date → Bool) (a : AcoAppeal) : Prop :=
  inTimeAtCourtOffice isOpen a.lastDay a.noticeFiled

/-- Dated example: an authorised court officer decides on Wednesday
4 December 2024. The 21 days end on Christmas Day; the office is closed on
25 and 26 December, so a notice filed on Friday 27 December 2024 is in time
under r 2.8(5), though not under the bare r 47.23(1) count. -/
example : (AcoAppeal.mk true true (Date.ofYMD 2024 12 4) (Date.ofYMD 2024 12 27)).noticeInTimeAtOffice
    Calendar.englandWales.isBusinessDay := by decide
example : ¬ (AcoAppeal.mk true true (Date.ofYMD 2024 12 4) (Date.ofYMD 2024 12 27)).noticeInTime
    Calendar.englandWales := by decide

/-- r 47.23(2): on receipt of the appeal notice the court will serve a copy on
the parties to the assessment and give them notice of the appeal hearing. -/
structure CourtStepsOnAppeal where
  noticeServedOnParties : Bool
  hearingNoticeGiven : Bool
  deriving DecidableEq, Repr

abbrev CourtStepsOnAppeal.complete (s : CourtStepsOnAppeal) : Prop :=
  s.noticeServedOnParties = true ∧ s.hearingNoticeGiven = true

/-- The kind of appeal hearing. -/
inductive AppealMode
  /-- The proceedings are heard again. -/
  | rehearing
  /-- A review of the decision below (the Part 52 default, r 52.21). -/
  | review
  deriving DecidableEq, Repr

/-- r 47.24(a): an appeal from an authorised court officer is a re-hearing;
by (b) the court may then make any order and give any directions it considers
appropriate (structural). -/
def acoAppealMode : AppealMode := .rehearing

end Part47
end CPR
