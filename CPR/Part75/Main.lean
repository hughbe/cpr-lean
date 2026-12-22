import CPR.Part02.Time

/-!
# CPR Part 75: Traffic Enforcement

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/75> (stated to be up to
date to 14 December 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part75>
(page "Updated: Thursday, 1 October 2026"). Both include the amendments made by the Civil
Procedure (Amendment No. 2) Rules 2026 (S.I. 2026/817, in force
1 October 2026), which introduced "order for recovery", substituted
r 75.7(5)–(7) and replaced rr 75.9–75.11 by a new r 75.9.

| Rule | Subject | Status |
|---|---|---|
| r 75.1 | Scope (PD 75); definitions, incl. "relevant period" and "no relevant return to the warrant" | formalised |
| r 75.2 | Proceedings start at the Traffic Enforcement Centre, a deemed County Court office | formalised |
| r 75.3 | Request for registration: 14 days after the notice of the amount due; contents; registration; order for recovery; service within 15 days | formalised |
| r 75.4 | Electronic delivery of documents | formalised |
| r 75.5 | PD 75 sets out when a court officer may exercise the court's functions | structural |
| r 75.5A | Review of a court officer's decision: 14 days; when there is a hearing | formalised |
| r 75.6 | Rules applying to enforcement of specified debts | formalised |
| r 75.7 | Local authority warrant of control: request after the relevant period; 7 days to prepare; change of address; 12-month validity; r 84.5 applications | formalised |
| r 75.8 | Revocation of an order for recovery after a statutory declaration or witness statement | formalised |
| r 75.9 | Applications for charging, attachment of earnings, information and third party debt orders | formalised |
| r 75.10 | Further information required | revoked (S.I. 2026/817 r 25(7), 1 October 2026: rr 75.9–75.11 replaced by r 75.9) |
| r 75.11 | Combining requests | revoked (same) |

Counts: 9 formalised, 0 partial, 1 structural, 2 revoked (12 rule numbers).

## Statutory context modelled (not CPR text)

The "21-day period" and the out-of-time procedure are not in the rules: r
75.1(2)(d) defines the "relevant period" as whatever the applicable
enactment allows (or that period as extended). For penalty charges for road
traffic contraventions in England the enactment is the Civil Enforcement of
Road Traffic Contraventions (Approved Devices, Charging Guidelines and
General Provisions) (England) Regulations 2022 (S.I. 2022/71). As at
14 December 2026 the legislation.gov.uk text of those Regulations provides:

* reg 22: the authority may recover the increased charge as if payable under
  a county court order if the charge certificate is unpaid "within the
  period of 14 days beginning with" its service;
* reg 23(1)(c): a witness statement served "before the end of" 21 days
  "beginning with the date on which notice of the county court’s order is
  served on P", or such longer period as is allowed under reg 23(4);
* reg 23(3)–(4): a district judge may allow a longer period where it would be
  unreasonable to insist on the 21 days (the "out of time" application);
* reg 23(5)(a): the order is then deemed revoked.

The period length is a parameter (default 21) because other specified debts
(art 2 of the 1993 Order) and Wales have their own enactments.

## Differences between justice.gov.uk and legislation.gov.uk

* r 75.7 heading [QA r75-7-heading]: justice.gov.uk prints the heading
  "Warrant of execution" over the rule (its contents list says "Local
  authority warrant of control"); legislation.gov.uk has "Local authority
  warrant of control" (substituted on 6 April 2014 by S.I. 2014/407,
  r 35(f)(i)). No difference in the rule text (`WarrantRequest`).
* r 75.5: justice.gov.uk numbers the single sentence "(1)" [QA b3-part75].
* rr 75.10–75.11: shown on legislation.gov.uk as dotted lines (r 75.9 was
  substituted for rr 75.9–75.11 by S.I. 2026/817 r 25(7)); absent from the
  justice.gov.uk page. Both are correct [QA b3-part75].

## Points in the official text

* r 75.9(3)(b) [QA r75-9-3-b]: "certify that there has been no relevant
  return of the warrant of control", not the defined expression "no relevant
  return to the warrant" (r 75.1(2)(b)) (`WarrantOutcome.noRelevantReturn`,
  `PerOrderCertification`, `EnforcementApplication`).
* r 75.1(2)(b) [QA r75-1-2-b]: limb (i) names "the defendant" where the
  rest of the Part says "the respondent", and limb (ii) still says "goods
  seized" (`WarrantOutcome`).
