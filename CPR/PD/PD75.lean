import CPR.Part75.Main

/-!
# Practice Direction 75: Traffic Enforcement

Supplements CPR Part 75.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part75/pd_part75>,
page "Updated: Thursday, 1 October 2026", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026),
through `CPR/Part75/Main.lean`, and the enactments from their
legislation.gov.uk text.

| Para    | Subject                                                          | Status |
|---------|------------------------------------------------------------------|--------|
| 1.1     | Short names of the enactments                                    | formalised |
| 1.2     | Amounts to which Part 75 applies                                 | formalised |
| 1.3     | "Authority", "notice of the amount due", "order", "respondent"   | formalised |
| 2.1     | Claims filed at the Traffic Enforcement Centre                   | formalised |
| 3.1     | Request for an order on an adjudication: extra contents          | formalised |
| 3A.1    | Service of the order for recovery within 15 days                 | formalised (linked to r 75.3(5)) |
| 4.1     | Functions a court officer may exercise                           | formalised |
| 5.1–5.5 | Application for a longer period: forms, service, 14 days         | formalised (5.6 omitted in the text) |
| 6.1–6.3 | Review of a court officer's order                                | formalised |
| 7.1–7.4 | Hearings at the local hearing centre                             | formalised |
| 8.1     | Suspension of a warrant pending an application under para 5      | formalised |
| 9.1     | Several orders for recovery: the schedule to the form            | formalised (linked to r 75.9(4)) |

Counts: 12 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The rules cited (rr 75.3, 75.3(4)–(5), 75.5A, 75.8(b), 75.9(1), (3) and
(5)) exist on legislation.gov.uk and say what the practice direction
attributes to them, except that the note to para 8.1 paraphrases r 75.8(b)
in words the rule does not use. Points in the text:

* [QA pd75-para8-1-note] The note to para 8.1 says that under r 75.8(b) "any
  execution issued on the order will cease to have effect". Rule 75.8(b)
  reads "any warrant of control issued pursuant to the order will cease to
  have effect" (`revoked_after_suspension`).
* [QA pd75-para1-1-2003-act] Para 1.1(6) defines "the 2003 Act" (the London
  Local Authorities and Transport for London Act 2003). No other provision of
  the practice direction uses the expression (`Enactment.llatfl2003`).
* [QA pd75-paras1-2-5-1] Para 1.2(4) and (7) each read "increased fixed
  penalties to which regulation 17(6) of the … Regulations refer", with a
  plural verb for the singular "regulation 17(6)". Para 5.1(2)(d) ends with
  "and", although the items of para 5.1(2) are alternatives and para 5.1(1)
  joins its items with "or" (`LateDocument`).
* [QA pd75-para7-3] Para 7.3 twice refers to "the CNBC". The practice
  direction does not define that abbreviation, and Part 75 uses "the Civil
  National Business Centre" (r 75.9(5)(a)) (`papersReturnedTo`).

* [QA pd75-para4-1] Para 4.1(1) letters its items (a), (b), (c), (d), (f) and
  (h): there are no items (e) and (g). Item (d) ends with "; and" although
  two items follow (`OfficerFunction`).
* [QA pd75-para4-1-2] Para 4.1(2)(a) and (b) refer to "paragraph 23(3)" of the
  Vehicle Emissions (England) and (Wales) Regulations. Those Regulations are
  divided into regulations; para 5.1(1)(c) and (e) cite the same provision as
  "regulation 23(3)" (the county court's power to allow a longer period for a
  statutory declaration) (`OfficerFunction`).
* [QA pd75-para1-1] Para 1.1(7), (8), (10) and (11) have no opening
  quotation mark, and (8) and (10) close with a double quotation mark where
  the other definitions use single marks (`Enactment`).
* [QA pd75-para5-2] Para 5.2(2)(b) ends "(Witness Statement — unpaid penalty
  charge)”;" with a stray closing quotation mark, and the bracketed note that
  follows opens "(Forms TE14 , PE3 and TE13 can be obtained" and is never
  closed (`ExtensionApplication`).
* [QA pd75-para2-1] Para 2.1 gives the Centre's address as "21/27 St.
  Katherine’s Street, Northampton. NN1 2LH". The note to para 5.2 spells
  the street "St. Katharine’s Street", and para 1.4 of Practice Direction 73
  "St Katharine’s Street". Para 2.1 also has a full stop between the town
  and the postcode (`centreAddress`).
