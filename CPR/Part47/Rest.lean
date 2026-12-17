import CPR.Part02.Time
import CPR.Part36.Consequences

/-!
# CPR Part 47, Sections V–VIII (rr 47.16–47.24)

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/47>
(the definitive text, up to date to 11 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-47-procedure-for-detailed-assessment>
(page "Updated: Wednesday, 6 April 2022").

This file covers rr 47.16–47.24 and type-checks on its own. The rule-status
table for the whole Part is in `Main.lean`; the rules in this file are:

| Rule | Subject | Status |
|---|---|---|
| r 47.16 | Interim costs certificate: only after a request for a hearing; order to pay; payment into court; copy to charity | formalised |
| r 47.17 | Final costs certificate: completed bill within 14 days; issue; withholding order; order to pay; copy to charity | formalised |
| r 47.18 | Legal aid assessments: request within 3 months; service on client; hearing or provisional assessment; 14 days to ask for a hearing | formalised (with a gap the rule leaves; see `LegalAidRequest.firstStep`) |
| r 47.19 | Assessment of costs payable out of another fund: 3 months; service; provisional assessment; 14 days | formalised |
| r 47.20 | Costs of the assessment: receiving party entitled; pro bono; factors; Part 36 as modified; summary assessment; interest; independent claim | formalised ((4) and (7) on the `CPR.Part36` model: (a)–(c), (e) by reading the Part 36 `Case` and r 36.17 facts; (d) the substituted r 36.14(7); (3) factors and (5) structural) |
| r 47.21 | Right of any party to appeal a decision of an authorised court officer | formalised |
| r 47.22 | Appeal lies to a costs judge or a district judge of the High Court | formalised |
| r 47.23 | Appeal notice within 21 days; court serves it and gives notice of the hearing | formalised |
| r 47.24 | Re-hearing; any order and directions | structural |

Money is in pence. This file imports `CPR.Part36.Consequences` for Part 36
as applied by r 47.20(4).

Source check (14 December 2026): rr 47.16–47.24 on
<https://www.legislation.gov.uk/uksi/1998/3132/part/47> (current to
11 December 2026) have no differences of substance from the justice.gov.uk
page. Both sites print
r 47.18(5) as "Where paragraph (3) does not apply" [QA r47-18-5] (see
`LegalAidRequest.firstStep`) and the r 47.18 heading and r 47.18(1) as
"Community Legal Services Fund" [QA r47-18-1] (see `LegalAidRequest`).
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

/-- **r 47.17(3)**: without a completed bill there is no final certificate. -/
theorem no_final_certificate_without_bill (f : FinalCertificateFacts)
    (h : f.completedBillFiled = false) : f.courtWillIssue = false := by
  simp [FinalCertificateFacts.courtWillIssue, h]

/-! ## Section VI: legal aid and other fund assessments -/

/-- r 47.18(2), r 47.19(2): the request for assessment must be filed within
3 months after the date the right to detailed assessment arose.

Modelling choice: on or before the corresponding date 3 calendar months later
(`Date.addMonths`, r 2.10). -/
def fundRequestDeadline (rightArose : Date) : Date := rightArose.addMonths 3

/-- Dated example: the right to assessment arose on 31 August 2024; November
has no 31st, so the request must be filed by 30 November 2024. -/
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
Community Legal Service Fund or by the Lord Chancellor (LASPO Part 1).

[QA r47-18-1] The r 47.18 heading and r 47.18(1) say "payable out of the
Community Legal Services Fund"; the fund established by s 5 of the Access to
Justice Act 1999 is the "Community Legal Service Fund", the name used in
r 47.8(4), r 47.19(1), the Section VI heading and the contents table. The
misspelling does not affect the model, which reads the name as the fund. -/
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

[QA r47-18-5] r 47.18(5) reads "Where paragraph (3) does not apply, the court
will, on receipt of the request for assessment provisionally assess the costs
without the attendance of the solicitor, unless it considers that a hearing
is necessary." Paragraph (3) applies whenever notice of the client's interest
has been given; paragraph (4) gives a hearing only where the solicitor
certifies that the client wishes to attend. Where notice of interest has been
given but there is no certificate, neither (4) nor (5) says what the court
does. A reference to paragraph (4) would close the gap (compare r 47.19(4)).
The words date from old r 47.17(5) and were re-made unchanged by
S.I. 2013/262; S.I. 2013/534 amended only r 47.18(1) and (3).

