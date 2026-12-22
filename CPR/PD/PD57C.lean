import CPR.Part57.OtherSections

/-!
# Practice Direction 57C: Proceedings under the Guardianship (Missing Persons) Act 2017

Supplements CPR Part 57 (Section VI).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/practice-direction-57c-proceedings-under-the-guardianship-missing-persons-act-2017>,
page "Updated: Saturday, 1 October 2022", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026), as
are the Guardianship (Missing Persons) Act 2017 and the Lasting Powers of
Attorney, Enduring Powers of Attorney and Public Guardian Regulations 2007
(S.I. 2007/1253).

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1       | Claim form for a guardianship order (r 57.27(3))            | formalised |
| 1.2       | Witness statement with the claim form                       | formalised |
| 1.3       | Urgency condition (s 3(3))                                  | formalised (90-day absence condition, s 3(2)(b)) |
| 2.1–2.3   | Applications under Part 23 as modified (r 57.28)            | formalised |
| 3.1       | Material sent as notice (rr 57.29, 57.30)                   | formalised |
| 4.1       | Form of advertisement (s 20(1), r 57.29(1)(b))              | formalised |
| 5.1–5.2   | Notice of intention to intervene; application for permission (r 57.31) | formalised (linked to r 57.31(1), (4)) |
| 6.1–6.2   | Case management; other applications under Part 23           | formalised |
| 7         | (omitted)                                                   | omitted |
| 8.1       | Which paragraphs of PD 23A apply                            | formalised |
| 9.1–9.5   | Documents supplied to the Public Guardian                   | formalised (linked to r 57.32) |
| 10.1–10.5 | Security given by a guardian                                | formalised (regs 33–34 of S.I. 2007/1253) |
| 11.1      | Codes of practice (s 22)                                    | structural |

Counts: 11 formalised, 0 partial, 1 structural, 1 omitted.

## Source check

The rules cited (Part 23, rr 57.25–57.33) are current on legislation.gov.uk
to 14 December 2026; the sections of the 2017 Act cited (ss 1(2)–(3), 2(2),
3(2)(c), 3(3), 4, 17, 18, 19, 20(1), 21(1), 21(3), 22(3)) and regs 33(2)(a)
and 34 of S.I. 2007/1253 provide what the practice direction attributes to
them. Points in the text:

* [QA pd57c-title] The page heading begins with an opening quotation mark
  ("“PRACTICE DIRECTION 57C"), and para 11.1 ends with a closing one; the
  practice direction is printed as if it were quoted text.

* [QA pd57c-slips] The text has slips that do not affect the meaning. They
  are "i f" for "if" in paras 1.1(4) and 2.3(1)(e), "(1 )as" in para 1.2,
  "is or have formerly been known" in para 1.2(1)(a), and "sub-paragraph
  9.1" in para 9.2 for paragraph 9.1.
* [QA pd57c-contents] The contents table gives the headings of paras 4, 6
  and 8 in words that differ from the headings in the body, and lists
  "OMITTED" against "Para. 7"; the body passes from para 6.2 to para 8.1
  with no entry for para 7.

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)); the
14 days of paras 3.1, 4.1, 5.1 and 5.2 are more than 5 days, so every day
counts.
-/

namespace CPR
namespace PD57C

open Date Part02 Part57

/-! ## Para 1: claim for a guardianship order -/

/-- Para 1.1: the claim form. -/
structure ClaimForm where
  /-- (1)(a) the claimant's name and address, and address for service if
  different. -/
  claimantAddress : Bool
  /-- (1)(b) the claimant's relationship to the missing person. -/
  relationship : Bool
  /-- The claimant is a spouse, civil partner, parent, child or sibling, or
  another person treated as having a sufficient interest by s 19(3). -/
  s19_3Person : Bool
  /-- (1)(c) details of the claimant's interest in the missing person's
  property or financial affairs. -/
  interest : Bool
  /-- (2) the missing person's name and last known address, and when and for
  how long they have been missing. -/
  missingPerson : Bool
  /-- (2) the missing person is named as defendant (also r 57.27(4)). -/
  missingPersonDefendant : Bool
  /-- (3) the terms of the order sought, with the proposed guardian's
  name. -/
  terms : Bool
  /-- The claimant relies on the urgency condition. -/
  reliesOnUrgency : Bool
  /-- (4) the claim form says so. -/
  statesUrgency : Bool
  deriving DecidableEq, Repr

