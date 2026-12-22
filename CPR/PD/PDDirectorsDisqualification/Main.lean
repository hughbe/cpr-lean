import CPR.Part02.Time
import CPR.PD.PDInsolvency.Main

/-!
# Practice Direction: Directors Disqualification Proceedings

The practice direction has no number and supplements no single CPR Part. It
applies to all proceedings under the Company Directors Disqualification Act
1986 ("the Act") and under the Insolvent Companies (Disqualification of Unfit
Directors) Proceedings Rules 1987 (S.I. 1987/2023, "the Disqualification
Rules"). Rule 2(1) of those Rules applies the CPR and any relevant practice
direction to the applications they cover, and r 2(2) requires each
application to be made as the relevant practice direction provides. The
practice direction modifies the Part 8 procedure (r 8.1(6) allows a practice
direction to disapply or modify the rules of Part 8), makes its own provision
for service (r 6.1(a)) and applies Part 23 to applications in the course of
proceedings. Applications about compensation under ss 15A to 15C of the Act
have their own rules (S.I. 2016/890).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/disqualification_proceedings>,
page "Updated: Monday, 30 January 2017", as served on 22 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The Act is read from
legislation.gov.uk (up to date to 17 December 2026). legislation.gov.uk holds
the Disqualification Rules only as made in 1987; their present text is read
from the amending instruments as made (S.I. 1999/1023, 2001/765, 2003/1367,
2007/1906, 2014/549, 2015/1641, 2015/1651 and 2017/369).

This file has the definitions and commencement, the scope of the
Disqualification Rules, the courts and headings, the Carecraft procedure,
the period in s 7(2), the forms of application, the parties to permission
and s 8A applications, and appeals.
`CPR/PD/PDDirectorsDisqualification/Procedure.lean` has the procedure on a
disqualification application (track, Part 8, service, acknowledgment,
evidence, the hearing, bundles, orders, uncontested disposals).
`CPR/PD/PDDirectorsDisqualification/Applications.lean` has scope, service,
the titles of documents, listing and costs.

| Para      | Subject                                                 | Status |
|-----------|---------------------------------------------------------|--------|
| 1.1       | Definitions                                             | formalised (`Ground`, `isRegistrar`; 1.1(8)–(9) in `Applications.lean`) |
| 1.2       | Commencement on 9 December 2014; earlier steps          | formalised |
| 1.3       | Scope: all proceedings under the Act or the Rules       | formalised (`Proceeding`; `inScope` and applications about compensation in `Applications.lean`) |
| 2.1       | Multi-track; no directions questionnaires               | formalised (`Procedure.lean`, linked to r 8.9(c)) |
| 3.1       | Rights of audience of official receivers                | structural (`Applications.lean`) |
| 4.1–4.3   | Claim form; Part 8 as modified; first hearing           | formalised (`rulesApply`, `Venue.firstHearingBefore`; the rest in `Procedure.lean`) |
| 5.1       | Headings                                                | formalised |
| 6.1–6.4   | Service of the claim form                               | formalised (`Procedure.lean`, linked to rr 6.4 and 6.14; 6.4 in `Applications.lean`) |
| 7.1–7.3   | Acknowledgment of service                               | formalised (`Procedure.lean`, linked to rr 8.3 and 8.4) |
| 8.1–8.8   | Evidence                                                | formalised (`Procedure.lean`) |
| 9.1–9.2   | The first hearing                                       | structural (`Procedure.lean`) |
| 10.1–10.6 | The trial: bundles, skeleton arguments                  | partial (`Procedure.lean`; the time limits and guidelines of the Chancery Guide, to which 10.1 and 10.2 refer, are not modelled) |
| 11.1–11.4 | Uncontested disposals                                   | formalised (`Procedure.lean`) |
| 12.1–12.3 | Carecraft procedure                                     | formalised |
| 13.1–13.2 | Making and setting aside of a disqualification order    | formalised (`Procedure.lean`) |
| 14.1      | Service of orders                                       | structural (`servedBy` in `Applications.lean`) |
| 15.1–15.3 | Applications under s 7(2) for leave to apply late       | formalised (the period and the form of application; 15.2–15.3 in `Applications.lean`) |
| 16.1–16.3 | Applications under s 7(4) for information               | formalised (the forms of application; 16.2–16.3 in `Applications.lean`) |
| 17.1–17.3 | Applications for permission to act                      | formalised |
| 18.1–18.2 | Headings on permission applications                     | formalised (`Applications.lean`) |
| 19.1      | Evidence by affidavit                                   | structural (`Applications.lean`) |
| 20.1–20.3 | Service of permission applications                      | partial (who is served; the list of addresses to which 20.3 refers is not modelled) |
| 21.1      | Part 23 and PD 23A apply                                | formalised (`Applications.lean`, linked to r 23.7(1)) |
| 22.1      | Headings on applications                                | formalised (`Applications.lean`) |
| 23.1–23.2 | Service of application notices                          | formalised (`Applications.lean`) |
| 24.1      | Proceedings outside the Royal Courts of Justice         | formalised (24.1(1); 24.1(2) in `Applications.lean`) |
| 25.1–25.2 | Costs where an undertaking is accepted                  | formalised (`Applications.lean`) |
| 26.1      | Headings on s 8A applications                           | formalised (`Applications.lean`) |
| 27.1–27.7 | Section 8A applications: court, claim form, defendant   | formalised (27.1, 27.2 and 27.4; 27.3, 27.5 and 27.7 in `Procedure.lean`; 27.6 in `Applications.lean`) |
| 28.1–28.2 | Section 8A applications: acknowledgment of service      | formalised (28.1 in `Procedure.lean`) |
| 29.1–29.6 | Section 8A applications: evidence                       | formalised (`Procedure.lean`: the requirements are those of para 8) |
| 30.1–31.1 | Section 8A applications: paras 9 and 10 apply           | structural |
| 32.1–32.2 | Appeals                                                 | formalised |
| Forms     | Claim forms and acknowledgments "annexed"               | omitted (the page has no annex) |

Counts: 26 formalised, 2 partial, 5 structural, 1 omitted (34 rows).

## Source check

Sections 1 to 8A, 9A to 9E, 10, 12 to 12B, 15A to 17, 21 and 22A to 22H of
the Act are read on legislation.gov.uk, and so is s 108 of the Small
Business, Enterprise and Employment Act 2015. The provisions the practice direction
cites exist: ss 1(1)(a), 1A(1)(a), 9B(4), 12(2) and 17 (para 17.1), ss 12A
and 12B, each of which names "the High Court of Northern Ireland"
(para 17.3), s 8A(3) (para 27.1) and s 8A(2) and (2A) (para 28.2). Section
411 of the Insolvency Act 1986, under which the Disqualification Rules are
made (s 21(2) of the Act), is in force. Points in the text:

* [QA pddisqualification-para1-1-7] Para 1.1(7) defines "Registrar" as "a
  Registrar in Bankruptcy of the High Court". S.I. 2018/130 changed the name
  of that office to Insolvency and Companies Court Judge on 26 February 2018
  (`isRegistrar`).
* [QA pddisqualification-para4-2-rules] Para 4.2 applies the Disqualification
  Rules "where the application is made under sections 7, 8 or 9A of the Act".
  Since S.I. 2015/1651, r 1(3)(c) of the Rules also covers applications under
  ss 5A, 8ZB and 8ZD (`rulesApply`, `rulesApplyAsPrinted`).
* [QA pddisqualification-para5-1] Para 5.1 prescribes the heading "CHANCERY
  DIVISION" and "COMPANIES COURT", and para 27.2 refers to "the office of the
  companies court" and "a chancery district registry". Since 1 October 2026
  s 5(1)(a) of the Senior Courts Act 1981 names the Business and Property
  Division, and PD 57AA para 1.1 lists an Insolvency and Companies List
  (`heading`).
* [QA pddisqualification-para15] The heading of para 15, and its entry in the
  contents, refer to "the 2 year period specified" in s 7(2). Section 7(2)
  has read "3 years" since 1 October 2015, and s 108(2) of the Small
  Business, Enterprise and Employment Act 2015 keeps the 2 years for a
  company that became insolvent before s 108(1) came into force
  (`periodYears`, `heading_period_right_iff`).
* [QA pddisqualification-para16-1] Para 16.1(3) allows an application under
  the Insolvency Rules only "if the insolvency practitioner against whom the
  application is made remains the officeholder". S.I. 2015/1641 removed that
  condition from r 2(5) of the Disqualification Rules, which applies the
  Insolvency Rules to every application to enforce a duty under s 7(4)
  (`informationRoutes`, `rule2_5Applies`).
* [QA pddisqualification-para20-1] Paras 20.1 and 27.4 name "the Office of
  Fair Trading". Sections 8A(2A), 9A(10), 9B and 17(7) of the Act have named
  the Competition and Markets Authority since 1 April 2014 (`pdRespondent`).
* [QA pddisqualification-para27-4] Paras 20.2 and 27.4 name the Secretary of
  State "in all other cases", and para 28.2 cites s 8A(2) and (2A) only. For
  an order or undertaking under s 8ZF or 8ZG, ss 8A(2ZA) and 17(5A)–(5B) give
  the part of the Secretary of State to an officer of Revenue and Customs
  (`actAppears`, `hmrc_cases_name_secretary_of_state`).
* [QA pddisqualification-para32-1] Para 32.1 applies "Rules 7.47 and 7.49A of
  the Insolvency Rules". The Insolvency Rules 1986 are revoked. In the
  Insolvency (England and Wales) Rules 2016 r 7.47 is "Further disclosure",
  there is no r 7.49A, and appeals are in rr 12.59 and 12.61
  (`IRRule`, `para32_1Cites`).
* [QA pddisqualification-para32-2] Para 32.2 refers to "CPR Part 52 and
  Practice Direction 52". Part 52 is supplemented by Practice Directions 52A
  to 52E (`AppealCode.cprPart52`).
* [QA pddisqualification-para32-2-aa] Para 32.2 names "sections 2(2)(a), 3
  or 4". Section 2(2)(aa), inserted on 1 October 2015, makes the High Court
  "the court" under s 2 for an overseas company that is not within
  s 2(2)(a) (`S2Court`, `para32_2_omits_overseas_companies`).
* [QA pddisqualification-para32-s5a] Para 32 states no route of appeal for
  proceedings under s 5A or for permission to act under a s 5A order or
  undertaking, although r 2(4) of the Disqualification Rules applies the
  insolvency appeal rules to them (`appealCode`, `s5A_has_no_stated_route`).
* [QA pddisqualification-forms] Paras 4.1, 7.1, 27.2 and 27.7 require the
  forms "annexed" to the practice direction. The page has no annex and no
  link to the forms (`Originating.annexedClaimForm`).
* [QA pddisqualification-slips] Para 1.1(2) ends without a semicolon; para
  1.1(7) reads "in County Court"; para 2.1 reads "direction questionnaires";
  para 6.4 has a space before a comma and para 8.4 a space before a colon;
  para 10.4 reads "paragraph 10.1–10.3"; para 24.1(2) refers to "the
  disqualification claim", where every other paragraph says "disqualification
  application".
* The points on r 8.1(3) (paras 4.2 and 27.3), on the certificate of service
  (paras 6.2 and 27.5) and on the cross-references in paras 11.1 and 29 are
  in `Procedure.lean`. The point on compensation orders (para 1.3) is in
  `Applications.lean`.

Disqualification Rules r 2(3) also disapplies "CPR rule 8.1(3) (power of the
court to order the claim to continue as if the claimant had not used the
Part 8 procedure)", and r 2(4), as substituted by S.I. 2017/369, cites
"rule 12.62 (procedure on appeal)" of the 2016 Rules, where the rule headed
"Procedure on appeal" is r 12.61.

