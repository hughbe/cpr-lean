import CPR.Part46.Main
import CPR.Part46.Review
import CPR.Part08.Main
import CPR.Part06.Service

/-!
# Practice Direction 46: Costs special cases

Supplements CPR Part 46.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-46-costs-special-cases/practice-direction-46-costs-special-cases>,
page "Updated: Saturday, 6 April 2024", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026),
through the Part 8, 46 and 47 files; s 70 of the Solicitors Act 1974 is read
from legislation.gov.uk.

`CPR/Part46/Main.lean` and `CPR/Part46/Review.lean` already use PD 46 where a
rule cannot be applied without it: para 2.1 (as the flag
`ChildCosts.Case.pdException`), para 3.4 (`LitigantInPerson.lipHourlyRate`
and the transitional rate), paras 5.5–5.8 (`WastedCosts.Case`) and para 11.1
Tables A and B (`IPEC.StageA.max`, `IPEC.StageB.max`). This file reuses those
and models the other paragraphs.

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1–1.2   | Trustees' and personal representatives' costs: matters bearing on "properly incurred" | structural (the factors), with para 1.2 formalised |
| 2.1       | When detailed assessment of a child's or protected party's costs need not be ordered | formalised (linked to r 46.4) |
| 3.1       | Who is an expert for r 46.5(3)(c)                           | formalised |
| 3.2–3.3   | Evidence of financial loss: 24 hours before the hearing; with the notice of commencement | formalised |
| 3.4       | The r 46.5(4)(b) rate                                       | formalised in `Part46/Main.lean` (linked here) |
| 4.1       | Statement of the notional costs for a pro bono order        | formalised |
| 5.1–5.4   | Wasted costs orders: kinds, timing, own initiative, how to apply | formalised (5.2 timing structural) |
| 5.5–5.8   | Conditions and the two-stage procedure                      | formalised in `Part46/Main.lean` (linked here) |
| 5.9       | Contents of an application                                  | formalised |
| 6.1–6.2   | Solicitor and client costs: unusual costs; indemnity basis  | formalised (linked to r 46.9) |
| 6.3       | Orders requiring compliance with r 46.10                    | structural |
| 6.4–6.7   | Part 8 claim; model forms; breakdown of costs; disbursements over £250 | formalised |
| 6.8       | No default costs certificates                               | formalised |
| 6.9       | Hearing request within 3 months                             | formalised (linked to r 46.10(5)) |
| 6.10–6.11 | Contents of the request for a hearing                       | formalised |
| 6.12–6.13 | Fixing the hearing; 14 days' notice                         | formalised |
| 6.14–6.15 | Who may be heard; varying documents                         | formalised |
| 6.16–6.17 | Papers in support filed 7 to 14 days before the hearing; removal | formalised (6.17 structural) |
| 6.18–6.19 | Interim certificate; what the court does at the end         | formalised (6.19(c) linked to s 70(9) Solicitors Act 1974) |
| 7.1       | Costs on entering judgment for an admitted part before allocation to the small claims track | formalised |
| 8         | —                                                           | omitted (the page prints "Omitted") |
| 9.1–9.12  | Costs-only proceedings                                      | formalised (9.2, 9.6 structural) |
| 10.1–10.2 | Judicial review costs capping orders: financial summary; timing | formalised |
| 11.1      | IPEC scale costs, Tables A and B                            | formalised in `Part46/Review.lean` (linked here) |

Counts: 21 formalised, 0 partial, 2 structural, 1 omitted.

## Source check

* [QA pd46-para1-fund-estate] Para 1.1 speaks of "the relevant trust fund
  or estate" and para 1.1(b) of "the interests of the fund or estate", but
  para 1.1(b) continues "a benefit other than that of the estate" and
  para 1.2 says "a benefit other than that of the fund". Each omits the
  other word (`TrusteeFactors`).
* [QA pd46-para3-1-c] Para 3.1(c) names a "Fellow of the Institute of Legal
  Executives". The Rules name the body the Chartered Institute of Legal
  Executives: r 52.24(1)(c) reads "a Fellow of the Chartered Institute of
  Legal Executives or a CILEX lawyer" (`ExpertKind.cilexFellow`).
