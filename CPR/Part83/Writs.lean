import CPR.Part83.Main
import CPR.Part40.Rest

/-!
# CPR Part 83 (continued): writs (Section III) and warrants (Section IV)

This file covers rules 83.9 to 83.29. The rule-status table for the whole
Part, the sources and the differences between them are in
`CPR/Part83/Main.lean`.
-/

namespace CPR
namespace Part83

open Date Part02

/-! ## r 83.9: issue of writs of execution and writs of control -/

/-- Where the proceedings are. -/
inductive Location
  | districtRegistry
  | principalRegistryFamily
  /-- Admiralty or commercial proceedings not in a District Registry. -/
  | admiraltyOrCommercial
  /-- Any other part of the Business and Property Division. -/
  | otherBusinessAndProperty
  | other
  deriving DecidableEq, Repr

inductive Office
  | thatDistrictRegistry
  | principalRegistry
  | admiraltyAndCommercialRegistry
  | rollsBuilding
  | centralOffice
  deriving DecidableEq, Repr

/-- r 83.9(1): the appropriate office for issue. -/
def appropriateOffice : Location → Office
  | .districtRegistry => .thatDistrictRegistry
  | .principalRegistryFamily => .principalRegistry
  | .admiraltyOrCommercial => .admiraltyAndCommercialRegistry
  | .otherBusinessAndProperty => .rollsBuilding
  | .other => .centralOffice

/-- What is presented when a writ is taken to be sealed (r 83.9(3)–(5A)). -/
structure SealingRequest where
  /-- (3)–(4) a request filed and signed by the person entitled (in person)
  or by or for that person's solicitor. -/
  requestFiledAndSigned : Bool
  /-- (5)(a)(i) the judgment or order, or an office copy. -/
  judgmentProduced : Bool
  /-- (5A) a writ of possession to enforce a notice under s 33D Immigration
  Act 2014... -/
  immigrationNoticeCase : Bool
  /-- ...for which a copy of that notice is filed instead of the judgment. -/
  noticeCopyFiled : Bool
  /-- Whether permission was required (r 83.2 or otherwise). -/
  permissionRequired : Bool
  /-- (5)(a)(ii) the order granting permission, or evidence of it. -/
  permissionProduced : Bool
  /-- (5)(a)(iii) judgment in default of acknowledgment against a State. -/
  againstStateInDefault : Bool
  /-- Evidence of service on the State under r 40.10 and that the judgment
  has taken effect. -/
  stateServiceEvidence : Bool
  /-- (5)(b) any period for payment or performance has expired. -/
  periodExpired : Bool
  deriving DecidableEq, Repr

/-- **r 83.9(5)**: whether the court officer may seal the writ. r 83.9(2):
issue takes place on sealing; r 83.9(6): the writ bears that date. -/
def SealingRequest.maySeal (r : SealingRequest) : Bool :=
  r.requestFiledAndSigned
    && (if r.immigrationNoticeCase then r.noticeCopyFiled else r.judgmentProduced)
    && (!r.permissionRequired || r.permissionProduced)
    && (!r.againstStateInDefault || r.stateServiceEvidence)
    && r.periodExpired

/-- A writ needing permission is never sealed without the permission order
(or evidence of it). -/
theorem no_seal_without_permission (r : SealingRequest) (h1 : r.permissionRequired = true)
    (h2 : r.permissionProduced = false) : r.maySeal = false := by
  simp [SealingRequest.maySeal, h1, h2]

/-- A writ may not be sealed while the time for payment under the judgment
is still running. -/
theorem no_seal_before_time (r : SealingRequest) (h : r.periodExpired = false) :
    r.maySeal = false := by
  simp [SealingRequest.maySeal, h]

/-! ## rr 83.10 and 83.18: description of parties -/

