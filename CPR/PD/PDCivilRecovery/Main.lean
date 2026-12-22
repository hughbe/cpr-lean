import CPR.Part23.Main
import CPR.Part25.Main
import CPR.Part47.Main
import CPR.Part02.Time

/-!
# Practice Direction – Civil Recovery Proceedings

The practice direction has no number and supplements no single CPR Part. It
governs proceedings in the High Court under Parts 5 and 8 of the Proceeds of
Crime Act 2002 ("the Act"), Parts 4A and 5 of the Proceeds of Crime Act 2002
(External Requests and Orders) Order 2005 ("the Order in Council") and Part 1
of the Proceeds of Crime Act 2002 (External Investigations) Order 2013 ("the
2013 Order").

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/civilrecovery_pd>,
page "Updated: Tuesday, 7 February 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026). The
model takes the provisions of the Act and the Orders as the practice
direction cites them.

The practice direction is in two files, each of which type-checks on its
own:

* `CPR/PD/PDCivilRecovery/Main.lean` (this file): scope and interpretation,
  Section I (general), Section II (civil recovery proceedings under Part 5
  of the Act and of the Order in Council) and Section IIA (prohibition
  orders under Part 4A of the Order in Council): paras 1–7H.
* `CPR/PD/PDCivilRecovery/Investigations.lean`: Sections III and IV
  (investigation orders and warrants, unexplained wealth orders and interim
  freezing orders): paras 8–18.19.

| Para        | Subject                                                       | Status | File |
|-------------|---------------------------------------------------------------|--------|------|
| 1.1–1.4     | Scope of the Sections                                         | structural | Main |
| 1.5         | Definitions                                                   | formalised (the instruments; enforcement authority by Section) | Main |
| 2.1–2.3     | Venue: Administrative Court; King's Bench Division Central Office | formalised | Main |
| 3.1         | Pseudonyms used by staff of the relevant Director             | formalised | Main |
| 4.1–4.5     | Claim for a recovery order: Part 8; claim form; trustee's consent; sterling equivalent | formalised | Main |
| 5.1–5.6     | Applications for property freezing, interim receiving and management receiving orders | formalised (5.2 linked to `Part25.Remedy.Section`) | Main |
| 5A          | Orders made before the claim                                  | formalised | Main |
| 5B.1–5B.3   | Exclusions for legal costs when the order is made             | formalised (£3,000) | Main |
| 6.1–6.2     | Directions to the interim or management receiver              | formalised | Main |
| 7.1–7.3A    | Variation and setting aside; evidence for an exclusion        | formalised | Main |
| 7A.1–7A.8   | Exclusions for legal costs: general                           | formalised | Main |
| 7B.1–7B.7   | Detailed assessment where a recovery order is made            | formalised (7B.5 compared with r 47.7 and r 47.14) | Main |
| 7C          | Register of external orders                                   | structural | Main |
| 7D.1–7D.5   | Applications for prohibition orders                           | formalised | Main |
| 7E.1–7E.3   | Exclusions when a prohibition order is made                   | formalised | Main |
| 7F.1–7F.2   | Directions to the management receiver                         | formalised | Main |
| 7G.1–7G.6   | Variation and setting aside of prohibition orders             | formalised | Main |
| 7H.1–7H.9   | Exclusions from prohibition orders: general                   | formalised | Main |
| 8.1–8.3     | How to apply for an order or warrant under Part 8 or the 2013 Order | formalised | Investigations |
| 9.1–9.3     | Confidentiality of court documents                            | formalised (9.3 linked to r 23.7(1)) | Investigations |
| 10.1–10.3   | Application notice, evidence and draft order                  | formalised | Investigations |
| 11.1        | Hearing in private                                            | formalised | Investigations |
| 12.1–12.4   | Variation or discharge of orders and warrants                 | formalised | Investigations |
| 12.5–12.10  | Management receiving orders with an interim freezing order    | formalised (`MROApplication`, with para 18.8) | Investigations |
| 13.1–13.5   | Production orders and orders to grant entry                   | formalised | Investigations |
| 14.1        | Omitted                                                       | omitted | Investigations |
| 14.2–14.9   | Search and seizure warrants                                   | formalised (14.4(6) period computed) | Investigations |
| 15.1–15.3   | Disclosure orders                                             | formalised | Investigations |
| 16.1–16.3   | Customer information orders                                   | formalised | Investigations |
| 17.1–17.3   | Account monitoring orders                                     | formalised | Investigations |
| 18.1–18.3   | Unexplained wealth orders                                     | formalised | Investigations |
| 18.4–18.10  | Interim freezing orders                                       | formalised | Investigations |
| 18.10A      | Application to extend the determination period                | formalised | Investigations |
| 18.11–18.19 | Exclusions from interim freezing orders                       | formalised (£3,000) | Investigations |
| Annex       | Example search and seizure warrant (PDF)                      | structural | Investigations |

Counts: 31 formalised, 0 partial, 3 structural, 1 omitted (para 14.1,
printed as "Omitted").

## Source check

Points in the text, Sections I to IIA (the points in Sections III and IV are
listed in `Investigations.lean`):

* [QA pdcivilrecovery-para1-5-9] Para 1.5(9) defines "management receiver"
  by reference to "the provisions listed in paragraph (4B)". Para 1.5 has no
  sub-paragraph (4B); the provisions are listed in para 1.5(10).
* [QA pdcivilrecovery-para1-5-11] Para 1.5 defines "management receiving
  order" twice: para 1.5(10) by Section (s 245E of the Act or the Order in
  Council for Section II, article 141I for Section IIA, s 362N for
  Section III), and para 1.5(11) as an order under s 245E of the Act only.
  Para 1.5(10)(a) also names "Article 150" of the Order in Council, where
  paras 1.2(d) and 5.3(3) name article 150A. Article 150 of S.I. 2005/3181
  restricts proceedings and remedies while a property freezing order has
  effect; the power to appoint a receiver is in article 150A(2).