Periods: the 2 or 3 years of s 7(2) are counted in calendar months from the
day the company became insolvent, which is included
(`Date.lastDayOfMonthsBeginning`).
-/

namespace CPR
namespace PDDirectorsDisqualification

open Date Calendar Part02

/-! ## Para 1: definitions, commencement and scope -/

/-- Para 1.1(6): the provisions of the Act under which a court may make a
disqualification order. An application under s 7(1) seeks an order under s 6,
and one under s 8ZB an order under s 8ZA. `s2` stands for an order made by
the court named in s 2(2)(a), which para 32.2 names; `S2Court` has the other
courts of s 2(2). -/
inductive Ground
  /-- s 2: conviction of an indictable offence. -/
  | s2
  /-- s 3: persistent breaches of companies legislation. -/
  | s3
  /-- s 4: fraud in winding up. -/
  | s4
  /-- s 5: summary conviction. -/
  | s5
  /-- s 5A: certain convictions abroad (inserted on 1 October 2015). -/
  | s5A
  /-- s 6: unfit director of an insolvent or dissolved company. -/
  | s6
  /-- s 8: unfitness, on the application of the Secretary of State. -/
  | s8
  /-- s 8ZA: person instructing an unfit director (application under s 8ZB). -/
  | s8ZA
  /-- s 8ZD: person instructing an unfit director, other cases. -/
  | s8ZD
  /-- s 8ZF: winding up under s 85 of the Finance Act 2022 (inserted on
  22 February 2024). -/
  | s8ZF
  /-- s 8ZG: promoters of tax avoidance (inserted on 22 February 2024). -/
  | s8ZG
  /-- s 9A: competition disqualification order. -/
  | s9A
  /-- s 10: participation in wrongful trading. -/
  | s10
  deriving DecidableEq, Repr

