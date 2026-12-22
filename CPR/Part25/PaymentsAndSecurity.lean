import CPR.Part10.Acknowledgment
import CPR.Part03.Main

/-!
# CPR Part 25, Sections V–VI: interim payments and security for costs

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/25>
(the definitive text, up to date to 12 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part25>
(page "Updated: Friday, 8 December 2023"). The rule-status table for the
whole of Part 25 is in `CPR/Part25/Main.lean`; this file covers
rr 25.20–25.29 and type-checks on its own (it does not import `Main`).

Sums of money are in whole pounds.

Two points about the current text, which differs from older versions:

* r 25.23 lists conditions (a), (b), (c), (e) and (f); there is no (d)
  [QA r25-23]. All five are modelled, under their printed letters
  (`Conditions`).
* r 25.27(b)(i) reads "the claimant is resident out of the
  jurisdiction". The earlier carve-out for claimants resident in a State
  bound by the 2005 Hague Convention (formerly r 25.13(2)(a)(ii)) does not
  appear in the current text and is not modelled.

Source check: both points are as stated in the legislation.gov.uk text
(<https://www.legislation.gov.uk/uksi/1998/3132/part/25>; Part 25 as
substituted by S.I. 2025/106, in force 6 April 2025; current to 12 December
2026). See the `## Source check` section of `CPR/Part25/Main.lean`.
-/

namespace CPR
namespace Part25

open Date Part02 Part07

/-! ## Section V: interim payments

### r 25.20(1)–(2): the reasonable-proportion bound -/

/-- The court's assessment of the likely final judgment (pounds), with the
deductions required by r 25.20(2). -/
structure LikelyJudgment where
  /-- The likely award on full liability, before the r 25.20(2) deductions. -/
  fullValue : Nat
  /-- r 25.20(2): contributory negligence, as a percentage reduction. -/
  contributoryNegligencePct : Nat
  /-- r 25.20(2): any relevant set-off or counterclaim. -/
  setOffOrCounterclaim : Nat
  deriving DecidableEq, Repr

namespace LikelyJudgment

/-- The likely amount of the final judgment after taking contributory
negligence and set-off/counterclaim into account (r 25.20(2)).

Modelling choice: the contributory-negligence reduction is applied first and
the set-off or counterclaim is then deducted, floored at zero; amounts are
rounded down to whole pounds. -/
def net (j : LikelyJudgment) : Nat :=
  j.fullValue * (100 - min j.contributoryNegligencePct 100) / 100 - j.setOffOrCounterclaim

theorem net_le_fullValue (j : LikelyJudgment) : j.net ≤ j.fullValue := by
  unfold net
  have h1 : j.fullValue * (100 - min j.contributoryNegligencePct 100) ≤ j.fullValue * 100 :=
    Nat.mul_le_mul_left _ (by omega)
  have h2 : j.fullValue * (100 - min j.contributoryNegligencePct 100) / 100 ≤ j.fullValue :=
    Nat.div_le_of_le_mul (by rw [Nat.mul_comm 100]; exact h1)
  omega

/-- A claimant found wholly to blame has no likely judgment. -/
theorem net_zero_of_full_blame (j : LikelyJudgment) (h : 100 ≤ j.contributoryNegligencePct) :
    j.net = 0 := by
  have : min j.contributoryNegligencePct 100 = 100 := Nat.min_eq_right h
  simp [net, this]

/-- A set-off or counterclaim at least as large as the claim leaves nothing. -/
theorem net_zero_of_setOff (j : LikelyJudgment) (h : j.fullValue ≤ j.setOffOrCounterclaim) :
    j.net = 0 := by
  have := net_le_fullValue { j with setOffOrCounterclaim := 0 }
  simp only [net, Nat.sub_zero] at this
  simp only [net]; omega

end LikelyJudgment

/-- r 25.20(1): the most the court may order, given the proportion (as a
percentage, capped at 100) of the likely final judgment that it regards as
reasonable. What proportion is reasonable is the court's judgment; the rule
fixes only that the payment is a proportion, so never more than the whole. -/
def maxInterimPayment (j : LikelyJudgment) (reasonablePct : Nat) : Nat :=
  j.net * min reasonablePct 100 / 100

/-- r 25.20(1): the amount is within the reasonable-proportion bound. -/
abbrev withinProportion (amount : Nat) (j : LikelyJudgment) (reasonablePct : Nat) : Prop :=
  amount ≤ maxInterimPayment j reasonablePct

theorem maxInterimPayment_le_net (j : LikelyJudgment) (p : Nat) :
    maxInterimPayment j p ≤ j.net := by
  unfold maxInterimPayment
  apply Nat.div_le_of_le_mul
  rw [Nat.mul_comm 100]
  exact Nat.mul_le_mul_left _ (by omega)

/-- r 25.20(1)–(2): an interim payment can never exceed the likely final
judgment (after contributory negligence and set-off), whatever proportion
the court thinks reasonable. -/
theorem interim_payment_le_likely_judgment (amount : Nat) (j : LikelyJudgment) (p : Nat)
    (h : withinProportion amount j p) : amount ≤ j.net :=
  Nat.le_trans h (maxInterimPayment_le_net j p)

/-- Nor can an interim payment exceed the full-liability value of the
claim. -/
theorem interim_payment_le_full_value (amount : Nat) (j : LikelyJudgment) (p : Nat)
    (h : withinProportion amount j p) : amount ≤ j.fullValue :=
  Nat.le_trans (interim_payment_le_likely_judgment amount j p h) j.net_le_fullValue

/-- Where the claimant is likely to be held wholly to blame, no (non-zero)
interim payment can be ordered. -/
theorem no_interim_payment_if_wholly_to_blame (amount : Nat) (j : LikelyJudgment) (p : Nat)
    (hc : 100 ≤ j.contributoryNegligencePct) (h : withinProportion amount j p) :
    amount = 0 := by
  have := interim_payment_le_likely_judgment amount j p h
  rw [j.net_zero_of_full_blame hc] at this
  omega

/-- A larger reasonable proportion never lowers the maximum. -/
theorem maxInterimPayment_mono (j : LikelyJudgment) {p q : Nat} (h : p ≤ q) :
    maxInterimPayment j p ≤ maxInterimPayment j q := by
  unfold maxInterimPayment
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  omega

/-! ### r 25.20(3)–(8): instalments, accounts, children, adjustment -/

/-- r 25.20(3): an order for payment by instalments. -/
structure InstalmentOrder where
  /-- (a) the total amount. -/
  total : Nat
  /-- (b)–(c) each instalment: the date it is due and its amount. -/
  instalments : List (Date × Nat)
  /-- (d) the order states to whom payment is to be made. -/
  statesPayee : Bool
  deriving DecidableEq, Repr

/-- r 25.20(3): the order sets out everything required, and the instalments
add up to the total.

Modelling choice: the instalments are required to sum to the total (the rule
only lists what the order must set out; consistency is implicit). -/
abbrev InstalmentOrder.wellFormed (o : InstalmentOrder) : Prop :=
  o.instalments ≠ [] ∧ (o.instalments.map Prod.snd).sum = o.total ∧ o.statesPayee = true

/-- r 25.20(4): where an account has been ordered and on the evidence is
bound to result in a payment to the applicant, the court must first order
payment of the amount shown by the account to be due. -/
def mustFirstOrderAccountSum (accountOrdered boundToResultInPayment : Bool) : Bool :=
  accountOrdered && boundToResultInPayment

/-- r 25.20(5): a voluntary interim payment on a claim by a child or
protected party (r 21.1(2)) needs the court's permission. -/
abbrev voluntaryPaymentPermitted (childOrProtectedParty permission : Bool) : Prop :=
  childOrProtectedParty = true → permission = true

/-- r 25.20(6)(c), (7): an order that one defendant reimburse another who
has made an interim payment. -/
structure Reimbursement where
  /-- (7)(a) the defendant to be reimbursed has claimed against the other for
  a contribution, indemnity or other remedy. -/
  claimedAgainstOther : Bool
  /-- (7)(b) the claim has been discontinued or disposed of. -/
  claimDisposed : Bool
  /-- (7)(b) the court could make an interim payment order under Section V. -/
  couldMakeInterimOrder : Bool
  deriving DecidableEq, Repr

/-- r 25.20(7). -/
abbrev Reimbursement.mayOrder (r : Reimbursement) : Prop :=
  r.claimedAgainstOther = true ∧ (r.claimDisposed = false → r.couldMakeInterimOrder = true)

/-- A defendant who has made no claim over against the other defendant
cannot be reimbursed under r 25.20(6)(c). -/
theorem no_reimbursement_without_claim_over (r : Reimbursement)
    (h : r.claimedAgainstOther = false) : ¬ r.mayOrder := by
  rintro ⟨h', -⟩; rw [h] at h'; cases h'

/-- r 25.20(8): the amount overpaid by a defendant whose interim payment
exceeded their total liability under the final judgment. -/
def overpaid (paid liability : Nat) : Nat := paid - liability

/-- r 25.20(8): the power to award interest exists only on an overpayment. -/
abbrev mayAwardInterestOnOverpayment (paid liability : Nat) : Prop := liability < paid

theorem interest_only_if_overpaid (paid liability : Nat)
    (h : mayAwardInterestOnOverpayment paid liability) : 0 < overpaid paid liability := by
  unfold overpaid; omega

/-! ### r 25.23: conditions -/

/-- r 25.23(f)(ii): the status of a defendant in a multi-defendant claim. -/
inductive DefendantStatus
  | publicBody
  /-- Insured in respect of the claim. -/
  | insured
  /-- Liability to be met by an insurer under s 151 Road Traffic Act 1988,
  under the MIB Agreement, or by the MIB itself. -/
  | rtaOrMIB
  | other
  deriving DecidableEq, Repr

/-- The court's findings relevant to r 25.23.

[QA r25-23] r 25.23, made by S.I. 2025/106, letters its conditions (a), (b),
(c), (e), (f), with no (d). The former r 25.7(1), in force until 5 April
2025, lettered the same five conditions (a) to (e). The possession of land
condition was (d) and the condition for two or more defendants was (e). The
fields keep the printed letters of r 25.23. -/
structure Conditions where
  /-- (a) the defendant has admitted liability to pay damages or another
  sum. -/
  admitted : Bool
  /-- (b) the claimant has judgment for damages or a sum (other than costs)
  to be assessed. -/
  judgmentToBeAssessed : Bool
  /-- (c) the court is satisfied that at trial the claimant would obtain
  judgment for a substantial sum (other than costs) against this
  defendant. -/
  substantialAgainstThisDefendant : Bool
  /-- (e) the claimant seeks possession of land. -/
  seeksPossession : Bool
  /-- (e) the court is satisfied the defendant would be held liable to pay
  for occupation and use of the land while the claim was pending. -/
  liableForOccupation : Bool
  /-- (f) the status of every defendant to the claim. -/
  defendants : List DefendantStatus
  /-- (f)(i) the court is satisfied that the claimant would obtain judgment
  for a substantial sum against at least one defendant, but cannot tell
  which. -/
  substantialAgainstSomeDefendant : Bool
  deriving DecidableEq, Repr

namespace Conditions

/-- r 25.23(f). -/
abbrev conditionF (c : Conditions) : Prop :=
  2 ≤ c.defendants.length ∧ c.substantialAgainstSomeDefendant = true
    ∧ c.defendants.all (· != .other) = true

/-- r 25.23: at least one condition is satisfied. -/
abbrev any (c : Conditions) : Prop :=
  c.admitted = true ∨ c.judgmentToBeAssessed = true ∨ c.substantialAgainstThisDefendant = true
    ∨ (c.seeksPossession = true ∧ c.liableForOccupation = true) ∨ c.conditionF

/-- r 25.23(f) never applies to a single-defendant claim. -/
theorem conditionF_needs_two (c : Conditions) (h : c.defendants.length ≤ 1) :
    ¬ c.conditionF := by
  rintro ⟨h', -⟩; omega

/-- r 25.23(f)(ii): if any defendant is uninsured and neither a public body
nor covered by the RTA/MIB scheme, condition (f) fails. -/
theorem conditionF_fails_with_uninsured (c : Conditions) (h : DefendantStatus.other ∈ c.defendants) :
    ¬ c.conditionF := by
  rintro ⟨-, -, h'⟩
  have := List.all_eq_true.mp h' _ h
  simp at this

end Conditions

/-! ### r 25.21: applications, and the power to order -/

/-- An interim payment claim against one defendant. -/
structure InterimPaymentCase where
  cal : Calendar
  claimFormServed : Date
  particulars : Particulars
  /-- The application date, or `none` if the court acts without application
  on disposing of the claim or part of it (r 25.21(7)). -/
  appliedOn : Option Date
  conditions : Conditions
  likely : LikelyJudgment
  /-- The proportion of the likely judgment the court regards as reasonable
  (percent). -/
  reasonablePct : Nat
  /-- The amount ordered (pounds). -/
  amount : Nat

namespace InterimPaymentCase

/-- r 25.21(1): last day of the acknowledgment period (r 10.3). -/
def aosPeriodEnd (c : InterimPaymentCase) : Date := Part10.deadline c.claimFormServed c.particulars

/-- r 25.21(1), (7): the claimant may not apply "before the end of the period
for filing an acknowledgment of service".

Modelling choice: the period ends at the end of its last day, so an
application on the last day itself is premature. -/
abbrev timingOk (c : InterimPaymentCase) : Prop :=
  c.appliedOn.all (fun d => decide (c.aosPeriodEnd.num < d.num)) = true

/-- rr 25.20(1), 25.21(1), 25.23: the power to make the order. -/
abbrev mayOrder (c : InterimPaymentCase) : Prop :=
  c.timingOk ∧ c.conditions.any ∧ withinProportion c.amount c.likely c.reasonablePct

/-- r 25.23: no interim payment unless one of the listed conditions is
satisfied. -/
theorem no_order_without_condition (c : InterimPaymentCase) (h : ¬ c.conditions.any) :
    ¬ c.mayOrder := fun ⟨_, h', _⟩ => h h'

/-- r 25.20(1): any interim payment the court may order is at most the
likely final judgment. -/
theorem ordered_le_likely (c : InterimPaymentCase) (h : c.mayOrder) : c.amount ≤ c.likely.net :=
  interim_payment_le_likely_judgment _ _ _ h.2.2

/-- r 25.21(1) with r 10.3: where the particulars were served with the claim
form, no application can be made within 14 days after service. -/
theorem premature_within_14_days (c : InterimPaymentCase) (d : Date)
    (hp : c.particulars = .withClaimForm) (ha : c.appliedOn = some d)
    (hd : d.num ≤ c.claimFormServed.num + 14) : ¬ c.mayOrder := by
  rintro ⟨h, -, -⟩
  simp only [timingOk, ha, aosPeriodEnd, Part10.deadline, Part10.periodStart, hp,
    Date.add_num, Option.all_some, decide_eq_true_eq] at h
  omega

end InterimPaymentCase

/-- The timetable for an interim payment hearing (r 25.21(3)–(6)). -/
structure IPHearing where
  cal : Calendar
  hearing : Date
  /-- r 25.21(3): service of the application notice. -/
  noticeServed : Date
  /-- r 25.21(4): the respondent's written evidence, if any (`none` if not
  relied on or already filed and served, r 25.21(6)). -/
  respondentEvidence : Option Date
  /-- r 25.21(5): the applicant's evidence in reply, if any. -/
  replyEvidence : Option Date

