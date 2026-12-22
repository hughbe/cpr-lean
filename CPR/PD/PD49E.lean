import CPR.Part49.Main
import CPR.Part02.Time
import CPR.Part50.Main

/-!
# Practice Direction 49E: Alternative procedure for claims

Supplements CPR Part 49.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part49/practice-direction-49e-alternative-procedure-for-claims>,
page "Updated: Tuesday, 7 February 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                      | Status |
|-----------|--------------------------------------------------------------|--------|
| 1.1–1.2   | Made under Part 49; "Schedule rules"                         | formalised (`scheduleRuleInForce`, linked to `Part50.isInForce`) |
| 2.1–2.2   | Arrangement of the practice direction                        | structural |
| 3.1–3.3   | Section A: Part 8 with Section C modifications; originating process; referral by a court officer | formalised (`mustUsePart8`) |
| 4.1–4.4   | Section B: the table of claims that must use Part 8          | formalised (`TableEntry`) |
| 5.1       | Section C applies to the applications indicated              | structural |
| 6.1–6.5   | s 14 Bills of Sale Act 1878: rectification of the register   | formalised (`RegisterApplication`) |
| 7.1–7.5   | s 15 Bills of Sale Act 1878: entry of satisfaction           | formalised (`SatisfactionApplication`) |
| 8.1–8.4   | s 16 Bills of Sale Act 1878: search of the register          | formalised |
| 9.1–9.2   | Public Trustee Act 1906                                      | formalised (`publicTrusteeRoute`) |
| 10.1–10.5 | s 7 Deeds of Arrangement Act 1914: rectification             | formalised (`RegisterApplication`) |
| 11.1–11.2 | s 2(3) Public Order Act 1936                                 | structural |
| 12.1      | Railway and Canal Commission (Abolition) Act 1949            | formalised (`para12_1Printed`) |
| 13.1–13.14 | Mines (Working Facilities and Support) Act 1966: references  | formalised (time limits, objections) |
| 14.1–14.6 | Article 10 of the Mortgaging of Aircraft Order 1972          | formalised |
| 15.1–15.6 | s 344 Insolvency Act 1986: registration of book debts         | formalised |
| 16.1–16.2 | s 42 Senior Courts Act 1981                                  | formalised |
| 17.1–17.8 | Detailed assessment of a returning officer's account         | formalised (`returningOfficerInTime`, `orderServedOn`) |
| 18.1      | Other proceedings under the Representation of the People Acts | formalised (`rpaTribunal`) |
| 19.1–19.7 | Part II of the Mental Health Act 1983                         | formalised |
| 20.1–20.3 | s 13 Coroners Act 1988                                       | formalised (`coronersServiceInTime`) |
| 21.1–21.10 | Injunctions to prevent environmental harm; unknown defendants | formalised |
| 22.1–22.5 | Financial Services and Markets Act 2000                       | formalised |
| 23.1–23.8 | Telecommunications restriction orders (custodial institutions) | formalised |
| 24.1–24.8 | Drug dealing telecommunications restriction orders            | formalised |
| 25.1–25.9 | Forfeiture applications transferred from a magistrates' court | formalised (service period and timetable) |

Counts: 22 formalised, 0 partial, 3 structural, 0 omitted.

## Source check

The rules the practice direction cites are read from the Part files, which
follow legislation.gov.uk to 14 December 2026; the Schedule rules are read
from `CPR/Part50/Main.lean`. The names "Business and Property Division" and
"Property, Trusts and Probate List" are those of r 57A.1 and Part 57 (from
1 October 2026). Section C was renumbered as paras 6 to 25 when the
practice direction was made from the former Practice Direction 8A, but many
cross-references keep the former numbers. Points in the text:

* [QA pd49e-table-paragraphs] The "Paragraph of Section C" column of the
  Section B table uses the former numbers ("Paragraph 10A" for the s 14
  Bills of Sale Act application, now para 6, and so on). Only the entries
  for paras 16, 23, 24 and 25 are right. Two entries ("Application under an
  enactment giving the High Court jurisdiction to quash …" and s 66 of the
  Anti-social Behaviour, Crime and Policing Act 2014) point to
  "Paragraph 22", which is now the paragraph on the Financial Services and
  Markets Act 2000; no paragraph of Section C deals with them
  (`TableEntry.printedParagraph`, `TableEntry.currentParagraph`).
* [QA pd49e-table-rsc17] The table gives "RSC O.17, r.3(1)" as the
  Schedule rule for stakeholder applications. RSC Order 17 was omitted from
  Schedule 1 on 6 April 2014; stakeholder applications are governed by
  Part 86, which the same entry cites as r 86.2(3) (`rsc17_not_in_force`).
* [QA pd49e-table-cmar1988] The table lists "Proceedings under the Control
  of Misleading Advertisements Regulations 1988". Those Regulations were
  revoked by the Consumer Protection from Unfair Trading Regulations 2008
  (S.I. 2008/1277) from 26 May 2008.
* [QA pd49e-table-slips] The table reads "Kings's Bench" against criminal
  proceedings (estreat of recognizances) and "RSC O.79, r.8(2", without the
  closing bracket.
* [QA pd49e-para7-4] Paras 7.4 and 7.5 begin "Where paragraph 11.3
  applies"; the consent case is para 7.3.
* [QA pd49e-para12-1] Para 12.1 applies "Paragraphs 15.3 to 15.14" to
  proceedings under the Railway and Canal Commission (Abolition) Act 1949.
  The procedure meant is that for the Mines (Working Facilities and Support)
  Act 1966, now paras 13.3 to 13.14; para 15 (book debts) stops at 15.6
  (`para12_1Printed`).
