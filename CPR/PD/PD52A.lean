import CPR.Part52.Main
import CPR.Part52.Special

/-!
# Practice Direction 52A: Appeals: General Provisions

Supplements CPR Part 52.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part52/pd_part52>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026), as
are the Access to Justice Act 1999 (Destination of Appeals) Order 2016
(S.I. 2016/917, as made) and s 9 of the Senior Courts Act 1981.

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1       | The five practice directions supplementing Part 52          | formalised (linked to `Part52.practiceDirections`) |
| 2.1–2.2   | Application; exclusions                                     | formalised (2.2(b) linked to `Part52.Matter.inScope`) |
| 3.1–3.3   | Destinations of appeal: sources                             | structural |
| 3.4–3.5   | Definitions; Tables 1–3; second appeals                     | formalised |
| 3.6–3.8   | Omitted                                                     | omitted (no text) |
| 3.9       | Appellant's notice filed in the wrong court                 | formalised |
| 4.A1      | Judge groups A–D; "Registrar"; "Appropriate Presiding or Supervising Judge" | formalised |
| 4.1–4.2   | Where and how to apply for permission                       | formalised |
| 4.3–4.4   | Allocation of permission applications and appeals to the High Court | formalised |
| 4.5–4.5A  | Appeals within the County Court; applications within appeals | formalised |
| 4.6       | Permission to appeal case management decisions              | formalised (factors as fields) |
| 4.7–4.8   | Second appeals                                              | formalised (4.8 linked to `Part52.Decision.rule527AApplies`) |
| 5.1–5.3   | Skeleton arguments                                          | formalised |
| 6.1–6.5   | Disposal by consent                                         | formalised |
| 7.1–7.4   | Reopening appeals (r 52.30)                                 | formalised (linked to `Part52.ReopeningPermissionHandling`) |
| 8.1–8.2   | Transitional provisions                                     | formalised |

Counts: 14 formalised, 0 partial, 1 structural, 1 omitted.

## Source check

The rules cited (rr 3.1(2), 52.12, 52.24 and 52.30) are current on
legislation.gov.uk to 14 December 2026. Para 2.2(b) restates r 52.1(2)
without citing it. Table 1 matches arts 4 to 6 of the
Destination of Appeals Order 2016. Points in the text:

* [QA pd52a-para3-1-order-title] Para 3.1 calls the Order "The Access to
  Justice Act 1999 (Destinations of Appeal) Order 2016". Its title (art
  1(1)) is "the Access to Justice Act 1999 (Destination of Appeals) Order
  2016", as para 3.5 has it.
* [QA pd52a-para3-1-insolvency-rules] Para 3.1 says appeals in corporate
  insolvency proceedings are specified in "rule 7.47 of the Insolvency Rules
  1986". The Insolvency Rules 1986 were revoked from 6 April 2017 by r 2 of,
  and Schedule 1 to, the Insolvency (England and Wales) Rules 2016 (S.I.
  2016/1024). Appeals are now governed by r 12.59 of, and Schedule 10 to,
  the 2016 Rules.
* [QA pd52a-para4-a1-groups] Para 4.A1 defines a Group A Judge by reference
  to "paragraphs (1), (2) or (4) of the Table in section 9(1) of the Senior
  Courts Act 1981". Entries 2 and 4 of that Table were omitted with effect
  from 1 October 2022 (10 March 2022 for specified purposes) by the Public
  Service Pensions and Judicial Offices Act 2022, Sch 4 para 5(2)(a)(ii).
  The Table now has entries 1, 3, 4A, 5 and 6. See `JudgeGroup`.
* [QA pd52a-para4-4-b-iii] Para 4.4(b)(iii)(A) ends "to hear the appeal;;",
  with two semicolons.