/-- The maximum period of disqualification, in years (ss 2(3)(b), 3(5), 4(3),
5(5), 5A(6), 6(4), 8(4), 8ZA(4), 8ZD(5), 8ZF(4), 8ZG(5), 9A(9), 10(2)). -/
def Ground.maxYears : Ground → Nat
  | .s3 | .s5 => 5
  | _ => 15

/-- The minimum period, in years: 2 under ss 6(4), 8ZA(4) and 8ZF(4). -/
def Ground.minYears : Ground → Nat
  | .s6 | .s8ZA | .s8ZF => 2
  | _ => 0

/-- Para 1.1(7): a judge of this level is a "Registrar". `londonOnly` is true
where the context shows that the provision applies only to the High Court in
London.

[QA pddisqualification-para1-1-7] The paragraph names "a Registrar in
Bankruptcy of the High Court", the office that `PDInsolvency.Level.iccJudge`
models under the name it has had since 26 February 2018 (S.I. 2018/130,
art 2(1)). -/
def isRegistrar (londonOnly : Bool) : PDInsolvency.Level → Bool
  | .iccJudge => true
  | .districtJudgeDR => !londonOnly
  | .districtJudge => !londonOnly
  | _ => false

/-- Para 1.2: the practice direction came into effect on 9 December 2014. -/
def commencement : Date := Date.ofYMD 2014 12 9

/-- Para 1.2: the practice direction it replaced came into effect on
26 April 1999. -/
def formerCommencement : Date := Date.ofYMD 1999 4 26

/-- Para 1.2: a step is not invalidated by the replacement if it was taken
before 9 December 2014, or on or after that date under an obligation or a
court direction that arose before it. -/
def stepSaved (taken : Date) (earlierObligationOrDirection : Bool) : Bool :=
  decide (taken.num < commencement.num) || earlierObligationOrDirection

/-- The provision under which a disqualification undertaking is accepted
(ss 1A(1) and 9B). -/
inductive UndertakingUnder
  | s5A | s7 | s8 | s8ZC | s8ZE | s8ZF | s8ZG | s9B
  deriving DecidableEq, Repr

/-- How a person came to be disqualified. -/
inductive Origin
  | order (g : Ground)
  | undertaking (u : UndertakingUnder)
  deriving DecidableEq, Repr

/-- Para 1.3: the kinds of "disqualification proceedings" for which the
practice direction makes provision. -/
inductive Proceeding
  /-- Part Two: a disqualification application (para 1.1(6)). -/
  | application (g : Ground)
  /-- Para 15: leave under s 7(2) to apply after the period has ended. -/
  | lateLeave
  /-- Para 16: enforcement of the duty under s 7(4) to give information. -/
  | information
  /-- Para 17.1(1): permission to act under s 17. -/
  | permission (o : Origin)
  /-- Para 17.1(2): permission to act under s 12(2). -/
  | permissionS12
  /-- Part Eight: variation or discharge of an undertaking under s 8A. -/
  | section8A (u : UndertakingUnder)
  deriving DecidableEq, Repr

