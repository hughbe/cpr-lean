import CPR.Part02.Time
import CPR.Part13.Main

/-!
# CPR Part 39: Miscellaneous Provisions relating to Hearings

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/39>
(the definitive text, up to date to 13 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part39>
(page "Updated: Sunday, 1 October 2023").

| Rule | Subject | Status |
|---|---|---|
| r 39.1 | Interpretation ("hearing", "judge"); subject to r 62.10 | formalised (definition of hearing as a predicate) |
| r 39.2 | Hearings in public; exhaustive grounds for privacy; anonymity; publication of orders | formalised; (2A), reasonable steps to ensure that hearings are of an open and public character, is not modelled |
| r 39.3 | Failure to attend the trial: strike out, restoration, setting aside | formalised |
| r 39.4 | Timetable for trial fixed in consultation with the parties | structural |
| r 39.5 | Trial bundles: contents; filing 3 to 7 days before trial | formalised |
| r 39.6 | Representation at trial of companies by an employee | formalised |
| r 39.7 | Impounded documents | formalised |
| r 39.8 | Communications with the court | formalised |
| r 39.9 | Recording and transcription of proceedings | formalised |
| r 39.10 | Discontinuance and settlement after a trial date or window is fixed | structural |

Counts: 8 formalised, 0 partial, 2 structural, 0 omitted.

The time limit in r 39.5(2) uses `CPR.Part02.Time`: the 3-day lower bound
is a period of 5 days or less, so by r 2.8(4) weekends, bank holidays,
Christmas Day and Good Friday do not count; the 7-day upper bound counts
every day.

## Source check

The legislation.gov.uk text,
<https://www.legislation.gov.uk/uksi/1998/3132/part/39>, is "up to date with
all changes known to be in force on or before 13 December 2026"; the only
outstanding changes listed are rr 77.1A(c) and 77.2A, S.I. 2026/97, outside
this Part. The last amendments recorded are those of 1 October 2023; there
is no 2024–2026 amendment to r 39.2 or any other rule of Part 39 (no
open-justice change in force on or before that date). Differences from the
justice.gov.uk page (1 October 2023):

* [QA r39-2-4] r 39.2(4): the court must order non-disclosure of the
  identity of any person if necessary "in order to protect the interests of
  any person" (substituted by S.I. 2023/788 r 21(2)); the justice.gov.uk page
  reads "of that person" and prints the paragraph number as "4)". The
  person protected need not be the person whose identity is withheld. The
  `AnonymityApplication` docstrings follow legislation.gov.uk.
* [QA r39-4] r 39.4: legislation.gov.uk reads "rule 28.5 (fixing or
  confirming the trial date and giving directions ...) or rule 29.8 (setting
  a trial timetable and ...confirming the trial date or week—multi-track)",
  the words omitted being "—fast track" (S.I. 2023/572 r 13(b)) and "fixing
  or" (S.I. 2013/1974 r 16). The justice.gov.uk page has "fixing or" in the
  r 29.8 parenthetical and not in the r 28.5 one. The cross-references
  (rr 28.5, 29.8) are the same on both sites. No effect on the model.
* [QA b3-part39] justice.gov.uk prints `”.` after r 39.10(2), "(opens in a
  new tab)" after "www.judiciary.uk" in r 39.2(5), and a footnote marker
  after "Contempt of Court Act 1981" in r 39.9(2).

## Points in the official text

The same on both sites:

* [QA r39-1-1-a] r 39.1(1)(a) defines "hearing" as an occasion "at which a
  person is, or has the right be, heard" ("to" missing; S.I. 2023/788
  r 21(1)). See `Occasion.isHearing`.
* [QA r39-9-4] r 39.9(4) refers to a hearing "held in private under rule
  39(2)". There is no "rule 39"; the power to sit in private is r 39.2(3).
  See `TranscriptRequest.entitled` and `literal_r39_9_4_never_applies`.
-/

namespace CPR
namespace Part39

open Date Part02

/-! ## r 39.1: interpretation -/

