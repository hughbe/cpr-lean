import CPR.Part52.Appeal
import CPR.Part52.Special

/-!
# Practice Direction 52D: Statutory appeals and appeals subject to special provision

Supplements CPR Part 52.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part52/practice-direction-52d-statutory-appeals-and-appeals-subject-to-special-provision>,
page "Updated: Saturday, 6 April 2024", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026), and
the enactments it names from legislation.gov.uk as at 18 December 2026.

The practice direction is in two files, each of which type-checks on its
own:

* `CPR/PD/PD52D/Main.lean` (this file): Sections I–III, paras 4–5, the
  Table, and the appeals to the Court of Appeal (paras 6–17).
* `CPR/PD/PD52D/HighAndCounty.lean`: appeals to the High Court (paras
  18–27A) and to the County Court (paras 28–32).

| Para      | Subject                                                         | Status | File |
|-----------|-----------------------------------------------------------------|--------|------|
| 1.1, 2.1  | Scope; routes of appeal set by statute                          | structural | Main |
| 3.1–3.2   | General provisions; documents additional to Part 52              | structural | Main |
| 3.3–3.3A  | Appeals from the Upper Tribunal: 28 days from notice or reasons  | formalised (linked to r 52.12(2)) | Main |
| 3.4       | Service on the tribunal or Minister                             | formalised | Main |
| 3.5       | No extension of a statutory period                              | formalised (linked to r 52.15) | Main |
| 3.6–3.8   | Applications by third parties                                   | formalised (linked to r 52.25) | Main |
| 4.1–4.3   | Section IV generally                                            | structural | Main |
| 5.1       | Appeals heard in the Business and Property Division list        | formalised | Main |
| Table     | Statutes, courts and paragraphs                                 | formalised | Main |
| 6.1       | Decree nisi and conditional orders                              | formalised | Main |
| 7.1       | Competition Act 1998 and DMCC Act 2024 issues                   | formalised | Main |
| 8.1       | Competition Appeal Tribunal: 14 days                            | formalised | Main |
| 9.1       | Contempt of court: service on the court below                   | formalised | Main |
| 10.1      | Court of Protection: notifying P                                | formalised | Main |
| 11.1      | Employment Appeal Tribunal: 21 days                             | formalised | Main |
| 12.1      | Immigration and asylum appeals: PD 52C para 28                  | structural | Main |
| 13.1–14.1 | Patents: service on the Comptroller; 14 days                    | formalised | Main |
| 15.1      | Proscribed Organisations Appeal Commission: 14 days             | formalised | Main |
| 16.1      | Serious crime prevention orders: service                        | formalised | Main |
| 17.1–17.2 | SIAC and Investigatory Powers Tribunal: 21 days                 | formalised | Main |
| 17.3      | Nationally significant infrastructure project appeals: 7 days   | formalised | Main |
| 18.1      | Agricultural Land Tribunal references                           | formalised | HighAndCounty |
| 19.1      | Architects and health care professionals                        | formalised | HighAndCounty |
| 20.1–21.1 | Omitted                                                         | omitted | HighAndCounty |
| 22.1      | Friendly and industrial and provident societies                 | formalised | HighAndCounty |
| 23.1      | Inheritance tax and stamp duty reserve tax                      | formalised | HighAndCounty |
| 24.1      | Adjudicator under s 111 Land Registration Act 2002              | formalised | HighAndCounty |
| 25.1      | Merchant Shipping Act 1995                                      | formalised | HighAndCounty |
| 26.1      | Planning appeals: PD 54D                                        | structural | HighAndCounty |
| 27.1–27.1A | Solicitors and barristers                                      | formalised | HighAndCounty |
| 27A.1–27A.7 | Welsh statutory appeals                                       | formalised | HighAndCounty |
| 28.1      | Housing Act 1996 ss 204–204A                                    | formalised | HighAndCounty |
| 29.1      | Carriers' liability: 28 days                                    | formalised | HighAndCounty |
| 30.1      | Local Government (Miscellaneous Provisions) Act 1976            | formalised | HighAndCounty |
| 31.1–31.3 | Registration appeals                                            | formalised | HighAndCounty |
| 32.1      | UK Borders Act 2007: 28 days                                    | formalised | HighAndCounty |

Counts (36 rows): 30 formalised, 0 partial, 5 structural, 1 omitted.

## Source check

The rules cited (rr 52.9, 52.12, 52.15, 52.21, 52.25, Part 23) are read from
legislation.gov.uk, up to date to 14 December 2026. The Business and
Property Division named in para 5.1 is the Division of the High Court of
that name (Part 57A as substituted by S.I. 2026/817). Points in the text and
the page:

* [QA pd52d-para3-6] Para 3.6 stands under the heading "Applications by
  third parties (rule 52.25)" but refers to "an application under rule
  52.12A". r 52.12A was the number of the rule before Part 52 was
  renumbered in 2016; the rule is now r 52.25 (`ThirdPartyLetter`).
