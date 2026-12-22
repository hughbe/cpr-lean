import CPR.Part57.OtherSections
import CPR.Part30.Main

/-!
# Practice Direction 57AA: Business and Property Division

Supplements CPR Part 57A.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/practice-direction-business-and-property-courts>,
page "Updated: Tuesday, 7 February 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026). The
page's own heading reads "Practice Direction 57AA – Business and Property
Division"; the URL still says "business-and-property-courts".

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| 1.1     | Locations, and the courts and lists at each                   | formalised (linked to r 57A.1 and `Part57A.BPDList`) |
| 1.2     | Other hearing locations                                       | structural |
| 1.3     | The BPD DRs (r 57A.1(b))                                      | formalised |
| 1.4–1.6 | Related Parts and PDs; precedence; court guides               | formalised (1.5); 1.4, 1.6 structural |
| 2.1–2.2 | Parts 7 and 8; choice of court, list or sub-list              | formalised |
| 2.3     | Choice of location: circuit links                             | formalised |
| 2.4     | Hearings in a BPD DR of Rolls Building claims; Commercial Court judges | formalised |
| 2.5     | Revenue, competition and IP claims issued in BPD DRs          | formalised |
| 3.1–3.3 | Transfers within the Division                                 | formalised (linked to r 30.2(4)) |
| 4.1     | Business and property work in the County Court                | formalised (linked to r 57A.3, r 57.2(3)) |
| 4.2     | Proceedings to be started in any County Court hearing centre  | formalised (£75,000 thresholds) |
| 4.3–4.4 | Marking; judges' minimum 20 per cent of time                  | formalised |
| 5.1–5.2 | Appeal slots in BPD DRs                                       | structural |

Counts: 11 formalised, 0 partial, 2 structural, 0 omitted.

## Source check

The rules cited (rr 30.2, 30.3, 30.5, 30.8, 57A.1–57A.3, 57.15, 59.3, 63.27)
are current on legislation.gov.uk to 14 December 2026. Points in the text:

* [QA pd57aa-para4-2-j] Para 4.2(j) says proceedings under the Inheritance
  (Provision for Family and Dependants) Act 1975 "must not be started in the
  Business and Property Division", while r 57.15(1)(a) provides that such
  proceedings in the High Court are issued in a Property, Trusts and Probate
  List of the Division or in the Family Division (`inheritance_conflict`).
* [QA pd57aa-para2-5-2] Para 1.1 lists a Competition List at each BPD DR,
  and para 2.5(2) allows a competition claim to be issued in a BPD DR. The
  Competition Law Practice Direction, para 2.1(a), requires every such claim
  to be commenced in the Division at the Rolls Building. Para 1.5 gives
  PD 57AA precedence (`competition_conflict`).
* [QA pd57aa-para2-4] Para 2.4(1) letters its list (a), (b), (c), (c).
* [QA pd57aa-para3] Para 3.1(2) refers to "an order under paragraph 1(b)",
  meaning sub-paragraph (1)(b); para 3.1(3) opens a bracket after
  "rule 30.2(4)" that is never closed; para 3.3 refers to "paragraph
  3.1(e)", meaning para 3.1(3)(e).
* [QA pd57aa-para1-6] Para 1.6 refers to "the court guides of the Chancery
  Business and Property Division"; there is no Division of that name.
* [QA pd57aa-slips] Para 1.3 reads "paragraph 1 .1" and "BPD DRS" (the term
  defined in r 57A.1(b) is "BPD DR"; "BPD DRS" also appears in paras 5.1
  and 5.2 and the para 5 heading); para 1.4 names "Chapters I and •Il of
  Part I of the Competition Act 1998"; para 2.5(1) has a double comma;
  para 3.2 says "a county court hearing centre" where paras 4.1 and 4.2 say
  "County Court hearing centre", and its last item ends with a semicolon.
* [QA pd57aa-contents] The contents table gives no title for para 1, and
  names para 4 "Business and Property work in the district registries and
  the County Court" where the body heading is "Business and Property work in
  the County Court".