* [QA pd46-para3-self-represented] Paras 3.2, 3.3 and 3.4 speak of "a self
  represented litigant". r 46.5 and the heading of para 3 use "litigant in
  person", which r 46.5(6) extends to companies acting without a legal
  representative and to lawyers acting in person. "Self represented
  litigant" is not defined (`lossEvidenceInTime`).
* [QA pd46-para3-3] Para 3.3 refers to a self represented litigant who
  "commences detailed assessment proceedings under rule 47.5". r 47.5 says
  to which costs Section II of Part 47 applies; detailed assessment
  proceedings are commenced under r 47.6 (`lossEvidenceWithNotice`).
* [QA pd46-para6-19-c] Para 6.19(c) says the court awards the costs of the
  detailed assessment hearing "in accordance with Section 70(8) of the
  Solicitors Act 1974". s 70(8) lets the costs officer proceed in a party's
  absence; the rule on who pays the costs of the assessment (the one-fifth
  rule) is s 70(9) (`costsOfHearing`).
* [QA pd46-para7] Para 7 is headed "Costs on the small claims and fast
  tracks: rule 46.11", and the contents table repeats the reference. r 46.11
  was omitted from 1 October 2023 by S.I. 2023/572 r 16(3); para 7.1(1) and
  (2) are marked "Omitted" but para 7.1(3) remains, supplementing no rule
  (`AdmittedPartCosts`).
* [QA pd46-para9-3] Para 9.3 draws attention "to rule 8.2 (in particular to
  paragraph (b)(ii))". Since 1 October 2025 (S.I. 2025/893 r 5) r 8.2 is
  divided into paragraphs (1) and (2); the provision meant is r 8.2(1)(b)(ii)
  (`costsOnlyFormComplete`).
