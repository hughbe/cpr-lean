import CPR.Part02.Interpretation
import CPR.Part02.Time
import CPR.Part25.Main
import CPR.Part40.Main
import CPR.Part57A.Main

/-!
# Practice Direction – Insolvency Proceedings

The practice direction has no number and supplements no single CPR Part. It
applies to insolvency proceedings under the Insolvency Act 1986 and the
Insolvency (England and Wales) Rules 2016 (S.I. 2016/1024, "IR 2016"), to
which the CPR do not apply except as IR 2016 applies them (r 2.1(2), first
row of the table; `insolvency_excluded_from_CPR`). The practice direction
calls itself the "IPD" (para 1.1).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/insolvency_pd>,
page "Updated: Tuesday, 7 February 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The Insolvency Act 1986,
IR 2016 and the CPR rules it cites are read from legislation.gov.uk (up to
date to 14 December 2026).

Files:

* `Main.lean` (this file): Part One, paras 1–7 (general provisions).
* `Company.lean`: Part Two, paras 8–10 (company insolvency), and Part Seven,
  para 22 (unfair prejudice petitions).
* `Personal.lean`: Part Three, paras 11–16 (personal insolvency).
* `Appeals.lean`: Parts Four to Six, paras 17–21 (appeals, the Settlement
  Finality Regulations, remuneration of office-holders).

Each file imports only CPR Part files and type-checks on its own.

| Para      | Subject                                                       | Status |
|-----------|---------------------------------------------------------------|--------|
| 1.1       | Definitions: the Act, Insolvency Rules, judges, court, RCJ    | formalised (`Source`, `Level`, `Judge`, `Court`) |
| 2.1–2.2   | Coming into force; pending proceedings listed in a hearing centre | formalised (`Pending.para3Applies`) |
| 3.1–3.4   | Which judge hears which applications                          | formalised (`mayBeListedBefore`; linked to r 25.5(4)) |
| 3.5       | Factors for referring to another level of judge               | structural |
| 3.6–3.7   | Transfer from a County Court hearing centre; Local Business   | formalised (`mustTransfer`, `Destination.allowed`) |
| 3.8–3.10  | Review on paper by the specialist judge; options; order       | structural (`ReviewFactors`, `TransferOption`) |
| 4.1       | Information prescribed for starting proceedings               | structural |
| 5.1–5.5   | Service: CPR Part 6 through IR 2016 Sch 4; certificates       | formalised (`cprPart6Applies`, `Certificate.complies`) |
| 6.1       | Drawing up orders; draft orders with applications             | formalised (linked to r 40.3(1)) |
| 7.1       | Urgent applications                                           | structural |
| 8.1–8.2   | Notices of appointment of administrators; electronic filing   | structural (`Company.lean`) |
| 8.3       | Extension of an administration: one month before the end     | formalised (`Company.lean`) |
| 9.1–9.2   | Statutory demand; search for prior petitions                  | formalised (`Company.lean`) |
| 9.3       | Fee and deposit; 7 calendar days for the deposit              | formalised (`Company.lean`) |
| 9.4–9.7   | Contents of the petition; statement of truth within ten business days | formalised (`Company.lean`) |
| 9.8       | Notice of the petition; copies 5 business days before the hearing | formalised (`Company.lean`) |
| 9.9       | Errors in petitions                                           | formalised (`Company.lean`) |
| 9.10      | Rescission: 5 business days; who may apply; costs             | formalised (`Company.lean`; linked to IR 2016 r 12.59(3)) |
| 9.11      | Validation orders (s 127)                                     | formalised (`Company.lean`) |
| 10.1–10.3 | Applications dealt with by court officers                     | formalised (`Company.lean`) |
| 11.1–11.3 | Statutory demands: contents and service                       | formalised (`Personal.lean`) |
| 11.4      | Setting aside a statutory demand: 18 days                     | formalised (`Personal.lean`; linked to IR 2016 rr 10.1(10), 10.4(2)) |
| 12.1–12.4 | Bankruptcy petitions: listing, content, searches, deposit     | formalised (`Personal.lean`) |
| 12.5      | Certificates of continuing debt and of notice of adjournment  | formalised (`Personal.lean`) |
| 12.6      | Extension of the hearing date: two clear working days         | formalised (`Personal.lean`) |
| 12.7      | Service of petitions other than personally                    | formalised (`Personal.lean`) |
| 12.8      | Validation orders (s 284)                                     | formalised (`Personal.lean`) |
| 13.1–13.3 | Applications dealt with by court officers                     | formalised (`Personal.lean`) |
| 14.1–14.7 | Orders without attendance                                     | formalised (`Personal.lean`) |
| 15.1      | Bankruptcy restrictions undertakings                          | formalised (`Personal.lean`; linked to IR 2016 r 11.11) |
| 16.1–16.3 | Persons at risk of violence                                   | formalised (`Personal.lean`) |
| 17.1–17.4 | Routes of appeal                                              | formalised (`Appeals.lean`; linked to IR 2016 r 12.59) |
| 18.1–18.2 | Permission to appeal                                          | formalised (`Appeals.lean`; linked to r 52.3(2)) |
| 19.1–19.3 | Where appeals are filed                                       | formalised (`Appeals.lean`) |
| 20–20.1   | Settlement Finality Regulations: statement in the application | formalised (`Appeals.lean`) |
| 21–21.2   | Remuneration: objective and guiding principles                | structural (`Appeals.lean`) |
| 21.3      | Hearing of a remuneration application                         | structural (`Appeals.lean`) |
| 21.4–21.7 | Evidence on a remuneration application                        | formalised (`Appeals.lean`) |
| 21.8–21.9 | Payments on account; costs of the application                 | formalised (`Appeals.lean`) |
| 22.1–22.6 | Unfair prejudice petitions and validation orders              | formalised (`Company.lean`) |