def ClaimForm.complete (f : ClaimForm) : Bool :=
  f.claimantAddress && f.relationship && (f.s19_3Person || f.interest) && f.missingPerson &&
    f.missingPersonDefendant && f.terms && (!f.reliesOnUrgency || f.statesUrgency)

/-- Para 1.2: the witness statement that accompanies the claim form. -/
structure WitnessStatement where
  /-- (1)(a)–(e), (g) names, gender, maiden surname, birth, occupation,
  National Insurance number. -/
  personalDetails : Bool
  /-- (1)(f) existence, names and addresses of spouse or civil partner,
  parents, siblings and children. -/
  family : Bool
  /-- (1)(h)–(i) usual residence and day-to-day activities, and when the
  missing person became absent from them (s 1(1)(a)–(b)). -/
  absence : Bool
  /-- (1)(j) whether the missing person is said to be in prison or
  detained (s 1(4)). -/
  detention : Bool
  /-- (1)(k) how the person went missing, and any police investigation. -/
  circumstances : Bool
  /-- (1)(l) whereabouts: the first condition (s 1(2)). -/
  firstCondition : Bool
  /-- (1)(m) ability to make decisions: the second condition (s 1(3)). -/
  secondCondition : Bool
  /-- (1)(n) reasons for supposing the missing person is alive. -/
  alive : Bool
  /-- (1)(o) proposals for service on or notice to the missing person. -/
  serviceProposals : Bool
  /-- (2) jurisdiction under s 2(2). -/
  jurisdiction : Bool
  /-- (3) sufficient interest (s 19). -/
  sufficientInterest : Bool
  /-- The claimant is the proposed guardian. -/
  claimantIsProposedGuardian : Bool
  /-- (4) the proposed guardian's name and address, with evidence of
  consent. -/
  guardianConsent : Bool
  /-- (5) property and financial affairs, so far as known and relevant. -/
  property : Bool
  /-- (6) why appointment is in the missing person's best interests
  (ss 3(2)(c), 18). -/
  bestInterests : Bool
  /-- (7) why the proposed guardian meets s 4. -/
  guardianRequirements : Bool
  /-- (8) persons within r 57.29(1)(a) who cannot be sent notice, and why. -/
  unreachable : Bool
  /-- (9) the public news media proposed for the advertisement, and why. -/
  media : Bool
  /-- (10) registered lasting or enduring powers of attorney, or that there
  are none. -/
  powersOfAttorney : Bool
  /-- (11) any deputy under the Mental Capacity Act 2005, or that there is
  none. -/
  deputy : Bool
  deriving DecidableEq, Repr

def WitnessStatement.complete (w : WitnessStatement) : Bool :=
  w.personalDetails && w.family && w.absence && w.detention && w.circumstances &&
    w.firstCondition && w.secondCondition && w.alive && w.serviceProposals && w.jurisdiction &&
    w.sufficientInterest && (w.claimantIsProposedGuardian || w.guardianConsent) && w.property &&
    w.bestInterests && w.guardianRequirements && w.unreachable && w.media &&
    w.powersOfAttorney && w.deputy

/-- s 3(2)(b): the absence condition is met if the person was missing
throughout the 90 days ending with the day the application was made.
`missingFrom` is the first day the person was missing. -/
def absenceConditionMet (missingFrom applied : Date) : Bool :=
  decide (missingFrom.num + 89 ≤ applied.num)

/-- Para 1.3: where the absence condition is not, or may not be, met, the
witness statement gives reasons why the urgency condition (s 3(3)) is met,
with supporting evidence. `certainlyMet` is `true` only where there is no
doubt that the absence condition is met. -/
def urgencyReasonsRequired (certainlyMet : Bool) : Bool := !certainlyMet

/-- r 57.27(3): the claim form includes the para 1.1 information and is
accompanied by a witness statement with the para 1.2 information and, where
appropriate, the para 1.3 reasons. -/
def claimPapersComplete (f : ClaimForm) (w : WitnessStatement) (certainlyMet urgencyReasons : Bool) :
    Bool :=
  f.complete && w.complete && (!urgencyReasonsRequired certainlyMet || urgencyReasons)

