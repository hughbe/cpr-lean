import CPR.Part52.Main
import CPR.Part52.Appeal

/-!
# Practice Direction 52B: Appeals in the County Court and High Court

Supplements CPR Part 52.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part52/practice-direction-52b-appeals-in-the-county-courts-and-high-court>,
page "Updated: Tuesday, 7 February 2023", as served on 18 December 2026.
The page is headed "Practice Direction 52B – appeals in the County Court and
high court"; its URL reads "county-courts". Practice directions are not
published on legislation.gov.uk, so the justice.gov.uk page is the only
published text. The rules it refers to are read from legislation.gov.uk
(SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1.1     | Appeals to which the practice direction applies             | formalised |
| 2.1–2.3 | Appeal centres; Tables A and B; transfer between centres    | formalised |
| 3.1     | Omitted                                                     | omitted (no text) |
| 3.2–3.3 | Extension of time: application in the notice; 14 days to seek a hearing | formalised |
| 4.1–4.3 | Appellant's notice, documents filed with it, applications   | formalised |
| 5.1–5.2 | Case management                                             | structural |
| 6.1–6.6 | Certificate of service, transcript, appeal bundle, service of bundle, late documents | formalised |
| 7.1–7.4 | Determination of applications; 7 days to seek a hearing     | formalised (7.4 linked to `Part52.PaperRefusal.mayRequestOral`) |
| 8.1–8.3 | Respondent's costs at permission hearings; supplemental bundle; skeleton arguments | formalised |

Counts: 7 formalised, 0 partial, 1 structural, 1 omitted.

The periods in this practice direction (7, 14 and 35 days) are all over 5
days, so under r 2.8 every day counts.

## Source check

The rules cited (rr 52.3(2), 52.13(3), 52.21(3)) are current on
legislation.gov.uk to 14 December 2026. Points in the text:

* [QA pd52b-section2-heading] The heading of Section II, in the contents
  table and in the body, reads "Venue for appeals and filling of notices and
  applications"; the list of sections and para 2.1 refer to filing.
* [QA pd52b-para7-1] Para 7.1 refers to "applications for permission to
  appeal under rule 52.3(2)(a) or rule 52.13(3)". r 52.3(2)(a) is an
  application to the lower court at the hearing at which the decision was
  made; an application to the appeal court is made in the appeal notice
  under r 52.3(2)(b) (for an appellant) or r 52.13(3) (for a respondent).
  See `applicationRoute`.
* [QA pd52b-table-a] Table A has seven rows that give an appeal centre
  (Northampton; Manchester CJC, three times; Carlisle; Wrexham; Woolwich)
  with the "Court" column empty, so the table does not say which courts'
  appeals those rows cover. The row for Yeovil gives the appeal centre as
  "Bristol"; the six other rows for that centre give "Bristol CJC". See
  `tableA`, `rows_without_court`, `yeovil_row`.
* [QA pd52b-table-b] In Table B the row for the Wrexham appeal centre has
  an empty "Circuit" cell and comes straight after the Northern Circuit
  row (Manchester), so as printed Wrexham is a Northern Circuit centre. In
  Table A, Wrexham is the appeal centre for Wales Circuit courts (Caernarfon,
  Mold, Prestatyn and others) and for no Northern Circuit court. See
  `tableB`, `wrexham_circuits`.
-/

namespace CPR
namespace PD52B

open Date Part02 Part52

/-! ## Section I: application -/

/-- Para 1.1: the appeals to which the practice direction applies. -/
inductive Route
  /-- (a) within the County Court, from a District Judge to a Circuit
  Judge. -/
  | withinCounty
  /-- (b) from the County Court to the High Court. -/
  | countyToHigh
  /-- (c) within the High Court, from a Master, a District Judge sitting in
  a District Registry, a Registrar in Bankruptcy, a Registrar of the
  Companies Court, a Costs Judge or an officer of the High Court, to a judge
  of the High Court.

  [QA pd52a-registrar-in-bankruptcy] The office of Registrar in Bankruptcy of
  the High Court has been that of Insolvency and Companies Court Judge since
  26 February 2018 (S.I. 2018/130, art 2(1)). -/
  | withinHigh
  deriving DecidableEq, Repr

/-- The appeal court for each route (r 52.1(3)(b)). -/
def Route.appealCourt : Route → Court
  | .withinCounty => .countyCourt
  | .countyToHigh | .withinHigh => .highCourt

/-- Every route in para 1.1 is an appeal to an appeal court within Part 52
(r 52.1(1)(b)–(c)). -/
theorem routes_in_part52 (r : Route) : (Matter.appeal r.appealCourt).inScope = true := by
  cases r <;> rfl

/-! ## Section II: venue -/

/-- The circuits in Table A. -/
inductive Circuit
  | midland
  | northEast
  | northern
  | wales
  | western
  | southEast
  deriving DecidableEq, Repr

/-- **Table A** (para 2.2), row by row as printed: circuit, court, appeal
centre for appeals within the County Court. An empty court name is printed
as an empty cell.

[QA pd52b-table-a] Seven rows have an empty "Court" cell. -/
def tableA : List (Circuit × String × String) := [
  (.midland, "Birmingham CJC", "Birmingham CJC"),
  (.midland, "Boston", "Lincoln"),
  (.midland, "Burton -upon-Trent", "Nottingham"),
  (.midland, "Chesterfield", "Nottingham"),
  (.midland, "Coventry", "Coventry"),
  (.midland, "Derby", "Nottingham"),
  (.midland, "Dudley", "Walsall"),
  (.midland, "Hereford", "Worcester"),
  (.midland, "", "Northampton"),
  (.midland, "Kidderminster", "Worcester"),
  (.midland, "Leicester", "Leicester"),
  (.midland, "Lincoln", "Lincoln"),
  (.midland, "Mansfield", "Nottingham"),
  (.midland, "Northampton", "Northampton"),
  (.midland, "Nottingham", "Nottingham"),
  (.midland, "Nuneaton", "Coventry"),
  (.midland, "Redditch", "Worcester"),
  (.midland, "Stafford", "Stoke-on-Trent"),
  (.midland, "Stoke-on-Trent", "Stoke-on-Trent"),
  (.midland, "Telford", "Telford"),
  (.midland, "Walsall", "Walsall"),
  (.midland, "Warwick", "Coventry"),
  (.midland, "Wolverhampton", "Walsall"),
  (.midland, "Worcester", "Worcester"),
  (.northEast, "Barnsley", "Sheffield"),
  (.northEast, "Bradford", "Bradford"),
  (.northEast, "Darlington", "Teesside"),
  (.northEast, "Doncaster", "Sheffield"),
  (.northEast, "Durham", "Newcastle-upon-Tyne"),
  (.northEast, "Gateshead", "Newcastle-upon-Tyne"),
  (.northEast, "Grimsby", "Kingston-upon-Hull"),
  (.northEast, "Harrogate", "Leeds"),
  (.northEast, "Huddersfield", "Bradford"),
  (.northEast, "Kingston-upon-Hull", "Kingston-upon-Hull"),
  (.northEast, "Leeds", "Leeds"),
  (.northEast, "Newcastle-upon-Tyne", "Newcastle-upon-Tyne"),
  (.northEast, "North Shields", "Newcastle-upon-Tyne"),
  (.northEast, "Scarborough", "Leeds"),
  (.northEast, "Sheffield", "Sheffield"),
  (.northEast, "Skipton", "Bradford"),
  (.northEast, "South Shields", "Newcastle-upon-Tyne"),
  (.northEast, "Sunderland", "Newcastle-upon-Tyne"),
  (.northEast, "Teesside", "Teesside"),
  (.northEast, "Wakefield", "Leeds"),
  (.northEast, "York", "Leeds"),
  (.northern, "Barrow-in-Furness", "Carlisle"),
  (.northern, "Birkenhead", "Liverpool"),
  (.northern, "Blackburn", "Preston"),
  (.northern, "Blackpool", "Preston"),
  (.northern, "", "Manchester CJC"),
  (.northern, "Burnley", "Preston"),
  (.northern, "", "Manchester CJC"),
  (.northern, "Carlisle", "Carlisle"),
  (.northern, "Chester CJC", "Chester CJC"),
  (.northern, "Crewe", "Chester CJC"),
  (.northern, "", "Carlisle"),
  (.northern, "Lancaster", "Preston"),
  (.northern, "Liverpool", "Liverpool"),
  (.northern, "Manchester CJC", "Manchester CJC"),
  (.northern, "", "Manchester CJC"),
  (.northern, "Preston", "Preston"),
  (.northern, "St Helens", "Liverpool"),
  (.northern, "Stockport", "Manchester CJC"),
  (.northern, "West Cumbria", "Carlisle"),
  (.northern, "Wigan", "Manchester CJC"),
  (.wales, "Aberystwyth", "Swansea"),
  (.wales, "Blackwood", "Cardiff CJC"),
  (.wales, "Caernarfon", "Wrexham"),
  (.wales, "Cardiff", "Cardiff CJC"),
  (.wales, "Carmarthen", "Swansea"),
  (.wales, "Conwy & Colwyn", "Wrexham"),
  (.wales, "Haverfordwest", "Swansea"),
  (.wales, "Llanelli", "Swansea"),
  (.wales, "", "Wrexham"),
  (.wales, "Merthyr Tydfil", "Cardiff CJC"),
  (.wales, "Mold", "Wrexham"),
  (.wales, "Newport (Gwent)", "Cardiff CJC"),
  (.wales, "Pontypridd", "Cardiff CJC"),
  (.wales, "Port Talbot", "Swansea"),
  (.wales, "Prestatyn", "Wrexham"),
  (.wales, "Swansea", "Swansea"),
  (.wales, "Welshpool & Newtown", "Wrexham"),
  (.western, "Aldershot & Farnham", "Winchester"),
  (.western, "Barnstaple", "Barnstaple"),
  (.western, "Basingstoke", "Winchester"),
  (.western, "Bath", "Bristol CJC"),
  (.western, "Bodmin", "Bodmin"),
  (.western, "Bournemouth", "Bournemouth"),
  (.western, "Bristol", "Bristol CJC"),
  (.western, "Cheltenham", "Bristol CJC"),
  (.western, "Chippenham", "Winchester"),
  (.western, "Exeter", "Exeter"),
  (.western, "Gloucester", "Bristol CJC"),
  (.western, "Newport (Isle of Wight)", "Winchester"),
  (.western, "Plymouth", "Plymouth"),
  (.western, "Portsmouth", "Portsmouth"),
  (.western, "Salisbury", "Winchester"),
  (.western, "Southampton", "Southampton"),
  (.western, "Swindon", "Swindon"),
  (.western, "Taunton", "Bristol CJC"),
  (.western, "Torquay & Newton Abbot", "Torquay & Newton Abbot"),
  (.western, "Trowbridge", "Trowbridge"),
  (.western, "Truro", "Truro"),
  (.western, "Weston-Super-Mare", "Bristol CJC"),
  (.western, "Weymouth & Dorchester", "Winchester"),
  (.western, "Winchester", "Winchester"),
  (.western, "Yeovil", "Bristol"),
  (.southEast, "Banbury", "Oxford"),
  (.southEast, "Barnet", "Barnet"),
  (.southEast, "Basildon", "Southend"),
  (.southEast, "Bedford", "Luton"),
  (.southEast, "Brentford", "Brentford"),
  (.southEast, "Brighton", "Brighton"),
  (.southEast, "Bromley", "Bromley"),
  (.southEast, "Bury St Edmunds", "Cambridge"),
  (.southEast, "Cambridge", "Cambridge"),
  (.southEast, "Canterbury", "Canterbury"),
  (.southEast, "Central London CJC", "Central London CJC"),
  (.southEast, "Chelmsford", "Southend"),
  (.southEast, "Chichester", "Chichester"),
  (.southEast, "Clerkenwell & Shoreditch", "Clerkenwell & Shoreditch"),
  (.southEast, "Colchester", "Southend"),
  (.southEast, "Croydon", "Croydon"),
  (.southEast, "Dartford", "Dartford"),
  (.southEast, "Edmonton", "Edmonton"),
  (.southEast, "Guildford", "Guildford"),
  (.southEast, "Hastings", "Hastings"),
  (.southEast, "Hertford", "Luton"),
  (.southEast, "High Wycombe", "Oxford"),
  (.southEast, "Horsham", "Horsham"),
  (.southEast, "Hove", "Hove"),
  (.southEast, "Ipswich", "Norwich"),
  (.southEast, "Kingston-upon-Thames", "Kingston-upon-Thames"),
  (.southEast, "Lewes", "Lewes"),
  (.southEast, "Luton", "Luton"),
  (.southEast, "Maidstone", "Maidstone"),
  (.southEast, "Mayor’s and City", "Mayor’s and City"),
  (.southEast, "Medway", "Medway"),
  (.southEast, "Milton Keynes", "Oxford"),
  (.southEast, "Norwich", "Norwich"),
  (.southEast, "Oxford", "Oxford"),
  (.southEast, "Peterborough", "Cambridge"),
  (.southEast, "Reading", "Oxford"),
  (.southEast, "Romford", "Romford"),
  (.southEast, "Slough", "Oxford"),
  (.southEast, "Southend", "Southend"),
  (.southEast, "Staines", "Staines"),
  (.southEast, "Stratford", "Central London CJC"),
  (.southEast, "Thanet", "Thanet"),
  (.southEast, "Uxbridge", "Uxbridge"),
  (.southEast, "Wandsworth", "Wandsworth"),
  (.southEast, "Watford", "Watford"),
  (.southEast, "Willesden", "Willesden"),
  (.southEast, "", "Woolwich"),
  (.southEast, "Worthing", "Worthing")
]

/-- **Para 2.2, Table A**: the appeal centre for a County Court hearing
centre, if the table names one. -/
def appealCentre (court : String) : Option String :=
  (tableA.find? (fun r => r.2.1 == court)).map (fun r => r.2.2)

/-- The rows that name no court. -/
def rowsWithoutCourt : List String :=
  (tableA.filter (fun r => r.2.1 == "")).map (fun r => r.2.2)

/-- [QA pd52b-table-a] Seven rows of Table A name an appeal centre but no
court. -/
theorem rows_without_court :
    rowsWithoutCourt = ["Northampton", "Manchester CJC", "Manchester CJC", "Carlisle",
      "Manchester CJC", "Wrexham", "Woolwich"] := by decide

/-- [QA pd52b-table-a] The Yeovil row is the only row of Table A that gives
"Bristol" as the appeal centre. Six rows give "Bristol CJC". -/
theorem yeovil_row :
    (tableA.filter (fun r => r.2.2 == "Bristol")).map (fun r => r.2.1) = ["Yeovil"] ∧
      (tableA.filter (fun r => r.2.2 == "Bristol CJC")).length = 6 := by decide

/-- **Table B** (para 2.2), row by row as printed: circuit and appeal centre
for appeals from the County Court or within the High Court. The circuit
cell of the Wrexham row is empty and the row follows the Northern Circuit
row, so this model gives it the Northern Circuit.

[QA pd52b-table-b] In Table A, Wrexham is an appeal centre for Wales Circuit
courts only. -/
def tableB : List (Circuit × String) :=
  [(.midland, "Birmingham"), (.northEast, "Leeds"), (.northern, "Manchester"),
   (.northern, "Wrexham"), (.wales, "Cardiff"), (.western, "Bristol"),
   (.southEast, "Royal Courts of Justice")]

/-- [QA pd52b-table-b] Every Table A row whose appeal centre is Wrexham is on
the Wales Circuit, while Table B places Wrexham after the Northern Circuit. -/
theorem wrexham_circuits :
    (tableA.filter (fun r => r.2.2 == "Wrexham")).all (fun r => r.1 == .wales) = true ∧
      (Circuit.northern, "Wrexham") ∈ tableB := by decide

/-- **Para 2.1**: the appeal is brought, and every later notice and
application filed, at the appropriate appeal centre.

[QA pd52b-section2-heading] The Section II heading reads "filling". -/
def filedAtCentre (appropriate filedAt : String) : Bool := appropriate == filedAt

/-- **Para 2.3**: an appeal to the High Court may be transferred between
appeal centres by direction of the President of the King's Bench Division
or of the Business and Property Division (or a nominee); a party asks by
letter. -/
def mayTransfer (toHighCourt directionGiven : Bool) : Bool := toHighCourt && directionGiven

/-! ## Section III: extending time -/

/-- **Para 3.2**: where time has expired, the application for an extension
is included in the appellant's notice, with the reason for the delay and the
steps taken before the application. -/
structure ExtensionApplication where
  inNotice : Bool
  reasonForDelay : Bool
  stepsTaken : Bool
  deriving DecidableEq, Repr

def ExtensionApplication.complies (x : ExtensionApplication) : Bool :=
  x.inNotice && x.reasonForDelay && x.stepsTaken

/-- **Para 3.3**: a party may apply for a hearing to set aside or vary an
order on an extension made without a hearing within 14 days of service of
the order. -/
abbrev hearingApplicationInTime (cal : Calendar) (servedOn appliedOn : Date) : Prop :=
  withinDaysAfter cal 14 servedOn appliedOn

/-! ## Section IV: initiating an appeal -/

/-- **Paras 3.2, 4.1**: the form of the appellant's notice. -/
def noticeForm (smallClaim : Bool) : String := if smallClaim then "N164" else "N161"

/-- **Para 4.2(a)**: copies of the appellant's notice filed with it: three,
plus one for each respondent. -/
def copiesRequired (respondents : Nat) : Nat := 3 + respondents

/-- Para 4.2: documents filed with the appellant's notice. -/
structure NoticeDocuments where
  /-- (a) the number of copies of the notice. -/
  copies : Nat
  /-- (b) a copy of the sealed order or determination. -/
  sealedOrder : Bool
  /-- (c) an application for permission was made to the lower court. -/
  appliedBelow : Bool
  /-- (c) the order on that application and any reasons. -/
  permissionOrder : Bool
  /-- (d) grounds of appeal on a separate sheet. -/
  grounds : Bool
  /-- 4.1: the fee, or a fee remission application or certificate. -/
  feeOrRemission : Bool
  deriving DecidableEq, Repr

/-- **Paras 4.1–4.2** are met. -/
def NoticeDocuments.complete (respondents : Nat) (n : NoticeDocuments) : Bool :=
  decide (copiesRequired respondents ≤ n.copies) && n.sealedOrder
    && (!n.appliedBelow || n.permissionOrder) && n.grounds && n.feeOrRemission

/-- With two respondents, five copies of the notice are needed. -/
example : copiesRequired 2 = 5 := rfl

/-- **Para 4.3**: an application to be made in the appeal (for example for a
stay of the order of the lower court, or for an extension of time) should be
included in the appellant's notice, and so should an application for a
transcript at public expense. -/
def applicationPlacedAsPara4_3 (inAppellantsNotice : Bool) : Bool := inAppellantsNotice

/-- **Para 4.2(d)**: the grounds state why the order below was wrong or
unjust because of a serious procedural or other irregularity, which are the
two grounds on which r 52.21(3) allows an appeal. -/
abbrev groundsMatchRule52_21_3 (a : LowerDecisionAssessment) : Prop := a.groundMade

/-! ## Section VI: conduct of the appeal -/

/-- **Para 6.1**: the appellant must file a certificate of service of the
appellant's notice as soon as practicable after service. No certificate
falls to be filed before the notice is served. -/
def certificateOfServiceDutyMet (noticeServed certificateFiled : Bool) : Bool :=
  !noticeServed || certificateFiled

/-- **Para 6.2**: the transcript or record of reasons required. -/
inductive Record
  /-- (a) an approved transcript where the judgment was officially
  recorded. -/
  | approvedTranscript
  /-- (b) the written judgment where it was handed down. -/
  | writtenJudgment
  /-- (c) an agreed note approved by the judge. -/
  | approvedNote
  /-- Small claims track: none required. -/
  | none
  deriving DecidableEq, Repr

def recordRequired (smallClaims officiallyRecorded handedDownInWriting : Bool) : Record :=
  if smallClaims then .none
  else if officiallyRecorded then .approvedTranscript
  else if handedDownInWriting then .writtenJudgment
  else .approvedNote

/-- **Para 6.2(a)**: the transcript is applied for within 7 days of filing
the appellant's notice. -/
abbrev transcriptAppliedInTime (cal : Calendar) (noticeFiled applied : Date) : Prop :=
  withinDaysAfter cal 7 noticeFiled applied

/-- **Para 6.3**: the appeal bundle is filed within 35 days of filing the
appellant's notice. -/
abbrev bundleInTime (cal : Calendar) (noticeFiled bundleFiled : Date) : Prop :=
  withinDaysAfter cal 35 noticeFiled bundleFiled

/-- Para 6.4(1): the documents that must be in the appeal bundle. -/
structure Bundle where
  /-- (a) the appellant's notice. -/
  appellantsNotice : Bool
  /-- (b) any respondent's notice (`true` if there is none). -/
  respondentsNotice : Bool
  /-- (c) any skeleton arguments (`true` if there are none). -/
  skeletons : Bool
  /-- (d) the order under appeal. -/
  order : Bool
  /-- (e) the order on permission and reasons. -/
  permissionOrder : Bool
  /-- (f) any allocation order (`true` if there is none). -/
  allocationOrder : Bool
  /-- (g) the transcript or other record of reasons. -/
  transcript : Bool
  /-- 6.3: paginated and indexed. -/
  paginatedAndIndexed : Bool
  deriving DecidableEq, Repr

/-- **Paras 6.3–6.4(1)**: the bundle is complete. The transcript is not
required in a small claims track appeal. -/
def Bundle.complete (smallClaims : Bool) (b : Bundle) : Bool :=
  b.appellantsNotice && b.respondentsNotice && b.skeletons && b.order && b.permissionOrder
    && b.allocationOrder && (smallClaims || b.transcript) && b.paginatedAndIndexed

/-- Para 6.5: how permission came about, for the time to serve the bundle. -/
inductive PermissionStage
  /-- (a) permission granted by the lower court: serve when filing. -/
  | lowerCourt
  /-- (b) granted by the appeal court on the given date. -/
  | appealCourt (granted : Date)
  /-- (c) to be heard with the appeal; notification of the hearing date on
  the given date. -/
  | rolledUp (notified : Date)

/-- **Para 6.5**: the bundle is served on each respondent in time. -/
abbrev bundleServedInTime (cal : Calendar) (p : PermissionStage) (filed served : Date) : Prop :=
  match p with
  | .lowerCourt => served.num = filed.num
  | .appealCourt g => withinDaysAfter cal 14 g served
  | .rolledUp n => withinDaysAfter cal 14 n served

/-- **Paras 6.6 and 8.2**: a late document, or the respondent's supplemental
bundle, is added or filed no less than 7 days before the hearing. -/
abbrev lateDocumentInTime (cal : Calendar) (hearing added : Date) : Prop :=
  atLeastDaysBefore cal 7 hearing added

/-! ## Section VII: determination of applications -/

/-- Para 7.1: the route by which permission is sought.

[QA pd52b-para7-1] Para 7.1 cites r 52.3(2)(a), which is the application to
the lower court; the appeal court determines applications under
r 52.3(2)(b) and r 52.13(3). -/
inductive ApplicationRoute
  /-- r 52.3(2)(a): to the lower court at the decision hearing. -/
  | lowerCourt
  /-- r 52.3(2)(b): to the appeal court in the appellant's notice. -/
  | appellantsNotice
  /-- r 52.13(3): to the appeal court in the respondent's notice. -/
  | respondentsNotice
  deriving DecidableEq, Repr

/-- Whether the appeal court determines an application made by the route. -/
def applicationRoute : ApplicationRoute → Bool
  | .lowerCourt => false
  | _ => true

/-- **Para 7.4**: a request for reconsideration at a hearing, or an
application to set aside or vary, is made within 7 days of service of
notification of the determination. -/
abbrev requestInTime (cal : Calendar) (notified filed : Date) : Prop :=
  withinDaysAfter cal 7 notified filed

/-- For a refusal of permission on paper, para 7.4 gives the same period as
r 52.4(6), where the rule allows a request at all. -/
theorem para7_4_matches_rule52_4 (cal : Calendar) (r : PaperRefusal)
    (ho : r.otherwiseProvided = false) (hb : ¬ r.renewalBarred) (d : Date) :
    requestInTime cal r.noticeServed d ↔ r.mayRequestOral cal d :=
  ⟨fun h => ⟨ho, hb, h⟩, fun h => h.2.2⟩

/-- **Para 7.4(a)**: the request or application is served on all other
parties at the same time. -/
def servedAtSameTime (filed served : Date) : Bool := filed.num == served.num

/-! ## Section VIII: hearings -/

/-- Para 8.1: the circumstances in which a respondent who attends a
permission hearing may be awarded costs. -/
structure RespondentAttendance where
  /-- (a) the court ordered or requested attendance. -/
  orderedOrRequested : Bool
  /-- (b) the permission application was listed with other applications. -/
  listedWithOthers : Bool
  /-- (c) the appeal is to follow if permission is granted. -/
  appealToFollow : Bool
  /-- (d) the court considers it just to award costs. -/
  just : Bool
  deriving DecidableEq, Repr

/-- **Para 8.1**: costs are not awarded to the respondent unless one of
(a)–(d) applies. -/
def RespondentAttendance.costsAvailable (r : RespondentAttendance) : Bool :=
  r.orderedOrRequested || r.listedWithOthers || r.appealToFollow || r.just

/-- **Para 8.3**: skeleton arguments are filed only where the complexity of
the issues justifies them or they would assist the court, unless the court
orders otherwise. -/
def skeletonsExpected (courtOrders complex assists : Bool) : Bool :=
  courtOrders || complex || assists

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Table A: appeals within the County Court at Boston go to Lincoln; those at
Stratford go to Central London CJC. -/
example : appealCentre "Boston" = some "Lincoln" := by decide
example : appealCentre "Stratford" = some "Central London CJC" := by decide

/-- Appellant's notice filed on Monday 1 March 2027: the transcript must be
applied for by Monday 8 March and the bundle filed by Monday 5 April
(35 days). -/
example : transcriptAppliedInTime ew (ymd 2027 3 1) (ymd 2027 3 8) := by decide
example : ¬ transcriptAppliedInTime ew (ymd 2027 3 1) (ymd 2027 3 9) := by decide
example : bundleInTime ew (ymd 2027 3 1) (ymd 2027 4 5) := by decide
example : ¬ bundleInTime ew (ymd 2027 3 1) (ymd 2027 4 6) := by decide

/-- Para 6.6: for a hearing on Tuesday 23 March 2027, a late document must be
added by Monday 15 March (7 clear days: 16 to 22 March). -/
example : lateDocumentInTime ew (ymd 2027 3 23) (ymd 2027 3 15) := by decide
example : ¬ lateDocumentInTime ew (ymd 2027 3 23) (ymd 2027 3 16) := by decide

/-- Para 6.5(b): permission granted by the appeal court on Friday 17
December 2027; the 14 days run over Christmas, which counts, so the bundle
must be served by Friday 31 December. -/
example : bundleServedInTime ew (.appealCourt (ymd 2027 12 17)) (ymd 2027 11 1) (ymd 2027 12 31) := by
  decide
example : ¬ bundleServedInTime ew (.appealCourt (ymd 2027 12 17)) (ymd 2027 11 1) (ymd 2028 1 1) := by
  decide

end PD52B
end CPR