Counts: 33 formalised, 0 partial, 7 structural, 0 omitted (40 rows).

A row marked formalised has declarations for the requirements of its
paragraphs that can be stated as conditions. These paragraphs within such
rows describe practice or refer to a rule and have no declaration: 9.1,
9.11.1, 9.11.3, 9.11.9, 11.1, 11.4.5, 11.4.6, 12.1, 12.2.1(2), 12.2.3,
12.2.4, 12.5.2, 12.5.4, 12.6.1(3), 12.6.2, 12.6.3, 12.8.1, 12.8.3, 12.8.5,
12.8.9, 12.8.10, 14.2, 14.3(3), 14.5, 14.7, 16.2, 17.1 and 17.3(1).

## Source check

The IR 2016 rules the practice direction cites are in the arrangement of
rules on legislation.gov.uk with headings that fit the use made of them:
rr 3.20–3.22 (appointment out of court business hours), 7.3 (the statutory
demand), 7.5–7.7 (contents, verification, presentation and filing of the
petition), 7.9, 7.10 (notice of petition), 7.13, 7.14, 7.17, 7.23 (petition
dismissed), 8.6, 8.15, 8.18, 8.24, 10.1–10.3, 10.5, 10.8–10.10, 10.19,
10.22 (headed "Postponement of hearing"; paras 12.6 and 13.1(1) call it
extension of the hearing date), 10.23, 10.27, 10.29, 10.38, 10.39, 10.48,
10.165, 11.11, 12.2, 12.30, 12.32, 12.59, 18.22, 18.30, 20.1–20.6 and
Schedules 4, 5, 10 and 11. Rule 12.30(1) lets the High Court transfer
proceedings "to a specified hearing centre", the words of paras 10.1(4) and
13.1(2)(a). Rule 12.32(2) requires the official receiver's report on a
transfer application to state that the petitioner (or the debtor in debt
relief order proceedings) consents or has had at least 14 days' notice; the
14 days' notice to an incumbent office-holder in paras 10.3 and 13.3 is the
practice direction's own. Regulation 22(1) of S.I. 1999/2979 is as para 20
describes it. Points in the text:

* [QA pdinsolvency-pd51o] Paras 8.1, 8.2, 9.3.2, 11.4.3 and 12.4.1 refer to
  "Electronic Practice Direction 51O" (printed "510" in paras 8.2 and 9.3.2).
  The rules index lists PD 51O as omitted; electronic filing is now governed
  by PD 5C, which has no 7-day rule for the official receiver's deposit and
  refers back to this practice direction for payment of the deposit
  (`Company.lean`: `depositDeadline`).
* [QA pdinsolvency-bpd] Paras 1.1(11), 3.6, 4.1, 17.2(5) and 17.4(7) use
  "Business and Property Courts", and para 3.6(c) refers to the Chancellor of
  the High Court. Since 1 October 2026 the High Court has a Business and
  Property Division (Part 57A, S.I. 2026/817) whose head is the President of
  the Business and Property Division (`royalCourtsOfJustice`).
* [QA pdinsolvency-para2-1] Para 2.1 refers to "PDs 51P – Pilot for
  Insolvency Express Trials", which the rules index lists as omitted.
* [QA pdinsolvency-para1-1] Para 1.1(5) defines the "Service Regulation"
  (Regulation (EC) No 1393/2007), which no longer applies in England and
  Wales and which no other paragraph uses; para 1.1(12) has a stray closing
  square bracket and repeats "as an assessor".