* [QA pd52a-registrar-in-bankruptcy] Paras 3.4 and 4.A1 define "Registrar"
  as "a Registrar in Bankruptcy", and para 4.4(b)(i)(A) refers to "a
  salaried Registrar in Bankruptcy". The office of Registrar in Bankruptcy
  of the High Court was renamed Insolvency and Companies Court Judge on 26
  February 2018 (S.I. 2018/130, art 2(1)), and r 2.3(1) uses "ICC Judge".
  See `Dest.registrar`, `LowerJudge.registrar`.
* [QA pd52a-contents] The contents table gives "Definitions" as "Para
  4.1A"; the paragraph is numbered 4.A1 in the body. The list of sections
  also calls Section IV "Obtaining permission to appeal"; its heading in the
  body is "Obtaining permission to appeal and allocation of appeals".
* [QA pd52a-county-courts] Paras 1.1, 2.2 and 4.7 refer to "the county
  courts" and "a county court", and para 2.2(a) to "family proceedings in
  the High Court or county courts". Since 22 April 2014 there is a single
  County Court (s A1 of the County Courts Act 1984, inserted by s 17 of the
  Crime and Courts Act 2013), and family proceedings are in the family
  court. Para 1.1 also gives PD 52B the title "Appeals in the county courts
  and the High Court"; the PD 52B page is headed "Practice Direction 52B –
  appeals in the County Court and high court". Paras 3.5 and 4.4–4.5A use
  "the County Court".
* [QA pd52a-para3-2] Para 3.2 says that "'Statutory appeals' and 'Appeals by
  way of case stated' are dealt with in PD52D". Para 1.1 of this practice
  direction lists "PD 52E – Appeals by way of case stated", and para 1.1 of
  Practice Direction 52D says that it does not apply "to appeals by way of
  case stated (to which Practice Direction 52E applies)"
  (`SpecialAppeal.practiceDirection`).
-/

namespace CPR
namespace PD52A

open Date Part02 Part52

/-! ## Sections I and II -/

/-- **Para 1.1**: the practice directions supplementing Part 52.

[QA pd52a-county-courts] Para 1.1 gives PD 52B the title "Appeals in the
county courts and the High Court". -/
def supplementing : List String := ["52A", "52B", "52C", "52D", "52E"]

/-- Para 1.1 names the same practice directions as r 52.2 and
r 52.3(1)(b). -/
theorem same_as_rule52_2 : supplementing = Part52.practiceDirections := rfl

/-- **Para 2.2(b)** restates r 52.1(2): Part 52 does not apply to an appeal
in detailed assessment proceedings against an authorised court officer. -/
theorem aco_assessment_outside :
    Matter.authorisedCourtOfficerAssessmentAppeal.inScope = false := rfl

/-! ## Section III: destinations of appeal -/

/-- Para 3.2: the two kinds of appeal for which para 3.2 sends the reader to
another practice direction. -/
inductive SpecialAppeal
  /-- A statutory appeal. -/
  | statutory
  /-- An appeal by way of case stated. -/
  | caseStated
  deriving DecidableEq, Repr

/-- **Para 3.2**: the practice direction that deals with each kind.

[QA pd52a-para3-2] Para 3.2 gives PD 52D for both. The function follows
para 1.1 of this practice direction and para 1.1 of Practice Direction 52D,
which place appeals by way of case stated in Practice Direction 52E. -/
def SpecialAppeal.practiceDirection : SpecialAppeal → String
  | .statutory => "52D"
  | .caseStated => "52E"

/-- Both are among the practice directions listed in para 1.1, and they
differ. -/
theorem special_appeal_pds :
    SpecialAppeal.statutory.practiceDirection ∈ supplementing
      ∧ SpecialAppeal.caseStated.practiceDirection ∈ supplementing
      ∧ SpecialAppeal.statutory.practiceDirection ≠ SpecialAppeal.caseStated.practiceDirection := by
  decide