/-! ## Para 4.2: the scope of the Disqualification Rules -/

/-- Para 4.2 as printed: the Disqualification Rules modify the Part 8
procedure "where the application is made under sections 7, 8 or 9A of the
Act". -/
def rulesApplyAsPrinted : Ground → Bool
  | .s6 | .s8 | .s9A => true
  | _ => false

/-- Disqualification Rules r 1(3)(c) and r 2A: rr 3 to 8 apply to an
application for a disqualification order under s 7(1), under s 5A, 8, 8ZB or
8ZD (S.I. 2015/1651, reg 2(2)) or under s 9A. No instrument adds ss 8ZF and
8ZG. -/
def rulesApply : Ground → Bool
  | .s6 | .s5A | .s8 | .s8ZA | .s8ZD | .s9A => true
  | _ => false

/-- Every application para 4.2 names is within the Rules. -/
theorem printed_scope_within_rules (g : Ground) (h : rulesApplyAsPrinted g = true) :
    rulesApply g = true := by
  cases g <;> simp_all [rulesApplyAsPrinted, rulesApply]

/-- [QA pddisqualification-para4-2-rules] The Rules apply to applications
under ss 5A, 8ZB and 8ZD, which para 4.2 does not name. -/
theorem printed_scope_omits (g : Ground) :
    (rulesApply g = true ∧ rulesApplyAsPrinted g = false) ↔
      g = .s5A ∨ g = .s8ZA ∨ g = .s8ZD := by
  cases g <;> simp [rulesApplyAsPrinted, rulesApply]

/-! ## Paras 4.3, 5 and 24: courts and headings -/

/-- Where the claim form is issued (paras 5.1, 24.1 and 27.2). -/
inductive Venue
  /-- The High Court at the Royal Courts of Justice. -/
  | royalCourtsOfJustice
  /-- A district registry of the High Court. -/
  | districtRegistry
  /-- The County Court. -/
  | countyCourt
  deriving DecidableEq, Repr

/-- Paras 4.3 and 24.1(1): the judge before whom the first hearing takes
place. Outside the Royal Courts of Justice a district judge exercises the
powers of a registrar. -/
def Venue.firstHearingBefore : Venue → PDInsolvency.Level
  | .royalCourtsOfJustice => .iccJudge
  | .districtRegistry => .districtJudgeDR
  | .countyCourt => .districtJudge

/-- Para 24.1(1) agrees with para 1.1(7): the first hearing is always before
a judge who is a "Registrar" in the wider sense of that paragraph. -/
theorem first_hearing_before_registrar (v : Venue) :
    isRegistrar false v.firstHearingBefore = true := by cases v <;> rfl

/-- Only at the Royal Courts of Justice is the first hearing before a
"Registrar" in the sense confined to London. -/
theorem london_registrar_iff (v : Venue) :
    isRegistrar true v.firstHearingBefore = true ↔ v = .royalCourtsOfJustice := by
  cases v <;> simp [isRegistrar, Venue.firstHearingBefore]

/-- Para 5.1: the heading of every court document in a disqualification
application, as printed. `place` is the district registry or the place where
the County Court sits.

[QA pddisqualification-para5-1] The High Court headings name the Chancery
Division and the Companies Court. -/
def heading (v : Venue) (place company : String) : List String :=
  (match v with
    | .royalCourtsOfJustice =>
      ["IN THE HIGH COURT OF JUSTICE", "CHANCERY DIVISION", "COMPANIES COURT"]
    | .districtRegistry =>
      ["IN THE HIGH COURT OF JUSTICE", "CHANCERY DIVISION", place ++ " DISTRICT REGISTRY"]
    | .countyCourt => ["IN THE COUNTY COURT SITTING AT " ++ place])
    ++ ["IN THE MATTER OF " ++ company,
        "AND IN THE MATTER OF THE COMPANY DIRECTORS DISQUALIFICATION ACT 1986"]

/-- [QA pddisqualification-para5-1] Every High Court heading that para 5.1
prescribes names the Chancery Division. -/
theorem high_court_heading_names_chancery (v : Venue) (place company : String)
    (h : v ≠ .countyCourt) : "CHANCERY DIVISION" ∈ heading v place company := by
  cases v <;> simp_all [heading]

/-! ## Para 12: Carecraft procedure -/

/-- Para 12.1: the written statement the claimant submits. An agreed period
is a range whose ends are equal. -/
structure CarecraftStatement where
  /-- It sets out agreed or undisputed facts. -/
  agreedFacts : Bool
  /-- The lower end of the agreed period or range, in years. -/
  low : Nat
  /-- The upper end, in years. -/
  high : Nat
  deriving DecidableEq, Repr

/-- Para 12.1 read with the Act: the statement has the agreed facts, and the
agreed period or range lies within the limits the Act sets for the order
sought. -/
def CarecraftStatement.proper (g : Ground) (s : CarecraftStatement) : Bool :=
  s.agreedFacts && decide (g.minYears ≤ s.low) && decide (s.low ≤ s.high)
    && decide (s.high ≤ g.maxYears)

/-- The three ranges para 12.1 gives as examples are all open under s 6. -/
example : [(2, 5), (6, 10), (11, 15)].all (fun r => (CarecraftStatement.mk true r.1 r.2).proper .s6)
    = true := by decide

/-- Under s 3 the maximum is 5 years, so the second example range is not
available. -/
example : (CarecraftStatement.mk true 6 10).proper .s3 = false := by decide