* [QA pd46-para9-3-r46-14] Para 9.3 also draws attention "to rule
  46.14(3)" before listing what the claim form must contain. r 46.14(3)
  says that proceedings are commenced by issuing a claim form in accordance
  with Part 8. The rule on what the claim form must contain is r 46.14(4)
  ("The claim form must contain or be accompanied by the agreement or
  confirmation") (`costsOnlyFormComplete`).
* [QA pd46-para9-6] Para 9.6 says the court may make "an order dismissing a
  claim under paragraph 9.10 below". Para 9.10 provides for a witness
  statement, directions and continuation as a Part 7 claim; it says nothing
  about dismissal (`para9_10_no_dismissal`).
* [QA pd46-this-rule] Paras 9.6, 9.9 and 9.11 refer to a claim issued, or an
  order made, "under this rule", although they are paragraphs of a practice
  direction. The rule meant is r 46.14 (`rule8_9Applies`).
* [QA pd46-para11-1] Table B in para 11.1 ends "£3,000”." with a closing
  quotation mark that has no opening mark (`tableB_last_cell`).

The [QA pd46-para3-4] point on the £24 rate is recorded in
`CPR/Part46/Main.lean`.
-/

namespace CPR
namespace PD46

open Date Part02 Calendar Part46

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Minutes from the epoch, for comparing instants. -/
def minutesOf (i : Part06.Instant) : Nat := i.date.num * 1440 + i.minute

/-! ## Paras 1.1–1.2: trustees and personal representatives -/

/-- Para 1.1: the matters bearing on whether a trustee's costs were properly
incurred. The test is all the circumstances, so these are factors.

[QA pd46-para1-fund-estate] Para 1.1(b) ends "a benefit other than that of
the estate" and para 1.2 says "a benefit other than that of the fund"; the
fields below read both as the fund or estate. -/
structure TrusteeFactors where
  /-- (a) directions obtained from the court before bringing or defending. -/
  obtainedDirections : Bool
  /-- (b) acted in the interests of the fund or estate. -/
  actedForFund : Bool
  /-- (b) acted in substance for some other benefit, including the
  trustee's own. -/
  actedForOtherBenefit : Bool
  /-- (c) acted unreasonably in bringing, defending or conducting the
  proceedings. -/
  actedUnreasonably : Bool
  deriving DecidableEq, Repr

/-- Para 1.2: the reasons put forward for finding that the trustee acted for
another benefit. -/
inductive OtherBenefitReason
  /-- The trustee defended a claim for relief against the trustee
  personally. -/
  | defendedPersonalClaim
  /-- Any other reason. -/
  | other
  deriving DecidableEq, Repr

/-- Para 1.2: a finding of "other benefit" may not rest only on the trustee
having defended a personal claim. -/
def otherBenefitShown (reasons : List OtherBenefitReason) : Bool :=
  reasons.any (· == .other)

theorem personal_defence_alone (n : Nat) :
    otherBenefitShown (List.replicate n .defendedPersonalClaim) = false := by
  induction n with
  | zero => rfl
  | succ k ih => simp_all [otherBenefitShown, List.replicate_succ]

/-! ## Para 2.1: children and protected parties -/

/-- Para 2.1: the circumstances in which the court need not order detailed
assessment under r 46.4(2). -/
inductive ChildException
  /-- (a) no need to do so to protect the party's interests. -/
  | noNeed
  /-- (b) another party agreed to pay a specified sum and the
  representative waived further costs. -/
  | agreedSumWaiver
  /-- (c) summary assessment of the costs payable to the party, and waiver. -/
  | summaryAssessmentWaiver
  /-- (d) an insurer or other person able to pay is liable for the costs. -/
  | insurerLiable
  /-- (e) a direction for summary assessment under r 46.4(5). -/
  | summaryDirection
  deriving DecidableEq, Repr

/-- Para 2.1(a)–(d) are the circumstances `ChildCosts.Case.pdException`
records; (e) is r 46.4(5), which that file models as `summaryRoute`. -/
def ChildException.isPdFlag : ChildException → Bool
  | .summaryDirection => false
  | _ => true

/-- Build the r 46.4 case flag from the para 2.1 circumstances that hold. -/
def withExceptions (c : ChildCosts.Case) (es : List ChildException) : ChildCosts.Case :=
  { c with pdException := es.any ChildException.isPdFlag }

/-- Any of para 2.1(a)–(d) frees the court from ordering detailed
assessment. -/
theorem exception_frees (c : ChildCosts.Case) (e : ChildException) (es : List ChildException)
    (he : e.isPdFlag = true) (hm : e ∈ es) :
    (withExceptions c es).mustOrderDetailed = false := by
  have : es.any ChildException.isPdFlag = true := List.any_eq_true.mpr ⟨e, hm, he⟩
  simp [withExceptions, ChildCosts.Case.mustOrderDetailed, this]

/-! ## Para 3: litigants in person -/

/-- Para 3.1: the persons who qualify as experts for r 46.5(3)(c). -/
inductive ExpertKind
  | barrister
  | solicitor
  /-- (c) "Fellow of the Institute of Legal Executives".
  [QA pd46-para3-1-c] The body is now the Chartered Institute of Legal
  Executives. -/
  | cilexFellow
  /-- (d) Fellow of the Association of Costs Lawyers. -/
  | costsLawyerFellow
  /-- (e) law costs draftsman, member of the Academy of Experts. -/
  | draftsmanAcademy
  /-- (f) law costs draftsman, member of the Expert Witness Institute. -/
  | draftsmanEWI
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

def ExpertKind.qualifies : ExpertKind → Bool
  | .other => false
  | _ => true

/-- r 46.5(3)(c) with para 3.1: the cost of expert assistance counts only if
the expert qualifies. -/
def expertAssistanceAllowed (k : ExpertKind) (cost : Nat) : Nat :=
  if k.qualifies then cost else 0

/-- Para 3.2: written evidence of financial loss served on a party at `served`
for a hearing at `hearing` is in time if served at least 24 hours before.

[QA pd46-para3-self-represented] Para 3.2 says "a self represented
litigant"; r 46.5 says "litigant in person". -/
abbrev lossEvidenceInTime (served hearing : Part06.Instant) : Prop :=
  minutesOf served + 1440 ≤ minutesOf hearing

/-- Para 3.3: a self represented litigant who commences detailed assessment
should serve the evidence with the notice of commencement.

[QA pd46-para3-3] Para 3.3 says "under rule 47.5"; commencement is under
r 47.6. -/
def lossEvidenceWithNotice (servedWithNotice : Bool) : Bool := servedWithNotice

/-- Evidence served at 10am on Tuesday 2 March 2027 is in time for a hearing
at 10am on Wednesday 3 March, but not for one at 9.59am. -/
example : lossEvidenceInTime (.at (ymd 2027 3 2) 10 0) (.at (ymd 2027 3 3) 10 0) := by decide
example : ¬ lossEvidenceInTime (.at (ymd 2027 3 2) 10 0) (.at (ymd 2027 3 3) 9 59) := by decide

/-- Para 3.4: the rate is £24 an hour (2400 pence), the figure
`Part46.LitigantInPerson.lipHourlyRate` uses. -/
theorem para3_4_rate : LitigantInPerson.lipHourlyRate = 2400 := rfl

/-! ## Para 4.1: pro bono orders -/

/-- Para 4.1: on an application under s 194(3) of the Legal Services Act 2007
the pro bono party must prepare, file and serve a written statement of the
sum equivalent to the costs it would have claimed. -/
structure ProBonoStatement where
  prepared : Bool
  filed : Bool
  served : Bool
  /-- The notional costs stated (pence). -/
  notional : Nat
  deriving DecidableEq, Repr

def ProBonoStatement.complies (s : ProBonoStatement) : Bool := s.prepared && s.filed && s.served

/-- r 46.7(3) with para 4.1: the order cannot exceed the stated notional
costs where Part 45 does not apply. -/
theorem probono_le_statement (o : ProBono.Order) (s : ProBonoStatement)
    (hp : o.part45Applies = false) (hs : o.notionalCosts = s.notional) (h : o.valid) :
    o.sum ≤ s.notional := by
  have := h.2; simp [ProBono.Order.ceiling, hp, hs] at this; exact this

/-! ## Paras 5.1–5.9: wasted costs -/

/-- Para 5.1: the two kinds of wasted costs order. -/
inductive WastedKind
  /-- (a) the representative pays a sum, specified or to be assessed. -/
  | pay (amount : WastedCosts.Amount)
  /-- (b) costs for a specified sum or items of work are disallowed. -/
  | disallow
  deriving DecidableEq, Repr

/-- Para 5.2: the latest stage at which an order can be made. -/
inductive Stage
  | beforeTrial
  | afterTrial
  | detailedAssessment
  | afterDetailedAssessment
  deriving DecidableEq, Repr

/-- Para 5.2: orders can be made at any stage up to and including the
detailed assessment proceedings. -/
def Stage.available : Stage → Bool
  | .afterDetailedAssessment => false
  | _ => true

/-- Paras 5.3–5.4: how the question comes before the court. -/
inductive Initiation
  /-- 5.3: the court's own initiative. -/
  | ownInitiative
  /-- 5.4(a): a Part 23 application notice. -/
  | applicationNotice
  /-- 5.4(b): an oral application at a hearing. -/
  | oralApplication
  deriving DecidableEq, Repr

/-- Para 5.9: an application under Part 23 identifies what the representative
is alleged to have done or failed to do, and the costs sought. -/
structure WastedApplication where
  identifiesConduct : Bool
  identifiesCosts : Bool
  deriving DecidableEq, Repr

def WastedApplication.complete (a : WastedApplication) : Bool :=
  a.identifiesConduct && a.identifiesCosts

/-- Para 5.9 applies only to a Part 23 application notice. -/
def para5_9Applies : Initiation → Bool
  | .applicationNotice => true
  | _ => false

/-- Paras 5.5 and 5.7 together: an order at the second stage needs the three
conditions and the opportunity to be heard. The first stage needs material
that, if unanswered, would be likely to lead to an order, and proceedings
that are justified despite the likely costs (para 5.7(a)). Both stages are
modelled in `Part46.WastedCosts`. -/
theorem order_needs_conditions (c : WastedCosts.Case) (h : c.mayMakeOrder) :
    c.improperUnreasonableOrNegligent = true ∧ c.causation = true ∧ c.just = true := h.2

/-! ## Paras 6.1–6.19: solicitor and client assessment -/

/-- Para 6.1 restates r 46.9(3)(c): unusual costs not explained to the client
beforehand are presumed unreasonably incurred, whatever the client approved. -/
theorem para6_1 (i : SolicitorClient.Item) (hu : i.unusual = true) (hw : i.warned = false) :
    i.incurred = .unreasonable := SolicitorClient.unusual_unwarned i hu hw

/-- Para 6.2: the indemnity basis. -/
theorem para6_2 : SolicitorClient.basis = .indemnity := rfl

/-- Para 6.4: the Part 8 claim for an order under Part III of the Solicitors
Act 1974. -/
structure SolicitorsActClaim where
  part8 : Bool
  /-- The bill or bills (or copies if the original is not available). -/
  billsOrCopies : Bool
  /-- The claim concerns a conditional fee agreement. -/
  concernsCFA : Bool
  /-- A copy of that agreement. -/
  cfaCopy : Bool
  deriving DecidableEq, Repr

def SolicitorsActClaim.complete (c : SolicitorsActClaim) : Bool :=
  c.part8 && c.billsOrCopies && (!c.concernsCFA || c.cfaCopy)

/-- Para 6.6: the breakdown of costs under r 46.10. -/
structure Breakdown where
  /-- (a) details of the work done under each bill. -/
  workDetails : Bool
  /-- The application is under s 70 of the 1974 Act. -/
  section70 : Bool
  /-- (b) a cash account. -/
  cashAccount : Bool
  /-- Para 6.7(a): copies of counsel's and experts' fee notes. -/
  feeNotes : Bool
  deriving DecidableEq, Repr

def Breakdown.complete (b : Breakdown) : Bool :=
  b.workDetails && (!b.section70 || b.cashAccount) && b.feeNotes

/-- Para 6.7(b): written evidence is needed for any other disbursement over
£250 (pence). -/
def needsWrittenEvidence (disbursement : Nat) : Bool := decide (25000 < disbursement)

example : needsWrittenEvidence 25000 = false := by decide
example : needsWrittenEvidence 25001 = true := by decide

/-- Para 6.8: default costs certificates (r 47.11) are not available where
r 46.10 applies. -/
def defaultCertificateAvailable (rule46_10Applies : Bool) : Bool := !rule46_10Applies

/-- Para 6.9: the request for a hearing is within 3 months after the order. -/
abbrev requestWithin3Months (order request : Date) : Prop := request ≤ order.addMonths 3

/-- Para 6.9 repeats the r 46.10(5) limit: a request in time under the rule
is in time under the practice direction. -/
theorem para6_9_from_rule (s : AssessmentProcedure.Steps) (h : s.requestInTime) :
    requestWithin3Months s.order s.hearingRequested := h.2

/-- Paras 6.10–6.11: the request for a hearing date. -/
structure HearingRequest where
  /-- Para 6.10: in Form N258C. -/
  formN258C : Bool
  /-- (a) the order sending the bills for assessment. -/
  order : Bool
  /-- (b) the bills. -/
  bills : Bool
  /-- (c) the breakdown and any invoices or accounts served with it. -/
  breakdown : Bool
  /-- (d) the points of dispute. -/
  pointsOfDispute : Bool
  /-- (e) any replies served (`none` if none were served). -/
  replies : Option Bool
  /-- (f) a signed statement of the names and addresses for service of all
  parties. -/
  partiesStatement : Bool
  /-- Para 6.11: the estimated length of hearing. -/
  estimatedLength : Bool
  deriving DecidableEq, Repr

def HearingRequest.complete (r : HearingRequest) : Bool :=
  r.formN258C && r.order && r.bills && r.breakdown && r.pointsOfDispute
    && r.replies.getD true && r.partiesStatement && r.estimatedLength

/-- Para 6.13: notice of the hearing given on `notice` is enough for a hearing
on `hearing` if it is at least 14 days' notice. -/
abbrev noticeSufficient (cal : Calendar) (notice hearing : Date) : Prop :=
  atLeastDaysAfter cal 14 notice hearing

theorem noticeSufficient_iff (cal : Calendar) (n h : Date) :
    noticeSufficient cal n h ↔ n.num + 15 ≤ h.num :=
  atLeastDaysAfter_long cal (by decide) _ _

/-- Para 6.14: who may be heard without permission. -/
inductive Speaker
  | billSolicitor
  | partyWithPointsOfDispute
  | other
  deriving DecidableEq, Repr

def mayBeHeard (s : Speaker) (permission : Bool) : Bool :=
  permission || s != .other

/-- Para 6.14: an item may be raised without permission only if it is in the
points of dispute. -/
def mayRaiseItem (inPointsOfDispute permission : Bool) : Bool := inPointsOfDispute || permission

/-- Para 6.15: a variation of a breakdown, points of dispute or reply needs
no permission, but the amended document must be filed and served on all
other relevant parties. -/
def variationEffective (filed served disallowed : Bool) : Bool := filed && served && !disallowed

/-- Para 6.16: the solicitor files the papers in support not less than 7 days
and not more than 14 days before the hearing, unless the court directs
otherwise.

Modelling choice: both periods are counted in clear days (r 2.8(3)), as
"not less than 7 days before" is under r 2.8. "Not more than 14 days
before" is read as at most 14 clear days between filing and hearing. -/
abbrev papersInTime (cal : Calendar) (filed hearing : Date) : Prop :=
  atLeastDaysBefore cal 7 hearing filed ∧ clearDays cal 14 filed hearing ≤ 14

theorem papersInTime_iff (cal : Calendar) (f h : Date) :
    papersInTime cal f h ↔ f.num + 8 ≤ h.num ∧ h.num ≤ f.num + 15 := by
  simp only [papersInTime, atLeastDaysBefore_long cal (by decide : 5 < 7),
    clearDays_long cal (by decide : 5 < 14)]
  omega

/-- For a hearing on Wednesday 17 March 2027 the papers may be filed from
Tuesday 2 March to Tuesday 9 March. -/
example : papersInTime ew (ymd 2027 3 2) (ymd 2027 3 17) := by decide
example : papersInTime ew (ymd 2027 3 9) (ymd 2027 3 17) := by decide
example : ¬ papersInTime ew (ymd 2027 3 1) (ymd 2027 3 17) := by decide
example : ¬ papersInTime ew (ymd 2027 3 10) (ymd 2027 3 17) := by decide

/-- Para 6.18: the court may issue an interim certificate where it appears
that the solicitor will in any event be liable to pay money to the client. -/
def mayIssueInterimCertificate (solicitorWillOwe : Bool) : Bool := solicitorWillOwe

/-- Para 6.19(c): the costs of the detailed assessment hearing.

[QA pd46-para6-19-c] Para 6.19(c) cites s 70(8) of the Solicitors Act 1974;
the costs rule is s 70(9), which `Part46.SolicitorClient.Outcome.payer`
models. -/
def costsOfHearing (o : SolicitorClient.Outcome) : Option SolicitorClient.Payer := o.payer

/-- Para 6.19: what the court does after the hearing. -/
structure Conclusion where
  /-- (a) completes the court copy of the bill. -/
  billCompleted : Bool
  /-- (b) determines the result of the cash account. -/
  cashAccountDetermined : Bool
  /-- (c) awards the costs of the hearing. -/
  costsAwarded : Bool
  /-- (d) issues a final costs certificate. -/
  finalCertificate : Bool
  deriving DecidableEq, Repr

def Conclusion.complete (c : Conclusion) : Bool :=
  c.billCompleted && c.cashAccountDetermined && c.costsAwarded && c.finalCertificate

/-- A bill of £12,000 reduced to £9,000 is reduced by more than one fifth, so
the solicitor pays the costs of the hearing. -/
example : costsOfHearing ⟨1200000, 900000, false, none⟩ = some .solicitor := by decide

/-! ## Para 7.1(3): admitted part of a claim over the small claims limit -/

/-- Para 7.1(3): a claim issued for more than the normal financial scope of
the small claims track, allocated there only because an admission of part
reduced the amount in dispute.

[QA pd46-para7] The paragraph is headed as supplementing r 46.11, which was
omitted on 1 October 2023. -/
structure AdmittedPartCosts where
  issuedAboveSmallClaimsLimit : Bool
  allocatedToSmallClaimsOnlyByAdmission : Bool
  /-- Judgment is entered for the admitted part before allocation of the
  balance. -/
  judgmentBeforeAllocationOfBalance : Bool
  deriving DecidableEq, Repr

/-- Para 7.1(3): the court may allow costs of the proceedings down to the date
of judgment on the admitted part. -/
def AdmittedPartCosts.mayAllow (a : AdmittedPartCosts) : Bool :=
  a.issuedAboveSmallClaimsLimit && a.allocatedToSmallClaimsOnlyByAdmission
    && a.judgmentBeforeAllocationOfBalance

/-! ## Paras 9.1–9.12: costs-only proceedings -/

/-- Para 9.1: a claim under r 46.14 should be issued in the High Court only if
proceedings about the underlying dispute would have been started there. -/
def highCourtAppropriate (underlyingWouldBeHighCourt : Bool) : Bool := underlyingWouldBeHighCourt

/-- Para 9.3: what the costs-only claim form contains, besides the r 8.2
matters. -/
structure CostsOnlyContents where
  /-- (a) the claim or dispute to which the agreement relates. -/
  dispute : Bool
  /-- (b) the date and terms of the agreement relied on. -/
  agreement : Bool
  /-- (c) a draft of the order sought. -/
  draftOrder : Bool
  /-- (d) the amount of costs claimed. -/
  amount : Bool
  deriving DecidableEq, Repr

/-- Para 9.3 with r 8.2(1) and r 46.14(3)–(4). `agreementWithForm` records
that the claim form contains or is accompanied by the agreement or
confirmation (r 46.14(4)).

Modelling choice: para 9.3 draws attention "in particular" to r 8.2(1)(b)(ii),
and para 9.3(c) requires a draft of the order sought. The claim form is
therefore required to state the remedy sought and its legal basis, and a
statement of a question under r 8.2(1)(b)(i) does not take its place.

[QA pd46-para9-3] Para 9.3 points to "rule 8.2 (in particular to paragraph
(b)(ii))", now r 8.2(1)(b)(ii): the remedy sought and its legal basis
(`Part08.ClaimFormContents.statesRemedyAndLegalBasis`).