* [QA pd75-para9-1] Para 9.1(1) refers to "Form TEIO", spelt with the
  letters I and O. Form numbers in Practice Direction 75 are letters followed
  by digits (TE13, TE14, PE3); "TE10" appears to be meant (`scheduleForm`).
* [QA pd75-para5-6-para6-2] Para 5.6 reads "Omiited"; para 6.2(2) reads
  "a longer perjod for filing".
* [QA pd75-para1-2-schedule-6] Paras 1.2(1), 1.3(2)(a), 1.3(3)(a),
  4.1(1)(a) and 5.1(1)(a) refer to Schedule 6 to the Road Traffic Act 1991,
  and paras 1.2(2), 1.3(3)(c) and 3.1(a) to s 73 of that Act.
  legislation.gov.uk shows Schedule 6 and ss 69 to 74A repealed for England
  and Wales from 31 March 2008 (Traffic Management Act 2004, Sch 12 Pt 1;
  S.I. 2007/2053, with transitional provisions in arts 4–8)
  (`Enactment.rta1991Sch6`, `Enactment.rta1991s73`).
* [QA pd75-para1-2-conjunctions] The lists in para 1.2, para 1.3(2) and
  para 1.3(3) join their items inconsistently: para 1.2 has "and" after
  item (10) and again after (14); para 1.3(2) has "or" after (f), (h) and (i)
  and a semicolon after (g); para 1.3(3) has "or" after (j) and (n) and a
  semicolon after (k) (`recoverable`).

The 14 days of para 5.4 and the 15 days of para 3A.1 are longer than 5
days, so every day counts (r 2.8).
-/

namespace CPR
namespace PD75

open Date Part02 Calendar Part75

/-! ## Para 1: interpretation and scope -/

/-- Para 1.1: the enactments, with the short names used in the practice
direction.

[QA pd75-para1-1] Items (7), (8), (10) and (11) of para 1.1 lack the opening
quotation mark, and (8) and (10) close with a double mark.

[QA pd75-para1-2-schedule-6] Schedule 6 to the 1991 Act (used in paras 1.2(1),
1.3(2)(a), 1.3(3)(a), 4.1(1)(a), 5.1(1)(a)) and s 73 of that Act (paras
1.2(2), 1.3(3)(c), 3.1(a)) have been repealed for England and Wales since
31 March 2008, subject to transitional provisions.

[QA pd75-para1-1-2003-act] Para 1.1(6) defines "the 2003 Act", which the
practice direction does not use again. -/
inductive Enactment
  /-- Road Traffic Act 1991, Schedule 6 (parking penalties). -/
  | rta1991Sch6
  /-- Road Traffic Act 1991, s 73 (London parking adjudicators). -/
  | rta1991s73
  /-- London Local Authorities Act 1996, Schedule 1 (bus lanes). -/
  | llaa1996
  /-- London Local Authorities and Transport for London Act 2003 (defined in
  para 1.1(6); para 1.2 lists no amount under it). -/
  | llatfl2003
  /-- Road User Charging (Enforcement and Adjudication) (London) Regulations
  2001. -/
  | roadUserCharging2001
  /-- Road Traffic (Vehicle Emissions) (Fixed Penalty) (England) Regulations
  2002. -/
  | vehicleEmissionsEngland
  /-- Road Traffic (Vehicle Emissions) (Fixed Penalty) (Wales) Regulations
  2003. -/
  | vehicleEmissionsWales
  /-- Civil Enforcement of Road Traffic Contraventions (Approved Devices,
  Charging Guidelines and General Provisions) (England) Regulations 2022. -/
  | civilEnforcementEngland
  /-- Civil Enforcement of Road Traffic Contraventions (General Provisions)
  (Wales) Regulations 2013. -/
  | civilEnforcementWales
  /-- Civil Enforcement of Road Traffic Contraventions (Representations and
  Appeals) (England) Regulations 2022. -/
  | appealsEngland
  /-- Civil Enforcement of Road Traffic Contraventions (Representations and
  Appeals) (Wales) Regulations 2013. -/
  | appealsWales
  /-- Penalty Charges Enforcement (London) Regulations 2012. -/
  | penaltyChargesLondon
  /-- Road User Charging Schemes (Penalty Charges, Adjudication and
  Enforcement) (England) Regulations 2013. -/
  | roadUserChargingSchemes
  /-- Littering From Vehicles Outside London (Keepers: Civil Penalties)
  Regulations 2018. -/
  | littering
  deriving DecidableEq, Repr

