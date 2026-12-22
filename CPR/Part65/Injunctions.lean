import CPR.Part65.Main

/-!
# CPR Part 65, Sections VI–IX (rr 65.31–65.55)

Drinking banning orders, parenting orders, injunctions under the Policing
and Crime Act 2009 and Part 1 of the Anti-social Behaviour, Crime and
Policing Act 2014, and respect orders under Part A1 of the 2014 Act.
r 65.1 and Sections I–V, the source notes and the list of differences
between justice.gov.uk and legislation.gov.uk are in `CPR/Part65/Main.lean`.
This file models the legislation.gov.uk text (up to date to 14 December
2026); Section IX was inserted with effect from 26 October 2026
(S.I. 2026/817).

| Rule | Subject | Status |
|---|---|---|
| r 65.31 | Section VI scope and interpretation | structural |
| r 65.32 | Authority a party: how to apply | formalised (`Part65.requiredVehicle`) |
| r 65.33 | Authority not a party | formalised (`Part65.requiredVehicle`) |
| r 65.34 | Joining a person | formalised (`Part65.JoinderApplication`) |
| r 65.35 | Evidence | formalised |
| r 65.36 | Interim drinking banning orders; without notice with permission | formalised |
| r 65.37 | Section VII scope | structural |
| r 65.38 | Applications for parenting orders | formalised (`Part65.requiredVehicle`, `noticeNorm`) |
| r 65.39 | Authority joined to proceedings | formalised |
| r 65.40 | Joining a parent; r 19.2 disapplied | formalised |
| r 65.41 | Evidence | formalised |
| r 65.42 | Section VIII scope | structural |
| r 65.43 | Applications for an injunction | formalised |
| r 65.44 | Power of arrest: separate paragraphs; police | formalised |
| r 65.45 | Variation or discharge | formalised |
| r 65.46 | Warrant of arrest | formalised |
| r 65.47 | Proceedings following arrest | formalised ((5) revoked 2018) |
| r 65.48 | Recognizance | formalised |
| r 65.49 | Power-of-arrest applications | formalised |
| r 65.50 | Section IX scope | structural |
| r 65.51 | Respect orders: general | formalised |
| r 65.52 | Respect orders on notice | formalised |
| r 65.53 | Respect orders without notice | formalised |
| r 65.54 | Service of respect orders | formalised |
| r 65.55 | Variation or discharge of respect orders | formalised |

Statutory context (not a rule): the remand limit in Sch 1 para 4 to the
2014 Act, which governs the remands on which r 65.48 operates.

## Points in the official text

* Contents entry for r 65.41 [QA part65-contents-r65-41]: legislation.gov.uk
  lists the Section VII evidence rule as "Evidence | Rule 56.41"; the rule is
  r 65.41 (`parentingEvidenceOk`). The slip is in S.I. 2007/2204, r 19(a), as
  made; justice.gov.uk has "Rule 65.41".
* r 65.42(2)(a) [QA r65-42-2-a]: legislation.gov.uk reads "“the 2009 Act”
  means the Policing and Crime Act 2009”; and", with a stray closing
  quotation mark (in S.I. 2014/2044 as made). Sub-paragraph (b), r 65.1(i)
  and r 65.50(2) spell the 2014 Act "Anti-Social Behaviour, Crime and
  Policing Act 2014", where its short title, as r 65.42(1) and r 65.50(1)
  print it, is "Anti-social Behaviour, Crime and Policing Act 2014".
  justice.gov.uk has no stray quotation mark (it prints the footnote number
  21 as a superscript after "2009") and the same spellings.
* r 65.43(2A) [QA r65-43-2a]: sub-paragraph (b) turns on the address where
  the defendant or the claimant "resides or carries on business", but the
  note to the paragraph, r 65.43(4)(a1)(iii)(aa) and PD 65 para 1.1(2) speak
  of the address "where the defendant resides or the conduct complained of
  occurred". Paragraphs (5) and (6)(a) also call the claim form of
  paragraphs (2)(a) and (3) "the application notice". See
  `injunctionMustSendOn`, `InjunctionApplication`.
* r 65.48(1)(c): see `RecognizanceTaker` [QA r65-48-1-c].
-/

namespace CPR
namespace Part65

open Date Part02

/-! ## Sections IV, VI and VII compared -/