[QA pd46-para9-3-r46-14] Para 9.3 cites r 46.14(3), which provides for a
Part 8 claim form; the contents requirement is r 46.14(4). -/
abbrev costsOnlyFormComplete (r : Part08.ClaimFormContents) (c : CostsOnlyContents)
    (agreementWithForm : Bool) : Prop :=
  r.complete ∧ r.statesRemedyAndLegalBasis = true ∧ agreementWithForm = true ∧
    c.dispute = true ∧ c.agreement = true ∧ c.draftOrder = true ∧ c.amount = true

/-- Para 9.4: the basis on which costs are treated as claimed. -/
def basisClaimed (courtOrdersOtherwise : Option Part44.Basis) (part45Applies : Bool) :
    Option Part44.Basis :=
  match courtOrdersOtherwise with
  | some b => some b
  | none => if part45Applies then none else some .standard

/-- Para 9.7: after the time for acknowledging service, the claimant may ask in
writing for an order in the terms of the claim, unless the defendant has
acknowledged service stating an intention to contest or to seek a different
order. -/
def mayRequestOrder (aosTimeExpired contestingAoS : Bool) : Bool :=
  aosTimeExpired && !contestingAoS

/-- Para 9.10: whether the claim is opposed. A defendant who disputes the
amount of costs claimed does not by that alone oppose the claim. -/
def opposed (contestsClaimOrSeeksOtherOrder _disputesAmount : Bool) : Bool :=
  contestsClaimOrSeeksOtherOrder