* [QA pdinsolvency-para3-7] Para 3.7(xi) treats "applications for debt
  relief orders under Part 7A of the Act" as County Court business; under
  s 251B(1) of the Act such applications are made to the official receiver
  (`LocalKind.debtReliefOrder`). Item (xi) also has no full stop after it.
* [QA pdinsolvency-para10-1] Para 10.1(3) refers to the official receiver's
  application for a public examination under "s.133(1)(c)"; the application
  is made under s 133(1), and para (c) covers only persons who are neither
  officers nor office-holders (`Company.lean`: `OfficerMatter`).
* [QA pdinsolvency-para15-1] Para 15.1 places the duty to file and send a
  bankruptcy restrictions undertaking on "the Secretary of State or official
  receiver"; IR 2016 r 11.11 places it on the Secretary of State
  (`Personal.lean`: `BRUFiling`).
* [QA pdinsolvency-para17-recorder] Paras 17.2(5) and 17.4(8) give a route
  of appeal from a Recorder, but paras 17.2(3) and 17.4(3) give no route for
  an application for permission to appeal from a Recorder
  (`Appeals.lean`: `permissionLiesTo`).
* [QA pdinsolvency-para17-4-1] Para 17.4(1) describes r 12.59 as covering
  "Parts 1 to 7 of the Act"; since 1 October 2021 r 12.59 covers Part A1 to 7
  (`Appeals.lean`: `pdCorporateScope`).
* [QA pdinsolvency-para18-2] Para 18.2 requires the permission of the Court
  of Appeal for any appeal from a High Court Judge; for a first appeal from a
  High Court Judge sitting at first instance, r 52.3(2)(a) also allows the
  judge to grant permission (`Appeals.lean`: `para18_2_conflict`).
* [QA pdinsolvency-para21-4-4] Para 21.4.4 refers to "this paragraph
  19.4.4"; it means para 21.4.4.
* [QA pdinsolvency-para22-2] Paras 22.2–22.6 refer to a validation order "in
  the standard form", which no paragraph sets out or identifies
  (`Company.lean`: `ValidationStance`).
* [QA pdinsolvency-slips] Para 14.4 refers to "sub-paragraphs 3(a) or (b)
  above" for para 14.3(3)(a) or (b); para 22.1 refers to "the 2006 Act",
  which para 1.1 does not define; para 22.5 omits "a" before "validation
  order".
* [QA pdinsolvency-para17-4-deputy] Paras 17.4(3), (4), (7), (8) and (9)
  send corporate insolvency appeals to a High Court Judge "but not to a
  Deputy". Rule 12.59(2)(b) sends them "to a High Court Judge", and
  r 12.59(4) includes a deputy in each of its definitions
  (`Appeals.lean`: `para17_4_excludes_deputies`).
* [QA pdinsolvency-para12-5-4] Para 12.5.4 repeats the two sentences of
  para 12.5.2 and refers to "this certificate", though para 12.5.3 requires
  "evidence" of notice of adjournment and mentions no certificate. The last
  sentences of paras 12.4.2 and 12.4.3 both say when the deposit is treated
  as paid (`Personal.lean`: `AdjournmentEvidence`).
* [QA pdinsolvency-para12-7-1] Para 12.7.1(2)(b) repeats "the appointment
  letter should state that" inside a sub-paragraph that already follows
  those words, and para 21.6 reads "an explanation as to why a decision to
  exclude such material should be included" (`Personal.lean`:
  `ServiceSteps`).
* [QA pdinsolvency-contents] The contents table names Part Six
  "Applications relating to the Remuneration of Appointees" and Part Seven
  "Unfair Prejudice Petitions and Winding up"; the body headings are
  "Applications relating to the Remuneration of Office-holders" and "Unfair
  Prejudice Petitions, Winding up and Validation Orders".

Time: IR 2016 Sch 5 para 1 applies CPR r 2.8, except r 2.8(4), to periods in
days in the Act and IR 2016. The practice direction states most of its own
short periods in business days or working days, so non-business days are
excluded by its words. Periods are read as clear days (r 2.8(3)). "Working
days" (paras 12.6.1 and 14.6) is read as business days.

The practice direction does not define "business day". Section 251 of the
Act defines it, for company insolvency, as any day other than a Saturday, a
Sunday, Christmas Day, Good Friday or a bank holiday in any part of Great
Britain. IR 2016 r 1.2 defines it, for the Rules as they relate to Parts 7A
to 10 of the Act, by reference to bank holidays in England and Wales, and
refers to s 251 for the Rules as they relate to Parts A1 to 7. The
definitions that count business days take the calendar as an argument.
-/

namespace CPR
namespace PDInsolvency

open Date Calendar Part02