/-- r 25.21(3)–(5): 14 days for the notice, 7 for the respondent's evidence,
3 for evidence in reply. -/
abbrev IPHearing.timetableOk (h : IPHearing) : Prop :=
  atLeastDaysBefore h.cal 14 h.hearing h.noticeServed
    ∧ h.respondentEvidence.all (fun d => decide (atLeastDaysBefore h.cal 7 h.hearing d)) = true
    ∧ h.replyEvidence.all (fun d => decide (atLeastDaysBefore h.cal 3 h.hearing d)) = true

/-- r 25.21(3): the application notice must be served at least 15 calendar
days before the hearing. -/
theorem IPHearing.notice_iff (h : IPHearing) :
    atLeastDaysBefore h.cal 14 h.hearing h.noticeServed ↔
      h.noticeServed.num + 15 ≤ h.hearing.num := by
  rw [atLeastDaysBefore_long h.cal (by decide)]

/-! ### r 25.22: evidence -/

/-- r 25.22(1)–(2): what the evidence must deal with. -/
structure IPEvidence where
  /-- (a) the sum sought. -/
  sumSought : Bool
  /-- (b) the items or matters for which it is sought. -/
  items : Bool
  /-- (c) the likely amount of the final judgment. -/
  likelyJudgment : Bool
  /-- (d) the reasons for believing the r 25.23 conditions are met. -/
  reasonsForConditions : Bool
  /-- (e) any other relevant matters. -/
  otherMatters : Bool
  /-- (f) personal injury: special damages and past and future loss. -/
  specialDamages : Bool
  /-- (g) Fatal Accidents Act 1976: the dependants and nature of the
  claim. -/
  dependants : Bool
  /-- (2) supporting documents exhibited (including medical reports in
  personal injury claims). -/
  documentsExhibited : Bool
  deriving DecidableEq, Repr

