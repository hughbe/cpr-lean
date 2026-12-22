import CPR.Part02.Time

/-!
# Practice Direction – Insolvency Proceedings, Part Three: personal insolvency

Paras 11–16 (statutory demands, bankruptcy petitions, applications dealt with
by court officers, orders without attendance, bankruptcy restrictions
undertakings, persons at risk of violence). Source, paragraph table and
source check: `CPR/PD/PDInsolvency/Main.lean`. This file type-checks on its
own.

"Rule" means a rule of the Insolvency (England and Wales) Rules 2016
("IR 2016"); "the Act" is the Insolvency Act 1986.

Business days: for the Rules as they relate to Parts 7A to 10 of the Act
(insolvency of individuals), IR 2016 r 1.2 defines "business day" as any day
other than a Saturday, a Sunday, Christmas Day, Good Friday or a day which
is a bank holiday in England and Wales. `Calendar.englandWales` is that
calendar.
-/

namespace CPR
namespace PDInsolvency

open Date Calendar Part02

/-! ## Paras 11.1–11.3: statutory demands -/

/-- Para 11.2 (r 10.2): the creditor must do all that is reasonable to bring
the demand to the debtor's attention and serve it personally if
practicable. -/
def demandServiceProper (personalPracticable servedPersonally allReasonableSteps : Bool) : Bool :=
  allReasonableSteps && (!personalPracticable || servedPersonally)

/-- Para 11.3: service of a statutory demand out of the jurisdiction in a
convention country may follow CPR rr 6.42 and 6.43, and must do so where the
assistance of a British Consul is wanted. -/
def mustUseConventionProcedure (conventionCountry consulAssistanceWanted : Bool) : Bool :=
  conventionCountry && consulAssistanceWanted

/-! ## Para 11.4: setting aside a statutory demand -/

/-- Para 11.4.1 (r 10.4(2), r 10.1(10)(a)): the number of days for applying
to set aside. For service within the jurisdiction it is 18. For service out
of the jurisdiction it is the number of days in the table accompanying the
practice direction supplementing CPR Part 6 Section IV, plus 4. The
argument is the table's figure. -/
def setAsideDays (outOfJurisdictionTableDays : Option Nat) : Nat :=
  match outOfJurisdictionTableDays with
  | none => 18
  | some t => t + 4

/-- Para 11.4.1: an application filed on `filed` after service on `served`
is in time. IR 2016 Sch 5 para 1 applies CPR r 2.8 except r 2.8(4), so the
days are clear days and every day counts: the last day is the `n`th day
after service. -/
abbrev setAsideInTime (served filed : Date) (oj : Option Nat) : Prop :=
  served.num ≤ filed.num ∧ filed.num ≤ served.num + setAsideDays oj

/-- For service within the jurisdiction the test is the CPR "within 18 days
after" test of r 2.8. -/
theorem setAsideInTime_within (cal : Calendar) (served filed : Date) :
    setAsideInTime served filed none ↔ withinDaysAfter cal 18 served filed := by
  rw [withinDaysAfter_long cal (by decide)]
  rfl

/-- Para 11.4.2: a late application must include an application to extend
time, and the witness statement must give evidence for the extension and
state that, to the debtor's knowledge and belief, no bankruptcy petition has
been presented. -/
structure LateSetAside where
  extensionApplied : Bool
  extensionEvidence : Bool
  noPetitionStatement : Bool
  deriving DecidableEq, Repr

def LateSetAside.complies (l : LateSetAside) : Bool :=
  l.extensionApplied && l.extensionEvidence && l.noPetitionStatement

/-- Para 11.4.3(2): where copies are not lodged with the application, they
must be lodged on the next business day after the court's order fixing a
venue, or the application is deemed dismissed. -/
def copiesDeadline (cal : Calendar) (order : Date) : Option Date :=
  cal.nextBusinessDayAfter order