/-- The judge or court that decides the appeal, as abbreviated in para 3.4. -/
inductive Dest
  /-- "CJ(CC)": a Circuit judge in the County Court. -/
  | cjcc
  /-- "HCJ": a single judge of the High Court. -/
  | hcj
  /-- "Registrar": a Registrar in Bankruptcy.

  [QA pd52a-registrar-in-bankruptcy] The office has been that of Insolvency
  and Companies Court Judge since 26 February 2018. -/
  | registrar
  /-- "HCJ(FD)": a single judge of the Family Division. -/
  | hcjfd
  /-- An enterprise judge of the Intellectual Property Enterprise Court. -/
  | enterpriseJudge
  /-- "CA": the Court of Appeal. -/
  | ca
  /-- "SC": the Supreme Court. -/
  | sc
  deriving DecidableEq, Repr

/-- The court of the destination, in the terms of `Part52.Court`. -/
def Dest.court : Dest → Court
  | .cjcc => .countyCourt
  | .hcj | .registrar | .hcjfd | .enterpriseJudge => .highCourt
  | .ca => .courtOfAppeal
  | .sc => .supremeCourt

/-- Tables 1 and 2: the court in which the decision is made. -/
inductive FirstCourt
  | county
  | high
  /-- The Intellectual Property Enterprise Court. -/
  | ipec
  deriving DecidableEq, Repr

/-- Para 3.4: the deciding judge. -/
inductive Decider
  /-- "DJ". -/
  | dj
  /-- "CJ": a Circuit judge, including a recorder. -/
  | cj
  /-- "Master", "Registrar" or "DJ" of the High Court. -/
  | masterRegistrarDJ
  /-- "HCJ". -/
  | hcj
  /-- "DC": a Divisional Court. -/
  | dc
  /-- An enterprise judge. -/
  | enterpriseJudge
  deriving DecidableEq, Repr

/-- Table 1: the kind of decision. -/
inductive DecisionKind
  /-- A decision in non-insolvency proceedings under the Companies Acts. -/
  | companiesActs
  /-- A decision in contempt proceedings. -/
  | contempt
  | other
  deriving DecidableEq, Repr

/-- [QA pd52a-para3-1-order-title] Table 1 follows the Access to Justice Act
1999 (Destination of Appeals) Order 2016, which para 3.1 calls the
"Destinations of Appeal" Order.

**Table 1** (para 3.5): the destination of a first appeal in proceedings
other than family or insolvency proceedings. The empty list marks a
combination the table does not cover. -/
def table1 : FirstCourt → Decider → DecisionKind → List Dest
  | .county, .dj, .other => [.cjcc]
  | .county, .dj, .companiesActs => [.hcj, .registrar]
  | .county, .dj, .contempt => [.cjcc, .ca]
  | .county, .cj, .contempt => [.ca]
  | .county, .cj, _ => [.hcj]
  | .high, .masterRegistrarDJ, _ => [.hcj]
  | .high, .hcj, _ => [.ca]
  | .high, .dc, .contempt => [.sc]
  | .high, .dc, _ => [.ca]
  | .ipec, .dj, _ => [.enterpriseJudge]
  | .ipec, .enterpriseJudge, _ => [.ca]
  | _, _, _ => []

/-- Table 1 follows art 5(1) and (3) of the 2016 Order: outside contempt and
company proceedings, a District Judge's decision in the County Court goes
to a Circuit Judge, and a Circuit Judge's to the High Court. -/
theorem county_routes :
    table1 .county .dj .other = [.cjcc] ∧ table1 .county .cj .other = [.hcj] := ⟨rfl, rfl⟩

/-- Art 5(4) of the 2016 Order: a District Judge's decision in County Court
company proceedings goes to the High Court (a High Court judge or a
Registrar), not to a Circuit Judge. -/
theorem companies_to_high_court (d : Dest) (h : d ∈ table1 .county .dj .companiesActs) :
    d.court = .highCourt := by
  simp [table1] at h
  rcases h with rfl | rfl <;> rfl

/-- Art 4(2) of the 2016 Order: in the Intellectual Property Enterprise
Court a District Judge's decision goes to an enterprise judge. -/
theorem ipec_dj : table1 .ipec .dj .other = [.enterpriseJudge] := rfl

