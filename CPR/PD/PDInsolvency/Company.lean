import CPR.Part02.Time

/-!
# Practice Direction – Insolvency Proceedings, Parts Two and Seven: company insolvency

Paras 8–10 (administrations, winding-up petitions, applications dealt with by
court officers) and para 22 (unfair prejudice petitions). Source, paragraph
table and source check: `CPR/PD/PDInsolvency/Main.lean`. This file
type-checks on its own.

"Rule" means a rule of the Insolvency (England and Wales) Rules 2016
("IR 2016"); "the Act" is the Insolvency Act 1986 (para 1.1(1)–(2)).

Business days: the practice direction does not define "business day". For
company insolvency s 251 of the Act defines it as any day other than a
Saturday, a Sunday, Christmas Day, Good Friday or a day which is a bank
holiday in any part of Great Britain, and IR 2016 r 1.2 applies that
definition to the Rules as they relate to Parts A1 to 7 of the Act. Each
definition below that counts business days takes the calendar as an
argument. `Calendar.englandWales`, used in the examples, has the England
and Wales bank holidays only; the example periods contain no day that is a
bank holiday in Scotland alone.
-/

namespace CPR
namespace PDInsolvency

open Date Calendar Part02

/-! ## Para 8: administrations -/

/-- Paras 8.1–8.2: how a notice of appointment of an administrator is filed.

[QA pdinsolvency-pd51o] Para 8.1 refers to para 2.1 of "Electronic Practice
Direction 51O" and para 8.2 to para 5.4 of "Electronic Practice Direction
510". The rules index lists PD 51O as omitted; PD 5C (CE-File) now governs
electronic filing, and its para 2.3 sends a qualifying floating charge
holder's notice filed while the court is closed to IR 2016 r 3.20. -/
inductive AppointmentRoute
  /-- Electronic filing while the court is open. -/
  | electronic
  /-- The out-of-hours procedure of IR 2016 rr 3.20–3.22. -/
  | outOfHoursRules
  deriving DecidableEq, Repr

/-- Para 8.1: a notice of appointment filed outside court opening hours goes
by IR 2016 rr 3.20–3.22, not by electronic filing. -/
def appointmentRoute (outsideOpeningHours : Bool) : AppointmentRoute :=
  if outsideOpeningHours then .outOfHoursRules else .electronic

/-- Para 8.3: an application to extend an administration that ends on
`ends`, made on `applied`, is made in time if made not less than one month
before the end.

Modelling choice: "not less than one month before the end" is read as
`applied` plus one calendar month (`Date.addMonths`, the corresponding-date
rule) falling on or before the end. -/
abbrev extensionInTime (ends applied : Date) : Prop :=
  (applied.addMonths 1).num ≤ ends.num

/-- Para 8.3: what follows from a late application. -/
structure LateExtension where
  /-- Special circumstances exist. -/
  specialCircumstances : Bool
  /-- The evidence explains why the application is made late. -/
  lateExplained : Bool
  deriving DecidableEq, Repr

/-- Para 8.3: a late application complies if its evidence explains the
lateness. -/
def LateExtension.complies (l : LateExtension) : Bool := l.lateExplained

/-- Para 8.3: the court considers disallowing part of the costs when the
application is made less than one month before the end. -/
def costsDisallowanceConsidered (inTime : Bool) : Bool := !inTime

/-! ## Paras 9.1–9.2: statutory demand and prior petitions -/

/-- Para 9.2: before presenting a winding-up petition the creditor must
search for a pending petition. A petitioner who presents a petition while
another is pending does so at risk as to costs, and should do so only in
exceptional circumstances. -/
structure PriorPetitionSearch where
  searchConducted : Bool
  priorPending : Bool
  exceptional : Bool
  deriving DecidableEq, Repr

/-- Para 9.2: the petitioner has met the duty to search and the restriction
on a second petition. -/
def PriorPetitionSearch.proper (s : PriorPetitionSearch) : Bool :=
  s.searchConducted && (!s.priorPending || s.exceptional)

/-- Para 9.2: a second petition is at risk as to costs. -/
def PriorPetitionSearch.atRiskAsToCosts (s : PriorPetitionSearch) : Bool := s.priorPending

/-! ## Para 9.3: payment of the fee and deposit -/