Modelling choice: the text is read literally, so that case gives
`notSpecified`; `firstStepIfParagraph4` gives the reading with "paragraph
(4)", and `firstStep_readings_differ` shows the two apart. Where (4) and (5)
both apply, the certificate under (4) is given priority (the court fixes a
hearing). -/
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

/-- r 47.18(4)–(5) read with "Where paragraph (4) does not apply" in (5):
without a certificate the court provisionally assesses unless it considers a
hearing necessary, whether or not notice of interest was given
[QA r47-18-5]. -/
def LegalAidRequest.firstStepIfParagraph4 (r : LegalAidRequest) : FirstStep :=
  if r.certifiedClientWishesToAttend then .hearing
  else if r.hearingNecessary then .hearing
  else .provisionalAssessment

/-- **r 47.18(5) as printed** [QA r47-18-5]: once notice of the client's
interest has been given, a request without a paragraph (4) certificate has no
stated procedure. -/
theorem LegalAidRequest.notice_without_certificate_unprovided (r : LegalAidRequest)
    (hn : r.clientInterestNotified = true) (hc : r.certifiedClientWishesToAttend = false) :
    r.firstStep = .notSpecified := by
  simp [firstStep, hn, hc]

/-- With "paragraph (4)" every request has a stated first step. -/
theorem LegalAidRequest.firstStepIfParagraph4_specified (r : LegalAidRequest) :
    r.firstStepIfParagraph4 ≠ .notSpecified := by
  unfold LegalAidRequest.firstStepIfParagraph4
  split
  · decide
  · split <;> decide

/-- The two readings of r 47.18(5) differ in the usual case [QA r47-18-5]:
notice of interest given on a request filed on 2 December 2024, no
certificate, no hearing thought necessary. Read as printed the rule is
silent; read with "paragraph (4)" the court provisionally assesses. -/
theorem LegalAidRequest.firstStep_readings_differ :
    let r : LegalAidRequest := ⟨Date.ofYMD 2024 10 1, Date.ofYMD 2024 12 2, true, true, false, false⟩
    r.firstStep = .notSpecified ∧ r.firstStepIfParagraph4 = .provisionalAssessment := by
  decide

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

/-- **r 47.19(4)**: r 47.19 states the court's first step for every request. -/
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

r 47.20(4) applies Part 36 (`CPR.Part36`) to the costs of detailed
assessment proceedings with five modifications, modelled here on the Part 36
types:

* (a) "claimant" refers to the receiving party and "defendant" to the paying
  party: `Part36.Side.claimant` stands for the receiving party and
  `Part36.Side.defendant` for the paying party;
* (b)–(c) "trial" refers to the detailed assessment hearing, which is in
  progress from its start until the bill is assessed or agreed:
  `assessmentCase`, `hearingInProgress`, `acceptanceNeedsPermission`;
* (d) r 36.14(7) is substituted (a final costs certificate for the unpaid
  sum): `mayApplyForFinalCertificate`;
* (e) "judgment being entered" is the completion of the detailed assessment,
  and a "judgment" being advantageous is the outcome of the assessment:
  `AssessmentOffer.judgmentFacts`.

By r 47.20(7) the detailed assessment proceedings are an independent claim
for r 36.17, so the r 36.17(4)(d) additional amount is computed on the
assessed costs alone.
-/

/-- r 47.20(4)(b), (c), (e): detailed assessment proceedings as a Part 36
`Case`. The "trial" is the detailed assessment hearing (starting on
`hearingStart`, if fixed); it is "in progress" from its start until the bill
of costs is assessed or agreed (`assessedOrAgreed`), and that day is also the
"judgment". -/
def assessmentCase (hearingStart assessedOrAgreed : Option Date)
    (cal : Calendar := Calendar.englandWales) : Part36.Case :=
  { cal, trialStart := hearingStart, judgment := assessedOrAgreed }

/-- r 47.20(4)(c): the detailed assessment hearing is in progress on day `t`
(r 36.3(d) read with r 47.20(4)(b)–(c)).

Modelling choice (that of `Part36.Case.trialInProgress`): dates only; the
hearing is in progress on the day it starts and not on the day the bill is
assessed or agreed. -/
abbrev hearingInProgress (started assessedOrAgreed : Option Date) (t : Date) : Prop :=
  (assessmentCase started assessedOrAgreed).trialInProgress t = true

