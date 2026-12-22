import CPR.Part40.Main

/-!
# Practice Direction 40D: Court's powers in relation to land; conveyancing counsel of the court

Supplements CPR Part 40 (Section II, rr 40.15–40.19).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part40/pd_part40d>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

The page heading reads "PRACTICE DIRECTION 40D –" and gives no title
[QA pd40d-title]. The title above is taken from the two Parts of the
practice direction: "Part 1 – Court's powers in relation to land" and
"Part 2 – Conveyancing counsel of the court".

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1.1–1.5 | Discharge of incumbrances under s 50 LPA 1925               | formalised |
| 2       | Directions on an order for sale under r 40.16               | formalised (linked to r 40.16) |
| 3.1–3.4 | Permission for a party to bid                               | formalised |
| 4.1–4.3 | Certificate of the result of sale                           | formalised |
| 5.1–5.4 | Auctioneers' and estate agents' charges                     | formalised |
| 6.1–6.6 | Reference to conveyancing counsel; objections               | formalised (linked to rr 40.18–40.19) |

Counts: 6 formalised, 0 partial, 0 structural, 0 omitted.

Money is in pence.

## Source check

The rules cited (rr 40.16, 40.18, 40.19, Parts 8, 22 and 23) and PD 22
para 2.1 say what the practice direction says of them; ss 50 and 205(1) of
the Law of Property Act 1925 are as cited. Points on the page:

* [QA pd40d-title] The heading reads "PRACTICE DIRECTION 40D –" with no
  title, and the left-hand menu of the Part 40 pages lists the practice
  direction the same way. Between the heading and "This practice direction
  supplements CPR Part 40" the page also shows a link whose text is
  "pd_part40e", pointing to the PD 40E page.
-/

namespace CPR
namespace PD40D

open Date

/-! ## Para 1: incumbrances -/

/-- Para 1.5: how an application under s 50 of the Law of Property Act 1925
is made. -/
inductive S50Route
  /-- (1) in existing proceedings, under Part 23. -/
  | part23
  /-- (2) otherwise, by Part 8 claim form. -/
  | part8
  deriving DecidableEq, Repr

def s50Route (existingProceedings : Bool) : S50Route :=
  if existingProceedings then .part23 else .part8

/-- Para 1.3: the sum the court may direct to be paid in, as the value of the
incumbrance plus further costs, expenses and interest. The figures are the
court's (s 50(1) governs their calculation). -/
def paymentIn (incumbranceValue further : Nat) : Nat := incumbranceValue + further

/-- Para 1.4: the land may be declared free of the incumbrance only once the
payment directed under s 50(1) has been made. -/
abbrev mayDeclareFree (paymentMade : Bool) : Prop := paymentMade = true

/-! ## Para 2: directions on an order under r 40.16 -/

/-- Para 2: the directions listed. -/
inductive SaleDirection
  | conductOfSale        -- (1)
  | valuationEvidence    -- (2)
  | mannerOfSale         -- (3)
  | particularsAndConditions -- (4)
  | reservePrice         -- (5)
  | agentsFees           -- (6)
  | purchaseMoney        -- (7)
  | certifyResult        -- (8)
  | conveyancingCounsel  -- (9) r 40.18
  deriving DecidableEq, Repr

/-- Para 2: the power to give these directions follows an order under
r 40.16. That order can be made only in proceedings relating to land
(`Part40.mayOrderDealing`), so the directions are available only where
the proceedings relate to land and the order has been made. -/
abbrev mayDirect (proceedingsRelateToLand rule40_16OrderMade : Bool) (_ : SaleDirection) :
    Prop :=
  Part40.mayOrderDealing proceedingsRelateToLand .sale ∧ rule40_16OrderMade = true

/-- No para 2 direction can be given in proceedings that do not relate to
land, whatever order is said to have been made. -/
theorem needs_land (made : Bool) (s : SaleDirection) : ¬ mayDirect false made s := by
  simp [mayDirect, Part40.mayOrderDealing]