/-- r 83.10(2), r 83.18(2): where the name or address in the request differs
from the judgment and the creditor's witness statement satisfies the court
officer, the party is described as "CD of [name and address as given in the
request] suing [or sued] as AD of [name and address in the judgment or
order]". Otherwise the judgment description stands.

[QA r83-10-1-b-r83-23-2] r 83.10(1) lists "(a) a writ of control; (b) writ of
delivery." without the article in (b); r 83.18(1) has "(a) a warrant of
control; (b) a warrant of delivery." r 83.23(2) reads "Except where an act
or rule provides otherwise", with a lower-case "act". -/
def describeParty (inRequest inJudgment : String) (isCreditor officerSatisfied : Bool) : String :=
  if inRequest = inJudgment || !officerSatisfied then inJudgment
  else s!"{inRequest} {if isCreditor then "suing" else "sued"} as {inJudgment}"

example : describeParty "Jane Smith of 1 New Road" "Jane Brown of 9 Old Lane" false true
    = "Jane Smith of 1 New Road sued as Jane Brown of 9 Old Lane" := by decide

/-! ## r 83.11: writs relating to ecclesiastical property -/

/-- r 83.11(2)–(3): after the writ of control and its return are filed, a
writ relating to ecclesiastical property may issue if the return shows the
debtor has no goods in the officer's district but is the incumbent of a
named benefice. r 83.11(4): directed to the bishop of the diocese. -/
def ecclesiasticalWritAvailable (noGoodsInDistrict incumbentOfBenefice writAndReturnFiled : Bool) :
    Bool :=
  noGoodsInDistrict && incumbentOfBenefice && writAndReturnFiled

/-! ## r 83.12: sale otherwise than by auction -/

/-- r 83.12(2): who may apply. -/
inductive SaleApplicant
  | executionCreditor
  | judgmentDebtor
  | enforcementOfficer
  | other
  deriving DecidableEq, Repr

def saleApplicant : SaleApplicant → Bool
  | .other => false
  | _ => true

/-- r 83.12(6): the application notice must be served not less than 3 days
before the hearing; being 5 days or fewer, r 2.8(4) excludes weekends and
holidays. -/
abbrev saleNoticeOk (cal : Calendar) (hearing served : Date) : Prop :=
  atLeastDaysBefore cal 3 hearing served

/-- For a hearing on Monday 11 January 2027, service on Wednesday 6 January
leaves only Thursday and Friday as clear days, because the weekend does not
count, so it is too late.
Service on Tuesday 5 January is in time. -/
example : ¬ saleNoticeOk Calendar.englandWales (ofYMD 2027 1 11) (ofYMD 2027 1 6) ∧
    saleNoticeOk Calendar.englandWales (ofYMD 2027 1 11) (ofYMD 2027 1 5) := by decide

/-! ## r 83.13: possession of land in the High Court -/

/-- r 83.13(1): the means of enforcement. -/
inductive PossessionMeans
  | writOfPossession
  | contemptUnderPart81
  /-- Only where no contempt proceedings are brought. -/
  | sequestration
  deriving DecidableEq, Repr

def possessionMeansAvailable (contemptBrought : Bool) : PossessionMeans → Bool
  | .sequestration => !contemptBrought
  | _ => true

/-- **r 83.13(3), r 83.26(11)**: a writ or warrant of possession against a
trespasser issued after the expiry of 3 months from the date of the order
needs permission.

Modelling choice: the 3 months expire at the end of the corresponding date
3 months later, so permission is needed from the following day. -/
def trespasserNeedsPermission (order issue : Date) : Bool :=
  decide ((order.addMonths 3).num < issue.num)

/-- Order of 10 January 2027: a writ on 10 April 2027 needs no permission;
one on 11 April 2027 does. -/
example : trespasserNeedsPermission (ofYMD 2027 1 10) (ofYMD 2027 4 10) = false ∧
    trespasserNeedsPermission (ofYMD 2027 1 10) (ofYMD 2027 4 11) = true := by decide