/-- Para 11.4.3: the application is deemed dismissed where copies were
needed and were not lodged by the deadline. -/
def deemedDismissed (cal : Calendar) (order : Date) (copiesNeeded : Bool)
    (lodged : Option Date) : Bool :=
  copiesNeeded &&
    match copiesDeadline cal order, lodged with
    | some dl, some l => decide (dl.num < l.num)
    | _, none => true
    | none, some _ => false

/-- Para 11.4.4: the bases of a debt on which the court does not at this
stage inquire into validity. -/
inductive DebtBasis
  | judgment
  | order
  | liabilityOrder
  | costsCertificate
  | taxAssessment
  | tribunalDecision
  | other
  deriving DecidableEq, Repr

/-- Para 11.4.4: the court inquires into the validity of the debt only where
it is not based on a judgment, order, liability order, costs certificate,
tax assessment or tribunal decision. -/
def DebtBasis.validityInquired : DebtBasis → Bool
  | .other => true
  | _ => false

/-! ## Para 12.2: content of bankruptcy petitions -/

/-- Para 12.2.2: where the petition is based solely on a statutory demand,
only the debt claimed in the demand may be included. -/
def debtMayBeIncluded (basedSolelyOnDemand debtInDemand : Bool) : Bool :=
  !basedSolelyOnDemand || debtInDemand

/-- Para 12.2.1(1): a creditor's petition need not be dated, signed or
witnessed, but must be verified under r 10.10. -/
def creditorsPetitionFormProper (verified : Bool) : Bool := verified

/-! ## Para 12.3: searches -/

/-- Para 12.3.1: the search for pending petitions is made "within 7 days
ending today", the day of the certificate. The 7 days include that day. -/
abbrev searchInTime (search certified : Date) : Prop :=
  search.num ≤ certified.num ∧ certified.num < search.num + 7

/-! ## Para 12.4: the deposit -/

/-- Para 12.4.1: the deposit on a bankruptcy petition filed electronically is
due within 7 calendar days after filing.

[QA pdinsolvency-pd51o] Para 12.4.1 states the rule "in accordance with
paragraph 5.3 of the Electronic Practice Direction 51O", which is omitted. -/
def bankruptcyDepositDeadline (filed : Date) : Date := filed + 7

/-- Para 12.4.1: the petition is treated as presented on the day the deposit
is paid (with the fee), and is not accepted if the deposit is paid after
the 7 days. -/
def bankruptcyPresentedOn (filed feePaid depositPaid : Date) : Option Date :=
  if depositPaid.num ≤ (bankruptcyDepositDeadline filed).num then
    some (if feePaid.num ≤ depositPaid.num then depositPaid else feePaid)
  else none

/-! ## Para 12.5: certificates of continuing debt and notice of adjournment -/

/-- The last business day before `d`. -/
def lastBusinessDayBefore (cal : Calendar) (d : Date) : Option Date :=
  findBefore cal.isBusinessDay d 0 defaultFuel

/-- Para 12.5.1: the enquiries of the petitioning creditor were made "within
the last business day prior to the hearing": on that business day or later,
up to the hearing. -/
abbrev enquiriesInTime (cal : Calendar) (hearing made : Date) : Prop :=
  ∃ d, lastBusinessDayBefore cal hearing = some d ∧ d.num ≤ made.num ∧ made.num ≤ hearing.num

/-- Para 12.5.3: a creditor must be sent notice of the adjournment if they
gave notice under r 10.19 and either were absent when the adjournment was
ordered or were present but the date was not fixed at that hearing. -/
def creditorNotified (gaveNotice present dateFixedAtHearing : Bool) : Bool :=
  gaveNotice && (!present || !dateFixedAtHearing)

/-- A creditor present when the adjourned date was fixed need not be sent
notice. -/
theorem present_fixed_no_notice : creditorNotified true true true = false := rfl

/-- Para 12.5.3: the evidence of notice of adjournment states when, how and
where it was sent.