/-- r 25.22. -/
abbrev IPEvidence.complete (e : IPEvidence) (personalInjury fatalAccidents : Bool) : Prop :=
  e.sumSought = true ∧ e.items = true ∧ e.likelyJudgment = true
    ∧ e.reasonsForConditions = true ∧ e.otherMatters = true
    ∧ (personalInjury = true → e.specialDamages = true)
    ∧ (fatalAccidents = true → e.dependants = true)
    ∧ e.documentsExhibited = true

/-! ### r 25.24: compensation recovery payments -/

/-- The facts relevant to r 25.24(1). -/
structure CRUFacts where
  personalInjury : Bool
  /-- The application for interim payment of damages is contested. -/
  contested : Bool
  /-- (1)(a) the claim falls under the Schedule 2 heads for recoverable
  benefits received, or includes damages for a disease for which a lump sum
  has been or is likely to be paid. -/
  recoverableHeads : Bool
  /-- (1)(b) the defendant is liable to pay a recoverable amount to the
  Secretary of State. -/
  liableForRecoverableAmount : Bool
  deriving DecidableEq, Repr

/-- r 25.24(1): the defendant must obtain a certificate from the Secretary of
State (and r 25.24(2): file it at the hearing). -/
def CRUFacts.certificateRequired (f : CRUFacts) : Bool :=
  f.personalInjury && f.contested && f.recoverableHeads && f.liableForRecoverableAmount