* [QA pd49e-para13-4] Paras 13.4, 13.8(1) and 13.9 refer to paras 15.3(3),
  15.9 and 15.8; the provisions meant are paras 13.3(3), 13.9 and 13.8.
* [QA pd49e-para19-4] Para 19.4 is "Subject to paragraph 18.5"; the
  provision meant is para 19.5.
* [QA pd49e-para21-5] Para 21.5 refers to "the description of the defendant
  under paragraph 20.4"; the description is required by para 21.4.
* [QA pd49e-para25-3] Para 25.3 disapplies "paragraphs 4.1, 4.2, and
  paragraphs 7.1 to 7.5 of this practice direction". In PD 49E those are the
  duty to use Part 8 for listed claims and the procedure for entering
  satisfaction under s 15 of the Bills of Sale Act 1878. The general Part 8
  provisions of the former Practice Direction 8A that the reference was
  meant to catch are not in PD 49E.
* [QA pd49e-para25-4] Para 25.4(3) refers to "rule 8.2(b) to (e)". From
  1 October 2025 r 8.2 is divided into paragraphs (S.I. 2025/893), and the
  statements are in r 8.2(1)(b) to (e).
* [QA pd49e-para19-2] Para 19.2(1) reads "in the County Court hearing
  centre serving the patient's place of residence is situated", where two
  forms of words have been merged.
* [QA pd49e-para14-5] Paras 14.5 and 22.2 assign applications to "a
  Business List (Financial Services and Regulatory sub-list) of the Business
  and Property." The last word, "Division", is missing.
* [QA pd49e-para24-title] The heading of para 24, para 24.1, para 24.2 and
  the contents table name "the Drug Dealing Telecommunication Restriction
  Orders Regulations 2017". The title of S.I. 2017/1240 is "The Drug Dealing
  Telecommunications Restriction Orders Regulations 2017", as the Section B
  table has it.
* [QA pd49e-para24-8] Para 24.8 begins with a full stop: ". In accordance
  with regulation 9(7)".
* [QA pd49e-para17-8] Para 17.8 requires the order on a detailed assessment
  to be served on the Secretary of State and the returning officer, and on
  the claimant only in an application under para 17.3. Where the Welsh
  Ministers or the Electoral Commission apply (para 17.1(1)(b), (c)), the
  applicant is not served with the order and the Secretary of State, who is
  not a party, is (`orderServedOn`, `electoralCommission_not_served`).
* [QA pd49e-table-mha] The Section B table gives "Administrative Court" in
  the Division column for applications under Part II of the Mental Health
  Act 1983. Para 19.2 requires the claim form to be filed in a County Court
  hearing centre, or for a s 30 application in the court or hearing centre
  that made the s 29 order, and para 4.4 says the column is for applications
  that may or must be brought in the High Court (`TableEntry.division`,
  `mha_table_and_para19_2_differ`).
* [QA pd49e-para22-5] Para 22.5 has no full stop.
* [QA pd49e-para17-1] Para 17.1(1)(b) provides for an application by the
  Welsh Ministers "under article 24 of the National Assembly for Wales
  (Representation of the People) Order 2007". The Senedd Cymru
  (Representation of the People) Order 2025 (S.I. 2025/864) revoked the 2007
  Order on 18 July 2025 (art 1(3), Sch 12). Under art 1(4) and (5) the 2007
  Order continues to have effect in relation to a general election whose
  poll was held on or before 6 April 2026 and the Senedd returned at it. For
  other elections the Welsh Ministers apply under art 24 of the 2025 Order,
  which para 17.1 does not mention (`AccountApplicant.welshMinisters`).

Time: under r 2.8(1)(b) the rules on computing time apply to the periods in
this practice direction. The 3 days of para 13.3(3) and the 2 days of
paras 13.7 and 13.12 are periods of 5 days or less, so Saturdays, Sundays,
bank holidays, Christmas Day and Good Friday do not count (r 2.8(4)). The
other periods are over 5 days.
-/

namespace CPR
namespace PD49E

open Date Part02 Calendar

/-- The practice direction in the Part 49 list (r 49.1). -/
def pd : Part49.SpecialistPD := .pd49E

/-! ## Paras 1–3: terminology and Section A -/

/-- Para 1.2: a Schedule rule, given by its origin (RSC in Schedule 1, CCR in
Schedule 2), Order and rule. -/
structure ScheduleRule where
  origin : Part50.Origin
  order : Nat
  rule : String
  deriving DecidableEq, Repr

/-- A Schedule rule cited in the table is one whose Order still has a rule in
force (r 50, `Part50.isInForce`). -/
def scheduleRuleInForce (s : ScheduleRule) : Bool := Part50.isInForce s.origin s.order

/-- Paras 3.2 and 4.1: the claimant must use Part 8 where the claim is listed
in the Section B table, or where an Act, rule or practice direction provides
for an originating summons, originating motion or originating application. -/
def mustUsePart8 (listedInTable originatingProcess : Bool) : Bool :=
  listedInTable || originatingProcess

/-- Para 3.3: a court officer may refer a claim to a judge where it appears
that Part 8 is being used inappropriately. -/
abbrev officerMayRefer (appearsInappropriate : Bool) : Prop := appearsInappropriate = true

/-! ## Para 4: the Section B table -/