/-- r 36.11(3) read with r 47.20(4)(b)–(c): the court's permission is needed
to accept the Part 36 offer `o` on day `t`. `x` gives the facts for
r 36.11(3)(a)–(c); by r 36.11(3)(d) permission is also needed on any day on
which the detailed assessment hearing is in progress. -/
abbrev acceptanceNeedsPermission (o : Part36.Offer) (x : Part36.AcceptanceFacts)
    (started assessedOrAgreed : Option Date) (t : Date) : Prop :=
  (assessmentCase started assessedOrAgreed).permissionNeeded o x t = true

/-- **r 36.11(3)(d) with r 47.20(4)(b)–(c)**: no Part 36 offer can be accepted
without the court's permission while the detailed assessment hearing is in
progress. -/
theorem acceptance_needs_permission_during_hearing (o : Part36.Offer) (x : Part36.AcceptanceFacts)
    (started assessedOrAgreed : Option Date) (t : Date) (h : hearingInProgress started assessedOrAgreed t) :
    acceptanceNeedsPermission o x started assessedOrAgreed t :=
  Part36.permission_needed_during_trial _ o x t h

/-- A Part 36 offer in detailed assessment proceedings to settle the bill at
`amount` pence, with the facts r 36.17 looks at. -/
structure AssessmentOffer where
  /-- r 47.20(4)(a): `.claimant` is the receiving party and `.defendant` the
  paying party. -/
  offeror : Part36.Side
  amount : Nat
  /-- The last day of the relevant period (r 36.3(g)). -/
  expiry : Date
  /-- r 36.17(7): the offer was withdrawn; or changed to be less advantageous
  and the less advantageous offer was beaten; or made less than 21 days before
  the detailed assessment hearing (r 47.20(4)(b)) without the court abridging
  the relevant period. -/
  exclusions : Part36.Exclusions := {}
  deriving DecidableEq, Repr

/-- The assessment offer read off a Part 36 offer `o` in the detailed
assessment proceedings `c` (built with `assessmentCase`): its sum, the last
day of its relevant period, and the r 36.17(7) facts (`Part36.Exclusions.ofCase`)
on the day `completed` on which the assessment is completed
(r 47.20(4)(e)). `none` if `o` is not an offer of a sum of money or its
relevant period has no known last day. -/
def AssessmentOffer.ofPart36 (c : Part36.Case) (o : Part36.Offer) (h : Part36.History)
    (completed : Date) (changedAndBeaten periodAbridged : Bool) : Option AssessmentOffer :=
  match o.sum, c.lastDay o with
  | some s, some e =>
    some { offeror := o.offeror, amount := s, expiry := e,
           exclusions := Part36.Exclusions.ofCase c o h completed changedAndBeaten periodAbridged false }
  | _, _ => none

/-- r 36.17 read with r 47.20(4)(e) and (7): the completed assessment, with
the bill assessed at `assessed` pence, as the r 36.17 facts of a judgment.
The outcome of the assessment is compared with the offer in money terms
(r 36.17(2)), and the assessed costs are the "sum awarded" on which the
r 36.17(4)(d) additional amount is computed, the assessment being an
independent claim (r 47.20(7)). `unjust` records the court's findings under
r 36.17(3)–(5); `previousAdditional` a previous order under r 36.17(4)(d).

Modelling choice: the completed assessment counts as the case being
"decided" for r 36.17(4)(d), since by r 47.20(7) the assessment is a claim of
its own and it has been completed. The assessed sum and the offer are
compared on the same basis (the input is the figure the court treats as the
outcome of the assessment). -/
def AssessmentOffer.judgmentFacts (o : AssessmentOffer) (assessed : Nat)
    (unjust : Part36.Unjust := {}) (previousAdditional : Bool := false) : Part36.JudgmentFacts :=
  { offeror := o.offeror, expiry := o.expiry, comparison := .ofMoney assessed o.amount,
    exclusions := o.exclusions, unjust, decided := true,
    previousAdditionalOrder := previousAdditional, moneyAward := some assessed }

/-- r 36.17(1), (3), (4), (7) as modified by r 47.20(4) and (7): the
consequences of the offer once the bill has been assessed at `assessed`
(`Part36.JudgmentFacts.outcome`). -/
def AssessmentOffer.consequences (o : AssessmentOffer) (assessed : Nat)
    (unjust : Part36.Unjust := {}) (previousAdditional : Bool := false) : Part36.Outcome :=
  (o.judgmentFacts assessed unjust previousAdditional).outcome