/-- Paras 12.2–12.3: the Carecraft hearing is in private, and the statement
is annexed to the order, unless in each case the court orders otherwise. -/
def carecraftDefault (courtOrdersOtherwise : Bool) : Bool := !courtOrdersOtherwise

/-! ## Para 15: leave under s 7(2) -/

/-- The period named in the heading of para 15: "the 2 year period
specified". -/
def headingPeriodYears : Nat := 2

/-- s 7(2) as it stands: "the period of 3 years beginning with" the day on
which the company became insolvent or was dissolved ("3 years" substituted
on 1 October 2015 by s 108(1) of the Small Business, Enterprise and
Employment Act 2015). Section 108(2) of that Act applies the substitution
only where the company became insolvent after s 108(1) came into force
(`periodYears`). -/
def statutoryPeriodYears : Nat := 3

/-- The day on which s 108 of the Small Business, Enterprise and Employment
Act 2015 came into force for all purposes (S.I. 2015/1689, reg 2(e)). From
26 May 2015 it was in force only to enable the making of regulations, rules
and orders and the issue of guidance (S.I. 2015/1329, reg 3(c)). -/
def section108Commencement : Date := Date.ofYMD 2015 10 1

/-- s 7(2) read with s 108(2) of the 2015 Act: the substitution of "3 years"
"applies only to an application relating to a company which has become
insolvent after the commencement of that subsection". For a company that
became insolvent before that, the period is the "2 year period" of the
heading of para 15.

Modelling choice: a company that became insolvent on 1 October 2015 is
treated as having become insolvent after the commencement. On the other
reading "after the commencement" means after that day, and the 3 years apply
first to a company that became insolvent on 2 October 2015. Section 108(2)
speaks only of a company that "has become insolvent"; a company dissolved
without becoming insolvent (s 7(2)(b)) is given the same dividing day here. -/
def periodYears (becameInsolvent : Date) : Nat :=
  if section108Commencement.num ≤ becameInsolvent.num then statutoryPeriodYears else 2

/-- The last day on which an application under s 7(1) may be made without
leave, for a period of `years` years beginning with `start`. -/
def lastDayWithoutLeave (start : Date) (years : Nat := periodYears start) : Date :=
  start.lastDayOfMonthsBeginning (12 * years)

/-- s 7(2): leave is needed for an application made on `applied`. -/
abbrev leaveNeeded (start applied : Date) (years : Nat := periodYears start) : Prop :=
  (lastDayWithoutLeave start years).num < applied.num

/-- [QA pddisqualification-para15] The heading of para 15 gives the period
for a company that became insolvent before 1 October 2015, and for no other
company. -/
theorem heading_period_right_iff (d : Date) :
    periodYears d = headingPeriodYears ↔ d.num < section108Commencement.num := by
  unfold periodYears headingPeriodYears statutoryPeriodYears
  split <;> omega

/-- [QA pddisqualification-para15] For a company that became insolvent on or
after 1 October 2015 the heading understates the period by a year. -/
theorem heading_period_short (d : Date) (h : section108Commencement.num ≤ d.num) :
    headingPeriodYears + 1 = periodYears d := by
  simp [periodYears, h, headingPeriodYears, statutoryPeriodYears]

/-- How an application is begun. -/
inductive Originating
  /-- The claim form "annexed" to the practice direction (paras 4.1, 27.2).
  [QA pddisqualification-forms] The page has no annex. -/
  | annexedClaimForm
  /-- Practice Form N208 under Part 8. -/
  | n208
  /-- An application notice under Part 23 in existing proceedings. -/
  | applicationNotice
  /-- An application under the Insolvency Rules in the insolvency. -/
  | insolvencyApplication
  deriving DecidableEq, Repr

/-- Para 15.1: an application under s 7(2) is made by N208, or by application
notice where it is sought to join a director or former director to existing
proceedings. -/
def lateLeaveForm (joiningExistingProceedings : Bool) : Originating :=
  if joiningExistingProceedings then .applicationNotice else .n208

/-! ## Para 16: information under s 7(4) -/

/-- Para 16.1: the ways in which an application under s 7(4) may be made. -/
def informationRoutes (existingProceedings respondentRemainsOfficeholder : Bool) :
    List Originating :=
  [.n208] ++ (if existingProceedings then [.applicationNotice] else [])
    ++ (if respondentRemainsOfficeholder then [.insolvencyApplication] else [])

/-- Disqualification Rules r 2(5): the Insolvency Rules apply to an
application to enforce a duty under s 7(4). `conditionInForce` is true for
the rule as inserted by S.I. 2007/1906, which was limited to an application
"made against a person who at the date of the application is acting as
liquidator, administrator or administrative receiver"; S.I. 2015/1641, Sch 3
para 4, omitted those words. -/
def rule2_5Applies (conditionInForce respondentIsOfficeholder : Bool) : Bool :=
  !conditionInForce || respondentIsOfficeholder

/-- [QA pddisqualification-para16-1] Para 16.1(3) follows r 2(5) as inserted.
For a respondent who is not an office-holder, r 2(5) as amended applies the
Insolvency Rules and para 16.1 offers no application under them. -/
theorem para16_1_follows_rule_as_inserted (e o : Bool) :
    (Originating.insolvencyApplication ∈ informationRoutes e o ↔
        rule2_5Applies true o = true) ∧
      rule2_5Applies false false = true ∧
        Originating.insolvencyApplication ∉ informationRoutes e false := by
  cases e <;> cases o <;> simp [informationRoutes, rule2_5Applies]

/-! ## Paras 17–20: permission to act -/

