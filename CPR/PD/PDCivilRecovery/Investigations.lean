import CPR.Part23.Main
import CPR.Part40.Main
import CPR.Part02.Time

/-!
# Practice Direction – Civil Recovery Proceedings: Sections III and IV

Applications under Part 8 of the Proceeds of Crime Act 2002 ("the Act") in
connection with civil recovery investigations, for unexplained wealth orders
and interim freezing orders, and under Part 1 of the Proceeds of Crime Act
2002 (External Investigations) Order 2013 ("the 2013 Order") in connection
with external investigations: paras 8–18.19. The table of paragraphs, the
source and the points in Sections I to IIA are in
`CPR/PD/PDCivilRecovery/Main.lean`. This file type-checks on its own.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/civilrecovery_pd>,
page "Updated: Tuesday, 7 February 2023", as served on 18 December 2026.

## Source check

Points in the text, Sections III and IV:

* [QA pdcivilrecovery-para16-2] Para 16.2(3)(a) requires a customer
  information order to state "the offences relating to disclosure orders
  under section 366 of the Act". Para 15.2(3)(a) places the offences
  relating to disclosure orders in s 359. Section 366 of the Act and article
  25 of the 2013 Order create the offences relating to customer information
  orders, so the words appear to be carried over from para 15.2(3)(a).
* [QA pdcivilrecovery-para18-1-2] Para 18.1(2) refers to a responsible
  officer specified "pursuant to section 362(2A) of the Act". Section 362
  has no subsection (2A). The responsible officer is specified under
  s 362A(2A), which para 18.2(1) cites for the same matter.
* [QA pdcivilrecovery-para18-10] Para 18.10(2) refers to "the enforcement
  agency"; the term used in the Act and elsewhere in the practice direction
  is "enforcement authority".
* [QA pdcivilrecovery-para18-14] Para 18.14 says a statement of assets made
  for an interim freezing order will be used only for "the civil recovery
  proceedings", which para 1.5(7) defines as proceedings under Part 5 of the
  Act or of the Order in Council; the statement is made in proceedings under
  Chapter 2 of Part 8 (`IFOExclusion`).
* [QA pdcivilrecovery-slips] Para 12.1 reads "or for an order or warrant
  under Part 1 of the 2013 Order", where the sense is an application to vary
  or discharge such an order; para 12.10 ends "served on–-"; paras 18.2(4)(a)
  and 18.3(2) each have an unbalanced bracket; para 18.16 reads "Chapter 2 of
  Part 8 of the Act. or a stage".
* [QA pdcivilrecovery-para7g-5] Para 12.1D applies PD 44 para 9.5(2)–(3)
  where the evidence includes "a statement of the costs" under
  para 12.1C(2), which asks only for an estimate.

Rules: r 23.7(1), r 23.10(2), Part 25 and r 40.2 are cited as current. The
model takes the sections of the Act and the articles of the 2013 Order as
the practice direction cites them; the two points above on ss 362A and 366
rest on the practice direction's own references.

Periods: the 3 days of r 23.7(1)(b), noted under para 9.3, are a period of 5
days or less, so r 2.8(4) applies. The month of para 14.4(6) is "the period
of one month beginning with the day on which it is issued"
(`Date.lastDayOfMonthsBeginning`).
-/

namespace CPR
namespace PDCivilRecovery
namespace Investigations

open Date Part02 Calendar

/-! ## Section III: applications (paras 8–11) -/

/-- Paras 1.3 and 8.1: the orders and warrants in Sections III and IV. -/
inductive InvestigationOrder
  | production
  | searchAndSeizure
  | disclosure
  | customerInformation
  | accountMonitoring
  | unexplainedWealth
  | interimFreezing
  deriving DecidableEq, Repr

/-- Who applies and relies on the evidence: the appropriate officer, or for
an unexplained wealth order or interim freezing order the enforcement
authority (paras 9.3, 10.2). -/
inductive Applicant
  | appropriateOfficer
  | enforcementAuthority
  deriving DecidableEq, Repr

def InvestigationOrder.applicant : InvestigationOrder → Applicant
  | .unexplainedWealth => .enforcementAuthority
  | .interimFreezing => .enforcementAuthority
  | _ => .appropriateOfficer