* r 75.9(3)(d) [QA r75-9-3-d]: "certify that the period required before
  making the application has expired", a period that neither Part 75 nor
  Practice Direction 75 prescribes (`PerOrderCertification`,
  `RelevantPeriod.elapsed`, `periodCertifiable`).
-/

namespace CPR
namespace Part75

open Date Calendar Part02

/-! ## r 75.1: scope and interpretation -/

/-- r 75.1(2)(b): the three ways there can be "no relevant return to the
warrant".

[QA r75-1-2-b] Limb (i) speaks of "premises occupied by the defendant",
where the rest of the Part calls that person "the respondent" (r 75.1(2)(f)),
and limb (ii) of "goods seized", although S.I. 2026/817 r 25(2)(a)(i)
replaced "seize" with "take control of" in limb (i). Modelling choice: "the
defendant" is read as the respondent and "seized" as taken into control. -/
structure WarrantOutcome where
  /-- (i) the enforcement agent could not take control of goods because
  access was denied, or the goods had been removed. -/
  accessDeniedOrRemoved : Bool
  /-- (ii) goods seized are insufficient to satisfy the debt and the cost of
  enforcement. -/
  insufficientForDebt : Bool
  /-- (iii) the goods are insufficient to cover the cost of removal and sale. -/
  insufficientForCosts : Bool
  deriving DecidableEq, Repr

/-- r 75.1(2)(b): "no relevant return to the warrant". r 75.9(3)(b) uses "no
relevant return of the warrant of control" instead of the defined expression
[QA r75-9-3-b]; it is read as this definition. -/
def WarrantOutcome.noRelevantReturn (w : WarrantOutcome) : Bool :=
  w.accessDeniedOrRemoved || w.insufficientForDebt || w.insufficientForCosts

