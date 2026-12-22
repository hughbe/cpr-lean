import CPR.Part51.Main
import CPR.Part02.Time
import CPR.Part21.Main

/-!
# Practice Direction 51ZF: Part 3 of the Domestic Abuse Act 2021: provision during piloted commencement

Supplements CPR Part 51 (a pilot scheme under r 51.2), with Practice
Direction 2B, Parts 6, 19, 21, 23 and 81, and Part 3 of the Domestic Abuse
Act 2021.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/practice-direction-51zf-part-3-of-the-domestic-abuse-act-2021-provision-during-piloted-commencement>,
page "Updated: Thursday, 26 November 2026", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026), and
the Domestic Abuse Act 2021 (c. 17), ss 2, 27–45, 90 and Sch 1, from
legislation.gov.uk as revised to 14 December 2026.

Para 1.5 adopts the numbering of Practice Direction 36ZG of the Family
Procedure Rules 2010 and leaves blank any paragraph that has no county court
counterpart. The blank paragraphs (3.1–3.3, 3.4(b), 3.5, 4.2–4.5, 5, 7.1–7.2,
7.5–7.8, 8.2(c), 8.3(a), 8.6–8.7, 9.3–9.7, 10.2–10.6, 17.1(b), 17.2(c),
17.3(a), 17.5–17.6, 18.3–18.4, 19.2–19.6, 21.3(a), 22.3(a)(iii), 22.12,
23.1(a)(ii)) carry no text and are omitted.

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| 1.1–1.2 | Scope; piloted commencement; precedence                       | formalised (`pilot` as a `Part51.TemporaryPD`) |
| 1.3–1.4 | PD 2B para 8.1(c)(vi) inserted                                | formalised |
| 1.5     | Numbering follows FPR PD 36ZG                                  | structural |
| 2       | Definitions                                                   | formalised (as types and fields) |
| 3       | Contents of an application                                    | formalised |
| 4       | Application without notice                                    | formalised |
| 5       | (blank)                                                       | omitted |
| 6       | Application in existing relevant proceedings                  | formalised |
| 7       | Parties: child applicant; Part 23 applications                | formalised |
| 8–10    | Service of applications                                       | formalised |
| 11      | Hearings in private or in public                              | formalised |
| 12      | Hearings for representations                                  | formalised |
| 13      | Contents and duration of a DAPO                               | formalised |
| 14      | Positive requirements not available                           | structural |
| 15      | Electronic monitoring requirements                            | formalised (linked to DAA 2021 s 37) |
| 16      | DAPOs made of the court's own initiative                      | formalised |
| 17–19   | Service of a DAPO                                             | formalised |
| 20–21   | Notifying the police                                          | formalised |
| 22      | Variation and discharge                                       | formalised (linked to DAA 2021 ss 44–45) |
| 23–24   | Warrant for arrest; proceedings after arrest                  | formalised |
| 25–26   | Enforcement under Part 81; adjourning the penalty             | structural |
| 27–28   | Hospital orders; transfer directions                          | formalised |
| 29      | Recognizances                                                 | formalised |

Counts: 19 formalised, 0 partial, 3 structural, 1 omitted.

## Source check

The sections of the Domestic Abuse Act 2021 cited in the practice direction
say what the practice direction says they say: s 27 (meaning of DAPO), s 2
(personally connected), s 31(7)–(8) (county court, relevant proceedings),
s 32(2) and (5) (condition A; no order against a person under 18), s 33(2)
and (3), s 34(1) and (4), s 35(1), s 36(1), s 37(3), (5) and (8), s 40(2),
(3), (4)(c) and (8)(c), ss 41–42, s 44(4)(a) and (5), s 45(1), s 90(7)–(9)
and Sch 1 para 2(3)(b). PD 2B para 8.1(c) has sub-paragraphs (i) to (v).
Points in the text:

* [QA pd51zf-notes-brackets] The note after para 1.5 opens a bracket
  before "Unlike" and closes only the inner bracket "(which do not have to be
  domestic abuse related)". The note after para 6.8 ends "(section 34(4).)",
  which leaves its opening bracket unclosed.
* [QA pd51zf-para2-1] The definitions of "piloted commencement" and
  "relevant occupant" in para 2.1 each end with a closing quotation mark
  that has no opening one.
* [QA pd51zf-contents] The contents table lists para 10 as "Service of
  application for a DAPO in existing relevant proceeding". The heading of
  para 10 ends "proceedings".