* [QA pd57aa-table-justice] On the justice.gov.uk page the para 1.1 table
  splits the list for the district registries over two rows, and the second
  row ("Circuit Commercial Court ... Technology and Construction Court") has
  an empty location cell. The table also has an empty third column and
  empty rows.

Modelling choice: r 30.8(1) excludes proceedings "already in a Competition
List of the Business and Property Division" without limiting that list to
the Rolls Building, so a claim issued in the Competition List of a BPD DR
is read as outside r 30.8 (`competitionList_outside_r30_8`).
-/

namespace CPR
namespace PD57AA

open Date Part02

/-! ## Paras 1.1 and 1.3: locations, courts and lists -/

/-- Para 1.1: the cities with a BPD DR. -/
inductive DRCity
  | birmingham
  | bristol
  | cardiff
  | leeds
  | liverpool
  | manchester
  | newcastle
  deriving DecidableEq, Repr

def DRCity.all : List DRCity :=
  [.birmingham, .bristol, .cardiff, .leeds, .liverpool, .manchester, .newcastle]

def DRCity.name : DRCity → String
  | .birmingham => "Birmingham"
  | .bristol => "Bristol"
  | .cardiff => "Cardiff"
  | .leeds => "Leeds"
  | .liverpool => "Liverpool"
  | .manchester => "Manchester"
  | .newcastle => "Newcastle"

/-- Para 1.3: the district registries specified in para 1.1 are BPD DRs
(r 57A.1(b)). -/
def DRCity.registry (c : DRCity) : Part57A.DistrictRegistry := ⟨c.name, true⟩

/-- Para 1.1: the locations of the Division. -/
inductive Location
  /-- The Royal Courts of Justice, Rolls Building, London. -/
  | rollsBuilding
  /-- A district registry listed in para 1.1. -/
  | dr (c : DRCity)
  deriving DecidableEq, Repr

/-- The r 57A.1 seat of each location. -/
def Location.seat : Location → Part57A.HighCourtSeat
  | .rollsBuilding => .rollsBuildingBPD
  | .dr c => .districtRegistry c.registry

/-- Para 1.3 with r 57A.1(c): every location in para 1.1 is a seat of the
Business and Property Division. -/
theorem seat_inBPD (l : Location) : l.seat.inBPD = true := by
  cases l <;> rfl

/-- Para 1.1: the courts, lists and sub-lists of the Division. -/
inductive CourtOrList
  | admiraltyCourt
  | appealsList
  | businessList
  /-- Sub-list of the Business List. -/
  | financialServicesRegulatoryList
  /-- Sub-list of the Business List. -/
  | pensionsList
  /-- At the Rolls Building, including the London Circuit Commercial
  Court. -/
  | commercialCourt
  /-- Sub-list of the Commercial Court at the Rolls Building. -/
  | londonCircuitCommercialCourt
  /-- At the BPD DRs. -/
  | circuitCommercialCourt
  | competitionList
  | financialList
  | insolvencyCompaniesList
  | intellectualPropertyList
  /-- Part of the Intellectual Property List. -/
  | ipec
  /-- Part of the Intellectual Property List. -/
  | generalIPList
  /-- Part of the Intellectual Property List. -/
  | patentsCourt
  | propertyTrustsProbateList
  | revenueList
  | tcc
  deriving DecidableEq, Repr

/-- Para 1.1: whether proceedings may be started in a court, list or
sub-list at a location. The two columns of the table differ only in the
Admiralty Court, the Commercial Court (with the London Circuit Commercial
Court) and the Financial List, which are at the Rolls Building only, and the
Circuit Commercial Court, which is at the BPD DRs only. -/
def available : Location → CourtOrList → Bool
  | .rollsBuilding, .circuitCommercialCourt => false
  | .rollsBuilding, _ => true
  | .dr _, .admiraltyCourt | .dr _, .commercialCourt
  | .dr _, .londonCircuitCommercialCourt | .dr _, .financialList => false
  | .dr _, _ => true

/-- The lists of para 1.1 as `Part57A.BPDList` names them. -/
def CourtOrList.toBPDList : CourtOrList → Part57A.BPDList
  | .propertyTrustsProbateList => .propertyTrustsProbate
  | .competitionList => .competition
  | .commercialCourt => .commercialCourt
  | .admiraltyCourt => .admiraltyCourt
  | _ => .other "other list in PD 57AA para 1.1"