/-! ## Para 1.1: definitions -/

/-- The CPR do not apply to insolvency proceedings (r 2.1(2), first row of
the table). The rules for them are made under ss 411 and 412 of the
Insolvency Act 1986, the same sections para 1.1(2) names for the
"Insolvency Rules". -/
theorem insolvency_excluded_from_CPR :
    Part02.ExcludedKind.insolvency ∈ Part02.ExcludedKind.all ∧
      Part02.ExcludedKind.enactments .insolvency = [⟨"Insolvency Act", 1986, "ss 411 and 412"⟩] :=
  ⟨Part02.ExcludedKind.mem_all _, rfl⟩

/-- Para 1.1(6): the enactments under which proceedings may be brought. -/
inductive Source
  /-- (a) Parts 1 to 11 of the Act. -/
  | actPartsOneToEleven
  /-- (a) the Insolvency Rules. -/
  | insolvencyRules
  /-- (a) the Administration of Insolvent Estates of Deceased Persons Order
  1986 (S.I. 1986/1999). -/
  | deceasedPersonsOrder
  /-- (a) the Insolvent Partnerships Order 1994 (S.I. 1994/2421). -/
  | insolventPartnershipsOrder
  /-- (a) the Limited Liability Partnerships Regulations 2001. -/
  | llpRegulations
  /-- (b) the EU Regulation on Insolvency Proceedings (para 1.1(4)). -/
  | euRegulation
  /-- (b) the Cross-Border Insolvency Regulations 2006 (S.I. 2006/1030). -/
  | crossBorderRegulations
  /-- (c) s 423 of the Act (transactions defrauding creditors). -/
  | section423
  /-- Any other enactment. -/
  | other
  deriving DecidableEq, Repr

/-- Para 1.1(6): proceedings are "insolvency proceedings". An application
under s 423 counts only in an insolvency context. -/
def Source.isInsolvencyProceedings (s : Source) (insolvencyContext : Bool) : Bool :=
  match s with
  | .section423 => insolvencyContext
  | .other => false
  | _ => true

/-- A s 423 application made outside an insolvency context is not insolvency
proceedings. -/
theorem s423_needs_context : Source.section423.isInsolvencyProceedings false = false := rfl

/-- Para 1.1(8): the levels of judge the practice direction uses. -/
inductive Level
  /-- (a) a District Judge of the County Court, appointed under s 6(1)
  County Courts Act 1984. -/
  | districtJudge
  /-- (b) a District Judge sitting in a district registry with insolvency
  jurisdiction, as a District Judge of the High Court under s 100 Senior
  Courts Act 1981. -/
  | districtJudgeDR
  /-- (c) a Circuit Judge sitting under s 5(1)(a) County Courts Act 1984. -/
  | circuitJudge
  /-- A Recorder (paras 17.2(5) and 17.4(8); para 1.1 does not define the
  term). -/
  | recorder
  /-- (d) an Insolvency and Companies Court Judge, appointed under s 89(1)
  Senior Courts Act 1981 (formerly Registrar in Bankruptcy). -/
  | iccJudge
  /-- (e) a High Court Judge listed in s 4(1) Senior Courts Act 1981. -/
  | highCourtJudge
  deriving DecidableEq, Repr

/-- Para 1.1(9): the provision under which a deputy at each level is
appointed or acts. A Recorder has no deputy. -/
def Level.deputyProvision : Level → Option String
  | .districtJudge => some "s 8 County Courts Act 1984"
  | .districtJudgeDR => some "s 102 Senior Courts Act 1981"
  | .circuitJudge => some "s 24 Courts Act 1971"
  | .iccJudge => some "s 91 Senior Courts Act 1981"
  | .highCourtJudge => some "s 9(1) or s 9(4) Senior Courts Act 1981"
  | .recorder => none

/-- A judge: a level, and whether the judge is a deputy. -/
structure Judge where
  level : Level
  deputy : Bool
  deriving DecidableEq, Repr

/-- Para 1.1(9): a judge falls within the definition of level `l`. Deputies are
included unless the paragraph using the definition excludes them
(`deputiesExcluded`), as paras 17.2(3), 17.2(5) and 17.4 do with "but not to
a Deputy". -/
def Judge.answers (j : Judge) (l : Level) (deputiesExcluded : Bool) : Bool :=
  j.level == l && (!deputiesExcluded || !j.deputy)

/-- A deputy ICC Judge is an "ICC Judge" unless deputies are excluded. -/
theorem deputy_icc_included : Judge.answers ⟨.iccJudge, true⟩ .iccJudge false = true := rfl

theorem deputy_icc_excluded : Judge.answers ⟨.iccJudge, true⟩ .iccJudge true = false := rfl