/-- **r 36.17(2)** with r 47.20(4)(e): a bill assessed at exactly the paying
party's offer has not beaten it. -/
theorem equal_not_beaten (o : AssessmentOffer) (u : Part36.Unjust) (p : Bool) :
    (o.judgmentFacts o.amount u p).comparison.failsToBeat = true :=
  Part36.equal_fails_to_beat o.amount

/-- **r 36.17(4)(d) with r 47.20(7)**: the additional amount in an assessment
never exceeds £75,000. -/
theorem additionalAmount_le_cap (o : AssessmentOffer) (assessed : Nat) (u : Part36.Unjust) (p : Bool) :
    (o.judgmentFacts assessed u p).additional ≤ 7500000 :=
  Part36.JudgmentFacts.additional_le _

/-- **r 36.17(4)(d)(i) with r 47.20(7)**: on bills assessed at up to £500,000
the additional amount is 10% of the assessed costs. -/
theorem additionalAmount_small (o : AssessmentOffer) (assessed : Nat) (h : assessed ≤ 50000000) :
    (o.judgmentFacts assessed).additional = assessed / 10 := by
  simp [AssessmentOffer.judgmentFacts, Part36.JudgmentFacts.additional, Part36.additionalBase,
    Part36.additionalAmount_low assessed h]

/-- **r 36.17(1)(a), (3)** in assessment: where the bill is assessed at no
more than the paying party's offer, and no r 36.17(7) exclusion applies, the
paying party gets its costs from expiry of the relevant period unless the
court considers that unjust. -/
theorem payingParty_offer_not_beaten (o : AssessmentOffer) (assessed : Nat)
    (hp : o.offeror = .defendant) (he : o.exclusions = {}) (h : assessed ≤ o.amount) :
    o.consequences assessed = .defendantCosts o.expiry := by
  have hb : (Part36.Comparison.ofMoney assessed o.amount).failsToBeat = true := by
    cases hc : (Part36.Comparison.ofMoney assessed o.amount).failsToBeat
    · have := (Part36.moreAdvantageous_iff _ _).1 hc
      omega
    · rfl
  exact Part36.JudgmentFacts.defendant_offer_not_beaten (o.judgmentFacts assessed) hp hb he rfl

/-- **r 36.17(7)(a)**: a withdrawn offer has no r 36.17 consequences in an
assessment. -/
theorem withdrawn_no_consequences (o : AssessmentOffer) (assessed : Nat) (u : Part36.Unjust) (p : Bool)
    (hw : o.exclusions.withdrawn = true) : o.consequences assessed u p = .notApplicable :=
  Part36.JudgmentFacts.withdrawn_no_consequences _ hw

/-- Example: the receiving party offers to accept £30,000, with the relevant
period ending on 23 September 2024, and the bill is assessed at £32,000. The
receiving party gets enhanced interest and indemnity costs from 23 September,
interest on those costs, and an additional amount of £3,200. -/
example : ({ offeror := .claimant, amount := 3000000, expiry := Date.ofYMD 2024 9 23 } :
      AssessmentOffer).consequences 3200000 =
    .claimantEnhanced
      { enhancedInterestFrom := some (Date.ofYMD 2024 9 23),
        indemnityCostsFrom := some (Date.ofYMD 2024 9 23),
        interestOnCosts := true, additional := 320000 } := by decide

/-- Example: the paying party offers £25,000 and the bill is assessed at
exactly £25,000. The receiving party has failed to beat the offer and pays the
paying party's costs from expiry of the relevant period. -/
example : ({ offeror := .defendant, amount := 2500000, expiry := Date.ofYMD 2024 9 23 } :
      AssessmentOffer).consequences 2500000 = .defendantCosts (Date.ofYMD 2024 9 23) := by decide

/-- r 36.17(4)(d) with r 47.20(7): a bill assessed at £40,000 attracts an
additional amount of £4,000; one at £2,000,000 attracts the £75,000
maximum. -/
example : (({ offeror := .claimant, amount := 3000000, expiry := Date.ofYMD 2024 9 23 } :
      AssessmentOffer).judgmentFacts 4000000).additional = 400000 := by decide
example : (({ offeror := .claimant, amount := 3000000, expiry := Date.ofYMD 2024 9 23 } :
      AssessmentOffer).judgmentFacts 200000000).additional = 7500000 := by decide