/-- Para 4.4: the Division (or court) named in the table. -/
inductive Division
  | kingsBenchCentralOffice
  | kingsBench
  | businessAndProperty
  | businessAndPropertyOrKingsBench
  | divisionalCourt
  | administrativeCourt
  | countyCourt
  deriving DecidableEq, Repr

/-- The entries of the Section B table, in order. -/
inductive TableEntry
  | billsOfSaleS14
  | billsOfSaleS15
  | billsOfSaleS16
  | billsOfSale1882S7
  | publicTrustee
  | deedsOfArrangementS7
  | trusteeAct1925
  | publicOrderAct
  | railwayCanal
  | aja1960Applications
  | aja1960Appeals
  | commonsRegistration
  | mines
  | lpa1969
  | lga1972s92
  | aircraftMortgages
  | bookDebts
  | misleadingAdvertisements1988
  | sca1981s42
  | representationOfThePeople
  | mentalHealth
  | coroners
  | environmentalHarm
  | dta1994Confiscation
  | dta1994Restraint
  | dta1994Realisation
  | cpia1996s54
  | terrorismRestraint
  | fsma
  | energyAct2008
  | stakeholder
  | estreatOfRecognizances
  | bail
  | quashingApplications
  | asbcpa2014s66
  | tro2015
  | ddtro2017
  | transferredForfeiture
  deriving DecidableEq, Repr

namespace TableEntry

def all : List TableEntry :=
  [billsOfSaleS14, billsOfSaleS15, billsOfSaleS16, billsOfSale1882S7, publicTrustee,
   deedsOfArrangementS7, trusteeAct1925, publicOrderAct, railwayCanal, aja1960Applications,
   aja1960Appeals, commonsRegistration, mines, lpa1969, lga1972s92, aircraftMortgages,
   bookDebts, misleadingAdvertisements1988, sca1981s42, representationOfThePeople,
   mentalHealth, coroners, environmentalHarm, dta1994Confiscation, dta1994Restraint,
   dta1994Realisation, cpia1996s54, terrorismRestraint, fsma, energyAct2008, stakeholder,
   estreatOfRecognizances, bail, quashingApplications, asbcpa2014s66, tro2015, ddtro2017,
   transferredForfeiture]

/-- The "Paragraph of Section C" column as printed.

[QA pd49e-table-paragraphs] These are the numbers of the former Practice
Direction 8A. -/
def printedParagraph : TableEntry → Option String
  | billsOfSaleS14 => some "10A"
  | billsOfSaleS15 => some "11"
  | billsOfSaleS16 => some "11A"
  | publicTrustee => some "12"
  | deedsOfArrangementS7 => some "12A"
  | publicOrderAct => some "13"
  | railwayCanal => some "14"
  | mines => some "15"
  | aircraftMortgages => some "15A"
  | bookDebts => some "15B"
  | sca1981s42 => some "16"
  | representationOfThePeople => some "17A"
  | mentalHealth => some "18"
  | coroners => some "19"
  | environmentalHarm => some "20"
  | fsma => some "21"
  | energyAct2008 => some "20"
  | quashingApplications => some "22"
  | asbcpa2014s66 => some "22"
  | tro2015 => some "23"
  | ddtro2017 => some "24"
  | transferredForfeiture => some "25"
  | _ => none

/-- The paragraph of Section C that now deals with the entry. The quashing
applications and s 66 applications have none. -/
def currentParagraph : TableEntry → Option String
  | billsOfSaleS14 => some "6"
  | billsOfSaleS15 => some "7"
  | billsOfSaleS16 => some "8"
  | publicTrustee => some "9"
  | deedsOfArrangementS7 => some "10"
  | publicOrderAct => some "11"
  | railwayCanal => some "12"
  | mines => some "13"
  | aircraftMortgages => some "14"
  | bookDebts => some "15"
  | sca1981s42 => some "16"
  | representationOfThePeople => some "18"
  | mentalHealth => some "19"
  | coroners => some "20"
  | environmentalHarm => some "21"
  | fsma => some "22"
  | energyAct2008 => some "21"
  | tro2015 => some "23"
  | ddtro2017 => some "24"
  | transferredForfeiture => some "25"
  | _ => none

/-- Para 4.3: the Schedule rule column. -/
def scheduleRule : TableEntry → Option ScheduleRule
  | aja1960Applications => some ⟨.rsc, 109, "1(3)"⟩
  | aja1960Appeals => some ⟨.rsc, 109, "2(4)"⟩
  | dta1994Confiscation => some ⟨.rsc, 115, "2B(1)"⟩
  | dta1994Restraint => some ⟨.rsc, 115, "3(1)"⟩
  | dta1994Realisation => some ⟨.rsc, 115, "7(1)"⟩
  | terrorismRestraint => some ⟨.rsc, 115, "26(1)"⟩
  | stakeholder => some ⟨.rsc, 17, "3(1)"⟩
  | estreatOfRecognizances => some ⟨.rsc, 79, "8(2)"⟩
  | bail => some ⟨.rsc, 79, "9(2)"⟩
  | _ => none

/-- Para 4.4: the Division column (for the County Court entries, the court). -/
def division : TableEntry → Division
  | billsOfSaleS14 | billsOfSaleS15 | billsOfSaleS16 | billsOfSale1882S7
  | deedsOfArrangementS7 | lga1972s92 | bookDebts | representationOfThePeople =>
      .kingsBenchCentralOffice
  | environmentalHarm | dta1994Confiscation | dta1994Restraint | dta1994Realisation
  | terrorismRestraint | energyAct2008 | estreatOfRecognizances | bail
  | transferredForfeiture => .kingsBench
  | aja1960Applications | aja1960Appeals => .divisionalCourt
  | sca1981s42 | mentalHealth | coroners | cpia1996s54 | quashingApplications
  | asbcpa2014s66 => .administrativeCourt
  | stakeholder => .businessAndPropertyOrKingsBench
  | tro2015 | ddtro2017 => .countyCourt
  | _ => .businessAndProperty