/-- A first appeal under Table 1 never goes to the Supreme Court except
from a Divisional Court in contempt proceedings. -/
theorem sc_only_from_dc_contempt (c : FirstCourt) (j : Decider) (k : DecisionKind)
    (h : Dest.sc ∈ table1 c j k) : c = .high ∧ j = .dc ∧ k = .contempt := by
  cases c <;> cases j <;> cases k <;> simp [table1] at h ⊢

/-- The Supreme Court route from a Divisional Court in contempt proceedings
needs permission (r 52.3(1)(c)(i)). -/
theorem dc_contempt_needs_permission (d : Decision) (hl : d.lower = .highCourt)
    (hd : d.divisionalCourt = true) (hc : d.contempt = true) : d.permissionRequired = true := by
  simp [Decision.permissionRequired, Decision.within1c, Decision.c1, hl, hd, hc]

/-- Table 2: insolvency proceedings. -/
inductive Insolvency
  | individual
  | corporate
  deriving DecidableEq, Repr

/-- **Table 2**: the destination of a first appeal in insolvency
proceedings.

[QA pd52a-para3-1-insolvency-rules] Para 3.1 points to r 7.47 of the
revoked Insolvency Rules 1986; the current provision is r 12.59 of the
Insolvency (England and Wales) Rules 2016. -/
def table2 : FirstCourt → Decider → Insolvency → List Dest
  | .county, .dj, .individual => [.hcj]
  | .county, .dj, .corporate => [.hcj, .registrar]
  | .county, .cj, _ => [.hcj]
  | .high, .masterRegistrarDJ, _ => [.hcj]
  | .high, .hcj, _ => [.ca]
  | _, _, _ => []

/-- **Table 3**: family proceedings in the Family Division to which the CPR
apply (for example claims under the Inheritance (Provision for Family and
Dependants) Act 1975). -/
def table3 : Decider → List Dest
  | .dj => [.hcjfd]
  | .hcj => [.ca]
  | _ => []

/-- **Para 3.5** (art 6 of the 2016 Order): a second appeal goes to the
Court of Appeal, except where s 13 of the Administration of Justice Act
1960 applies or the original decision was that of an officer authorised by
the Lord Chancellor to assess costs. -/
def secondAppealDest (section13 originalByCostsOfficer : Bool) : Option Dest :=
  if section13 || originalByCostsOfficer then none else some .ca

/-! ## Para 3.9: appellant's notice filed in the wrong court -/

/-- Para 3.9: the steps before a court officer notifies a party that the
appeal court has no jurisdiction. -/
structure WrongCourt where
  /-- The court lacks jurisdiction to issue the notice. -/
  noJurisdiction : Bool
  /-- The appeal court is the Court of Appeal. -/
  courtOfAppeal : Bool
  /-- (2)(a) the officer conferred with a judge of the appeal court. -/
  conferredWithJudge : Bool
  /-- (2)(b) in the Court of Appeal, the officer conferred with an officer
  exercising the Court's jurisdiction under r 52.24. -/
  conferredWithOfficer : Bool
  deriving DecidableEq, Repr

/-- **Para 3.9(1)–(2)**: the court officer may notify the party. -/
def WrongCourt.mayNotify (w : WrongCourt) : Bool :=
  w.noJurisdiction && (w.conferredWithJudge || (w.courtOfAppeal && w.conferredWithOfficer))

/-- **Para 3.9(3)**: a Court of Appeal officer's notification under para
3.9(1) is not open to review or reconsideration under r 52.24(5)–(6). -/
def reviewAvailable (byCourtOfAppealOfficerUnder3_9 : Bool) : Bool :=
  !byCourtOfAppealOfficerUnder3_9 && mayRequestReview .courtOfficer

/-- Other decisions of a Court of Appeal officer remain reviewable by a
single judge. -/
theorem other_officer_decisions_reviewable : reviewAvailable false = true := rfl

/-! ## Section IV: permission and allocation -/