/-- Where the absence condition is not certainly met, the claim papers are
never complete without the para 1.3 reasons. -/
theorem urgency_reasons_needed (f : ClaimForm) (w : WitnessStatement)
    (h : claimPapersComplete f w false false = true) : False := by
  simp [claimPapersComplete, urgencyReasonsRequired] at h

/-! ## Para 2: applications -/

/-- Paras 2.2–2.3: an application and its evidence. -/
structure Application where
  kind : GuardianshipProceeding
  /-- 2.2(1)–(2) the applicant's name, address and relationship. -/
  applicant : Bool
  /-- 2.2(3) sufficient interest (s 19(3)). -/
  sufficientInterest : Bool
  /-- 2.2(4) reasons and the determination, order or directions sought. -/
  reasons : Bool
  /-- 2.2(5) the persons to whom the applicant proposes to send or serve
  it. -/
  recipients : Bool
  /-- 2.3(1) the family, guardians and previous interveners. -/
  persons : Bool
  /-- 2.3(2) what is known of the missing person's location. -/
  location : Bool
  /-- 2.3(3)(a) persons who cannot be sent notice, and why. -/
  unreachable : Bool
  /-- 2.3(3)(b) the public news media proposed, and why. -/
  media : Bool
  deriving DecidableEq, Repr

/-- Paras 2.2–2.3: the application is complete. The 2.3 statement is needed
for revocation or variation applications and applications relating to a
guardianship order; 2.3(3) only for revocation or variation. -/
def Application.complete (a : Application) : Bool :=
  a.applicant && a.sufficientInterest && a.reasons && a.recipients &&
    match a.kind with
    | .claimForGuardianshipOrder => true
    | .revocationVariation => a.persons && a.location && a.unreachable && a.media
    | .relatingToGuardianshipOrder => a.persons && a.location

/-- An application relating to a guardianship order need not propose an
advertisement (r 57.30(4): advertisement only if the court directs). -/
theorem relating_no_media (a : Application) (h : a.kind = .relatingToGuardianshipOrder) :
    a.complete = (a.applicant && a.sufficientInterest && a.reasons && a.recipients &&
      a.persons && a.location) := by
  simp [Application.complete, h, Bool.and_assoc]

/-! ## Paras 3–4: notice and advertisement -/

/-- Para 3.1: the material sent as notice under rr 57.29 and 57.30. -/
structure NoticeMaterial where
  /-- A copy of the claim form or application notice (redacted as
  ordered). -/
  claimOrApplication : Bool
  /-- A copy of the evidence in support. -/
  evidence : Bool
  /-- A letter stating the date of the first hearing ... -/
  hearingDate : Bool
  /-- ... that close family are entitled to intervene and others may apply
  for permission ... -/
  entitlement : Bool
  /-- ... that notice or application should be made no later than 14 days
  before the first hearing, and served on the claimant or applicant ... -/
  deadline : Bool
  /-- ... and that delay may harm prospects of permission and may affect
  costs. -/
  delayWarning : Bool
  deriving DecidableEq, Repr

def NoticeMaterial.complete (m : NoticeMaterial) : Bool :=
  m.claimOrApplication && m.evidence && m.hearingDate && m.entitlement && m.deadline &&
    m.delayWarning

/-- Para 4.1: the advertisement (s 20(1)(b), r 57.29(1)(b)(i)), or equivalent
information. -/
structure Advertisement where
  /-- Court, Division, list and case number. -/
  heading : Bool
  /-- The claimant or applicant, the proposed guardian or the order to be
  revoked or varied, the missing person and their last usual place of
  residence. -/
  particulars : Bool
  /-- The date and venue of the first hearing. -/
  hearing : Bool
  /-- Entitlement to intervene; permission for others; 14-day deadline;
  effect of delay. -/
  intervention : Bool
  /-- The claimant's or applicant's address for service. -/
  address : Bool
  deriving DecidableEq, Repr

def Advertisement.complete (a : Advertisement) : Bool :=
  a.heading && a.particulars && a.hearing && a.intervention && a.address

/-! ## Para 5: interveners -/