/-- r 25.24(4): "The payment made to the claimant must be the net amount".

Modelling choice: r 25.24 does not define "the net amount". It is read as
the gross interim payment less the deductible amount that the order must set
out under r 25.24(3). -/
def netInterimPayment (gross deductible : Nat) : Nat := gross - deductible

/-- r 25.24(4): for calculating the payment after final judgment, the gross
amount counts. -/
def creditAgainstFinal (gross _deductible : Nat) : Nat := gross

theorem net_le_credit (gross deductible : Nat) :
    netInterimPayment gross deductible ≤ creditAgainstFinal gross deductible :=
  Nat.sub_le _ _

/-! ### r 25.25: restriction on disclosure -/

/-- r 25.25: the trial judge may be told of an interim payment only once
liability and quantum are decided, unless the defendant agrees. -/
def mayDiscloseToTrialJudge (liabilityAndQuantumDecided defendantAgrees : Bool) : Bool :=
  liabilityAndQuantumDecided || defendantAgrees

/-! ## Section VI: security for costs

### r 25.26: applications -/

/-- An application for security for costs. -/
structure SecurityApplication where
  /-- r 25.26(1): the applicant's role in the claim (by r 20.3 a defendant to
  a counterclaim or other additional claim is a defendant). -/
  applicant : Part03.Role
  /-- r 25.26(2): supported by written evidence. -/
  writtenEvidence : Bool
  deriving DecidableEq, Repr