example : opposed false true = false := rfl

/-- What the court does where the defendant opposes, under para 9.10. -/
inductive Para9_10Outcome
  | directions
  | continueAsPart7
  deriving DecidableEq, Repr

/-- Para 9.6: the orders it says the court may make. -/
inductive Para9_6Order
  /-- By consent under para 9.8. -/
  | consent
  /-- "dismissing a claim under paragraph 9.10". -/
  | dismissal
  deriving DecidableEq, Repr

/-- The paragraph under which para 9.6 says each order is made. -/
def Para9_6Order.para : Para9_6Order → String
  | .consent => "9.8"
  | .dismissal => "9.10"

/-- [QA pd46-para9-6] Para 9.10 provides only directions or continuation as a
Part 7 claim; no outcome under it dismisses the claim. -/
def Para9_10Outcome.dismisses : Para9_10Outcome → Bool
  | _ => false

theorem para9_10_no_dismissal (o : Para9_10Outcome) : o.dismisses = false := by
  cases o <;> rfl

/-- Para 9.9: the default kind of assessment. -/
inductive Assessment
  | detailed
  | summary
  deriving DecidableEq, Repr

/-- Para 9.9: detailed assessment as the general rule; summary assessment
where the order follows a hearing and the court can assess. -/
def generalAssessment (afterHearing canAssess : Bool) : Assessment :=
  if afterHearing && canAssess then .summary else .detailed