* [QA pd52d-para6-1] Para 6.1 provides for appeals against a "decree nisi of
  divorce or nullity of marriage" from the County Court, a district registry
  or "the Principal Registry of the Family Division". Divorce and nullity
  proceedings have been in the family court since 22 April 2014, and para
  6.1(6) names no District Judge for an appeal from the family court. The
  Divorce, Dissolution and Separation Act 2020 replaced the decree nisi with
  the conditional order from 6 April 2022 (`AppropriateDistrictJudge`).
* [QA pd52d-para7-1] Para 7.1 has several slips. (1) omits "of" in "the
  application Chapter I". (2)(a) defines "the 1988 Act" as "the Competition
  Act 1998 or to a claim under section 101 of the Digital Markets,
  Competition and Consumers Act 2024"; the rest of the paragraph says "the
  1998 Act", which is not defined, and (2)(d)(ii) says "the 1988 Act".
  (2)(d) prints "“competition “authority”". (3)(b) opens a bracket before
  "addressed to the General Counsel" and does not close it. (5) says
  "Chapter I or II of the 1998 Act", leaving out "Part I". Para 7.1(1)
  applies the paragraph only to appeals on Chapters I and II, although
  paras 7.1(3) and (5A) provide for claims under s 101 of the 2024 Act; the
  words "or to a claim under section 101 …" printed in (2)(a) fit the end of
  (1) (`CompetitionAppealNotice`, `para7Applies`).
* [QA pd52d-para14-1] Para 14.1(4) requires the respondent to serve on the
  Comptroller "the petition" and "any statements of claim". A claim for the
  revocation of a patent is started by a Part 7 claim form or in existing
  proceedings under Part 20 (r 63.5), and the Rules use "statement of case"
  (r 2.3(1)) (`RevocationDocument`).
* [QA pd52d-para17-1] Para 17.1(1) reads "pursuant section 7(2)" and refers
  to "paragraph 27 of the SIAC (Procedure) Rules 2003"; the instrument is
  divided into rules, and rule 27 is "Application for leave to appeal"
  (`siacDeadline`).
* [QA pd52d-contents] The contents table and the Table under para 5.1 do not
  match the body. Both list "Appeals under the Extradition Act 2003" at
  para 21.1, which reads "Omitted."; the contents table lists "Omitted" at
  para 20.1; it prints "26.1" twice for the s 289 planning appeals and has
  no entry for para 27.1A (Bar Standards Board). The Table gives para 5.1
  for the Friendly Societies Acts 1974 and 1992, which para 5.1 does not
  list. The Table has no row for the Investigatory Powers Tribunal (para
  17.2) or for the Bar Standards Board and Disciplinary Tribunals (para
  27.1A) (`tableRows`, `table_cites_omitted_paragraph`,
  `table_lacks_ipt_and_bar`).
* [QA pd52d-contents-link] In the contents table the entry for para 17.3 is
  a link to "http://app1", which is not a page, and its text runs words
  together ("thePlanning Act 2008", "ProjectAppeals").

* [QA pd52d-para5-1-clergy] Para 5.1(1) and the Table list appeals under
  "section 38(3) of the Clergy Pensions Measure 1961". legislation.gov.uk
  shows ss 1 to 46 of that Measure as repealed on 1 March 2019 by the Church
  of England Pensions Measure 2018, s 61(2) and Sch 5 (`BPDEnactment`).
* [QA pd52d-slips] Para 3.1 refers to "Section 4"; the Sections are numbered
  I to IV. Para 6.1(5) says "(see sub-paragraph 6)" where para 6.1(3) says
  "(see sub-paragraph (6))". Para 14.1(6)(a) refers to "paragraph (5)", and
  para 23.1(3) to "sub-paragraph 2(a)" and "paragraph 2(b)"; each means a
  sub-paragraph of the same paragraph. Para 31.3(4)(c) speaks of "the
  selected appeal"; para 31.3(1) defines "the test-case appeal".

The points on paras 19.1, 22.1, 24.1, 25.1, 27.1 and 31.1 are in
`HighAndCounty.lean`.

r 2.8 applies to periods in a practice direction (r 2.8(1)(b)). Every
period in this file is 7 days or more, so every day counts.
-/

namespace CPR
namespace PD52D

open Date Part02 Calendar

/-! ## Sections I–II: scope -/

/-- Para 1.1: the kinds of appeal. -/
inductive AppealKind
  | statutory
  /-- Another appeal subject to special provision in Section IV. -/
  | specialProvision
  /-- An appeal by way of case stated (Practice Direction 52E). -/
  | caseStated
  | ordinary
  deriving DecidableEq, Repr

/-- Para 1.1: the practice direction applies to statutory appeals and appeals
subject to special provision, but not to appeals by case stated. -/
def applies : AppealKind → Bool
  | .statutory | .specialProvision => true
  | _ => false

theorem case_stated_excluded : applies .caseStated = false := rfl

/-! ## Para 3.3: appeals from the Upper Tribunal -/