/-- Para 2 directions follow the same order as delivery up under r 40.17:
both need an order under r 40.16. -/
theorem same_trigger_as_delivery_up (s : SaleDirection) (d : Part40.DeliveryUp) :
    mayDirect true true s ∧ Part40.mayOrderDeliveryUp true d := by
  simp [mayDirect, Part40.mayOrderDealing, Part40.mayOrderDeliveryUp]

/-! ## Para 3: permission to bid -/

/-- Paras 3.1–3.2: a party's application for permission to bid ("bid"
includes a tender or other offer, para 3.4) is in time only if made before
the sale takes place.

Modelling choice: dates are whole days, so an application made on the day of
the sale is treated as not made before the sale takes place. -/
abbrev bidApplicationInTime (appliedOn saleOn : Date) : Prop := appliedOn.num < saleOn.num

/-- Para 3.3: the court may appoint an independent person to conduct the sale
if it gives permission to all the parties to bid. -/
abbrev mayAppointIndependent (allPartiesPermitted : Bool) : Prop := allPartiesPermitted = true

/-! ## Para 4: certificate of the result of sale -/

/-- Para 4.1: a certificate is needed where the purchase money is directed
into court or the court directs certification. -/
def certificateRequired (moneyIntoCourt directed : Bool) : Bool := moneyIntoCourt || directed

/-- Para 4.2: the contents of the certificate (unless the court directs
otherwise). -/
structure Certificate where
  price : Bool
  agentsFees : Bool
  otherExpenses : Bool
  netAmount : Bool
  /-- Verified by a statement of truth in the PD 22 para 2.1 form. -/
  statementOfTruth : Bool
  deriving DecidableEq, Repr

def Certificate.complete (c : Certificate) : Bool :=
  c.price && c.agentsFees && c.otherExpenses && c.netAmount && c.statementOfTruth

/-- Para 4.3: where the certificate is filed. -/
inductive FilingPlace
  /-- (1) proceedings in the Royal Courts of Justice: the appropriate office of
  the Business and Property Division at the Rolls Building. -/
  | rollsBuilding
  /-- (2) elsewhere: the court dealing with the proceedings. -/
  | courtDealing
  deriving DecidableEq, Repr

def filingPlace (inRCJ : Bool) : FilingPlace := if inRCJ then .rollsBuilding else .courtDealing

/-! ## Para 5: auctioneers' and estate agents' charges -/