/-- Para 9.3: the payments on a winding-up petition. Under para 9.3.4 a
deposit paid by cheque is paid when the court receives the cheque, so
`depositPaid` is that day. -/
structure PetitionPayment where
  /-- The day the petition is filed. -/
  filed : Date
  /-- The day the court fee is paid. -/
  feePaid : Option Date
  /-- The day the official receiver's deposit is paid. -/
  depositPaid : Option Date
  /-- IR 2016 r 7.7(2)(b): the Secretary of State has given notice of
  suitable alternative arrangements for the deposit, not revoked. -/
  alternativeArrangements : Bool
  deriving DecidableEq, Repr

/-- The later of two days. -/
def laterOf (a b : Date) : Date := if a.num ≤ b.num then b else a

/-- Paras 9.3.1–9.3.2: the day on which the petition is treated as presented:
the day the fee and the deposit have both been paid, or the day the fee is
paid where r 7.7(2)(b) applies. -/
def PetitionPayment.presentedOn (p : PetitionPayment) : Option Date :=
  match p.feePaid with
  | none => none
  | some f =>
    if p.alternativeArrangements then some f
    else p.depositPaid.map (laterOf f)

/-- Para 9.3.1: without the deposit (and without r 7.7(2)(b) arrangements)
the petition is never presented. -/
theorem no_deposit_not_presented (p : PetitionPayment) (ha : p.alternativeArrangements = false)
    (hd : p.depositPaid = none) : p.presentedOn = none := by
  unfold PetitionPayment.presentedOn
  cases p.feePaid <;> simp [ha, hd]

/-- Para 9.3.2: the last day for paying the deposit on a petition filed
electronically: 7 calendar days after filing.

[QA pdinsolvency-pd51o] Para 9.3.2 states the rule "in accordance with
paragraph 5.3 of the Electronic Practice Direction 510". PD 51O is omitted,
and PD 5C, which replaced it, has no 7-day rule; its para 3.5(4) says the
deposit is paid in accordance with this practice direction. -/
def depositDeadline (filed : Date) : Date := filed + 7

/-- Para 9.3.2: the petition is accepted only if the deposit is paid within
the 7 days (or r 7.7(2)(b) applies). -/
def PetitionPayment.accepted (p : PetitionPayment) : Bool :=
  p.alternativeArrangements ||
    match p.depositPaid with
    | some d => decide (d.num ≤ (depositDeadline p.filed).num)
    | none => false

/-- Para 9.3.2 restated with the r 2.8 count: 7 days are more than 5, so
every day counts, and paying "within 7 days after filing" is paying on or
before the 7th day after filing. -/
theorem deposit_within_seven (cal : Calendar) (filed paid : Date) (h : filed.num ≤ paid.num) :
    withinDaysAfter cal 7 filed paid ↔ paid.num ≤ (depositDeadline filed).num := by
  rw [withinDaysAfter_long cal (by decide)]
  simp [depositDeadline, Date.add_num]
  omega

/-! ## Paras 9.4–9.7: contents of the petition -/

/-- Para 9.5: details of the debt where the petitioner relies on failure to
pay it, whether or not they were in a statutory demand. -/
structure DebtDetails where
  amount : Bool
  nature : Bool
  /-- The date or dates on or between which the debt was incurred. -/
  dates : Bool
  deriving DecidableEq, Repr

def DebtDetails.complete (d : DebtDetails) : Bool := d.amount && d.nature && d.dates

/-- Para 9.4: a creditor's petition against a company contains the r 7.5
information, unless the nature or place of incorporation of the company
prevents it, in which case as much similar information as is available. -/
def petitionInformationProper (cannotBeStated r7_5Information asMuchAsAvailable : Bool) : Bool :=
  if cannotBeStated then asMuchAsAvailable else r7_5Information

/-- The number of business days strictly between `a` and `b`. -/
def businessDaysBetween (cal : Calendar) (a b : Date) : Nat :=
  ((List.range (b.num - a.num - 1)).filter (fun i => cal.isBusinessDay (a + (i + 1)))).length

/-- Business days strictly between two days are the days that count towards
a period of 5 days or less under r 2.8(4). -/
theorem businessDaysBetween_eq_clearDays (cal : Calendar) (a b : Date) :
    businessDaysBetween cal a b = clearDays cal 5 a b := by
  unfold businessDaysBetween clearDays counts
  simp [excludedFromShortPeriod_iff]

/-- Para 9.6: the statement of truth verifying the petition (IR 2016
r 7.6) is made on `made`, and the petition is issued on `issued`. It is in
time if made no more than ten business days before issue.