/-- How strongly the rule prefers notice to the person against whom the
order is sought. -/
inductive NoticeNorm
  /-- "should normally be made on notice" (rr 65.22(3), 65.23(3), 65.24(2)(b),
  65.26(2), 65.32(3), 65.33(2)(b), 65.34(3), 65.36(2)). -/
  | should
  /-- "must normally be made on notice" (rr 65.38(3), 65.39(2)(b), 65.40(4)). -/
  | must
  deriving DecidableEq, Repr

/-- The norm by Section.

Modelling choice: neither form is an absolute requirement ("normally"); the
difference in wording is recorded, not given a different legal effect. -/
def noticeNorm : Section → Option NoticeNorm
  | .asbo | .drinkingBanning => some .should
  | .parenting => some .must
  | _ => none

/-- How a person is joined to the proceedings by the authority. -/
inductive JoinderRoute
  /-- rr 65.23(1)(a), 65.34(1)(a): in accordance with Section I of Part 19. -/
  | part19SectionI
  /-- r 65.40(1)–(2): in the same notice as the order application, r 19.2
  not applying. -/
  | sameNoticeOnly
  deriving DecidableEq, Repr

def joinderRoute : Section → Option JoinderRoute
  | .asbo | .drinkingBanning => some .part19SectionI
  | .parenting => some .sameNoticeOnly
  | _ => none

/-- r 65.40(2): only in parenting order proceedings is a person joined
without satisfying r 19.2. -/
theorem only_parenting_bypasses_19_2 (s : Section) :
    joinderRoute s = some .sameNoticeOnly ↔ s = .parenting := by
  cases s <;> simp [joinderRoute]

/-! ## Section VI (rr 65.31–65.36): drinking banning orders -/

/-- r 65.35: evidence for an order under s 4(7) VCRA 2006 must include
evidence of compliance with s 4(6) (consultation). It has the same structure
as r 65.25. -/
abbrev dboEvidenceOk (e : Evidence) : Prop := e.ok

/-- r 65.36(3): an interim drinking banning order application. -/
structure InterimDBO where
  /-- (1) made in accordance with Part 25. -/
  part25 : Bool
  /-- (3)(a) made without a copy of the application notice being served. -/
  withoutService : Bool
  /-- (3)(b) heard in the absence of the person against whom it is sought. -/
  heardInAbsence : Bool
  /-- The court's permission for (3)(a) or (b). -/
  permission : Bool
  deriving DecidableEq, Repr

abbrev InterimDBO.ok (i : InterimDBO) : Prop :=
  i.part25 = true ∧ ((i.withoutService = true ∨ i.heardInAbsence = true) → i.permission = true)