[QA pdinsolvency-para12-5-4] Para 12.5.4 calls this evidence "this
certificate" and repeats the two sentences of para 12.5.2. -/
structure AdjournmentEvidence where
  date : Bool
  manner : Bool
  address : Bool
  deriving DecidableEq, Repr

def AdjournmentEvidence.complete (e : AdjournmentEvidence) : Bool :=
  e.date && e.manner && e.address

/-! ## Para 12.6: extension of the hearing date -/

/-- Para 12.6.1(1): an application under r 10.22 submitted on `submitted`
for a hearing on `hearing` is not late. If it is submitted less than two
clear working days before the hearing, the costs of the application are not
allowed under r 10.22. The period is two days, so only business days count
(r 2.8(4)). -/
abbrev extensionNotLate (cal : Calendar) (hearing submitted : Date) : Prop :=
  atLeastDaysBefore cal 2 hearing submitted

/-- Para 12.6.1(2): the court's options where the petition is unserved, no
extension has been granted and no one attends. -/
inductive NonAttendanceOutcome
  | dismissed
  /-- Re-listed about 21 days later; the field is the new date. -/
  | relisted (newDate : Date)
  deriving DecidableEq, Repr

/-- Para 12.6.1(2): the outcomes open to the court. -/
def nonAttendanceOptionsOpen (served extensionGranted anyoneAttends : Bool) : Bool :=
  !served && !extensionGranted && !anyoneAttends

/-! ## Para 12.7: service of a petition other than personally -/

/-- Para 12.7.1: the steps that will usually justify an order for service of
a bankruptcy petition otherwise than personally. Sub-paragraph (2)(b), on
what the letter says when the steps are used to serve a statutory demand
(para 11.2), is not a field, because the structure is for a petition.

[QA pdinsolvency-para12-7-1] Sub-paragraph (2)(b) repeats "the appointment
letter should state that" after its opening words. -/
structure ServiceSteps where
  /-- (1) a personal call at every known residence and place of business. -/
  callsAtAllAddresses : Bool
  /-- (2) a letter after the failed call, appointing a further call, sent to
  or left at all known addresses. -/
  appointmentLetter : Bool
  /-- (2) at least two business days' notice of the appointment. -/
  twoBusinessDaysNotice : Bool
  /-- (2)(a) the letter invites the debtor to propose another time and
  place. -/
  invitesAlternative : Bool
  /-- (2)(c) the letter says that an application will be made for
  substituted service if the appointment is not kept. -/
  warnsOfApplication : Bool
  /-- (3) enquiries at the appointment about residence and receipt of
  letters. -/
  enquiriesMade : Bool
  /-- (4) whether the debtor has a solicitor. -/
  debtorHasSolicitor : Bool
  /-- (4) an attempt to arrange personal service through the solicitor. -/
  solicitorApproached : Bool
  deriving DecidableEq, Repr

/-- Para 12.7.1: the steps will usually suffice. -/
def ServiceSteps.suffice (s : ServiceSteps) : Bool :=
  s.callsAtAllAddresses && s.appointmentLetter && s.twoBusinessDaysNotice
    && s.invitesAlternative && s.warnsOfApplication && s.enquiriesMade
    && (!s.debtorHasSolicitor || s.solicitorApproached)

/-- Para 12.7.1(2): the appointment letter delivered on `delivered` for an
appointment on `appointment` gives at least two business days' notice. -/
abbrev appointmentNoticeInTime (cal : Calendar) (appointment delivered : Date) : Prop :=
  atLeastDaysBefore cal 2 appointment delivered

/-- Para 12.7.1(4): a solicitor may accept service of a statutory demand for
their client, but not of a bankruptcy petition. -/
def solicitorMayAcceptService (isPetition : Bool) : Bool := !isPetition

/-! ## Para 12.8: validation orders (s 284) -/