/-- The facts about the charges on a sale of land under r 40.16. -/
structure Charges where
  /-- The sale price (pence). -/
  price : Nat
  /-- Total charges of the auctioneer or estate agent (pence). -/
  total : Nat
  /-- What that agent would normally charge on a sole agency basis, applied
  to this sale (pence). -/
  normalSoleAgency : Nat
  /-- Para 5.1: every charge is of a kind authorised by para 5.1(1)
  (commission, valuation, advertising, other expenses, but survey charges
  only with the court's authorisation, para 5.1(2)). -/
  allAuthorised : Bool
  /-- Para 5.3(3): the land is sold in lots or by valuation. -/
  lotsOrValuation : Bool
  /-- Para 5.3(4): investment, business or farm property. -/
  specialProperty : Bool
  deriving DecidableEq, Repr

/-- Para 5.2(1): the total does not exceed 2.5% of the sale price. -/
abbrev Charges.withinPercentage (c : Charges) : Prop := c.total * 40 ≤ c.price

/-- Para 5.2(2): the total does not exceed the agent's normal sole agency
commission.

Modelling choice: para 5.2(2) compares the total with "the rate of
commission that that agent would normally charge on a sole agency basis";
the rate is applied to this sale and compared as an amount. -/
abbrev Charges.withinNormal (c : Charges) : Prop := c.total ≤ c.normalSoleAgency

/-- Para 5.2: the charges may be deducted from the proceeds without further
authorisation (unless the court orders otherwise). -/
abbrev Charges.deductible (c : Charges) : Prop :=
  c.allAuthorised = true ∧ c.withinPercentage ∧ c.withinNormal ∧
    c.lotsOrValuation = false ∧ c.specialProperty = false

/-- Para 5.3: an application for approval of the fees and expenses is
required. -/
abbrev Charges.applicationRequired (c : Charges) : Prop :=
  c.allAuthorised = false ∨ ¬ (c.withinPercentage ∧ c.withinNormal) ∨
    c.lotsOrValuation = true ∨ c.specialProperty = true

/-- Paras 5.2 and 5.3 divide every case between them: the charges are
deductible exactly when no application is required. -/
theorem deductible_iff (c : Charges) : c.deductible ↔ ¬ c.applicationRequired := by
  unfold Charges.deductible Charges.applicationRequired
  cases c.allAuthorised <;> cases c.lotsOrValuation <;> cases c.specialProperty <;> simp

/-- Charges above 2.5% of the price always need the court's approval,
however low the agent's normal commission. -/
theorem over_percentage_needs_application (c : Charges) (h : c.price < c.total * 40) :
    c.applicationRequired := by
  refine Or.inr (Or.inl ?_)
  rintro ⟨h1, -⟩
  unfold Charges.withinPercentage at h1; omega

/-- Para 5.4: the application may be made by any party, or by the person with
conduct of the sale if not a party, before or after the sale. -/
def mayApplyForApproval (isParty hasConduct : Bool) : Bool := isParty || hasConduct

/-! ## Para 6: conveyancing counsel -/

/-- Para 6.1–6.5: a reference under r 40.18. -/
structure Reference where
  kind : Part40.ConveyancingReference
  /-- 6.1: the counsel specified by the court, if any. -/
  counselSpecified : Option String
  /-- 6.3: notice of the reference given to the Chief Master of the Business
  and Property Division. -/
  noticeToChiefMaster : Bool
  /-- 6.4: the order and documents sent to counsel. -/
  documentsSent : Bool
  deriving DecidableEq, Repr

/-- Para 6.2: where no counsel is specified, references are distributed under
the Chief Master's arrangements. -/
def distributedByChiefMaster (r : Reference) : Bool := r.counselSpecified.isNone

/-- Para 6.6: an objection under r 40.19 is by application notice stating
the matters objected to and the reasons. -/
structure Objection where
  byApplicationNotice : Bool
  matters : Bool
  reasons : Bool
  deriving DecidableEq, Repr

def Objection.proper (o : Objection) : Bool := o.byApplicationNotice && o.matters && o.reasons

/-- An objection made under para 6.6 is one that r 40.19 sends to a judge. -/
theorem objection_goes_to_judge (o : Objection) (h : o.proper = true) :
    Part40.determinedByJudge o.proper = true := h

/-! ## Examples -/

/-- On a sale for £400,000, charges of £10,000 (2.5%) may be deducted if the
agent's normal sole agency commission is at least that; £10,001 may not. -/
example : (⟨40000000, 1000000, 1200000, true, false, false⟩ : Charges).deductible := by decide
example : (⟨40000000, 1000100, 1200000, true, false, false⟩ : Charges).applicationRequired := by
  decide

/-- Charges of £8,000 on a £400,000 sale need an application if the agent
normally charges only 1.5% (£6,000) on a sole agency basis. -/
example : (⟨40000000, 800000, 600000, true, false, false⟩ : Charges).applicationRequired := by
  decide

/-- A farm sold for £1,000,000 with charges of £5,000 still needs an
application (para 5.3(4)). -/
example : (⟨100000000, 500000, 2000000, true, false, true⟩ : Charges).applicationRequired := by
  decide

/-- An application for permission to bid made on 3 May 2027 is in time for
an auction on 4 May 2027 but not for one held on 3 May. -/
example : bidApplicationInTime (Date.ofYMD 2027 5 3) (Date.ofYMD 2027 5 4) := by decide
example : ¬ bidApplicationInTime (Date.ofYMD 2027 5 3) (Date.ofYMD 2027 5 3) := by decide

end PD40D
end CPR