/-- Para 9.11: no allocation is needed and r 8.9 does not apply.

[QA pd46-this-rule] Para 9.11 says "A claim issued under this rule" and
"claims issued under this rule"; the rule meant is r 46.14. -/
def rule8_9Applies : Bool := false

/-- Para 9.12: the r 46.14 procedure must be used where the sole issue is the
amount of costs; otherwise a Part 7 or Part 8 claim on the agreement is
open. -/
def mustUseCostsOnly (soleIssueIsAmount : Bool) : Bool := soleIssueIsAmount

/-! ## Para 10: judicial review costs capping orders -/

/-- Para 10.1: the summary of financial resources under r 46.17(1)(b)(ii). -/
structure FinancialSummary where
  /-- (a) significant assets, liabilities, income and expenditure. -/
  assetsLiabilitiesIncome : Bool
  /-- (b)(i) aggregate financial support provided. -/
  supportProvided : Bool
  /-- (b)(ii) aggregate financial support likely to be provided. -/
  supportLikely : Bool
  deriving DecidableEq, Repr

def FinancialSummary.complete (f : FinancialSummary) (courtDirectsOtherwise : Bool) : Bool :=
  courtDirectsOtherwise || (f.assetsLiabilitiesIncome && f.supportProvided && f.supportLikely)