/-- Para 12.8.2: the persons to be given notice, save in exceptional
circumstances. -/
structure BankruptcyValidationNotice where
  /-- (a) the petitioning creditor(s) or other petitioner. -/
  petitioner : Bool
  /-- (b) creditors who gave notice of intention to appear (r 10.19). -/
  r10_19Creditors : Bool
  /-- (c) any creditor substituted as petitioner (r 10.27). -/
  r10_27Creditors : Bool
  /-- (d) any creditor with carriage of the petition (r 10.29). -/
  r10_29Creditors : Bool
  deriving DecidableEq, Repr

def BankruptcyValidationNotice.complete (n : BankruptcyValidationNotice) : Bool :=
  n.petitioner && n.r10_19Creditors && n.r10_27Creditors && n.r10_29Creditors

/-- Para 12.8.4: minimum evidence where the debtor is trading. -/
structure TradingEvidence where
  /-- (1) notice given under para 12.8.2. -/
  noticeGiven : Bool
  /-- (2) circumstances leading to the petition. -/
  circumstances : Bool
  /-- (3) how the debtor learned of the petition. -/
  howAware : Bool
  /-- (4) whether the debt is admitted or disputed. -/
  debtPosition : Bool
  /-- (5) full details of the financial position. -/
  financialPosition : Bool
  /-- (6) cash flow forecast and profit and loss projection. -/
  forecast : Bool
  /-- (7) the dispositions or payments. -/
  dispositions : Bool
  /-- (8) why they are needed. -/
  reasons : Bool
  /-- (9) other relevant information. -/
  otherInformation : Bool
  /-- (10) consents obtained. -/
  consents : Bool
  /-- (11) bank account details and balance. -/
  bankAccount : Bool
  deriving DecidableEq, Repr

def TradingEvidence.complete (e : TradingEvidence) : Bool :=
  e.noticeGiven && e.circumstances && e.howAware && e.debtPosition && e.financialPosition
    && e.forecast && e.dispositions && e.reasons && e.otherInformation && e.consents
    && e.bankAccount

/-- Para 12.8.6: evidence that generally suffices where the debtor is not
trading and the application concerns only a sale, mortgage or re-mortgage of
the debtor's home. -/
structure HomeEvidence where
  /-- (1) notice given. -/
  noticeGiven : Bool
  /-- (2) whether the debt is admitted or disputed. -/
  debtPosition : Bool
  /-- (3) the property, with its title number. -/
  property : Bool
  /-- (4) value and proposed price, or the mortgage terms. -/
  valueOrTerms : Bool
  /-- (5) existing mortgages or charges and redemption figures. -/
  existingCharges : Bool
  /-- (6) costs of sale. -/
  costsOfSale : Bool
  /-- (7) who holds the net proceeds pending the final hearing. -/
  proceedsHeld : Bool
  /-- (8) other relevant information. -/
  otherInformation : Bool
  /-- (9) consents obtained. -/
  consents : Bool
  deriving DecidableEq, Repr

def HomeEvidence.complete (e : HomeEvidence) : Bool :=
  e.noticeGiven && e.debtPosition && e.property && e.valueOrTerms && e.existingCharges
    && e.costsOfSale && e.proceedsHeld && e.otherInformation && e.consents

/-- Paras 12.8.4 and 12.8.6: the evidence on a debtor's application. -/
inductive DebtorEvidence
  | trading (e : TradingEvidence)
  /-- Not trading, and the application concerns only the home. -/
  | homeOnly (e : HomeEvidence)
  deriving DecidableEq, Repr

def DebtorEvidence.sufficient : DebtorEvidence → Bool
  | .trading e => e.complete
  | .homeOnly e => e.complete

/-- Paras 12.8.7–12.8.8: the court must be satisfied that any disposal is at
a proper value (with an independent valuation exhibited) and that the debtor
is solvent or the transaction benefits or does not prejudice the unsecured
creditors as a class. -/
def bankruptcyValidationTestMet (disposesOfProperty valuationExhibited solvent
    beneficialOrNotPrejudicial : Bool) : Bool :=
  (!disposesOfProperty || valuationExhibited) && (solvent || beneficialOrNotPrejudicial)

