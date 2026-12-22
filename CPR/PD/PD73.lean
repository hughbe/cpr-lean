import CPR.Part73.Main
import CPR.Part73.Consideration

/-!
# Practice Direction 73: Charging Orders, Stop Orders and Stop Notices

Supplements CPR Part 73.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part73/pd_part73>,
page "Updated: Thursday, 10 August 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026),
through `CPR/Part73/Main.lean` and `CPR/Part73/Consideration.lean`.

| Para      | Subject                                                       | Status |
|-----------|---------------------------------------------------------------|--------|
| 1.1–1.2   | Application notice: forms N379 and N380; contents             | formalised |
| 1.3       | One application, a separate interim order for each asset      | formalised |
| 1.4       | Address of the Civil National Business Centre                 | structural |
| 2         | Jurisdiction: s 1(2) Charging Orders Act 1979                 | structural |
| 3         | Transfer to the home court on an objection                    | formalised |
| 3A        | Who may apply to discharge or vary (r 73.10B)                 | formalised |
| 4.1–4.1A  | County Court jurisdiction over a claim for sale               | formalised |
| 4.2       | High Court claims: Property, Trusts and Probate List          | formalised |
| 4.3–4.4   | Evidence in support of a claim for sale                       | formalised |
| 4.5       | Sample orders for sale (Appendix A)                           | structural |
| 4A.1–4A.3 | Partnership property: service; appearance                     | formalised |
| 5         | Sample stop notice (Appendix B)                               | structural |
| 6.1–6.6   | Orders under s 23 Partnership Act 1890                        | formalised |

Counts: 9 formalised, 0 partial, 4 structural, 0 omitted.

## Source check

The rules cited (rr 73.3, 73.3(2), 73.7, 73.7(7)(a), 73.10B, 73.10C) exist
on legislation.gov.uk and say what the practice direction attributes to them.
"The 1979 Act" and "the 1992 Regulations" are the Charging Orders Act 1979
and the Council Tax (Administration and Enforcement) Regulations 1992, as
r 73.1(2)(a) and (b) define them. Points in the text:

* [QA pd73-para4-3] Para 4.3 ends item (4)(b) with "and", as if item (5)
  were the last item, but items (5), (6) and (7) follow, and item (6) ends
  with "and" before the last item (`SaleEvidence`).
* [QA pd73-para6-2] Para 6.1 defines "Section 23" as section 23 of the
  Partnership Act 1890. Para 6.2(1) then reads "an order under Section 23 of
  the 1890 Act"; "the 1890 Act" is not defined, and the defined term already
  names the Act (`S23Application`).

The High Court has had a Business and Property Division since 1 October 2026
(Part 57A as substituted by S.I. 2026/817); para 4.2 uses that name.
-/

namespace CPR
namespace PD73

open Date Part02 Calendar Part73

/-! ## Para 1: the application notice -/

/-- Para 1.1: the practice forms. -/
inductive Form
  /-- N379: the application relates to land. -/
  | n379
  /-- N380: the application relates to securities. -/
  | n380
  deriving DecidableEq, Repr

/-- Para 1.1: the form for each asset. Para 1.1 names no form for other
assets (interests under trusts, funds in court, partnership property). -/
def formFor : Asset → Option Form
  | .land => some .n379
  | .securities _ => some .n380
  | _ => none

/-- Para 1.2: the information in the application notice. -/
structure Notice where
  /-- (1) name and address of the judgment debtor. -/
  debtorNameAddress : Bool
  /-- (2) details of the judgment or order. -/
  judgmentDetails : Bool
  /-- (3) the amount remaining due. -/
  amountDue : Bool
  /-- The date of any instalment order. -/
  instalmentOrder : Option Date
  /-- (4)(a) whether that order was made on or after 1 October 2012. -/
  instalmentDateStated : Bool
  /-- (4)(b) the instalments fallen due and unpaid. -/
  arrearsStated : Bool
  /-- (5) names and (if known) addresses of any other creditors the judgment
  creditor knows of (true where none are known). -/
  otherCreditors : Bool
  /-- (6) the assets, with the title number of any registered land. -/
  assetsIdentified : Bool
  /-- (7) the debtor's interest in the asset. -/
  debtorInterest : Bool
  /-- (8) the persons to be served under r 73.7. -/
  personsToServe : Bool
  deriving DecidableEq, Repr

def Notice.complete (n : Notice) : Bool :=
  n.debtorNameAddress && n.judgmentDetails && n.amountDue
    && (n.instalmentOrder.isNone || (n.instalmentDateStated && n.arrearsStated))
    && n.otherCreditors && n.assetsIdentified && n.debtorInterest && n.personsToServe