/-- Para 17.2: an application for permission to act is made by N208, or by
application notice in an existing disqualification application. -/
def permissionForm (inExistingApplication : Bool) : Originating :=
  if inExistingApplication then .applicationNotice else .n208

/-- Para 17.3: a court in England and Wales can give permission, which it
cannot where the person is disqualified under s 12A or 12B (only "the High
Court of Northern Ireland" can). -/
def courtHereMayGrant (disqualifiedUnderS12AOrS12B : Bool) : Bool := !disqualifiedUnderS12AOrS12B

/-- A body that is served with, or is defendant to, an application by a
disqualified person. -/
inductive Respondent
  | secretaryOfState
  /-- "the Office of Fair Trading or specified regulator" (paras 20.1, 27.4). -/
  | oftOrRegulator
  /-- The Competition and Markets Authority or the specified regulator. -/
  | cmaOrRegulator
  /-- An officer of Revenue and Customs. -/
  | revenueAndCustoms
  deriving DecidableEq, Repr

/-- Paras 20.1–20.2 and 27.4, as printed: the body on which an application
for permission is served and which is defendant to a s 8A application. -/
def pdRespondent : Origin → Respondent
  | .order .s9A | .undertaking .s9B => .oftOrRegulator
  | _ => .secretaryOfState

/-- Sections 8A(2), (2ZA), (2A) and 17(5), (5A), (5B), (6), (7) of the Act:
the body that must appear on the application and call the court's attention
to relevant matters. Applications under ss 8ZF and 8ZG are made, and
undertakings under them accepted, by an officer of Revenue and Customs
(ss 8ZF(2), (5) and 8ZG(4), (6)). -/
def actAppears : Origin → Respondent
  | .order .s9A | .undertaking .s9B => .cmaOrRegulator
  | .order .s8ZF | .order .s8ZG | .undertaking .s8ZF | .undertaking .s8ZG => .revenueAndCustoms
  | _ => .secretaryOfState

/-- [QA pddisqualification-para20-1] The practice direction never names the
Competition and Markets Authority. -/
theorem cma_never_named (o : Origin) : pdRespondent o ≠ .cmaOrRegulator := by
  unfold pdRespondent; split <;> simp

/-- [QA pddisqualification-para27-4] Where the order or undertaking is under
s 8ZF or 8ZG, the practice direction names the Secretary of State and the
Act an officer of Revenue and Customs. -/
theorem hmrc_cases_name_secretary_of_state (o : Origin) (h : actAppears o = .revenueAndCustoms) :
    pdRespondent o = .secretaryOfState := by
  cases o with
  | order g => cases g <;> simp_all [actAppears, pdRespondent]
  | undertaking u => cases u <;> simp_all [actAppears, pdRespondent]

/-- Where the Act names the Secretary of State, so does the practice
direction. -/
theorem respondent_agrees (o : Origin) (h : actAppears o = .secretaryOfState) :
    pdRespondent o = .secretaryOfState := by
  cases o with
  | order g => cases g <;> simp_all [actAppears, pdRespondent]
  | undertaking u => cases u <;> simp_all [actAppears, pdRespondent]

/-! ## Paras 27–28: applications under s 8A -/

/-- s 8A(3): for these undertakings "the court" is the High Court alone
(s 8A(3)(zb) and (a), and s 8A(3)(b) with ss 5A(5), 8(3) and 8ZG(7)). For
the others it is a court with jurisdiction to wind up the company or for the
purposes of the Insolvency Act 1986. -/
def UndertakingUnder.highCourtOnly : UndertakingUnder → Bool
  | .s5A | .s8 | .s8ZE | .s8ZG | .s9B => true
  | _ => false

/-- Para 27.2 with s 8A(3): where the claim form for a s 8A application may
be issued. An undertaking under s 9B goes to the Royal Courts of Justice;
any other goes to the High Court or the County Court "which has jurisdiction
under the Act". -/
def section8AVenueAllowed (u : UndertakingUnder) (v : Venue) : Bool :=
  if u = .s9B then v == .royalCourtsOfJustice
  else !(u.highCourtOnly && v == .countyCourt)

/-- A s 8A application about a High Court-only undertaking is never issued in
the County Court. -/
theorem high_court_only_not_county (u : UndertakingUnder) (h : u.highCourtOnly = true) :
    section8AVenueAllowed u .countyCourt = false := by
  cases u <;> simp_all [section8AVenueAllowed, UndertakingUnder.highCourtOnly]

/-- Para 27.2(1) confines only the s 9B undertaking to the Royal Courts of
Justice; the other High Court-only undertakings may go to a district
registry. -/
theorem district_registry_iff (u : UndertakingUnder) :
    section8AVenueAllowed u .districtRegistry = true ↔ u ≠ .s9B := by
  cases u <;> simp [section8AVenueAllowed]

/-- Para 28.2: on a s 8A application the defendant who has not acknowledged
service may attend and take part "as provided for by section 8A(2) or (2A)",
so the bar in para 7.3 and r 8.4(2) does not apply. -/
def section8ADefendantMayTakePart (_acknowledged : Bool) : Bool := true

/-! ## Para 32: appeals -/

/-- The rules that govern an appeal. -/
inductive AppealCode
  /-- Para 32.1: the appeal rules of the Insolvency Rules, as supplemented by
  Part Four of the Insolvency Proceedings practice direction. -/
  | insolvencyRules
  /-- Para 32.2: "CPR Part 52 and Practice Direction 52".
  [QA pddisqualification-para32-2] Part 52 is supplemented by Practice
  Directions 52A to 52E (r 52.2), and none is numbered 52. -/
  | cprPart52
  deriving DecidableEq, Repr

/-- "any of sections 6 to 8A" (para 32.1(1)), for the grounds of an order.

Modelling choice: the words are read by position in the Act, so they take in
ss 8ZA to 8ZG, which stand between ss 8 and 8A. On the other reading the
words mean the sections in that range when the practice direction came into
effect on 9 December 2014 (ss 6, 7, 8 and 8A), and para 32 then states no
route for proceedings under ss 8ZA to 8ZG (`Ground.sixToEightAIn2014`). -/
def Ground.sixToEightA : Ground → Bool
  | .s6 | .s8 | .s8ZA | .s8ZD | .s8ZF | .s8ZG => true
  | _ => false

/-- "any of sections 6 to 8A" on the other reading. Sections 8ZA to 8ZE were
inserted on 1 October 2015 and ss 8ZF and 8ZG on 22 February 2024. -/
def Ground.sixToEightAIn2014 : Ground → Bool
  | .s6 | .s8 => true
  | _ => false

/-- The readings differ for orders under ss 8ZA, 8ZD, 8ZF and 8ZG. -/
theorem sixToEightA_readings_differ (g : Ground) :
    g.sixToEightA ≠ g.sixToEightAIn2014 ↔ g = .s8ZA ∨ g = .s8ZD ∨ g = .s8ZF ∨ g = .s8ZG := by
  cases g <;> simp [Ground.sixToEightA, Ground.sixToEightAIn2014]

/-- "any of sections 6 to 10" (para 32.1(2)), for an order or undertaking. -/
def Origin.sixToTen : Origin → Bool
  | .order g => g.sixToEightA || g == .s9A || g == .s10
  | .undertaking u => u != .s5A

/-- Para 32: the rules that govern an appeal from a decision in each kind of
proceeding; `none` where neither para 32.1 nor para 32.2 covers it. An order
under s 10 is made in proceedings under s 213 or 214 of the Insolvency Act
1986, and an order under s 5 by the court of summary conviction. -/
def appealCode : Proceeding → Option AppealCode
  | .application g =>
    if g.sixToEightA || g == .s9A then some .insolvencyRules
    else if g == .s2 || g == .s3 || g == .s4 then some .cprPart52 else none
  | .lateLeave | .information | .section8A _ => some .insolvencyRules
  | .permission o =>
    if o.sixToTen then some .insolvencyRules
    else if o == .order .s2 || o == .order .s3 || o == .order .s4 then some .cprPart52 else none
  | .permissionS12 => none

/-- [QA pddisqualification-para32-s5a] Para 32 states no route for an
application under s 5A, or for permission to act under a s 5A order or
undertaking. The Disqualification Rules apply to each of them (r 1(3)(c)(ii),
(e)), and r 2(4) applies r 12.59 of the Insolvency (England and Wales) Rules
2016 to every application to which the Rules apply. -/
theorem s5A_has_no_stated_route :
    appealCode (.application .s5A) = none ∧ rulesApply .s5A = true ∧
      appealCode (.permission (.order .s5A)) = none ∧
        appealCode (.permission (.undertaking .s5A)) = none := by decide

/-- Every disqualification application to which the Rules apply, other than
one under s 5A, is sent to the insolvency appeal rules by para 32.1. -/
theorem rules_cases_use_insolvency_route (g : Ground) (h : rulesApply g = true) (h5 : g ≠ .s5A) :
    appealCode (.application g) = some .insolvencyRules := by
  cases g <;> simp_all [rulesApply, appealCode, Ground.sixToEightA]

/-- s 2(2): the courts that may make a disqualification order under s 2. -/
inductive S2Court
  /-- (a): a court having jurisdiction to wind up the company in relation to
  which the offence was committed. -/
  | windingUp
  /-- (aa): "in relation to an overseas company not falling within paragraph
  (a), the High Court" (inserted on 1 October 2015 by the Small Business,
  Enterprise and Employment Act 2015, Sch 7 para 4(3)). -/
  | overseasHighCourt
  /-- (b): the court by or before which the person is convicted. -/
  | convicting
  /-- (c): on a summary conviction in England and Wales, any other
  magistrates' court acting in the same local justice area. -/
  | otherMagistrates
  deriving DecidableEq, Repr