/-- The `Part57.Venue` of proceedings started at a location in a list. -/
def venue (l : Location) (c : CourtOrList) : Part57.Venue := .bpd l.seat c.toBPDList

/-- A Property, Trusts and Probate List exists at every location, and
proceedings there are in a PTP List for rr 57.2(2), 57.13(2), 57.15(1)(a),
57.18(1)(a) and 57.26(1)(a). -/
theorem ptp_everywhere (l : Location) :
    available l .propertyTrustsProbateList = true ∧
      (venue l .propertyTrustsProbateList).inPTPList = true := by
  cases l <;> exact ⟨rfl, rfl⟩

/-- The Admiralty Court, the Commercial Court and the Financial List sit
only at the Rolls Building. -/
theorem rolls_only (c : DRCity) :
    available (.dr c) .admiraltyCourt = false ∧ available (.dr c) .commercialCourt = false ∧
      available (.dr c) .financialList = false := ⟨rfl, rfl, rfl⟩

/-- The r 30.8(3) destinations are all at the Rolls Building. -/
theorem r30_8_destinations_available (v : Part30.CompetitionVenue) :
    available .rollsBuilding
      (match v with
       | .competitionList => .competitionList
       | .admiraltyCourt => .admiraltyCourt
       | .commercialCourt => .commercialCourt) = true := by
  cases v <;> rfl

/-- Para 1.2: other places where specialist judges may case manage and hear
cases started in the Division. -/
inductive OtherHearingPlace
  | caernarfon
  | mold
  | preston
  | wrexham
  /-- Any other location the court directs. -/
  | directed
  deriving DecidableEq, Repr

/-- Para 1.5: where PD 57AA and another practice direction are
inconsistent, PD 57AA prevails. -/
def prevails {α : Type} (inconsistent : Bool) (pd57aaRule otherRule : α) : α :=
  if inconsistent then pd57aaRule else otherRule

/-! ## Para 2: starting proceedings -/

/-- Para 2.1: proceedings in the Division are started under Part 7 or
Part 8. -/
inductive Procedure
  | part7
  | part8
  deriving DecidableEq, Repr

/-- Para 2.2: the choice of court, list or sub-list. -/
structure ListChoice where
  /-- (1) the list matches the principal subject matter of the dispute. -/
  matchesPrincipalSubject : Bool
  /-- (2) different aspects point to different lists. -/
  mixedAspects : Bool
  /-- (2) some aspect requires the expertise of a specialist judge. -/
  needsSpecialist : Bool
  /-- (2) the list chosen is one in which those specialist judges sit. -/
  whereSpecialistsSit : Bool
  deriving DecidableEq, Repr

/-- Para 2.2: the claimant's choice complies. Where the aspects are mixed and
one needs a specialist, sub-para (2) displaces the principal subject matter
test. -/
def ListChoice.complies (c : ListChoice) : Bool :=
  if c.mixedAspects && c.needsSpecialist then c.whereSpecialistsSit else c.matchesPrincipalSubject

/-- The circuits of England and Wales, for para 2.3. -/
inductive Circuit
  | london
  /-- The South Eastern Circuit outside London. -/
  | southEastern
  | midland
  | northern
  | northEastern
  | western
  | wales
  deriving DecidableEq, Repr

/-- The circuit in which each BPD DR is located. -/
def DRCity.circuit : DRCity → Circuit
  | .birmingham => .midland
  | .bristol => .western
  | .cardiff => .wales
  | .leeds | .newcastle => .northEastern
  | .liverpool | .manchester => .northern

/-- Para 2.3(3)–(4): the facts that establish a link with a circuit. -/
structure LinkFactors where
  /-- (a) a party has its address or registered office there. -/
  partyAddress : Bool
  /-- (b) a witness expected to give oral evidence is there. -/
  witness : Bool
  /-- (c) the dispute occurred there. -/
  disputeOccurred : Bool
  /-- (d) the dispute concerns land, goods or assets there. -/
  assets : Bool
  /-- (e) the parties' legal representatives are there. -/
  representatives : Bool
  /-- (4) the claim raises significant common questions with a claim already
  before a BPD DR there. -/
  commonQuestions : Bool
  deriving DecidableEq, Repr