/-- How a person may be heard (r 39.1(1)(a)). -/
inductive Medium
  | inPerson
  | telephone
  | video
  /-- "any other means which permits simultaneous communication". -/
  | otherSimultaneous
  /-- A medium that does not permit simultaneous communication (e.g. written
  submissions only). -/
  | nonSimultaneous
  deriving DecidableEq, Repr

def Medium.simultaneous : Medium → Bool
  | .nonSimultaneous => false
  | _ => true

/-- An occasion before a judge. -/
structure Occasion where
  /-- An interim or final decision "is or may be made by a judge" on the occasion. -/
  judgeDecides : Bool
  /-- How any person is, or is entitled to be, heard (empty if no-one is). -/
  personsHeardBy : List Medium
  deriving Repr

/-- r 39.1(1)(a) "hearing": a decision "is or may be made by a judge", and a
person "is, or has the right be, heard" by a "means which permits
simultaneous communication".

[QA r39-1-1-a] The definition lacks "to" before "be, heard"; the model
reads "has the right to be, heard". -/
abbrev Occasion.isHearing (o : Occasion) : Prop :=
  o.judgeDecides = true ∧ o.personsHeardBy.any Medium.simultaneous = true

/-- A decision on the papers, where no-one is entitled to be heard, is not a
"hearing", so Part 39 (including the public-hearing rule) does not apply. -/
theorem paper_decision_not_hearing (o : Occasion) (h : o.personsHeardBy = []) :
    ¬ o.isHearing := by
  simp [Occasion.isHearing, h]

example : (Occasion.mk true [.video]).isHearing := by decide

/-- r 39.1(2): this Part is subject to r 62.10 (arbitration claims). -/
def subjectTo : String := "r 62.10"

/-! ## r 39.2: hearings in public -/

/-- The exhaustive grounds of r 39.2(3)(a)–(g). -/
structure PrivacyGrounds where
  /-- (a) publicity would defeat the object of the hearing. -/
  publicityDefeatsObject : Bool
  /-- (b) it involves matters relating to national security. -/
  nationalSecurity : Bool
  /-- (c) it involves confidential information (including information
  relating to personal financial matters) and publicity would damage that
  confidentiality. -/
  confidentialInformation : Bool
  /-- (d) privacy is necessary to protect the interests of any child or
  protected party. -/
  protectChildOrProtectedParty : Bool
  /-- (e) it is a hearing of an application made without notice and it would
  be unjust to any respondent for there to be a public hearing. -/
  withoutNoticeUnjust : Bool
  /-- (f) it involves uncontentious matters arising in the administration of
  trusts or of a deceased person's estate. -/
  uncontentiousTrustsOrEstates : Bool
  /-- (g) the court for any other reason considers this to be necessary to
  secure the proper administration of justice. -/
  otherNecessity : Bool
  deriving Repr, DecidableEq

def PrivacyGrounds.any (g : PrivacyGrounds) : Bool :=
  g.publicityDefeatsObject || g.nationalSecurity || g.confidentialInformation
    || g.protectChildOrProtectedParty || g.withoutNoticeUnjust
    || g.uncontentiousTrustsOrEstates || g.otherNecessity

def PrivacyGrounds.none : PrivacyGrounds := ⟨false, false, false, false, false, false, false⟩

/-- One part of a hearing, as the court sees it when deciding whether to sit
in private. r 39.2(3) works "to the extent" necessary, so each part of a
hearing is assessed separately. -/
structure HearingPart where
  /-- The r 39.2(3) grounds of which the court is satisfied. -/
  grounds : PrivacyGrounds
  /-- r 39.2(3): the court is satisfied that it is *necessary* to sit in
  private to secure the proper administration of justice. -/
  privacyNecessary : Bool
  /-- r 39.2(1): whether the parties consent to a private hearing. Irrelevant
  to the test. -/
  partiesConsent : Bool
  /-- r 39.2(2): the court has considered any duty to protect, or have regard
  to, a right to freedom of expression which may be affected. -/
  consideredFreedomOfExpression : Bool
  deriving Repr

namespace HearingPart

/-- **r 39.2(3)**: the part must be held in private if, and only if, the
court is satisfied of one or more of grounds (a)–(g) *and* that privacy is
necessary to secure the proper administration of justice. -/
abbrev mustBePrivate (h : HearingPart) : Prop :=
  h.grounds.any = true ∧ h.privacyNecessary = true