abbrev SecurityApplication.proper (a : SecurityApplication) : Prop :=
  a.applicant = .defendant ∧ a.writtenEvidence = true

/-- r 25.26(3): an order for security must determine the amount and direct
the manner and time within which security is given. -/
structure SecurityOrder where
  amount : Option Nat
  manner : Option String
  deadline : Option Date
  deriving DecidableEq, Repr

abbrev SecurityOrder.complete (o : SecurityOrder) : Prop :=
  o.amount.isSome = true ∧ o.manner.isSome = true ∧ o.deadline.isSome = true

/-! ### r 25.27: conditions -/

/-- The facts about the claimant relevant to r 25.27(b). -/
structure ClaimantFacts where
  /-- (i) resident out of the jurisdiction. -/
  residentAbroad : Bool
  /-- (ii) a company or other body (incorporated in or outside England and
  Wales). -/
  companyOrBody : Bool
  /-- (ii), (v) there is reason to believe the claimant will be unable to
  pay the defendant's costs if ordered to do so. -/
  reasonToBelieveUnableToPay : Bool
  /-- (iii) changed address since commencement with a view to evading the
  consequences of the litigation. -/
  changedAddressToEvade : Bool
  /-- (iv) failed to give an address in the claim form, or gave an incorrect
  one. -/
  addressMissingOrIncorrect : Bool
  /-- (v) acting as a nominal claimant. -/
  nominal : Bool
  /-- (v) acting as a representative claimant under Part 19. -/
  representativeUnderPart19 : Bool
  /-- (vi) taken steps in relation to assets that would make it difficult to
  enforce a costs order. -/
  assetStepsHinderEnforcement : Bool
  deriving DecidableEq, Repr