* [QA pdcivilrecovery-para2-1] Paras 1.1 and 2.1 name Parts 5 and 8 of the
  Act and Parts 4A and 5 of the Order in Council. Neither names Part 1 of
  the 2013 Order, under which Sections III and IV provide for applications
  to the High Court, so para 2.1 sets no venue for those applications
  (`venue`).
* [QA pdcivilrecovery-quotes] Para 1.5(6) opens "the 2013 Order" with a
  single quotation mark and closes it with a double one; para 1.5(8) opens
  "interim receiving order" with two single quotation marks; paras 7.2B and
  7H.9 end with a closing quotation mark and a second full stop.
* [QA pdcivilrecovery-para7-3-3] Para 7.3(3) refers to a statement of assets
  "containing the information set out in paragraph 7H.3". The contents of a
  statement of assets for Section IIA are in para 7H.4; para 7H.3 is the bar
  on exclusions without one.
* [QA pdcivilrecovery-para7e-1] Paras 7E.1(2) and 7G.4(3), in Section IIA,
  and para 12.1C(3), in Section III, refer to para 7A.3 for the statement of
  assets. Section IIA has its own para 7H.4 and Section III its own
  para 18.14, each with a different limit on the use of the information,
  and para 7.3(3) treats those two paragraphs as the ones that apply to
  prohibition orders and interim freezing orders (`StatementOfAssets`).
* [QA pdcivilrecovery-para7h-1] Para 7H.1 begins "Subject to paragraph
  7H.2". Para 7A.1, on which it is modelled, is subject to para 7A.2, the
  bar on exclusions without a statement of assets; the Section IIA
  counterpart of that bar is para 7H.3, and para 7H.2 is the power to order
  an estimate of costs. Para 18.11 is likewise "Subject to paragraph 18.12",
  the power to order an estimate (`ExclusionRequest.mayMake`).
* [QA pdcivilrecovery-para7b-6] Para 7B.6 requires copies of exclusions from
  "property freezing orders or interim freezing orders"; para 7B.1 ties the
  costs to exclusions from property freezing orders, prohibition orders and
  interim receiving orders, and interim freezing orders are Part 8 orders
  (`HearingRequestDocs`).
* [QA pdcivilrecovery-para7b-2] Para 7B.2 reads "Parts 4 and 5 of the
  Regulations CPR, Part 47 as modified by Parts 4 and 5 of the Regulations".
* [QA pdcivilrecovery-para7d-2] Para 7D.2, in Section IIA on prohibition
  orders, disapplies r 23.10(2) and Sections I to V of Part 25 for
  "property freezing orders, interim receiving orders and management
  receiving orders", which para 5.2 already covers, and says nothing of
  prohibition orders.
* [QA pdcivilrecovery-para7g-5] Paras 7G.5 and 12.1D apply PD 44
  para 9.5(2)–(3) where a person "includes in evidence a statement of the
  costs" under para 7G.4(2) or 12.1C(2). Those paragraphs ask only for "an
  estimate of the costs which the person has incurred and will incur";
  para 7.3(2), the model for both, asks for a statement of costs incurred
  and an estimate of costs to come.