Modelling choice: the ten business days are clear days (r 2.8(3), applied
by IR 2016 Sch 5 para 1): no more than ten business days lie strictly
between the two days. -/
abbrev statementInTime (cal : Calendar) (made issued : Date) : Prop :=
  made.num ≤ issued.num ∧ businessDaysBetween cal made issued ≤ 10

/-- Para 9.7: a petition against a company that has been struck off. -/
structure StruckOffPetition where
  /-- The petition states that the company has been struck off. -/
  statesStruckOff : Bool
  /-- The relief sought includes restoration to the register. -/
  seeksRestoration : Bool
  /-- The petitioner is a Minister of the Crown or a government
  department. -/
  crownPetitioner : Bool
  /-- Evidence of service on the Government Legal Department or the
  Solicitor for the Affairs of the Duchy of Lancaster or the Solicitor to the
  Duchy of Cornwall is filed, exhibiting the bona vacantia waiver letter. -/
  bonaVacantiaEvidence : Bool
  deriving DecidableEq, Repr

/-- Para 9.7 (and para 9.9.3 for a striking off found after the order). -/
def StruckOffPetition.complies (p : StruckOffPetition) : Bool :=
  p.statesStruckOff && p.seeksRestoration && (p.crownPetitioner || p.bonaVacantiaEvidence)

/-- A Minister's petition needs no bona vacantia evidence. -/
theorem crown_no_waiver_letter :
    StruckOffPetition.complies ⟨true, true, true, false⟩ = true := rfl

/-! ## Para 9.8: notice of the petition -/

/-- Para 9.8.1: failure to comply with r 7.10 (unless waived) may lead to
summary dismissal on the return date. -/
def mayDismissSummarily (r7_10Complied waived : Bool) : Bool := !r7_10Complied && !waived

/-- Para 9.8.2: copies of every gazetted notice (or a description of it)
must be lodged not later than five business days before the hearing. The
five days are clear days (r 2.8(3)); being five or fewer, only business days
count (r 2.8(4)), which is what "business days" says. -/
abbrev noticeCopiesInTime (cal : Calendar) (hearing lodged : Date) : Prop :=
  atLeastDaysBefore cal 5 hearing lodged

/-- Para 9.8.2: the last day for lodging the copies. -/
def noticeCopiesLastDay (cal : Calendar) (hearing : Date) : Option Date :=
  lastDayBefore cal 5 hearing

/-- Para 9.8.3: the grounds on which the court usually dispenses with notice
of dismissal under r 7.23(1). -/
structure DismissalDispensation where
  /-- (a) presentation of the petition was not gazetted. -/
  notGazetted : Bool
  /-- (b) the company is subject to a supervening insolvency process. -/
  supervening : Bool
  /-- (c) the company consents. -/
  companyConsents : Bool
  deriving DecidableEq, Repr

def DismissalDispensation.usual (d : DismissalDispensation) : Bool :=
  d.notGazetted || d.supervening || d.companyConsents

/-! ## Para 9.9: errors in petitions -/

/-- Para 9.9.1: who deals with an application to amend an error found after
a winding-up order. -/
inductive ErrorDecider
  /-- The member of court staff in charge of the winding-up list (RCJ). -/
  | listStaff
  /-- A District Judge Sitting in a District Registry, or a District Judge. -/
  | districtJudge
  /-- An ICC Judge in the RCJ, on referral. -/
  | iccJudge
  /-- A High Court Judge, on referral by a District Judge. -/
  | highCourtJudge
  deriving DecidableEq, Repr

/-- Paras 9.9.1–9.9.2: who decides an application to correct the company's
name. In the RCJ the list staff refer it to an ICC Judge if there is any
doubt; a District Judge may refer it to a High Court Judge. -/
def nameErrorDecider (inRCJ doubt districtJudgeRefers : Bool) : ErrorDecider :=
  if inRCJ then (if doubt then .iccJudge else .listStaff)
  else if districtJudgeRefers then .highCourtJudge else .districtJudge

/-- Court staff never decide a doubtful name correction. -/
theorem doubtful_to_icc (r : Bool) : nameErrorDecider true true r = .iccJudge := rfl

/-! ## Para 9.10: rescission of a winding-up order -/