/-- Para 1.2: the kind of amount recovered. -/
inductive AmountKind
  /-- An increased penalty charge or increased fixed penalty. -/
  | increasedPenalty
  /-- An amount payable by a person other than an authority under an
  adjudication. -/
  | adjudicationAmount
  /-- (15) an unpaid fixed penalty and related costs awarded by an
  adjudicator. -/
  | unpaidFixedPenalty
  deriving DecidableEq, Repr

/-- Para 1.2: the fifteen heads to which Part 75 applies.

[QA pd75-para1-2-conjunctions] The printed list puts "and" after items (10)
and (14). -/
def recoverable : List (Enactment × AmountKind) :=
  [ (.rta1991Sch6, .increasedPenalty), (.rta1991s73, .adjudicationAmount),
    (.llaa1996, .increasedPenalty), (.vehicleEmissionsEngland, .increasedPenalty),
    (.roadUserCharging2001, .adjudicationAmount), (.roadUserCharging2001, .increasedPenalty),
    (.vehicleEmissionsWales, .increasedPenalty), (.civilEnforcementEngland, .increasedPenalty),
    (.civilEnforcementWales, .increasedPenalty), (.appealsEngland, .adjudicationAmount),
    (.appealsWales, .adjudicationAmount), (.penaltyChargesLondon, .increasedPenalty),
    (.roadUserChargingSchemes, .adjudicationAmount), (.roadUserChargingSchemes, .increasedPenalty),
    (.littering, .unpaidFixedPenalty) ]

theorem fifteen_heads : recoverable.length = 15 := rfl

/-- Para 1.2: Part 75 applies to the proceedings. -/
def partApplies (e : Enactment) (k : AmountKind) : Bool := recoverable.contains (e, k)

/-- Para 1.3(4): the respondent. -/
inductive Respondent
  /-- (a) the person served with the notice of the amount due. -/
  | servedWithNotice
  /-- (b) the person (other than an authority) by whom an amount due under an
  adjudication is payable. -/
  | adjudicationPayer
  deriving DecidableEq, Repr

def respondentFor : AmountKind → Respondent
  | .adjudicationAmount => .adjudicationPayer
  | _ => .servedWithNotice

/-! ## Para 2.1: the Traffic Enforcement Centre -/

/-- Para 2.1: the address of the Centre, as the note to para 5.2 prints it.

[QA pd75-para2-1] Para 2.1 prints "St. Katherine’s Street, Northampton. NN1
2LH"; the note to para 5.2 and Practice Direction 73 para 1.4 spell the name
"Katharine". -/
def centreAddress : String := "21/27 St. Katharine’s Street, Northampton NN1 2LH"

/-- Para 2.1 is r 75.2(1): every claim is filed at the Centre. -/
theorem filed_at_centre : properlyStarted .trafficEnforcementCentre := rfl

/-! ## Para 3.1: requests on adjudications -/

/-- Para 3.1: the extra contents of a request for an order on an
adjudication under s 73 of the 1991 Act, the Representations and Appeals
Regulations, the Road User Charging Regulations or Part 4 of the Littering
from Vehicles Regulations. -/
structure AdjudicationRequest where
  /-- (i) the date of the adjudication. -/
  adjudicationDate : Bool
  /-- (ii) details of the order made on the adjudication. -/
  orderDetails : Bool
  /-- (iii) certificate of the costs awarded and that they remain unpaid. -/
  costsCertified : Bool
  deriving DecidableEq, Repr

def AdjudicationRequest.complete (a : AdjudicationRequest) : Bool :=
  a.adjudicationDate && a.orderDetails && a.costsCertified

/-- Para 3.1: r 75.3 applies with the necessary modifications and the extra
contents are required. -/
abbrev adjudicationRequestOk (cal : Calendar) (r : Request) (a : AdjudicationRequest) : Prop :=
  r.meetsRequirements cal ∧ a.complete = true

/-! ## Para 3A.1: service of the order for recovery -/

/-- Para 3A.1 restates r 75.3(5): the respondent must be served within 15 days
of registration of the request, with deemed service under Part 6. -/
abbrev para3A_1 (cal : Calendar) (registered deemedServed : Date) : Prop :=
  orderServedInTime cal registered deemedServed

/-! ## Para 4.1: functions of a court officer -/

/-- Para 4.1: the functions a court officer may exercise, by the provision
conferring them (all are the district judge's or court's power to allow a
longer period, and to direct the effect of a late statement).

[QA pd75-para4-1] Para 4.1(1) letters its items (a)–(d), (f), (h).