/-- The table cross-reference is right. -/
def paragraphRight (e : TableEntry) : Bool :=
  e.printedParagraph.isNone || e.printedParagraph == e.currentParagraph

end TableEntry

/-- Of the 22 cross-references in the table, only the four to paras 16, 23,
24 and 25 are right. -/
theorem table_paragraphs_right :
    TableEntry.all.filter (fun e => e.printedParagraph.isSome && e.paragraphRight)
      = [.sca1981s42, .tro2015, .ddtro2017, .transferredForfeiture] := by decide

theorem table_paragraph_count :
    (TableEntry.all.filter (fun e => e.printedParagraph.isSome)).length = 22 := by decide

/-- Two entries point to para 22, now on the Financial Services and Markets
Act 2000, and no paragraph deals with them. -/
theorem quashing_no_paragraph :
    TableEntry.quashingApplications.printedParagraph = TableEntry.fsma.currentParagraph
      ∧ TableEntry.quashingApplications.currentParagraph = none := by decide

/-- [QA pd49e-table-rsc17] RSC Order 17 has no rule in force: it was omitted
from Schedule 1 on 6 April 2014 (`Part50.MenuOrder.rsc17`). -/
theorem rsc17_not_in_force :
    (TableEntry.stakeholder.scheduleRule.map scheduleRuleInForce) = some false := by decide

/-- Every other Schedule rule in the table is in an Order still in force. -/
theorem other_schedule_rules_in_force :
    (TableEntry.all.filter (· != .stakeholder)).all
      (fun e => (e.scheduleRule.map scheduleRuleInForce).getD true) = true := by decide

/-! ## Paras 6, 10 and 15: applications to a register -/

/-- Paras 6.2, 10.2 and 15.2: how a register application is made. -/
inductive RegisterMode
  | part8ClaimForm
  | witnessStatement
  deriving DecidableEq, Repr

/-- Paras 6, 10 and 15: an application to rectify the bills of sale or deeds
of arrangement register, or to register an assignment of book debts. -/
structure RegisterApplication where
  mode : RegisterMode
  /-- 6.4(1), 10.4(1), 15.5(2): the particulars of the bill, deed or
  assignment (and, under 6.4 and 10.4, of the omission or mis-statement). -/
  particulars : Bool
  /-- 6.4(2), 10.4(2): the grounds. -/
  grounds : Bool
  /-- 6.5, 10.5, 15.3: made to a Master of the King's Bench Division. -/
  toKBMaster : Bool
  /-- 6.5, 10.5, 15.3: with the prescribed fee. -/
  feePaid : Bool
  deriving DecidableEq, Repr

/-- The kind of register application. -/
inductive RegisterKind
  /-- Para 6: s 14 Bills of Sale Act 1878. -/
  | billOfSale
  /-- Para 10: s 7 Deeds of Arrangement Act 1914. -/
  | deedOfArrangement
  /-- Para 15: s 344 Insolvency Act 1986. Para 15.5 replaces "grounds" with
  exhibits and verification. -/
  | bookDebts
  deriving DecidableEq, Repr

/-- Para 15.5: the extra content of a book debts application. -/
structure BookDebtsContents where
  /-- (1) a true copy of the assignment and every schedule is exhibited. -/
  copyExhibited : Bool
  /-- (3) the date and time of execution, and execution before a witness, are
  verified. -/
  executionVerified : Bool
  deriving DecidableEq, Repr

def RegisterApplication.complies (k : RegisterKind) (a : RegisterApplication)
    (b : BookDebtsContents) : Bool :=
  a.particulars && a.toKBMaster && a.feePaid &&
    match k with
    | .bookDebts => b.copyExhibited && b.executionVerified
    | _ => a.grounds

/-- Paras 6.3, 10.3 and 15.4: an application by witness statement is a Part 23
application, the statement is the application notice, it need not be served,
and it is normally dealt with without a hearing. -/
structure WitnessStatementRoute where
  part23Applies : Bool
  statementIsNotice : Bool
  serviceNeeded : Bool
  normallyWithoutHearing : Bool
  deriving DecidableEq, Repr

def witnessStatementRoute : WitnessStatementRoute := ⟨true, true, false, true⟩

/-! ## Para 7: entry of satisfaction (s 15 Bills of Sale Act 1878) -/

/-- Para 7: an application for a memorandum of satisfaction. -/
structure SatisfactionApplication where
  /-- Whether the person entitled to the benefit of the bill consented. -/
  consented : Bool
  mode : RegisterMode
  /-- 7.2(1): served on the person entitled. -/
  servedOnBeneficiary : Bool
  /-- 7.2(2): evidence that the debt has been satisfied or discharged. -/
  evidenceOfSatisfaction : Bool
  /-- 7.4(1): the claim form contains details of the consent. -/
  consentDetails : Bool
  /-- 7.4(2): a witness statement by a witness to the consent verifying the
  signature. -/
  signatureVerified : Bool
  /-- 7.4(3): served on no one but the person entitled. -/
  servedOnOthers : Bool
  deriving DecidableEq, Repr

/-- Paras 7.2–7.5.

