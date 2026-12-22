import CPR.Part52.Appeal

/-!
# Practice Direction 52D: appeals to the High Court and the County Court (paras 18–32)

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part52/practice-direction-52d-statutory-appeals-and-appeals-subject-to-special-provision>,
page "Updated: Saturday, 6 April 2024", as served on 18 December 2026. The
paragraph-status table for the whole practice direction is in
`CPR/PD/PD52D/Main.lean`. This file type-checks on its own and shares no
definitions with it (names are kept distinct so the files can be imported
together).

## Source check

The enactments named are read from legislation.gov.uk as at 18 December
2026. Points in the text:

* [QA pd52d-para19-1] Para 19.1(1)(g) and (k) list appeals under s 12
  Nurses, Midwives and Health Visitors Act 1997 and s 10 Pharmacy Act 1954.
  legislation.gov.uk shows both Acts as repealed (the 1997 Act in 2001–2002,
  by the Nursing and Midwifery Order 2001, and the 1954 Act on 30 March 2007
  by S.I. 2007/289). In the table in para 19.1(4) the respondent for the
  Architects Act 1997 is "The Architects' Registration Council of the United
  Kingdom"; s 1 of that Act names the body the Architects Registration
  Board. The respondent for art 38 Health Professions Order 2001 is "The
  Health Professions Council", renamed the Health and Care Professions
  Council with effect from 1 August 2012 (art 3, as amended by the Health
  and Social Care Act 2012). The table also prints the first cell twice
  ("Architects Act 1997, s. 22 Architects Act 1997, s. 22 The Architects’
  Registration Council …"). Para 19.1(1)(i) lists "section 23 of the
  Opticians Act 1989"; Part 3 of that Act, which contained s 23, was omitted
  by S.I. 2005/848, art 17(1), and appeals to the High Court are given by
  s 23G. The respondent for ss 82(3) and 83(2) of the Medicines Act 1968 is
  "The Pharmaceutical Society of Great Britain"; s 82(4) of that Act names
  the General Pharmaceutical Council as the body that may appear as
  respondent (`RegistrationEnactment`, `three_bodies_renamed`).
* [QA pd52d-para22-1] Para 22.1(1)(c), the heading of para 22 and para
  5.1(3) refer to the Industrial and Provident Societies Act 1965, which
  legislation.gov.uk shows as repealed (it was replaced by the Co-operative
  and Community Benefit Societies Act 2014). Para 22.1(1)(b) reads "the
  Friendly Societies Act 1992 and;" with the "and" before the semicolon
  (`SocietiesEnactment`).
* [QA pd52d-para24-1] Para 24.1 and para 5.1(5) provide for appeals to the
  High Court from "the adjudicator" under s 111 Land Registration Act 2002.
  Since 1 July 2013 s 111 has provided for appeals from the First-tier
  Tribunal to the Upper Tribunal; the office of adjudicator no longer exists
  (`AdjudicatorAppeal`).
* [QA pd52d-para25-1] Para 25.1(1) begins "his paragraph applies", with the
  "T" missing.
* [QA pd52d-para27-1] Para 27.1(1) names "the European Communities
  (Recognition of Professional Qualifications) Regulations 2015".
  legislation.gov.uk gives the title of S.I. 2015/2059 as "The European Union
  (Recognition of Professional Qualifications) Regulations 2015" and shows
  them as revoked. It also shows the European Communities (Lawyer's
  Practice) Regulations 2000 (S.I. 2000/1119) as revoked on 31 December 2020
  by S.I. 2020/1342, reg 3(b), with savings (`SolicitorsAppealSource`).
* [QA pd52d-para31-1] Paras 31.1 and 31.3 apply to appeals under art 5 of
  the National Assembly for Wales (Representation of the People) Order 2007.
  That Order was revoked on 18 July 2025 by the Senedd Cymru (Representation
  of the People) Order 2025 (S.I. 2025/864, art 1(2), Sch 12 para 1)
  (`RegistrationAppealSource`).

The periods here are all of 7 days or more, so every day counts (r 2.8).
-/

namespace CPR
namespace PD52D

open Date Part02 Calendar

/-! ## Para 18.1: Agricultural Land Tribunal -/

/-- Para 18.1(2): service of an application notice for an order under s 6
Agriculture (Miscellaneous Provisions) Act 1954, or an appellant's notice on
a question of law, where the tribunal proceedings arose under s 11
Agricultural Holdings Act 1986. -/
structure ALTService where
  /-- The proceedings arose under s 11 Agricultural Holdings Act 1986. -/
  section11 : Bool
  /-- Served on the authority with power to enforce the statutory
  requirement. -/
  onAuthority : Bool
  onOtherParties : Bool
  onSecretary : Bool
  deriving DecidableEq, Repr

def ALTService.complies (s : ALTService) : Bool :=
  !s.section11 || (s.onAuthority && s.onOtherParties && s.onSecretary)

/-- Para 18.1(3): the authority served may attend and make representations. -/
def authorityMayAttend (s : ALTService) : Bool := s.section11 && s.onAuthority

/-! ## Para 19.1: architects and health care professionals -/

/-- Para 19.1(1): the enactments, with whether legislation.gov.uk shows the
provision as having effect on 18 December 2026.

[QA pd52d-para19-1] Items (g) and (k) name repealed Acts, and item (i)
names a section that has been omitted. -/
inductive RegistrationEnactment
  | architects1997s22
  | chiropractors1994s31
  | dentists1984s29or44
  | healthProfessionsOrder2001art38
  | medical1983s40
  | medicines1968s82or83
  | nursesMidwivesHealthVisitors1997s12
  | nursingMidwiferyOrder2001art38
  | opticians1989s23
  | osteopaths1993s31
  | pharmacy1954s10
  | pharmacyOrder2010art58
  deriving DecidableEq, Repr

/-- Whether legislation.gov.uk shows the Act as repealed (items (g) and (k))
or the section as omitted (item (i): s 23 of the Opticians Act 1989, whose
appeals are given by s 23G). -/
def RegistrationEnactment.repealed : RegistrationEnactment → Bool
  | .nursesMidwivesHealthVisitors1997s12 => true
  | .pharmacy1954s10 => true
  | .opticians1989s23 => true
  | _ => false

/-- Para 19.1(4): the respondent named in the table, as printed. -/
def RegistrationEnactment.respondentAsPrinted : RegistrationEnactment → String
  | .architects1997s22 => "The Architects’ Registration Council of the United Kingdom"
  | .chiropractors1994s31 => "The General Chiropractic Council"
  | .dentists1984s29or44 => "The General Dental Council"
  | .healthProfessionsOrder2001art38 => "The Health Professions Council"
  | .medical1983s40 => "The General Medical Council"
  | .medicines1968s82or83 => "The Pharmaceutical Society of Great Britain"
  | .nursesMidwivesHealthVisitors1997s12 => "The Nursing and Midwifery Council"
  | .nursingMidwiferyOrder2001art38 => "The Nursing and Midwifery Council"
  | .opticians1989s23 => "The General Optical Council"
  | .osteopaths1993s31 => "The General Osteopathic Council"
  | .pharmacy1954s10 => "The Royal Pharmaceutical Society of Great Britain"
  | .pharmacyOrder2010art58 => "The General Pharmaceutical Council"

/-- The name the enactment itself now gives the body, where it differs from
the table. -/
def RegistrationEnactment.currentName : RegistrationEnactment → Option String
  | .architects1997s22 => some "The Architects Registration Board"
  | .healthProfessionsOrder2001art38 => some "The Health and Care Professions Council"
  | .medicines1968s82or83 => some "The General Pharmaceutical Council"
  | _ => none

/-- The table names three bodies by names their enactments do not use. -/
theorem three_bodies_renamed :
    [RegistrationEnactment.architects1997s22, .healthProfessionsOrder2001art38,
      .medicines1968s82or83].all (fun e => e.currentName.isSome) = true := rfl

/-- Para 19.1(2)–(3): an appeal under para 19.1. -/
structure RegistrationAppeal where
  decision : Date
  filed : Date
  /-- (2) supported by written evidence. -/
  writtenEvidence : Bool
  deriving DecidableEq, Repr

/-- Para 19.1(3): within 28 days after the decision, with written evidence. -/
abbrev RegistrationAppeal.complies (cal : Calendar) (a : RegistrationAppeal) : Prop :=
  withinDaysAfter cal 28 a.decision a.filed ∧ a.writtenEvidence = true

/-- Para 19.1(2): every such appeal is a re-hearing, which is the case
r 52.21(1)(a) allows a practice direction to make. -/
def registrationAppealIsRehearing : Bool := true

/-! ## Para 22.1: societies -/

/-- Para 22.1(1).

[QA pd52d-para22-1] The 1965 Act has been repealed. -/
inductive SocietiesEnactment
  | friendlySocieties1974
  | friendlySocieties1992
  | industrialProvidentSocieties1965
  deriving DecidableEq, Repr

/-- Para 22.1(2): the court's powers at any stage. -/
inductive SocietiesPower
  | directService
  /-- (b) notice by advertisement of the appeal, its nature and the hearing
  time. -/
  | advertise
  /-- (c) directions to let interested persons appear. -/
  | otherDirections
  deriving DecidableEq, Repr

/-! ## Para 23.1: inheritance tax and stamp duty reserve tax -/

/-- Para 23.1: an appeal under s 222(3) Inheritance Tax Act 1984 or reg 8(3)
Stamp Duty Reserve Tax Regulations 1986. -/
structure TaxAppeal where
  /-- The date the appellant gave notice of appeal to HMRC, or, where HMRC
  consented or the tribunal permitted a late notice, the date of that
  consent or permission. -/
  clockStart : Date
  /-- (2)(a)–(b) the dates of the determination and notice of appeal stated. -/
  datesStated : Bool
  /-- (2)(c) agreement to appeal to the High Court stated, or permission
  sought. -/
  agreementOrPermissionSought : Bool
  /-- (3)(a)–(b) 2 copies of each notice filed. -/
  copiesFiled : Nat
  /-- Permission to appeal is sought. -/
  permissionSought : Bool
  /-- (3)(c) evidence that the matters are substantially confined to law. -/
  lawOnlyEvidence : Bool
  filed : Date
  servedOnHMRC : Date
  deriving DecidableEq, Repr

/-- Para 23.1(2)–(4): contents, documents, and filing and service within 30
days. -/
abbrev TaxAppeal.complies (cal : Calendar) (a : TaxAppeal) : Prop :=
  a.datesStated = true ∧ a.agreementOrPermissionSought = true ∧ 2 ≤ a.copiesFiled
    ∧ (a.permissionSought = true → a.lawOnlyEvidence = true)
    ∧ withinDaysAfter cal 30 a.clockStart a.filed
    ∧ withinDaysAfter cal 30 a.clockStart a.servedOnHMRC

/-- Para 23.1(5): the hearing date is not less than 40 days from filing. -/
abbrev taxHearingDateOk (cal : Calendar) (filed hearing : Date) : Prop :=
  atLeastDaysAfter cal 40 filed hearing

/-- The earliest hearing date under para 23.1(5) is the 41st day after
filing. -/
theorem tax_hearing_iff (cal : Calendar) (filed hearing : Date) :
    taxHearingDateOk cal filed hearing ↔ filed.num + 41 ≤ hearing.num :=
  atLeastDaysAfter_long cal (by decide) filed hearing

/-- Para 23.1(6)(b): HMRC's evidence within 30 days after service of the
appellant's evidence. -/
abbrev hmrcEvidenceInTime (cal : Calendar) (served filedByHMRC : Date) : Prop :=
  withinDaysAfter cal 30 served filedByHMRC

/-! ## Para 24.1: the adjudicator under the Land Registration Act 2002 -/

/-- Para 24.1(2)–(4): the appellant's service duties, each within 14 days of
receipt.

[QA pd52d-para24-1] The adjudicator was abolished on 1 July 2013, and s 111
now sends appeals from the First-tier Tribunal to the Upper Tribunal. -/
structure AdjudicatorAppeal where
  /-- (2) permission decision received and served on the adjudicator. -/
  permissionReceived : Date
  permissionServed : Date
  /-- (3) any stay order received and served on the adjudicator and the
  Chief Land Registrar. -/
  stay : Option (Date × Date)
  /-- (4) the decision on the appeal received and served. -/
  decision : Option (Date × Date)
  deriving DecidableEq, Repr

abbrev AdjudicatorAppeal.complies (cal : Calendar) (a : AdjudicatorAppeal) : Prop :=
  withinDaysAfter cal 14 a.permissionReceived a.permissionServed
    ∧ (∀ p, a.stay = some p → withinDaysAfter cal 14 p.1 p.2)
    ∧ (∀ p, a.decision = some p → withinDaysAfter cal 14 p.1 p.2)

/-! ## Paras 25–27: Merchant Shipping, planning, solicitors and barristers -/

/-- Para 25.1(1): the proceedings treated as appeals under the Merchant
Shipping Act 1995.

[QA pd52d-para25-1] Para 25.1(1) begins "his paragraph applies". -/
inductive ShippingProceeding
  | appeal
  | rehearing
  /-- An application under s 61. -/
  | section61Application
  deriving DecidableEq, Repr

/-- Para 25.1(1): each of them is treated as an appeal. -/
def treatedAsAppeal (_p : ShippingProceeding) : Bool := true

/-- Para 26.1: in an appeal to the Planning Court under s 289 Town and Country
Planning Act 1990 or s 65 Planning (Listed Buildings and Conservation Areas)
Act 1990, Practice Direction 54D is followed. -/
def planningPracticeDirection : String := "54D"

/-- Para 27.1(1): the sources of appeals from the Law Society or the
Solicitors Disciplinary Tribunal.

[QA pd52d-para27-1] The 2015 Regulations are titled "European Union" on
legislation.gov.uk and are shown as revoked. The 2000 Regulations are also
shown as revoked. -/
inductive SolicitorsAppealSource
  | solicitorsAct1974
  | administrationOfJustice1985
  | courtsAndLegalServices1990
  | lawyersPracticeRegs2000
  | professionalQualificationsRegs2015
  deriving DecidableEq, Repr

/-- Paras 27.1–27.1A: the appeal body, for service. -/
inductive DisciplinaryBody
  | lawSociety
  | solicitorsDisciplinaryTribunal
  | barStandardsBoard
  /-- A Disciplinary Tribunal of the Council of the Inns of Court. -/
  | barDisciplinaryTribunal
  deriving DecidableEq, Repr

/-- Paras 27.1(3) and 27.1A(3): who, besides the parties below, is served
with the appellant's notice (unless the court orders otherwise). -/
def extraServee : DisciplinaryBody → Option String
  | .lawSociety | .solicitorsDisciplinaryTribunal => some "the Law Society"
  | .barDisciplinaryTribunal => some "the Council of the Inns of Court"
  | .barStandardsBoard => none

/-- Paras 27.1(2) and 27.1A(2): the notice is filed in the Administrative
Court in every case. -/
def filedInAdministrativeCourt (_b : DisciplinaryBody) : Bool := true

/-! ## Para 27A: Welsh statutory appeals -/

/-- Para 27A.1(2): the enactments. -/
inductive WelshEnactment
  | localGovernment2000s79
  | educationWales2014s32
  /-- Sections 59, 97, 101 or 105 of the Welsh Language (Wales) Measure 2011. -/
  | welshLanguageMeasure2011
  deriving DecidableEq, Repr

/-- The timeline of a Welsh statutory appeal. -/
structure WelshAppeal where
  decision : Date
  /-- 27A.3(3)(a): the period in days set by the enactment, if any. -/
  statutoryPeriod : Option Nat
  filed : Date
  /-- 27A.3(5)(a): service on the decision-maker and the respondent. -/
  served : Date
  /-- 27A.3(5)(b): certificate of service filed. -/
  certificateFiled : Bool
  deriving DecidableEq, Repr

/-- Para 27A.3(3): the period for filing: the statutory one, or 28 days. -/
def WelshAppeal.period (a : WelshAppeal) : Nat := a.statutoryPeriod.getD 28

/-- Para 27A.3(3)–(5) are met. -/
abbrev WelshAppeal.complies (cal : Calendar) (a : WelshAppeal) : Prop :=
  withinDaysAfter cal a.period a.decision a.filed
    ∧ withinDaysAfter cal 7 a.filed a.served ∧ a.certificateFiled = true

/-- Para 27A.4: the respondent's notice and evidence within 21 days of
service. -/
def respondentLastDay (served : Date) : Date := served + 21

/-- Para 27A.5: the earliest date for a permission hearing: no earlier than
7 days after the respondent's time expires.

Modelling choice: "no earlier than 7 days after the expiry" is read as on or
after the 7th day after the last day for the respondent's notice. -/
def earliestPermissionHearing (served : Date) : Date := respondentLastDay served + 7

/-- Para 27A.6: the earliest date for the appeal hearing, unless the court
orders otherwise: 28 days after the later of the respondent's last day and
any grant of permission. -/
def earliestAppealHearing (served : Date) (permissionGranted : Option Date) : Date :=
  let base := respondentLastDay served
  match permissionGranted with
  | some p => (if base.num ≤ p.num then p else base) + 28
  | none => base + 28

/-- Without a permission stage, the appeal cannot be heard until 49 days after
service. -/
theorem appeal_49_days (served : Date) :
    (earliestAppealHearing served none).num = served.num + 49 := rfl

/-- A late grant of permission pushes the hearing back. -/
theorem late_permission_later (served p : Date) :
    (earliestAppealHearing served none).num ≤ (earliestAppealHearing served (some p)).num := by
  simp only [earliestAppealHearing]
  split <;> simp_all [respondentLastDay] <;> omega

/-- Para 27A.7: the documents before the hearing, by days before it. -/
inductive WelshHearingDocument
  /-- (2) the appellant's bundle and skeleton: 21 days. -/
  | appellantBundleAndSkeleton
  /-- (3) the other skeletons: 14 days. -/
  | otherSkeletons
  /-- (4) the authorities bundle: 7 days. -/
  | authorities
  deriving DecidableEq, Repr

def WelshHearingDocument.days : WelshHearingDocument → Nat
  | .appellantBundleAndSkeleton => 21
  | .otherSkeletons => 14
  | .authorities => 7

abbrev welshDocumentInTime (cal : Calendar) (doc : WelshHearingDocument) (hearing d : Date) :
    Prop :=
  atLeastDaysBefore cal doc.days hearing d

/-! ## Paras 28–32: appeals to the County Court -/

/-- Para 28.1(5): the directions timetable in a homelessness appeal, unless
the court orders otherwise. -/
structure HousingTimeline where
  noticeServed : Date
  /-- (b) respondent agrees or files alternative directions. -/
  directionsResponse : Date
  /-- (c) respondent's disclosure. -/
  disclosure : Date
  deriving DecidableEq, Repr

abbrev HousingTimeline.complies (cal : Calendar) (t : HousingTimeline) : Prop :=
  withinDaysAfter cal 14 t.noticeServed t.directionsResponse
    ∧ withinDaysAfter cal 14 t.noticeServed t.disclosure

/-- Para 28.1(5)(d): the appellant may amend the grounds within 14 days after
receiving the disclosed documents. -/
abbrev amendmentInTime (cal : Calendar) (received amended : Date) : Prop :=
  withinDaysAfter cal 14 received amended

/-- Paras 29.1 and 32.1: the event from which the 28 days run: receipt of the
penalty or charge notice, or, where an objection was made in time, receipt
of the Secretary of State's decision on it. -/
def penaltyClockStart (noticeReceived : Date) (objectionDecisionReceived : Option Date) : Date :=
  objectionDecisionReceived.getD noticeReceived

abbrev penaltyAppealInTime (cal : Calendar) (noticeReceived : Date) (objection : Option Date)
    (filed : Date) : Prop :=
  withinDaysAfter cal 28 (penaltyClockStart noticeReceived objection) filed

/-- Para 29.1(3): carriers' liability appeals are re-hearings, so r 52.21(1)
(review) does not apply. -/
def carriersAppealIsRehearing : Bool := true

/-- Para 30.1: the other person must be made a respondent where the appeal
relies on either ground, unless the court directs otherwise on a without
notice application. -/
def otherPersonRespondent (fairerToServeOther otherShouldPay courtDirectsOtherwise : Bool) :
    Bool :=
  (fairerToServeOther || otherShouldPay) && !courtDirectsOtherwise

/-- Para 31.1(1): the provisions under which registration appeals are
brought.

[QA pd52d-para31-1] The 2007 Order was revoked on 18 July 2025. -/
inductive RegistrationAppealSource
  | rpa1983s56
  | nawOrder2007art5
  | recallRegs2016reg74
  deriving DecidableEq, Repr

/-- Para 31.1(2): the registration officer forwards the notice and statement
to the County Court within 7 days after receiving the notice. -/
abbrev officerForwardedInTime (cal : Calendar) (received forwarded : Date) : Prop :=
  withinDaysAfter cal 7 received forwarded

/-- Para 31.1(5): a respondent other than the registration officer is liable
for or entitled to costs only if it appears in support of the officer's
decision. -/
def respondentCostsExposure (isOfficer appearsInSupport : Bool) : Bool :=
  isOfficer || appearsInSupport

/-- Para 31.3(3)–(4): a party to a non-test appeal may ask within 7 days
after the notice is served for its appeal to be heard; otherwise it is bound
by the test case. -/
def boundByTestCase (cal : Calendar) (noticeServed : Date) (request : Option Date) : Bool :=
  match request with
  | some r => !decide (withinDaysAfter cal 7 noticeServed r)
  | none => true

theorem no_request_bound (cal : Calendar) (d : Date) : boundByTestCase cal d none = true := rfl

/-! ## Dated examples -/

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- Para 23.1(5): for a notice filed on Tuesday 2 March 2027, the hearing may
be fixed for Monday 12 April 2027 at the earliest, leaving 40 clear days. -/
example : taxHearingDateOk ew (ymd 2027 3 2) (ymd 2027 4 12) := by decide
example : ¬ taxHearingDateOk ew (ymd 2027 3 2) (ymd 2027 4 11) := by decide

/-- Para 27A: service on Monday 1 March 2027; respondent's notice by Monday
22 March; permission hearing no earlier than Monday 29 March (Easter Monday,
a bank holiday); appeal hearing no earlier than Monday 19 April 2027. -/
example : respondentLastDay (ymd 2027 3 1) = ymd 2027 3 22 := by decide
example : earliestPermissionHearing (ymd 2027 3 1) = ymd 2027 3 29 := by decide
example : earliestAppealHearing (ymd 2027 3 1) none = ymd 2027 4 19 := by decide

/-- Para 29.1(2): an objection decision received on Wednesday 15 December
2027 leaves until Wednesday 12 January 2028 to appeal; Christmas does not
extend a 28-day period. -/
example : penaltyAppealInTime ew (ymd 2027 11 1) (some (ymd 2027 12 15)) (ymd 2028 1 12) := by
  decide
example : ¬ penaltyAppealInTime ew (ymd 2027 11 1) (some (ymd 2027 12 15)) (ymd 2028 1 13) := by
  decide

/-- Para 31.3: a notice served on Thursday 4 March 2027; a request on
Thursday 11 March is in time, one on Friday 12 March is not. -/
example : boundByTestCase ew (ymd 2027 3 4) (some (ymd 2027 3 11)) = false := by decide
example : boundByTestCase ew (ymd 2027 3 4) (some (ymd 2027 3 12)) = true := by decide

end PD52D
end CPR