/-- Paragraphs (a) and (aa) name a court by its jurisdiction over the
company; (b) and (c) name the court of conviction or another magistrates'
court. -/
def S2Court.namedByCompany : S2Court → Bool
  | .windingUp | .overseasHighCourt => true
  | _ => false

/-- Para 32.2: "disqualification proceedings under any of sections 2(2)(a),
3 or 4 of the Act". -/
def S2Court.inPara32_2 : S2Court → Bool
  | .windingUp => true
  | _ => false

/-- [QA pddisqualification-para32-2-aa] Of the two courts that s 2(2) names
by their jurisdiction over the company, para 32.2 leaves out the High Court
acting under s 2(2)(aa). `appealCode` follows the paragraph as printed. -/
theorem para32_2_omits_overseas_companies (c : S2Court) :
    (c.namedByCompany = true ∧ c.inPara32_2 = false) ↔ c = .overseasHighCourt := by
  cases c <;> simp [S2Court.namedByCompany, S2Court.inPara32_2]

/-- Rules of the Insolvency Rules cited for appeals. -/
inductive IRRule
  | r7_47 | r7_49A | r12_59 | r12_61 | r12_62
  deriving DecidableEq, Repr

/-- The heading of the rule in the Insolvency (England and Wales) Rules 2016,
the rules "for the time being in force" (para 1.1(3)); `none` where there is
no such rule. -/
def IRRule.heading2016 : IRRule → Option String
  | .r7_47 => some "Further disclosure"
  | .r7_49A => none
  | .r12_59 => some "Appeals and reviews of court orders in corporate insolvency"
  | .r12_61 => some "Procedure on appeal"
  | .r12_62 => some "Appeals against decisions of the Secretary of State or official receiver"