/-- Para 1.1(10): a court within the practice direction. -/
inductive Court
  | highCourt
  /-- A County Court hearing centre; the field says whether it has
  insolvency jurisdiction. -/
  | countyCourt (insolvencyJurisdiction : Bool)
  deriving DecidableEq, Repr

/-- Para 1.1(10): "Court" means the High Court or a County Court hearing
centre with insolvency jurisdiction. -/
def Court.isCourt : Court → Bool
  | .highCourt => true
  | .countyCourt j => j

/-- Para 1.1(11): the "Royal Courts of Justice" are the business and
property courts at the Rolls Building, which r 57A.1(a) now calls the
Business and Property Division at the Rolls Building.

[QA pdinsolvency-bpd] The paragraph still uses "Business and Property
Courts of England and Wales". -/
def royalCourtsOfJustice : Part57A.HighCourtSeat := .rollsBuildingBPD

theorem royalCourtsOfJustice_inBPD : royalCourtsOfJustice.inBPD = true := rfl

/-! ## Para 2: coming into force -/

/-- Para 2.1: the practice direction came into force on 4 July 2018. -/
def commencement : Date := Date.ofYMD 2018 7 4

/-- Para 2.2: the date by reference to which a hearing centre's former
jurisdiction is tested (24 April 2018). -/
def formerJurisdictionDate : Date := Date.ofYMD 2018 4 24

/-- Para 2.2: a petition or application pending on 4 July 2018. -/
structure Pending where
  /-- It was already listed for a hearing at a County Court hearing centre. -/
  listedAtHearingCentre : Bool
  /-- That hearing centre would have had jurisdiction to hear and determine
  it as at 24 April 2018. -/
  hadJurisdiction : Bool
  /-- The court considers, or the parties agree, that a transfer under
  para 3.6 would be appropriate. -/
  transferAppropriate : Bool
  deriving DecidableEq, Repr

/-- Para 2.2: para 3 applies to a pending matter unless it was listed at a
hearing centre that had jurisdiction on 24 April 2018 and no transfer is
thought appropriate. -/
def Pending.para3Applies (p : Pending) : Bool :=
  !(p.listedAtHearingCentre && p.hadJurisdiction) || p.transferAppropriate

/-- 4 July 2018 is a Wednesday. -/
example : commencement.weekday = .wednesday := by decide

/-! ## Paras 3.1–3.4: which judge hears which applications -/

/-- Applications relating to insolvent companies or individuals that
paras 3.2–3.4 single out. Interim remedies are given by their r 25.1(1)
letter. -/
inductive Application
  /-- 3.2(1): committal for contempt. -/
  | committal
  /-- 3.2(2), 3.3(5): an interim remedy, by its r 25.1(1) letter. A search
  order (r 25.1(1)(h)) and a freezing order (r 25.1(1)(f)) fall under 3.2(2).
  Any other injunction under s 37 Senior Courts Act 1981 (r 25.1(1)(a)) and
  an ancillary order under r 25.1(1)(g) fall under 3.3(5). Paras 3.2–3.4 do
  not name the other r 25.1(1) remedies, which follow para 3.1. -/
  | interimRemedy (r : Part25.Remedy)
  /-- 3.3(1): an administration order. -/
  | administrationOrder
  /-- 3.3(2), 3.4(1): an injunction under the court's inherent jurisdiction
  (for example, to restrain presentation or advertisement of a winding-up
  petition). -/
  | inherentJurisdiction
  /-- 3.3(3), 3.4(2): an interim application, or one for directions or case
  management, after the proceedings have been referred or adjourned to a
  High Court Judge. -/
  | afterReferralToHCJ
  /-- 3.3(4): the appointment of a provisional liquidator. -/
  | provisionalLiquidator
  /-- Any other petition or application (para 3.1). -/
  | other
  deriving DecidableEq, Repr

/-- The listing tiers of paras 3.1–3.4. -/
inductive Tier
  /-- 3.2: only a High Court Judge. -/
  | hcjOnly
  /-- 3.3 (items not relaxed by 3.4): a High Court Judge or ICC Judge. -/
  | hcjOrIcc
  /-- 3.3 with 3.4: also a District Judge Sitting in a District Registry,
  with the consent of the Supervising Judge or their nominee. -/
  | hcjOrIccOrDRWithConsent
  /-- 3.1: the general rule. -/
  | general
  deriving DecidableEq, Repr