[QA pd49e-para7-4] Paras 7.4 and 7.5 apply "where paragraph 11.3 applies";
the consent case is para 7.3, and the model reads them as referring to it.

Modelling choice: without consent, para 7.2 speaks only of "the claim form",
and para 7.3 offers a witness statement only where there is consent. The
model therefore requires a Part 8 claim form where there is no consent. -/
def SatisfactionApplication.complies (s : SatisfactionApplication) : Bool :=
  if s.consented then
    match s.mode with
    | .part8ClaimForm => s.consentDetails && s.signatureVerified && !s.servedOnOthers
    | .witnessStatement => true
  else
    s.mode == .part8ClaimForm && s.servedOnBeneficiary && s.evidenceOfSatisfaction

/-- Without consent, a witness statement application never complies. -/
theorem no_consent_needs_claim_form (s : SatisfactionApplication)
    (hc : s.consented = false) (hm : s.mode = .witnessStatement) : s.complies = false := by
  simp [SatisfactionApplication.complies, hc, hm]

/-! ## Paras 8 and 9 -/

/-- Para 8.2: a search of the bills of sale register is applied for by Part 8
claim form or by written request; para 8.3 requires enough information to
identify the bill. -/
def searchComplies (identifiesBill toKBMaster feePaid : Bool) : Bool :=
  identifiesBill && toKBMaster && feePaid

/-- Para 9.1: the route for an application under the Public Trustee Act
1906. -/
inductive PublicTrusteeRoute
  | part8Claim
  | part23Application
  deriving DecidableEq, Repr

def publicTrusteeRoute (existingProceedings : Bool) : PublicTrusteeRoute :=
  if existingProceedings then .part23Application else .part8Claim

/-! ## Paras 12 and 13: Mines (Working Facilities and Support) Act 1966 -/

/-- Para 12.1 as printed: the paragraphs it applies (15.3 to 15.14), as
(paragraph, sub-paragraph) pairs.

[QA pd49e-para12-1] Para 15 (book debts) ends at 15.6. The Mines Act
procedure meant is paras 13.3 to 13.14. -/
def para12_1Printed : List (Nat × Nat) := (List.range 12).map (fun i => (15, i + 3))

/-- The sub-paragraphs that exist in paras 13 and 15. -/
def subParagraphs : Nat → Nat
  | 13 => 14
  | 15 => 6
  | _ => 0

/-- Eight of the twelve paragraphs that para 12.1 applies do not exist. -/
theorem para12_1_missing :
    (para12_1Printed.filter (fun p => subParagraphs p.1 < p.2)).length = 8 := by decide

/-- Para 13: the dates in a reference by the Secretary of State. -/
structure MinesReference where
  /-- 13.3(1): the reference is filed. -/
  referenceFiled : Date
  /-- 13.3(3): notice of filing given to the applicant. -/
  noticeGiven : Date
  /-- 13.4: the applicant receives the notice. -/
  noticeReceived : Date
  /-- 13.4: the claim form is issued. -/
  claimIssued : Date
  /-- 13.6: the applicant applies for listing and notifies the Secretary of
  State. -/
  listingApplied : Date
  /-- 13.7: the witness statement and draft advertisement are filed. -/
  evidenceFiled : Date
  /-- 13.7: the first hearing before a Master. -/
  firstHearing : Date
  /-- 13.12: objections and the list of objectors are filed. -/
  objectionsFiled : Date
  /-- 13.12: the further hearing. -/
  furtherHearing : Date
  deriving DecidableEq, Repr

/-- Para 13.3(3), 13.4, 13.6, 13.7 and 13.12: every step is in time.

[QA pd49e-para13-4] Para 13.4 refers to "the notice referred to in
paragraph 15.3(3)"; the model reads it as para 13.3(3). -/
abbrev MinesReference.inTime (cal : Calendar) (m : MinesReference) : Prop :=
  withinDaysAfter cal 3 m.referenceFiled m.noticeGiven
    ∧ withinDaysAfter cal 10 m.noticeReceived m.claimIssued
    ∧ withinDaysAfter cal 7 m.claimIssued m.listingApplied
    ∧ atLeastDaysBefore cal 2 m.firstHearing m.evidenceFiled
    ∧ atLeastDaysBefore cal 2 m.furtherHearing m.objectionsFiled

/-- Para 13.9: the contents of a notice of objection. -/
structure Objection where
  name : Bool
  solicitor : Bool
  grounds : Bool
  alternativeMethod : Bool
  facts : Bool
  /-- Served within the time fixed by the Master under para 13.8(1). -/
  inTime : Bool
  deriving DecidableEq, Repr

def Objection.complies (o : Objection) : Bool :=
  o.name && o.solicitor && o.grounds && o.alternativeMethod && o.facts && o.inTime

/-- Para 13.13: an objector who neither appears nor is represented at the
further hearing loses the objection, and may take no further part without
the court's order. -/
def objectionHasEffect (appearedOrRepresented : Bool) : Bool := appearedOrRepresented

/-- Para 13.10: where documents for an objector are posted. -/
def objectorAddress (solicitorNamed : Bool) : String :=
  if solicitorNamed then "the solicitor" else "the objector's address in the notice"

/-! ## Para 14: mortgages of aircraft -/

/-- Para 14: an application to amend the Register of Aircraft Mortgages. -/
structure AircraftApplication where
  /-- 14.2: by Part 8 claim form. -/
  part8 : Bool
  /-- 14.3: every registered mortgagor and mortgagee (other than the claimant)
  is a defendant. -/
  allRegisteredPartiesDefendants : Bool
  /-- 14.4: a copy of the claim form is sent to the Civil Aviation
  Authority. -/
  sentToCAA : Bool
  deriving DecidableEq, Repr