/-- Para 1.2(4)(a) tells the court whether the r 73.4(4)(c) exception applies:
if an instalment order was made before 1 October 2012, a court officer may not
deal with the application. -/
theorem old_instalment_order_excepted (a : Application) (b : Bool) (d : Date)
    (hd : a.instalmentOrder = some d) (hlt : d < instalmentCutoff) : a.exception b = true := by
  simp [Application.exception, hd, hlt]

/-- Para 1.3: one application notice may cover several assets, but each
interim charging order relates to one asset. -/
def interimOrdersDrawn (assets : List Asset) : Nat := assets.length

/-- Para 1.4: the address of the Civil National Business Centre, for a County
Court application under r 73.3(2). -/
def cnbcAddress : String :=
  "Civil National Business Centre, St Katharine’s House, 21-27 St Katharine’s Street, Northampton, NN1 2LH, DX 702885 Northampton 7"

/-- Para 1.4 applies where r 73.3(2) sends the application to the Centre. -/
theorem cnbc_for_county_court_land (a : Application) (hc : a.court = .countyCourt)
    (hl : a.asset = .land) : a.requiredVenue = some .cnbc :=
  countyCourt_goes_to_cnbc a hc (by rw [hl]; decide)

/-! ## Para 3: transfer on an objection -/

/-- Para 3: on receipt of written evidence from a person who wishes to oppose
the application, the court must transfer an application made to the Civil
National Business Centre to the debtor's home court, and may do so in any
other case. -/
def mustTransfer (madeToCnbc objectionReceived : Bool) : Bool := madeToCnbc && objectionReceived
def mayTransfer (objectionReceived : Bool) : Bool := objectionReceived

/-- The destination of a para 3 transfer is never the Centre itself. -/
theorem transfer_leaves_cnbc (f : HomeCourtFacts) : homeCourt f ≠ .cnbc := homeCourt_ne_cnbc f

/-! ## Para 3A: discharge or variation -/

/-- Para 3A (s 3(5) of the 1979 Act; reg 51(4) of the 1992 Regulations): who
may apply to discharge or vary a charging order. -/
inductive DischargeApplicant
  | judgmentDebtor
  /-- Any person interested in property to which the order relates. -/
  | interestedPerson
  /-- The authority, where the 1992 Regulations apply. -/
  | authority
  | other
  deriving DecidableEq, Repr

def DischargeApplicant.mayApply (b : Basis) : DischargeApplicant → Bool
  | .judgmentDebtor | .interestedPerson => true
  | .authority => b == .regs1992
  | .other => false

/-- The authority may apply only under the 1992 Regulations. -/
theorem authority_only_council_tax : DischargeApplicant.authority.mayApply .act1979 = false := rfl

/-! ## Para 4: enforcement by sale (r 73.10C) -/

/-- Paras 4.1–4.1A: the County Court has jurisdiction over a claim for sale if
the amount owing under the charge does not exceed the County Court limit
for proceedings to enforce a charge (s 23(c) County Courts Act 1984). The
limit is a parameter (pence). -/
def countyCourtHasJurisdiction (owing limit : Nat) : Bool := decide (owing ≤ limit)

/-- Para 4.2: where a High Court claim for sale of land is started. -/
inductive HighCourtVenue
  /-- A Property, Trusts and Probate List of the Business and Property
  Division. -/
  | propertyTrustsProbateList
  | other
  deriving DecidableEq, Repr

def HighCourtVenue.correct : HighCourtVenue → Bool
  | .propertyTrustsProbateList => true
  | .other => false

/-- Para 4.3: the written evidence in support of a claim for sale.

[QA pd73-para4-3] Item (4)(b) ends with "and" although (5) to (7) follow;
item (6) ends with "and" before the last item. -/
structure SaleEvidence where
  /-- (1) the charging order and the property. -/
  orderAndProperty : Bool
  /-- (2) the amount charged and the amount due at issue. -/
  amounts : Bool
  /-- (3) verification, so far as known, of the debtor's title. -/
  title : Bool
  /-- (4)(a)–(b) prior chargees and what they are owed, so far as the claimant
  can identify them. -/
  priorChargees : Bool
  /-- (5) an estimate of the sale price. -/
  priceEstimate : Bool
  /-- Whether the claim relates to land. -/
  land : Bool
  /-- (6) everyone known to be in possession. -/
  occupiers : Bool
  /-- Whether the claim relates to residential property. -/
  residential : Bool
  /-- (7)(a) whether a Class F land charge or a s 31(10) Family Law Act 1996
  notice (or an earlier equivalent) is registered. -/
  homeRightsStated : Bool
  /-- Whether such a charge or notice is registered. -/
  homeRightsRegistered : Bool
  /-- (7)(b) on whose behalf, and that notice of the claim will be served on
  that person. -/
  homeRightsDetails : Bool
  deriving DecidableEq, Repr