/-! ## Para 13: applications dealt with by court officers -/

/-- Para 13.1: the applications an officer in the Royal Courts of Justice is
authorised to deal with under r 12.2(2). -/
inductive PersonalOfficerMatter
  /-- (1) a petitioning creditor's application to extend the time for
  hearing the petition (r 10.22). -/
  | extendHearing
  /-- (2)(a) the official receiver's application to transfer to a specified
  hearing centre (r 12.30). -/
  | transfer
  /-- (2)(b) the official receiver's application to amend the title of the
  proceedings (r 10.165). -/
  | amendTitle
  | other
  deriving DecidableEq, Repr

def PersonalOfficerMatter.officerMayDeal : PersonalOfficerMatter → Bool
  | .other => false
  | _ => true

/-- Para 13.2: outside the Royal Courts of Justice the para 13.1 applications
are made to a judge: in a district registry to a District Judge Sitting in
a District Registry, and in the County Court to a District Judge. -/
def personalOfficerDealsOutsideRCJ : Bool := false

/-- Para 13.3: on a transfer application the official receiver "must comply
with rule 12.32, and give any incumbent office-holder 14 days' written
notice" (clear days, every day counting). The notice to the office-holder
is the practice direction's requirement; r 12.32(2) concerns consent of, or
14 days' notice to, the petitioner or the debtor in debt relief order
proceedings. -/
abbrev personalTransferNoticeInTime (cal : Calendar) (applicationDay noticeDay : Date) : Prop :=
  atLeastDaysBefore cal 14 applicationDay noticeDay

/-! ## Para 14: orders without attendance -/

/-- Para 14.1: the conditions common to orders under Part VIII of the Act
without attendance. -/
def ivaOrdersWithoutAttendanceAvailable (bankruptcyOrder pendingPetitionKnown : Bool) : Bool :=
  !bankruptcyOrder && !pendingPetitionKnown

/-- Para 14.1(1): the 14-day interim order adjourns the application for 14
days. -/
def interimAdjournedTo (order : Date) : Date := order + 14

/-- Para 14.1(2): the proposed decision date is not less than 14 days from
the filing of the nominee's report (r 8.15) nor more than 28 days from its
consideration by the court (r 8.18).

Modelling choice: "not less than 14 days from" filing means 14 clear days
after filing; "not more than 28 days from" consideration means on or before
the 28th day after it. Both periods exceed 5 days, so every day counts. -/
abbrev decisionDateProper (cal : Calendar) (filed considered decision : Date) : Prop :=
  atLeastDaysAfter cal 14 filed decision ∧ withinDaysAfter cal 28 considered decision

theorem decisionDateProper_iff (cal : Calendar) (filed considered decision : Date) :
    decisionDateProper cal filed considered decision ↔
      filed.num + 15 ≤ decision.num ∧ considered.num ≤ decision.num ∧
        decision.num ≤ considered.num + 28 := by
  rw [decisionDateProper, atLeastDaysAfter_long cal (by decide),
    withinDaysAfter_long cal (by decide)]

/-- Para 14.1(2): the standard order extends the interim order to seven
weeks after the proposed decision date. -/
def standardOrderExtendsTo (decision : Date) : Date := decision + 7 * 7

/-- Para 14.1(2): the adjournment is to a date "about three weeks" after
the decision date; this is the nominal date, 21 days after. -/
def standardOrderAdjournedTo (decision : Date) : Date := decision + 21

/-- The interim order always outlasts the adjourned hearing by four weeks. -/
theorem interim_outlasts_adjournment (decision : Date) :
    (standardOrderExtendsTo decision).num = (standardOrderAdjournedTo decision).num + 28 := by
  simp [standardOrderExtendsTo, standardOrderAdjournedTo, Date.add_num]