def AircraftApplication.complies (a : AircraftApplication) : Bool :=
  a.part8 && a.allRegisteredPartiesDefendants && a.sentToCAA

/-! ## Para 16: s 42 Senior Courts Act 1981 -/

/-- Para 16: an application under s 42 of the Senior Courts Act 1981 is heard
by a Divisional Court; the claim form is filed at the Administrative Court
with a witness statement and served on the person against whom the order is
sought. -/
def s42Complies (filedAtAdminCourt witnessStatement servedOnRespondent : Bool) : Bool :=
  filedAtAdminCourt && witnessStatement && servedOnRespondent

/-! ## Para 17: a returning officer's account -/

/-- Para 17.1(1): who applies for detailed assessment. -/
inductive AccountApplicant
  /-- (a) the Secretary of State (s 30 RPA 1983; Sch 1 para 4 Recall of MPs
  Act 2015). -/
  | secretaryOfState
  /-- (b) the Welsh Ministers (art 24 of the 2007 Order). -/
  | welshMinisters
  /-- (c) the Electoral Commission (Sch 3 para 17 EU Referendum Act 2015). -/
  | electoralCommission
  deriving DecidableEq, Repr

/-- Para 17.4: an application by the returning officer under para 17.3 filed
on `filed` is within 7 days of service on `served`. -/
abbrev returningOfficerInTime (cal : Calendar) (served filed : Date) : Prop :=
  withinDaysAfter cal 7 served filed

/-- Persons on whom the court may serve the order. -/
inductive Recipient
  | secretaryOfState
  | welshMinisters
  | electoralCommission
  | returningOfficer
  deriving DecidableEq, Repr

def AccountApplicant.asRecipient : AccountApplicant → Recipient
  | .secretaryOfState => .secretaryOfState
  | .welshMinisters => .welshMinisters
  | .electoralCommission => .electoralCommission

/-- Para 17.8: the persons the court serves with the order. "The claimant" in
para 17.8(c) is served only in an application under para 17.3. -/
def orderServedOn (a : AccountApplicant) (para17_3Application : Bool) : List Recipient :=
  [.secretaryOfState, .returningOfficer] ++ (if para17_3Application then [a.asRecipient] else [])

/-- [QA pd49e-para17-8] On an application by the Electoral Commission with no
para 17.3 application, the Commission is not served with the order. -/
theorem electoralCommission_not_served :
    Recipient.electoralCommission ∉ orderServedOn .electoralCommission false := by decide

/-- The Secretary of State is always served, even where the Secretary of State
did not apply. -/
theorem secretaryOfState_always (a : AccountApplicant) (b : Bool) :
    Recipient.secretaryOfState ∈ orderServedOn a b := by
  simp [orderServedOn]

/-! ## Para 18: other Representation of the People proceedings -/

/-- Para 18.1(2): the tribunal that exercises the High Court's jurisdiction. -/
inductive RPATribunal
  | divisionalCourt
  | singleJudge
  | master
  deriving DecidableEq, Repr

/-- Para 18.1(2): the provision confers the jurisdiction on a single judge or a
Master, or (para 18.1(2)(c)) concerns local government elections where the
parliamentary equivalent is exercisable by a single judge. -/
def rpaTribunal (singleJudgeProvision masterProvision localMirrorsSingleJudge : Bool) :
    RPATribunal :=
  if masterProvision then .master
  else if singleJudgeProvision || localMirrorsSingleJudge then .singleJudge
  else .divisionalCourt

/-! ## Para 19: Mental Health Act 1983 -/

/-- Para 19.2: where the claim form is filed. -/
inductive MHAFiling
  /-- (1) the County Court hearing centre for the patient's place of
  residence. -/
  | patientsHearingCentre
  /-- (2) for a s 30 application, the court or County Court hearing centre
  that made the s 29 order. -/
  | courtThatMadeS29Order
  deriving DecidableEq, Repr

def mhaFiling (s30Application : Bool) : MHAFiling :=
  if s30Application then .courtThatMadeS29Order else .patientsHearingCentre

/-- [QA pd49e-table-mha] The Section B table puts applications under Part II
of the Mental Health Act 1983 in the Administrative Court, and not in the
County Court as it does the two telecommunications restriction order
entries. Para 19.2(1) requires an application other than one under s 30 to
be filed in a County Court hearing centre. -/
theorem mha_table_and_para19_2_differ :
    TableEntry.division .mentalHealth = Division.administrativeCourt ∧
      TableEntry.division .tro2015 = Division.countyCourt ∧
      mhaFiling false = .patientsHearingCentre := by decide

/-- Para 19.3(1): the nearest relative must be a respondent on a s 29
application, unless the ground is that there is none or it is not
reasonably practicable to ascertain one, or the court orders otherwise. -/
def nearestRelativeRespondent (noNearestRelativeGround courtOrders : Bool) : Bool :=
  !noNearestRelativeGround && !courtOrders

/-- Para 19.4: the reports the court may accept as evidence. -/
inductive ReportMaker
  | medicalPractitioner
  | probationOfficer
  | localAuthorityOfficer
  | voluntaryBodyOfficer
  | hospitalManagerOfficer
  | other
  deriving DecidableEq, Repr

/-- Para 19.4: officers' reports count only in the course of their official
duties; medical practitioners' reports count without that condition.