* [QA pd51zf-para6-3] Para 6.3 reads "it must be— (a) made using Form
  N244; (b) contain the information required by paragraph 3.4; and (c)
  supported by a witness statement", so that (b) reads "it must be contain".
  Para 22.5 reads "must confirm to the court whether they wish to be heard
  and if so, to provide their evidence". The definition of "piloted
  commencement" in para 2.1 reads "means during any period when"
  (`ApplicationForm.proper`).
* [QA pd51zf-para8-1] Para 8.1 reads "the DAPO application and supporting
  statement, if made in writing, together with on P, personally, unless the
  application is made without notice to P". Words are missing after
  "together with", and a paragraph that opens "Where a DAPO application is
  made … on notice" then excepts applications "made without notice". Para
  9.1 requires service of an application made without notice to be
  "effected in accordance with paragraph 8" (`ServiceOfApplication`).
* [QA pd51zf-para15-2] Para 15.2 letters its last limb "c)" and joins the
  three limbs with "and". Read conjunctively, the court is barred only if P
  is absent, the consent is missing and no arrangements are available
  together. Section 37(2), (3) and (4) of the 2021 Act make each one a bar
  (`emBarred`, `em_literal_differs`).
* [QA pd51zf-para21-2] Para 21.2 requires the certificate or notification to
  be sent "by email to the police force to the address of the applicant";
  para 20.1 sends the order to "the police force for the address of the
  applicant".
* [QA pd51zf-para22-11] Para 22.11 states the duty to notify the
  responsible person, then lists "(a) a positive requirement … or (b) an
  electronic requirement …" and states the duty again. Two drafts of the
  paragraph have been run together.
* [QA pd51zf-para22-note] The note after para 22.13 says "A court may vary or
  discharge a DAPO made by any other court of its own initiative". Section
  45(5) and (6) of the 2021 Act reserve orders of the Crown Court and the
  High Court to those courts (`mayVaryOwnInitiative`).
* [QA pd51zf-para25-1] Para 25.1 refers to service "in accordance with
  Chapter VII". The practice direction has no chapters. Its headings are
  numbered I to X, and service of a DAPO is under heading VII (paras
  17–19).

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)). The
periods of 1 and 2 days in paras 8.1, 20.2, 21.4, 21.5, 22.5 and 24.3(b)
are periods of 5 days or less, so Saturdays, Sundays, bank holidays,
Christmas Day and Good Friday do not count (r 2.8(4)). The 14 days of
para 24.3(a) count every day.
-/

namespace CPR
namespace PD51ZF

open Date Part02 Calendar

abbrev ymd := Date.ofYMD
abbrev ew := Calendar.englandWales

/-! ## Para 1: scope -/

/-- Para 1.1 note: piloted commencement began in specified areas on
27 November 2024 (S.I. 2024/1191).

Modelling choice: the areas added on 5 March, 11 March and 28 April 2025
(S.I. 2025/261, S.I. 2025/319 and S.I. 2025/515) are not distinguished from
the areas of 27 November 2024. -/
def areaPilotStart : Date := ymd 2024 11 27

/-- Para 1.1 note: from 25 November 2026 piloted commencement extends to all
of England and Wales. S.I. 2026/1212 reg 2(1) brings Part 3 into force on
that day so far as not already in force, and reg 2(2) commences s 35 for
county court proceedings only for requirements that do not require an
assessment or participation in a programme. -/
def nationalStart : Date := ymd 2026 11 25

/-- The county court proceedings to which the practice direction can apply:
in a specified pilot area, or elsewhere in England and Wales. -/
inductive Court
  | countyCourtPilotArea
  | countyCourtElsewhere
  | other
  deriving DecidableEq, Repr

/-- Para 1.1 and its note: the practice direction applies to county court
proceedings under Part 3 of the 2021 Act on day `d`. -/
def inScope (c : Court) (d : Date) : Bool :=
  match c with
  | .countyCourtPilotArea => decide (areaPilotStart ≤ d)
  | .countyCourtElsewhere => decide (nationalStart ≤ d)
  | .other => false

/-- The provisions the practice direction modifies: the rules and practice
directions generally (para 1.2), Form N244 (para 1.2) and PD 2B (para 1.4). -/
inductive Provision
  | rulesAndPDs
  | formN244
  | pd2B
  | other
  deriving DecidableEq, Repr

/-- Para 1.1: the practice direction as a pilot under r 51.2.

