import CPR.Part02.Time
import CPR.Part02.Interpretation

/-!
# CPR Part 73 (continued): stop orders and stop notices (Sections II–III, rr 73.11–73.22)

The rule-status table for the whole Part, and the sources, are in the module
docstring of `CPR/Part73/Main.lean`. This file does not depend on it.
-/

namespace CPR
namespace Part73

open Date Calendar Part02

/-! ## Section II: stop orders (rr 73.11–73.15) -/

/-- r 73.11: what a stop order relates to. -/
inductive StopSubject
  | fundsInCourt
  /-- Securities other than securities held in court. -/
  | securities
  deriving DecidableEq, Repr

/-- r 73.12(1): the capacities in which a person may apply. -/
inductive StopApplicant
  /-- (a)(i) has a mortgage or charge on a person's interest in the funds. -/
  | mortgageeOrChargee
  /-- (a)(ii) the interest has been assigned to them. -/
  | assignee
  /-- (a)(iii) a judgment creditor of the person entitled. -/
  | judgmentCreditor
  /-- (b) claims to be beneficially entitled to an interest in the securities. -/
  | beneficialClaimant
  deriving DecidableEq, Repr

/-- r 73.12(1): the High Court may make a stop order on the application of a
person in the appropriate capacity. -/
abbrev mayMakeStopOrder (court : Court) (s : StopSubject) (a : StopApplicant) : Prop :=
  court = .highCourt ∧
    match s with
    | .fundsInCourt => a ≠ .beneficialClaimant
    | .securities => a = .beneficialClaimant

/-- r 73.11, r 73.12(1): the County Court cannot make a stop order. -/
theorem no_county_court_stop_order (s : StopSubject) (a : StopApplicant) :
    ¬ mayMakeStopOrder .countyCourt s a := by
  rintro ⟨h, -⟩; cases h

/-- r 73.12(1)(b): a judgment creditor as such cannot obtain a stop order
over securities (it may obtain a charging order including a stop notice). -/
theorem judgment_creditor_no_securities_stop_order (c : Court) :
    ¬ mayMakeStopOrder c .securities .judgmentCreditor := by
  rintro ⟨-, h⟩; cases h

/-- r 73.12(2): the form of the application. -/
def stopOrderForm (existingHighCourtProceedings : Bool) : String :=
  if existingHighCourtProceedings then "application notice" else "Part 8 claim form"

/-- r 73.12(3): who must be served, besides every person whose interest may
be affected. -/
def stopOrderOfficialServee : StopSubject → String
  | .fundsInCourt => "Accountant General at the Court Funds Office"
  | .securities => "person specified in r 73.7(7)(f)"

/-- r 73.13: a stop order over funds in court prohibits dealing with the
funds (or any part) or any income on them. -/
structure FundsStopOrder where
  prohibitsDealingWithFunds : Bool
  prohibitsDealingWithIncome : Bool
  deriving DecidableEq, Repr

/-- Modelling choice: r 73.13 joins (a) and (b) by "or"; the stop order is
read as prohibiting dealings with whichever of the funds and the income it
specifies, so at least one must be covered. -/
abbrev FundsStopOrder.valid (o : FundsStopOrder) : Prop :=
  o.prohibitsDealingWithFunds = true ∨ o.prohibitsDealingWithIncome = true

/-- r 73.14(1): steps a securities stop order may prohibit. -/
structure SecuritiesSteps where
  registrationOfTransfer : Bool
  payments : Bool
  /-- Only for units of a unit trust. -/
  unitTrustDealings : Bool
  deriving DecidableEq, Repr

/-- r 73.14(2): required contents of a securities stop order. -/
structure SecuritiesStopOrder where
  steps : SecuritiesSteps
  isUnitTrust : Bool
  specifiesSecurities : Bool
  specifiesNameInWhichTheyStand : Bool
  specifiesSteps : Bool
  specifiesWhetherDividendsCovered : Bool
  deriving DecidableEq, Repr

abbrev SecuritiesStopOrder.valid (o : SecuritiesStopOrder) : Prop :=
  (o.steps.unitTrustDealings = true → o.isUnitTrust = true) ∧
    o.specifiesSecurities = true ∧ o.specifiesNameInWhichTheyStand = true ∧
    o.specifiesSteps = true ∧ o.specifiesWhetherDividendsCovered = true

/-- r 73.15: who may apply to discharge or vary a stop order, and service on
the person who obtained it. The rule is headed "Variation or discharge of
order"; the contents entry reads "Discharge or variation of order"
[QA part73-contents-r73-15-r73-22]. -/
abbrev mayApplyToVaryStopOrder (claimsBeneficialInterest servedOnObtainer : Bool) : Prop :=
  claimsBeneficialInterest = true ∧ servedOnObtainer = true

/-! ## Section III: stop notices (rr 73.16–73.21) -/

/-- r 73.17(2): a request for a stop notice. -/
structure StopNoticeRequest where
  /-- r 73.17(1): made to the High Court. -/
  court : Court
  /-- r 73.17(1): the requester claims to be beneficially entitled to an
  interest in the securities. -/
  beneficialClaimant : Bool
  draftNotice : Bool
  identifiesSecurities : Bool
  describesInterest : Bool
  addressForService : Bool
  deriving DecidableEq, Repr