/-- The rule deals with appeals from decisions of the court. -/
def IRRule.onCourtAppeals : IRRule → Bool
  | .r12_59 | .r12_61 => true
  | _ => false

/-- Para 32.1: "Rules 7.47 and 7.49A of the Insolvency Rules". -/
def para32_1Cites : List IRRule := [.r7_47, .r7_49A]

/-- Disqualification Rules r 2(4), as substituted by S.I. 2017/369: "Rule
12.59 (appeals and reviews of court orders in corporate insolvency) and rule
12.62 (procedure on appeal)". -/
def rule2_4Cites : List IRRule := [.r12_59, .r12_62]

/-- [QA pddisqualification-para32-1] Read in the 2016 Rules, neither rule
para 32.1 cites deals with appeals from the court, and one does not exist. -/
theorem para32_1_cites_no_appeal_rule :
    para32_1Cites.all (fun r => !r.onCourtAppeals) = true ∧ IRRule.heading2016 .r7_49A = none :=
  ⟨rfl, rfl⟩

/-- Rule 2(4) cites r 12.62 as "procedure on appeal"; the rule with that
heading is r 12.61. -/
theorem rule2_4_cites_r12_62 :
    IRRule.r12_62 ∈ rule2_4Cites ∧ IRRule.onCourtAppeals .r12_62 = false ∧
      IRRule.heading2016 .r12_61 = some "Procedure on appeal" := by
  simp [rule2_4Cites, IRRule.onCourtAppeals, IRRule.heading2016]

/-! ## Dated examples -/

private abbrev ymd := Date.ofYMD

/-- Para 1.2: a step taken on Monday 8 December 2014 is saved. A step taken
on Tuesday 9 December 2014 is saved only if an earlier obligation or
direction required it. -/
example : stepSaved (ymd 2014 12 8) false = true := by decide
example : stepSaved (ymd 2014 12 9) false = false := by decide
example : stepSaved (ymd 2014 12 9) true = true := by decide

/-- Para 15 and s 7(2): a company became insolvent on Wednesday 1 March 2023.
The 3 years end on Saturday 28 February 2026; the 2 years of the heading
would have ended on Friday 28 February 2025. An application made on Monday
2 June 2025 needs no leave under s 7(2), and would have needed it under the
period in the heading. -/
example : lastDayWithoutLeave (ymd 2023 3 1) = ymd 2026 2 28 := by decide
example : lastDayWithoutLeave (ymd 2023 3 1) headingPeriodYears = ymd 2025 2 28 := by decide
example : ¬ leaveNeeded (ymd 2023 3 1) (ymd 2025 6 2) := by decide
example : leaveNeeded (ymd 2023 3 1) (ymd 2025 6 2) headingPeriodYears := by decide
example : leaveNeeded (ymd 2023 3 1) (ymd 2026 3 1) := by decide

/-- A company became insolvent on Wednesday 30 September 2015, the day before
s 108 came into force. The period is 2 years and ends on Friday 29 September
2017, so an application made on Monday 2 October 2017 needs leave. Here the
heading of para 15 gives the right period. -/
example : periodYears (ymd 2015 9 30) = 2 := by decide
example : lastDayWithoutLeave (ymd 2015 9 30) = ymd 2017 9 29 := by decide
example : leaveNeeded (ymd 2015 9 30) (ymd 2017 10 2) := by decide

/-- A company became insolvent on Thursday 1 October 2015. The period is
3 years and ends on Sunday 30 September 2018. An application made on Monday
2 October 2017 needs no leave; under the 2 years of the heading, which would
have ended on Saturday 30 September 2017, it would have needed leave. -/
example : periodYears (ymd 2015 10 1) = 3 := by decide
example : lastDayWithoutLeave (ymd 2015 10 1) = ymd 2018 9 30 := by decide
example : ¬ leaveNeeded (ymd 2015 10 1) (ymd 2017 10 2) := by decide
example : lastDayWithoutLeave (ymd 2015 10 1) headingPeriodYears = ymd 2017 9 30 := by decide
example : leaveNeeded (ymd 2015 10 1) (ymd 2017 10 2) headingPeriodYears := by decide

/-- Paras 20 and 27.4: for an undertaking accepted by an officer of Revenue
and Customs under s 8ZG, the practice direction names the Secretary of State
and s 8A(2ZA) the officer. For an undertaking under s 9B the practice
direction names the Office of Fair Trading. -/
example : pdRespondent (.undertaking .s8ZG) = .secretaryOfState ∧
    actAppears (.undertaking .s8ZG) = .revenueAndCustoms := by decide
example : pdRespondent (.undertaking .s9B) = .oftOrRegulator ∧
    actAppears (.undertaking .s9B) = .cmaOrRegulator := by decide

/-- Para 32: an appeal in proceedings under s 6 goes by the Insolvency Rules,
one in proceedings under s 3 by Part 52. Para 32 names no rules for an appeal
on an application for permission to act under an order made under s 5. -/
example : appealCode (.application .s6) = some .insolvencyRules := by decide
example : appealCode (.application .s3) = some .cprPart52 := by decide
example : appealCode (.permission (.order .s5)) = none := by decide

end PDDirectorsDisqualification
end CPR