/-- **Para 4.A1**: the groups of judges who may hear appeals to the High
Court.

[QA pd52a-para4-a1-groups] Group A is defined by reference to paragraphs
(1), (2) and (4) of the Table in s 9(1) of the Senior Courts Act 1981.
Entries 2 and 4 were omitted from the Table from 1 October 2022; only
entry 1 (a judge of the Court of Appeal) remains of the three. The model
treats Group A as a High Court Judge or a person authorised under the
remaining entry. -/
inductive JudgeGroup
  /-- Group A: a High Court Judge, or a person authorised under the Table in
  s 9(1) as listed in para 4.A1. -/
  | a
  /-- Group C: authorised under entry 4A (the Senior President of
  Tribunals) or 5 (a Circuit judge). -/
  | c
  /-- Group D: authorised under entry 6 (a Recorder or a person within
  s 9(1ZB)) or appointed a deputy under s 9(4). -/
  | d
  /-- Any other person authorised under s 9 who is not in Group A. -/
  | otherB
  deriving DecidableEq, Repr

/-- Group B: anyone authorised under s 9 who is not a Group A Judge. -/
def JudgeGroup.isB : JudgeGroup → Bool
  | .a => false
  | _ => true

/-- Groups C and D are within Group B. -/
theorem c_d_are_b : JudgeGroup.c.isB = true ∧ JudgeGroup.d.isB = true := ⟨rfl, rfl⟩

/-- The lower court for paras 4.3–4.4. -/
inductive LowerJudge
  /-- 4.3: a Master. -/
  | master
  /-- 4.3A: a Registrar in Bankruptcy. -/
  | registrar
  /-- 4.3B: a District Judge of the High Court. -/
  | highCourtDJ
  /-- 4.4(a)(ii)(A): a Recorder in the County Court. -/
  | countyRecorder
  /-- 4.4(a)(ii)(B): any other County Court judge (other than a District
  Judge in Companies Acts proceedings). -/
  | countyOther
  deriving DecidableEq, Repr

/-- The facts about the judge proposed to hear an appeal. -/
structure Hearer where
  group : JudgeGroup
  /-- The circumstances are exceptional. -/
  exceptional : Bool
  /-- The judge is authorised to hear the appeal by the person named in the
  paragraph (Judge in Charge of the King's Bench List, President of the
  Business and Property Division, or the Appropriate Presiding or
  Supervising Judge). -/
  authorised : Bool
  /-- 4.3B(b)(ii): a Group C Judge sitting in the High Court. -/
  sittingInHighCourt : Bool
  deriving DecidableEq, Repr

/-- **Paras 4.3(a), 4.3A, 4.3B(a), 4.4(a)(i)**: an application for permission
to appeal to the High Court from these judges is heard by a Group A
Judge. -/
def mayHearPermission (_ : LowerJudge) (h : Hearer) : Bool := h.group == .a

/-- **Paras 4.3(b), 4.3A, 4.3B(b), 4.4(a)(ii)**: who may hear the appeal once
permission is given. -/
def mayHearAppeal : LowerJudge → Hearer → Bool
  | .master, h => h.group == .a || (h.group.isB && h.authorised)
  | .registrar, h => h.group == .a
  | .highCourtDJ, h =>
      h.group == .a || (h.group == .c && h.sittingInHighCourt)
        || (h.group == .d && h.exceptional && h.authorised)
  | .countyRecorder, h => h.group == .a || (h.group == .c && h.exceptional && h.authorised)
  | .countyOther, h => h.group == .a || (h.group == .d && h.exceptional && h.authorised)

/-- A Group A Judge may always hear the appeal. -/
theorem group_a_always (l : LowerJudge) (h : Hearer) (ha : h.group = .a) : mayHearAppeal l h = true := by
  cases l <;> simp [mayHearAppeal, ha]

/-- Only a Group A Judge hears appeals from a Registrar. -/
theorem registrar_group_a (h : Hearer) (hh : mayHearAppeal .registrar h = true) : h.group = .a := by
  simpa [mayHearAppeal] using hh