/-- Para 2.3(3)–(4): a link is established. -/
def LinkFactors.link (f : LinkFactors) : Bool :=
  f.partyAddress || f.witness || f.disputeOccurred || f.assets || f.representatives ||
    f.commonQuestions

/-- Para 2.3(2): the claims to which the circuit rule does not apply: claims
started under Parts 58, 60, 61 and 62. -/
def exemptPart (part : Nat) : Bool := part == 58 || part == 60 || part == 61 || part == 62

/-- Para 2.3(2): where a claim (other than one under Parts 58, 60, 61 or
62) has its most significant links with a circuit outside London and the
South Eastern Circuit, it is issued in a BPD DR in that circuit. A claim
without such links may be issued at any location.

Modelling choice: "outside London or anywhere else in the South Eastern
Circuit" is read as outside the South Eastern Circuit, which includes
London. `mostSignificant` is the circuit with which the claim has the most
significant links, if any. -/
def locationOk (part : Nat) (mostSignificant : Option Circuit) (l : Location) : Bool :=
  if exemptPart part then true
  else match mostSignificant with
    | some .london | some .southEastern | none => true
    | some c => match l with
      | .dr city => city.circuit == c
      | .rollsBuilding => false

/-- Every circuit outside the South Eastern Circuit has a BPD DR, so
para 2.3(2) can always be complied with. -/
theorem every_circuit_has_dr (c : Circuit) (h1 : c ≠ .london) (h2 : c ≠ .southEastern) :
    ∃ city : DRCity, city.circuit = c := by
  cases c with
  | london => exact absurd rfl h1
  | southEastern => exact absurd rfl h2
  | midland => exact ⟨.birmingham, rfl⟩
  | northern => exact ⟨.manchester, rfl⟩
  | northEastern => exact ⟨.leeds, rfl⟩
  | western => exact ⟨.bristol, rfl⟩
  | wales => exact ⟨.cardiff, rfl⟩

/-- A Commercial Court claim (Part 58) may be issued at the Rolls Building
whatever its links. -/
theorem part58_exempt (c : Option Circuit) : locationOk 58 c .rollsBuilding = true := rfl

/-- A claim with its most significant links in the Northern Circuit may be
issued in Liverpool or Manchester, but not at the Rolls Building or in
Leeds. -/
example : locationOk 7 (some .northern) (.dr .liverpool) = true ∧
    locationOk 7 (some .northern) (.dr .manchester) = true ∧
    locationOk 7 (some .northern) .rollsBuilding = false ∧
    locationOk 7 (some .northern) (.dr .leeds) = false := by decide

/-- Para 2.4(1): the Rolls Building courts and lists whose claims may, where
appropriate, have a hearing in a BPD DR.

[QA pd57aa-para2-4] The list is lettered (a), (b), (c), (c). -/
def mayHearInDR : CourtOrList → Bool
  | .commercialCourt | .admiraltyCourt | .financialList | .tcc => true
  | _ => false

/-- Para 2.4(2): a Commercial Court judge may be made available to hear a
Circuit Commercial Court claim, subject to judicial resources. -/
abbrev commercialJudgeMayHear (list : CourtOrList) (resourcesAvailable : Bool) : Prop :=
  list = .circuitCommercialCourt ∧ resourcesAvailable = true

/-- Para 2.5: what may move a claim issued in a BPD DR to the Rolls Building
for case management or trial. -/
inductive RollsBuildingGround
  /-- (1) HMRC seeks it under r 30.3(2)(h) and PD 66 Annex 1 (Revenue
  List). -/
  | hmrcRequest
  /-- (2)–(3) no appropriate judge is made available in the registry
  (Competition List, Intellectual Property List). -/
  | noJudgeAvailable
  deriving DecidableEq, Repr