/-- r 39.2(1), (2): a decision to sit in private is properly made only where
the r 39.2(3) test is met and the court has considered freedom of
expression. -/
abbrev privacyProperlyOrdered (h : HearingPart) : Prop :=
  h.mustBePrivate ∧ h.consideredFreedomOfExpression = true

/-- r 39.2(1): otherwise the hearing is in public. -/
abbrev inPublic (h : HearingPart) : Prop := ¬ h.mustBePrivate

/-- r 39.2(1): consent of the parties neither creates nor removes a ground
for privacy. -/
theorem consent_irrelevant (h : HearingPart) (b : Bool) :
    { h with partiesConsent := b }.mustBePrivate ↔ h.mustBePrivate := Iff.rfl

/-- The r 39.2(3) list is exhaustive: with none of grounds (a)–(g), the
hearing is in public however strongly the parties want privacy. -/
theorem no_ground_public (h : HearingPart) (hg : h.grounds = PrivacyGrounds.none) :
    h.inPublic := by
  rintro ⟨h1, -⟩
  simp [hg, PrivacyGrounds.none, PrivacyGrounds.any] at h1

/-- A ground alone is not enough: the necessity test must also be met (e.g.
confidential information that could be protected by other means). -/
theorem ground_without_necessity_public (h : HearingPart)
    (hn : h.privacyNecessary = false) : h.inPublic := by
  rintro ⟨-, h2⟩
  simp [hn] at h2

/-- Where national security is engaged and privacy is necessary, the court
must sit in private. -/
theorem national_security_private (h : HearingPart) (hs : h.grounds.nationalSecurity = true)
    (hn : h.privacyNecessary = true) : h.mustBePrivate :=
  ⟨by simp [PrivacyGrounds.any, hs], hn⟩

end HearingPart

/-- r 39.2(3) "to the extent": the parts of a hearing to be heard in private.
Every other part is heard in public. -/
def privateParts (ps : List HearingPart) : List HearingPart :=
  ps.filter (fun p => decide p.mustBePrivate)

/-- Privacy is confined to the parts that meet the test: a part that does
not meet it is never among the private parts, whatever the other parts. -/
theorem privacy_confined (ps : List HearingPart) (p : HearingPart) (hp : p.inPublic) :
    p ∉ privateParts ps := by
  intro hm
  exact hp (of_decide_eq_true (List.mem_filter.mp hm).2)

/-- r 39.2(4): non-disclosure of the identity of any person (the first
"person" in the paragraph was substituted by S.I. 2022/101 r 11).

[QA r39-2-4] Since S.I. 2023/788 r 21(2) the interests to be protected are
those of "any person", not only of the person whose identity is in issue
(the justice.gov.uk page still reads "that person"). -/
structure AnonymityApplication where
  /-- Non-disclosure is necessary to secure the proper administration of
  justice. -/
  necessaryForJustice : Bool
  /-- Non-disclosure is necessary to protect the interests of any person
  (the person whose identity is withheld or anyone else). -/
  necessaryToProtectInterests : Bool
  deriving Repr

/-- **r 39.2(4)**: the court must order non-disclosure if, and only if, it
considers it necessary both to secure the proper administration of justice
and to protect the interests of any person. -/
abbrev AnonymityApplication.mustOrder (a : AnonymityApplication) : Prop :=
  a.necessaryForJustice = true ∧ a.necessaryToProtectInterests = true

theorem anonymity_needs_both (a : AnonymityApplication)
    (h : a.necessaryForJustice = false ∨ a.necessaryToProtectInterests = false) :
    ¬ a.mustOrder := by
  rintro ⟨h1, h2⟩
  rcases h with h | h <;> simp_all

/-- r 39.2(5): an order under r 39.2(3) or (4). -/
structure PrivacyOrder where
  /-- The court directed that the order need not be published. -/
  courtDirectedOtherwise : Bool
  deriving Repr

/-- r 39.2(5): unless the court otherwise directs, a copy of the order must
be published on the Judiciary of England and Wales website. -/
def PrivacyOrder.mustPublish (o : PrivacyOrder) : Bool := !o.courtDirectedOtherwise