/-- Para 9.10.3: who applies to rescind. -/
inductive RescissionApplicant
  | creditor
  | contributory
  /-- The company jointly with a creditor or with a contributory. -/
  | companyJointly
  /-- The company on its own. -/
  | companyAlone
  | other
  deriving DecidableEq, Repr

/-- Para 9.10.3: the application is entertained only from a creditor, a
contributory, or the company jointly with one of them. -/
def RescissionApplicant.entertained : RescissionApplicant → Bool
  | .creditor | .contributory | .companyJointly => true
  | _ => false

theorem company_alone_not_entertained : RescissionApplicant.companyAlone.entertained = false := rfl

/-- Para 9.10.2 (IR 2016 r 12.59(3)): an application to rescind is in time if
made within five business days after the day of the order. The days are
clear days and, being five, only business days count. Rule 12.59(3) is a
rule relating to Parts A1 to 7 of the Act, so "business day" has the s 251
meaning and `cal` should treat a bank holiday in any part of Great Britain
as a non-business day. -/
abbrev rescissionInTime (cal : Calendar) (order applied : Date) : Prop :=
  withinDaysAfter cal 5 order applied

/-- Para 9.10.2: the last day for applying. -/
def rescissionLastDay (cal : Calendar) (order : Date) : Option Date :=
  lastDayWithin cal 5 order

/-- Para 9.10: an application to rescind. -/
structure RescissionApplication where
  applicant : RescissionApplicant
  /-- 9.10.1: made by application. -/
  byApplication : Bool
  /-- 9.10.2: in time under r 12.59(3). -/
  inTime : Bool
  /-- 9.10.2: if late, it includes an application to extend time under
  IR 2016 Sch 5 (para 3 applies CPR r 3.1(2)(a)). -/
  extensionSought : Bool
  /-- 9.10.2: notice to the petitioning creditor, any supporting or opposing
  creditor, any incumbent insolvency practitioner and the official
  receiver. -/
  noticeToAll : Bool
  /-- 9.10.3: a witness statement with details of assets and liabilities. -/
  assetsAndLiabilities : Bool
  /-- 9.10.3: where late, reasons for the failure to apply in time. -/
  reasonsForDelay : Bool
  deriving DecidableEq, Repr

/-- Para 9.10: the application is properly made. -/
def RescissionApplication.proper (a : RescissionApplication) : Bool :=
  a.applicant.entertained && a.byApplication && a.noticeToAll && a.assetsAndLiabilities
    && (a.inTime || (a.extensionSought && a.reasonsForDelay))

/-- Para 9.10.4: who normally pays the costs of an unsuccessful application:
the creditor or contributory making or joining in it, so that the costs do
not fall on the general body of creditors through the company. On a joint
application the payer is whichever of a creditor or a contributory joined
with the company, so both are listed; the company is never the payer. -/
def unsuccessfulCostsPayers : RescissionApplicant → List RescissionApplicant
  | .creditor => [.creditor]
  | .contributory => [.contributory]
  | .companyJointly => [.creditor, .contributory]
  | _ => []

/-- Para 9.10.4: the company is never among those normally ordered to pay. -/
theorem company_never_pays (a : RescissionApplicant) :
    RescissionApplicant.companyJointly ∉ unsuccessfulCostsPayers a ∧
      RescissionApplicant.companyAlone ∉ unsuccessfulCostsPayers a := by
  cases a <;> simp [unsuccessfulCostsPayers]

/-! ## Para 9.11: validation orders (s 127) -/

/-- Para 9.11.2: the persons to be given notice of an application for a
validation order, save in exceptional circumstances. -/
structure ValidationNotice where
  /-- (a) the petitioning creditor. -/
  petitioner : Bool
  /-- (b) anyone entitled to a copy of the petition under r 7.9. -/
  r7_9Persons : Bool
  /-- (c) any creditor who gave notice of intention to appear (r 7.14). -/
  r7_14Creditors : Bool
  /-- (d) any creditor substituted as petitioner (r 7.17). -/
  r7_17Creditors : Bool
  deriving DecidableEq, Repr

def ValidationNotice.complete (n : ValidationNotice) : Bool :=
  n.petitioner && n.r7_9Persons && n.r7_14Creditors && n.r7_17Creditors