/-- Para 14.1: the four orders the court will normally make without
attendance. -/
inductive IVAOrder
  /-- (1) a 14-day interim order. -/
  | interim
  /-- (2) a standard order on considering the nominee's report. -/
  | standard
  /-- (3) a concertina order combining (1) and (2). -/
  | concertina
  /-- (4) a final order on the report of the creditors' consideration. -/
  | final
  deriving DecidableEq, Repr

/-- Para 14.1: the facts on which the orders without attendance depend. -/
structure IVAFacts where
  /-- (1) the papers are in order. -/
  papersInOrder : Bool
  /-- (1) the nominee's signed consent waives notice or consents to an
  interim order without attendance. -/
  nomineeWaiver : Bool
  /-- (2) the nominee's report has been delivered and complies with
  s 256(1). -/
  reportCompliant : Bool
  /-- (2) the proposed decision date is within para 14.1(2). -/
  decisionDateProper : Bool
  /-- (3) the application for an interim order came with the nominee's
  report. -/
  reportWithApplication : Bool
  /-- (4) the creditors' report has been filed and complies with r 8.24. -/
  creditorsReportCompliant : Bool
  deriving DecidableEq, Repr

/-- Para 14.1(1)–(4): the order may be made without attendance. -/
def IVAFacts.allows (f : IVAFacts) : IVAOrder → Bool
  | .interim => f.papersInOrder && f.nomineeWaiver
  | .standard => f.reportCompliant && f.decisionDateProper
  | .concertina =>
      f.reportWithApplication && f.papersInOrder && f.nomineeWaiver && f.reportCompliant
        && f.decisionDateProper
  | .final => f.creditorsReportCompliant

/-- Para 14.1(3): a concertina order is available only where both the
interim order and the standard order would be. -/
theorem concertina_needs_both (f : IVAFacts) (h : f.allows .concertina = true) :
    f.allows .interim = true ∧ f.allows .standard = true := by
  simp [IVAFacts.allows] at h ⊢
  simp_all

/-- Para 14.3(1)(a): on dismissing an application to set aside a statutory
demand by consent, permission to present a petition is given from the
seventh day after the order, unless the parties agree another date (r 10.5(8)
allows the order to name a date). -/
def petitionPermittedFrom (order : Date) (agreed : Option Date) : Date :=
  agreed.getD (order + 7)

/-- Para 14.4: a consent order under para 14.3(3)(a) or (b) may include an
adjournment. Where a date is requested, the court fixes the first available
date on or after it; `available` says which days the court has free.

[QA pdinsolvency-slips] Para 14.4 refers to "sub-paragraphs 3(a) or (b)
above", meaning para 14.3(3)(a) or (b). -/
def consentAdjournmentDate (requested : Date) (available : Date → Bool) : Option Date :=
  findAfter available requested.pred 0 defaultFuel

/-- Para 14.6: applications for consent orders without attendance are lodged
at least two clear working days before the hearing. -/
abbrev consentLodgedInTime (cal : Calendar) (hearing lodged : Date) : Prop :=
  atLeastDaysBefore cal 2 hearing lodged

/-- Para 14.3(2): a consent order on a petition without attendance is
available only if there are no supporting or opposing creditors and the
petitioner has signed a statement confirming that no notices have been
received. Withdrawal is by consent only if the petition has not been
served. -/
def petitionConsentOrderAvailable (noOtherCreditors statementSigned : Bool) : Bool :=
  noOtherCreditors && statementSigned

/-! ## Para 15: bankruptcy restrictions undertakings -/

/-- Para 15.1 and IR 2016 r 11.11: who acts on a bankruptcy restrictions
undertaking. -/
inductive BRUActor
  | secretaryOfState
  | officialReceiver
  deriving DecidableEq, Repr

/-- What was done after a bankrupt gave a bankruptcy restrictions
undertaking.