/-- r 39.2(5): any non-party may apply to attend the hearing and make
submissions, or to set aside or vary the order. Structural: the power to
apply exists for every non-party. -/
inductive NonPartyApplication
  | attendAndMakeSubmissions
  | setAsideOrVary
  deriving DecidableEq, Repr

/-! ## r 39.3: failure to attend the trial -/

/-- Who attended the trial. -/
structure Attendance where
  claimantAttended : Bool
  defendantAttended : Bool
  deriving Repr, DecidableEq

/-- The strike-out orders of r 39.3(1). -/
inductive StrikeOut
  /-- (a) where no party attends: the whole of the proceedings. -/
  | wholeProceedings
  /-- (b) where the claimant does not attend: the claim and any defence to
  counterclaim. -/
  | claimAndDefenceToCounterclaim
  /-- (c) where a defendant does not attend: the defence or counterclaim
  (or both). -/
  | defenceOrCounterclaim
  deriving DecidableEq, Repr

/-- r 39.3(1): the court may proceed with a trial in the absence of a party;
this power is unconditional. -/
abbrev mayProceedInAbsence (_ : Attendance) : Prop := True

/-- r 39.3(1)(a)–(c): when each strike-out power exists. -/
abbrev mayStrikeOut (a : Attendance) : StrikeOut → Prop
  | .wholeProceedings => a.claimantAttended = false ∧ a.defendantAttended = false
  | .claimAndDefenceToCounterclaim => a.claimantAttended = false
  | .defenceOrCounterclaim => a.defendantAttended = false

instance (a : Attendance) (s : StrikeOut) : Decidable (mayStrikeOut a s) := by
  cases s <;> unfold mayStrikeOut <;> infer_instance

/-- If everyone attends, r 39.3 gives no power to strike anything out. -/
theorem all_attend_no_strike_out (a : Attendance) (hc : a.claimantAttended = true)
    (hd : a.defendantAttended = true) (s : StrikeOut) : ¬ mayStrikeOut a s := by
  cases s <;> simp [mayStrikeOut, hc, hd]

/-- A claimant who attends cannot have the claim struck out under r 39.3,
even if the defendant is absent. -/
theorem attending_claimant_keeps_claim (a : Attendance) (hc : a.claimantAttended = true) :
    ¬ mayStrikeOut a .claimAndDefenceToCounterclaim := by
  simp [mayStrikeOut, hc]

/-- What the application seeks. -/
inductive Relief
  /-- r 39.3(2): restoration of proceedings, or part, struck out under r 39.3. -/
  | restore
  /-- r 39.3(3): setting aside a judgment or order given against a party who
  failed to attend. -/
  | setAside
  deriving DecidableEq, Repr

/-- An application under r 39.3(2) or (3). -/
structure Application where
  relief : Relief
  /-- The applicant is a party who failed to attend the trial. For relief
  `setAside` this must be so (r 39.3(3)). -/
  applicantFailedToAttend : Bool
  /-- r 39.3(3): the judgment or order was given or made against the
  applicant in their absence (relevant to `setAside`). -/
  judgmentAgainstApplicantInAbsence : Bool
  /-- r 39.3(4): the application is supported by evidence. -/
  supportedByEvidence : Bool
  /-- r 39.3(5)(a): the applicant acted promptly on finding out that the
  court had exercised its power to strike out or enter judgment or make an
  order against them. -/
  actedPromptly : Bool
  /-- r 39.3(5)(b): the applicant had a good reason for not attending. -/
  goodReasonForAbsence : Bool
  /-- r 39.3(5)(c): the applicant has a reasonable prospect of success at
  the trial. -/
  reasonableProspect : Bool
  deriving Repr, DecidableEq

namespace Application

/-- The three cumulative conditions of r 39.3(5). -/
abbrev threeConditions (a : Application) : Prop :=
  a.actedPromptly = true ∧ a.goodReasonForAbsence = true ∧ a.reasonableProspect = true

