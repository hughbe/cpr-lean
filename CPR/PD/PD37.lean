import CPR.Part37.Main

/-!
# Practice Direction 37: Miscellaneous Provisions about Payments into Court

Supplements CPR Part 37.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part37/pd_part37>,
page "Updated: Thursday, 6 April 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026), and
the Vehicular Access Across Common and Other Land (England) Regulations 2002
(S.I. 2002/1711) from legislation.gov.uk.

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| 1.1     | Payment in under an order or with a defence of tender: Form 100 | formalised (linked to r 37.1) |
| 1.2     | Litigant in person without a current account: cash            | formalised |
| 2.1–2.2 | Applications about funds in court other than payment out      | formalised |
| 3.1–3.3 | Payment out with permission (r 37.3)                          | formalised (linked to r 37.3) |
| 3.4–3.8 | Payment out without permission: Forms 201 and 202; payee      | formalised |
| 4.1–4.5 | Payment in by a life assurance company (1896 Act)             | formalised |
| 5.1–5.2 | Payment out of money paid in by a life assurance company      | formalised |
| 6.1–6.3 | Payment in by a trustee (s 63 Trustee Act 1925)               | formalised |
| 7.1–7.2 | Payment out of money paid in by a trustee                     | formalised |
| 8.1–8.5 | Payment in under the Vehicular Access Regulations 2002        | formalised |

Counts: 10 formalised, 0 partial, 0 structural, 0 omitted.

Paras 4 to 8 are the provision for payments under enactments that r 37.4
allows a practice direction to make (`Part37.EnactmentPayment`). Money is in
pence.

## Source check

The rules cited (rr 20.2, 21.11(1)(b) and (4)–(10), 37.3, Part 23) say what
the practice direction says of them. Section 63 of the Trustee Act 1925 and
regs 6, 8, 9, 10, 12 and 14 of the 2002 Regulations exist as cited. Points
in the text:

* [QA pd37-county-court] Para 1.2 allows a cash payment "in a claim
  proceeding in a county court or District Registry", and para 8.2 speaks of
  paying money "into a county court". There has been a single County Court
  since 22 April 2014 (`CashPayment`, `VehicularAccessStatement`).
* [QA pd37-lsc] Paras 3.5(3) and 3.8(2) require a statement about services
  funded by the Legal Services Commission and payment to that Commission.
  The Commission was abolished on 1 April 2013 (`RequestForPayment`,
  `payee`).
* [QA pd37-para6-2] Para 6.2 reads "must be filed in – (1) in the
  appropriate office … or a BPD DR; of’; (2) the County Court hearing
  centre": "in" is repeated and "of’;" stands where "or" is meant
  (`TrusteeFilingPlace`).
* [QA pd37-para8-3] Para 8.3(2)(d) refers to a determination "of the Lands
  Tribunal". The Lands Tribunal was abolished in 2009 and its functions
  passed to the Upper Tribunal (Lands Chamber). legislation.gov.uk holds the
  2002 Regulations only as made, and reg 10 names the Lands Tribunal; the
  2009 Order does not amend it (`VehicularAccessStatement`).
* [QA pd37-page-link] Between the heading and "This Practice Direction
  supplements CPR Part 37" the page shows a link whose text is "part37",
  pointing to the Part 37 page.
-/

namespace CPR
namespace PD37

/-! ## Para 1: payment in under an order or with a defence of tender -/

/-- Para 1.1: what the paying party has done. Parties are identified by
number. -/
structure PaymentIn where
  /-- The other parties. -/
  otherParties : List Nat
  /-- (1)(a) the payment was sent to the Court Funds Office. -/
  paymentSent : Bool
  /-- (1)(b) a sealed copy of the order, or a copy of the defence, was sent. -/
  orderOrDefenceSent : Bool
  /-- (1)(c) a completed Court Funds Office form 100 was sent. -/
  form100Sent : Bool
  /-- (2) the parties served with a copy of form 100. -/
  form100ServedOn : List Nat
  /-- (3)(a) a copy of form 100 was filed at court. -/
  form100Filed : Bool
  /-- (3)(b) the parties covered by the certificate of service filed. -/
  certificateCovers : List Nat
  deriving DecidableEq, Repr