/-- Para 8: an application under Section III. -/
structure Application where
  order : InvestigationOrder
  /-- 8.1(1): made to a High Court judge. -/
  toHighCourtJudge : Bool
  /-- 8.1(2): made by filing an application notice. -/
  applicationNotice : Bool
  /-- 10.1: written evidence filed with the notice. -/
  evidenceFiled : Bool
  /-- 10.2: the evidence sets out all matters relied on, all matters the Act
  or the 2013 Order requires, and all material facts. -/
  fullAndFrank : Bool
  /-- 10.3: a draft of the order is filed with the notice. -/
  draftOrder : Bool
  deriving DecidableEq, Repr

/-- Paras 8.1 and 10.1–10.3 are met. -/
def Application.proper (a : Application) : Bool :=
  a.toHighCourtJudge && a.applicationNotice && a.evidenceFiled && a.fullAndFrank && a.draftOrder

/-- Para 8.2: the application may be made without notice, subject (for an
interim freezing order) to s 362J(5) of the Act. Para 18.6: an application
for an interim freezing order must be made without notice in the
circumstances of s 362J(5). -/
def withoutNoticePermitted (o : InvestigationOrder) (s362J5Circumstances : Bool) : Bool :=
  match o with
  | .interimFreezing => s362J5Circumstances
  | _ => true

/-- Paras 9.1–9.2: rr 5.4, 5.4B and 5.4C do not apply; the court file is marked
"Not for disclosure" and the records are available only with the
permission of a High Court judge, before or after the hearing. -/
def recordsAvailable (highCourtJudgePermits : Bool) : Bool := highCourtJudgePermits

/-- Para 9.3: the application for permission is made on notice under Part 23,
to the appropriate officer or the enforcement authority, so the notice is
served at least 3 days before the court deals with it (r 23.7(1)(b)). -/
abbrev permissionNoticeInTime (cal : Calendar) (hearing served : Date) : Prop :=
  Part23.servedInTime cal none hearing served

/-- Para 11.1: heard in private unless the judge directs otherwise. -/
def heardInPrivate (judgeDirectsOtherwise : Bool) : Bool := !judgeDirectsOtherwise

/-! ## Variation or discharge (paras 12.1–12.4, 12.9–12.10) -/

/-- Paras 12.1–12.1A: who may apply. -/
inductive Challenger
  | appropriateOfficer
  /-- For a disclosure order (para 12.1(1)). -/
  | relevantAuthority
  | enforcementAuthority
  | personAffected
  | other
  deriving DecidableEq, Repr

/-- Paras 12.1, 12.1A: the applicant may apply to vary or discharge an order
of the given kind. -/
def mayChallenge (o : InvestigationOrder) : Challenger → Bool
  | .personAffected => true
  | .other => false
  | .enforcementAuthority => o == .unexplainedWealth || o == .interimFreezing
  | .relevantAuthority => o == .disclosure
  | .appropriateOfficer =>
      !(o == .unexplainedWealth || o == .interimFreezing || o == .disclosure)

/-- For a disclosure order the officer's role passes to the relevant
authority (para 12.1(1)). -/
theorem disclosure_by_relevant_authority :
    mayChallenge .disclosure .relevantAuthority = true ∧
      mayChallenge .disclosure .appropriateOfficer = false := ⟨rfl, rfl⟩

/-- Paras 12.2–12.4: the application to vary or discharge. -/
structure Challenge where
  /-- 12.2: it seeks to stop execution. -/
  toStopExecution : Bool
  /-- 12.2: made immediately on service. -/
  immediately : Bool
  /-- 12.3: it concerns a warrant. -/
  warrant : Bool
  /-- 12.3: the appropriate officer was first informed. -/
  officerInformed : Bool
  deriving DecidableEq, Repr

def Challenge.proper (c : Challenge) : Bool :=
  (!c.toStopExecution || c.immediately) && (!c.warrant || c.officerInformed)