/-- r 39.3(3): the application is one the rule permits. -/
abbrev withinRule (a : Application) : Prop :=
  match a.relief with
  | .restore => True
  | .setAside => a.applicantFailedToAttend = true ∧ a.judgmentAgainstApplicantInAbsence = true

instance (a : Application) : Decidable a.withinRule := by
  unfold withinRule; split <;> infer_instance

/-- **r 39.3(4), (5)**: when the court may grant the application.

Modelling choice: r 39.3(4) ("must be supported by evidence") is treated
as a condition of the power, not merely a procedural requirement that the
court could waive. -/
abbrev courtMayGrant (a : Application) : Prop :=
  a.withinRule ∧ a.supportedByEvidence = true ∧
    (a.applicantFailedToAttend = true → a.threeConditions)

/-- **r 39.3(5)**: a judgment given in a party's absence may be set aside
only if all three conditions hold: promptness, good reason for not
attending, reasonable prospect of success. -/
theorem set_aside_only_if_all_three (a : Application) (hr : a.relief = .setAside)
    (h : a.courtMayGrant) : a.threeConditions := by
  obtain ⟨hw, -, h3⟩ := h
  simp only [withinRule, hr] at hw
  exact h3 hw.1

/-- r 39.3(5)(a): delay alone is fatal to setting aside, however good the
reason for absence and the prospects. -/
theorem delay_fatal (a : Application) (hr : a.relief = .setAside)
    (hp : a.actedPromptly = false) : ¬ a.courtMayGrant := fun h => by
  have := (set_aside_only_if_all_three a hr h).1
  simp_all

/-- r 39.3(5)(b): absence without good reason is fatal. -/
theorem no_good_reason_fatal (a : Application) (hr : a.relief = .setAside)
    (hg : a.goodReasonForAbsence = false) : ¬ a.courtMayGrant := fun h => by
  have := (set_aside_only_if_all_three a hr h).2.1
  simp_all

/-- r 39.3(5)(c): no reasonable prospect at trial is fatal. -/
theorem no_prospect_fatal (a : Application) (hr : a.relief = .setAside)
    (hg : a.reasonableProspect = false) : ¬ a.courtMayGrant := fun h => by
  have := (set_aside_only_if_all_three a hr h).2.2
  simp_all

/-- Conversely, with all three conditions and supporting evidence, the
power to set aside exists. -/
theorem all_three_suffice (a : Application) (hr : a.relief = .setAside)
    (hj : a.judgmentAgainstApplicantInAbsence = true) (ha : a.applicantFailedToAttend = true)
    (he : a.supportedByEvidence = true) (h3 : a.threeConditions) : a.courtMayGrant := by
  refine ⟨?_, he, fun _ => h3⟩
  simp only [withinRule, hr]
  exact ⟨ha, hj⟩

/-- r 39.3(5) applies only to a party who failed to attend: an attending
party's application to restore struck-out proceedings is not subject to the
three conditions. -/
theorem attending_party_restore (a : Application) (hr : a.relief = .restore)
    (ha : a.applicantFailedToAttend = false) (he : a.supportedByEvidence = true) :
    a.courtMayGrant := by
  refine ⟨?_, he, fun h => by simp_all⟩
  simp only [withinRule, hr]

end Application

/-- Contrast with r 13.3: a regular default judgment can still be set aside
on a late application (promptness is only a factor under r 13.3(2)), but a
judgment given in a party's absence at trial can never be set aside on a
late application (promptness is a condition under r 39.3(5)(a)). -/
theorem trial_absence_stricter_than_default :
    (∃ a : Part13.Application, a.madePromptly = false ∧ a.courtMaySetAside) ∧
    (∀ a : Application, a.relief = .setAside → a.actedPromptly = false → ¬ a.courtMayGrant) :=
  ⟨⟨Part13.Application.mk (Part13.EnteredJudgment.mk Part13.baseClaim (ofYMD 2025 3 21)
      .inDefaultOfAcknowledgment false) true false true false, rfl, by decide⟩,
   fun a hr hp => Application.delay_fatal a hr hp⟩

/-- A defendant who did not attend, applied promptly with evidence and a
good reason, but has no reasonable prospect at trial: the court has no power
to set aside. -/
example : ¬ (Application.mk .setAside true true true true true false).courtMayGrant := by decide