/-- Para 9.11.4: the minimum evidence on a company's application for a
validation order "in the majority of cases". -/
structure CompanyValidationEvidence where
  /-- (1) when and to whom notice was given under para 9.11.2. -/
  noticeGiven : Bool
  /-- (2) the registered office. -/
  registeredOffice : Bool
  /-- (3) the company's capital. -/
  capital : Bool
  /-- (4) brief circumstances leading to the petition. -/
  circumstances : Bool
  /-- (5) how the company learned of the petition. -/
  howAware : Bool
  /-- (6) whether the debt is admitted or disputed, and why. -/
  debtPosition : Bool
  /-- (7) full details of the financial position, with documents. -/
  financialPosition : Bool
  /-- (8) a cash flow forecast and profit and loss projection. -/
  forecast : Bool
  /-- (9) details of the dispositions or payments. -/
  dispositions : Bool
  /-- (10) why they must be made before the hearing. -/
  reasons : Bool
  /-- (11) any other relevant information. -/
  otherInformation : Bool
  /-- (12) consents obtained from the para 9.11.2 persons. -/
  consents : Bool
  /-- (13) bank account details and balance. -/
  bankAccount : Bool
  deriving DecidableEq, Repr

def CompanyValidationEvidence.complete (e : CompanyValidationEvidence) : Bool :=
  e.noticeGiven && e.registeredOffice && e.capital && e.circumstances && e.howAware
    && e.debtPosition && e.financialPosition && e.forecast && e.dispositions && e.reasons
    && e.otherInformation && e.consents && e.bankAccount

/-- Para 9.11.7: the court must be satisfied by credible evidence that the
company is solvent and able to pay its debts as they fall due, or that the
transaction will benefit or not prejudice the unsecured creditors as a
class. -/
def validationTestMet (solventAndPaying beneficialOrNotPrejudicial : Bool) : Bool :=
  solventAndPaying || beneficialOrNotPrejudicial

/-- Paras 9.11.5–9.11.8: when the court may grant a validation order. Where
the evidence is incomplete, para 9.11.5 allows limited relief for a short
period for urgent payments essential to trading, if the evidence shows the
creditors are unlikely to be prejudiced. -/
structure ValidationApplication where
  notice : ValidationNotice
  exceptional : Bool
  evidence : CompanyValidationEvidence
  /-- 9.11.5: urgent payments essential to continued trading. -/
  urgentEssential : Bool
  /-- 9.11.5: evidence that creditors are unlikely to be prejudiced. -/
  noPrejudiceEvidence : Bool
  /-- 9.11.6: a disposition of property is involved. -/
  disposesOfProperty : Bool
  /-- 9.11.6: an independent valuation is exhibited. -/
  valuationExhibited : Bool
  /-- 9.11.7: the test. -/
  solventAndPaying : Bool
  beneficialOrNotPrejudicial : Bool
  /-- 9.11.8: a draft order is attached. -/
  draftOrder : Bool
  deriving DecidableEq, Repr

/-- Paras 9.11.2–9.11.8: whether full relief may be considered. -/
def ValidationApplication.fullReliefAvailable (a : ValidationApplication) : Bool :=
  (a.notice.complete || a.exceptional) && a.evidence.complete
    && (!a.disposesOfProperty || a.valuationExhibited)
    && validationTestMet a.solventAndPaying a.beneficialOrNotPrejudicial && a.draftOrder

/-- Para 9.11.5: whether limited short-term relief may be considered. -/
def ValidationApplication.limitedReliefAvailable (a : ValidationApplication) : Bool :=
  a.urgentEssential && a.noPrejudiceEvidence

/-- A disposal of property without an independent valuation never gets full
relief. -/
theorem property_needs_valuation (a : ValidationApplication) (hp : a.disposesOfProperty = true)
    (hv : a.valuationExhibited = false) : a.fullReliefAvailable = false := by
  simp [ValidationApplication.fullReliefAvailable, hp, hv]

/-! ## Para 10: applications dealt with by court officers -/