/-- Para 1.1(2)–(3): service of form 100 on, and a certificate of service
for, every other party. -/
abbrev PaymentIn.servedAndCertified (p : PaymentIn) : Prop :=
  ∀ q ∈ p.otherParties, q ∈ p.form100ServedOn ∧ q ∈ p.certificateCovers

/-- Para 1.1: all the steps are taken (where para 1.2 is not used). -/
abbrev PaymentIn.complies (p : PaymentIn) : Prop :=
  p.paymentSent = true ∧ p.orderOrDefenceSent = true ∧ p.form100Sent = true ∧
    p.form100Filed = true ∧ p.servedAndCertified

/-- A payment in under an order, as r 37.1 describes it. Form 100 is the
notice of payment, served on the parties shown. -/
def PaymentIn.toRule (p : PaymentIn) : Part37.OrderedPayment :=
  ⟨p.otherParties, p.form100ServedOn, p.certificateCovers⟩

/-- A payment in that follows para 1.1 meets r 37.1: serving form 100 on
each other party is serving notice of the payment, and the certificate of
service is filed for each. -/
theorem complies_meets_r37_1 (p : PaymentIn) (h : p.complies) : p.toRule.compliant :=
  h.2.2.2.2

/-- Para 1.2: the facts that allow payment in cash at the court.

[QA pd37-county-court] The paragraph speaks of "a county court"; the
condition is modelled as a claim proceeding in the County Court or a
district registry of the High Court. -/
structure CashPayment where
  litigantInPerson : Bool
  hasCurrentAccount : Bool
  /-- The claim is proceeding in the County Court or a district registry. -/
  countyCourtOrDistrictRegistry : Bool
  deriving DecidableEq, Repr

/-- Para 1.2: cash may be lodged with the court (with a completed form 100)
instead of following para 1.1(1). -/
def CashPayment.allowed (c : CashPayment) : Bool :=
  c.litigantInPerson && !c.hasCurrentAccount && c.countyCourtOrDistrictRegistry

/-- A represented party can never pay cash in under para 1.2. -/
theorem represented_no_cash (c : CashPayment) (h : c.litigantInPerson = false) :
    c.allowed = false := by simp [CashPayment.allowed, h]

/-! ## Para 2: other applications about funds in court -/

/-- Para 2.1–2.2: an application about money or securities in court other
than for payment out (for example, investment or payment of interest). It
is made under Part 23 and may be made without notice; the court may direct
notice to any person. -/
def fundsApplicationMayBeWithoutNotice (forPaymentOut : Bool) : Bool := !forPaymentOut

/-! ## Para 3: payment out -/

/-- How payment out is obtained. -/
inductive Route
  /-- Paras 3.2–3.3: application under Part 23 for permission (r 37.3). -/
  | permissionApplication
  /-- Para 3.4: request in form 201 with a statement in form 202. -/
  | form201Request
  deriving DecidableEq, Repr

/-- Paras 3.1 and 3.4: the route depends on whether r 37.3 requires
permission. -/
def route (p : Part37.PaymentOut) : Route :=
  if p.part36AcceptedWithoutPermission && p.defendantAgreesToApply then .form201Request
  else .permissionApplication

/-- The form 201 route is used exactly where r 37.3 dispenses with
permission. -/
theorem route_form201_iff (p : Part37.PaymentOut) :
    route p = .form201Request ↔ p.exceptionApplies := by
  unfold route Part37.PaymentOut.exceptionApplies
  cases p.part36AcceptedWithoutPermission <;> cases p.defendantAgreesToApply <;> simp