/-- r 65.36(3): an interim DBO application cannot be heard in the
defendant's absence without the court's permission. -/
theorem interim_dbo_absence_needs_permission (i : InterimDBO) (h : i.heardInAbsence = true)
    (hp : i.permission = false) : ¬ i.ok := by
  rintro ⟨-, h'⟩
  rw [h' (Or.inr h)] at hp; cases hp

/-! ## Section VII (rr 65.37–65.41): parenting orders -/

/-- r 65.40: an application to join a parent under s 26C(3) ASBA 2003. -/
structure ParentJoinder where
  /-- (1)(a) in the same application notice as the order application. -/
  sameNotice : Bool
  /-- (1)(b) as soon as possible after the grounds are considered met. -/
  asSoonAsPossible : Bool
  /-- (3)(a) reasons why the child's behaviour is material. -/
  statesMateriality : Bool
  /-- (3)(b) details of the behaviour alleged. -/
  detailsOfBehaviour : Bool
  /-- (2) whether the conditions of r 19.2 are met (irrelevant). -/
  r19_2Satisfied : Bool
  deriving DecidableEq, Repr

abbrev ParentJoinder.ok (p : ParentJoinder) : Prop :=
  p.sameNotice = true ∧ p.asSoonAsPossible = true ∧ p.statesMateriality = true
    ∧ p.detailsOfBehaviour = true

/-- r 65.40(2): failing r 19.2 does not defeat the joinder of a parent. -/
theorem parent_joinder_ignores_19_2 (p : ParentJoinder) (h : p.ok) :
    ({ p with r19_2Satisfied := false }).ok := h

/-- r 65.41: an application under ss 26A–26C must be accompanied by written
evidence (no consultation element, unlike rr 65.25 and 65.35). The
legislation.gov.uk contents table lists this rule as "Rule 56.41"
[QA part65-contents-r65-41]. -/
abbrev parentingEvidenceOk (writtenEvidence : Bool) : Prop := writtenEvidence = true

/-! ## Section VIII (rr 65.42–65.49): injunctions under the 2009 and 2014 Acts -/

/-- The Part 8 rules disapplied for without-notice applications
(r 65.43(4)(b), r 65.53(1)(b)–(c)). -/
inductive Disapplied
  | r8_3
  | r8_4
  | r8_5_2to6
  | r8_6_1
  | r8_7
  | r8_8
  | part20
  deriving DecidableEq, Repr

/-- r 65.43(4)(b). -/
def disapplied65_43 : List Disapplied := [.r8_3, .r8_4, .r8_5_2to6, .r8_6_1, .r8_7, .r8_8]

/-- r 65.53(1)(b)–(c). -/
def disapplied65_53 : List Disapplied := disapplied65_43 ++ [.part20]

/-- Every rule disapplied for a without-notice 2014 Act injunction application
is also disapplied for a without-notice respect order application, and for the
respect order application Part 20 is disapplied as well. -/
theorem respect_disapplies_more :
    (∀ x ∈ disapplied65_43, x ∈ disapplied65_53) ∧ Disapplied.part20 ∈ disapplied65_53
      ∧ Disapplied.part20 ∉ disapplied65_43 := by
  decide

/-- An application under r 65.43 for an injunction under Part 4 of the 2009
Act or Part 1 of the 2014 Act. -/
structure InjunctionApplication where
  cal : Calendar
  /-- (2)(a) made by claim form in accordance with PD 65. -/
  claimForm : Bool
  /-- (2)(c) supported by a witness statement filed with the claim form. -/
  witnessStatement : Bool
  /-- (2)(d) the statement about legal representation and legal aid
  (possibly without a means test). -/
  legalAidStatement : Bool
  /-- (3)(a) the matters required by r 8.2. -/
  r8_2Matters : Bool
  /-- (3)(b) the terms of the injunction applied for. -/
  terms : Bool
  withoutNotice : Bool
  /-- (4)(a) the witness statement states why notice has not been given. -/
  reasonsForNoNotice : Bool
  /-- (5) the application notice and witness statement served personally by
  the claimant on the defendant. -/
  servedPersonally : Bool
  servedOn : Option Date
  hearing : Date
  /-- Last day of the r 8.3 period for acknowledging service. -/
  aosDeadline : Date

namespace InjunctionApplication

/-- r 65.43(6): the application is listed before the r 8.3 time expires.

Modelling choice: "before the expiry of the time" covers a hearing on or
before the last day of the acknowledgment period. -/
abbrev listedEarly (a : InjunctionApplication) : Prop := a.hearing.num ≤ a.aosDeadline.num

/-- r 65.43(2)–(6): the application complies. -/
abbrev compliant (a : InjunctionApplication) : Prop :=
  a.claimForm = true ∧ a.witnessStatement = true ∧ a.legalAidStatement = true
    ∧ a.r8_2Matters = true ∧ a.terms = true
    ∧ (a.withoutNotice = true → a.reasonsForNoNotice = true)
    ∧ (a.withoutNotice = false →
        a.servedPersonally = true
          ∧ (a.listedEarly → ∃ d, a.servedOn = some d ∧ twoDaysBefore a.cal a.hearing d))

/-- r 65.43(2)(d): an application without the legal aid statement never
complies. -/
theorem needs_legal_aid_statement (a : InjunctionApplication) (h : a.legalAidStatement = false) :
    ¬ a.compliant := by
  rintro ⟨-, -, h', -⟩; rw [h] at h'; cases h'

/-- r 65.43(4)(a): the witness statement for a without-notice application
must state why notice has not been given. -/
theorem without_notice_needs_reasons (a : InjunctionApplication) (hw : a.withoutNotice = true)
    (hr : a.reasonsForNoNotice = false) : ¬ a.compliant := by
  rintro ⟨-, -, -, -, -, h, -⟩; rw [h hw] at hr; cases hr

/-- r 65.43(6)(a): an on-notice application listed early and served on the
day before the hearing does not comply. -/
theorem early_listing_day_before_fails (a : InjunctionApplication) (d : Date)
    (hw : a.withoutNotice = false) (he : a.listedEarly) (hs : a.servedOn = some d)
    (hd : d.num + 1 = a.hearing.num) : ¬ a.compliant := by
  rintro ⟨-, -, -, -, -, -, h⟩
  obtain ⟨d', hd', ht⟩ := (h hw).2 he
  rw [hs] at hd'; cases hd'
  exact day_before_never_enough a.cal a.hearing d hd ht

end InjunctionApplication

/-- r 65.43(6)(b): at an early-listed hearing the defendant may take part
whether or not they have acknowledged service. This agrees with Part 8: r 8.4
cannot prevent the defendant from taking part in a hearing inside the
acknowledgment period. -/
theorem early_listing_consistent_with_part8 (d : Part08.DefendantAtHearing)
    (h : d.hearing.num ≤ (Part08.aosDeadline d.claimFormServed).num) : d.mayTakePart :=
  Part08.DefendantAtHearing.no_r84_within_period d h

/-- r 65.43(2)(b), (2A), (4)(a1): the application may be made at any County
Court hearing centre. An on-notice application made at a centre serving
neither party's address is sent on (`Part65.mustSendOn`, with the same
modelling choice as r 65.28(2)); a without-notice application may be heard
where made and transferred at any stage.