example : (Application.mk .setAside true true true true true true).courtMayGrant := by decide

/-! ## r 39.4: timetable for trial -/

/-- r 39.4: when the court sets a timetable for a trial under r 28.5
(fixing or confirming the trial date and giving directions) or r 29.8
(multi-track), it will do so in consultation with the parties. Structural. -/
structure TrialTimetable where
  setUnderRule : String
  consultedParties : Bool
  deriving Repr

def TrialTimetable.properlySet (t : TrialTimetable) : Bool := t.consultedParties

/-! ## r 39.5: trial bundles -/

/-- r 39.5(1): what the trial bundle must contain. -/
structure TrialBundle where
  /-- (a) the documents required by any relevant practice direction. -/
  documentsRequiredByPD : Bool
  /-- (b) any documents the court has ordered to be included. -/
  documentsRequiredByOrder : Bool
  deriving Repr

def TrialBundle.complete (b : TrialBundle) : Bool :=
  b.documentsRequiredByPD && b.documentsRequiredByOrder

/-- "Not more than `n` days before `e`": the act on day `d` precedes `e`
with at most `n` clear counting days in between.

Modelling choice: "not more than 7 days before" is read in clear days,
consistently with r 2.8(2)–(3), so filing on `e - 8` (seven clear days
before) is in time but `e - 9` is too early. -/
abbrev notMoreThanDaysBefore (cal : Calendar) (n : Nat) (e d : Date) : Prop :=
  d.num < e.num ∧ clearDays cal n d e ≤ n

/-- **r 39.5(2)**: the claimant must file the trial bundle "not more than 7
days and not less than 3 days before the start of the trial". The words
"Unless the court orders otherwise" are in r 39.5(1); an order to the
contrary is not modelled. -/
abbrev bundleInTime (cal : Calendar) (trialStart filedOn : Date) : Prop :=
  notMoreThanDaysBefore cal 7 trialStart filedOn ∧ atLeastDaysBefore cal 3 trialStart filedOn

/-- The 7-day upper bound as plain arithmetic: no earlier than `trial - 8`. -/
theorem notMoreThan7_iff (cal : Calendar) (e d : Date) :
    notMoreThanDaysBefore cal 7 e d ↔ d.num < e.num ∧ e.num ≤ d.num + 8 := by
  simp only [notMoreThanDaysBefore, clearDays_long cal (by decide : 5 < 7)]
  omega

/-- A bundle filed in time is filed at most 8 and at least 4 calendar days
before the trial (r 2.8(4) can only push the latest day earlier). -/
theorem bundle_window (cal : Calendar) (e d : Date) (h : bundleInTime cal e d) :
    e.num ≤ d.num + 8 ∧ d.num + 4 ≤ e.num := by
  obtain ⟨h1, h2, h3⟩ := h
  rw [notMoreThan7_iff] at h1
  have := clearDays_le cal 3 d e
  omega

/-- Trial starting Monday 9 June 2025: filing on Tuesday 3 June is in time
(Wed, Thu, Fri are three clear business days; the weekend does not count). -/
example : bundleInTime Calendar.englandWales (ofYMD 2025 6 9) (ofYMD 2025 6 3) := by decide

/-- Filing on Wednesday 4 June is too late: only two clear business days. -/
example : ¬ bundleInTime Calendar.englandWales (ofYMD 2025 6 9) (ofYMD 2025 6 4) := by decide

/-- Filing on Sunday 1 June is the earliest day (seven clear days before). -/
example : bundleInTime Calendar.englandWales (ofYMD 2025 6 9) (ofYMD 2025 6 1) := by decide

example : ¬ bundleInTime Calendar.englandWales (ofYMD 2025 6 9) (ofYMD 2025 5 31) := by decide