* [QA pdcivilrecovery-slips] Para 5.5A runs "does not apply; and(2)" into one
  line; para 6.1(2) reads "article 150C of under the Order in Council"; para
  7A.2 reads "has made , served and filed"; para 7D.3 reads "in the
  circumstances set out article 141E(1)".
* [QA pdcivilrecovery-contents] The contents table has no entry for the
  heading before para 12.5 ("Management receiving order in connection with
  an interim freezing order: application for directions"), and gives the
  Section III heading as "... civil recovery investigations and unexplained
  wealth orders and interim freezing orders ...", where the body reads
  "... civil recovery investigations, unexplained wealth orders and interim
  freezing orders ...".

Rules: r 23.10(2) and Part 25 are cited as current. Part 25 was substituted
from 6 April 2025 (S.I. 2025/106) in six Sections; "Sections I to V"
disapplies everything except Section VI (security for costs)
(`disappliedSections`). PD 44 para 9.5(2)–(3), PD 47 paras 5.2 and 5.5,
PD 69 paras 2.1, 4.1 and 4.2 and r 47.6(2) exist and say what is cited.
Articles 141D–141I, 145, 148, 150, 150A, 150C and 156 of the Order in
Council (S.I. 2005/3181, legislation.gov.uk) say what paras 4.5, 6.1, 7.2A,
7D.3, 7D.4, 7G.3 and 7H.7 cite them for; article 141E(4) is the duty to hear
those affected before a prohibition order is varied or set aside.

Periods: the two months of para 7B.5 are calendar months (r 2.10,
`Date.addMonths`). Money is in pence.
-/

namespace CPR
namespace PDCivilRecovery

open Date Part02 Calendar

/-! ## Para 1: scope and interpretation -/

/-- Para 1.5(1), (5), (6): the instruments under which applications are made. -/
inductive Instrument
  /-- The Proceeds of Crime Act 2002. -/
  | act
  /-- The Proceeds of Crime Act 2002 (External Requests and Orders) Order 2005. -/
  | orderInCouncil
  /-- The Proceeds of Crime Act 2002 (External Investigations) Order 2013. -/
  | order2013
  deriving DecidableEq, Repr

/-- The Sections of the practice direction. -/
inductive PDSection
  | I | II | IIA | III | IV
  deriving DecidableEq, Repr

/-- Para 1.5(4): the provision of the Act defining "enforcement authority"
for each Section: s 316 for Section II, s 362A(7) for Sections III and IV.
Section IIA uses the expression without a definition in para 1.5(4). -/
def enforcementAuthorityDefinedIn : PDSection → Option String
  | .II => some "s 316"
  | .III => some "s 362A(7)"
  | .IV => some "s 362A(7)"
  | _ => none

/-- Para 1.5(10): the provision under which a management receiving order is
made, by Section.

[QA pdcivilrecovery-para1-5-11] Para 1.5(11) defines the same expression as
an order under s 245E only; this definition follows para 1.5(10), and for
the Order in Council follows paras 1.2(d) and 5.3(3) (article 150A) rather
than para 1.5(10)(a) ("Article 150"). [QA pdcivilrecovery-para1-5-9]
Para 1.5(9) defines "management receiver" by these provisions, which it
calls "paragraph (4B)". -/
def managementReceivingOrderUnder : PDSection → Instrument → Option String
  | .II, .act => some "s 245E"
  | .II, .orderInCouncil => some "article 150A"
  | .IIA, .orderInCouncil => some "article 141I"
  | .III, .act => some "s 362N"
  | _, _ => none

/-- Under para 1.5(10), a Section IIA management receiving order can only be
one under the Order in Council, which para 1.5(11) would exclude. -/
theorem sectionIIA_mro : managementReceivingOrderUnder .IIA .act = none ∧
    managementReceivingOrderUnder .IIA .orderInCouncil = some "article 141I" := ⟨rfl, rfl⟩

/-! ## Section I: venue and pseudonyms -/

/-- Paras 2.1–2.2: the High Court applications and claims. -/
inductive Proceeding
  /-- A claim for a recovery order. -/
  | recoveryClaim
  /-- Interim proceedings preserving property that is the subject of a claim
  for a recovery order already issued. -/
  | interimAfterClaim
  /-- Any other application under Part 5 or Part 8 of the Act or Parts 4A
  and 5 of the Order in Council.

  [QA pdcivilrecovery-para2-1] Para 2.1 does not name Part 1 of the 2013
  Order, so an application under it for an order or warrant in connection
  with an external investigation is not within this case as printed. -/
  | otherApplication
  deriving DecidableEq, Repr

/-- Where proceedings are started or held. -/
inductive Venue
  | administrativeCourt
  | kbdCentralOffice
  deriving DecidableEq, Repr

/-- Paras 2.1–2.2: the venue. A claim for a recovery order is started in the
Central Office of the King's Bench Division; once it is issued, interim
proceedings preserving the property are transferred there by the
Administrative Court; everything else goes to the Administrative Court.
Para 2.3 keeps the High Court's general power to transfer. -/
def venue : Proceeding → Venue
  | .recoveryClaim => .kbdCentralOffice
  | .interimAfterClaim => .kbdCentralOffice
  | .otherApplication => .administrativeCourt

/-- Para 3.1: a member of staff of the relevant Director gives evidence under
a pseudonym (ss 449, 449A of the Act). -/
structure Pseudonym where
  /-- (1) the court is told that the witness is using a pseudonym. -/
  courtInformed : Bool
  /-- (2) a certificate under s 449(3) or 449A(3) is filed or produced. -/
  certificate : Bool
  deriving DecidableEq, Repr

def Pseudonym.complies (p : Pseudonym) : Bool := p.courtInformed && p.certificate

/-! ## Section II: claim for a recovery order (para 4) -/

/-- Para 4.3(2)(a): how an item of property is alleged to be held. -/
inductive PropertyKind
  | recoverable
  | associated
  deriving DecidableEq, Repr

/-- Para 4.3(2): what the claim form says of each item or description of
property. -/
structure PropertyItem where
  /-- (a) whether recoverable or associated property; `none` if not stated. -/
  kind : Option PropertyKind
  /-- (b)(i) who is alleged to hold it. -/
  holderStated : Bool
  /-- (b)(ii) where the holder cannot be identified, the steps taken. -/
  stepsStated : Bool
  deriving DecidableEq, Repr

def PropertyItem.complete (p : PropertyItem) : Bool :=
  p.kind.isSome && (p.holderStated || p.stepsStated)

/-- Para 4: a claim for a recovery order. -/
structure RecoveryClaim where
  /-- 4.1: made using the Part 8 procedure. -/
  part8 : Bool
  /-- 4.2: the claim is based on an external order. -/
  externalOrder : Bool
  /-- 4.2: it includes an application to register the external order. -/
  registrationSought : Bool
  /-- 4.3(1): the property is identified. -/
  propertyIdentified : Bool
  /-- 4.3(2): each item or description of property. -/
  items : List PropertyItem
  /-- 4.3(3): the matters relied on. -/
  matters : Bool
  /-- 4.3(4): details of the nominated trustee for civil recovery (s 267 of
  the Act, article 178 of the Order in Council). -/
  trusteeDetails : Bool
  /-- 4.3(5): a copy of the external order accompanies the claim form. -/
  copyExternalOrder : Bool
  /-- 4.4: the evidence includes the nominee's signed written consent. -/
  trusteeConsent : Bool
  /-- 4.5(1): the external order's sum is in a currency other than sterling. -/
  foreignCurrency : Bool
  /-- 4.5(2): funds in that currency held in the United Kingdom suffice. -/
  ukFundsSuffice : Bool
  /-- 4.5: the claim form or particulars state the sterling equivalent. -/
  sterlingStated : Bool
  deriving DecidableEq, Repr

/-- Para 4.5: the sterling equivalent is needed in a claim to register an
external order expressed in a foreign currency where UK funds in that
currency do not suffice. -/
def RecoveryClaim.needsSterling (c : RecoveryClaim) : Bool :=
  c.registrationSought && c.foreignCurrency && !c.ukFundsSuffice

/-- Paras 4.1–4.5 are met. -/
def RecoveryClaim.complete (c : RecoveryClaim) : Bool :=
  c.part8 && (!c.externalOrder || c.registrationSought) && c.propertyIdentified
    && c.items.all PropertyItem.complete && c.matters && c.trusteeDetails
    && (!c.registrationSought || c.copyExternalOrder) && c.trusteeConsent
    && (!c.needsSterling || c.sterlingStated)

/-- A claim based on an external order that does not seek its registration
never complies (para 4.2). -/
theorem external_needs_registration (c : RecoveryClaim) (h1 : c.externalOrder = true)
    (h2 : c.registrationSought = false) : c.complete = false := by
  simp [RecoveryClaim.complete, h1, h2]

/-! ## Section II: applications (paras 5–5A) -/

/-- The orders applied for in Sections II and IIA. -/
inductive Order
  | propertyFreezing
  | interimReceiving
  | managementReceiving
  | prohibition
  deriving DecidableEq, Repr

/-- Paras 5.2, 7D.2 (and 8.3, 18.5): the Sections of Part 25 that do not apply.
Part 25 has six Sections since 6 April 2025. -/
def disappliedSections : List Part25.Remedy.Section := [.I, .II, .III, .IV, .V]

/-- Only Section VI of Part 25 (security for costs) still applies to these
applications. -/
theorem only_security_for_costs (s : Part25.Remedy.Section) :
    s ∉ disappliedSections ↔ s = .VI := by
  cases s <;> simp [disappliedSections]

/-- Paras 5.2 and 7D.2, as printed: the orders for which r 23.10(2) and
Sections I to V of Part 25 are disapplied.

[QA pdcivilrecovery-para7d-2] Para 7D.2, in the Section on prohibition
orders, repeats para 5.2's list and does not name prohibition orders, so as
printed the disapplication does not apply to them. -/
def part25Disapplied : Order → Bool
  | .prohibition => false
  | _ => true

theorem prohibition_not_covered : part25Disapplied .prohibition = false := rfl

/-- Para 5.1 and 7D.1: the application is made to a High Court judge under
Part 23. -/
structure Application where
  order : Order
  toHighCourtJudge : Bool
  underPart23 : Bool
  /-- 5.3, 7D.3: the statutory circumstances for an application without
  notice exist (ss 245A(3), 246(3), 245E of the Act; articles 147(3),
  151(3), 150A(3) and 141E(1) of the Order in Council). -/
  withoutNoticeGroundsExist : Bool
  /-- The application is made without notice. -/
  withoutNotice : Bool
  deriving DecidableEq, Repr

/-- Paras 5.1, 5.3, 7D.1, 7D.3: the application is properly made. -/
def Application.proper (a : Application) : Bool :=
  a.toHighCourtJudge && a.underPart23 && (!a.withoutNotice || a.withoutNoticeGroundsExist)

/-- Para 5.4: the evidence for a property freezing order. -/
structure FreezingEvidence where
  grounds : Bool
  /-- (2) details of each item, with (a) an estimate of value and (b) the
  information in para 5.5(2). -/
  itemDetails : Bool
  valueEstimate : Bool
  para5_5_2Information : Bool
  deriving DecidableEq, Repr

def FreezingEvidence.complete (e : FreezingEvidence) : Bool :=
  e.grounds && e.itemDetails && e.valueEstimate && e.para5_5_2Information

/-- Paras 5.5, 5.5A and 7D.5: the enforcement authority's evidence for
appointing an interim or management receiver under Section II or IIA, under
Part 69 and PD 69. (Paras 12.5, 12.6 and 18.8, for Section III, are in
`Investigations.lean`.) -/
structure ReceiverEvidence where
  /-- The Section under which the application is made (II or IIA). -/
  pdSection : PDSection
  /-- The order sought is an interim receiving order (para 5.5) and not a
  management receiving order (paras 5.5A, 7D.5). -/
  interim : Bool
  /-- The PD 69 para 4.1 matters. Paras 5.5, 5.5A and 7D.5 apply PD 69 with
  modifications, none of which removes para 4.1, so they are required for
  every receiver; para 5.5(2) adds to them for an interim receiving order. -/
  pd69_4_1 : Bool
  /-- 5.5(2): for an interim receiving order, the kind of each item and the
  facts relied on, and for associated property who holds it or the steps
  taken. -/
  propertyAllegations : Bool
  /-- 5.5(3), 5.5A(2): a nominee identified, with the PD 69 para 4.2
  information. Under PD 69 para 4.2 this is "normally" required; here it is
  always required. -/
  nominee : Bool
  /-- 5.6: a draft of the order is filed with the application notice.
  Section IIA has no counterpart of para 5.6. -/
  draftOrder : Bool
  deriving DecidableEq, Repr

/-- The receiver evidence is complete. PD 69 para 2.1 (notice before
proceedings are started) does not apply. The draft order of para 5.6 is
required under Section II only. -/
def ReceiverEvidence.complete (e : ReceiverEvidence) : Bool :=
  e.pd69_4_1 && e.nominee && (e.pdSection == .IIA || e.draftOrder)
    && (!e.interim || e.propertyAllegations)

/-- A receiver application without a nominee never complies. -/
theorem nominee_always_required (e : ReceiverEvidence) (h : e.nominee = false) :
    e.complete = false := by
  simp [ReceiverEvidence.complete, h]

/-- A management receiving order application under Section IIA (para 7D.5)
is complete without a draft order; under Section II (para 5.6) it is not. -/
example : (ReceiverEvidence.mk .IIA false true false true false).complete = true := by decide
example : (ReceiverEvidence.mk .II false true false true false).complete = false := by decide

/-- Para 5A: an order made before a claim for a recovery order is started. -/
structure PreClaimOrder where
  /-- (1) the last day for starting the claim or applying to continue the
  order. -/
  periodEnds : Date
  /-- The day on which the claim was started or continuation sought, if any. -/
  actedOn : Option Date
  deriving DecidableEq, Repr

/-- Para 5A(2): the order is set aside if the authority does not act before
the end of the period. -/
def PreClaimOrder.setAside (o : PreClaimOrder) : Bool :=
  match o.actedOn with
  | none => true
  | some d => decide (o.periodEnds.num < d.num)

/-! ## Exclusions for legal costs (paras 5B, 7A, 7E, 7H) -/

/-- Paras 5B.1, 7E.1 (and 18.11): the normal ceiling of an initial exclusion,
in pence: £3,000. -/
def initialExclusionCap : Nat := 300000

/-- Paras 5B.1, 7E.1: the initial exclusion of `amount` pence is within the
normal ceiling. The court may exceed it ("will not normally exceed"). -/
def withinNormalCap (amount : Nat) : Bool := decide (amount ≤ initialExclusionCap)

/-- An application for an exclusion for legal costs, under Section II or IIA. -/
structure ExclusionRequest where
  /-- The exclusion is the initial one for the steps in para 5B.1 or 7E.1
  (advice, preparing a statement of assets, applying to vary or set aside). -/
  initialSteps : Bool
  /-- 7A.2, 7H.3: the person has made, served and filed a statement of
  assets. -/
  statementOfAssets : Bool
  /-- 7A.4, 7H.5: the court is satisfied the person has property outside the
  order from which to meet the costs. -/
  otherProperty : Bool
  deriving DecidableEq, Repr

/-- Paras 7A.2, 7A.4, 7H.3, 7H.5: the court may make the exclusion.

[QA pdcivilrecovery-para7h-1] Para 7H.1 is "Subject to paragraph 7H.2", the
power to order an estimate of costs. The bar modelled here for Section IIA
is that of para 7H.3, the counterpart of para 7A.2, to which para 7A.1 is
subject. -/
def ExclusionRequest.mayMake (r : ExclusionRequest) : Bool :=
  !r.otherProperty && (r.initialSteps || r.statementOfAssets)

/-- Paras 7A.4 and 7H.5: a person who has property outside the order from
which to meet the costs gets no exclusion, not even the initial one. -/
theorem other_property_bars (r : ExclusionRequest) (h : r.otherProperty = true) :
    r.mayMake = false := by
  simp [ExclusionRequest.mayMake, h]

/-- Paras 7A.2 and 7H.3: beyond the initial steps, no exclusion without a
statement of assets. -/
theorem needs_statement (r : ExclusionRequest) (h1 : r.initialSteps = false)
    (h2 : r.statementOfAssets = false) : r.mayMake = false := by
  simp [ExclusionRequest.mayMake, h1, h2]

/-- Para 7A.3, 7H.4: a statement of assets is a witness statement setting out
all property the maker owns, holds or controls or has an interest in, with
value, location and details.

[QA pdcivilrecovery-para7e-1] Paras 7E.1(2) and 7G.4(3) refer to para 7A.3
for a statement of assets under Section IIA, and para 12.1C(3) for one under
Section III, where paras 7H.4 and 18.14 are the paragraphs for those
Sections. The three paragraphs require the same contents and differ in the
purposes for which the information may be used. -/
structure StatementOfAssets where
  witnessStatement : Bool
  allProperty : Bool
  valueLocationDetails : Bool
  deriving DecidableEq, Repr

def StatementOfAssets.complete (s : StatementOfAssets) : Bool :=
  s.witnessStatement && s.allProperty && s.valueLocationDetails

/-- Para 7.3 (and 7G.4): the evidence for an exclusion. -/
structure ExclusionEvidence where
  /-- (1) the stages of proceedings. -/
  stages : Bool
  /-- (2) costs incurred and to be incurred for each stage. -/
  costs : Bool
  /-- (3) a statement of assets, unless one was filed before in the same
  proceedings and nothing material has changed. -/
  statement : Bool
  /-- A previous statement of assets is on file with no material change.

  [QA pdcivilrecovery-para7-3-3] Para 7.3(3) describes a previous Section IIA
  statement as one "containing the information set out in paragraph 7H.3";
  the information is in para 7H.4. -/
  previousStatement : Bool
  /-- (4) there is a previous exclusion for a stage in issue. -/
  previousExclusion : Bool
  /-- (4) why the costs will exceed it. -/
  explainsExcess : Bool
  /-- (5) whether the terms have been agreed with the enforcement authority. -/
  agreement : Bool
  deriving DecidableEq, Repr

def ExclusionEvidence.complete (e : ExclusionEvidence) : Bool :=
  e.stages && e.costs && (e.statement || e.previousStatement)
    && (!e.previousExclusion || e.explainsExcess) && e.agreement

/-- Para 7A.7: an exclusion for legal costs, in pence. -/
structure Exclusion where
  /-- (1)–(2): each stage and its maximum. -/
  stageMaxima : List Nat
  /-- (3): the total that may be released. -/
  total : Nat
  deriving DecidableEq, Repr

/-- Para 7A.8: a person whose costs for a stage, or in total, have exceeded or
will exceed the amount allowed should apply for a further exclusion or a
variation as soon as reasonably practicable. `costs` lists the costs per
stage, in the order of `stageMaxima`. -/
def Exclusion.shouldApply (x : Exclusion) (costs : List Nat) : Bool :=
  (List.zipWith (fun c m => decide (m < c)) costs x.stageMaxima).any id
    || decide (x.total < costs.foldl (· + ·) 0)

/-- Para 7A.5, 7H.6: the court normally refers questions of amount to a costs
judge. Structural. -/
def referToCostsJudge (questionOfAmount : Bool) : Bool := questionOfAmount

/-! ## Directions and variation (paras 6, 7, 7F, 7G) -/

/-- Paras 6.1, 7.1, 7F.1, 7G.1: who may apply. -/
inductive Applicant
  | enforcementAuthority
  | receiver
  | party
  | personAffected
  | other
  deriving DecidableEq, Repr

/-- Paras 6.1 and 7F.1: who may apply for directions to the receiver: the
receiver, any party to the proceedings (which includes the enforcement
authority) and any person affected by action taken or proposed by the
receiver. -/
def mayApplyForDirections : Applicant → Bool
  | .receiver => true
  | .party => true
  | .personAffected => true
  | .enforcementAuthority => true
  | .other => false

/-- Paras 7.1 and 7G.1: who may apply to vary or set aside a property
freezing, interim receiving, management receiving or prohibition order. -/
def mayApplyToVary : Applicant → Bool
  | .enforcementAuthority => true
  | .personAffected => true
  | _ => false

/-- Paras 7.2B, 7G.6: a Master or District Judge may vary or discharge an
order granted by any judge only with the consent of all the parties. -/
def masterMayVary (allPartiesConsent : Bool) : Bool := allPartiesConsent

/-- Paras 7.2A, 7G.3: before discharging or varying a property freezing or
prohibition order, the court gives the parties and anyone affected an
opportunity to be heard (s 245B(5) of the Act; articles 148(5), 141E of the
Order in Council). -/
abbrev mayDischargeOrVary (everyoneAffectedHeard : Bool) : Prop :=
  everyoneAffectedHeard = true

/-- Para 7.3A and 7G.5: PD 44 para 9.5(2)–(3) apply where the evidence
includes a statement of the costs incurred.

[QA pdcivilrecovery-para7g-5] Para 7G.4(2) asks only for "an estimate" of the
costs incurred, so under Section IIA the condition in para 7G.5 is read as
met by that estimate. -/
def pd44StatementApplies (costsIncurredInEvidence : Bool) : Bool := costsIncurredInEvidence

/-! ## Detailed assessment (para 7B) -/

/-- Para 7B.3(1)–(2): the paying and receiving parties in a civil recovery
assessment. -/
inductive CRParty
  /-- (1) the trustee for civil recovery is the paying party. -/
  | trustee
  /-- (2) the person whose costs the recovery order provides for is the
  receiving party. -/
  | person
  /-- (3) the enforcement authority or appropriate officer: a relevant person
  for r 47.6(2), with those in PD 47 para 5.5. -/
  | enforcementAuthority
  deriving DecidableEq, Repr

/-- Para 7B.3 in the terms of r 47.6: the role of each person. -/
def CRParty.toPart47 : CRParty → Part47.Participant
  | .trustee => .payingParty
  | .person => .receivingParty
  | .enforcementAuthority => .relevantPerson true

/-- The enforcement authority, once served with the notice of commencement,
is a party to the detailed assessment proceedings (r 47.6(3)). -/
theorem authority_is_party : (CRParty.toPart47 .enforcementAuthority).isParty = true := rfl

/-- Para 7B.5 (regulation 13(2) of the Regulations): the last day for
commencing detailed assessment proceedings, 2 months after the recovery
order. -/
def commencementDeadline (recoveryOrder : Date) : Date := recoveryOrder.addMonths 2

/-- Para 7B.5: the last day for requesting a detailed assessment hearing, 2
months after the period for commencing expires. -/
def hearingRequestDeadline (recoveryOrder : Date) : Date :=
  (commencementDeadline recoveryOrder).addMonths 2

/-- The r 47.7 and r 47.14(1) deadlines for an ordinary order made on the
same day: 3 months after the order, and 3 months after that. -/
def part47Timetable (order : Date) : Part47.Timetable := ⟨.judgment order none, none⟩

/-- Para 7B.6: documents accompanying the request for a hearing.

[QA pdcivilrecovery-para7b-6] Para 7B.6 names exclusions from "property
freezing orders or interim freezing orders"; the exclusions the costs relate
to are those of para 7B.1 (property freezing, prohibition and interim
receiving orders). The field covers every exclusion made to meet the costs
being assessed. -/
structure HearingRequestDocs where
  /-- Copies of all exclusions made to meet the costs being assessed. -/
  exclusions : Bool
  /-- Every estimate of costs filed in relation to such an exclusion. -/
  estimates : Bool
  deriving DecidableEq, Repr

def HearingRequestDocs.complete (h : HearingRequestDocs) : Bool := h.exclusions && h.estimates

/-- Para 7B.4: the receiving party also serves a statement of the date,
amount and source of every interim payment released under Part 3 of the
Regulations. Para 7B.7 (regulation 14): those payments are deducted from the
costs allowed, in pence. -/
def netCosts (allowed interimPayments : Nat) : Nat := allowed - interimPayments

/-! ## Section IIA: prohibition orders (paras 7D–7H) -/

/-- Para 7D.4: the evidence for a prohibition order confirms both matters. -/
structure ProhibitionEvidence where
  /-- (1) the property is relevant property identified in an external
  request. -/
  identifiedInRequest : Bool
  /-- (2) no proceedings have been taken in relation to it under Chapter 2 of
  Part 5 of the Order in Council. -/
  noChapter2Proceedings : Bool
  deriving DecidableEq, Repr

def ProhibitionEvidence.complete (e : ProhibitionEvidence) : Bool :=
  e.identifiedInRequest && e.noChapter2Proceedings

/-- Para 7H.8: an exclusion from a prohibition order specifies only a maximum
amount; para 7H.9 asks for a further exclusion once costs will exceed it. -/
def prohibitionShouldApply (maximum costs : Nat) : Bool := decide (maximum < costs)

/-! ## Dated examples -/

abbrev ymd := Date.ofYMD

/-- A recovery order made on Friday 15 January 2027: detailed assessment
proceedings must be commenced by 15 March 2027 and a hearing requested by
15 May 2027. For an ordinary order of the same date, r 47.7 and r 47.14(1)
give 15 April and 15 July 2027. -/
example : commencementDeadline (ymd 2027 1 15) = ymd 2027 3 15 := by decide
example : hearingRequestDeadline (ymd 2027 1 15) = ymd 2027 5 15 := by decide
example : (part47Timetable (ymd 2027 1 15)).commencementDeadline = ymd 2027 4 15 := by decide
example : (part47Timetable (ymd 2027 1 15)).hearingRequestDeadline = ymd 2027 7 15 := by decide

/-- A recovery order made on 31 December 2027: commence by 29 February 2028
(the last day of February) and request a hearing by 29 April 2028. -/
example : commencementDeadline (ymd 2027 12 31) = ymd 2028 2 29 := by decide
example : hearingRequestDeadline (ymd 2027 12 31) = ymd 2028 4 29 := by decide

/-- An initial exclusion of £3,000 is within the normal ceiling; £3,000.01 is
not. -/
example : withinNormalCap 300000 = true := by decide
example : withinNormalCap 300001 = false := by decide

/-- An exclusion allowing £5,000 and £7,000 for two stages and £12,000 in
total: if the costs of the first stage are £6,000, the person should apply. -/
example : Exclusion.shouldApply ⟨[500000, 700000], 1200000⟩ [600000, 0] = true := by decide
example : Exclusion.shouldApply ⟨[500000, 700000], 1200000⟩ [500000, 700000] = false := by decide

end PDCivilRecovery
end CPR