[QA r65-43-2a] The test modelled is the one in r 65.43(2A)(b): the address
where the defendant or the claimant "resides or carries on business". The
note to (2A), r 65.43(4)(a1)(iii)(aa) and PD 65 para 1.1(2) instead refer to
the address "where the defendant resides or the conduct complained of
occurred". -/
def injunctionMustSendOn {Centre : Type} [DecidableEq Centre] (withoutNotice : Bool)
    (madeAt defendantCentre claimantCentre : Centre) : Bool :=
  !withoutNotice && mustSendOn madeAt defendantCentre claimantCentre

/-- r 65.43(4)(a1): a without-notice application is never compulsorily sent
on at issue. -/
theorem without_notice_heard_where_made {Centre : Type} [DecidableEq Centre] (m d c : Centre) :
    injunctionMustSendOn true m d c = false := rfl

/-- r 65.44: an injunction containing provisions with a power of arrest
attached ("relevant provisions"). -/
structure ArrestProvisions where
  /-- (2)(a) each relevant provision in a separate paragraph. -/
  separateParagraphs : Bool
  grantedWithoutNotice : Bool
  defendantServedOn : Option Date
  /-- (2)(b) the day a copy is delivered to a police station for the area of
  the conduct. -/
  deliveredToPoliceOn : Option Date
  deriving DecidableEq, Repr

/-- r 65.44(2)–(3).

Modelling choice: time is tracked in days, so delivery on the day of
service is treated as delivery after service. -/
abbrev ArrestProvisions.ok (p : ArrestProvisions) : Prop :=
  p.separateParagraphs = true ∧ p.deliveredToPoliceOn.isSome = true
    ∧ (p.grantedWithoutNotice = true →
        ∀ x, p.deliveredToPoliceOn = some x →
          ∃ s, p.defendantServedOn = some s ∧ s.num ≤ x.num)

/-- r 65.44(3): after a without-notice injunction, the copy may not be
delivered to the police before the defendant is served. -/
theorem no_police_copy_before_service (p : ArrestProvisions) (x s : Date)
    (hw : p.grantedWithoutNotice = true) (hx : p.deliveredToPoliceOn = some x)
    (hs : p.defendantServedOn = some s) (hlt : x.num < s.num) : ¬ p.ok := by
  rintro ⟨-, -, h⟩
  obtain ⟨s', hs', hle⟩ := h hw x hx
  rw [hs] at hs'; cases hs'; omega

/-- r 65.44(3): nor may it be delivered to the police if the defendant has
not been served at all. -/
theorem no_police_copy_unserved (p : ArrestProvisions) (x : Date)
    (hw : p.grantedWithoutNotice = true) (hx : p.deliveredToPoliceOn = some x)
    (hs : p.defendantServedOn = none) : ¬ p.ok := by
  rintro ⟨-, -, h⟩
  obtain ⟨s', hs', -⟩ := h hw x hx
  rw [hs] at hs'; cases hs'

/-- r 65.44(4): on variation or discharge of a relevant provision the
claimant must immediately inform the police station and deliver a copy of
the order. -/
structure VariationNotice where
  informedImmediately : Bool
  copyDelivered : Bool
  deriving DecidableEq, Repr

abbrev VariationNotice.ok (v : VariationNotice) : Prop :=
  v.informedImmediately = true ∧ v.copyDelivered = true

/-- r 65.45(2): who may apply without notice to vary or discharge.