/-- Paras 5.1–5.2: the notice or application is filed with the court and
served on the claimant or applicant no later than 14 days before the first
hearing. -/
abbrev para5Timely (cal : Calendar) (firstHearing steppedOn : Date) : Prop :=
  atLeastDaysBefore cal 14 firstHearing steppedOn

/-- The para 5 time limit is the one in r 57.31(1) and (4). -/
theorem para5_is_rule (i : Intervention) : para5Timely i.cal i.firstHearing i.steppedOn ↔ i.timely :=
  Iff.rfl

/-- Para 5.1: the notice of intention to intervene. -/
structure InterventionNotice where
  nameAddress : Bool
  relationship : Bool
  reasons : Bool
  particulars : Bool
  deriving DecidableEq, Repr

def InterventionNotice.complete (n : InterventionNotice) : Bool :=
  n.nameAddress && n.relationship && n.reasons && n.particulars

/-- Para 5.2: the application for permission to intervene. -/
structure PermissionApplication where
  nameAddress : Bool
  /-- (2) sufficient interest (ss 19, 21(3)). -/
  sufficientInterest : Bool
  /-- (3) relationship or other interest. -/
  relationshipOrInterest : Bool
  reasons : Bool
  particulars : Bool
  deriving DecidableEq, Repr

def PermissionApplication.complete (a : PermissionApplication) : Bool :=
  a.nameAddress && a.sufficientInterest && a.relationshipOrInterest && a.reasons && a.particulars

/-- s 21(3): permission must be refused to an applicant without a sufficient
interest. -/
abbrev mayGrantPermission (sufficientInterest : Bool) : Prop := sufficientInterest = true

/-! ## Paras 6–8: case management and PD 23A -/

/-- Para 6.1: case management directions may be given with or without a
hearing. Para 6.2: applications not provided for in Section VI of Part 57
are made under Part 23. -/
inductive Route
  | sectionVI
  | part23
  deriving DecidableEq, Repr

def route (providedForInSectionVI : Bool) : Route :=
  if providedForInSectionVI then .sectionVI else .part23

/-- Para 8.1: of PD 23A only paragraphs 1 and 2 apply to applications for
revocation or variation and applications relating to a guardianship order,
subject to Section VI of Part 57 and PD 57C. Para 8.1 says nothing about
a claim for a guardianship order, which is a Part 8 claim (r 57.27(1)) and
not an application, so the function returns `false` for it. -/
def pd23aParaApplies (k : GuardianshipProceeding) (para : Nat) : Bool :=
  match k with
  | .claimForGuardianshipOrder => false
  | _ => para == 1 || para == 2

/-- PD 23A para 6.4 (documents 2 days before a hearing) does not apply to
these applications. -/
example : pd23aParaApplies .revocationVariation 6 = false := rfl

/-! ## Para 9: documents for the Public Guardian -/

/-- Para 9.1: the orders after which the Public Guardian may be supplied with
qualifying documents. -/
def triggersPara9 : GuardianshipOrderKind → Bool
  | .guardianshipOrder | .revocationVariationOrder | .orderRelatingToGuardianFunctions => true
  | _ => false

/-- Every order that triggers para 9.1 is also one the court must send to the
Public Guardian under r 57.32. -/
theorem para9_orders_sent (k : GuardianshipOrderKind) (h : triggersPara9 k = true) :
    mustSendToPublicGuardian k = true := by
  cases k <;> simp_all [triggersPara9, mustSendToPublicGuardian]

/-- Para 9.2: the qualifying documents. -/
inductive QualifyingDocument
  /-- (a) the claim form and any accompanying witness statement. -/
  | claimForm
  /-- (b) an application notice for a revocation/variation order or an order
  relating to a guardianship order, and any accompanying witness
  statement. -/
  | applicationNotice
  /-- (c) a notice of intention to intervene or application for permission
  to intervene. -/
  | interventionPaper
  deriving DecidableEq, Repr

/-- Paras 9.1–9.3: the Public Guardian is entitled to a copy of a qualifying
document if an order within para 9.1 has been made, the document has not
already been provided, the Public Guardian reasonably considers it necessary
for supervising guardians (s 17), and no para 9.3 direction excludes it. -/
def entitledToCopy (k : GuardianshipOrderKind) (alreadyProvided reasonablyNecessary
    excludedByDirection : Bool) : Bool :=
  triggersPara9 k && !alreadyProvided && reasonablyNecessary && !excludedByDirection