/-- r 75.1(2)(d): the relevant period for a statutory declaration or witness
statement: the period the applicable enactment allows, counted from service
of the order for recovery, or that period as extended. -/
structure RelevantPeriod where
  /-- The day the order for recovery (notice of the court's order) was served
  on the respondent. -/
  served : Date
  /-- The length of the period, in days counted *beginning with* the day of
  service (21 for England: reg 23(1)(c)(i) S.I. 2022/71). -/
  days : Nat := 21
  /-- The last day of any longer period allowed (r 75.1(2)(d)(ii); reg 23(4)). -/
  extendedTo : Option Date := none
  deriving DecidableEq, Repr

/-- The last day of the relevant period.

Modelling choice: a period "beginning with" a day includes that day (unlike
r 2.8's clear days), so 21 days beginning with service end on the 20th day
after service. An allowed longer period replaces the original. -/
def RelevantPeriod.lastDay (p : RelevantPeriod) : Date :=
  match p.extendedTo with
  | some e => e
  | none => p.served + (p.days - 1)

/-- A statement served on day `d` is within the relevant period. -/
abbrev RelevantPeriod.statementInTime (p : RelevantPeriod) (d : Date) : Prop :=
  p.served ≤ d ∧ d ≤ p.lastDay

/-- r 75.7(1)(c): the relevant period has elapsed on day `d`. Since 1 October
2026 r 75.7(1)(c) is the only rule that uses the defined "relevant period";
r 75.9(3)(d) speaks instead of "the period required before making the
application" [QA r75-9-3-d]. -/
abbrev RelevantPeriod.elapsed (p : RelevantPeriod) (d : Date) : Prop :=
  p.lastDay < d

/-- Without an extension, the English period runs to the 20th day after
service of the order for recovery. -/
theorem lastDay_default (s : Date) : ({ served := s } : RelevantPeriod).lastDay = s + 20 := rfl

/-! ## r 75.2: the Centre -/

/-- Where proceedings are started. -/
inductive Office
  | trafficEnforcementCentre
  | civilNationalBusinessCentre
  | hearingCentre (name : String)
  deriving DecidableEq, Repr

/-- r 75.2(1): proceedings under this Part must be started in the Centre. -/
abbrev properlyStarted (o : Office) : Prop := o = .trafficEnforcementCentre

/-- r 75.2(2): for its functions the Centre is deemed an office of the County
Court and its officers act as County Court officers. -/
def Office.deemedCountyCourt : Office → Bool
  | _ => true

/-! ## r 75.3: request for registration -/

/-- r 75.3(1)–(2): the request. -/
structure Request where
  /-- (1) in the appropriate form, scheduling the amount claimed. -/
  appropriateForm : Bool
  /-- (2)(a)(ii) the date the notice of the amount due was served. -/
  noticeServed : Date
  /-- The day the request is filed. -/
  filed : Date
  /-- (2)(a)(iii) the number of the notice. -/
  noticeNumber : Bool
  /-- (2)(a)(iv) certifies that the amount remains unpaid. -/
  unpaid : Bool
  /-- (2)(b) the grounds stated in the notice (e.g. by contravention code). -/
  grounds : Bool
  /-- (2)(c) respondent's name, title and address; vehicle registration
  number; authority's address for service; court fee; PD 75 matters. -/
  particulars : Bool
  deriving DecidableEq, Repr

/-- r 75.3(2)(a)(i): 14 days have elapsed since service of the notice of the
amount due.

Modelling choice: read with r 2.8 as at least 14 clear days after service,
so the request may be filed on the 15th day after service. -/
abbrev fourteenDaysElapsed (cal : Calendar) (served filed : Date) : Prop :=
  atLeastDaysAfter cal 14 served filed

abbrev Request.meetsRequirements (cal : Calendar) (r : Request) : Prop :=
  r.appropriateForm = true ∧ fourteenDaysElapsed cal r.noticeServed r.filed ∧
    r.noticeNumber = true ∧ r.unpaid = true ∧ r.grounds = true ∧ r.particulars = true

/-- r 75.3(3): on a compliant request the court officer "will order" that the
amount be recoverable as if under a County Court order, by registering it.
Registration is a duty, not a discretion. -/
def officerRegisters (cal : Calendar) (r : Request) : Bool := decide (r.meetsRequirements cal)

/-- r 75.3(2)(a)(i): the request can be filed no earlier than 15 days after
the notice of the amount due was served. -/
theorem request_not_before_day_15 (cal : Calendar) (r : Request) (h : r.meetsRequirements cal) :
    r.noticeServed.num + 15 ≤ r.filed.num :=
  (atLeastDaysAfter_long cal (by decide) _ _).mp h.2.1

/-- r 75.3(2)(a)(i) is at least as strict as reg 22 of S.I. 2022/71, whose
14 days "beginning with" service end on the 13th day after service, so a
compliant request is never filed while the statutory payment period runs. -/
theorem request_after_statutory_period (cal : Calendar) (r : Request) (h : r.meetsRequirements cal) :
    r.noticeServed.num + 13 < r.filed.num := by
  have := request_not_before_day_15 cal r h
  omega

/-- r 75.3(4): the order for recovery drawn up by the authority. -/
structure OrderForRecovery where
  /-- (4)(a) the date by which the respondent must comply or file a
  statutory declaration or witness statement. -/
  complianceDate : Option Date
  /-- (4)(b) a form of statutory declaration or witness statement attached. -/
  formAttached : Bool
  deriving DecidableEq, Repr

abbrev OrderForRecovery.wellFormed (o : OrderForRecovery) : Prop :=
  o.complianceDate.isSome = true ∧ o.formAttached = true

/-- r 75.3(5): the order (with the form) must be served under Part 6 "within
15 days of the date on which the request is registered by the court".

Modelling choice: "within 15 days of" is read as "within 15 days after", so
the last day is the 15th day after the day of registration. -/
abbrev orderServedInTime (cal : Calendar) (registered served : Date) : Prop :=
  withinDaysAfter cal 15 registered served

theorem orderServedInTime_iff (cal : Calendar) (registered served : Date) :
    orderServedInTime cal registered served ↔
      registered.num ≤ served.num ∧ served.num ≤ registered.num + 15 :=
  withinDaysAfter_long cal (by decide) registered served

/-! ## r 75.4: electronic delivery -/

/-- r 75.4(1): a requirement to file a document other than the request is
satisfied by delivering its information in computer-readable form. The
request itself must be filed. -/
def electronicDeliverySuffices (isRequest : Bool) : Bool := !isRequest

/-- r 75.4(2): information about several cases may be combined. -/
def mayCombineCases : Bool := true

/-- r 75.4(3): a requirement to produce a document is satisfied by the
original or by "a copy of the document … produced from computer records". -/
def productionSatisfied (originalProduced copyFromComputerRecords : Bool) : Bool :=
  originalProduced || copyFromComputerRecords

/-- r 75.4(3): a copy produced from computer records is enough. -/
theorem computer_copy_suffices (o : Bool) : productionSatisfied o true = true := by
  cases o <;> rfl

/-! ## r 75.5 and r 75.5A: court officers and review -/

/-- r 75.5A(2): a request to review a court officer's decision must be made
within 14 days of service of the decision.

Modelling choice: "within 14 days of" is read as "within 14 days after". -/
abbrev reviewInTime (cal : Calendar) (decisionServed requested : Date) : Prop :=
  withinDaysAfter cal 14 decisionServed requested

/-- r 75.5A(3)–(4): whether the review is determined at a hearing.
`longerPeriodDecision` marks a decision on an application for a longer
period to file a statutory declaration or witness statement. -/
def reviewHearing (longerPeriodDecision partyRequests courtOrders courtDirects : Bool) : Bool :=
  if longerPeriodDecision then courtDirects else partyRequests || courtOrders

/-- r 75.5A(4): on a review of an out-of-time decision, the requesting
party cannot obtain a hearing just by asking. -/
theorem longerPeriod_request_alone_no_hearing (courtOrders : Bool) :
    reviewHearing true true courtOrders false = false := rfl

/-- r 75.5A(3)(a): on any other review, asking for a hearing is enough. -/
theorem ordinary_request_gets_hearing (courtOrders courtDirects : Bool) :
    reviewHearing false true courtOrders courtDirects = true := rfl

/-! ## r 75.6: enforcement of specified debts -/

/-- The provisions of the Rules applied to specified debts. -/
inductive Applied
  | part (n : Nat)
  | rule (r : String)
  deriving DecidableEq, Repr

/-- r 75.6: subject to the 1993 Order, Parts 70 to 73, rr 83.2 and 83.4 and
Part 89 apply (para (b) was omitted in 2014). -/
def appliedRules : List Applied :=
  [.part 70, .part 71, .part 72, .part 73, .rule "83.2", .rule "83.4", .part 89]

/-- Charging orders (Part 73) are available for specified debts. -/
theorem part73_applies : Applied.part 73 ∈ appliedRules := by decide

/-! ## r 75.7: local authority warrant of control -/

/-- r 75.7(1): the request for a warrant. The rule is headed "Local authority
warrant of control"; justice.gov.uk heads it "Warrant of execution"
[QA r75-7-heading]. -/
structure WarrantRequest where
  amountCertified : Bool
  /-- (1)(b) the date of service of the order for recovery. -/
  orderServed : Date
  filed : Date
  deriving DecidableEq, Repr

/-- r 75.7(1)(c): the authority must certify that the relevant period has
elapsed; a request is proper only if it has. -/
abbrev WarrantRequest.proper (w : WarrantRequest) (p : RelevantPeriod) : Prop :=
  w.amountCertified = true ∧ p.served = w.orderServed ∧ p.elapsed w.filed

/-- r 75.7(1)(c): without an extension, no warrant can be requested before
the 21st day after service of the order for recovery. -/
theorem warrant_not_before_day_21 (w : WarrantRequest) (p : RelevantPeriod)
    (hd : p.days = 21) (he : p.extendedTo = none) (h : w.proper p) :
    w.orderServed.num + 21 ≤ w.filed.num := by
  obtain ⟨-, hs, hel⟩ := h
  simp only [RelevantPeriod.elapsed, RelevantPeriod.lastDay, he, hd, Date.lt_iff,
    Date.add_num] at hel
  rw [← hs]
  omega

/-- Taken together, the time limits mean that a warrant can never be
requested earlier than 36 days after service of the notice of the amount due
(15 days before the request, then 21 days from service of the order for
recovery). -/
theorem warrant_not_before_day_36 (cal : Calendar) (r : Request) (h : r.meetsRequirements cal)
    (registered : Date) (hreg : r.filed ≤ registered) (w : WarrantRequest)
    (hs : registered ≤ w.orderServed) (p : RelevantPeriod) (hd : p.days = 21)
    (he : p.extendedTo = none) (hw : w.proper p) :
    r.noticeServed.num + 36 ≤ w.filed.num := by
  have h1 := request_not_before_day_15 cal r h
  have h2 := warrant_not_before_day_21 w p hd he hw
  simp only [Date.le_iff] at hreg hs
  omega

/-- r 75.7(3): the authority must prepare the warrant within 7 days of the
sealing of the request (read as "within 7 days after"). -/
abbrev warrantPreparedInTime (cal : Calendar) (sealed prepared : Date) : Prop :=
  withinDaysAfter cal 7 sealed prepared

/-- r 75.7(4): no payment under a warrant is made to the court. -/
def paymentToCourt : Bool := false

/-- r 75.7(5)–(6): after a change of address, the warrant remains valid if a
new notice of enforcement (reg 7 Taking Control of Goods Regulations 2013)
is given, but only for the rest of the 12 months beginning with the date of
issue.

Modelling choice: 12 months "beginning with" the issue date end on the day
before the corresponding date 12 months later or, where there is no
corresponding date (issue on 29 February), on the last day of the later
month (`Date.lastDayOfMonthsBeginning`). -/
def warrantLastValidDay (issued : Date) : Date := Date.lastDayOfMonthsBeginning issued 12

abbrev validAfterMove (issued : Date) (newNoticeGiven : Bool) (d : Date) : Prop :=
  newNoticeGiven = true ∧ d ≤ warrantLastValidDay issued

/-- r 75.7(5): without a fresh notice of enforcement the warrant does not
remain valid after a change of address. -/
theorem move_needs_new_notice (issued d : Date) : ¬ validAfterMove issued false d := by
  rintro ⟨h, -⟩; cases h

/-- r 75.7(7): applications under r 84.5 on an authority's warrant go to the
Centre and are decided by a District Judge. -/
def r84_5Venue : Office := .trafficEnforcementCentre

/-! ## Out-of-time statements and r 75.8: revocation -/

/-- An application for a longer period (reg 23(3)–(4) S.I. 2022/71). The
power exists where it would be unreasonable to insist on the 21 days. -/
abbrev mayAllowLongerPeriod (unreasonableToInsist : Bool) : Prop := unreasonableToInsist = true

/-- The respondent's statutory declaration or witness statement. -/
structure Statement where
  served : Date
  /-- It states one (and only one) of the statutory grounds (reg 23(2)). -/
  validGround : Bool
  deriving DecidableEq, Repr

/-- reg 23(5)(a) S.I. 2022/71, r 75.8: the order for recovery is deemed
revoked by a valid statement served within the relevant period (as
extended). -/
abbrev deemedRevoked (p : RelevantPeriod) (s : Statement) : Prop :=
  s.validGround = true ∧ p.statementInTime s.served

/-- r 75.8(a)–(c): the consequences of revocation. -/
structure RevocationSteps where
  /-- (a) the court serves a copy of the statement on the authority. -/
  courtServesCopy : Bool
  /-- (b) any warrant of control issued under the order ceases to have
  effect. -/
  warrantCeases : Bool
  /-- (c) the authority informs any enforcement agent, as soon as possible. -/
  agentInformed : Bool
  deriving DecidableEq, Repr

def revocationSteps (revoked : Bool) : RevocationSteps := ⟨revoked, revoked, revoked⟩

/-- r 75.8(b): once the order is revoked no warrant under it has effect. -/
theorem revoked_warrant_ceases (p : RelevantPeriod) (s : Statement) [Decidable (deemedRevoked p s)]
    (h : deemedRevoked p s) : (revocationSteps (decide (deemedRevoked p s))).warrantCeases = true := by
  simp [revocationSteps, h]

/-- A respondent who serves a valid statement within the relevant period
always does so before any proper warrant request (r 75.7(1)(c)). -/
theorem statement_precedes_warrant (p : RelevantPeriod) (s : Statement) (w : WarrantRequest)
    (hr : deemedRevoked p s) (hw : w.proper p) : s.served < w.filed := by
  obtain ⟨-, -, h1⟩ := hr
  obtain ⟨-, -, h2⟩ := hw
  simp only [RelevantPeriod.elapsed, Date.lt_iff, Date.le_iff] at h1 h2 ⊢
  omega

/-- A statement served out of time, after the 21 days, revokes the order only
if a longer period covering it has been allowed. -/
theorem late_statement_needs_extension (p : RelevantPeriod) (s : Statement)
    (hd : p.days = 21) (hlate : p.served.num + 20 < s.served.num) (hr : deemedRevoked p s) :
    ∃ e, p.extendedTo = some e ∧ s.served ≤ e := by
  obtain ⟨-, -, h⟩ := hr
  cases he : p.extendedTo with
  | none =>
    simp only [RelevantPeriod.lastDay, he, hd, Date.le_iff, Date.add_num] at h
    omega
  | some e =>
    simp only [RelevantPeriod.lastDay, he] at h
    exact ⟨e, rfl, h⟩

/-! ## r 75.9: applications for other enforcement orders -/

/-- r 75.9(1): the orders an authority may apply for through the Centre. -/
inductive OrderSought
  | chargingOrder
  | attachmentOfEarnings
  | orderToObtainInformation
  | thirdPartyDebtOrder
  deriving DecidableEq, Repr

/-- r 75.9(5): where the Centre sends the application before issue. -/
def OrderSought.sentTo : OrderSought → Office
  | .chargingOrder | .attachmentOfEarnings => .civilNationalBusinessCentre
  | .orderToObtainInformation | .thirdPartyDebtOrder => .hearingCentre "appropriate County Court hearing centre"

/-- r 75.9(5)(a), consistent with r 73.3(2): a charging order application on
a traffic debt goes to the CNBC. -/
theorem charging_order_to_cnbc : OrderSought.chargingOrder.sentTo = .civilNationalBusinessCentre := rfl

/-- r 75.9(3): what the authority must provide for each order for recovery
covered by the application. -/
structure PerOrderCertification where
  respondent : String
  /-- Enforcement by taking control of goods was attempted. -/
  controlAttempted : Bool
  /-- (a) the reason why no attempt was made. -/
  reasonGiven : Bool
  /-- (b) "certify that there has been no relevant return of the warrant of
  control". [QA r75-9-3-b] The rule does not use the expression defined in
  r 75.1(2)(b), "no relevant return to the warrant"; the old rr 75.9(b) and
  75.10(ii) read "no relevant return to the local authority warrant of
  control". Modelling choice: read as the defined expression
  (`WarrantOutcome.noRelevantReturn`). -/
  noRelevantReturnCertified : Bool
  /-- (c) the date on which the order for recovery was served. -/
  serviceDateGiven : Bool
  /-- (d) "certify that the period required before making the application has
  expired". [QA r75-9-3-d] Neither Part 75 nor Practice Direction 75
  prescribes a period that must pass before an application for a charging
  order, attachment of earnings order, order to obtain information or third
  party debt order. The old r 75.9(d) and r 75.10(iv), and r 75.7(1)(c) for
  the same certificate, read "certify that the relevant period has elapsed".
  See `periodCertifiable` for the two readings. -/
  periodExpiredCertified : Bool
  deriving DecidableEq, Repr

/-- The two readings of "the period required before making the application"
in r 75.9(3)(d). -/
inductive PeriodReading
  /-- As written: no period is prescribed, so the certificate can always be
  given. -/
  | literal
  /-- As the old r 75.9(d) and r 75.7(1)(c) read: the relevant period
  (r 75.1(2)(d)) has elapsed. -/
  | relevantPeriod
  deriving DecidableEq, Repr

/-- [QA r75-9-3-d] Whether the r 75.9(3)(d) certificate can be given truthfully on
day `d`, on each reading. -/
def periodCertifiable : PeriodReading → RelevantPeriod → Date → Bool
  | .literal, _, _ => true
  | .relevantPeriod, p, d => decide (p.elapsed d)

abbrev PerOrderCertification.complete (c : PerOrderCertification) : Prop :=
  (c.controlAttempted = false → c.reasonGiven = true) ∧ c.noRelevantReturnCertified = true ∧
    c.serviceDateGiven = true ∧ c.periodExpiredCertified = true

/-- An application under r 75.9. -/
structure EnforcementApplication where
  /-- r 75.9(1): one kind of order per application. -/
  orders : List OrderSought
  /-- r 75.9(2): the orders for recovery covered. -/
  covered : List PerOrderCertification
  /-- r 75.9(4): where several orders for recovery are covered, the
  information is in the form specified in PD 75. -/
  pdForm : Bool
  deriving DecidableEq, Repr

/-- r 75.9(1)–(4): a properly constituted application. -/
abbrev EnforcementApplication.proper (a : EnforcementApplication) : Prop :=
  a.orders.length = 1 ∧ a.covered ≠ [] ∧
    (∀ c ∈ a.covered, c.complete) ∧
    (∀ c ∈ a.covered, ∀ c' ∈ a.covered, c.respondent = c'.respondent) ∧
    (1 < a.covered.length → a.pdForm = true)

/-- r 75.9(1): a single application cannot seek both a charging order and a
third party debt order. -/
theorem one_order_per_application (a : EnforcementApplication)
    (h : a.orders = [.chargingOrder, .thirdPartyDebtOrder]) : ¬ a.proper := by
  rintro ⟨hl, -⟩; rw [h] at hl; cases hl

/-- r 75.9(2): orders for recovery against different respondents cannot be
combined. -/
theorem no_combining_respondents (a : EnforcementApplication) (c c' : PerOrderCertification)
    (hc : c ∈ a.covered) (hc' : c' ∈ a.covered) (hne : c.respondent ≠ c'.respondent) :
    ¬ a.proper := by
  rintro ⟨-, -, -, h, -⟩; exact hne (h c hc c' hc')

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Where the charge certificate (notice of the amount due) is served on
Monday 5 January 2026, the request may be filed from Tuesday 20 January,
not on 19 January. -/
example : fourteenDaysElapsed ew (ymd 2026 1 5) (ymd 2026 1 20) := by decide
example : ¬ fourteenDaysElapsed ew (ymd 2026 1 5) (ymd 2026 1 19) := by decide

/-- Where the amount is registered on Thursday 22 January 2026, the order
for recovery must be served by Friday 6 February 2026. -/
example : orderServedInTime ew (ymd 2026 1 22) (ymd 2026 2 6) := by decide
example : ¬ orderServedInTime ew (ymd 2026 1 22) (ymd 2026 2 7) := by decide

/-- Where the order for recovery is served on Monday 26 January 2026, the
21 days beginning with that day end on Sunday 15 February, and a warrant may
be requested from Monday 16 February. -/
def exPeriod : RelevantPeriod := { served := ymd 2026 1 26 }

example : exPeriod.lastDay = ymd 2026 2 15 := by decide
example : exPeriod.statementInTime (ymd 2026 2 15) := by decide
example : ¬ exPeriod.statementInTime (ymd 2026 2 16) := by decide
example : (⟨true, ymd 2026 1 26, ymd 2026 2 16⟩ : WarrantRequest).proper exPeriod := by decide
example : ¬ (⟨true, ymd 2026 1 26, ymd 2026 2 15⟩ : WarrantRequest).proper exPeriod := by decide

/-- [QA r75-9-3-d] The readings of r 75.9(3)(d) differ. With the same order
for recovery, an application on Tuesday 27 January 2026, the day after
service, can be certified on the literal reading but not on the relevant
period reading, under which the first possible day is Monday 16 February. -/
example : periodCertifiable .literal exPeriod (ymd 2026 1 27) = true ∧
    periodCertifiable .relevantPeriod exPeriod (ymd 2026 1 27) = false ∧
    periodCertifiable .relevantPeriod exPeriod (ymd 2026 2 16) = true := by decide

/-- The respondent was abroad and serves a witness statement (that the
penalty was paid) out of time, on 20 February 2026, after the district judge
has allowed a longer period to 31 March 2026. The order is revoked; without
the extension it would not be. -/
example : deemedRevoked { exPeriod with extendedTo := some (ymd 2026 3 31) } ⟨ymd 2026 2 20, true⟩ := by
  decide
example : ¬ deemedRevoked exPeriod ⟨ymd 2026 2 20, true⟩ := by decide

/-- Where the request is sealed on Tuesday 17 February 2026, the warrant must
be prepared by Tuesday 24 February. If it is issued that day, it remains
valid after a change of address (with a new notice of enforcement) until
Tuesday 23 February 2027. -/
example : warrantPreparedInTime ew (ymd 2026 2 17) (ymd 2026 2 24) := by decide
example : ¬ warrantPreparedInTime ew (ymd 2026 2 17) (ymd 2026 2 25) := by decide
example : warrantLastValidDay (ymd 2026 2 24) = ymd 2027 2 23 := by decide
example : validAfterMove (ymd 2026 2 24) true (ymd 2027 2 23) := by decide
example : ¬ validAfterMove (ymd 2026 2 24) true (ymd 2027 2 24) := by decide

/-- r 75.5A: for a court officer's decision served on Thursday 1 October
2026, the review must be requested by Thursday 15 October. -/
example : reviewInTime ew (ymd 2026 10 1) (ymd 2026 10 15) := by decide
example : ¬ reviewInTime ew (ymd 2026 10 1) (ymd 2026 10 16) := by decide

end Part75
end CPR