Modelling choice: r 65.45(2) confers the without-notice option on the
claimant only; any other applicant needs authority elsewhere (r 23.4(2)). -/
def withoutNoticeBy65_45 (applicantIsClaimant : Bool) : Bool := applicantIsClaimant

/-- r 65.45: an application to vary or discharge. -/
abbrev variationApplicationOk (part23 withoutNotice reasonsStated : Bool) : Prop :=
  part23 = true ∧ (withoutNotice = true → reasonsStated = true)

/-- r 65.46(2): the evidence of the grounds for a warrant of arrest. -/
inductive WarrantEvidence
  /-- (2)(a) an affidavit filed with the application notice. -/
  | affidavit
  /-- (2)(b) oral evidence at the hearing; (3) a written record of it must
  be served on the person at the time of arrest. -/
  | oral (writtenRecordServedAtArrest : Bool)
  deriving DecidableEq, Repr

def WarrantEvidence.ok : WarrantEvidence → Bool
  | .affidavit => true
  | .oral r => r

/-- r 65.46(1): a warrant application is made under Part 23, may be made
without notice, and needs evidence in one of the two forms. -/
abbrev warrantApplicationOk (part23 : Bool) (e : WarrantEvidence) : Prop :=
  part23 = true ∧ e.ok = true

/-- r 65.46(3): oral evidence without a written record served at arrest is
not enough. -/
theorem oral_without_record_fails (p : Bool) : ¬ warrantApplicationOk p (.oral false) := by
  rintro ⟨-, h⟩; cases h

/-- r 65.47(3)(a): the 28-day period has lapsed (the matter was not dealt
with within it). -/
abbrev Adjournment.lapsed (a : Adjournment) : Prop :=
  ¬ withinDaysAfter a.cal 28 a.appearance a.dealtWith

/-- r 65.47(4): a contempt application may be issued whether or not the
arrested person was dealt with in time. -/
abbrev contemptApplicationMayIssue (_a : Adjournment) : Prop := True

/-- r 65.47(4): the lapse of the r 65.47(3)(a) period does not prevent a
contempt application. -/
theorem contempt_survives_lapse (a : Adjournment) (_h : a.lapsed) :
    contemptApplicationMayIssue a := trivial

/-- r 65.47(3)(a) as a date: when the period has lapsed, the matter was dealt
with more than 28 days after the appearance (or before it). -/
theorem lapsed_iff (a : Adjournment) :
    a.lapsed ↔ ¬ (a.appearance.num ≤ a.dealtWith.num ∧ a.dealtWith.num ≤ a.appearance.num + 28) := by
  unfold Adjournment.lapsed
  rw [withinDaysAfter_long a.cal (by decide)]

/-- r 65.48(1): who may take a recognizance whose amount the court has fixed
(para 2(2)(b) Sch 5 to the 2009 Act, para 2(3)(b) Sch 1 to the 2014 Act).
legislation.gov.uk reads "(c) a justices' [legal adviser]" (S.I. 2020/100,
Sch para 5(3), from 6 April 2020); justice.gov.uk still reads "a justices'
clerk" [QA r65-48-1-c]. -/
inductive RecognizanceTaker
  | judge
  | justiceOfThePeace
  | justicesLegalAdviser
  | policeOfficer (inspectorOrAbove inChargeOfStation : Bool)
  | prisonGovernorOrKeeper
  deriving DecidableEq, Repr

/-- r 65.48(1)(a)–(e). -/
def RecognizanceTaker.mayTake (inCustody : Bool) : RecognizanceTaker → Bool
  | .policeOfficer i c => i || c
  | .prisonGovernorOrKeeper => inCustody
  | _ => true

/-- r 65.48(1)(d): a constable below inspector who is not in charge of a
station cannot take the recognizance. -/
theorem junior_officer_cannot (b : Bool) : (RecognizanceTaker.policeOfficer false false).mayTake b = false :=
  rfl

/-- r 65.48(1)(e): a prison governor may act only where the arrested person
is in custody. -/
theorem governor_only_in_custody :
    RecognizanceTaker.prisonGovernorOrKeeper.mayTake false = false := rfl

/-- r 65.48(2): the custodian must release the applicant for bail once
satisfied that the recognizances have been taken. -/
abbrev mustRelease (satisfiedRecognizancesTaken : Bool) : Prop := satisfiedRecognizancesTaken = true

/-! ### Statutory context: remand under Sch 1 to the 2014 Act