/-- Trial on Wednesday 23 April 2025, after Easter: Good Friday (18th) and
Easter Monday (21st) and the weekend do not count, so the last day is
Tuesday 15 April, a full eight calendar days before the trial; with the
7-day upper bound, that Tuesday is the only day in the window. -/
example : bundleInTime Calendar.englandWales (ofYMD 2025 4 23) (ofYMD 2025 4 15) := by decide
example : ¬ bundleInTime Calendar.englandWales (ofYMD 2025 4 23) (ofYMD 2025 4 16) := by decide
example : ¬ bundleInTime Calendar.englandWales (ofYMD 2025 4 23) (ofYMD 2025 4 14) := by decide

/-! ## r 39.6: representation of companies -/

/-- r 39.6: a company or other corporation may be represented at trial by
an employee if the employee is authorised by the company and the court
gives permission. -/
structure CorporateRepresentation where
  authorisedByCompany : Bool
  courtPermission : Bool
  deriving Repr

abbrev CorporateRepresentation.mayRepresent (r : CorporateRepresentation) : Prop :=
  r.authorisedByCompany = true ∧ r.courtPermission = true

/-- Authorisation by the company or corporation is not enough without the
court's permission. -/
theorem company_needs_permission (r : CorporateRepresentation)
    (h : r.courtPermission = false) : ¬ r.mayRepresent := by
  simp [CorporateRepresentation.mayRepresent, h]

/-! ## r 39.7: impounded documents -/

/-- How release of an impounded document is sought. -/
structure ReleaseRequest where
  /-- (1)(a) a court order. -/
  courtOrder : Bool
  /-- (1)(b) a written request by a Law Officer or the Director of Public
  Prosecutions. -/
  writtenRequestByLawOfficerOrDPP : Bool
  deriving Repr

/-- r 39.7(1): impounded documents may be released only on a court order
or a written request by a Law Officer or the DPP. -/
abbrev ReleaseRequest.mayRelease (r : ReleaseRequest) : Prop :=
  r.courtOrder = true ∨ r.writtenRequestByLawOfficerOrDPP = true

/-- r 39.7(2): a document released under (1)(b) goes into the custody of the
person who requested it.

Modelling choice: where there is both a court order and a written request,
the release is treated as made under (1)(a), and r 39.7(2) does not
apply. -/
def ReleaseRequest.custodyWithRequester (r : ReleaseRequest) : Bool :=
  !r.courtOrder && r.writtenRequestByLawOfficerOrDPP

/-- r 39.7(3): while in the court's custody, impounded documents may be
inspected only by a person authorised by court order. -/
abbrev mayInspectImpounded (authorisedByOrder : Bool) : Prop := authorisedByOrder = true

/-! ## r 39.8: communications with the court -/

/-- A communication from a party to the court. -/
structure Communication where
  /-- r 39.8(2): it makes representations on a matter of substance or
  procedure (as opposed to purely routine, uncontentious and administrative
  matters). -/
  substantive : Bool
  /-- r 39.8(3): there is a compelling reason not to copy it, stated clearly
  in the communication. -/
  compellingReasonStated : Bool
  /-- r 39.8(7): a rule or practice direction permits it to be sent to the
  court without being provided to the other parties at the same time. -/
  authorisedWithoutCopy : Bool
  /-- r 39.8(1): it was in writing. -/
  inWriting : Bool
  /-- r 39.8(4): it states on its face that it is being copied, to whom and
  in what capacity. -/
  statesCopiedOnFace : Bool
  /-- r 39.8(5): the court directed otherwise. -/
  courtDirectedOtherwise : Bool
  deriving Repr, DecidableEq

namespace Communication

/-- r 39.8(1)–(3), (7): the communication must be disclosed to (and if in
writing copied to) the other parties or their representatives. -/
def mustBeShared (c : Communication) : Bool :=
  c.substantive && !c.compellingReasonStated && !c.authorisedWithoutCopy

/-- r 39.8(5): a written communication that must be copied but does not say
so on its face is returned unconsidered, unless the court directs
otherwise. -/
def returnedUnconsidered (c : Communication) : Bool :=
  c.mustBeShared && c.inWriting && !c.statesCopiedOnFace && !c.courtDirectedOtherwise

/-- r 39.8(2): purely routine administrative correspondence never needs to
be copied, so is never returned under r 39.8(5). -/
theorem routine_never_returned (c : Communication) (h : c.substantive = false) :
    c.returnedUnconsidered = false := by
  simp [returnedUnconsidered, mustBeShared, h]