/-- Para 12.1F: the court must discharge an interim freezing order in the
circumstances in s 362K of the Act; para 12.1E: before varying or
discharging it the court must let the parties and others affected be heard
(s 362K(9)). -/
abbrev mayVaryIFO (everyoneAffectedHeard : Bool) : Prop := everyoneAffectedHeard = true

/-- Para 12.1G: a Master or District Judge may vary or discharge an interim
freezing order only with the consent of all the parties. -/
def masterMayVary (allPartiesConsent : Bool) : Bool := allPartiesConsent

/-! ## Section IV: production orders (para 13) -/

/-- Para 13.2(1): the two kinds of production order (s 345(4)(a)–(b) of the
Act; article 6(4)(a)–(b) of the 2013 Order). -/
inductive ProductionKind
  /-- (a) to produce the material to an appropriate officer. -/
  | produce
  /-- (b) to give an appropriate officer access to it. -/
  | access
  deriving DecidableEq, Repr

/-- Para 13: an application for a production order. -/
structure ProductionApplication where
  /-- 13.1: the person believed to hold the material is named as respondent. -/
  holderRespondent : Bool
  /-- 13.2(1): which kind of order. -/
  kind : Option ProductionKind
  /-- 13.2(2): the material. -/
  material : Bool
  /-- 13.2(3): the person believed to hold it. -/
  holderStated : Bool
  deriving DecidableEq, Repr

def ProductionApplication.complete (p : ProductionApplication) : Bool :=
  p.holderRespondent && p.kind.isSome && p.material && p.holderStated

/-- Para 13.3: an order to grant entry (s 347; article 8 of the 2013 Order) may
be sought with the production order or after one has been made. -/
def entryMayBeSought (productionOrderSought productionOrderMade : Bool) : Bool :=
  productionOrderSought || productionOrderMade

/-- Para 13.4: an application for an order to grant entry specifies the
premises and is supported by evidence of why it is needed. -/
def entryApplicationComplete (premises evidence : Bool) : Bool := premises && evidence

/-- Paras 13.5, 14.4(7), 15.2(3)(b), 16.2(3)(b), 17.3, 18.9(3): every order
and warrant states the right of anyone affected to apply to vary or
discharge it (para 18.3 has no such requirement for an unexplained wealth
order). -/
def statesRightToChallenge : InvestigationOrder → Bool
  | .unexplainedWealth => false
  | _ => true

/-! ## Search and seizure warrants (para 14) -/

/-- Paras 14.2–14.3: the application for a search and seizure warrant. -/
structure WarrantApplication where
  /-- 14.2(1): the matters showing a requirement of s 352(6) of the Act (or
  article 13(4) of the 2013 Order) is met. -/
  requirementShown : Bool
  /-- 14.2(2): the premises and possible occupiers. -/
  premises : Bool
  /-- 14.2(3): the name and position of the person to execute it. -/
  executor : Bool
  /-- 14.3(1): a draft warrant. -/
  draftWarrant : Bool
  /-- 14.3(2): a draft undertaking by the executor to comply with para 14.8. -/
  draftUndertaking : Bool
  deriving DecidableEq, Repr

def WarrantApplication.complete (w : WarrantApplication) : Bool :=
  w.requirementShown && w.premises && w.executor && w.draftWarrant && w.draftUndertaking

/-- Para 14.4: the contents of a search and seizure warrant. -/
structure Warrant where
  /-- (1) the statutory power, and (unless the court orders otherwise) the
  nature of the investigation. -/
  power : Bool
  /-- (2) the premises. -/
  premises : Bool
  /-- (3) the name of the person authorised to execute it. -/
  executor : Bool
  /-- (4) the action authorised. -/
  actions : Bool
  /-- (5) the date of issue. -/
  issueDate : Bool
  /-- (6) the statement that it continues in force for one month beginning
  with the day of issue. -/
  durationStatement : Bool
  /-- (7) the right to apply to discharge or vary. -/
  rightToChallenge : Bool
  /-- 14.6: the r 40.2 features. -/
  form : Part40.FormOfOrder
  deriving DecidableEq, Repr

def Warrant.complies (w : Warrant) : Bool :=
  w.power && w.premises && w.executor && w.actions && w.issueDate && w.durationStatement
    && w.rightToChallenge && w.form.complies

