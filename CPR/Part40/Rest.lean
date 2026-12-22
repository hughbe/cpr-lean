import CPR.Part02.Time

/-!
# CPR Part 40 (continued): County Court payment rules, set-off, part owners, certificates

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/40>, compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part40>
(page "Updated: Sunday, 1 October 2023") on 14 December 2026. There are no
differences in rr 40.9A–40.14B (see "Source check" in
`CPR/Part40/Main.lean`).

This file holds rr 40.9A, 40.13A, 40.14, 40.14A and 40.14B. The rule-status
table for the whole Part is in `CPR/Part40/Main.lean`. The file is
self-contained (it does not import `Main.lean`), so it type-checks on its own.

The 14-day periods of r 40.9A(10), (13) and the 8-day notice of
r 40.9A(7), (13) are over 5 days, so by r 2.8 every day counts. Money is in
pence.
-/

namespace CPR
namespace Part40

open Date Part02

/-! ## r 40.9A: County Court variation of date or rate of payment -/

/-- Who applies (r 40.9A(1)). -/
inductive Applicant
  | creditor
  | debtor
  deriving DecidableEq, Repr

/-- How the money is currently payable. -/
inductive Payable
  | oneSum
  | instalments
  deriving DecidableEq, Repr

/-- The variation sought. -/
inductive Variation
  /-- A sum payable in one sum to be paid at a later date. -/
  | laterDate
  /-- A sum payable in one sum to be paid by instalments. -/
  | byInstalments
  /-- Instalments to continue at the same rate (e.g. on new dates). -/
  | sameInstalments
  | smallerInstalments
  /-- A sum payable in one sum to be paid at an earlier date. -/
  | earlierDate
  /-- Instalments replaced by payment in one sum. -/
  | inOneSum
  | largerInstalments
  deriving DecidableEq, Repr

/-- The route of an application under r 40.9A. -/
inductive Route
  /-- r 40.9A(3): creditor's request in writing without notice; a court
  officer may make the order. -/
  | creditorWithoutNotice
  /-- r 40.9A(3), (4): as above but referred to a District Judge because no
  payment has been made for 6 years. -/
  | creditorReferredToDJ
  /-- r 40.9A(5)–(7): creditor's application on notice to a District Judge,
  with transfer to the debtor's home court and a hearing on 8 days'
  notice. -/
  | creditorOnNotice
  /-- r 40.9A(8)–(12): debtor's application, decided by a court officer. -/
  | debtorApplication
  deriving DecidableEq, Repr

/-- Whether a variation is permitted for the current form of payment:
r 40.9A(3)(a)/(5)(a)/(8)(a) for sums payable in one sum, and (3)(b)/(5)(b)/
(8)(b) for instalments. -/
def Variation.fits : Variation → Payable → Bool
  | .laterDate, .oneSum | .byInstalments, .oneSum | .earlierDate, .oneSum => true
  | .sameInstalments, .instalments | .smallerInstalments, .instalments
  | .inOneSum, .instalments | .largerInstalments, .instalments => true
  | _, _ => false

/-- Variations that ease the debtor's position. -/
def Variation.easesDebtor : Variation → Bool
  | .laterDate | .byInstalments | .sameInstalments | .smallerInstalments => true
  | _ => false

/-- An application under r 40.9A. -/
structure VariationApplication where
  applicant : Applicant
  payable : Payable
  variation : Variation
  applicationDate : Date
  /-- The later of the date of judgment and the date of the last payment. -/
  lastPaymentOrJudgment : Date
  deriving Repr

/-- r 40.9A(4): no payment has been made for 6 years before the application.

Modelling choice: the 6 years run from the later of the judgment and the
last payment, and end on the corresponding date 72 months later. -/
abbrev VariationApplication.noPaymentFor6Years (a : VariationApplication) : Prop :=
  (a.lastPaymentOrJudgment.addMonths 72).num ≤ a.applicationDate.num

/-- **r 40.9A(3), (5), (8)**: the route of an application, if r 40.9A
permits it at all. -/
def VariationApplication.route (a : VariationApplication) : Option Route :=
  if !a.variation.fits a.payable then none
  else match a.applicant with
    | .creditor =>
      if a.variation.easesDebtor then
        if decide a.noPaymentFor6Years then some .creditorReferredToDJ
        else some .creditorWithoutNotice
      else some .creditorOnNotice
    | .debtor =>
      -- (8)(b): only *smaller* instalments, not the same instalments.
      if a.variation.easesDebtor && a.variation != .sameInstalments then
        some .debtorApplication
      else none