/-- Para 10.1: the applications an officer in the Royal Courts of Justice is
authorised to deal with under IR 2016 r 12.2(2). -/
inductive OfficerMatter
  /-- (1) to extend or abridge time in connection with winding up. -/
  | extendOrAbridgeTime
  /-- (2) permission to withdraw a winding-up petition (r 7.13). -/
  | withdrawPetition
  /-- (3) the official receiver's application for a public examination
  (s 133(1)(c)). The field says whether a penal notice is endorsed or an
  unless order is made.

  [QA pdinsolvency-para10-1] The application is made under s 133(1) of the
  Act; s 133(1)(c) covers only persons who are neither officers nor
  office-holders of the company, so the reference leaves out examinations of
  officers (s 133(1)(a)) and former office-holders (s 133(1)(b)). -/
  | publicExamination (penalNoticeOrUnlessOrder : Bool)
  /-- (4) the official receiver's application to transfer to a specified
  hearing centre (r 12.30). -/
  | transferToHearingCentre
  /-- (5) to list a directions hearing of 30 minutes or less where both
  parties are represented. -/
  | directionsHearing (minutes : Nat) (bothRepresented : Bool)
  /-- (6) a first extension of time to serve a bankruptcy petition. -/
  | firstExtensionToServe
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Para 10.1: an officer may deal with the application. -/
def OfficerMatter.officerMayDeal : OfficerMatter → Bool
  | .extendOrAbridgeTime | .withdrawPetition | .transferToHearingCentre
  | .firstExtensionToServe => true
  | .publicExamination p => !p
  | .directionsHearing m r => decide (m ≤ 30) && r
  | .other => false

/-- A 45-minute directions hearing goes to a judge. -/
theorem long_directions_to_judge : (OfficerMatter.directionsHearing 45 true).officerMayDeal = false :=
  rfl

/-- Para 10.2: outside the Royal Courts of Justice the para 10.1 applications
are made to a judge: in a district registry to a District Judge Sitting in
a District Registry, and in the County Court to a District Judge. -/
def officerDealsOutsideRCJ : Bool := false

/-- Para 10.3: the official receiver "must comply with rule 12.32 and give
any incumbent office-holder 14 days' written notice" of a transfer
application. IR 2016 r 12.32(1)–(2) requires the application to be
accompanied by the official receiver's report, which states either that the
petitioner (or the debtor in debt relief order proceedings) consents or that
that person has had at least 14 days' notice. The notice to an incumbent
office-holder is a requirement of the practice direction alone.

Modelling choice: 14 clear days (r 2.8(3)) before the day the application
is made. Being more than 5, every day counts. -/
abbrev transferNoticeInTime (cal : Calendar) (applicationDay noticeDay : Date) : Prop :=
  atLeastDaysBefore cal 14 applicationDay noticeDay

theorem transferNoticeInTime_iff (cal : Calendar) (a n : Date) :
    transferNoticeInTime cal a n ↔ n.num + 15 ≤ a.num :=
  atLeastDaysBefore_long cal (by decide) a n

/-! ## Para 22: unfair prejudice petitions -/

/-- Paras 22.2–22.3: the petitioner's stance on a validation order under
s 127.

[QA pdinsolvency-para22-2] Paras 22.2–22.6 refer to a validation order "in
the standard form". Neither this practice direction nor any other practice
direction on justice.gov.uk sets out or identifies that form. -/
inductive ValidationStance
  /-- Consents to an order in the standard form. -/
  | consentsStandard
  /-- Objects to the standard form but consents to a modified form. -/
  | consentsModified
  /-- Objects. -/
  | objects
  deriving DecidableEq, Repr

/-- Para 22: a contributory's petition (under s 994 Companies Act 2006, or
for winding up).

[QA pdinsolvency-slips] Para 22.1 refers to "s.994 of the 2006 Act", a term
para 1.1 does not define; para 22.5 reads "consents to validation order". -/
structure ContributoryPetition where
  /-- The petition asks for a winding-up order. -/
  asksWindingUp : Bool
  /-- 22.1: winding up is the preferred remedy, or may be the only one. -/
  windingUpPreferredOrOnly : Bool
  /-- 22.2: the stance stated in the petition, if any. -/
  stance : Option ValidationStance
  /-- 22.2–22.3: the written evidence gives short reasons for an objection
  or modification. -/
  reasonsGiven : Bool
  /-- 22.3: the petition sets out the modified form consented to. -/
  modifiedFormSetOut : Bool
  deriving DecidableEq, Repr

/-- Paras 22.1–22.3: the petition complies. -/
def ContributoryPetition.complies (p : ContributoryPetition) : Bool :=
  !p.asksWindingUp ||
    (p.windingUpPreferredOrOnly &&
      match p.stance with
      | none => false
      | some .consentsStandard => true
      | some .consentsModified => p.modifiedFormSetOut && p.reasonsGiven
      | some .objects => p.reasonsGiven)