[QA pdinsolvency-para15-1] Para 15.1 places the duty to file a copy in
court and send a copy to the bankrupt on "the Secretary of State or official
receiver". IR 2016 r 11.11 places both duties on the Secretary of State,
requires a copy to be delivered to the official receiver too, and, for a
debtor's bankruptcy application, requires the copy to go on the bankruptcy
file rather than to the court. -/
structure BRUFiling where
  actor : BRUActor
  /-- A copy was filed in court (or put on the bankruptcy file). -/
  filed : Bool
  /-- A copy was sent to the bankrupt. -/
  sentToBankrupt : Bool
  /-- A copy was sent to the official receiver. -/
  sentToOfficialReceiver : Bool
  /-- The Secretary of State notified the court at once, so that any hearing
  date can be vacated. -/
  courtNotified : Bool
  deriving DecidableEq, Repr

/-- Para 15.1 as written. -/
def BRUFiling.pdComplies (f : BRUFiling) : Bool :=
  f.filed && f.sentToBankrupt && f.courtNotified

/-- IR 2016 r 11.11. -/
def BRUFiling.ruleComplies (f : BRUFiling) : Bool :=
  f.actor == .secretaryOfState && f.filed && f.sentToBankrupt && f.sentToOfficialReceiver

/-- Para 15.1 and r 11.11 give different results: filing by the official
receiver meets para 15.1 but not r 11.11. -/
theorem para15_1_wider_than_r11_11 :
    BRUFiling.pdComplies ⟨.officialReceiver, true, true, true, true⟩ = true ∧
      BRUFiling.ruleComplies ⟨.officialReceiver, true, true, true, true⟩ = false :=
  ⟨rfl, rfl⟩

/-! ## Para 16: persons at risk of violence -/

/-- Para 16.1: the rules under which an application to limit disclosure of a
current address may be made (or "otherwise"). -/
def violenceRules : List String := ["8.6", "20.2", "20.3", "20.4", "20.5", "20.6"]

/-- Para 16.1: the witness statement accompanying the application. -/
structure ViolenceStatement where
  /-- (1) the grounds for expecting violence if the current address (r 20.1)
  is disclosed. -/
  grounds : Bool
  /-- (2) whether the application concerns the debtor's own address. -/
  debtorsAddress : Bool
  /-- (2) the debtor's proposals for information that may safely be given to
  potential creditors. -/
  safeInformationProposals : Bool
  /-- (3) the terms of the order sought, and (unless impracticable) a draft. -/
  termsAndDraft : Bool
  /-- (4) whether the debtor applies with a nominee or supervisor appointed or
  a bankruptcy order made. -/
  officeHolderInPlace : Bool
  /-- (4) evidence of the office-holder's consent, or a statement whether
  consent has been refused. -/
  consentOrRefusalStated : Bool
  deriving DecidableEq, Repr

def ViolenceStatement.complete (s : ViolenceStatement) : Bool :=
  s.grounds && (!s.debtorsAddress || s.safeInformationProposals) && s.termsAndDraft
    && (!s.officeHolderInPlace || s.consentOrRefusalStated)

/-- Para 16.3: the application is considered without a hearing at first, but
the court may list it if (1) not persuaded by the written evidence, (2) the
consent of a respondent is not attached, or (3) another reason makes listing
appropriate. -/
def mayListViolenceApplication (notPersuaded consentMissing otherReason : Bool) : Bool :=
  notPersuaded || consentMissing || otherReason

/-! ## Dated examples -/

namespace PersonalExamples

local notation "ew" => Calendar.englandWales
local notation "ymd" => Date.ofYMD

/-- Para 11.4.1: a statutory demand served on Monday 6 December 2027 may be
the subject of an application to set aside filed up to Friday 24 December
2027. -/
example : setAsideInTime (ymd 2027 12 6) (ymd 2027 12 24) none := by decide
example : ¬ setAsideInTime (ymd 2027 12 6) (ymd 2027 12 29) none := by decide