/-- r 46.17(1)(b)(ii) with para 10.1: the evidence includes a summary only if
the summary is complete. -/
def withSummary (a : CostsCapping.Application) (f : FinancialSummary) (dir : Bool) :
    CostsCapping.Application :=
  { a with financialSummary := a.financialSummary && f.complete dir }

/-- An application whose summary omits the financial support received is not
properly made. -/
theorem incomplete_summary_invalid (a : CostsCapping.Application) (f : FinancialSummary)
    (h : f.supportProvided = false) : (withSummary a f false).valid = false := by
  simp [withSummary, FinancialSummary.complete, h, CostsCapping.Application.valid,
    CostsCapping.Application.evidenceComplete]

/-- Para 10.2: where the application is normally made. -/
inductive JRApplicationTiming
  | inOrWithClaimForm
  | later
  deriving DecidableEq, Repr

/-! ## Para 11.1: IPEC scale costs -/

/-- Para 11.1: the stage maxima are those in `Part46.IPEC`. The largest in
Table A is for trial and judgment (£20,000). -/
theorem tableA_trial_largest (s : IPEC.StageA) :
    s.max ≤ IPEC.StageA.max .trialAndJudgment := by
  cases s <;> decide

/-- [QA pd46-para11-1] The last cell of Table B, printed "£3,000”.". -/
theorem tableB_last_cell : IPEC.StageB.max .paperDetermination = 3000 := rfl

/-! ## Weekdays named above -/

example : (ymd 2027 3 2).weekday = .tuesday ∧ (ymd 2027 3 3).weekday = .wednesday ∧
    (ymd 2027 3 17).weekday = .wednesday ∧ (ymd 2027 3 9).weekday = .tuesday := by decide

end PD46
end CPR