/-- Para 2.5: the grounds open in each list. -/
def RollsBuildingGround.openFor : RollsBuildingGround → CourtOrList → Bool
  | .hmrcRequest, .revenueList => true
  | .noJudgeAvailable, .competitionList | .noJudgeAvailable, .intellectualPropertyList
  | .noJudgeAvailable, .ipec | .noJudgeAvailable, .generalIPList
  | .noJudgeAvailable, .patentsCourt => true
  | _, _ => false

/-- The Competition Law Practice Direction, para 2.1(a): every claim within
that practice direction is commenced in the Division at the Rolls Building. -/
def competitionPDStartOk (l : Location) : Bool := l == .rollsBuilding

/-- [QA pd57aa-para2-5-2] Para 1.1 and para 2.5(2) allow a competition claim
to be issued in the Competition List of a BPD DR; the Competition Law
Practice Direction does not. Under para 1.5 PD 57AA prevails. -/
theorem competition_conflict (c : DRCity) :
    available (.dr c) .competitionList = true ∧ competitionPDStartOk (.dr c) = false ∧
      prevails true (available (.dr c) .competitionList) (competitionPDStartOk (.dr c)) = true :=
  ⟨rfl, rfl, rfl⟩

/-- Proceedings already in a Competition List are outside r 30.8 (r 30.8(1)),
so a claim in the Competition List of a BPD DR is not moved by r 30.8(3). -/
theorem competitionList_outside_r30_8 (c : Part30.CompetitionCase)
    (h : c.alreadyIn = some .competitionList) : ¬ c.applies := by
  rintro ⟨-, h'⟩; rw [h] at h'; cases h'

/-! ## Para 3: transfers -/

/-- Para 3.1(1): the permitted routes: from the Rolls Building to a BPD DR,
from a BPD DR to the Rolls Building, or between two BPD DRs. -/
def routeOk : Location → Location → Bool
  | .rollsBuilding, .dr _ => true
  | .dr _, .rollsBuilding => true
  | .dr a, .dr b => a != b
  | .rollsBuilding, .rollsBuilding => false

/-- The `Part30.Venue` of a location (the Rolls Building is in the Royal
Courts of Justice). -/
def Location.toPart30 (C : Type) : Location → Part30.Venue C DRCity
  | .rollsBuilding => .rcj
  | .dr c => .districtRegistry c

/-- Every para 3.1(1) route is a r 30.2(4) route. -/
theorem routeOk_r30_2_4 (C : Type) (a b : Location) (h : routeOk a b = true) :
    Part30.hcRouteOk (a.toPart30 C) (b.toPart30 C) = true := by
  cases a <;> cases b <;> simp_all [routeOk, Location.toPart30, Part30.hcRouteOk]

/-- Para 3.1(3): the matters the court must also consider. -/
structure TransferCriteria where
  /-- (a) significant links with the circuit (para 2.3(3)–(4)). -/
  links : Bool
  /-- (b) court resources, deployment constraints or fairness. -/
  resources : Bool
  /-- (c) the wishes of the parties. -/
  wishes : Bool
  /-- (d) the international nature of the case. -/
  international : Bool
  /-- (e) whether a specialist judge is available at the receiving court. -/
  specialistAvailable : Bool
  deriving DecidableEq, Repr

def TransferCriteria.allConsidered (t : TransferCriteria) : Bool :=
  t.links && t.resources && t.wishes && t.international && t.specialistAvailable

/-- An application to transfer within the Division. -/
structure TransferApplication where
  fromLoc : Location
  toLoc : Location
  /-- 3.1(2): made to the court from which transfer is sought. -/
  madeToSendingCourt : Bool
  /-- 3.1(2): notified to the receiving court at the same time. -/
  notifiedToReceivingCourt : Bool
  /-- 3.1(2): the receiving court consented before the order. -/
  receivingCourtConsented : Bool
  /-- 3.1(3): the court considered the para 3.1(3) matters. -/
  criteria : TransferCriteria
  /-- 3.3: the receiving court's listing office was consulted on the
  availability of a judge. -/
  listingOfficeConsulted : Bool
  deriving DecidableEq, Repr

/-- Paras 3.1 and 3.3: an order on the application may be made.

[QA pd57aa-para3] Para 3.1(2) speaks of "an order under paragraph 1(b)", read
as an order under sub-para (1)(b) (transfer from a BPD DR); para 3.3 refers
to "paragraph 3.1(e)", read as para 3.1(3)(e).