[QA pd49e-para19-4] Para 19.4 is "Subject to paragraph 18.5"; the model reads
it as para 19.5 (the respondent is told the substance of material parts). -/
def reportAcceptable (m : ReportMaker) (officialDuties : Bool) : Bool :=
  match m with
  | .medicalPractitioner => true
  | .other => false
  | _ => officialDuties

/-- Para 19.6: Part II applications are heard in private unless the court
orders otherwise. -/
def heardInPrivate (courtOrdersOtherwise : Bool) : Bool := !courtOrdersOtherwise

/-! ## Para 20: s 13 Coroners Act 1988 -/

/-- Para 20.3(3): service within six weeks of the grant of the Attorney
General's fiat. -/
abbrev coronersServiceInTime (cal : Calendar) (fiat served : Date) : Prop :=
  withinDaysAfter cal (6 * 7) fiat served

/-- Para 20.2: a fiat is needed unless the Attorney General applies. -/
def fiatNeeded (attorneyGeneralApplies : Bool) : Bool := !attorneyGeneralApplies

/-! ## Para 21: injunctions to prevent environmental harm -/

/-- Para 21.6: the witness statement where the defendant's identity is
unknown. -/
structure UnknownDefendantStatement where
  unableToIdentify : Bool
  stepsTaken : Bool
  meansOfDescription : Bool
  bestDescription : Bool
  deriving DecidableEq, Repr

def UnknownDefendantStatement.complete (s : UnknownDefendantStatement) : Bool :=
  s.unableToIdentify && s.stepsTaken && s.meansOfDescription && s.bestDescription

/-- Para 21.4: how the defendant is described. -/
inductive Description
  | photograph
  | thingBelongingToDefendant
  | otherEvidence
  deriving DecidableEq, Repr

/-- Para 21.8: the claim form served on `served` is served not less than
21 days before the hearing on `hearing`. -/
abbrev injunctionServiceInTime (cal : Calendar) (hearing served : Date) : Prop :=
  atLeastDaysBefore cal 21 hearing served

theorem injunctionServiceInTime_iff (cal : Calendar) (hearing served : Date) :
    injunctionServiceInTime cal hearing served ↔ served.num + 22 ≤ hearing.num :=
  atLeastDaysBefore_long cal (by decide) hearing served

/-! ## Para 22: Financial Services and Markets Act 2000 -/

/-- Para 22.3: FSMA proceedings are begun by claim form except a petition by
the Financial Conduct Authority or the Prudential Regulation Authority under
s 367. -/
def fsmaByClaimForm (s367Petition : Bool) : Bool := !s367Petition

/-- Para 22.5: the Financial Conduct Authority serves a voting rights
suspension order under s 89NA on the issuing company within 7 days, or such
period as the court directs.

[QA pd49e-para22-5] The paragraph has no full stop. -/
abbrev suspensionOrderServedInTime (cal : Calendar) (directed : Option Nat) (made served : Date) :
    Prop :=
  withinDaysAfter cal (directed.getD 7) made served

/-! ## Paras 23 and 24: telecommunications restriction orders -/

/-- Paras 23.4 and 24.3: the hearing date fixed on issue is no later than
21 days after issue, unless the court orders otherwise. -/
def restrictionHearingInTime (issued hearing : Date) (courtOrdersOtherwise : Bool) : Bool :=
  courtOrdersOtherwise || decide (issued.num ≤ hearing.num ∧ hearing.num ≤ issued.num + 21)

/-- Para 24.2: the County Court hearing centres at which a drug dealing
telecommunications restriction order application may be made. Para 23.2
allows only Clerkenwell and Shoreditch for the 2015 Regulations.

[QA pd49e-para24-title] Para 24 names the Regulations as "Telecommunication
Restriction Orders"; the title of S.I. 2017/1240 has "Telecommunications". -/
def ddtroCentres : List String :=
  ["Clerkenwell and Shoreditch", "Manchester", "Liverpool", "Birmingham", "Newcastle", "Bristol"]

def troCentres : List String := ["Clerkenwell and Shoreditch"]

theorem tro_centres_sub : ∀ c ∈ troCentres, c ∈ ddtroCentres := by decide

/-- Paras 23.3 and 24.8: where a non-disclosure order is also sought, the
claimant's evidence is not served until that application is determined; if
it is refused the claimant may withdraw, and the court returns the
documents.

[QA pd49e-para24-8] Para 24.8 begins with a stray full stop. -/
inductive NonDisclosureStep
  | holdEvidence
  | serveEvidence
  | offerWithdrawal
  | returnDocuments
  deriving DecidableEq, Repr

def nonDisclosureStep (determined granted withdrawn : Bool) : NonDisclosureStep :=
  if !determined then .holdEvidence
  else if granted then .serveEvidence
  else if withdrawn then .returnDocuments else .offerWithdrawal

/-- Para 23.6: r 44.2(2)(a) (the unsuccessful party pays) does not apply to
TRO proceedings; regulation 6 of the 2015 Regulations governs costs. -/
def generalCostsRuleApplies (troProceedings : Bool) : Bool := !troProceedings

/-- Paras 23.8 and 24.6: r 5.4C does not apply unless the court orders
otherwise. -/
def nonPartyAccess (courtOrders : Bool) : Bool := courtOrders

/-! ## Para 25: transferred forfeiture applications -/

/-- Para 25: the dates in a transferred forfeiture application. -/
structure TransferredForfeiture where
  /-- 25.4: the date of the order made on receipt. -/
  orderMade : Date
  /-- 25.6: any extension of the service period, as a new end date. -/
  extendedTo : Option Date
  deriving DecidableEq, Repr