/-- A Group D Judge never hears an appeal from a County Court judge, other
than a Recorder, without both exceptional circumstances and
authorisation. -/
theorem group_d_needs_authority (h : Hearer) (hd : h.group = .d)
    (hh : mayHearAppeal .countyOther h = true) : h.exceptional = true ∧ h.authorised = true := by
  simp [mayHearAppeal, hd] at hh
  exact hh

/-- A Group D Judge cannot hear an appeal from a Recorder at all. -/
theorem group_d_not_from_recorder (h : Hearer) (hd : h.group = .d) :
    mayHearAppeal .countyRecorder h = false := by
  simp [mayHearAppeal, hd]

/-- Para 4.4(b): an appeal to the High Court from a District Judge in
proceedings under the Companies Acts. -/
structure CompaniesAppeal where
  /-- The appeal centre is the Royal Courts of Justice. -/
  rcj : Bool
  hearer : Hearer
  /-- The hearer is a Registrar in Bankruptcy. -/
  hearerIsRegistrar : Bool
  /-- 4.4(b)(i)(A): the Registrar is salaried. -/
  salaried : Bool
  /-- 4.4(b)(iii)(A): a Group A Judge allocated to an Insolvency and
  Companies List or authorised by the President of the Business and
  Property Division. -/
  allocatedOrAuthorisedA : Bool
  deriving DecidableEq, Repr

/-- **Para 4.4(b)(ii)–(iii)**: who may hear the appeal. At the Royal Courts
of Justice the appeal must be heard by a Registrar. At any other appeal
centre it may be heard by a Group A Judge who meets proviso (A), or by a
Group B Judge. Provisos (B) and (C) require authorisation of a Group B Judge
who is a Group D Judge or a Group C Judge. Para 4.4(b)(iii) attaches no
proviso to a Group B Judge who is in neither Group C nor Group D.
[QA pd52a-para4-4-b-iii] -/
def CompaniesAppeal.mayHearAppeal (x : CompaniesAppeal) : Bool :=
  if x.rcj then x.hearerIsRegistrar
  else (x.hearer.group == .a && x.allocatedOrAuthorisedA)
    || ((x.hearer.group == .d || x.hearer.group == .c) && x.hearer.authorised)
    || x.hearer.group == .otherB

/-- Outside the Royal Courts of Justice a Group C or Group D Judge hears a
Companies Acts appeal only with authorisation (para 4.4(b)(iii)(B)–(C)). -/
theorem companies_c_d_need_authority (x : CompaniesAppeal) (hr : x.rcj = false)
    (hg : x.hearer.group = .c ∨ x.hearer.group = .d) (hh : x.mayHearAppeal = true) :
    x.hearer.authorised = true := by
  rcases hg with hg | hg <;> simpa [CompaniesAppeal.mayHearAppeal, hr, hg] using hh

/-- **Para 4.4(b)(i)**: who may hear the application for permission. -/
def CompaniesAppeal.mayHearPermission (x : CompaniesAppeal) : Bool :=
  if x.rcj then x.hearerIsRegistrar && x.salaried
  else (x.hearer.group == .c || x.hearer.group == .a) && x.mayHearAppeal

/-- **Para 4.5**: an appeal from a District Judge in the County Court may be
allocated to a Recorder only in exceptional circumstances; otherwise to a
Circuit Judge. -/
def mayAllocateWithinCounty (toRecorder exceptional : Bool) : Bool :=
  !toRecorder || exceptional

/-- **Para 4.5A**: who may hear an application made within an appeal to the
High Court or within the County Court. Applications for permission to
appeal are excluded. -/
def mayHearApplicationWithin (couldHearAppeal groupCFromCircuitJudge isPermission : Bool) :
    Bool :=
  !isPermission && (couldHearAppeal || groupCFromCircuitJudge)