/-- Para 3.5: the details in a request for payment. -/
structure RequestForPayment where
  /-- Whether the receiving party is legally represented. -/
  represented : Bool
  /-- (1)(a) name, business address and reference of the legal
  representative. -/
  representativeDetails : Bool
  /-- (1)(b), (2)(b) bank name, sort code, account title and number. -/
  bankDetails : Bool
  /-- (2)(a) the party's own name and address. -/
  partyNameAndAddress : Bool
  /-- (3) whether the party is or has been in receipt of services funded by
  the Legal Services Commission. [QA pd37-lsc] -/
  lscStatement : Bool
  deriving DecidableEq, Repr

/-- Para 3.5: the request contains what it should. -/
def RequestForPayment.complete (r : RequestForPayment) : Bool :=
  (if r.represented then r.representativeDetails else r.partyNameAndAddress)
    && r.bankDetails && r.lscStatement

/-- Para 3.8: who receives the payment. -/
inductive Payee
  /-- (1) the legal representative. -/
  | legalRepresentative
  /-- (2) the Legal Services Commission. -/
  | legalServicesCommission
  /-- Otherwise the party (by transfer, or by cheque under para 3.7). -/
  | party
  deriving DecidableEq, Repr

/-- Para 3.8: the payee, where the necessary information has been given.

[QA pd37-lsc] Para 3.8(2) sends the money of an unrepresented party who has
given notice under para 3.5(3) to the Legal Services Commission, which was
abolished on 1 April 2013 (Legal Aid, Sentencing and Punishment of Offenders
Act 2012, s 38). -/
def payee (represented gaveLSCNotice : Bool) : Payee :=
  if represented then .legalRepresentative
  else if gaveLSCNotice then .legalServicesCommission
  else .party

/-- A represented party is always paid through the legal representative. -/
theorem represented_paid_to_representative (g : Bool) :
    payee true g = .legalRepresentative := rfl

/-- Para 3.6: where the form 201 route is used, interest accruing up to the
date of acceptance goes to the defendant. -/
def interestToDefendantUntilAcceptance (r : Route) : Bool := r == .form201Request

/-! ## Paras 4 and 5: life assurance companies -/

/-- Para 4.1: the contents of the company's witness statement or affidavit. -/
structure LifeAssuranceStatement where
  /-- (1) a short description of the policy. -/
  policy : Bool
  /-- (2) the persons entitled, with names and addresses so far as known. -/
  personsEntitled : Bool
  /-- (3) the notices of claim or withdrawal received, their dates and the
  names and addresses of those who gave them. -/
  notices : Bool
  /-- (4) the board's opinion that no sufficient discharge can be obtained
  other than by payment into court. -/
  noSufficientDischarge : Bool
  /-- (5) agreement to comply with orders to pay further sums or costs. -/
  agreesToComply : Bool
  /-- (6) an undertaking to send later notices of claim to the Accountant
  General. -/
  undertaking : Bool
  /-- (7) the company's address for service. -/
  addressForService : Bool
  deriving DecidableEq, Repr

def LifeAssuranceStatement.complete (s : LifeAssuranceStatement) : Bool :=
  s.policy && s.personsEntitled && s.notices && s.noSufficientDischarge
    && s.agreesToComply && s.undertaking && s.addressForService

/-- Para 4.3: the company may deduct nothing from the policy money for the
costs of paying in, except a court fee. -/
abbrev deductionPermitted (deduction courtFee : Nat) : Prop := deduction ≤ courtFee

/-- Para 4.4: a company that is a party to proceedings about the policy needs
the court's permission to pay in under the 1896 Act. -/
abbrev mayPayIn (partyToProceedings permission : Bool) : Prop :=
  partyToProceedings = false ∨ permission = true

/-- Para 5.2: the company that paid in is served with an application for
payment out only if costs are sought against it. -/
def serveCompany (costsSoughtAgainstCompany : Bool) : Bool := costsSoughtAgainstCompany

/-! ## Paras 6 and 7: trustees -/