/-- r 25.27(b)(i)–(vi). -/
inductive SecurityCondition
  | residentAbroad
  | impecuniousCompany
  | addressChangedToEvade
  | addressMissingOrIncorrect
  | impecuniousNominalClaimant
  | assetsDealtWith
  deriving DecidableEq, Repr

namespace SecurityCondition

def all : List SecurityCondition :=
  [residentAbroad, impecuniousCompany, addressChangedToEvade, addressMissingOrIncorrect,
   impecuniousNominalClaimant, assetsDealtWith]

theorem mem_all (c : SecurityCondition) : c ∈ all := by cases c <;> decide

/-- Whether condition `c` applies to the claimant. -/
def holds (f : ClaimantFacts) : SecurityCondition → Bool
  | residentAbroad => f.residentAbroad
  | impecuniousCompany => f.companyOrBody && f.reasonToBelieveUnableToPay
  | addressChangedToEvade => f.changedAddressToEvade
  | addressMissingOrIncorrect => f.addressMissingOrIncorrect
  | impecuniousNominalClaimant =>
      f.nominal && !f.representativeUnderPart19 && f.reasonToBelieveUnableToPay
  | assetsDealtWith => f.assetStepsHinderEnforcement

end SecurityCondition

/-- r 25.27(b): an enactment permits security, or a listed condition applies. -/
abbrev conditionMet (enactment : Bool) (f : ClaimantFacts) : Prop :=
  enactment = true ∨ SecurityCondition.all.any (SecurityCondition.holds f) = true

/-- r 25.27: the power to order security for costs against the claimant. -/
abbrev mayOrderSecurity (just enactment : Bool) (f : ClaimantFacts) : Prop :=
  just = true ∧ conditionMet enactment f

/-- The listed-condition limb holds iff some specific condition holds. -/
theorem conditionMet_iff (f : ClaimantFacts) (enactment : Bool) :
    conditionMet enactment f ↔ enactment = true ∨ ∃ c, SecurityCondition.holds f c = true := by
  simp only [conditionMet, List.any_eq_true]
  constructor
  · rintro (h | ⟨c, -, h⟩)
    · exact Or.inl h
    · exact Or.inr ⟨c, h⟩
  · rintro (h | ⟨c, h⟩)
    · exact Or.inl h
    · exact Or.inr ⟨c, SecurityCondition.mem_all c, h⟩

/-- r 25.27(b): security can only be ordered if an enactment permits it or
one of the listed conditions applies. -/
theorem security_needs_condition (just : Bool) (f : ClaimantFacts) (he : ∀ c, SecurityCondition.holds f c = false) :
    ¬ mayOrderSecurity just false f := by
  rintro ⟨-, h⟩
  rcases (conditionMet_iff f false).mp h with h | ⟨c, h⟩
  · cases h
  · rw [he c] at h; cases h

/-- r 25.27(a): never unless the court is satisfied that it is just. -/
theorem security_needs_justice (enactment : Bool) (f : ClaimantFacts) :
    ¬ mayOrderSecurity false enactment f := by
  rintro ⟨h, -⟩; cases h