/-- A Part 52 period fixed by Practice Direction 52D, with no lower-court
direction, ends `n` days after the date the period runs from. -/
theorem special_last_day (cal : Calendar) (a : Part52.AppellantsNotice) (n : Nat) (hn : 5 < n)
    (h : a.lowerCourtPeriod = none) (h' : a.specialPeriod = some n) :
    a.lastDay cal = a.decisionDate + n := by
  simp [Part52.AppellantsNotice.lastDay, Part52.AppellantsNotice.period, h, h',
    Part52.lastDayAfter_long cal hn]

/-- Paras 3.3 and 3.3A: the facts for an appeal from the Upper Tribunal. -/
structure UTAppeal where
  /-- The date notice of the Upper Tribunal's decision on permission to appeal
  was sent to the appellant. -/
  permissionNoticeSent : Date
  /-- 3.3A: the date a later statement of reasons was sent, if any. -/
  reasonsSent : Option Date
  /-- r 52.9 governs the appeal (judicial review refused by the Upper
  Tribunal), so para 3.3 gives way. -/
  rule52_9 : Bool
  deriving DecidableEq, Repr

/-- Paras 3.3–3.3A: the date the 28 days run from: the later statement of
reasons if there is one, otherwise the notice of the decision on
permission.

Modelling choice: para 3.3A speaks of "the notice of that decision", read as
the notice in para 3.3. -/
def UTAppeal.start (u : UTAppeal) : Date := u.reasonsSent.getD u.permissionNoticeSent

/-- Para 3.3: the 28-day period, unless r 52.9 applies. -/
def UTAppeal.period (u : UTAppeal) : Option Nat := if u.rule52_9 then none else some 28

/-- Para 3.3 as an r 52.12(2)(b) special period: the notice is due 28 days
after the start date. -/
theorem ut_last_day (cal : Calendar) (u : UTAppeal) (a : Part52.AppellantsNotice)
    (h9 : u.rule52_9 = false) (hd : a.decisionDate = u.start)
    (h : a.lowerCourtPeriod = none) (h' : a.specialPeriod = u.period) :
    a.lastDay cal = u.start + 28 := by
  rw [special_last_day cal a 28 (by decide) h (by simp [h', UTAppeal.period, h9]), hd]

/-! ## Para 3.4: service on the decision-maker -/

/-- Para 3.4: the decision-maker whose decision is appealed. -/
inductive DecisionMaker
  /-- A tribunal with a chairman or a member acting as chairman. -/
  | tribunalWithChair
  /-- A tribunal without one. -/
  | tribunalWithoutChair
  /-- A Minister of State, government department or other person. -/
  | otherPerson
  deriving DecidableEq, Repr

/-- Para 3.4: who must be served, besides the respondent. -/
inductive ServeOn
  | chairman
  /-- The member or members of the tribunal. -/
  | members
  /-- The Minister, department or other person. -/
  | decisionMakerItself
  deriving DecidableEq, Repr

def serveOn : DecisionMaker → ServeOn
  | .tribunalWithChair => .chairman
  | .tribunalWithoutChair => .members
  | .otherPerson => .decisionMakerItself

/-! ## Para 3.5: statutory periods -/

/-- Para 3.5: the appeal court may extend the period for filing an appeal
only if no statute prescribes the period, or the statute allows extension.
Where the period comes from the rules, r 52.15(1) gives the power. -/
def mayExtend (statutePrescribesPeriod statuteAllowsExtension : Bool) : Bool :=
  !statutePrescribesPeriod || statuteAllowsExtension

/-- Para 3.5 narrows r 52.15: where a statute fixes the period and says
nothing of extension, no court may extend it, although r 52.15(1) lets the
appeal court vary Part 52 periods. -/
theorem statutory_period_fixed :
    mayExtend true false = false ∧ Part52.mayHearTimeVariation .appealCourt = true := by
  decide

/-! ## Paras 3.6–3.8: third parties -/

/-- Paras 3.6–3.8: an application by a third party under r 52.25.

[QA pd52d-para3-6] Para 3.6 calls this "an application under rule 52.12A";
the rule is r 52.25. -/
structure ThirdPartyLetter where
  /-- The r 52.25 facts: what is sought and whether made promptly. -/
  rule : Part52.StatutoryAppealIntervention
  /-- 3.7: made by letter to the court office. -/
  byLetter : Bool
  /-- 3.7: identifies the appeal. -/
  identifiesAppeal : Bool
  /-- 3.7: says who the applicant is. -/
  identifiesApplicant : Bool
  /-- 3.7: why and in what form the applicant wants to take part. -/
  explainsParticipation : Bool
  /-- 3.8: a prospective costs order is sought. -/
  seeksCostsOrder : Bool
  /-- 3.8: the kind of order and its grounds. -/
  costsOrderStated : Bool
  deriving Repr

abbrev ThirdPartyLetter.complies (l : ThirdPartyLetter) : Prop :=
  l.rule.properlyMade ∧ l.byLetter = true ∧ l.identifiesAppeal = true
    ∧ l.identifiesApplicant = true ∧ l.explainsParticipation = true
    ∧ (l.seeksCostsOrder = true → l.costsOrderStated = true)

/-- Para 3.6: the court may decide such an application without a hearing if
all parties consent. -/
def withoutHearing (allConsent : Bool) : Bool := allConsent

/-- A letter that is not prompt fails r 52.25, however complete. -/
theorem late_letter_fails (l : ThirdPartyLetter) (h : l.rule.madePromptly = false) :
    ¬ l.complies := by
  rintro ⟨h', -⟩; simp [Part52.StatutoryAppealIntervention.properlyMade, h] at h'

/-! ## Para 5.1 and the Table -/

/-- Para 5.1: the enactments whose appeals are heard in an appeals list of the
Business and Property Division. -/
inductive BPDEnactment
  /-- (1) "section 38(3) of the Clergy Pensions Measure 1961".

  [QA pd52d-para5-1-clergy] Section 38 was repealed on 1 March 2019. -/
  | clergyPensionsMeasure1961s38
  | industrialProvidentSocieties1965
  | inheritanceTax1984s222
  | landRegistration2002
  | lawOfProperty1922Sch15
  | pensions2004s215or217
  | pensionSchemes1993s151
  | stampAct1891s13
  | sdrtRegs1986reg8
  deriving DecidableEq, Repr

/-- The courts named in the Table. -/
inductive AppealCourt
  | courtOfAppeal
  | highCourt
  | countyCourt
  deriving DecidableEq, Repr

/-- A row of the Table: the statute or appeal, the court and the paragraphs
cited. A paragraph is given by its whole number (17 for paras 17.1 and 17.3,
31 for "31.1–31.3"), and "27A.1 – 27A.7" is given as 2701. -/
structure TableRow where
  subject : String
  court : AppealCourt
  paras : List Nat
  deriving DecidableEq, Repr

/-- The Table under para 5.1. The first column is as printed. -/
def tableRows : List TableRow :=
  [ ⟨"Agricultural Land Tribunal", .highCourt, [18]⟩,
    ⟨"Architects Act 1997, s. 22", .highCourt, [19]⟩,
    ⟨"Chiropractors Act 1994, s. 31", .highCourt, [19]⟩,
    ⟨"Civil Partnership – conditional order for dissolution or nullity", .courtOfAppeal, [6]⟩,
    ⟨"Clergy Pensions Measure 1961, s. 38(3)", .highCourt, [5]⟩,
    ⟨"Competition: Chapters I and II of Part I of the Competition Act 1998", .courtOfAppeal, [7]⟩,
    ⟨"Competition Appeal Tribunal", .courtOfAppeal, [8]⟩,
    ⟨"Contempt of Court", .courtOfAppeal, [9]⟩,
    ⟨"Court of Protection", .courtOfAppeal, [10]⟩,
    ⟨"Decree nisi of divorce or nullity of marriage", .courtOfAppeal, [6]⟩,
    ⟨"Dentists Act 1984, ss. 29 and 44", .highCourt, [19]⟩,
    ⟨"Employment Appeal Tribunal", .courtOfAppeal, [11]⟩,
    ⟨"Extradition Act 2003", .highCourt, [21]⟩,
    ⟨"Friendly Societies Act 1974", .highCourt, [5, 22]⟩,
    ⟨"Friendly Societies Act 1992", .highCourt, [5, 22]⟩,
    ⟨"Health Professions Order 2001, art. 38", .highCourt, [19]⟩,
    ⟨"Housing Act 1996, ss.204 and 204A", .countyCourt, [28]⟩,
    ⟨"Immigration and Asylum Act 1999, Part II", .countyCourt, [29]⟩,
    ⟨"Immigration and Asylum Appeals", .courtOfAppeal, [12]⟩,
    ⟨"Inheritance Tax Act 1984, s. 222", .highCourt, [5, 23]⟩,
    ⟨"Land Registration Act 2002", .highCourt, [5, 24]⟩,
    ⟨"Law of Property Act 1922, para. 16 of Sch. 15", .highCourt, [5]⟩,
    ⟨"Local Government (Miscellaneous Provisions) Act 1976", .countyCourt, [30]⟩,
    ⟨"Medical Act 1983, s. 40", .highCourt, [19]⟩,
    ⟨"Medicines Act 1968, ss. 82(3) and 83", .highCourt, [19]⟩,
    ⟨"Merchant Shipping Act 1995", .highCourt, [25]⟩,
    ⟨"Nationally Significant Infrastructure Project appeals – concerning claims brought within section 13 or 118 of the Planning Act 2008",
      .courtOfAppeal, [17]⟩,
    ⟨"Nurses, Midwives and Health Visitors Act 1997, s.12", .highCourt, [19]⟩,
    ⟨"Nursing and Midwifery Order 2001 art. 38", .highCourt, [19]⟩,
    ⟨"Opticians Act 1989, s. 23", .highCourt, [19]⟩,
    ⟨"Osteopaths Act 1993, s. 31", .highCourt, [19]⟩,
    ⟨"Patents Court: on appeal from Comptroller", .courtOfAppeal, [13]⟩,
    ⟨"Patents: Revocation of patent", .courtOfAppeal, [14]⟩,
    ⟨"Pensions Act 2004, ss. 215 and 217", .highCourt, [5]⟩,
    ⟨"Pension Schemes Act 1993, s. 151", .highCourt, [5]⟩,
    ⟨"Pharmacy Act 1954", .highCourt, [19]⟩,
    ⟨"Pharmacy Order 2010, art. 58", .highCourt, [19]⟩,
    ⟨"Planning (Listed Buildings and Conservation Areas) Act 1990, s. 65", .highCourt, [26]⟩,
    ⟨"Proscribed Organisations Appeal Commission", .courtOfAppeal, [15]⟩,
    ⟨"Representation of the People Act 1983, s. 56", .countyCourt, [31]⟩,
    ⟨"Serious Crime Prevention Orders", .courtOfAppeal, [16]⟩,
    ⟨"Solicitors Disciplinary Tribunal", .highCourt, [27]⟩,
    ⟨"Special Immigration Appeals Commission", .courtOfAppeal, [17]⟩,
    ⟨"Stamp Duty Reserve Tax Regulations 1986, reg. 8", .highCourt, [5, 23]⟩,
    ⟨"Town and Country Planning Act 1990, s. 289", .highCourt, [26]⟩,
    ⟨"UK Borders Act 2007, s. 11", .countyCourt, [32]⟩,
    ⟨"Welsh statutory appeals", .highCourt, [2701]⟩ ]

/-- The paragraphs of Section IV whose text is "Omitted". -/
def omittedParas : List Nat := [20, 21]

/-- Para 5.1 lists nine enactments (item (2) is omitted). -/
def para5_1Count : Nat := 9

/-- [QA pd52d-contents] The Table sends the reader to para 21 for the
Extradition Act 2003, but para 21.1 is omitted. -/
theorem table_cites_omitted_paragraph :
    ∃ r ∈ tableRows, ∃ p ∈ r.paras, p ∈ omittedParas := by
  refine ⟨⟨"Extradition Act 2003", .highCourt, [21]⟩, by decide, 21, by decide, by decide⟩

/-- [QA pd52d-contents] The Table cites para 5.1 in nine rows. Two of the
nine (the Friendly Societies Acts 1974 and 1992) are not listed in para
5.1, while two enactments that para 5.1 lists (the Stamp Act 1891 and the
Industrial and Provident Societies Act 1965) have no row. -/
theorem table_para5_rows : (tableRows.filter (fun r => r.paras.contains 5)).length = 9 := by
  decide

/-- [QA pd52d-contents] No row of the Table has the subject "Investigatory
Powers Tribunal" (para 17.2) or "Bar Standards Board" (para 27.1A). The
subjects of all the rows are listed in `tableRows`. -/
theorem table_lacks_ipt_and_bar :
    tableRows.all (fun r => r.subject != "Investigatory Powers Tribunal"
      && r.subject != "Bar Standards Board") = true := by
  decide

/-- Every Court of Appeal row in the Table cites a paragraph between 6 and 17,
the paragraphs headed "Appeals to the Court of Appeal". -/
theorem ca_rows_in_ca_section :
    ∀ r ∈ tableRows, r.court = .courtOfAppeal → ∀ p ∈ r.paras, 6 ≤ p ∧ p ≤ 17 := by
  decide

/-! ## Para 6.1: decree nisi and conditional orders -/

/-- Para 6.1(6): the lower court, for identifying the appropriate District
Judge.

[QA pd52d-para6-1] The Principal Registry of the Family Division is the term
used before 22 April 2014, and the decree nisi the term used before 6 April
2022. -/
inductive AppropriateDistrictJudge
  /-- (a) the County Court: the District Judge of the hearing centre. -/
  | countyCourtHearingCentre
  /-- (b) a district registry: its District Judge. -/
  | districtRegistry
  /-- (c) the Principal Registry of the Family Division: the senior District
  Judge of that Division. -/
  | principalRegistry
  deriving DecidableEq, Repr

/-- Para 6.1: an appeal against a decree nisi or conditional order. -/
structure DecreeAppeal where
  pronounced : Date
  filed : Date
  /-- 6.1(2)(a) the decree or conditional order is filed. -/
  decreeFiled : Bool
  /-- 6.1(2)(b) a certificate of service is filed. -/
  certificateFiled : Bool
  /-- 6.1(3) served on the appropriate District Judge as well as under
  r 52.12(3). -/
  servedOnDistrictJudge : Bool
  deriving DecidableEq, Repr

/-- Para 6.1(1)–(3): the appellant's notice is filed within 28 days after
pronouncement, with the documents, and served on the District Judge. Para
6.1(4): the lower court may not alter that time. -/
abbrev DecreeAppeal.complies (cal : Calendar) (d : DecreeAppeal) : Prop :=
  withinDaysAfter cal 28 d.pronounced d.filed ∧ d.decreeFiled = true
    ∧ d.certificateFiled = true ∧ d.servedOnDistrictJudge = true

/-- Para 6.1(4): the lower court may not alter the 28 days, so in the r 52.12
model no lower-court period is available. -/
def decreeLowerCourtPeriod : Option Nat := none

/-- Para 6.1(5): an appellant who intends to apply to the Court of Appeal for
an extension of time for serving or filing the appellant's notice must give
notice of that intention to the appropriate District Judge before the
application is made. `noticeToDistrictJudge` is the date of that notice, if
one was given.

Modelling choice: the model records the day of the notice and the day of the
application, and not the time of day. A notice given on the day of the
application is taken to have been given "before the application is made",
because a notice can be given earlier on that day than the application is
made. On the other reading only a notice given on an earlier day counts, and
the test would be `n.num < application.num`. -/
def extensionNoticeGiven (noticeToDistrictJudge : Option Date) (application : Date) : Bool :=
  match noticeToDistrictJudge with
  | some n => decide (n.num ≤ application.num)
  | none => false

/-! ## Para 7.1: competition issues -/

/-- Para 7.1(2)(d): a competition authority. -/
inductive CompetitionAuthority
  | cma
  /-- A regulator as defined in s 54 Competition Act 1998. -/
  | section54Regulator
  deriving DecidableEq, Repr

/-- Para 7.1(3): an appeal notice raising an issue on Chapter I or II of
Part I of the Competition Act 1998 or a claim under s 101 of the Digital
Markets, Competition and Consumers Act 2024.

[QA pd52d-para7-1] The definitions in para 7.1(2) are garbled; the model
reads "the 1998 Act" as the Competition Act 1998 and "the 2024 Act" as the
Digital Markets, Competition and Consumers Act 2024. -/
structure CompetitionAppealNotice where
  /-- The notice raises an issue on Chapter I or II or on a s 101 claim. -/
  raisesIssue : Bool
  /-- (3)(a) the notice states that fact. -/
  statesFact : Bool
  /-- (3)(b) a copy is served on the CMA's General Counsel. -/
  servedOnCMA : Bool
  deriving DecidableEq, Repr

def CompetitionAppealNotice.complies (n : CompetitionAppealNotice) : Bool :=
  !n.raisesIssue || (n.statesFact && n.servedOnCMA)

/-- Para 7.1(1) as printed: the paragraph applies to an appeal to the Court of
Appeal relating to the application of Chapter I or II of Part I of the
Competition Act 1998. It does not name an appeal relating to a claim under
s 101 of the 2024 Act.

[QA pd52d-para7-1] Paras 7.1(3) and (5A) provide for s 101 claims. -/
def para7Applies (relatesToChapterIOrII _relatesToSection101Claim : Bool) : Bool :=
  relatesToChapterIOrII

/-- Para 7.1(5)–(5A): who may make observations on which issue. A regulator
under s 54 may speak to the 1998 Act issues only; only the CMA may speak to a
s 101 claim under the 2024 Act. -/
def mayObserve : CompetitionAuthority → Bool → Bool
  | .cma, _ => true
  | .section54Regulator, onSection101 => !onSection101

theorem regulator_not_on_dmcc : mayObserve .section54Regulator true = false := rfl

/-- On the words of para 7.1(1), an appeal that relates only to a s 101 claim
is outside the paragraph, although para 7.1(5A) lets the Competition and
Markets Authority make observations on such a claim. -/
theorem section101_only_outside_para7 :
    para7Applies false true = false ∧ mayObserve .cma true = true := by
  decide

/-- Paras 7.1(6)–(8): written observations require notice by letter and
service on every party; oral representations need an application by
letter, also served. -/
structure AuthorityParticipation where
  writtenObservations : Bool
  oralRepresentations : Bool
  /-- (6) notice by letter to the Civil Appeals Office. -/
  letterOfIntention : Bool
  /-- (7) application by letter for permission. -/
  letterApplication : Bool
  /-- (8) copy served on every party at the same time. -/
  servedOnParties : Bool
  deriving DecidableEq, Repr

def AuthorityParticipation.complies (a : AuthorityParticipation) : Bool :=
  (!a.writtenObservations || (a.letterOfIntention && a.servedOnParties))
    && (!a.oralRepresentations || (a.letterApplication && a.servedOnParties))

/-! ## Paras 8, 11, 15 and 17: periods for appellant's notices -/

/-- Para 8.1: how permission to appeal from the Competition Appeal Tribunal
was sought. -/
inductive CATRoute
  /-- (1) at the hearing at which the decision was delivered. -/
  | atHearing (hearing : Date)
  /-- (2) in writing to the Registrar; the date of receipt of the decision
  on permission. -/
  | inWriting (decisionReceived : Date)
  /-- (3) no application to the tribunal; the end of the period for a written
  application. -/
  | none (writtenPeriodEnds : Date)
  deriving DecidableEq, Repr

/-- Para 8.1: the date the 14 days run from. -/
def CATRoute.start : CATRoute → Date
  | .atHearing h => h
  | .inWriting r => r
  | .none e => e

/-- Para 8.1: filing within 14 days after the start date. -/
abbrev catInTime (cal : Calendar) (r : CATRoute) (filed : Date) : Prop :=
  withinDaysAfter cal 14 r.start filed

/-- Para 11.1(2): where the EAT refuses permission or none is sought, the
application to the Court of Appeal is made within 21 days of the sealed
order. -/
abbrev eatInTime (cal : Calendar) (sealedOrder filed : Date) : Prop :=
  withinDaysAfter cal 21 sealedOrder filed

/-- Para 15.1: within 14 days after POAC grants permission, or refuses it
where s 6(2)(b) Terrorism Act 2000 applies. -/
abbrev poacInTime (cal : Calendar) (decision filed : Date) : Prop :=
  withinDaysAfter cal 14 decision filed

/-- Para 17.1(2): within 21 days of SIAC's decision on permission.

[QA pd52d-para17-1] Para 17.1(1) reads "pursuant section 7(2)" and
"paragraph 27 of the SIAC (Procedure) Rules 2003". -/
abbrev siacDeadline (cal : Calendar) (decision filed : Date) : Prop :=
  withinDaysAfter cal 21 decision filed

/-- Para 17.2(2): within 21 days of the Investigatory Powers Tribunal's
decision on leave. -/
abbrev iptInTime (cal : Calendar) (decision filed : Date) : Prop :=
  withinDaysAfter cal 21 decision filed

/-- The Part 52 default is 21 days (r 52.12(2)(b)); paras 8.1 and 15.1
shorten it to 14 days. -/
theorem cat_shorter_than_default (cal : Calendar) (a : Part52.AppellantsNotice)
    (h : a.lowerCourtPeriod = none) (h' : a.specialPeriod = some 14) :
    (a.lastDay cal).num + 7 = a.decisionDate.num + 21 := by
  rw [special_last_day cal a 14 (by decide) h h']; rfl

/-! ## Para 10.1: Court of Protection appeals -/

/-- Para 10.1(2): the events of which P is notified. -/
inductive PEvent
  /-- (a) an appellant's notice has been filed. -/
  | appellantsNotice
  /-- (b) the final order. -/
  | finalOrder
  /-- (c) other events or documents the Court of Appeal directs, with the
  period it directs. -/
  | directed (days : Nat)
  deriving DecidableEq, Repr

/-- Para 10.1(3): the days for notifying P after the event. -/
def notifyDays : PEvent → Nat
  | .appellantsNotice => 14
  | .finalOrder => 14
  | .directed n => n

/-- Para 10.1(8): the days for a certificate of non-notification. -/
def nonNotificationDays : PEvent → Nat
  | .appellantsNotice => 21
  | .finalOrder => 21
  | .directed n => n

/-- Para 10.1: the record for one event. -/
structure PNotification where
  /-- P is a party (para 10.1(2) applies only where P is not). -/
  pIsParty : Bool
  event : PEvent
  eventDate : Date
  /-- The day P was notified, if P was. -/
  notified : Option Date
  /-- The day the certificate (of notification or non-notification, form
  N165) was filed. -/
  certificateFiled : Option Date
  deriving DecidableEq, Repr

/-- Para 10.1(3), (6)–(8): P notified within the period and a certificate
of notification filed within 7 days after notifying; or, if P was not
notified, a certificate of non-notification filed within the period of
para 10.1(8). -/
abbrev PNotification.complies (cal : Calendar) (n : PNotification) : Prop :=
  n.pIsParty = true ∨
    match n.notified, n.certificateFiled with
    | some d, some c => withinDaysAfter cal (notifyDays n.event) n.eventDate d ∧ withinDaysAfter cal 7 d c
    | none, some c => withinDaysAfter cal (nonNotificationDays n.event) n.eventDate c
    | _, none => False

/-- When P is notified on the 14th day after the appellant's notice, the
certificate is due by the 21st day: the same day as a certificate of
non-notification would be. -/
theorem certificate_by_day_21 (cal : Calendar) (e d c : Date)
    (hd : withinDaysAfter cal 14 e d) (hc : withinDaysAfter cal 7 d c) :
    c.num ≤ e.num + nonNotificationDays .appellantsNotice := by
  rw [withinDaysAfter_long cal (by decide)] at hd hc
  show c.num ≤ e.num + 21
  omega

/-! ## Paras 9, 13, 14 and 16: extra persons to be served -/

/-- The appeals for which the practice direction requires service on someone
beyond those in r 52.12(3). -/
inductive ExtraService
  /-- 9.1: the court or Upper Tribunal whose order is appealed (contempt). -/
  | contempt
  /-- 13.1–14.1: the Comptroller-General of Patents. -/
  | patents
  /-- 16.1: anyone who made representations under s 9(1)–(3) Serious Crime
  Act 2007. -/
  | seriousCrimePrevention
  /-- 6.1(3): the appropriate District Judge. -/
  | decree
  deriving DecidableEq, Repr

/-- Para 14.1(3)–(5): a respondent who decides not to oppose or attend
serves notice on the Comptroller and the appellant at once, with the
petition, statements of claim and written evidence, and the Comptroller
replies within 14 days. -/
abbrev comptrollerReplyInTime (cal : Calendar) (noticeReceived reply : Date) : Prop :=
  withinDaysAfter cal 14 noticeReceived reply

/-- Para 14.1(4): the documents served on the Comptroller with the notice.

[QA pd52d-para14-1] "The petition" and "statements of claim" are not terms
that Part 63 or r 2.3(1) uses. -/
inductive RevocationDocument
  /-- (a) "the petition". -/
  | petition
  /-- (b) "any statements of claim". -/
  | statementsOfClaim
  /-- (c) any written evidence filed in the claim. -/
  | writtenEvidence
  deriving DecidableEq, Repr

/-- Para 14.1(6): the Comptroller may attend and oppose where it gave notice
of intention to attend, or the Court of Appeal directs or permits. -/
def comptrollerMayOppose (gaveNotice courtPermits : Bool) : Bool := gaveNotice || courtPermits

/-! ## Para 17.3: nationally significant infrastructure project appeals -/

/-- Para 17.3(2): the steps where permission to appeal is sought, each within
7 days of its start. -/
structure NSIPAppeal where
  decision : Date
  noticeFiled : Date
  noticeSealed : Date
  /-- (b) service of the notice and skeleton on the respondent. -/
  noticeAndSkeletonServed : Date
  /-- (c) core bundle filed and index served. -/
  coreBundle : Date
  deriving DecidableEq, Repr

abbrev NSIPAppeal.complies (cal : Calendar) (a : NSIPAppeal) : Prop :=
  withinDaysAfter cal 7 a.decision a.noticeFiled
    ∧ withinDaysAfter cal 7 a.noticeSealed a.noticeAndSkeletonServed
    ∧ withinDaysAfter cal 7 a.noticeSealed a.coreBundle

/-- Para 17.3(1) and (3): target timescales from filing: four weeks to decide
permission and four months to hear the appeal. -/
def permissionTarget (filed : Date) : Date := filed + 28
def hearingTarget (filed : Date) : Date := filed.addMonths 4

/-- Para 17.3(2)(a) as an r 52.12(2)(b) special period of 7 days: the
appellant's notice is due a week after the decision, two weeks sooner than
the Part 52 default. -/
theorem nsip_last_day (cal : Calendar) (a : Part52.AppellantsNotice)
    (h : a.lowerCourtPeriod = none) (h' : a.specialPeriod = some 7) :
    a.lastDay cal = a.decisionDate + 7 :=
  special_last_day cal a 7 (by decide) h h'

/-! ## Dated examples -/

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- Para 3.3: notice of the Upper Tribunal's refusal of permission sent on
Thursday 4 March 2027; the appellant's notice is due by Thursday 1 April
2027. -/
example : (UTAppeal.mk (ymd 2027 3 4) none false).start + 28 = ymd 2027 4 1 := by decide

/-- Para 3.3A: if reasons follow on Monday 15 March 2027, time runs from
then, to Monday 12 April 2027. -/
example : (UTAppeal.mk (ymd 2027 3 4) (some (ymd 2027 3 15)) false).start + 28
    = ymd 2027 4 12 := by decide

/-- Para 8.1(1): permission refused at the hearing on Friday 10 December
2027; the notice is due by Friday 24 December 2027. -/
example : catInTime ew (.atHearing (ymd 2027 12 10)) (ymd 2027 12 24) := by decide
example : ¬ catInTime ew (.atHearing (ymd 2027 12 10)) (ymd 2027 12 25) := by decide

/-- Para 10.1: an appellant's notice filed on Monday 1 March 2027; P
notified on Monday 15 March; the certificate filed on Monday 22 March. -/
example : PNotification.complies ew
    ⟨false, .appellantsNotice, ymd 2027 3 1, some (ymd 2027 3 15), some (ymd 2027 3 22)⟩ := by
  decide
example : ¬ PNotification.complies ew
    ⟨false, .appellantsNotice, ymd 2027 3 1, some (ymd 2027 3 15), some (ymd 2027 3 23)⟩ := by
  decide

/-- Para 17.3: a decision on Thursday 4 March 2027 needs the appellant's
notice by Thursday 11 March 2027. -/
example : NSIPAppeal.complies ew
    ⟨ymd 2027 3 4, ymd 2027 3 11, ymd 2027 3 12, ymd 2027 3 19, ymd 2027 3 19⟩ := by decide

/-- Para 17.3(3): a notice filed on 31 October 2027 has a hearing target of
29 February 2028 (the corresponding date rule in a leap year). -/
example : hearingTarget (ymd 2027 10 31) = ymd 2028 2 29 := by decide

end PD52D
end CPR
