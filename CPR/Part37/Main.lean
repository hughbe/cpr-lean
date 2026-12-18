import CPR.Basic.Date

/-!
# CPR Part 37: Miscellaneous Provisions about Payments into Court

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/37>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part37>
(page "Updated: Monday, 30 January 2017").

| Rule | Subject | Status |
|---|---|---|
| r 37.1 | Payment into court under a court order: notice and certificate of service | formalised |
| r 37.2 | Defence of tender before claim: payment in required | formalised |
| r 37.3 | Payment out only with permission, save for accepted Part 36 offers | formalised |
| r 37.4 | Payments under enactments | structural (a practice direction may make provision; PD 37 paras 4 to 8 do, and are modelled in `CPR/PD/PD37.lean`) |

Counts: 3 formalised, 1 structural.

Whether a Part 36 offer is accepted "without needing the permission of the
court" (r 36.11) is taken as an input (`CPR.Part36` is not imported).
Amounts are in pence.

## Source check

The legislation.gov.uk text,
<https://www.legislation.gov.uk/uksi/1998/3132/part/37>, is "up to date with
all changes known to be in force on or before 14 December 2026"; the only
outstanding changes listed are rr 77.1A(c) and 77.2A, S.I. 2026/97, outside
this Part. There are no differences of substance. The only textual amendment since
the Part was substituted in 2007 is the r 36.11 cross-reference in the note
to r 37.3 (S.I. 2014/3299). Legislation.gov.uk also records that Part 37 is
applied by various special administration rules, most recently S.I.
2025/1135 (not altering the text). One numbering point [QA b3-part37]:
legislation.gov.uk prints r 37.3 as a single unnumbered paragraph with limbs
(a) and (b), where the justice.gov.uk page shows "37.3 (1)"; docstrings cite
"r 37.3(a)/(b)".
-/

namespace CPR
namespace Part37

open Date

/-! ## r 37.1: money paid in under a court order -/

/-- A payment into court made under a court order, and what was done about
notifying the other parties. -/
structure OrderedPayment where
  /-- The other parties to the proceedings (identifiers). -/
  otherParties : List Nat
  /-- r 37.1(a): the parties served with notice of the payment. -/
  noticeServedOn : List Nat
  /-- r 37.1(b): the parties for whose notice a certificate of service has
  been filed. -/
  certificateFiledFor : List Nat
  deriving DecidableEq, Repr

/-- r 37.1: notice served on every other party, and a certificate of service
filed for each notice. -/
abbrev OrderedPayment.compliant (p : OrderedPayment) : Prop :=
  ∀ q ∈ p.otherParties, q ∈ p.noticeServedOn ∧ q ∈ p.certificateFiledFor

/-- r 37.1(b): serving notice is not enough; a party for whom no certificate
of service is filed makes the payer non-compliant. -/
theorem OrderedPayment.certificate_needed (p : OrderedPayment) (q : Nat)
    (hq : q ∈ p.otherParties) (hc : q ∉ p.certificateFiledFor) : ¬ p.compliant :=
  fun h => hc (h q hq).2

/-! ## r 37.2: defence of tender before claim -/

/-- A defence of tender before claim. -/
structure Tender where
  /-- The amount the defendant says was tendered (pence). -/
  amountTendered : Nat
  /-- Payments into court in support of the defence: (date, amount). -/
  paymentsIn : List (Date × Nat)
  deriving DecidableEq, Repr

/-- Total paid into court on or before `d`. -/
def Tender.paidInBy (t : Tender) (d : Date) : Nat :=
  ((t.paymentsIn.filter (fun p => p.1.num ≤ d.num)).map Prod.snd).foldr (· + ·) 0

/-- r 37.2: the defence of tender before claim is available to the defendant
on day `d` only once the amount he says was tendered has been paid into
court.

Modelling choice: the rule says "a payment into court of the amount he says
was tendered"; the model treats payments in (possibly in instalments) totalling at
least that amount as satisfying it, and a shortfall as leaving the defence
unavailable. -/
abbrev Tender.available (t : Tender) (d : Date) : Prop :=
  t.amountTendered ≤ t.paidInBy d