/-- An individual claimant's poverty is not by itself a ground: an
individual (not a company or body, not a nominal claimant) resident in the
jurisdiction, with a correct address, who has not moved to evade the
litigation or dealt with assets, cannot be ordered to give security under
r 25.27 (absent an enactment) however unlikely they are to pay costs. -/
theorem impecunious_individual_no_security (just : Bool) (f : ClaimantFacts)
    (h1 : f.residentAbroad = false) (h2 : f.companyOrBody = false)
    (h3 : f.changedAddressToEvade = false) (h4 : f.addressMissingOrIncorrect = false)
    (h5 : f.nominal = false) (h6 : f.assetStepsHinderEnforcement = false) :
    ¬ mayOrderSecurity just false f := by
  apply security_needs_condition
  intro c
  cases c <;> simp [SecurityCondition.holds, h1, h2, h3, h4, h5, h6]

/-- r 25.27(b)(v): a representative claimant under Part 19 does not fall
within the nominal-claimant condition, even if unable to pay. -/
theorem representative_not_nominal_condition (f : ClaimantFacts)
    (h : f.representativeUnderPart19 = true) :
    SecurityCondition.holds f .impecuniousNominalClaimant = false := by
  simp [SecurityCondition.holds, h]

/-- r 25.27(b)(i): residence abroad suffices for the condition limb; the
court must still be satisfied that security is just. -/
theorem resident_abroad_suffices (f : ClaimantFacts) (h : f.residentAbroad = true) :
    mayOrderSecurity true false f :=
  ⟨rfl, (conditionMet_iff f false).mpr (Or.inr ⟨.residentAbroad, h⟩)⟩

/-- The full r 25.26–25.27 test for an application against a claimant. -/
abbrev mayOrderOnApplication (a : SecurityApplication) (just enactment : Bool)
    (f : ClaimantFacts) : Prop :=
  a.proper ∧ mayOrderSecurity just enactment f

/-- r 25.26(1): only a defendant may apply for security for costs. -/
theorem claimant_cannot_apply (a : SecurityApplication) (h : a.applicant = .claimant)
    (just enactment : Bool) (f : ClaimantFacts) :
    ¬ mayOrderOnApplication a just enactment f := by
  rintro ⟨⟨h', -⟩, -⟩; rw [h] at h'; cases h'

/-! ### r 25.28: security from a person other than the claimant -/

/-- The facts about a non-claimant for r 25.28. -/
structure NonClaimantFacts where
  /-- (a) the court is satisfied that it is just. -/
  just : Bool
  /-- (b) assigned the claim to the claimant to avoid a costs order. -/
  assignedToAvoidCosts : Bool
  /-- (b) contributed or agreed to contribute to the claimant's costs in
  return for a share of any recovery. -/
  fundedForShare : Bool
  /-- (c) a costs order may be made against the person. -/
  costsOrderAvailable : Bool
  deriving DecidableEq, Repr

/-- r 25.28. -/
abbrev NonClaimantFacts.mayOrder (n : NonClaimantFacts) : Prop :=
  n.just = true ∧ (n.assignedToAvoidCosts = true ∨ n.fundedForShare = true)
    ∧ n.costsOrderAvailable = true

/-- A non-party who neither took an assignment of the claim to avoid a costs
order nor funds the claim in return for a share of any recovery cannot be
ordered to give security. -/
theorem bystander_no_security (n : NonClaimantFacts) (ha : n.assignedToAvoidCosts = false)
    (hf : n.fundedForShare = false) : ¬ n.mayOrder := by
  rintro ⟨-, h | h, -⟩
  · rw [ha] at h; cases h
  · rw [hf] at h; cases h

/-! ### r 25.29: security for costs of an appeal -/

/-- The party against whom security for the costs of an appeal is sought. -/
structure AppealParty where
  /-- An appellant, or a respondent who also appeals (r 25.29(1)). -/
  appellantOrCrossAppellant : Bool
  facts : ClaimantFacts
  /-- r 25.29(2): a limited company. -/
  limitedCompany : Bool
  /-- r 25.29(2): reason to believe it will be unable to pay the other
  parties' costs of the appeal if unsuccessful. -/
  unableToPayAppealCosts : Bool
  deriving DecidableEq, Repr

/-- r 25.29.

Modelling choice: r 25.29(2) is read as a free-standing additional ground,
which does not repeat the r 25.27(a) requirement that the order be just; the
justice of the order is then part of the court's discretion. -/
abbrev AppealParty.mayOrder (p : AppealParty) (just enactment : Bool) : Prop :=
  p.appellantOrCrossAppellant = true
    ∧ (mayOrderSecurity just enactment p.facts
        ∨ (p.limitedCompany = true ∧ p.unableToPayAppealCosts = true))