end Communication

/-- r 39.8(6): on a failure to comply with r 39.8(1), the court may, after
hearing the parties, impose sanctions or use its Part 3 powers. The power
exists only after a hearing of the parties. -/
abbrev maySanction (failedToShare heardParties : Bool) : Prop :=
  failedToShare = true ∧ heardParties = true

/-! ## r 39.9: recording and transcripts -/

/-- r 39.9(1): every hearing in the High Court or the County Court is tape
recorded or digitally recorded unless the judge directs otherwise. -/
def recorded (judgeDirectedOtherwise : Bool) : Bool := !judgeDirectedOtherwise

/-- r 39.9(2): no party or member of the public may use unofficial recording
equipment without the court's permission; doing so without permission is a
contempt under s 9 of the Contempt of Court Act 1981. -/
def unofficialRecordingIsContempt (used permission : Bool) : Bool := used && !permission

/-- A request for a transcript. -/
structure TranscriptRequest where
  requesterIsParty : Bool
  /-- The hearing (or the relevant part) was held in private under r 39.2. -/
  hearingInPrivate : Bool
  courtOrdered : Bool
  /-- The authorised charges are paid. -/
  chargesPaid : Bool
  deriving Repr

/-- r 39.9(3), (4): a transcript may be obtained on payment of the charges;
a non-party may obtain the transcript of a private hearing only if the
court so orders.

[QA r39-9-4] r 39.9(4) applies where "the hearing or any part of it was
held in private under rule 39(2)", on both sites. There is no "rule 39"; the
power to sit in private is r 39.2(3). Read literally, no hearing is held
under "rule 39(2)" and paragraph (4) never applies
(`literal_r39_9_4_never_applies`). Modelling choice: the words are read as a
reference to r 39.2 (a hearing in private). -/
abbrev TranscriptRequest.entitled (r : TranscriptRequest) : Prop :=
  r.chargesPaid = true ∧
    (r.requesterIsParty = false ∧ r.hearingInPrivate = true → r.courtOrdered = true)

/-- [QA r39-9-4] r 39.9(3)–(4) read literally: no hearing is "held in
private under rule 39(2)", so the restriction in paragraph (4) never applies
and any person who pays the charges may require a transcript. -/
abbrev TranscriptRequest.entitledLiteral (r : TranscriptRequest) : Prop :=
  r.chargesPaid = true

/-- [QA r39-9-4] A non-party who pays the charges for the transcript of a
hearing held in private, without an order of the court: entitled on the
literal reading, not on the reading adopted. -/
theorem literal_r39_9_4_never_applies :
    let r : TranscriptRequest := ⟨false, true, false, true⟩
    r.entitledLiteral ∧ ¬ r.entitled := by
  decide

theorem nonparty_private_needs_order (r : TranscriptRequest) (hp : r.requesterIsParty = false)
    (hpriv : r.hearingInPrivate = true) (ho : r.courtOrdered = false) : ¬ r.entitled := by
  rintro ⟨-, h⟩
  simp_all

/-- r 39.9(5): at any hearing, public or private, the judge may give
directions to assist a party (in particular an unrepresented party) on
making and sharing notes of the proceedings. Structural. -/
abbrev mayDirectOnNotes (_hearingInPrivate : Bool) : Prop := True

/-! ## r 39.10: discontinuance and settlement -/

/-- The state of a claim discontinued or settled. -/
structure Settlement where
  /-- A trial date or trial window has been fixed. -/
  trialDateOrWindowFixed : Bool
  /-- An order has been drawn up to give effect to it. -/
  orderDrawnUp : Bool
  deriving Repr

/-- r 39.10(1): the parties must immediately notify the listing officer for
the trial court. -/
def Settlement.mustNotifyListingOfficer (s : Settlement) : Bool := s.trialDateOrWindowFixed

/-- r 39.10(2): a copy of any order drawn up should be filed with the listing
officer. -/
def Settlement.fileOrderWithListingOfficer (s : Settlement) : Bool :=
  s.trialDateOrWindowFixed && s.orderDrawnUp

end Part39
end CPR