/-- A request for a writ of possession in the High Court. -/
structure PossessionWrit where
  /-- (2) to enforce a s 33D Immigration Act 2014 notice. -/
  immigrationNotice : Bool
  againstTrespasser : Bool
  orderDate : Date
  issueDate : Date
  /-- (6) certificate that the land has not been vacated. -/
  notVacatedCertificate : Bool
  /-- (7)–(8) money provision included or order suspended on instalments. -/
  moneyOrInstalments : Bool
  /-- (8) certificate of the amount due and of the unpaid instalment. -/
  moneyCertificate : Bool
  permissionGranted : Bool
  deriving DecidableEq, Repr

/-- r 83.13(2)–(8): the conditions for issue. -/
def PossessionWrit.mayIssue (w : PossessionWrit) : Bool :=
  (!(w.immigrationNotice || (w.againstTrespasser
      && trespasserNeedsPermission w.orderDate w.issueDate)) || w.permissionGranted)
    && w.notVacatedCertificate && (!w.moneyOrInstalments || w.moneyCertificate)

/-- r 83.13(4A), r 83.26(8): a writ or warrant of restitution always needs
permission, whether or not the writ of possession did. -/
def restitutionNeedsPermission : Bool := true

/-! ## r 83.14 and r 83.14A: delivery of goods; sequestration -/

/-- r 83.14(1)–(2): the means of enforcing a judgment for delivery of goods,
by whether the judgment gives the alternative of paying the assessed
value. -/
inductive DeliveryMeans
  | specificDelivery
  | deliveryOrValue
  | contemptUnderPart81
  | sequestration
  deriving DecidableEq, Repr

/-- `alternative`: the judgment allows payment of the assessed value
instead; `courtOrdered`: an order under r 83.14(2)(b).