/-- Para 6.1: the contents of a trustee's witness statement or affidavit. -/
structure TrusteeStatement where
  /-- (1)(a) a short description of the trust. -/
  trust : Bool
  /-- (1)(b) the instrument creating it, or how it arose. -/
  origin : Bool
  /-- (2) the persons interested or entitled, with addresses so far as known. -/
  persons : Bool
  /-- (3) agreement to answer the court's inquiries. -/
  agreesToAnswer : Bool
  /-- (4) the trustee's address for service. -/
  addressForService : Bool
  deriving DecidableEq, Repr

def TrusteeStatement.complete (s : TrusteeStatement) : Bool :=
  s.trust && s.origin && s.persons && s.agreesToAnswer && s.addressForService

/-- Para 6.2: where the trustee's statement may be filed.

[QA pd37-para6-2] The paragraph reads "must be filed in – (1) in the
appropriate office of the Business and Property Division at the Rolls
Building or a BPD DR; of’; (2) the County Court hearing centre where the
case is proceeding". The model reads "of’;" as "or", so the two places are
alternatives. -/
inductive TrusteeFilingPlace
  /-- (1) the appropriate office of the Business and Property Division at the
  Rolls Building, or a BPD DR (r 57A.1). -/
  | businessAndPropertyDivision
  /-- (2) the County Court hearing centre where the case is proceeding. -/
  | countyCourtHearingCentre
  deriving DecidableEq, Repr

/-- Para 7.2: an application for payment out of trust money paid in under
s 63 may be made without notice. -/
def trustPaymentOutWithoutNotice : Bool := true

/-! ## Para 8: Vehicular Access Regulations 2002 -/

/-- Para 8.3: the applicant's witness statement or affidavit, filed when
money is paid in under reg 14. Each document is needed only if it exists.

[QA pd37-county-court] Para 8.2 speaks of paying money "into a county court"
under reg 14, as reg 14 itself does. [QA pd37-para8-3] Item (2)(d) refers to
a determination "of the Lands Tribunal". -/
structure VehicularAccessStatement where
  /-- (1) why the applicant is paying in. -/
  reason : Bool
  /-- (2)(a) the notice served under reg 6. -/
  notice : Bool
  counterNoticeServed : Bool
  /-- (2)(b) the counter-notice under reg 8. -/
  counterNotice : Bool
  amendedServed : Bool
  /-- (2)(c) any amended notice or counter-notice under reg 9. -/
  amended : Bool
  referredToTribunal : Bool
  /-- (2)(d) the determination of a matter referred under reg 10. -/
  determination : Bool
  valuationNoticeServed : Bool
  /-- (2)(e) the chartered surveyor's valuation following a reg 12 notice. -/
  valuation : Bool
  deriving DecidableEq, Repr

def VehicularAccessStatement.complete (s : VehicularAccessStatement) : Bool :=
  s.reason && s.notice && (!s.counterNoticeServed || s.counterNotice)
    && (!s.amendedServed || s.amended) && (!s.referredToTribunal || s.determination)
    && (!s.valuationNoticeServed || s.valuation)

/-- Where no counter-notice was served and nothing was referred or valued,
the statement needs only the reason and the reg 6 notice. -/
theorem simple_case (s : VehicularAccessStatement) (h1 : s.counterNoticeServed = false)
    (h2 : s.amendedServed = false) (h3 : s.referredToTribunal = false)
    (h4 : s.valuationNoticeServed = false) : s.complete = (s.reason && s.notice) := by
  simp [VehicularAccessStatement.complete, h1, h2, h3, h4]

/-! ## Examples -/

/-- A company owing £50,000 under a policy may deduct a £100 court fee but
not £250 of solicitors' costs (para 4.3). -/
example : deductionPermitted 10000 10000 := by decide
example : ¬ deductionPermitted 25000 10000 := by decide

/-- Where a Part 36 offer is accepted and the defendant agrees that the money
in court should satisfy it, payment out is by request in form 201. Without
the defendant's agreement the claimant must apply for permission. -/
example : route ⟨.tenderBeforeClaim, true, true, false⟩ = .form201Request := by decide
example : route ⟨.tenderBeforeClaim, true, false, false⟩ = .permissionApplication := by decide

end PD37
end CPR