Not a rule of the CPR. The old CPR remand limit (r 65.47(5)) was revoked
in 2018; the limit is now found only in statute. For the 2014 Act,
Sch 1 para 4(1) forbids a remand "for a period exceeding 8 clear days" unless
para 5 (medical report) or para 6 (mental health) applies, or the person is
remanded on bail and both that person and the applicant for the injunction
consent; para 7(5) disapplies the limit to further remand of a person unable
through illness or accident to appear. Para 4(2) permits committal to the
custody of a constable only for a remand of not more than 3 clear days. -/

inductive RemandKind
  | custody
  | bail
  deriving DecidableEq, Repr

structure Remand where
  kind : RemandKind
  remandedOn : Date
  /-- The day the person is to be brought back before the court. -/
  returnDate : Date
  /-- Sch 1 para 5 or 6 applies. -/
  medicalOrMentalHealth : Bool
  /-- Sch 1 para 7: further remand in absence through illness or accident. -/
  illnessFurtherRemand : Bool
  personConsents : Bool
  applicantConsents : Bool
  deriving DecidableEq, Repr

namespace Remand

/-- The clear days of the remand.

Modelling choice: "clear days" in the statute is read as in r 2.8(3) (the
first and last days excluded, every day counting), i.e. `Part02.clearDays`
for a period over 5 days; the calendar is then irrelevant. -/
def clear (r : Remand) : Nat := clearDays Calendar.noHolidays 8 r.remandedOn r.returnDate

theorem clear_eq (r : Remand) : r.clear = r.returnDate.num - r.remandedOn.num - 1 :=
  clearDays_long _ (by decide) _ _

/-- Sch 1 para 4(1) to the 2014 Act: the 8-clear-day limit and its exceptions.

Modelling choice: only the para 4(1) limit is tested. Where para 5 applies,
para 5(2)–(3) set their own limits (an adjournment of not more than 3 weeks
at a time in custody, 4 weeks on bail), and para 6 imports the limits of
s 35(4)–(10) Mental Health Act 1983; those limits are not modelled, so a
remand to which para 5 or 6 applies always satisfies this predicate. -/
abbrev lawful (r : Remand) : Prop :=
  r.clear ≤ 8 ∨ r.medicalOrMentalHealth = true ∨ r.illnessFurtherRemand = true
    ∨ (r.kind = .bail ∧ r.personConsents = true ∧ r.applicantConsents = true)

/-- A remand of not more than 8 clear days is lawful, so the return date may
be up to 9 days after the remand. -/
theorem within_eight_clear_days (r : Remand) (h : r.returnDate.num ≤ r.remandedOn.num + 9) :
    r.lawful := by
  left; rw [clear_eq]; omega

/-- Sch 1 para 4(1): a remand **in custody** cannot exceed 8 clear days by
consent, however many parties consent (absent paras 5–7), so the return date
must be within 9 days. -/
theorem custody_consent_irrelevant (r : Remand) (hk : r.kind = .custody)
    (hm : r.medicalOrMentalHealth = false) (hi : r.illnessFurtherRemand = false) :
    r.lawful ↔ r.returnDate.num ≤ r.remandedOn.num + 9 := by
  constructor
  · rintro (h | h | h | ⟨h, -⟩)
    · rw [clear_eq] at h; omega
    · rw [hm] at h; cases h
    · rw [hi] at h; cases h
    · rw [hk] at h; cases h
  · exact within_eight_clear_days r

/-- A longer remand on bail needs the consent of *both* the person and the
applicant for the injunction. -/
theorem long_bail_needs_both (r : Remand) (hm : r.medicalOrMentalHealth = false)
    (hi : r.illnessFurtherRemand = false) (hlong : r.remandedOn.num + 9 < r.returnDate.num)
    (h : r.lawful) : r.kind = .bail ∧ r.personConsents = true ∧ r.applicantConsents = true := by
  rcases h with h | h | h | h
  · rw [clear_eq] at h; omega
  · rw [hm] at h; cases h
  · rw [hi] at h; cases h
  · exact h

/-- Sch 1 para 4(2): committal to the custody of a constable. -/
abbrev constableCustodyOk (r : Remand) : Prop := r.kind = .custody ∧ r.clear ≤ 3

end Remand

/-- r 65.49(1): the vehicles available for an application under ss 34/39
of the 2009 Act or ss 5/6 of the 2014 Act including a power of arrest:
claim form or Part 23 application only (contrast r 65.9(1)). -/
def vehicleOk65_49 : Vehicle659 → Bool
  | .claimForm | .part23Application => true
  | _ => false