Modelling choice: para 3.1(2) is applied to every transfer from a BPD DR,
and its words are not read as applying to a transfer from the Rolls
Building. -/
abbrev TransferApplication.mayOrder (a : TransferApplication) : Prop :=
  routeOk a.fromLoc a.toLoc = true ∧ a.criteria.allConsidered = true ∧
    a.listingOfficeConsulted = true ∧
    (a.fromLoc ≠ .rollsBuilding →
      a.madeToSendingCourt = true ∧ a.notifiedToReceivingCourt = true ∧
        a.receivingCourtConsented = true)

/-- No transfer out of a BPD DR without the receiving court's consent. -/
theorem no_transfer_without_consent (a : TransferApplication) (c : DRCity)
    (hf : a.fromLoc = .dr c) (hc : a.receivingCourtConsented = false) : ¬ a.mayOrder := by
  rintro ⟨-, -, -, h⟩
  have := (h (by rw [hf]; exact fun h => Location.noConfusion h)).2.2
  rw [hc] at this; cases this

/-- Para 3.2: in addition to r 30.3, on transfer to a County Court hearing
centre the court considers (a) the nature of the claim (paras 4.1–4.4) and
(b) the availability of a specialist judge in the circuit. -/
structure CountyTransferCriteria where
  r30_3 : Bool
  natureOfClaim : Bool
  specialistInCircuit : Bool
  deriving DecidableEq, Repr

def CountyTransferCriteria.allConsidered (t : CountyTransferCriteria) : Bool :=
  t.r30_3 && t.natureOfClaim && t.specialistInCircuit

/-! ## Para 4: business and property work in the County Court -/

/-- County Court hearing centres named in para 4.1 (and those named in
PD 60 para 3.4, through `tccCentres`). -/
inductive CCCentre
  | centralLondon
  | birmingham
  | bristol
  | cardiff
  | manchester
  | newcastle
  | leeds
  | liverpool
  | preston
  | chester
  | exeter
  | mold
  | nottingham
  | other
  deriving DecidableEq, Repr

/-- Para 4.1(b): the hearing centres for claims other than TCC claims. -/
def para4_1b : CCCentre → Bool
  | .centralLondon | .birmingham | .bristol | .cardiff | .manchester | .newcastle
  | .leeds | .liverpool | .preston => true
  | _ => false

/-- Para 4.1: the County Court hearing centres where business and property
work may be started instead of in the Division: for TCC claims those in
PD 60 para 3.4 (`tccCentres`, an input), for all other claims those in
para 4.1(b). -/
def countyCentreOk (tccCentres : CCCentre → Bool) (isTCC : Bool) (c : CCCentre) : Bool :=
  if isTCC then tccCentres c else para4_1b c

/-- r 57.2(3) with para 4.1(b): a County Court probate claim is properly
placed exactly when the hearing centre is in para 4.1(b). -/
theorem probate_county (c : CCCentre) (name : String) (l : Bool)
    (hl : l = para4_1b c) :
    (Part57.Venue.countyCourt name l).probateOk = para4_1b c := by
  simp [Part57.Venue.probateOk, hl]

/-- r 57A.3 with para 4.1: the County Court route is open for a claim that
could be started in the Division and is suitable for the County Court, at a
para 4.1 hearing centre. -/
def toIntendedClaim (mayStartInBPD suitableForCounty : Bool) (tccCentres : CCCentre → Bool)
    (isTCC : Bool) (c : CCCentre) : Part57A.IntendedClaim :=
  ⟨mayStartInBPD, suitableForCounty && countyCentreOk tccCentres isTCC c⟩

/-- Preston is a para 4.1(b) centre; Exeter is not. -/
example : para4_1b .preston = true ∧ para4_1b .exeter = false := by decide