/-- Para 14.6 with r 40.2(2)(b): an unsealed warrant never complies. -/
theorem unsealed_warrant (w : Warrant) (h : w.form.sealed = false) : w.complies = false := by
  simp [Warrant.complies, Part40.unsealed_never_complies w.form h]

/-- Para 14.4(6): the last day on which the warrant is in force, the end of
the period of one month beginning with the day of issue. -/
def warrantLastDay (issued : Date) : Date := issued.lastDayOfMonthsBeginning 1

/-- Para 14.8: on arrival at occupied premises the executor produces the
warrant, and as soon as possible personally serves a copy and an explanatory
notice on the occupier or person in charge. -/
def executionProper (occupied produced servedWithNotice : Bool) : Bool :=
  !occupied || (produced && servedWithNotice)

/-! ## Disclosure, customer information and account monitoring (paras 15–17) -/

/-- Para 15.2: a disclosure order. -/
structure DisclosureOrder where
  /-- (1) the nature of the investigation. -/
  nature : Bool
  /-- (2) the action authorised under s 357(4) (or article 16(3)). -/
  actions : Bool
  /-- (3)(a) the offences under s 359 (or article 18). -/
  offences : Bool
  /-- (3)(b) the right to apply to discharge or vary. -/
  rightToChallenge : Bool
  deriving DecidableEq, Repr

def DisclosureOrder.complies (d : DisclosureOrder) : Bool :=
  d.nature && d.actions && d.offences && d.rightToChallenge

/-- The offence provisions a customer information order must state.

[QA pdcivilrecovery-para16-2] Para 16.2(3)(a) names them as offences
"relating to disclosure orders", the words para 15.2(3)(a) uses for s 359.
The model records the section cited for customer information orders. -/
def customerInformationOffences : String := "s 366"

/-- Para 16.2: a customer information order. -/
structure CustomerInformationOrder where
  /-- (1) the institution or description of institutions. -/
  institutions : Bool
  /-- (2) the person concerned and identifying details. -/
  person : Bool
  /-- (3)(a) the offences under s 366 (or article 25). -/
  offences : Bool
  /-- (3)(b) the right to apply to discharge or vary. -/
  rightToChallenge : Bool
  deriving DecidableEq, Repr

def CustomerInformationOrder.complies (c : CustomerInformationOrder) : Bool :=
  c.institutions && c.person && c.offences && c.rightToChallenge

/-- Paras 15.3 and 16.3: when the officer gives a notice under the order, a
copy of the order is served at the same time. -/
def noticeWithOrder (noticeGiven orderServedSameTime : Bool) : Bool :=
  !noticeGiven || orderServedSameTime

/-- Para 17.2: an application for an account monitoring order. -/
structure AccountMonitoringApplication where
  /-- 17.1: the institution is named as respondent. -/
  institutionRespondent : Bool
  /-- 17.2(1): the matters in s 370(2)–(3) (or article 29(2)–(3)). -/
  statutoryMatters : Bool
  /-- 17.2(2)(a) the account holder. -/
  holder : Bool
  /-- (b) each account, with number and branch if known. -/
  accounts : Bool
  /-- (c) the information sought. -/
  information : Bool
  /-- (d) the period. -/
  period : Bool
  /-- (e) the manner and frequency of providing it. -/
  mannerAndFrequency : Bool
  deriving DecidableEq, Repr

def AccountMonitoringApplication.complete (a : AccountMonitoringApplication) : Bool :=
  a.institutionRespondent && a.statutoryMatters && a.holder && a.accounts && a.information
    && a.period && a.mannerAndFrequency

/-! ## Unexplained wealth orders (paras 18.1–18.3) -/

/-- Para 18.2(4)(c): the ground for suspicion stated. -/
inductive UWOGround
  /-- (i) the known sources of the respondent's lawfully obtained income
  (s 362B(3)(a)). -/
  | income
  /-- (ii) the unlawful conduct through which the property is suspected to
  have been obtained (s 362B(3)(b)). -/
  | unlawfulConduct
  deriving DecidableEq, Repr