/-- r 40.9A(8): a debtor can never use r 40.9A to accelerate payment. -/
theorem debtor_cannot_accelerate (a : VariationApplication) (h : a.applicant = .debtor)
    (hv : a.variation.easesDebtor = false) : a.route = none := by
  unfold VariationApplication.route
  split
  · rfl
  · simp [h, hv]

/-- r 40.9A(5): a creditor's application to accelerate payment always goes on
notice to a District Judge. -/
theorem creditor_acceleration_on_notice (a : VariationApplication) (h : a.applicant = .creditor)
    (hv : a.variation.easesDebtor = false) (hf : a.variation.fits a.payable = true) :
    a.route = some .creditorOnNotice := by
  simp [VariationApplication.route, h, hv, hf]

/-- r 40.9A(4): where no payment has been made for six years, a court officer
cannot deal with the creditor's request: it goes to a District Judge. -/
theorem stale_judgment_to_DJ (a : VariationApplication) (h : a.applicant = .creditor)
    (hv : a.variation.easesDebtor = true) (hf : a.variation.fits a.payable = true)
    (h6 : a.noPaymentFor6Years) : a.route = some .creditorReferredToDJ := by
  simp [VariationApplication.route, h, hv, hf, h6]

/-- r 40.9A(7)(b), (13)(b): the hearing before the District Judge needs at
least 8 days' notice. -/
abbrev hearingNoticeSufficient (cal : Calendar) (hearing noticeGiven : Date) : Prop :=
  atLeastDaysBefore cal 8 hearing noticeGiven

/-- r 40.9A(9): contents of a debtor's application. -/
structure DebtorApplicationContents where
  /-- (a) in the appropriate form. -/
  appropriateForm : Bool
  /-- (b) states the proposed terms. -/
  proposedTerms : Bool
  /-- (c) states the grounds. -/
  grounds : Bool
  /-- (d) contains a signed statement of the debtor's means. -/
  signedStatementOfMeans : Bool
  deriving Repr

def DebtorApplicationContents.complete (c : DebtorApplicationContents) : Bool :=
  c.appropriateForm && c.proposedTerms && c.grounds && c.signedStatementOfMeans

/-- r 40.9A(10)–(12): the creditor's response to a debtor's application. -/
structure CreditorResponse where
  /-- r 40.9A(10): the date of "service of notification", that is, service
  on the creditor of the copy of the debtor's application and statement of
  means that the court officer sends with the requirement to notify any
  objection. -/
  servedOn : Date
  /-- Date of any written objection with reasons. -/
  objectedOn : Option Date
  deriving Repr

/-- r 40.9A(10)(b): the creditor notified the court of an objection, in
writing and with reasons, "within 14 days of service of notification". -/
abbrev CreditorResponse.objectedInTime (cal : Calendar) (r : CreditorResponse) : Prop :=
  match r.objectedOn with
  | some d => withinDaysAfter cal 14 r.servedOn d
  | none => False

instance (cal : Calendar) (r : CreditorResponse) : Decidable (r.objectedInTime cal) := by
  unfold CreditorResponse.objectedInTime; split <;> infer_instance

/-- **r 40.9A(11)**: if the creditor does not object in time, the court
officer must make the order applied for; (12) otherwise the officer may
determine the date and rate of payment. -/
def CreditorResponse.orderAsAppliedFor (cal : Calendar) (r : CreditorResponse) : Bool :=
  !decide (r.objectedInTime cal)