/-- Para 4.2: the proceedings that are not started in the Division or under
para 4.1, and may be started in any County Court hearing centre. -/
inductive Para42Kind
  /-- (a) possession of domestic property, rent and mesne profits, domestic
  mortgages. -/
  | domesticPossession
  /-- (b) possession of commercial premises, or routine business tenancy
  disputes. -/
  | commercialRoutine
  /-- (c) Trusts of Land and Appointment of Trustees Act 1996 claims, unless
  combined with other specialist claims. -/
  | tolata (combinedWithSpecialist : Bool)
  /-- (d) setting aside statutory demands; unopposed creditors' winding-up
  or bankruptcy petitions. -/
  | insolvencyHearings
  /-- (e) building claims, other than adjudication claims, under £75,000. -/
  | buildingClaim (adjudication : Bool)
  /-- (f) invoice and other straightforward business claims under
  £75,000. -/
  | straightforwardBusiness
  /-- (g) boundary and easement disputes with no conveyancing issues. -/
  | boundary (conveyancingIssues : Bool)
  /-- (h) claims to enforce a charging order. -/
  | chargingOrder
  /-- (i) Access to Neighbouring Land Act 1992. -/
  | neighbouringLand
  /-- (j) Inheritance (Provision for Family and Dependants) Act 1975. -/
  | inheritanceAct
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Para 4.2(e)–(f): the money limit, in pounds; the claims must be "under"
it. -/
def para4_2Limit : Nat := 75000

/-- Para 4.2: the claim is within the list. `valuePounds` is the value of
the claim in pounds. -/
def para4_2Covers (k : Para42Kind) (valuePounds : Nat) : Bool :=
  match k with
  | .tolata combined => !combined
  | .buildingClaim adj => !adj && decide (valuePounds < para4_2Limit)
  | .straightforwardBusiness => decide (valuePounds < para4_2Limit)
  | .boundary conv => !conv
  | .other => false
  | _ => true

/-- Para 4.2: whether the proceedings may be started in the Division. -/
def mayStartInBPD (k : Para42Kind) (valuePounds : Nat) : Bool := !para4_2Covers k valuePounds

/-- An invoice claim of £74,999 may not be started in the Division; one of
£75,000 may. -/
example : mayStartInBPD .straightforwardBusiness 74999 = false ∧
    mayStartInBPD .straightforwardBusiness 75000 = true := by decide

/-- An adjudication claim is outside para 4.2 whatever its value. -/
theorem adjudication_not_covered (v : Nat) : para4_2Covers (.buildingClaim true) v = false := rfl

/-- [QA pd57aa-para4-2-j] r 57.15(1)(a) allows a 1975 Act claim to be issued
in a Property, Trusts and Probate List of the Division, at any location;
para 4.2(j) forbids starting it in the Division at all. -/
theorem inheritance_conflict (l : Location) (v : Nat) :
    (venue l .propertyTrustsProbateList).statutoryHighCourtOk = true ∧
      mayStartInBPD .inheritanceAct v = false := by
  cases l <;> exact ⟨rfl, rfl⟩

/-- Para 4.3: proceedings under para 4.1 are marked "Business and Property
work" by the claimant or, on allocation, by the court, and are managed and
heard only by specialist judges. Once allocated they bear the marking
whether or not the claimant marked them. -/
def markedBusinessAndProperty (allocated markedByClaimant : Bool) : Bool :=
  allocated || markedByClaimant

/-- Para 4.4: a specialist judge spends at least 20 per cent of their time
in the Division or on business and property work in the County Court.
`specialistDays` and `totalDays` are sitting days in a period. -/
def minimumTimeMet (specialistDays totalDays : Nat) : Bool :=
  decide (20 * totalDays ≤ 100 * specialistDays)

example : minimumTimeMet 40 200 = true ∧ minimumTimeMet 39 200 = false := by decide

/-- Para 4.4: the minimum is met whenever the judge spends all their time on
such work. -/
theorem full_time_meets (n : Nat) : minimumTimeMet n n = true := by
  simp [minimumTimeMet]; omega

/-! ## Para 5: appeals in BPD DRs -/

/-- Para 5.1: appeal slots in BPD DRs are for applications for permission to
appeal and appeals heard by a Group A judge (PD 52A). The model treats this paragraph
as structural. -/
def appealSlotFor (heardByGroupAJudge : Bool) : Bool := heardByGroupAJudge

end PD57AA
end CPR