abbrev StopNoticeRequest.complies (r : StopNoticeRequest) : Prop :=
  r.court = .highCourt ∧ r.beneficialClaimant = true ∧ r.draftNotice = true ∧
    r.identifiesSecurities = true ∧ r.describesInterest = true ∧ r.addressForService = true

/-- r 73.17(3): if the court officer considers the request complies, the
officer "will issue" the notice, so issuing it is a duty and not a
discretion. -/
def officerIssues (r : StopNoticeRequest) [Decidable r.complies] : Bool := decide r.complies

/-- A stop notice's life (rr 73.18–73.21). -/
structure StopNotice where
  /-- r 73.18(1)(a): it takes effect when served under r 73.17(4). -/
  served : Option Date
  /-- r 73.18(1)(b): withdrawn (r 73.20) or discharged (r 73.21) on this day. -/
  ended : Option Date
  deriving DecidableEq, Repr

/-- r 73.18(1): a stop notice is in force from service until it is withdrawn
or discharged.

Modelling choice: a notice withdrawn or discharged on day `e` is not in
force on `e`. -/
def StopNotice.inForce (n : StopNotice) (d : Date) : Bool :=
  match n.served with
  | none => false
  | some s => decide (s ≤ d) && (match n.ended with
      | none => true
      | some e => decide (d < e))

/-- r 73.18(2)(a)–(b): whether the person served may register a transfer (or
take any other restrained step) on day `d`, having given notice to the person
who obtained the stop notice on `notified` (if notice was given at all).

Modelling choice: "14 days' notice ... and that period has expired" is read
with r 2.8 as at least 14 clear days after the notice, so the step may be
taken on the 15th day after notice is given. -/
abbrev mayRegisterTransfer (cal : Calendar) (n : StopNotice) (notified : Option Date) (d : Date) : Prop :=
  n.inForce d = false ∨
    match notified with
    | some g => atLeastDaysAfter cal 14 g d
    | none => False

/-- r 73.18(2)(a): while the notice is in force, a transfer may not be
registered unless notice has been given. -/
theorem no_transfer_without_notice (cal : Calendar) (n : StopNotice) (d : Date)
    (h : n.inForce d = true) : ¬ mayRegisterTransfer cal n none d := by
  rintro (h' | h')
  · rw [h] at h'; cases h'
  · exact h'

/-- r 73.18(2)(a): within 14 days of the notice, the transfer may not be
registered. -/
theorem no_transfer_within_14_days (cal : Calendar) (n : StopNotice) (g d : Date)
    (h : n.inForce d = true) (hd : d.num ≤ g.num + 14) :
    ¬ mayRegisterTransfer cal n (some g) d := by
  rintro (h' | ha)
  · rw [h] at h'; cases h'
  · simp only at ha
    rw [atLeastDaysAfter_long cal (by decide)] at ha
    omega

/-- r 73.18(2)(b): after the 14 days the notice is no ground to refuse. -/
theorem transfer_after_14_days (cal : Calendar) (n : StopNotice) (g d : Date)
    (hd : g.num + 15 ≤ d.num) : mayRegisterTransfer cal n (some g) d :=
  Or.inr ((atLeastDaysAfter_long cal (by decide) g d).mpr hd)

/-- r 73.19(2): an amended stop notice takes effect when served (a new
`StopNotice` with its own service date). -/
def amendedNotice (servedOn : Date) : StopNotice := ⟨some servedOn, none⟩

/-- r 73.20: a withdrawal request. -/
structure WithdrawalRequest where
  servedOnAddressee : Bool
  servedOnIssuingCourt : Bool
  signedByObtainer : Bool
  witnessedByPractisingSolicitor : Bool
  deriving DecidableEq, Repr

abbrev WithdrawalRequest.effective (w : WithdrawalRequest) : Prop :=
  w.servedOnAddressee = true ∧ w.servedOnIssuingCourt = true ∧
    w.signedByObtainer = true ∧ w.witnessedByPractisingSolicitor = true

/-- r 73.21: an application to discharge or vary a stop notice. -/
structure StopNoticeDischarge where
  claimsBeneficialInterest : Bool
  madeToIssuingCourt : Bool
  servedOnObtainer : Bool
  deriving DecidableEq, Repr

abbrev StopNoticeDischarge.proper (a : StopNoticeDischarge) : Prop :=
  a.claimsBeneficialInterest = true ∧ a.madeToIssuingCourt = true ∧ a.servedOnObtainer = true

/-! ## r 73.22 -/

/-- r 73.22: PD 73 governs applications for an order under s 23 of the
Partnership Act 1890 (structural). The rule, inserted in 2006, has no heading,
and the contents table ends at r 73.21 [QA part73-contents-r73-15-r73-22];
justice.gov.uk prints the contents entry "Rule 73.22 | Rule 73.22". -/
def partnershipProcedureIn : String := "Practice Direction 73"

/-! ## Dated examples -/

/-- A stop notice is served on a company on 2 February 2026. A transfer is
lodged and the company gives notice on Monday 2 March 2026. The company may
register the transfer from Tuesday 17 March, and not before. -/
def exNotice : StopNotice := ⟨some (Date.ofYMD 2026 2 2), none⟩

example : ¬ mayRegisterTransfer Calendar.englandWales exNotice (some (Date.ofYMD 2026 3 2)) (Date.ofYMD 2026 3 16) := by decide
example : mayRegisterTransfer Calendar.englandWales exNotice (some (Date.ofYMD 2026 3 2)) (Date.ofYMD 2026 3 17) := by decide

end Part73
end CPR