/-- Paras 3.2–3.4: the tier of an application. -/
def Application.tier : Application → Tier
  | .committal => .hcjOnly
  | .interimRemedy r =>
      if r = .freezingInjunction ∨ r = .searchOrder then .hcjOnly
      else if r = .interimInjunction ∨ r = .assetInformation then .hcjOrIcc
      else .general
  | .administrationOrder => .hcjOrIcc
  | .provisionalLiquidator => .hcjOrIcc
  | .inherentJurisdiction => .hcjOrIccOrDRWithConsent
  | .afterReferralToHCJ => .hcjOrIccOrDRWithConsent
  | .other => .general

/-- Paras 3.1–3.4: an application may be listed before a judge at level `l`
in the High Court. `consent` is the consent of the Supervising Judge for the
circuit (or their nominee) under para 3.4. Under para 3.1 the general rule
is an initial hearing before an ICC Judge in the Royal Courts of Justice or a
District Judge Sitting in a District Registry; a referral under para 3.5 may
take it to a High Court Judge.

Modelling choice: para 3.3 says its applications may be listed before a High
Court Judge or ICC Judge but not before a District Judge Sitting in a District
Registry "or a District Judge". Para 3.4 relaxes only the first of these, so
a County Court District Judge can never hear a para 3.3 application. -/
def mayBeListedBefore (a : Application) (l : Level) (consent : Bool) : Bool :=
  match a.tier with
  | .hcjOnly => l == .highCourtJudge
  | .hcjOrIcc => l == .highCourtJudge || l == .iccJudge
  | .hcjOrIccOrDRWithConsent =>
      l == .highCourtJudge || l == .iccJudge || (l == .districtJudgeDR && consent)
  | .general => l == .highCourtJudge || l == .iccJudge || l == .districtJudgeDR

/-- Para 3.2(1): only a High Court Judge hears a committal application. -/
theorem committal_only_hcj (l : Level) (c : Bool)
    (h : mayBeListedBefore .committal l c = true) : l = .highCourtJudge := by
  simpa [mayBeListedBefore, Application.tier] using h

/-- The r 25.5 kind of judge for each level. -/
def Level.toPart25 : Level → Part25.Judge
  | .highCourtJudge => .highCourtJudge
  | .districtJudge | .districtJudgeDR => .masterOrDistrictJudge
  | _ => .otherJudge

/-- Para 3.2(2) stays within r 25.5(4): any judge before whom a search order
or freezing order application may be listed is one r 25.5(4) allows to grant
it. -/
theorem para3_2_within_r25_5_4 (r : Part25.Remedy)
    (hr : r = .freezingInjunction ∨ r = .searchOrder) (l : Level) (c : Bool)
    (h : mayBeListedBefore (.interimRemedy r) l c = true) :
    Part25.mayGrantSearchOrFreezing l.toPart25 := by
  have : l = .highCourtJudge := by
    simpa [mayBeListedBefore, Application.tier, hr] using h
  subst this
  exact Or.inl rfl

/-- Para 3.2(2) is narrower than r 25.5(4): an ICC Judge, who is not a High
Court Judge, may not hear a freezing order application under the practice
direction. -/
theorem icc_no_freezing (c : Bool) :
    mayBeListedBefore (.interimRemedy .freezingInjunction) .iccJudge c = false := by
  cases c <;> decide

/-- An ancillary order under r 25.1(1)(g) falls under para 3.3(5): a High
Court Judge or ICC Judge. -/
theorem ancillary_icc (c : Bool) :
    mayBeListedBefore (.interimRemedy .assetInformation) .iccJudge c = true := by
  cases c <;> decide

/-- Para 3.3(5) covers injunctions and the r 25.1(1)(g) ancillary order
only. An application for an interim payment (r 25.1(1)(l)) is not named in
paras 3.2–3.4 and may be listed under the general rule of para 3.1. -/
theorem interim_payment_general (c : Bool) :
    mayBeListedBefore (.interimRemedy .interimPayment) .districtJudgeDR c = true := by
  cases c <;> decide

/-- Para 3.3(1): an administration order application never goes before a
District Judge, whatever consent is given. -/
theorem administration_never_district (c : Bool) :
    mayBeListedBefore .administrationOrder .districtJudgeDR c = false ∧
      mayBeListedBefore .administrationOrder .districtJudge c = false := by
  cases c <;> decide

/-- Para 3.4(1): an inherent-jurisdiction injunction goes before a District
Judge Sitting in a District Registry only with the Supervising Judge's
consent. -/
theorem inherent_dr_iff (c : Bool) :
    mayBeListedBefore .inherentJurisdiction .districtJudgeDR c = c := by
  cases c <;> decide

/-! ## Para 3.5: referral to another level of judge -/