def SaleEvidence.complete (e : SaleEvidence) : Bool :=
  e.orderAndProperty && e.amounts && e.title && e.priorChargees && e.priceEstimate
    && (!e.land || e.occupiers)
    && (!e.residential || (e.homeRightsStated && (!e.homeRightsRegistered || e.homeRightsDetails)))

/-- Para 4.4: the claimant must take all reasonable steps to obtain the
para 4.3(4) information before issuing. -/
abbrev priorChargeeStepsTaken (reasonableStepsTaken : Bool) : Prop := reasonableStepsTaken = true

/-- A claim for sale of a home in which a spouse's home rights are registered
must say that the spouse will be served. -/
theorem home_rights_need_service (e : SaleEvidence) (hr : e.residential = true)
    (hreg : e.homeRightsRegistered = true) (hd : e.homeRightsDetails = false) :
    e.complete = false := by
  simp [SaleEvidence.complete, hr, hreg, hd]

/-- The para 4.3 evidence supports a claim; the power to order sale still
depends on r 73.10C and the statutory bars (`SaleClaim.powerExists`). -/
abbrev claimSupported (c : SaleClaim) (e : SaleEvidence) : Prop :=
  e.complete = true ∧ c.powerExists

/-! ## Para 4A: partnership property -/

/-- Para 4A.2: who may be served with the r 73.7(7)(a) documents where the
judgment debtor is a partnership. -/
inductive PartnershipServee
  | memberWithin
  | authorisedPerson
  | manager
  | other
  deriving DecidableEq, Repr

def PartnershipServee.valid : PartnershipServee → Bool
  | .other => false
  | _ => true

/-- Para 4A.1: property of a partnership judgment debtor may be charged if it
is within the jurisdiction. -/
def partnershipPropertyChargeable (withinJurisdiction : Bool) : Bool := withinJurisdiction

/-! ## Para 6: orders under s 23 Partnership Act 1890 -/

/-- Para 6.2: the applications made under Part 23.

[QA pd73-para6-2] Para 6.2(1) reads "Section 23 of the 1890 Act"; para 6.1
defines "Section 23" and does not define "the 1890 Act". -/
inductive S23Application
  /-- (1) by a judgment creditor of a partner, for an order under s 23. -/
  | byCreditor
  /-- (2) by a partner of the judgment debtor, in consequence of the
  creditor's application. -/
  | byPartner
  deriving DecidableEq, Repr

/-- Para 6.3: the judges who may exercise the s 23 powers, besides a judge. -/
inductive S23Judge
  | judge
  | master
  | admiraltyRegistrar
  | districtJudge
  deriving DecidableEq, Repr

/-- Persons to be served under paras 6.4–6.5. -/
inductive S23Servee
  | judgmentCreditor
  | judgmentDebtor
  /-- Another partner of the judgment debtor, by number. -/
  | partner (n : Nat)
  deriving DecidableEq, Repr

/-- Paras 6.4–6.5: who must be served with the application notice and any
order. `partnersWithin` are the other partners within the jurisdiction;
`joined` those joined in a partner's application. -/
def s23Servees (a : S23Application) (partnersWithin joined : List Nat) : List S23Servee :=
  match a with
  | .byCreditor => .judgmentDebtor :: partnersWithin.map .partner
  | .byPartner => .judgmentCreditor :: .judgmentDebtor ::
      (partnersWithin.filter (fun p => !(joined.contains p))).map .partner

/-- The judgment debtor is served whoever applies. -/
theorem debtor_always_served (a : S23Application) (p j : List Nat) :
    S23Servee.judgmentDebtor ∈ s23Servees a p j := by
  cases a <;> simp [s23Servees]

/-- Para 6.6: service on one or more, but not all, of the partners is deemed
service on all of them. -/
def deemedServedOnAll (servedOn : Nat) : Bool := decide (1 ≤ servedOn)

/-! ## Dated examples -/

abbrev ex (d : Date) : Application :=
  ⟨.act1979, .countyCourt, .land, false, some d, 1, "", true, true⟩

/-- Para 1.2(4)(a): an instalment order of 30 September 2012 means that a
court officer may not deal with the application (r 73.4(4)(c)); one of
1 October 2012 does not. -/
example : (ex (ofYMD 2012 9 30)).exception false = true := by decide
example : (ex (ofYMD 2012 10 1)).exception false = false := by decide

end PD73
end CPR