/-- Para 11.4.1 with r 10.1(10)(a): for a demand served out of the
jurisdiction where the table gives 31 days, the period is 35 days. -/
example : setAsideDays (some 31) = 35 := rfl

/-- Para 11.4.3(2): copies for an order made on Friday 24 December 2027 are
due on Wednesday 29 December 2027, the next business day. -/
example : copiesDeadline ew (ymd 2027 12 24) = some (ymd 2027 12 29) := by decide
example : deemedDismissed ew (ymd 2027 12 24) true (some (ymd 2027 12 30)) = true := by decide

/-- Para 12.3.1: a certificate dated Friday 10 December 2027 covers a search
made on Saturday 4 December 2027 but not one made on Friday 3 December. -/
example : searchInTime (ymd 2027 12 4) (ymd 2027 12 10) := by decide
example : ¬ searchInTime (ymd 2027 12 3) (ymd 2027 12 10) := by decide

/-- Para 12.5.1: for a hearing on Tuesday 4 January 2028 the last business
day before it is Friday 31 December 2027 (3 January 2028 is a bank
holiday). -/
example : lastBusinessDayBefore ew (ymd 2028 1 4) = some (ymd 2027 12 31) := by decide
example : enquiriesInTime ew (ymd 2028 1 4) (ymd 2027 12 31) := by decide
example : ¬ enquiriesInTime ew (ymd 2028 1 4) (ymd 2027 12 30) := by decide

/-- Para 12.6.1(1): the practice direction's own examples. For a Thursday
hearing (13 January 2028) an application on the Monday is in time and one on
the Tuesday is late; for a Monday hearing (17 January 2028) an application
on the Wednesday is in time and one on the Thursday is late. -/
example : extensionNotLate ew (ymd 2028 1 13) (ymd 2028 1 10) := by decide
example : ¬ extensionNotLate ew (ymd 2028 1 13) (ymd 2028 1 11) := by decide
example : extensionNotLate ew (ymd 2028 1 17) (ymd 2028 1 12) := by decide
example : ¬ extensionNotLate ew (ymd 2028 1 17) (ymd 2028 1 13) := by decide

/-- Para 12.6.1(1) across Easter: for a hearing on Wednesday 31 March 2027,
Good Friday (26 March) and Easter Monday (29 March) do not count, so the two
clear working days are Thursday 25 and Tuesday 30 March and the application
must be in by Wednesday 24 March. -/
example : extensionNotLate ew (ymd 2027 3 31) (ymd 2027 3 24) := by decide
example : ¬ extensionNotLate ew (ymd 2027 3 31) (ymd 2027 3 25) := by decide

/-- Para 14.1(2): a nominee's report filed on Tuesday 4 May 2027 and
considered on Tuesday 11 May 2027 allows a decision date from Wednesday
19 May to Tuesday 8 June 2027. A decision date of 8 June extends the interim
order to Tuesday 27 July 2027. -/
example : decisionDateProper ew (ymd 2027 5 4) (ymd 2027 5 11) (ymd 2027 5 19) := by decide
example : ¬ decisionDateProper ew (ymd 2027 5 4) (ymd 2027 5 11) (ymd 2027 5 18) := by decide
example : decisionDateProper ew (ymd 2027 5 4) (ymd 2027 5 11) (ymd 2027 6 8) := by decide
example : ¬ decisionDateProper ew (ymd 2027 5 4) (ymd 2027 5 11) (ymd 2027 6 9) := by decide
example : standardOrderExtendsTo (ymd 2027 6 8) = ymd 2027 7 27 := by decide
example : (ymd 2027 5 4).weekday = .tuesday ∧ (ymd 2027 7 27).weekday = .tuesday := by decide

/-- Para 14.3(1)(a): permission given by an order of Friday 24 December 2027
runs from Friday 31 December 2027. -/
example : petitionPermittedFrom (ymd 2027 12 24) none = ymd 2027 12 31 := by decide

end PersonalExamples

end PDInsolvency
end CPR