/-- Para 3.5: the factors to which regard must be had when deciding whether
to hear proceedings or refer or adjourn them to a different level of judge.
Structural: the factors are recorded, not weighed. -/
structure ReferralFactors where
  /-- (1) new or controversial points of law, or wide public interest
  implications. -/
  newOrControversial : Bool
  /-- (2) which venue can give the earliest hearing date. -/
  earliestVenue : Bool
  /-- (3) the likely length of the hearing. -/
  likelyLength : Bool
  /-- (4) whether the matter includes or is likely to include matters that a
  High Court Judge must hear under para 3.2. -/
  includesPara3_2Matter : Bool
  deriving DecidableEq, Repr

/-! ## Paras 3.6–3.7: transfer from County Court hearing centres -/

/-- The circuits of England and Wales. -/
inductive Circuit
  | midland
  | northEastern
  | northern
  | southEastern
  | wales
  | western
  deriving DecidableEq, Repr

/-- Para 3.6: where proceedings issued in a County Court hearing centre are
transferred. -/
inductive Destination
  /-- (a) a County Court hearing centre with insolvency jurisdiction located
  at a Business and Property Court in the given circuit. -/
  | bpcHearingCentre (c : Circuit)
  /-- (b) the Central London County Court. -/
  | centralLondon
  /-- (c) a specialist centre on the published list, in the given circuit. -/
  | specialistCentre (c : Circuit)
  deriving DecidableEq, Repr

/-- Para 3.6: a destination is open to proceedings issued in a hearing
centre in circuit `issued`. Central London is open only to proceedings
issued in the South-Eastern circuit. -/
def Destination.allowed (issued : Circuit) : Destination → Bool
  | .bpcHearingCentre c => c == issued
  | .centralLondon => issued == .southEastern
  | .specialistCentre c => c == issued

theorem centralLondon_only_southEastern (c : Circuit) :
    Destination.centralLondon.allowed c = true ↔ c = .southEastern := by
  cases c <;> decide

/-- Para 3.7: the kinds of business the paragraph lists. -/
inductive LocalKind
  /-- (i) applications to set aside statutory demands. -/
  | setAsideStatutoryDemand
  /-- (ii) creditors' winding-up petitions (Local Business if unopposed). -/
  | creditorsWindingUpPetition
  /-- (iii) bankruptcy petitions (Local Business if unopposed). -/
  | bankruptcyPetition
  /-- (iv) applications for income payment orders. -/
  | incomePaymentOrder
  /-- (v) applications for and the conduct of public and private
  examinations. -/
  | examination
  /-- (vi) warrants for arrest in connection with examinations. -/
  | arrestWarrant
  /-- (vii) possession claims by an office-holder against a bankrupt. -/
  | possessionAgainstBankrupt
  /-- (viii) claims under the Trusts of Land and Appointment of Trustees Act
  1996. -/
  | tolata
  /-- (ix) charging orders under s 313 of the Act. -/
  | chargingOrderS313
  /-- (x) the official receiver's applications to suspend discharge from
  bankruptcy (Local Business if unopposed). -/
  | suspendDischarge
  /-- (x) where such an application turns out to be opposed, the official
  receiver's application for an interim suspension pending transfer. -/
  | interimSuspension
  /-- (xi) "applications for debt relief orders under Part 7A of the Act".

  [QA pdinsolvency-para3-7] Under s 251B(1) of the Act an application for a
  debt relief order is made to the official receiver through an approved
  intermediary, not to the court. -/
  | debtReliefOrder
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Para 3.7: whether a matter is Local Business. Items (ii), (iii) and (x)
are Local Business only while unopposed. -/
def LocalKind.isLocalBusiness (k : LocalKind) (opposed : Bool) : Bool :=
  match k with
  | .creditorsWindingUpPetition | .bankruptcyPetition | .suspendDischarge => !opposed
  | .other => false
  | _ => true

/-- Paras 3.6–3.7: proceedings issued in a County Court hearing centre with
insolvency jurisdiction must be transferred unless they are Local Business;
Local Business is transferred only if the local judge considers it
appropriate. -/
def mustTransfer (k : LocalKind) (opposed judgeConsidersTransfer : Bool) : Bool :=
  !k.isLocalBusiness opposed || judgeConsidersTransfer

/-- An unopposed bankruptcy petition stays in the hearing centre unless the
judge decides otherwise; an opposed one is transferred. -/
theorem bankruptcy_petition_transfer :
    mustTransfer .bankruptcyPetition false false = false ∧
      mustTransfer .bankruptcyPetition true false = true := by decide

/-- An application to set aside a statutory demand is Local Business whether
or not it is opposed. -/
theorem set_aside_always_local (o : Bool) :
    LocalKind.setAsideStatutoryDemand.isLocalBusiness o = true := by
  cases o <;> rfl

/-! ## Paras 3.8–3.10: review by the specialist judge -/