Modelling choice: the practice direction gives no end date. Para 2.1 defines
piloted commencement as any period when a provision of Part 3 is in force
only for a specified purpose, in relation to a specified area or for a
specified period, and S.I. 2026/1212 specifies no period. The end is a
parameter `finish`, and the two start dates are modelled by `inScope`. -/
def pilot (made finish : Date) : Part51.TemporaryPD Court Provision where
  ground := .pilot
  purpose := ⟨true, false⟩
  made := made
  periods := [⟨areaPilotStart, finish⟩]
  courts := fun c => c != .other
  provides := fun
    | .other => .unchanged
    | _ => .modified

/-- Outside the pilot areas the practice direction applies only from
25 November 2026. -/
example : inScope .countyCourtElsewhere (ymd 2026 11 24) = false := by decide
example : inScope .countyCourtElsewhere (ymd 2026 11 25) = true := by decide
example : inScope .countyCourtPilotArea (ymd 2025 6 2) = true := by decide

/-- Paras 1.3–1.4: the statutory sources listed in PD 2B para 8.1(c), with
the new (vi). An application for an injunction under any of them is
allocated in the first instance to a District Judge. -/
inductive PD2BSource
  /-- (i) Anti-social Behaviour Act 2002 provisions. -/
  | asba2002
  /-- (ii) Police and Justice Act 2009, s 27(3). -/
  | pja2009
  /-- (iii) Protection from Harassment Act 1997, s 3. -/
  | pha1997
  /-- (iv) Policing and Crime Act 2009, ss 34, 40, 41. -/
  | pca2009
  /-- (v) Anti-Social Behaviour, Crime and Policing Act 2014, Part 1. -/
  | asbcpa2014
  /-- (vi), inserted by para 1.4: Domestic Abuse Act 2021, Part 3. -/
  | daa2021Part3
  deriving DecidableEq, Repr

/-- PD 2B para 8.1(c) as modified by para 1.4 during the pilot. -/
def allocatedToDistrictJudge (duringPilot : Bool) : PD2BSource → Bool
  | .daa2021Part3 => duringPilot
  | _ => true

theorem dapo_to_dj_during_pilot : allocatedToDistrictJudge true .daa2021Part3 = true := rfl

/-! ## Paras 3–7: applications -/

/-- Para 3.4: the information an application must set out, if known. -/
structure ApplicationInfo where
  /-- (a) whether the applicant's contact details are to be kept
  confidential. -/
  confidentiality : Bool
  /-- (c) the application relates to a property. -/
  relatesToProperty : Bool
  /-- (c)(i) the opinion of any relevant occupant (s 33(2)). -/
  occupantOpinion : Bool
  /-- (c)(ii) details of any mortgagee or landlord. -/
  mortgageeOrLandlord : Bool
  /-- (d)(i) where and when P works or attends an educational or religious
  establishment. -/
  pWorkAndStudy : Bool
  /-- (d)(ii) other orders or injunctions P is or was subject to. -/
  pOtherOrders : Bool
  /-- (d)(iii) refused applications for orders against P. -/
  pRefusedApplications : Bool
  deriving DecidableEq, Repr