/-- A receiving party's offer to accept £30,000 in settlement of the bill,
served on Monday 2 September 2024 with a 21-day relevant period. -/
def exBillOffer : Part36.Offer :=
  { offeror := .claimant, inWriting := true, statesPart36 := true, period := some 21,
    scope := .whole, statesScope := true, statesCounterclaim := true,
    made := Date.ofYMD 2024 9 2, sum := some 3000000 }

/-- Dated example: the detailed assessment hearing starts on 9 October 2024
and is adjourned part-heard to 6 November 2024, when the bill is assessed.
The offer was made more than 21 days before the hearing, so it is a Part 36
offer (r 36.5 with r 47.20(4)(b)) and its relevant period ends on
23 September 2024. -/
example : (assessmentCase (some (Date.ofYMD 2024 10 9)) (some (Date.ofYMD 2024 11 6))).isPart36
    exBillOffer false := by decide
example : AssessmentOffer.ofPart36 (assessmentCase (some (Date.ofYMD 2024 10 9)) (some (Date.ofYMD 2024 11 6)))
    exBillOffer {} (Date.ofYMD 2024 11 6) false false =
    some { offeror := .claimant, amount := 3000000, expiry := Date.ofYMD 2024 9 23 } := by decide

/-- The same offer made on 1 October 2024, less than 21 days before the
hearing, has no r 36.17 consequences (r 36.17(7)(c) with r 47.20(4)(b)). -/
example : (AssessmentOffer.ofPart36 (assessmentCase (some (Date.ofYMD 2024 10 9)) (some (Date.ofYMD 2024 11 6)))
    { exBillOffer with made := Date.ofYMD 2024 10 1 } {} (Date.ofYMD 2024 11 6) false false).map
      (·.consequences 3200000) = some .notApplicable := by decide

/-- An acceptance on 21 October 2024, while the hearing is part-heard, needs
permission (r 36.11(3)(d) with r 47.20(4)(c)); one on 8 October does not. -/
example : acceptanceNeedsPermission exBillOffer {} (some (Date.ofYMD 2024 10 9)) (some (Date.ofYMD 2024 11 6))
    (Date.ofYMD 2024 10 21) := by decide
example : ¬ acceptanceNeedsPermission exBillOffer {} (some (Date.ofYMD 2024 10 9))
    (some (Date.ofYMD 2024 11 6)) (Date.ofYMD 2024 10 8) := by decide

/-- r 36.14(7) as substituted by r 47.20(4)(d): if the sum is not paid within
14 days of acceptance of the offer, or such other period as has been agreed,
the receiving party may apply for a final costs certificate for the unpaid
sum. The conditions are those of r 36.14(6)–(7)
(`Part36.Settlement.mayEnterJudgment`); only the remedy differs. -/
abbrev mayApplyForFinalCertificate (s : Part36.Settlement) (accepted t : Date) : Prop :=
  s.mayEnterJudgment accepted t

/-- **r 47.20(4)(d)**: if the sum is paid in time, there is no application
for a final costs certificate. -/
theorem paid_in_time (s : Part36.Settlement) (a p t : Date) (hp : s.paid = some p)
    (hle : p.num ≤ (s.paymentDue a).num) : ¬ mayApplyForFinalCertificate s a t := by
  rintro ⟨-, -, h⟩
  simp only [hp, Option.all_some, decide_eq_true_eq, Date.lt_iff] at h
  omega

/-- **r 47.20(4)(d)**: absent another agreed period, no application for a
final costs certificate can be made within 14 days of acceptance. -/
theorem no_application_within_14_days (s : Part36.Settlement) (a t : Date)
    (hp : s.agreedPeriod = none) (ho : s.order41 = none) (ht : t.num ≤ a.num + 14) :
    ¬ mayApplyForFinalCertificate s a t :=
  Part36.Settlement.no_judgment_within_14_days s a t hp ho ht

/-- Dated example: if an offer is accepted on 2 September 2024 and the sum is
not paid, the receiving party may apply on 17 September 2024 but not on
16 September. -/
example : mayApplyForFinalCertificate { wholeClaim := true } (Date.ofYMD 2024 9 2)
    (Date.ofYMD 2024 9 17) := by decide
example : ¬ mayApplyForFinalCertificate { wholeClaim := true } (Date.ofYMD 2024 9 2)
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