/-- **r 37.2(2)**: with nothing paid in, the defence of tender before claim is
not available (unless the alleged tender was of nothing). -/
theorem Tender.unavailable_without_payment (amount : Nat) (h : 0 < amount) (d : Date) :
    ¬ (⟨amount, []⟩ : Tender).available d := by
  simp [Tender.available, Tender.paidInBy]
  omega

/-- r 37.2(2): "until he does so": the defence becomes available once the
payment is made, and stays available. -/
theorem Tender.available_mono (t : Tender) (d e : Date) (hde : d.num ≤ e.num)
    (h : t.available d) : t.available e := by
  unfold Tender.available Tender.paidInBy at *
  refine Nat.le_trans h ?_
  clear h
  induction t.paymentsIn with
  | nil => simp
  | cons p ps ih =>
    by_cases h1 : p.1.num ≤ d.num
    · have h2 : p.1.num ≤ e.num := Nat.le_trans h1 hde
      simp [h1, h2]
      omega
    · by_cases h2 : p.1.num ≤ e.num
      · simp [h1, h2]
        omega
      · simpa [List.filter_cons, h1, h2] using ih

/-- A defendant who says £1,250 was tendered and pays it in on 10 March 2025
can rely on the defence from that day, but not on 9 March. -/
example : (⟨125000, [(Date.ofYMD 2025 3 10, 125000)]⟩ : Tender).available (Date.ofYMD 2025 3 10) := by
  decide
example : ¬ (⟨125000, [(Date.ofYMD 2025 3 10, 125000)]⟩ : Tender).available (Date.ofYMD 2025 3 9) := by
  decide
/-- Paying in only £1,000 of a £1,250 alleged tender is not enough. -/
example : ¬ (⟨125000, [(Date.ofYMD 2025 3 10, 100000)]⟩ : Tender).available (Date.ofYMD 2025 6 1) := by
  decide

/-! ## r 37.3: payment out -/

/-- Why money is in court (r 37.3). -/
inductive Basis
  | courtOrder
  | tenderBeforeClaim
  deriving DecidableEq, Repr

/-- A request for money in court to be paid out. -/
structure PaymentOut where
  basis : Basis
  /-- r 37.3(a): a Part 36 offer has been accepted without needing the
  court's permission (r 36.11). -/
  part36AcceptedWithoutPermission : Bool
  /-- r 37.3(b): the defendant agrees that the sum he paid in should be
  used to satisfy the offer (in whole or in part). -/
  defendantAgreesToApply : Bool
  /-- The court has given permission. -/
  courtPermission : Bool
  deriving DecidableEq, Repr

/-- r 37.3: the exception to the permission requirement (legislation.gov.uk
numbers the limbs r 37.3(a)–(b), with no paragraph (1)). Both limbs (a)
and (b) must be met: they are joined by "and". -/
abbrev PaymentOut.exceptionApplies (p : PaymentOut) : Prop :=
  p.part36AcceptedWithoutPermission = true ∧ p.defendantAgreesToApply = true

/-- r 37.3: money may be paid out. -/
abbrev PaymentOut.mayBePaidOut (p : PaymentOut) : Prop :=
  p.courtPermission = true ∨ p.exceptionApplies

/-- **r 37.3**: absent an accepted Part 36 offer which the defendant agrees
the money should satisfy, payment out requires the court's permission. -/
theorem PaymentOut.needs_permission (p : PaymentOut) (h : ¬ p.exceptionApplies)
    (hp : p.courtPermission = false) : ¬ p.mayBePaidOut := by
  rintro (h' | h') <;> simp_all

/-- r 37.3: acceptance of a Part 36 offer without the defendant's
agreement to apply the money in court is not enough. -/
theorem PaymentOut.acceptance_alone_insufficient (b : Basis) :
    ¬ (⟨b, true, false, false⟩ : PaymentOut).mayBePaidOut := by
  cases b <;> decide

/-! ## r 37.4: payments under enactments -/

/-- r 37.4: a practice direction may make special provision for payments
into court under various enactments. Here a payment under an enactment is
recorded only with its enactment and amount. PD 37 paras 4 to 8 make that
provision and are modelled in `CPR/PD/PD37.lean`. -/
structure EnactmentPayment where
  enactment : String
  amount : Nat
  deriving DecidableEq, Repr

end Part37
end CPR