/-- Para 4.5A never extends to an application for permission to appeal. -/
theorem within_not_permission (a b : Bool) : mayHearApplicationWithin a b true = false := by
  simp [mayHearApplicationWithin]

/-- **Para 4.1**: where to apply for permission outside contempt
proceedings and appeals from the Court of Appeal: to the lower court at the
decision hearing, or to the appeal court (in the appellant's notice, r 52.12)
where the lower court refused or no application was made to it. -/
def appealCourtRouteOpen (lowerCourtRefused appliedBelow : Bool) : Bool :=
  lowerCourtRefused || !appliedBelow

/-- **Para 4.2**: the appellant's notice form. -/
def appellantsNoticeForm (smallClaimsTrack : Bool) : String :=
  if smallClaimsTrack then "N164" else "N161"

/-- Para 4.6: matters the court may take into account on permission to
appeal a case management decision. -/
structure CaseManagementFactors where
  /-- (a) the issue is significant enough to justify the costs of an
  appeal. -/
  significantEnough : Bool
  /-- (b) the procedural consequences of an appeal (for example loss of the
  trial date) outweigh the significance of the decision. -/
  consequencesOutweigh : Bool
  /-- (c) it would be more convenient to decide the issue at or after
  trial. -/
  betterAtTrial : Bool
  deriving DecidableEq, Repr

/-- Para 4.6: decisions that are case management decisions. -/
inductive CaseManagementDecision
  | rule3_1_2
  | disclosure
  | witnessStatements
  | expertsReports
  | timetable
  | addingParty
  | securityForCosts
  deriving DecidableEq, Repr

/-- [QA pd52a-county-courts] **Para 4.7**: a second appeal (from a decision of the County Court or
High Court made on appeal) is made to the Court of Appeal, unless para 4.8
applies. -/
def secondAppealCourt (contemptFirstAppealByDCOrHCJ : Bool) : Court :=
  if contemptFirstAppealByDCOrHCJ then .supremeCourt else .courtOfAppeal

/-- **Para 4.8**: a second appeal in contempt proceedings from a single High
Court judge on appeal lies to the Supreme Court with permission. The rules
agree: r 52.7A applies (r 52.7A(1)(a), r 52.3(1)(c)(ii)), and permission is
required. -/
theorem para4_8_matches_rules (d : Decision) (hl : d.lower = .highCourt)
    (hd : d.divisionalCourt = false) (ha : d.madeOnAppeal = true) (hc : d.contempt = true) :
    d.rule527AApplies = true ∧ d.permissionRequired = true := by
  constructor
  · simp [Decision.rule527AApplies, Decision.c2, hl, hd, ha, hc]
  · simp [Decision.permissionRequired, Decision.within1c, Decision.c1, Decision.c2, hl, hd, ha, hc]

/-! ## Section V: skeleton arguments -/

/-- Para 5.1(2)–(4): the requirements for a skeleton argument. -/
structure Skeleton where
  concise : Bool
  /-- Defines and confines the areas of controversy. -/
  definesAndConfines : Bool
  numberedParagraphs : Bool
  crossReferenced : Bool
  /-- Self-contained, incorporating nothing by reference from earlier
  skeletons. -/
  selfContained : Bool
  /-- No extensive quotations. -/
  noExtensiveQuotations : Bool
  /-- 5.1(3): documents relied on are identified. -/
  documentsIdentified : Bool
  /-- 5.1(4)(a)–(b): for each authority, the proposition and the supporting
  passages. -/
  authoritiesExplained : Bool
  /-- 5.1(4): more than one authority is cited for some proposition. -/
  multipleAuthorities : Bool
  /-- 5.1(4): the reason for citing more than one is given. -/
  multipleExplained : Bool
  deriving DecidableEq, Repr

def Skeleton.complies (s : Skeleton) : Bool :=
  s.concise && s.definesAndConfines && s.numberedParagraphs && s.crossReferenced
    && s.selfContained && s.noExtensiveQuotations && s.documentsIdentified
    && s.authoritiesExplained && (!s.multipleAuthorities || s.multipleExplained)

/-- **Para 5.1(5)**: the cost of a skeleton that does not comply, or was
filed late, is not allowed on assessment unless the court directs. -/
def skeletonCostAllowed (s : Skeleton) (filedInTime courtDirects : Bool) : Bool :=
  (s.complies && filedInTime) || courtDirects

/-! ## Section VI: disposal by consent -/

/-- **Paras 6.1–6.2**: an appellant's request to dismiss its own application
or appeal. The usual order is for the appellant to pay the costs; dismissal
without costs needs a letter signed by the respondent consenting. -/
def withoutCostsAvailable (respondentSignedLetter : Bool) : Bool := respondentSignedLetter

/-- **Para 6.4**: the court may allow an appeal by consent where satisfied
that the decision below was wrong or unjust for serious irregularity, or set
aside or vary the order by consent, without deciding the merits, for good and
sufficient reasons. -/
def mayAllowOrSetAsideByConsent (wrongOrUnjust goodReasons : Bool) : Bool :=
  wrongOrUnjust || goodReasons

/-- **Para 6.5**: any disposal where a party is a child or protected party
requires the court's approval. -/
def consentDisposalEffective (childOrProtected approved : Bool) : Bool :=
  !childOrProtected || approved

/-! ## Section VII: reopening appeals -/

/-- **Para 7.2**: a copy of the application for permission to reopen is
served on another party only if the court directs. -/
def serveApplication (courtDirects : Bool) : Bool := courtDirects

/-- **Para 7.3**: a party served by direction may file and serve a written
statement within 14 days of service on it. -/
abbrev responseInTime (cal : Calendar) (servedOn filedOn : Date) : Prop :=
  withinDaysAfter cal 14 servedOn filedOn

/-- Permission to reopen cannot be granted unless the court has directed
service under para 7.2 (r 52.30(6)): the application cannot succeed without
the other party being served. -/
theorem no_grant_without_direction (h : ReopeningPermissionHandling)
    (hd : serveApplication h.directedServiceOnOtherParty = false) : ¬ h.mayGrant :=
  no_grant_without_notice h hd

/-- **Para 7.4**: the application is considered on paper by a single judge;
there is an oral hearing only if the judge exceptionally directs one
(r 52.30(5)). -/
theorem paper_by_default (h : ReopeningPermissionHandling) (hn : h.oralHearingDirected = false) :
    h.oralHearing = false := hn

/-! ## Section VIII: transitional provisions -/

/-- 1 October 2012: commencement of PDs 52A–52E (para 8.1). -/
def commencement : Date := Date.ofYMD 2012 10 1

/-- **Para 8.1–8.2**: PDs 52A–52E apply to an appeal where the appeal notice
was filed, or permission to appeal given, on or after 1 October 2012, or
where the appeal court so directs. -/
def pdsApply (noticeFiled permissionGiven : Option Date) (courtDirects : Bool) : Bool :=
  courtDirects
    || (match noticeFiled with | some d => decide (commencement.num ≤ d.num) | none => false)
    || (match permissionGiven with | some d => decide (commencement.num ≤ d.num) | none => false)

/-! ## Dated examples -/

abbrev ymd := Date.ofYMD

/-- Para 7.3: copy of the application served on Friday 5 March 2027: the
written statement may be filed up to Friday 19 March. -/
example : responseInTime Calendar.englandWales (ymd 2027 3 5) (ymd 2027 3 19) := by decide
example : ¬ responseInTime Calendar.englandWales (ymd 2027 3 5) (ymd 2027 3 20) := by decide

/-- Para 8.1: a notice filed on 28 September 2012, with permission given on
2 October 2012, is within the 2012 practice directions. -/
example : pdsApply (some (ymd 2012 9 28)) (some (ymd 2012 10 2)) false = true := by decide
example : pdsApply (some (ymd 2012 9 28)) none false = false := by decide

end PD52A
end CPR