/-- Para 3.8: the matters the specialist judge has regard to in deciding
where the application can most fairly be determined. -/
structure ReviewFactors where
  /-- (i) the nature and complexity of the issues. -/
  natureAndComplexity : Bool
  /-- (ii) the amounts involved. -/
  amounts : Bool
  /-- (iii) the location and needs of the parties. -/
  locationAndNeeds : Bool
  /-- (iv) the available judicial resources. -/
  judicialResources : Bool
  /-- (v) all the other circumstances. -/
  otherCircumstances : Bool
  /-- The views of the transferring judge and of the parties in writing. -/
  viewsTakenIntoAccount : Bool
  deriving DecidableEq, Repr

/-- Para 3.9: the specialist judge's options (the list is not exhaustive). -/
inductive TransferOption
  /-- (a) retain everything in the receiving court. -/
  | retain
  /-- (b) retain, but fix the venue of a hearing elsewhere or other than
  physically. -/
  | retainElsewhereVenue
  /-- (c) return the proceedings to be dealt with as Local Business. -/
  | returnAsLocal
  /-- (d) retain, but transfer some part back as Local Business. -/
  | splitBack
  /-- Any other option. -/
  | other
  deriving DecidableEq, Repr

/-- Para 3.10: the decision is recorded in an order made of the specialist
judge's own initiative. -/
structure TransferDecision where
  option : TransferOption
  recordedInOrder : Bool
  deriving DecidableEq, Repr

/-! ## Para 5: service of court documents -/

/-- Paras 5.1–5.2: whether CPR Part 6 governs service of a court document.
IR 2016 Sch 4 para 1(2) applies CPR Part 6 "except where this Schedule
provides otherwise or the court otherwise approves or directs". -/
def cprPart6Applies (schedule4ProvidesOtherwise courtDirectsOtherwise : Bool) : Bool :=
  !schedule4ProvidesOtherwise && !courtDirectsOtherwise

/-- Para 5.3 (IR 2016 Sch 4 para 6(3)): a certificate of service. -/
structure Certificate where
  /-- The court directed service in a particular manner. -/
  courtDirectedManner : Bool
  /-- A sealed copy of the order directing that manner is attached. -/
  sealedOrderAttached : Bool
  deriving DecidableEq, Repr

/-- Para 5.3: the certificate complies. -/
def Certificate.complies (c : Certificate) : Bool :=
  !c.courtDirectedManner || c.sealedOrderAttached

/-- Documents for para 5.5. -/
inductive Document
  | statutoryDemand
  | petition
  | application
  | order
  deriving DecidableEq, Repr

/-- Para 5.5: a statutory demand is not a court document, so paras 5.1–5.4
do not govern its service (para 11.2 and IR 2016 r 10.2 do). -/
def Document.isCourtDocument : Document → Bool
  | .statutoryDemand => false
  | _ => true

/-! ## Para 6: drawing up orders -/

/-- Para 6.1: who draws up an order in insolvency proceedings: the parties,
unless the court directs otherwise. -/
def drafter (courtDirectsOtherwise : Bool) : Part40.Drafter :=
  if courtDirectsOtherwise then .court else .party

/-- Para 6.1 reverses the default of r 40.3(1): where none of the r 40.3
exceptions applies, the CPR have the court draw up the order, and the
practice direction has the parties do so. -/
theorem para6_1_reverses_r40_3 (x : Part40.DrawingUp) (h1 : x.dispensed = false)
    (h2 : x.partyOrderedToDraw = false) (h3 : x.partyAgreesWithPermission = false)
    (h4 : x.consentOrder = false) (h5 : x.kbdRCJ = false) :
    x.drafter = .court ∧ drafter false = .party :=
  ⟨Part40.court_draws_by_default x h1 h2 h3 h4 h5, rfl⟩

/-- Para 6.1: every application should be accompanied by a draft order. -/
def applicationAccompanied (draftOrder : Bool) : Bool := draftOrder

/-! ## Para 7: urgent applications -/

/-- Para 7.1: the judges who hear urgent applications. In the Royal Courts
of Justice they are ICC Judges and High Court Judges; elsewhere High Court
Judges, District Judges Sitting in a District Registry and District
Judges. -/
def hearsUrgent (inRCJ : Bool) (l : Level) : Bool :=
  if inRCJ then l == .iccJudge || l == .highCourtJudge
  else l == .highCourtJudge || l == .districtJudgeDR || l == .districtJudge

/-- Para 7.1: a party asking for urgent treatment must be able to justify
the urgency with reasons. Structural. -/
def urgencyRequestProper (reasonsGiven : Bool) : Bool := reasonsGiven

end PDInsolvency
end CPR