/-- An acknowledgment of service may carry a local authority's application
under r 65.9 but not an application under r 65.49. -/
theorem aos_vehicle_contrast :
    Vehicle659.acknowledgmentOfService.ok = true ∧ vehicleOk65_49 .acknowledgmentOfService = false :=
  ⟨rfl, rfl⟩

/-- r 65.49(2)–(3): written evidence; an on-notice application is served
personally with the evidence not less than 2 days before the hearing. -/
abbrev arrestApplication49Ok (cal : Calendar) (v : Vehicle659) (writtenEvidence onNotice
    servedPersonally : Bool) (servedOn : Option Date) (hearing : Date) : Prop :=
  vehicleOk65_49 v = true ∧ writtenEvidence = true
    ∧ (onNotice = true → servedPersonally = true ∧ ∃ d, servedOn = some d ∧ twoDaysBefore cal hearing d)

/-! ## Section IX (rr 65.50–65.55): respect orders -/

/-- r 65.51: an application for a respect order under Part A1 of the 2014
Act (Part 8, as modified by rr 65.51–65.53 and PD 65). -/
structure RespectApplication (Centre : Type) where
  /-- (2)(a) by claim form in accordance with PD 65. -/
  claimForm : Bool
  madeInCountyCourt : Bool
  madeAt : Centre
  /-- The centre serving the address where the defendant resides or carries
  on business. -/
  defendantCentre : Centre
  /-- The centre serving the area in which the conduct took place. -/
  conductCentre : Centre
  /-- (2)(c) witness statement filed with the claim form. -/
  witnessStatement : Bool
  /-- (2)(d) the legal representation and legal aid statement. -/
  legalAidStatement : Bool
  /-- (2)(e) statement that the s K1 notification requirements have been
  met (and who was notified), or that no notice was required. -/
  notificationStatement : Bool
  /-- (3)(a) r 8.2 matters. -/
  r8_2Matters : Bool
  /-- (3)(b) terms of the order sought. -/
  terms : Bool
  /-- (3)(c) accompanied by a draft order. -/
  draftOrder : Bool

namespace RespectApplication

variable {Centre : Type} [DecidableEq Centre]

/-- r 65.51(2)(b): in the County Court, the application must be made at
the centre for the defendant's address or for the conduct area. -/
def venueOk (a : RespectApplication Centre) : Bool :=
  !a.madeInCountyCourt || a.madeAt == a.defendantCentre || a.madeAt == a.conductCentre

abbrev compliant (a : RespectApplication Centre) : Prop :=
  a.claimForm = true ∧ a.venueOk = true ∧ a.witnessStatement = true ∧ a.legalAidStatement = true
    ∧ a.notificationStatement = true ∧ a.r8_2Matters = true ∧ a.terms = true
    ∧ a.draftOrder = true

/-- r 65.51(2)(b): a respect order application made at a County Court
hearing centre unconnected with the defendant's address or the conduct never
complies, although a 2014 Act injunction application may be made at any
hearing centre (r 65.43(2)(b)). -/
theorem wrong_centre_fails (a : RespectApplication Centre) (hc : a.madeInCountyCourt = true)
    (hd : a.madeAt ≠ a.defendantCentre) (hk : a.madeAt ≠ a.conductCentre) : ¬ a.compliant := by
  rintro ⟨-, hv, -⟩
  simp [venueOk, hc, hd, hk] at hv

end RespectApplication

/-- r 65.52–65.53: the papers to be served personally on the defendant. -/
structure RespectService where
  cal : Calendar
  withoutNotice : Bool
  claimForm : Bool
  witnessStatement : Bool
  draftOrder : Bool
  noticeOfFirstHearing : Bool
  /-- r 65.53(2): any order made on the without-notice application. -/
  anyOrderMade : Bool
  personally : Bool
  servedOn : Option Date
  hearing : Date
  aosDeadline : Date
  /-- r 65.53(1)(a): reasons for not giving notice in the witness statement. -/
  reasonsForNoNotice : Bool

namespace RespectService

/-- rr 65.52–65.53. On an application on notice, the claim form, witness
statement, draft order and notice of the first hearing are served personally,
and, if the hearing is listed before the r 8.3 time expires, at least 2 days
before the hearing. On an application without notice, the witness statement
gives the reasons for not giving notice; once the without-notice aspect is
determined, the same papers and any order made are served personally.