/-- Para 18.2(3): the status of the respondent under s 362B(4). -/
inductive UWOStatus
  /-- (a) a politically exposed person. -/
  | pep
  /-- (b) reasonable grounds to suspect involvement in serious crime. -/
  | seriousCrime
  deriving DecidableEq, Repr

/-- Paras 18.1–18.2: the application notice for an unexplained wealth order. -/
structure UWOApplication where
  /-- 18.1(1): the person specified under s 362A(2)(b) is the respondent. -/
  respondentNamed : Bool
  /-- 18.1(2): the respondent is not an individual. -/
  respondentNotIndividual : Bool
  /-- 18.1(2): a responsible officer is also named.

  [QA pdcivilrecovery-para18-1-2] Para 18.1(2) cites "section 362(2A)";
  para 18.2(1) cites s 362A(2A) for the same matter. -/
  responsibleOfficerNamed : Bool
  /-- 18.2(1): the matters in s 362A(2) and, if applicable, (2A). -/
  statutoryMatters : Bool
  /-- 18.2(2): other information and documents sought (s 362A(3)(d), (5)). -/
  informationAndDocuments : Bool
  /-- 18.2(3): the s 362B(4) status. -/
  status : Option UWOStatus
  /-- 18.2(4)(a): the nature of the order sought (s 362A(4)). -/
  nature : Bool
  /-- 18.2(4)(b): the period for compliance (s 362A(6)). -/
  period : Bool
  /-- 18.2(4)(c): the ground stated. -/
  ground : Option UWOGround
  deriving DecidableEq, Repr

/-- Paras 18.1–18.2 are met. A responsible officer may, not must, be named. -/
def UWOApplication.complete (u : UWOApplication) : Bool :=
  u.respondentNamed && (u.respondentNotIndividual || !u.responsibleOfficerNamed)
    && u.statutoryMatters && u.informationAndDocuments && u.status.isSome
    && u.nature && u.period && u.ground.isSome

/-- Para 18.3: the unexplained wealth order. -/
structure UWO where
  personAndProperty : Bool
  /-- (2) the s 362A(3) matters, including other information. -/
  statement : Bool
  /-- (3) the s 362A(4) matters. -/
  form : Bool
  /-- (4) the period for compliance by the respondent or responsible officer. -/
  period : Bool
  /-- (5) the offences under s 362E. -/
  offences : Bool
  deriving DecidableEq, Repr

def UWO.complies (u : UWO) : Bool :=
  u.personAndProperty && u.statement && u.form && u.period && u.offences

/-! ## Interim freezing orders (paras 18.4–18.10A) -/

/-- Paras 18.4 and 18.7: the application for an interim freezing order. -/
structure IFOApplication where
  /-- 18.4(1): to a High Court judge. -/
  toHighCourtJudge : Bool
  /-- 18.4(2): in accordance with s 362J(4). -/
  s362J4 : Bool
  /-- 18.4(3): under Part 23. -/
  underPart23 : Bool
  /-- 18.7(1): the grounds. -/
  grounds : Bool
  /-- 18.7(2)(a): the respondent to the related unexplained wealth order. -/
  uwoRespondent : Bool
  /-- 18.7(2)(b): an estimate of value. -/
  value : Bool
  deriving DecidableEq, Repr

def IFOApplication.complete (a : IFOApplication) : Bool :=
  a.toHighCourtJudge && a.s362J4 && a.underPart23 && a.grounds && a.uwoRespondent && a.value

/-- Para 18.9: the interim freezing order. -/
structure IFO where
  /-- (1) the s 362J(3) matters. -/
  statutoryMatters : Bool
  /-- (2) the period of the prohibition. -/
  period : Bool
  /-- (3) the right to apply to discharge or vary. -/
  rightToChallenge : Bool
  deriving DecidableEq, Repr

def IFO.complies (o : IFO) : Bool := o.statutoryMatters && o.period && o.rightToChallenge

/-- Para 18.10: the matters to which the court has regard in setting the
period of an interim freezing order.