/-- A creditor who objects on day 15 is too late: the debtor's proposal is
ordered. -/
theorem late_objection_order_as_applied (cal : Calendar) (r : CreditorResponse) (d : Date)
    (h : r.objectedOn = some d) (hl : r.servedOn.num + 14 < d.num) :
    r.orderAsAppliedFor cal = true := by
  simp only [CreditorResponse.orderAsAppliedFor, CreditorResponse.objectedInTime, h,
    withinDaysAfter_long cal (by decide : 5 < 14)]
  simp only [Bool.not_eq_true', decide_eq_false_iff_not, not_and, Nat.not_le]
  intro _; omega

/-- r 40.9A(13): reconsideration of an order made under (12) is sought within
14 days of service of the order. -/
abbrev reconsiderationInTime (cal : Calendar) (orderServedOn appliedOn : Date) : Prop :=
  withinDaysAfter cal 14 orderServedOn appliedOn

/-- Debtor's application served on the creditor on 1 December 2025; an
objection on 15 December is in time, on 16 December it is not. -/
example : (CreditorResponse.mk (ofYMD 2025 12 1) (some (ofYMD 2025 12 15))).objectedInTime
    Calendar.englandWales := by decide
example : (CreditorResponse.mk (ofYMD 2025 12 1) (some (ofYMD 2025 12 16))).orderAsAppliedFor
    Calendar.englandWales = true := by decide

/-! ## r 40.13A: County Court set-off of cross-judgments -/

/-- An application under s 72 of the County Courts Act 1984. -/
structure SetOffApplication where
  /-- (2) all the judgments were obtained at the same hearing centre. -/
  sameHearingCentre : Bool
  /-- (2)(a) made on the day the last judgment was obtained. -/
  madeOnDayOfLastJudgment : Bool
  /-- (2)(a) both parties present. -/
  bothPartiesPresent : Bool
  /-- Made on notice. -/
  onNotice : Bool
  deriving Repr

/-- r 40.13A(2), (3): the application is properly made. -/
def SetOffApplication.properlyMade (a : SetOffApplication) : Bool :=
  (a.sameHearingCentre && a.madeOnDayOfLastJudgment && a.bothPartiesPresent) || a.onNotice

/-- Applications at different hearing centres must be on notice. -/
theorem different_centres_on_notice (a : SetOffApplication) (h : a.sameHearingCentre = false)
    (hp : a.properlyMade = true) : a.onNotice = true := by
  simpa [SetOffApplication.properlyMade, h] using hp

/-- r 40.13A(4)(a): the District Judge at the hearing centre to which the
application is made "will forthwith stay execution on any judgment or order
to which the application relates". -/
def executionStayed (applicationReceived : Bool) : Bool := applicationReceived

/-- r 40.13A(8): where the High Court has given permission to set off sums
payable under High Court and County Court judgments (r 40.13A(6)), the
County Court enters satisfaction for the sums set off, and execution for a
judgment or order not wholly satisfied issues only for the balance (pence). -/
def enforceableBalance (judgmentSum setOff : Nat) : Nat := judgmentSum - setOff

/-! ## r 40.14: part owners and detention of goods -/

/-- A claim by a part owner (one of two or more persons with an interest in
the same goods, r 40.14(1)) in respect of their detention. -/
structure PartOwnerClaim where
  /-- (2)(b) the claim is not founded on a right to possession. -/
  notFoundedOnPossession : Bool
  /-- (2) the claimant had the written authority of every other part owner
  to make the claim on their behalf as well as the claimant's. -/
  writtenAuthorityOfAll : Bool
  deriving Repr

/-- **r 40.14(2)**: judgment is for damages only, unless the claimant had the
written authority of every other part owner. -/
def PartOwnerClaim.damagesOnly (c : PartOwnerClaim) : Bool :=
  c.notFoundedOnPossession && !c.writtenAuthorityOfAll

theorem part_owner_without_authority (c : PartOwnerClaim) (h1 : c.notFoundedOnPossession = true)
    (h2 : c.writtenAuthorityOfAll = false) : c.damagesOnly = true := by
  simp [PartOwnerClaim.damagesOnly, h1, h2]

/-! ## r 40.14A: County Court certificate of judgment -/

/-- Purposes of a certificate requested by a party (r 40.14A(2)). -/
inductive CertificatePurpose
  | proceedingsInAnotherCourt
  | enforcementInHighCourt
  | evidenceOnly
  deriving DecidableEq, Repr

/-- A written request for a certificate of a County Court judgment. -/
structure CertificateRequest where
  requesterIsParty : Bool
  /-- (2) for a party: the purpose stated. -/
  purpose : Option CertificatePurpose
  /-- (3) for a non-party: states purpose, capacity, and facts showing the
  certificate may properly be granted. -/
  nonPartyParticulars : Bool
  /-- (4)(a) states enforcement is by execution against goods, or the order
  is for possession of land in a claim against trespassers. -/
  statesGoodsOrTrespassers : Bool
  /-- (4)(b) confirms a s 42 County Courts Act 1984 transfer application has
  been made, with a copy attached. -/
  section42ApplicationAttached : Bool
  deriving Repr

/-- r 40.14A(2)–(4): the request contains what it must. -/
def CertificateRequest.complete (r : CertificateRequest) : Bool :=
  (if r.requesterIsParty then r.purpose.isSome else r.nonPartyParticulars) &&
    (r.purpose != some .enforcementInHighCourt ||
      r.statesGoodsOrTrespassers || r.section42ApplicationAttached)

/-- r 40.14A(5): a non-party's request is dealt with by the District Judge. -/
def CertificateRequest.toDistrictJudge (r : CertificateRequest) : Bool := !r.requesterIsParty

/-- r 40.14B: the party entitled to the benefit of an appeal court's order
on an appeal from the County Court must deposit the order (or an office
copy) at the County Court hearing centre. Structural. -/
def depositAppealOrder (entitledToBenefit : Bool) : Bool := entitledToBenefit

end Part40
end CPR