Modelling choice: r 65.53(2) requires service of "any draft order, any order
made and any notice of the first hearing that the defendant may attend",
i.e. such of them as exist. The fields `draftOrder`, `noticeOfFirstHearing`
and (without notice) `anyOrderMade` are to be read as "served, or there is
none to serve". -/
abbrev ok (s : RespectService) : Prop :=
  s.claimForm = true ∧ s.witnessStatement = true ∧ s.draftOrder = true
    ∧ s.noticeOfFirstHearing = true ∧ s.personally = true
    ∧ (s.withoutNotice = true → s.reasonsForNoNotice = true ∧ s.anyOrderMade = true)
    ∧ (s.withoutNotice = false → s.hearing.num ≤ s.aosDeadline.num →
        ∃ d, s.servedOn = some d ∧ twoDaysBefore s.cal s.hearing d)

/-- r 65.52(1), r 65.53(2): service other than personally never suffices. -/
theorem must_be_personal (s : RespectService) (h : s.personally = false) : ¬ s.ok := by
  rintro ⟨-, -, -, -, h', -⟩; rw [h] at h'; cases h'

end RespectService

/-- r 65.54 (and r 65.55(2)(b)): serving a respect order (or interim
respect order, or a variation or discharge order) and notifying the police
and any supervisor. -/
structure OrderNotification where
  servedPersonallyOn : Option Date
  /-- The day a copy of the order and a certificate of service go to the
  police station (and any supervisor under s D1(1)). -/
  deliveredOn : Option Date
  withCertificateOfService : Bool
  deriving DecidableEq, Repr

/-- rr 65.54, 65.55(2)(b): delivery follows personal service and carries
a certificate of service.

Modelling choice: time is tracked in days only, so delivery on the day of
service counts as "after service". "As soon as practicable" is not given a fixed length. -/
abbrev OrderNotification.ok (n : OrderNotification) : Prop :=
  n.withCertificateOfService = true
    ∧ ∃ s d, n.servedPersonallyOn = some s ∧ n.deliveredOn = some d ∧ s.num ≤ d.num

/-- r 65.54(b): the police cannot be sent the order before the defendant has
been served (the certificate of service could not exist). -/
theorem no_delivery_before_service (n : OrderNotification) (s d : Date)
    (hs : n.servedPersonallyOn = some s) (hd : n.deliveredOn = some d) (hlt : d.num < s.num) :
    ¬ n.ok := by
  rintro ⟨-, s', d', hs', hd', hle⟩
  rw [hs] at hs'; rw [hd] at hd'; cases hs'; cases hd'; omega

/-- r 65.55(2)(a): on a variation or discharge order the defendant, police
station and supervisor must be informed immediately, before the formal
service and delivery of r 65.55(2)(b). -/
abbrev variation65_55Ok (informedImmediately : Bool) (n : OrderNotification) : Prop :=
  informedImmediately = true ∧ n.ok

/-! ## Examples -/

section Examples

private def ymd := Date.ofYMD

/-- A 2014 Act injunction application listed for Friday 18 December 2026,
within the acknowledgment period, and served on Tuesday 15 December is served
in time. -/
private def inj (served : Date) : InjunctionApplication :=
  { cal := Calendar.englandWales, claimForm := true, witnessStatement := true,
    legalAidStatement := true, r8_2Matters := true, terms := true, withoutNotice := false,
    reasonsForNoNotice := false, servedPersonally := true, servedOn := some served,
    hearing := ymd 2026 12 18, aosDeadline := ymd 2026 12 29 }

example : (inj (ymd 2026 12 15)).compliant := by decide
example : ¬ (inj (ymd 2026 12 16)).compliant := by decide

/-- A person remanded in custody on Friday 4 December 2026 must be brought
back by Sunday 13 December at the latest (8 clear days, 5–12 December),
whatever the consents. -/
private def remand (ret : Date) (k : RemandKind) (consents : Bool) : Remand :=
  ⟨k, ymd 2026 12 4, ret, false, false, consents, consents⟩

example : (remand (ymd 2026 12 13) .custody false).lawful := by decide
example : ¬ (remand (ymd 2026 12 14) .custody true).lawful := by decide
example : (remand (ymd 2026 12 30) .bail true).lawful := by decide
example : ¬ (remand (ymd 2026 12 30) .bail false).lawful := by decide

end Examples

end Part65
end CPR