[QA pdcivilrecovery-para18-10] Para 18.10(2) says "enforcement agency"; the
field follows the Act's term, enforcement authority. -/
structure IFOPeriodFactors where
  /-- (1) the period for compliance with the unexplained wealth order
  (s 362A(6)). -/
  compliancePeriod : Bool
  /-- (2) the enforcement authority's determination period (s 362D(2)–(4)). -/
  determinationPeriod : Bool
  deriving DecidableEq, Repr

def IFOPeriodFactors.allConsidered (f : IFOPeriodFactors) : Bool :=
  f.compliancePeriod && f.determinationPeriod

/-- Para 18.10A: an application under s 362DA to extend the determination
period. -/
structure ExtensionApplication where
  /-- (a) to a High Court judge. -/
  toHighCourtJudge : Bool
  /-- (b) under Part 23. -/
  underPart23 : Bool
  /-- (c)(i) the work being done towards the s 362D(2) determination. -/
  work : Bool
  /-- (c)(ii) why more time is needed. -/
  whyMoreTime : Bool
  /-- (c)(iii) why an extension is reasonable in all the circumstances. -/
  whyReasonable : Bool
  deriving DecidableEq, Repr

def ExtensionApplication.complete (e : ExtensionApplication) : Bool :=
  e.toHighCourtJudge && e.underPart23 && e.work && e.whyMoreTime && e.whyReasonable

/-! ## Exclusions from interim freezing orders (paras 18.11–18.19) -/

/-- Para 18.11: the normal ceiling of an initial exclusion, in pence (£3,000). -/
def initialExclusionCap : Nat := 300000

/-- Paras 18.11–18.15: an application for an exclusion from an interim
freezing order.

[QA pdcivilrecovery-para18-14] The statement of assets of para 18.14 is made
in proceedings under Chapter 2 of Part 8 of the Act; para 18.14 limits its
use to "the civil recovery proceedings" (para 1.5(7): Part 5 proceedings). -/
structure IFOExclusion where
  /-- The exclusion is the initial one for the steps in para 18.11. -/
  initialSteps : Bool
  /-- 18.13: a statement of assets has been made, served and filed. -/
  statementOfAssets : Bool
  /-- 18.15: the person has property outside the order from which to meet
  the costs. -/
  otherProperty : Bool
  deriving DecidableEq, Repr

def IFOExclusion.mayMake (x : IFOExclusion) : Bool :=
  !x.otherProperty && (x.initialSteps || x.statementOfAssets)

theorem ifo_other_property_bars (x : IFOExclusion) (h : x.otherProperty = true) :
    x.mayMake = false := by
  simp [IFOExclusion.mayMake, h]

/-- Para 12.1C: the evidence for an exclusion from an interim freezing
order. -/
structure IFOExclusionEvidence where
  /-- (1) the stages of Chapter 2 of Part 8 proceedings. -/
  stages : Bool
  /-- (2) an estimate of costs incurred and to be incurred. -/
  estimate : Bool
  /-- (3) a statement of assets, unless filed before with no material change. -/
  statement : Bool
  /-- (4) a previous exclusion covers a stage in issue. -/
  previousExclusion : Bool
  /-- (4) why the costs will exceed it, and whether the terms are agreed. -/
  explainsExcessAndAgreement : Bool
  deriving DecidableEq, Repr

def IFOExclusionEvidence.complete (e : IFOExclusionEvidence) : Bool :=
  e.stages && e.estimate && e.statement && (!e.previousExclusion || e.explainsExcessAndAgreement)

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- A search and seizure warrant issued on Friday 15 January 2027 is in force
until the end of Sunday 14 February 2027; one issued on Sunday 31 January
2027 until the end of Sunday 28 February 2027. -/
example : warrantLastDay (ymd 2027 1 15) = ymd 2027 2 14 := by decide
example : warrantLastDay (ymd 2027 1 31) = ymd 2027 2 28 := by decide

/-- An application for permission to inspect the records, to be heard on
Monday 5 April 2027, must be served by Tuesday 30 March 2027. -/
example : permissionNoticeInTime ew (ymd 2027 4 5) (ymd 2027 3 30) := by decide
example : ¬ permissionNoticeInTime ew (ymd 2027 4 5) (ymd 2027 3 31) := by decide

end Investigations
end PDCivilRecovery
end CPR