/-- Para 25.5: the service period ends two months after the date of the
para 25.4 order, unless extended under para 25.6. -/
def TransferredForfeiture.serviceEnds (t : TransferredForfeiture) : Date :=
  t.extendedTo.getD (t.orderMade.addMonths 2)

/-- Para 25.4(4): the earliest date for the directions hearing, "the first
available date after twenty-eight days after the end of the service period".

Modelling choice: the 28 days are counted from the end of the service period,
and the hearing must fall after the 28th day, so the earliest date is the
29th day after the end. -/
def TransferredForfeiture.earliestDirectionsHearing (t : TransferredForfeiture) : Date :=
  t.serviceEnds + 29

/-- Para 25.7: the acknowledgment of service is filed not more than 14 days
after service of the para 25.5 documents. -/
abbrev aosInTime (cal : Calendar) (served filed : Date) : Prop :=
  withinDaysAfter cal 14 served filed

/-- Para 25.8(1): optional evidence is filed and served not less than 7 days
before the first directions hearing. -/
abbrev optionalEvidenceInTime (cal : Calendar) (hearing filed : Date) : Prop :=
  atLeastDaysBefore cal 7 hearing filed

/-- Para 25.3: the rules and paragraphs disapplied, as printed.

[QA pd49e-para25-3] Paras 4.1, 4.2 and 7.1–7.5 of PD 49E are the duty to use
Part 8 for listed claims and the procedure for entering satisfaction of a
bill of sale. -/
def para25_3Disapplied : List String :=
  ["r 8.2", "r 8.2A(2)", "r 8.2A(3)", "r 8.2A(4)", "para 4.1", "para 4.2", "para 7.1",
   "para 7.2", "para 7.3", "para 7.4", "para 7.5"]

/-- Para 25.4(3): the r 8.2 statements the court may order the claimant to
provide. The paragraph prints "rule 8.2(b) to (e)"; the list gives the
current numbers.

[QA pd49e-para25-4] Since 1 October 2025 the statements are in r 8.2(1)(b) to
(e); r 8.2(2) applies rr 7.5 and 7.6 to service. -/
def para25_4Statements : List String := ["8.2(1)(b)", "8.2(1)(c)", "8.2(1)(d)", "8.2(1)(e)"]

/-- Para 25.9: written evidence may be relied on at the hearing only if it is
the magistrates' court evidence, para 25.8(1) evidence, filed under the
court's directions, or permitted. -/
def evidenceMayBeRelied (mcEvidence para25_8_1 underDirections permitted : Bool) : Bool :=
  mcEvidence || para25_8_1 || underDirections || permitted

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- For a Mines Act reference filed on Thursday 25 March 2027, Good Friday
(26 March), the weekend and Easter Monday (29 March) do not count, so notice
to the applicant is in time up to Thursday 1 April. -/
example : withinDaysAfter ew 3 (ymd 2027 3 25) (ymd 2027 4 1) := by decide
example : ¬ withinDaysAfter ew 3 (ymd 2027 3 25) (ymd 2027 4 2) := by decide
example : lastDayWithin ew 3 (ymd 2027 3 25) = some (ymd 2027 4 1) := by decide

/-- For a first hearing on Monday 7 June 2027, the witness statement must be
filed by Wednesday 2 June (2 clear days: Thursday 3 and Friday 4 June). -/
example : atLeastDaysBefore ew 2 (ymd 2027 6 7) (ymd 2027 6 2) := by decide
example : ¬ atLeastDaysBefore ew 2 (ymd 2027 6 7) (ymd 2027 6 3) := by decide

/-- Where a fiat is granted on Monday 1 March 2027, service under
para 20.3(3) is in time up to Monday 12 April 2027. -/
example : coronersServiceInTime ew (ymd 2027 3 1) (ymd 2027 4 12) := by decide
example : ¬ coronersServiceInTime ew (ymd 2027 3 1) (ymd 2027 4 13) := by decide

/-- For a hearing on Friday 30 July 2027, the para 21.8 claim form must be
served by Thursday 8 July 2027. -/
example : injunctionServiceInTime ew (ymd 2027 7 30) (ymd 2027 7 8) := by decide
example : ¬ injunctionServiceInTime ew (ymd 2027 7 30) (ymd 2027 7 9) := by decide
example : (ymd 2027 7 30).weekday = .friday ∧ (ymd 2027 7 8).weekday = .thursday := by decide
example : (ymd 2027 3 25).weekday = .thursday ∧ (ymd 2027 6 7).weekday = .monday := by decide

/-- A TRO claim issued on 1 February 2027 must be heard by 22 February 2027. -/
example : restrictionHearingInTime (ymd 2027 2 1) (ymd 2027 2 22) false = true := by decide
example : restrictionHearingInTime (ymd 2027 2 1) (ymd 2027 2 23) false = false := by decide

/-- Where a para 25.4 order is made on 31 March 2027, the service period
ends on 31 May 2027, and the directions hearing can be no earlier than
29 June 2027. An order made on 31 December 2026 gives a period ending on
28 February 2027 (the corresponding-date rule). -/
example : (TransferredForfeiture.mk (ymd 2027 3 31) none).serviceEnds = ymd 2027 5 31 := by decide
example : (TransferredForfeiture.mk (ymd 2027 3 31) none).earliestDirectionsHearing
    = ymd 2027 6 29 := by decide
example : (TransferredForfeiture.mk (ymd 2026 12 31) none).serviceEnds = ymd 2027 2 28 := by decide

end PD49E
end CPR