/-- Para 9.4: the court may direct redaction; the copy is then redacted. -/
def suppliedRedacted (redactionDirected : Bool) : Bool := redactionDirected

/-- Para 9.5: when a direction under para 9.3 or 9.4 may be given: on the
court's own initiative or on application, when the order is made or
later. -/
inductive DirectionTiming
  | withOrder
  | subsequently
  deriving DecidableEq, Repr

/-- A refusal of permission to intervene is sent to the Public Guardian
(r 57.32) but does not entitle the Public Guardian to documents under
para 9.1. -/
theorem refusal_sent_but_no_documents (a r e : Bool) :
    mustSendToPublicGuardian .permissionToInterveneRefused = true ∧
      entitledToCopy .permissionToInterveneRefused a r e = false := ⟨rfl, rfl⟩

/-! ## Para 10: security -/

/-- Para 10.1: a guardian required to give security may not discharge any
function before giving it, unless the court permits it to be given later. -/
def mayDischargeFunctions (securityRequired securityGiven permittedLater : Bool) : Bool :=
  !securityRequired || securityGiven || permittedLater

/-- reg 34(2) of S.I. 2007/1253: who may endorse the bond. -/
inductive Endorser
  | authorisedInsuranceCompany
  | authorisedDepositTaker
  | other
  deriving DecidableEq, Repr

/-- Para 10.3 with regs 33(2)(a), 33(3) and 34(2): security by bond is given
when the bond is endorsed by an authorised insurance company or deposit-taker
and the endorser has notified the Public Guardian. -/
def bondSecurityGiven (e : Endorser) (endorserNotified : Bool) : Bool :=
  (e != .other) && endorserNotified

/-- Paras 10.3–10.4: the security is given under reg 33(2)(a), subject to
any other requirements the court imposes in addition or instead. -/
def securityGiven (courtReplacesReg33 : Bool) (e : Endorser) (endorserNotified
    otherRequirementsMet : Bool) : Bool :=
  (courtReplacesReg33 || bondSecurityGiven e endorserNotified) && otherRequirementsMet

/-- A bond endorsed by anyone else does not satisfy para 10.3. -/
theorem other_endorser_insufficient (n : Bool) : bondSecurityGiven .other n = false := rfl

/-- Para 10.5: the court considers postponing the date the order takes
effect so that the Public Guardian can be satisfied the requirements are
met. This is structural: it records only the factor to be considered. -/
def postponementConsidered (securityBeforeFunctions : Bool) : Bool := securityBeforeFunctions

/-! ## Para 11: codes of practice -/

/-- Para 11.1 draws attention to s 22(3) of the 2017 Act. Under that
subsection a provision of a code of practice issued under s 22, or a failure
to comply with one, that is relevant to a question arising in legal
proceedings must be taken into account in deciding the question. The
declaration is structural and records only when the duty arises. -/
def codeTakenIntoAccount (relevantToQuestion : Bool) : Bool := relevantToQuestion

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- s 3(2)(b): a person missing since 1 January 2027 meets the absence
condition on an application made on Wednesday 31 March 2027 (the 90th day),
not on Tuesday 30 March. -/
example : absenceConditionMet (ymd 2027 1 1) (ymd 2027 3 31) = true ∧
    absenceConditionMet (ymd 2027 1 1) (ymd 2027 3 30) = false := by decide

/-- Para 5.1: for a first hearing on Monday 7 June 2027, notice of
intention to intervene must be filed and served on or before Sunday 23 May
2027 (14 clear days); Monday 24 May is too late. -/
example : para5Timely ew (ymd 2027 6 7) (ymd 2027 5 23) ∧
    ¬ para5Timely ew (ymd 2027 6 7) (ymd 2027 5 24) := by decide

/-- The weekdays named above. -/
example : (ymd 2027 3 31).weekday = .wednesday ∧ (ymd 2027 3 30).weekday = .tuesday ∧
    (ymd 2027 6 7).weekday = .monday ∧ (ymd 2027 5 23).weekday = .sunday ∧
    (ymd 2027 5 24).weekday = .monday := by decide

end PD57C
end CPR