[QA r83-14-2-c] Modelled as written: r 83.14(2), as substituted by S.I.
2020/747 r 16(3), ends "(c)proceedings for contempt of court under Part 81;"
with no sequestration limb, unlike r 83.14(1)(c) and r 83.13(1)(c) ("(c)
where no such proceedings are brought, by a writ of sequestration."). So
sequestration is available only where there is no assessed-value alternative
(`no_sequestration_with_alternative`). Before 1 October 2020, (2)(c) read "in
a case in which rule 81.20 applies, writ of sequestration". The trailing
semicolon suggests that a limb "(d) where no such proceedings are brought,
by a writ of sequestration" may have been lost; whether its removal was
intended is not known. -/
def deliveryMeans (alternative courtOrdered contemptBrought : Bool) : DeliveryMeans → Bool
  | .specificDelivery => !alternative || courtOrdered
  | .deliveryOrValue => alternative
  | .contemptUnderPart81 => true
  | .sequestration => !alternative && !contemptBrought

/-- Where the judgment lets the defendant pay the value instead, specific
delivery needs a court order. -/
theorem specific_needs_order : deliveryMeans true false false .specificDelivery = false := rfl

/-- [QA r83-14-2-c] As r 83.14(2) is written, a judgment for delivery of goods
or their assessed value can never be enforced by a writ of sequestration,
even where no contempt proceedings are brought; under r 83.14(1) it can. -/
theorem no_sequestration_with_alternative (courtOrdered contemptBrought : Bool) :
    deliveryMeans true courtOrdered contemptBrought .sequestration = false ∧
      deliveryMeans false courtOrdered false .sequestration = true := by
  cases courtOrdered <;> cases contemptBrought <;> decide

/-- r 83.14A: an application for permission to issue a writ of
sequestration. -/
structure SequestrationApplication where
  /-- (1)(a) to a judge of the Division (or the King's Bench Division). -/
  toJudgeOfDivision : Bool
  /-- (1)(b) by application notice under Part 23. -/
  part23Notice : Bool
  /-- (2) grounds set out and supported by evidence. -/
  groundsAndEvidence : Bool
  /-- (3) evidence by affidavit or affirmation... -/
  affidavitOrAffirmation : Bool
  /-- ...unless the court directs otherwise. -/
  courtDirectsOtherEvidence : Bool
  /-- (4) served personally unless the court directs otherwise under Part 6. -/
  personalServiceOrDirected : Bool
  deriving DecidableEq, Repr

def SequestrationApplication.properlyMade (a : SequestrationApplication) : Bool :=
  a.toJudgeOfDivision && a.part23Notice && a.groundsAndEvidence
    && (a.affidavitOrAffirmation || a.courtDirectsOtherEvidence) && a.personalServiceOrDirected

/-! ## r 83.15: warrants of control and delivery -/

/-- The instalments ordered under an instalment order, in pence. -/
inductive Instalments
  | monthly (pence : Nat)
  | weekly (pence : Nat)
  deriving DecidableEq, Repr

/-- **r 83.15(9)(b)**: the minimum part warrant: the greater of £50 and one
monthly instalment or four weekly instalments (pence). -/
def minimumPartWarrant : Instalments → Nat
  | .monthly m => max 5000 m
  | .weekly w => max 5000 (4 * w)

/-- r 83.15(8)–(9): whether a warrant for `amount` (pence) may issue where
`remaining` is unpaid. Without an instalment order, only for the whole sum. -/
def warrantAmountOk (order : Option Instalments) (remaining amount : Nat) : Bool :=
  match order with
  | none => amount == remaining
  | some i => amount == remaining || (decide (minimumPartWarrant i ≤ amount) && decide (amount ≤ remaining))

/-- A part warrant is never for less than £50. -/
theorem part_warrant_at_least_50 (i : Instalments) (remaining amount : Nat)
    (h : warrantAmountOk (some i) remaining amount = true) (hp : amount ≠ remaining) :
    5000 ≤ amount := by
  simp [warrantAmountOk, hp] at h
  cases i <;> simp [minimumPartWarrant] at h <;> omega

/-- Weekly instalments of £10: the minimum part warrant is £50 (four weeks
would be only £40). Monthly instalments of £120: £120. -/
example : minimumPartWarrant (.weekly 1000) = 5000 ∧ minimumPartWarrant (.monthly 12000) = 12000 :=
  by decide

/-- r 83.15(10): with an instalment order, no warrant unless an instalment
already due is unpaid and any earlier part warrant has expired, been
satisfied or been abandoned. -/
def instalmentWarrantMayIssue (instalmentUnpaid earlierPartWarrantLive : Bool) : Bool :=
  instalmentUnpaid && !earlierPartWarrantLive

/-- r 83.15(4)–(5): where the request goes. -/
inductive RequestVenue
  | hearingCentreWhereMade
  | hearingCentreTransferredTo
  | civilNationalBusinessCentre
  deriving DecidableEq, Repr

/-- r 83.15(4)(b), (5): a judgment of the Civil National Business Centre is
enforced there unless the proceedings have been transferred. -/
def requestVenue (madeAtCNBC transferred : Bool) : RequestVenue :=
  if transferred then .hearingCentreTransferredTo
  else if madeAtCNBC then .civilNationalBusinessCentre
  else .hearingCentreWhereMade

/-! ## rr 83.16–83.17: opposition; High Court judgments in the County Court -/

/-- r 83.16: on a debtor's application opposing the request, the court may
transfer it to the hearing centre serving the debtor's residence or business,
or to another court. Structural. -/
def mayTransferOnOpposition (debtorOpposes : Bool) : Bool := debtorOpposes

/-- **r 83.17(2)–(3)**: whether permission is needed to issue a County Court
warrant on a High Court judgment: the County Court restrictions apply as if
the judgment were a County Court judgment, but not if the High Court has
already given permission. -/
def ccPermissionNeeded (neededIfCountyCourtJudgment highCourtGavePermission : Bool) : Bool :=
  neededIfCountyCourtJudgment && !highCourtGavePermission

theorem hc_permission_suffices (b : Bool) : ccPermissionNeeded b true = false := by
  cases b <;> rfl

/-! ## r 83.19: transfer to the High Court for enforcement -/

/-- A creditor's request for a certificate of judgment under r 40.14A(1) for
enforcement in the High Court. -/
structure TransferRequest where
  certificate : Part40.CertificateRequest
  /-- (1)(a)–(b) execution against goods, or possession against trespassers. -/
  goodsOrTrespassers : Bool
  /-- (4)(a) pending application to vary the date or rate of payment. -/
  pendingVariation : Bool
  /-- (4)(b) pending application to set aside or vary the judgment. -/
  pendingSetAside : Bool
  /-- (4)(c) pending request for an administration order. -/
  pendingAdministrationOrder : Bool
  /-- (4)(d) pending application for a stay under s 88 County Courts Act 1984. -/
  pendingStay : Bool
  deriving Repr

namespace TransferRequest

/-- r 83.19(1): the rule applies to a request by the creditor for
enforcement in the High Court of the kinds listed. -/
def applies (r : TransferRequest) : Bool :=
  r.certificate.purpose == some .enforcementInHighCourt && r.goodsOrTrespassers

/-- **r 83.19(4)**: the request is not dealt with while any listed
proceedings are pending. -/
def mayBeDealtWith (r : TransferRequest) : Bool :=
  !(r.pendingVariation || r.pendingSetAside || r.pendingAdministrationOrder || r.pendingStay)

/-- r 83.19(2): the grant of the certificate takes effect as an order
transferring the proceedings, on grant. -/
def transferred (r : TransferRequest) (granted : Bool) : Bool :=
  r.applies && r.mayBeDealtWith && granted

/-- While an application to set aside the judgment is pending, the request
for transfer is not dealt with. -/
theorem setaside_blocks (r : TransferRequest) (h : r.pendingSetAside = true) (g : Bool) :
    r.transferred g = false := by
  simp [transferred, mayBeDealtWith, h]

end TransferRequest

/-- r 83.19(3): on transfer, the County Court notifies the debtor (or the
person against whom possession was ordered) and records the transfer. -/
structure TransferSteps where
  debtorNotified : Bool
  recorded : Bool
  deriving DecidableEq, Repr

/-- Where a County Court judgment or order for the payment of money may be
enforced by execution against goods. -/
inductive ExecutionVenue
  | highCourtOnly
  | countyCourtOnly
  | either
  deriving DecidableEq, Repr

/-- Article 8(1) and (1A) of the High Court and County Courts Jurisdiction
Order 1991 (S.I. 1991/724), which is not a CPR rule and to which r 83.19
does not refer, but which decides when a r 83.19 transfer for execution
against goods is needed or possible. `sum` is the sum it is sought to
enforce, in pence: £5,000 or more, only in the High Court; less than £600,
only in the County Court; otherwise in either. A judgment in proceedings
arising out of an agreement regulated by the Consumer Credit Act 1974 is
enforced only in the County Court (art 8(1A)). Article 8(3) (sums
recoverable under ss 15(1) and 19A(3) Employment Tribunals Act 1996 are not
subject to the £600 floor) is not modelled. -/
def art8Venue (regulatedAgreement : Bool) (sum : Nat) : ExecutionVenue :=
  if regulatedAgreement then .countyCourtOnly
  else if 500000 ≤ sum then .highCourtOnly
  else if sum < 60000 then .countyCourtOnly
  else .either

/-- £599.99 is enforced only in the County Court; £600 and £4,999.99 in
either court; £5,000 only in the High Court; and a regulated-agreement
judgment only in the County Court whatever its amount. -/
example : art8Venue false 59999 = .countyCourtOnly ∧ art8Venue false 60000 = .either ∧
    art8Venue false 499999 = .either ∧ art8Venue false 500000 = .highCourtOnly ∧
    art8Venue true 2000000 = .countyCourtOnly := by decide

/-- Below £600, and for regulated agreements, a transfer to the High Court
for execution against goods is never available. -/
theorem no_high_court_execution_below_600 (reg : Bool) (sum : Nat) (h : sum < 60000) :
    art8Venue reg sum = .countyCourtOnly := by
  have h' : ¬ 500000 ≤ sum := by omega
  cases reg <;> simp [art8Venue, h, h']

/-! ## rr 83.20–83.22 -/

/-- r 83.20(3)(a)–(c): events on which the enforcement agent must notify
the creditor and the court. Structural.

[QA r83-20-3] As written, sub-paragraphs (a), (b) and (c) of r 83.20(3) are
alternatives ("(b) withdraws from possession of goods seized; or (c) pays
over to— ..."), so each event listed here is by itself a trigger. In the
rule from which r 83.20(3) derives (CCR Order 26 r 8(2)) the duty arose
only where the officer both received notice of the insolvency event "and"
withdrew from possession or paid over. -/
inductive InsolvencyEvent
  | bankruptcyOrder
  | provisionalLiquidator
  | windingUp
  | withdrawsFromPossession
  | paysOverToOfficeholder
  deriving DecidableEq, Repr

/-- r 83.21(2): the Land Registry search certificate under the Agricultural
Credits Act 1928 must be dated not more than three days beforehand. -/
def farmerCertificateFresh (certificateDate provided : Date) : Bool :=
  decide (certificateDate.num ≤ provided.num ∧ provided.num ≤ certificateDate.num + 3)

/-- r 83.21(3): if not provided within 7 days of receipt of the request, the
court may order the creditor to provide it. -/
def mayOrderFarmerCertificate (cal : Calendar) (requestReceived : Date) (provided : Option Date)
    (today : Date) : Bool :=
  match provided with
  | some d => !decide (withinDaysAfter cal 7 requestReceived d)
  | none => decide (requestReceived.num + 7 < today.num)

/-- r 83.22: the creditor's requests. -/
inductive CreditorRequest
  /-- (2) withdrawal: the creditor is treated as abandoning the goods. -/
  | withdraw
  /-- (4) suspension because of an arrangement with the debtor; the creditor
  may later apply for re-issue. -/
  | suspend
  deriving DecidableEq, Repr

/-- r 83.22(2), (4): whether the creditor is treated as having abandoned the
goods, and whether the warrant may later be re-issued. -/
def CreditorRequest.abandonsGoods : CreditorRequest → Bool
  | .withdraw => true
  | .suspend => false

def CreditorRequest.mayReissue : CreditorRequest → Bool
  | .withdraw => false   -- r 83.22(5): no re-issue of a withdrawn warrant
  | .suspend => true

/-! ## rr 83.23–83.25: warrants of delivery -/

/-- r 83.23(3)–(4): the warrant of delivery available, by whether the
judgment gives the alternative of paying the goods' value. -/
inductive DeliveryWarrant
  | specificDelivery
  | goodsOrValue
  deriving DecidableEq, Repr

def deliveryWarrant (alternative : Bool) : DeliveryWarrant :=
  if alternative then .goodsOrValue else .specificDelivery

/-- r 83.23(6): money paid into court under a goods-or-value warrant goes
first to any sum of money and costs awarded; the result is (to money and
costs, to value). -/
def appropriate (paid moneyAndCosts : Nat) : Nat × Nat :=
  (min paid moneyAndCosts, paid - min paid moneyAndCosts)

theorem appropriate_total (paid m : Nat) : (appropriate paid m).1 + (appropriate paid m).2 = paid := by
  simp [appropriate]; omega

/-- **r 83.24(2)**: (non-TCG warrant of delivery) the enforcement agent must
not levy until at least 7 days after service of the warning notice, unless
the court orders otherwise. -/
abbrev levyInTime (cal : Calendar) (noticeServed levy : Date) : Prop :=
  atLeastDaysAfter cal 7 noticeServed levy

/-- r 83.24(5), r 83.25(7): the inventory within 7 days of seizure or
execution. -/
abbrev inventoryInTime (cal : Calendar) (seized sent : Date) : Prop :=
  withinDaysAfter cal 7 seized sent

/-- r 83.25(3): the days that do not count towards the 7 clear days: Sunday,
bank holiday, Good Friday and Christmas Day. Saturdays count. -/
def excluded83_25 (cal : Calendar) (d : Date) : Bool :=
  d.weekday == .sunday || cal.isBankHoliday d || isGoodFriday d || isChristmasDay d

/-- The number of clear counting days strictly between `a` and `b` under
r 83.25(3). -/
def clearDays83_25 (cal : Calendar) (a b : Date) : Nat :=
  ((List.range (b.num - a.num - 1)).filter (fun i => !excluded83_25 cal (a + (i + 1)))).length

/-- **r 83.25(2)–(3)**: the warning notice was sent not less than 7 clear
days before execution, not counting Sundays, bank holidays, Good Friday or
Christmas Day (subject to a court order for shorter notice, r 83.25(4)). -/
abbrev warningInTime (cal : Calendar) (sent execution : Date) : Prop :=
  sent.num < execution.num ∧ 7 ≤ clearDays83_25 cal sent execution

/-- r 83.25(3) only lengthens the notice: anything in time under it is also
"at least 7 days before" execution under r 2.8. -/
theorem warning_implies_r2_8 (cal : Calendar) (sent execution : Date)
    (h : warningInTime cal sent execution) : atLeastDaysBefore cal 7 execution sent := by
  rcases h with ⟨h1, h2⟩
  have hle : clearDays83_25 cal sent execution ≤ execution.num - sent.num - 1 := by
    unfold clearDays83_25
    exact Nat.le_trans (List.length_filter_le _ _) (by simp)
  rw [atLeastDaysBefore_long cal (by decide)]
  omega

/-- Sent on Monday 14 December 2026: Saturday 19 December counts and
Sunday 20 December does not, so execution may be on Wednesday 23 December
but not on Tuesday 22 December. -/
example : warningInTime Calendar.englandWales (ofYMD 2026 12 14) (ofYMD 2026 12 23) ∧
    ¬ warningInTime Calendar.englandWales (ofYMD 2026 12 14) (ofYMD 2026 12 22) := by decide

/-- Sent on Friday 18 December 2026: Sunday 20, Christmas Day (Friday 25),
Sunday 27 and the bank holiday on Monday 28 do not count. Saturday
26 December 2026 counts: the proclamation of 9 July 2025 appointed Monday
28 December "in place of" it under s 1(2) of the Banking and Financial
Dealings Act 1971, so it is not a bank holiday. The seven clear days are 19,
21, 22, 23, 24, 26 and 29 December, so the earliest execution is Wednesday
30 December. -/
example : warningInTime Calendar.englandWales (ofYMD 2026 12 18) (ofYMD 2026 12 30) ∧
    ¬ warningInTime Calendar.englandWales (ofYMD 2026 12 18) (ofYMD 2026 12 29) := by decide

/-! ## r 83.26: warrants of possession -/

structure PossessionWarrant where
  againstTrespasser : Bool
  orderDate : Date
  possessionDate : Date
  issueDate : Date
  permissionGranted : Bool
  /-- (4) certificate that the land has not been vacated. [QA r83-7-15]
  r 83.26(4) reads "the land which is subject of the judgment or order"
  (r 83.13(6): "which is the subject of"). -/
  notVacatedCertificate : Bool
  /-- (5) a dwelling-house subject to a mortgage... -/
  mortgagedDwelling : Bool
  /-- ...certificate of notice under the Dwelling Houses (Execution of
  Possession Orders by Mortgagees) Regulations 2010. -/
  mortgageeNoticeCertified : Bool
  /-- (6)–(7) money execution sought or instalment suspension. -/
  moneyOrInstalments : Bool
  moneyCertificate : Bool
  deriving DecidableEq, Repr

/-- **r 83.26(4)–(11)**: whether the warrant may issue. A warrant against a
trespasser may issue at any time after the date possession is ordered to be
given (r 83.26(10)), but with permission after 3 months from the order. -/
def PossessionWarrant.mayIssue (w : PossessionWarrant) : Bool :=
  w.notVacatedCertificate && (!w.mortgagedDwelling || w.mortgageeNoticeCertified)
    && (!w.moneyOrInstalments || w.moneyCertificate)
    && (!w.againstTrespasser ||
        (decide (w.possessionDate.num < w.issueDate.num)
          && (!trespasserNeedsPermission w.orderDate w.issueDate || w.permissionGranted)))

/-- Without permission, a warrant against a trespasser may not issue more
than 3 months after the order. -/
theorem stale_trespasser_warrant (w : PossessionWarrant) (ht : w.againstTrespasser = true)
    (hs : trespasserNeedsPermission w.orderDate w.issueDate = true)
    (hp : w.permissionGranted = false) : w.mayIssue = false := by
  simp [PossessionWarrant.mayIssue, ht, hs, hp]

/-- r 83.26(8)–(9): a warrant of restitution needs permission, supported by
evidence of wrongful re-entry after execution and facts that would justify a
writ of restitution in the High Court. -/
def restitutionWarrantMayIssue (permission wrongfulReEntry highCourtFacts : Bool) : Bool :=
  permission && wrongfulReEntry && highCourtFacts

/-! ## rr 83.27–83.29 -/

/-- r 83.27: nothing in rr 83.23 and 83.26 prejudices the right to bring
contempt proceedings under Part 81. Structural. -/
def contemptRemainsAvailable : Bool := true

/-- **r 83.28**: when a part warrant is suspended on instalments, the
judgment is treated as suspended on those terms for the whole sum then
unpaid, unless the court otherwise directs. -/
def wholeJudgmentSuspended (partWarrantSuspended courtOtherwiseDirects : Bool) : Bool :=
  partWarrantSuspended && !courtOtherwiseDirects

/-- **r 83.29(a)**: concurrent warrants of control together levy no more
than one of them authorises. -/
abbrev concurrentLevyOk (authorisedUnderOne : Nat) (levied : List Nat) : Prop :=
  levied.sum ≤ authorisedUnderOne

/-- Each concurrent levy is itself within the single authority. -/
theorem each_levy_within (a : Nat) (levied : List Nat) (h : concurrentLevyOk a levied)
    (x : Nat) (hx : x ∈ levied) : x ≤ a := by
  have hle : ∀ (l : List Nat), x ∈ l → x ≤ l.sum := by
    intro l hl
    induction l with
    | nil => cases hl
    | cons y ys ih =>
      rw [List.sum_cons]
      rcases List.mem_cons.mp hl with rfl | hy
      · omega
      · have := ih hy; omega
  exact Nat.le_trans (hle levied hx) h

/-- **r 83.29(b)**: unless the court orders otherwise, the debtor bears the
costs of only one warrant.

Modelling choice: the rule does not say which warrant's costs are allowed;
the model caps the allowance at the costs of the most expensive one. -/
def allowedCosts (costs : List Nat) (courtOrdersOtherwise : Bool) : Nat :=
  if courtOrdersOtherwise then costs.sum else costs.foldl max 0

/-- Two concurrent warrants with costs of £77 and £77: the debtor is liable
for £77, not £154 (pence). -/
example : allowedCosts [7700, 7700] false = 7700 := by decide

end Part83
end CPR