/-- Para 22.2: a petition asking for winding up that states no stance on a
validation order never complies. -/
theorem silent_petition_fails (p : ContributoryPetition) (hw : p.asksWindingUp = true)
    (hs : p.stance = none) : p.complies = false := by
  simp [ContributoryPetition.complies, hw, hs]

/-- Para 22.5: where the petition consents (in the standard or a modified
form), the court makes the order at the first hearing without further
enquiry, unless it has ordered otherwise in the meantime (for example on an
application under para 22.4). -/
def orderAtFirstHearing (p : ContributoryPetition) (contraryOrder : Bool) : Bool :=
  match p.stance with
  | some .consentsStandard | some .consentsModified => !contraryOrder
  | _ => false

/-- Para 22.6: the company may apply for an order (without notice if urgent)
where the petition "objects to a validation order in the standard form". A
petitioner who consents only to a modified form also objects to the standard
form (para 22.3), so both stances are within the paragraph. -/
def companyMayApply (p : ContributoryPetition) : Bool :=
  p.stance == some .objects || p.stance == some .consentsModified

/-- Para 22.6 does not apply where the petitioner consents to the standard
form. -/
theorem consent_standard_no_company_application (p : ContributoryPetition)
    (h : p.stance = some .consentsStandard) : companyMayApply p = false := by
  simp [companyMayApply, h]

/-- Para 22.4: a petitioner who consented and changes their mind before the
first hearing must notify the respondents, and may apply on notice. -/
def changeOfMindDuty (consented changedMind beforeFirstHearing : Bool) : Bool :=
  consented && changedMind && beforeFirstHearing

/-! ## Dated examples -/

namespace CompanyExamples

local notation "ew" => Calendar.englandWales
local notation "ymd" => Date.ofYMD

/-- Para 9.3.2: a petition filed on Friday 17 December 2027 must have its
deposit paid by Friday 24 December 2027. -/
example : depositDeadline (ymd 2027 12 17) = ymd 2027 12 24 := by decide
example : PetitionPayment.accepted ⟨ymd 2027 12 17, some (ymd 2027 12 17), some (ymd 2027 12 24), false⟩
    = true := by decide
example : PetitionPayment.accepted ⟨ymd 2027 12 17, some (ymd 2027 12 17), some (ymd 2027 12 29), false⟩
    = false := by decide

/-- Para 9.3.2: the petition is presented on the day the deposit is paid. -/
example : PetitionPayment.presentedOn ⟨ymd 2027 12 17, some (ymd 2027 12 17), some (ymd 2027 12 21), false⟩
    = some (ymd 2027 12 21) := by decide

/-- Para 8.3: an administration ending on 30 June 2027 is extended in time by
an application on 30 May 2027, but not on 1 June 2027. -/
example : extensionInTime (ymd 2027 6 30) (ymd 2027 5 30) := by decide
example : ¬ extensionInTime (ymd 2027 6 30) (ymd 2027 6 1) := by decide

/-- Para 9.6: for a petition issued on Tuesday 4 January 2028, the Christmas
bank holidays (27 and 28 December 2027) and the New Year bank holiday
(3 January 2028) do not count among the ten clear business days before
issue, so a statement of truth made on Wednesday 15 December 2027 is in time
and one made on Tuesday 14 December 2027 is not. -/
example : statementInTime ew (ymd 2027 12 15) (ymd 2028 1 4) := by decide
example : ¬ statementInTime ew (ymd 2027 12 14) (ymd 2028 1 4) := by decide

/-- Para 9.8.2: for a hearing on Wednesday 12 January 2028 the five clear
business days are 5, 6, 7, 10 and 11 January (3 January is a bank holiday),
so copies of the notice must be lodged by Tuesday 4 January 2028. -/
example : noticeCopiesLastDay ew (ymd 2028 1 12) = some (ymd 2028 1 4) := by decide

/-- Para 9.10.2: a winding-up order made on Wednesday 22 December 2027 may be
the subject of a rescission application until Friday 31 December 2027,
because 25 to 28 December are not business days. -/
example : rescissionLastDay ew (ymd 2027 12 22) = some (ymd 2027 12 31) := by decide
example : rescissionInTime ew (ymd 2027 12 22) (ymd 2027 12 31) := by decide
example : ¬ rescissionInTime ew (ymd 2027 12 22) (ymd 2028 1 4) := by decide

end CompanyExamples

end PDInsolvency
end CPR