[QA pd75-para4-1-2] Para 4.1(2)(a)–(b) cite "paragraph 23(3)" of the Vehicle
Emissions Regulations, which is regulation 23(3). -/
inductive OfficerFunction
  /-- (1)(a) paras 8(4), (5)(d) of Sch 6 to the 1991 Act. -/
  | rta1991Sch6
  /-- (1)(b) paras 10(4), (5)(d) of Sch 1 to the 1996 Act. -/
  | llaa1996
  /-- (1)(c) regs 19(4), (5)(d) of the Road User Charging Regulations. -/
  | roadUserCharging2001
  /-- (1)(d) regs 23(4), (5)(d), Civil Enforcement (England) Regulations. -/
  | civilEnforcementEngland
  /-- (1)(f) regs 22(4), (5)(d), Civil Enforcement (Wales) Regulations. -/
  | civilEnforcementWales
  /-- (1)(h) regs 5(4), (5)(d), Penalty Charges Enforcement (London)
  Regulations. -/
  | penaltyChargesLondon
  /-- (2)(a) reg 23(3), Vehicle Emissions (England) Regulations. -/
  | vehicleEmissionsEngland
  /-- (2)(b) reg 23(3), Vehicle Emissions (Wales) Regulations. -/
  | vehicleEmissionsWales
  /-- (2)(c) regs 19(3), (4)(d), Road User Charging Schemes Regulations. -/
  | roadUserChargingSchemes
  /-- (2)(d) regs 7A(3), (4)(d), Littering from Vehicles Regulations. -/
  | littering
  deriving DecidableEq, Repr

def OfficerFunction.all : List OfficerFunction :=
  [.rta1991Sch6, .llaa1996, .roadUserCharging2001, .civilEnforcementEngland,
   .civilEnforcementWales, .penaltyChargesLondon, .vehicleEmissionsEngland,
   .vehicleEmissionsWales, .roadUserChargingSchemes, .littering]

/-- Para 4.1 lists ten functions, six under (1) and four under (2). -/
theorem ten_functions : OfficerFunction.all.length = 10 := rfl

/-! ## Para 5: application for a longer period -/

/-- Para 5.1: the document the respondent wishes to serve late.

[QA pd75-paras1-2-5-1] Para 5.1(2)(d) ends with "and"; the provisions listed
in para 5.1(2) are alternatives, as those in para 5.1(1) are. -/
inductive LateDocument
  /-- (1) a statutory declaration (1991 Act, 1996 Act, Vehicle Emissions and
  Road User Charging Regulations). -/
  | statutoryDeclaration
  /-- (2) a witness statement (Civil Enforcement, Penalty Charges, Road User
  Charging Schemes and Littering Regulations). -/
  | witnessStatement
  deriving DecidableEq, Repr

/-- Para 5.2: what the respondent sends to the Centre.

[QA pd75-para5-2] Para 5.2(2)(b) ends with a stray closing quotation mark, and
the bracketed note after it is not closed. -/
structure ExtensionApplication where
  /-- (1) an application notice in form TE14. -/
  formTE14 : Bool
  document : LateDocument
  /-- (2)(a) form PE3, or (2)(b) form TE13, completed. -/
  completedStatement : Bool
  deriving DecidableEq, Repr

/-- Para 5.2: the form for the late document. -/
def LateDocument.form : LateDocument → String
  | .statutoryDeclaration => "PE3"
  | .witnessStatement => "TE13"

def ExtensionApplication.complete (a : ExtensionApplication) : Bool :=
  a.formTE14 && a.completedStatement

/-- Para 5.4: a court officer deals with the application without a hearing,
and not until at least 14 days after the application notice and statement
were served on the authority (para 5.3: the court serves them).

Modelling choice: "at least 14 days after" is read with r 2.8(3) as 14
clear days, so the earliest day is the 15th after service. -/
abbrev mayDecide (cal : Calendar) (servedOnAuthority decision : Date) : Prop :=
  atLeastDaysAfter cal 14 servedOnAuthority decision

theorem mayDecide_iff (cal : Calendar) (s d : Date) :
    mayDecide cal s d ↔ s.num + 15 ≤ d.num :=
  atLeastDaysAfter_long cal (by decide) s d

/-- Para 5.5: if the proceedings have been transferred, the Centre transfers
the application to that court. -/
def applicationGoesTo (transferredTo : Option Office) : Office :=
  transferredTo.getD .trafficEnforcementCentre

/-! ## Para 6: review of a court officer's order -/

/-- Para 6.1: every order of a court officer states the right of either party
to ask for a review by a district judge (r 75.5A). -/
def statesRightToReview (_ : Bool) : Bool := true