/-- A respondent who does not itself appeal can never be ordered to give
security for the costs of the appeal. -/
theorem non_appealing_respondent_safe (p : AppealParty) (h : p.appellantOrCrossAppellant = false)
    (just enactment : Bool) : ¬ p.mayOrder just enactment := by
  rintro ⟨h', -⟩; rw [h] at h'; cases h'

/-! ## Worked examples -/

section Examples

private abbrev ew : Calendar := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- A £100,000 claim with 25% contributory negligence and a £10,000
counterclaim gives a likely judgment of £65,000. If 80% is a reasonable
proportion,
the most that may be ordered is £52,000. -/
example : (LikelyJudgment.mk 100000 25 10000).net = 65000 := by decide
example : maxInterimPayment (LikelyJudgment.mk 100000 25 10000) 80 = 52000 := by decide
example : ¬ withinProportion 60000 (LikelyJudgment.mk 100000 25 10000) 80 := by decide

/-- If the claimant is held wholly to blame, no interim payment may be
ordered. -/
example : maxInterimPayment (LikelyJudgment.mk 100000 100 0) 100 = 0 := by decide

/-- Instalments of £20,000 on 1 February and £32,000 on 1 May 2027 make up a
£52,000 order. -/
example : (InstalmentOrder.mk 52000 [(ymd 2027 2 1, 20000), (ymd 2027 5 1, 32000)]
    true).wellFormed := by decide

/-- The claim form and particulars are served on 5 January 2026. The
acknowledgment period ends on 19 January, so an application on 19 January is premature and
one on 20 January is not. -/
private def ipCase (applied : Date) : InterimPaymentCase :=
  { cal := ew, claimFormServed := ymd 2026 1 5, particulars := .withClaimForm,
    appliedOn := some applied,
    conditions := { admitted := true, judgmentToBeAssessed := false,
                    substantialAgainstThisDefendant := false, seeksPossession := false,
                    liableForOccupation := false, defendants := [.insured],
                    substantialAgainstSomeDefendant := false },
    likely := LikelyJudgment.mk 100000 25 10000, reasonablePct := 80, amount := 50000 }

example : ¬ (ipCase (ymd 2026 1 19)).mayOrder := by decide
example : (ipCase (ymd 2026 1 20)).mayOrder := by decide

/-- For a hearing on Monday 16 March 2026, the notice must be served by
1 March, the respondent's evidence by 8 March, and reply evidence (3 days,
weekend excluded) by Tuesday 10 March. -/
example : lastDayBefore ew 14 (ymd 2026 3 16) = some (ymd 2026 3 1) := by decide
example : lastDayBefore ew 7 (ymd 2026 3 16) = some (ymd 2026 3 8) := by decide
example : lastDayBefore ew 3 (ymd 2026 3 16) = some (ymd 2026 3 10) := by decide
example : (IPHearing.mk ew (ymd 2026 3 16) (ymd 2026 3 1) (some (ymd 2026 3 8))
    (some (ymd 2026 3 10))).timetableOk := by decide
example : ¬ (IPHearing.mk ew (ymd 2026 3 16) (ymd 2026 3 1) (some (ymd 2026 3 8))
    (some (ymd 2026 3 11))).timetableOk := by decide

/-- Where there are two defendants, one insured and one a public body, and
the claimant will succeed against one of them, condition (f) is met. With an uninsured
private defendant it is not. -/
private def multi (ds : List DefendantStatus) : Conditions :=
  { admitted := false, judgmentToBeAssessed := false, substantialAgainstThisDefendant := false,
    seeksPossession := false, liableForOccupation := false, defendants := ds,
    substantialAgainstSomeDefendant := true }

example : (multi [.insured, .publicBody]).any := by decide
example : ¬ (multi [.insured, .other]).any := by decide

/-- r 25.24(4): on a £30,000 gross interim payment with £4,000 of deductible
benefits, the claimant receives £26,000, and £30,000 is credited on final
judgment. -/
example : netInterimPayment 30000 4000 = 26000 := rfl
example : creditAgainstFinal 30000 4000 = 30000 := rfl

end Examples

end Part25
end CPR