/-- Para 3.4: the information is complete (each item being required only "if
known", the fields record whether the known information is given). -/
def ApplicationInfo.complete (i : ApplicationInfo) : Bool :=
  i.confidentiality && (!i.relatesToProperty || (i.occupantOpinion && i.mortgageeOrLandlord))
    && i.pWorkAndStudy && i.pOtherOrders && i.pRefusedApplications

/-- Para 6.1 (and the note after para 3.7, with s 28(7) and s 31(7) of the
2021 Act): who may apply in existing relevant proceedings. -/
structure ExistingProceedings where
  /-- (a) the proceedings are in the county court. -/
  countyCourt : Bool
  /-- The proceedings are "relevant proceedings" (s 31(7)–(8)). -/
  relevant : Bool
  /-- (b) the applicant is the person to be protected. -/
  applicantIsPersonToBeProtected : Bool
  /-- (c) the person to be protected is a party. -/
  protectedIsParty : Bool
  /-- (c) P is a party. -/
  pIsParty : Bool
  deriving DecidableEq, Repr

/-- Para 6.1: the application may be made. -/
def ExistingProceedings.mayApply (e : ExistingProceedings) : Bool :=
  e.countyCourt && e.relevant && e.applicantIsPersonToBeProtected && e.protectedIsParty
    && e.pIsParty

/-- Para 6.1 with s 31(7): a DAPO cannot be sought in a county court claim
to which P is not a party. -/
theorem p_must_be_party (e : ExistingProceedings) (h : e.pIsParty = false) :
    e.mayApply = false := by
  simp [ExistingProceedings.mayApply, h]

/-- Para 6.2: the form of the application. -/
inductive Mode
  | written
  | oral
  deriving DecidableEq, Repr

/-- Paras 6.3–6.5: what the application must contain or the applicant must
do. -/
structure ApplicationForm where
  mode : Mode
  withoutNotice : Bool
  /-- 6.3(a): made on Form N244. -/
  formN244 : Bool
  /-- 6.3(b), 6.4, 6.5: the para 3.4 information given. -/
  info : ApplicationInfo
  /-- 6.3(c): supported by a witness statement. -/
  witnessStatement : Bool
  /-- 6.5: an explanation why notice has not been given. -/
  explainsNoNotice : Bool
  deriving DecidableEq, Repr

/-- Paras 6.3–6.5: the application is in proper form.

[QA pd51zf-para6-3] Para 6.3(b), "it must be— … contain the information
required by paragraph 3.4", is read as "it must contain". -/
def ApplicationForm.proper (a : ApplicationForm) : Bool :=
  a.info.complete && (!a.withoutNotice || a.explainsNoNotice) &&
    match a.mode with
    | .written => a.formN244 && a.witnessStatement
    | .oral => true

/-- Para 6.7: where the applicant asks for confidentiality, the court must
consider it. -/
def mustConsiderConfidentiality (i : ApplicationInfo) : Bool := i.confidentiality

/-- s 32(5) of the 2021 Act (note after para 3.7): no DAPO against a person
under 18, with the age test of r 21.1(2)(b). -/
def pOldEnough (pDob today : Date) : Bool := !Part21.isChildOn pDob today

/-- Para 7.3: an applicant aged 16 or 17 without a litigation friend: the
court must consider whether the child should have one. 16 is reached on the
corresponding date 192 months after birth, as in `Part21.eighteenthBirthday`. -/
def mustConsiderLitigationFriend (dob today : Date) (hasLitigationFriend : Bool) : Bool :=
  decide ((dob.addMonths 192).num ≤ today.num) && Part21.isChildOn dob today && !hasLitigationFriend

/-- A person born on 1 March 2009 is 17 on 1 February 2027 and 18 on
1 March 2027. -/
example : mustConsiderLitigationFriend (ymd 2009 3 1) (ymd 2027 2 1) false = true := by decide
example : mustConsiderLitigationFriend (ymd 2009 3 1) (ymd 2027 3 1) false = false := by decide
example : pOldEnough (ymd 2009 3 1) (ymd 2027 2 28) = false := by decide

/-! ## Paras 8–10: service of an application -/

/-- Paras 8.3, 17.3: who must serve. -/
inductive Server
  /-- (b) the applicant's representative or the representative's agent. -/
  | representative
  /-- (c) the court officer, where the applicant acts in person. -/
  | courtOfficer
  deriving DecidableEq, Repr

def server (represented : Bool) : Server := if represented then .representative else .courtOfficer

/-- Paras 8.1–8.4, 9 and 10: service of an application on P. -/
structure ServiceOfApplication where
  /-- The application is made without notice to P (paras 4, 6.2(b), 9). -/
  withoutNotice : Bool
  /-- The day P was served, if served: personally (8.1), or by the
  alternative method or at the alternative place that the court directed
  (8.2(a)). -/
  servedOn : Option Date
  /-- The day of the hearing. -/
  hearing : Date
  /-- 8.2(b): the court directed that service be dispensed with. -/
  serviceDispensed : Bool
  /-- 8.4: the court abridged the period. -/
  abridged : Bool
  deriving DecidableEq, Repr

/-- Para 8.1: on an application on notice, P is served personally at least 2
clear days before the hearing (r 2.8(4) excludes weekends and holidays),
unless the court dispenses with service (8.2(b)) or abridges the period
(8.4). A direction under para 8.2(a) changes the method or place of service
and leaves the period of 2 days in place.

[QA pd51zf-para8-1] Para 8.1 is read as imposing no duty where the
application is made without notice, and the missing words after "together
with" are read as adding nothing. -/
abbrev ServiceOfApplication.complies (cal : Calendar) (s : ServiceOfApplication) : Prop :=
  s.withoutNotice = true ∨ s.serviceDispensed = true ∨
    ∃ d, s.servedOn = some d ∧ (s.abridged = true ∨ atLeastDaysBefore cal 2 s.hearing d)

/-- Para 8.8: on an application about a property naming a mortgagee or
landlord, the applicant serves the application and a notice of the right to
make written representations on them; para 9.2 lifts this for an
application without notice. -/
def mustServeMortgagee (namesMortgageeOrLandlord withoutNotice : Bool) : Bool :=
  namesMortgageeOrLandlord && !withoutNotice

/-! ## Paras 11–12: hearings -/

/-- Para 11: whether a hearing is in public by default, unless the court
directs otherwise. `under11_2`: an application under para 6 or the court
acting under para 16, where the hearing follows the relevant proceedings;
otherwise (para 11.1) it is in private. -/
def defaultPublic (under11_2 relevantProceedingsInPublic : Bool) : Bool :=
  under11_2 && relevantProceedingsInPublic

theorem private_by_default (b : Bool) : defaultPublic false b = false := rfl

/-- Para 12.1: a DAPO made without notice to P under para 6 requires a
hearing date to be fixed for P's representations (s 34(4)). Under paras 12.2
and 12.3 a hearing is in the court's discretion. -/
def mustFixHearing (withoutNotice : Bool) : Bool := withoutNotice

/-! ## Para 13: the order -/

/-- Para 13.3: what a DAPO must set out. -/
structure OrderContents where
  /-- (a) the requirements imposed on P. -/
  requirements : Bool
  /-- (b)(i) the duration of each requirement. -/
  requirementDurations : Bool
  /-- (b)(ii) the duration of the order. -/
  orderDuration : Bool
  deriving DecidableEq, Repr

def OrderContents.complete (o : OrderContents) : Bool :=
  o.requirements && o.requirementDurations && o.orderDuration

/-- Para 13.2: the court's duties when making or varying a DAPO. -/
structure MakingDuties where
  /-- (a) regard to any previous order. -/
  regardToPrevious : Bool
  /-- (b) whether the new order should take effect when the previous one
  ends (s 38(2)). -/
  consideredTakingEffectLater : Bool
  /-- (c) P told about the notification requirements of ss 41–42. -/
  toldOfNotification : Bool
  deriving DecidableEq, Repr

def MakingDuties.met (m : MakingDuties) (previousOrder : Bool) : Bool :=
  (!previousOrder || (m.regardToPrevious && m.consideredTakingEffectLater)) && m.toldOfNotification

/-! ## Para 15: electronic monitoring -/

/-- Para 15.2 and s 37(2)–(4) of the 2021 Act: the facts on which the power
to impose an electronic monitoring requirement turns. -/
structure EMFacts where
  /-- 15.2(a), s 37(2): P is absent. -/
  pAbsent : Bool
  /-- 15.2(b), s 37(3): a person whose co-operation is needed has not
  consented. -/
  consentMissing : Bool
  /-- 15.2(c), s 37(4): the Secretary of State has notified that
  arrangements are available in the relevant area, and the court is
  satisfied that provision can be made. -/
  arrangementsAvailable : Bool
  deriving DecidableEq, Repr

/-- s 37(2)–(4): each condition is a separate bar.

[QA pd51zf-para15-2] Para 15.2 is read in the same way, as a list of three
separate bars, although it joins them with "and". -/
def emBarred (f : EMFacts) : Bool :=
  f.pAbsent || f.consentMissing || !f.arrangementsAvailable

/-- Para 15.2 read literally, with "and" joining the three limbs. -/
def emBarredLiteral (f : EMFacts) : Bool :=
  f.pAbsent && f.consentMissing && !f.arrangementsAvailable

/-- [QA pd51zf-para15-2] Where P is absent but consent has been given and
arrangements are available, s 37(2) bars the requirement and the literal
para 15.2 does not. -/
theorem em_literal_differs :
    emBarred ⟨true, false, true⟩ = true ∧ emBarredLiteral ⟨true, false, true⟩ = false := by
  decide

/-- The literal reading never bars more than the Act does. -/
theorem literal_le_act (f : EMFacts) (h : emBarredLiteral f = true) : emBarred f = true := by
  cases f with
  | mk a b c => cases a <;> cases b <;> cases c <;> simp_all [emBarred, emBarredLiteral]

/-- Para 15.3: where para 15.2 is not satisfied the court may make an interim
DAPO without the monitoring requirement and give directions. -/
inductive EMOutcome
  | withMonitoring
  | interimWithoutMonitoring
  deriving DecidableEq, Repr

def emOutcome (f : EMFacts) : EMOutcome :=
  if emBarred f then .interimWithoutMonitoring else .withMonitoring

/-- s 38(5) of the 2021 Act: an electronic monitoring requirement may not
have effect for more than 12 months. -/
def emDurationOk (months : Nat) : Bool := decide (months ≤ 12)

/-- Para 15.4: what the court must tell P when it makes a DAPO that imposes
an electronic monitoring requirement. -/
structure EMToldToP where
  /-- (a) the obligations P must comply with under s 37(8) of the 2021
  Act. -/
  section37Obligations : Bool
  /-- (b) P must apply to vary the DAPO if P intends to change or changes
  home address. -/
  mustApplyOnChangeOfAddress : Bool
  deriving DecidableEq, Repr

def EMToldToP.complete (t : EMToldToP) : Bool :=
  t.section37Obligations && t.mustApplyOnChangeOfAddress

/-- Para 15.5: what the court officer must tell the responsible person and
P. -/
structure ResponsiblePersonNotice where
  /-- (a)(i) P's name, address and any telephone number. -/
  pDetails : Bool
  /-- (a)(ii) the requirement to be monitored. -/
  requirement : Bool
  /-- (a)(iii) the place and periods of monitoring. -/
  placeAndPeriods : Bool
  /-- (b) P told the responsible person's identity and contact details. -/
  pToldOfResponsiblePerson : Bool
  deriving DecidableEq, Repr

def ResponsiblePersonNotice.complete (n : ResponsiblePersonNotice) : Bool :=
  n.pDetails && n.requirement && n.placeAndPeriods && n.pToldOfResponsiblePerson

/-! ## Paras 16–19: orders of the court's own initiative and service -/

/-- Para 16.1(b): what an order made of the court's own initiative must set
out, in addition to para 13.3. -/
structure OwnInitiativeOrder where
  summaryOfReasons : Bool
  namesOfPersonsToBeServed : Bool
  contents : OrderContents
  deriving DecidableEq, Repr

def OwnInitiativeOrder.complete (o : OwnInitiativeOrder) : Bool :=
  o.summaryOfReasons && o.namesOfPersonsToBeServed && o.contents.complete

/-- Paras 16.3–16.5 and 17.4: how a person is served with a DAPO. -/
inductive Recipient
  | p
  | child
  | other
  deriving DecidableEq, Repr

inductive ServiceMethod
  /-- Personal service. -/
  | personal
  /-- Service under Part 6. -/
  | part6
  /-- As the court directs (16.5(b)). -/
  | asDirected
  deriving DecidableEq, Repr

/-- Paras 16.3–16.5 (own-initiative orders): P is served personally, a child
as the court directs, anyone else under Part 6. -/
def ownInitiativeService : Recipient → ServiceMethod
  | .p => .personal
  | .child => .asDirected
  | .other => .part6

/-- Para 17.8: where the application was made without notice, the applicant
also serves the application on P personally with the order. Para 18.2: the
mortgagee or landlord also receives the application. -/
def alsoServeApplication (withoutNotice : Bool) : Bool := withoutNotice

/-! ## Paras 20–21: notifying the police -/

/-- Para 20.2: the email to the police is sent within 1 day of the earlier of
sealing and the judge's approval (where the order has effect without a seal).
-/
abbrev policeNotifiedInTime (cal : Calendar) (sealed approved : Option Date) (sent : Date) :
    Prop :=
  match sealed, approved with
  | some s, some a => withinDaysAfter cal 1 (if s.num ≤ a.num then s else a) sent
  | some s, none => withinDaysAfter cal 1 s sent
  | none, some a => withinDaysAfter cal 1 a sent
  | none, none => False

/-- Paras 21.3–21.5: who notifies the police of service, and the period. -/
def serviceNotificationDays (represented : Bool) : Nat := if represented then 2 else 1

/-- Para 21.4–21.5: notification of service sent on `sent` is in time.
`trigger` is the day P was served or informed (21.4), or the day the court
officer received the bailiff's confirmation (21.5).

[QA pd51zf-para21-2] The email goes to the police force for the
applicant's address, as in para 20.1. -/
abbrev serviceNotifiedInTime (cal : Calendar) (represented : Bool) (trigger sent : Date) :
    Prop :=
  withinDaysAfter cal (serviceNotificationDays represented) trigger sent

/-- Para 21.7: no notification is needed where the order records that service
was dispensed with because P knows its terms. -/
def notificationNeeded (serviceDispensedAsPAware : Bool) : Bool := !serviceDispensedAsPAware

/-! ## Para 22: variation and discharge -/

/-- Para 22.3(a) and s 44(3) of the 2021 Act: who may apply. -/
inductive VaryApplicant
  /-- (i) the person to be protected. -/
  | personToBeProtected
  /-- (ii) P. -/
  | p
  /-- (iv) a chief officer of police for an area where P resides. -/
  | chiefOfficerResidence
  /-- (v) another chief officer who believes P is in or coming to the area. -/
  | chiefOfficerOther
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

def VaryApplicant.mayApply : VaryApplicant → Bool
  | .other => false
  | _ => true

/-- Para 22.3(b): contents of the application. -/
structure VaryApplication where
  applicant : VaryApplicant
  /-- Made on Form N244 with a witness statement. -/
  formAndStatement : Bool
  /-- (b)(i) whether a relevant chief officer of police wishes to be heard. -/
  policeWish : Bool
  /-- The application is by the person to be protected and seeks to discharge
  the order or to remove or ease a requirement. -/
  protectedSeeksEasing : Bool
  /-- (b)(ii) the reasons for that application. -/
  reasons : Bool
  deriving DecidableEq, Repr

def VaryApplication.proper (a : VaryApplication) : Bool :=
  a.applicant.mayApply && a.formAndStatement && a.policeWish
    && (!a.protectedSeeksEasing || a.reasons)

/-- Para 22.7, s 44(4): the application may be determined only after the
court has heard any relevant chief officer of police who wishes to be heard
and, where the protected person seeks to ease the order, that person. -/
def mayDetermine (policeWishToBeHeard policeHeard protectedSeeksEasing protectedHeard : Bool) :
    Bool :=
  (!policeWishToBeHeard || policeHeard) && (!protectedSeeksEasing || protectedHeard)

/-- The courts that can make DAPOs (ss 28, 31 of the 2021 Act). -/
inductive DAPOCourt
  | magistrates
  | family
  | county
  | crown
  | high
  deriving DecidableEq, Repr

/-- The note after para 22.13: "A court may vary or discharge a DAPO made by
any other court of its own initiative." -/
def mayVaryOwnInitiativeNote (_madeBy _court : DAPOCourt) : Bool := true

/-- s 44(1), (2)(b) and s 45(5)–(6) of the 2021 Act: a court acting of its own
initiative (in a case where it could make a DAPO under s 31) may vary or
discharge another court's order, except that an order of the Crown Court
may be varied only by the Crown Court and an order of the High Court only by
the High Court.

[QA pd51zf-para22-note] The note states the power without these
exceptions. -/
def mayVaryOwnInitiative (madeBy court : DAPOCourt) : Bool :=
  match madeBy with
  | .crown => court == .crown
  | .high => court == .high
  | _ => true

/-- A DAPO made by the Crown Court on a conviction (s 31(3)) cannot be varied
by the county court of its own initiative in a later civil claim between the
same people; the note says it can. -/
theorem note_wider_than_act :
    mayVaryOwnInitiativeNote .crown .county = true ∧ mayVaryOwnInitiative .crown .county = false := by
  decide

/-- The Act's power is never wider than the note. -/
theorem act_le_note (m c : DAPOCourt) (_h : mayVaryOwnInitiative m c = true) :
    mayVaryOwnInitiativeNote m c = true := rfl

/-- [QA pd51zf-para22-11] Para 22.11, read once: on a variation or discharge
of an electronic monitoring requirement the court officer notifies the
responsible person (as also para 15.5(c)). -/
def notifyResponsiblePerson (variationAffectsEM : Bool) : Bool := variationAffectsEM

/-! ## Paras 23–24: arrest -/

/-- Para 23.1(a) and s 40(4): who may apply for a warrant. -/
inductive WarrantApplicant
  | personToBeProtected
  /-- (iii) any other person with the relevant judge's permission. -/
  | otherWithPermission
  | otherWithoutPermission
  deriving DecidableEq, Repr

def WarrantApplicant.mayApply : WarrantApplicant → Bool
  | .otherWithoutPermission => false
  | _ => true

/-- Para 23.1(b): the application includes a copy of the DAPO and is
supported by a sworn statement (s 40(5)(a): "substantiated on oath"). -/
def warrantApplicationProper (a : WarrantApplicant) (copyOfDAPO sworn : Bool) : Bool :=
  a.mayApply && copyOfDAPO && sworn

/-- Para 24.3: after an adjournment P must be dealt with within 14 days of the
day of arrest (unless the court directs otherwise) and given at least 2
clear days' notice of the adjourned hearing. -/
abbrev adjournedHearingOk (cal : Calendar) (arrest noticeGiven hearing : Date)
    (courtDirectsOtherwise : Bool) : Prop :=
  (courtDirectsOtherwise = true ∨ withinDaysAfter cal 14 arrest hearing) ∧
    atLeastDaysBefore cal 2 hearing noticeGiven

/-- Para 24.4: a committal application may be issued if P is not dealt with
within the 14 days. -/
abbrev mayIssueCommittal (cal : Calendar) (arrest dealtWith : Date) : Prop :=
  ¬ withinDaysAfter cal 14 arrest dealtWith

/-! ## Paras 25–29 -/

/-- Para 27.1: what the court officer does on a hospital order. -/
structure HospitalOrderSteps where
  /-- (a) information sent to the hospital. -/
  informationToHospital : Bool
  /-- (b) directed persons informed of the transfer. -/
  personsInformed : Bool
  deriving DecidableEq, Repr

def HospitalOrderSteps.complete (h : HospitalOrderSteps) : Bool :=
  h.informationToHospital && h.personsInformed

/-- Para 28.1: where a s 48 transfer direction is in force, the governor and
the hospital are notified of any committal hearing. -/
structure TransferNotice where
  governor : Bool
  hospital : Bool
  deriving DecidableEq, Repr

def TransferNotice.complete (t : TransferNotice) : Bool := t.governor && t.hospital

/-- Para 29.1 (with Sch 1 para 7 of the 2021 Act): who may take a
recognizance whose amount the court has fixed. -/
inductive RecognizanceTaker
  /-- (a) a judge of the court. -/
  | judge
  /-- (b) a police officer of the rank of inspector or above. -/
  | inspectorOrAbove
  /-- (b) a police officer in charge of a police station. -/
  | inChargeOfStation
  /-- (c) the governor or keeper of the prison holding the person. -/
  | prisonGovernor
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

def RecognizanceTaker.mayTake : RecognizanceTaker → Bool
  | .other => false
  | _ => true

/-! ## Dated examples -/

/-- [QA pd51zf-notes-brackets] [QA pd51zf-para2-1] [QA pd51zf-para25-1] The
slips in the notes, definitions and para 25.1 do not change the model. -/
example : RecognizanceTaker.mayTake .judge = true := rfl

/-- An application on notice for a hearing on Wednesday 13 January 2027 must
be served on P by Sunday 10 January (2 clear days: Monday 11 and Tuesday
12 January). Service on Monday 11 January is too late. -/
example : (ServiceOfApplication.complies ew
    ⟨false, some (ymd 2027 1 10), ymd 2027 1 13, false, false⟩) := by decide
example : ¬ (ServiceOfApplication.complies ew
    ⟨false, some (ymd 2027 1 11), ymd 2027 1 13, false, false⟩) := by decide
example : lastDayBefore ew 2 (ymd 2027 1 13) = some (ymd 2027 1 10) := by decide

/-- Where the court dispenses with service under para 8.2(b), para 8.1
requires nothing further. -/
example : (ServiceOfApplication.complies ew
    ⟨false, none, ymd 2027 1 13, true, false⟩) := by decide
example : (ymd 2027 1 13).weekday = .wednesday ∧ (ymd 2027 1 10).weekday = .sunday := by decide

/-- A DAPO sealed on Thursday 24 December 2026: Christmas Day, Boxing Day
(Saturday), the weekend and the substitute bank holiday (Monday
28 December) do not count, so the police must be emailed by Tuesday
29 December. -/
example : policeNotifiedInTime ew (some (ymd 2026 12 24)) none (ymd 2026 12 29) := by decide
example : ¬ policeNotifiedInTime ew (some (ymd 2026 12 24)) none (ymd 2026 12 30) := by decide

/-- P is served on Friday 5 March 2027; the applicant's solicitor has until
Tuesday 9 March to notify the police (2 days, the weekend not counting). -/
example : serviceNotifiedInTime ew true (ymd 2027 3 5) (ymd 2027 3 9) := by decide
example : ¬ serviceNotifiedInTime ew true (ymd 2027 3 5) (ymd 2027 3 10) := by decide

/-- P is arrested on Monday 1 March 2027 and released on adjournment. The
adjourned hearing on Monday 15 March is within 14 days; notice given on
Wednesday 10 March is in time. -/
example : adjournedHearingOk ew (ymd 2027 3 1) (ymd 2027 3 10) (ymd 2027 3 15) false := by decide
example : ¬ adjournedHearingOk ew (ymd 2027 3 1) (ymd 2027 3 10) (ymd 2027 3 16) false := by decide

/-- The weekdays and holidays named in the examples above. -/
example : (ymd 2026 12 24).weekday = .thursday ∧ (ymd 2026 12 29).weekday = .tuesday ∧
    ew.isBankHoliday (ymd 2026 12 28) = true ∧ (ymd 2027 3 5).weekday = .friday ∧
    (ymd 2027 3 9).weekday = .tuesday ∧ (ymd 2027 3 1).weekday = .monday ∧
    (ymd 2027 3 10).weekday = .wednesday ∧ (ymd 2027 3 15).weekday = .monday := by decide

end PD51ZF
end CPR