/-- Para 6.2(2): the district judge may refuse a respondent's request to review
a refusal of a longer period where the officer's order states its reasons
and the request does not address them. -/
abbrev mayRefuseReview (orderStatesReasons requestAddressesReasons : Bool) : Prop :=
  orderStatesReasons = true ∧ requestAddressesReasons = false

/-- Para 6.3: the review of a refusal of further time covers only that
refusal, not the validity of the notice of the amount due or of the order. -/
inductive ReviewScope
  | refusalOfFurtherTime
  | validityOfNotice
  | validityOfOrder
  deriving DecidableEq, Repr

def ReviewScope.withinReview : ReviewScope → Bool
  | .refusalOfFurtherTime => true
  | _ => false

/-- r 75.5A(4) with para 6.3: a review of a refusal of further time has no
hearing merely because the respondent asks. -/
theorem refusal_review_no_hearing_on_request (o : Bool) :
    reviewHearing true true o false = false := rfl

/-! ## Para 7: hearings -/

/-- Para 7.2: the respondent's address for service is that on the application
notice or, if more than one, on the latest. -/
def addressForService (notices : List String) : Option String := notices.getLast?

/-- Para 7.1: the hearing is at the County Court hearing centre serving that
address; para 7.3: that centre serves the orders and then returns the papers
to the Centre, or to the Civil National Business Centre or hearing centre to
which they were sent under r 75.9(5).

[QA pd75-para7-3] Para 7.3 calls the Civil National Business Centre "the
CNBC", an abbreviation the practice direction does not define. -/
def papersReturnedTo (sentUnder75_9 : Option Office) : Office :=
  sentUnder75_9.getD .trafficEnforcementCentre

/-- Para 7.4: evidence at the hearing. -/
inductive Evidence
  | oral
  | witnessStatement
  deriving DecidableEq, Repr

example : addressForService ["1 High St", "2 Low Rd"] = some "2 Low Rd" := rfl

/-! ## Para 8: suspension of a warrant -/

/-- Para 8.1: where the respondent has applied under para 5 and a local
authority warrant of control is issued before the application is
determined, the authority must suspend enforcement of the warrant until it
is determined. -/
def mustSuspend (para5Pending warrantIssued : Bool) : Bool := para5Pending && warrantIssued

/-- If the order is then deemed revoked, r 75.8(b) ends the warrant.
[QA pd75-para8-1-note] The note to para 8.1 says "any execution issued on
the order"; r 75.8(b) says "any warrant of control issued pursuant to the
order". -/
theorem revoked_after_suspension (p : RelevantPeriod) (s : Statement)
    [Decidable (deemedRevoked p s)] (h : deemedRevoked p s) :
    (revocationSteps (decide (deemedRevoked p s))).warrantCeases = true :=
  revoked_warrant_ceases p s h

/-! ## Para 9: several orders for recovery -/

/-- Para 9.1(1): the form whose schedule carries the r 75.9(3) information for
several orders.

[QA pd75-para9-1] The paragraph prints "TEIO". -/
def scheduleForm : String := "TEIO"

/-- Para 9.1 adds to r 75.9(4): where an application covers more than one
order for recovery, the information is given in the schedule to the form;
(2) the court officer may return the application if the schedule is
incomplete. -/
abbrev mayReturn (a : EnforcementApplication) (scheduleComplete : Bool) : Prop :=
  1 < a.covered.length ∧ scheduleComplete = false

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 5.4: application and statement served on the authority on Monday
4 January 2027; the court officer may decide it from Tuesday 19 January 2027,
but not on Monday 18 January. -/
example : mayDecide ew (ymd 2027 1 4) (ymd 2027 1 19) := by decide
example : ¬ mayDecide ew (ymd 2027 1 4) (ymd 2027 1 18) := by decide

/-- Para 3A.1: a request registered on Wednesday 16 December 2026; deemed
service on Thursday 31 December 2026 is in time, and on Friday 1 January
2027 is not. -/
example : para3A_1 ew (ymd 2026 12 16) (ymd 2026 12 31) := by decide
example : ¬ para3A_1 ew (ymd 2026 12 16) (ymd 2027 1 1) := by decide
example : (ymd 2027 1 4).weekday = .monday ∧ (ymd 2027 1 19).weekday = .tuesday ∧
    (ymd 2026 12 16).weekday = .wednesday ∧ (ymd 2027 1 1).weekday = .friday := by decide

end PD75
end CPR
