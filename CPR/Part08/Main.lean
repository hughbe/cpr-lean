import CPR.Part12.DefaultJudgment
import CPR.Basic.Track
import CPR.Part20.Main

/-!
# CPR Part 8: alternative procedure for claims

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/8>, whose text is
modelled, compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part08>, page
"Updated: Saturday, 6 April 2024" (see "Source check").

| Rule | Subject | Status |
|---|---|---|
| 8.1 | When the Part 8 procedure may be used; no default judgment | formalised ((3), (6) structural) |
| 8.2 | Contents of the claim form; rr 7.5–7.6 apply to service | formalised |
| 8.2A | Issue without naming defendants (practice direction) | structural |
| 8.3 | Acknowledgment of service: 14 days, contents | partial: r 8.3(3)(a) (r 10.3(2) exceptions, service out of the jurisdiction) not modelled; r 8.3(4) omitted (25.3.2002) by S.I. 2001/4015 |
| 8.4 | Consequence of not filing an acknowledgment | formalised |
| 8.5 | Filing and serving written evidence: the timetable | formalised |
| 8.6 | Evidence: what may be relied on | formalised ((2)–(3) structural) |
| 8.7 | Counterclaims and additional claims need permission | formalised (Part 20 permission rules from `Part20.permissionNeeded`) |
| 8.8 | Defendant objecting to Part 8 | formalised |
| 8.9 | Rules that do not apply; multi-track | formalised |

## Source check

On 14 December 2026 legislation.gov.uk (SI 1998/3132, Part 8) was "up to
date with all changes known to be in force on or before 14 December 2026";
the "outstanding changes" box listed only S.I. 2026/97 insertions in
Part 77. The 2023–2026 amendments to Part 8 are:

* r 8.7 and its heading: "counterclaim or other additional claim"
  (6.4.2023, S.I. 2023/105 r 7(2)–(3)), which is modelled;
* r 8.9(b)(i): "rule 14.2 does not apply" (6.4.2024, S.I. 2024/106 r 3),
  discussed below;
* r 8.2 renumbered r 8.2(1), r 8.2(2) inserted (rr 7.5 and 7.6 apply to
  service of the claim form) and words omitted; r 8.5(3) words inserted
  (time for evidence where jurisdiction is to be contested); r 8.5(4) words
  substituted (1.10.2025, S.I. 2025/893 r 5), which are modelled
  (`serviceStepDeadline`, `defendantEvidenceDeadline`);
* the note after r 8.8(2): "Rule 8.1(4)" substituted (1.10.2026, S.I.
  2026/817 r 6), which is a note only and is modelled as one.

The justice.gov.uk page has all of these amendments, including those of
1 October 2025 and 1 October 2026, under the footer "Updated: Saturday,
6 April 2024".

The one difference between the two sources is r 8.9(b)(i): justice.gov.uk
prints "rule 14.2 does apply"; legislation.gov.uk reads "rule 14.2 does not
apply". S.I. 2024/106 r 3 substituted only "rule 14.2 does" for "rules 14.4
to 14.7 do" and never touched "not", so the justice.gov.uk text was never
the law [QA r8-9-b-i].
r 14.2(4)–(5) is the rule under which the claimant files a request
for judgment on an admission, so the legislation.gov.uk text is the one that
fits the "therefore" of r 8.9(b). The model treats judgment by request on
an admission as unavailable (`appliesInPart8`, theorem
`no_judgment_on_admission`). Otherwise the two sources have no differences
of substance.

## Points in the official text

* The contents table goes from "Contents of the claim form | Rule 8.2" to
  "Acknowledgment of service | Rule 8.3" with no entry for r 8.2A, which is
  in force; justice.gov.uk lists "Issue of claim form without naming
  defendants | Rule 8.2A" [QA part8-contents-r8-2a]. The omission has no effect.
* The contents entries for rr 8.1 and 8.8 read "Types of claim in which
  Part 8 procedure may be followed" and "Procedure where defendant objects
  to use of Part 8 procedure". The headings over the rules read "Types of
  claim in which the Part 8 procedure is used" (substituted with r 8.1 by
  S.I. 2022/783 r 9(1)) and "Procedure where defendant objects to use of the
  Part 8 procedure" [QA part8-contents-r8-1-r8-8]. The difference has no effect.
* r 8.5(3), as amended by S.I. 2025/893 r 5(2)(a), ends "in which case the
  evidence must be filed within fourteen days of filing the acknowledgment
  of service if no such application is made". No application is mentioned
  earlier in the paragraph; the words before are "an intention to contest
  jurisdiction" [QA r8-5-3]. See `Jurisdiction`.
* r 8.9(b)(i) disapplies the whole of r 14.2, which also contains the power
  to admit by notice in writing (r 14.2(1)) and the requirement of
  permission to amend or withdraw an admission (r 14.2(11))
  [QA r8-9-b-i-r14-2]. See `Provision.judgmentByRequestOnAdmission`.
-/

namespace CPR
namespace Part08

open Date Part02 Part07

/-! ## r 8.1: when the Part 8 procedure may be used -/

/-- Whether an enactment, rule or practice direction makes special provision
about the Part 8 procedure for this kind of claim (r 8.1(2) "unless any
enactment, rule or practice direction states otherwise"; r 8.8(1)(b) "required
or permitted by a rule or practice direction"). -/
inductive SpecialProvision
  /-- No special provision: the general test in r 8.1(2) applies. -/
  | none
  /-- A rule or practice direction requires or permits Part 8 (e.g. PD 8A). -/
  | requiresOrPermits
  /-- An enactment, rule or practice direction says Part 8 may not be used. -/
  | forbids
  deriving DecidableEq, Repr

/-- The question the claimant wants the court to decide. -/
structure Question where
  provision : SpecialProvision
  /-- The question involves a substantial dispute of fact.

  Modelling choice: r 8.1(2) asks whether the question is "unlikely to
  involve" a substantial dispute of fact (a prediction at issue), r 8.8(1)(a)
  whether "there is" one. Both are read off this single fact. -/
  substantialDisputeOfFact : Bool
  deriving DecidableEq, Repr

/-- r 8.1(2): the claimant may use the Part 8 procedure. -/
abbrev Question.mayUsePart8 (q : Question) : Prop :=
  q.provision = .requiresOrPermits ∨
    (q.provision = .none ∧ q.substantialDisputeOfFact = false)

/-- r 8.1(2): absent special provision, Part 8 is available exactly when the
question is unlikely to involve a substantial dispute of fact. -/
theorem Question.mayUsePart8_none (q : Question) (h : q.provision = .none) :
    q.mayUsePart8 ↔ q.substantialDisputeOfFact = false := by
  simp [Question.mayUsePart8, h]

/-- r 8.1(3): in the County Court, a Part 8 claim may be made at any hearing
centre unless an enactment, rule or practice direction says otherwise.
Structural. -/
abbrev mayStartAtHearingCentre (otherwiseProvided : Bool) : Prop := otherwiseProvided = false

/-- Whether the Part 8 procedure is in play for a claim. -/
structure Status where
  /-- The claimant used the Part 8 procedure. -/
  usedPart8 : Bool
  /-- r 8.1(4) (and r 8.8(2)): the court has ordered the claim to continue as
  if the claimant had not used the Part 8 procedure. The court may so order
  "at any stage", so the power has no conditions to model. -/
  orderedToContinueOtherwise : Bool
  deriving DecidableEq, Repr

/-- The Part 8 procedure currently governs the claim.

Modelling choice: once the court orders under r 8.1(4) that the claim
continue as if Part 8 had not been used, r 8.1(5) and r 8.9 cease to apply
(subject to the court's directions). -/
def Status.part8Applies (s : Status) : Bool := s.usedPart8 && !s.orderedToContinueOtherwise

/-! ### r 8.1(5): no default judgment -/

/-- The r 12.2 exclusions for a claim, with r 12.2(b) read off the Part 8
status. -/
def exclusionsFor (s : Status) (consumerCreditGoods excludedByRuleOrPD : Bool) :
    Part12.Exclusions :=
  ⟨consumerCreditGoods, s.part8Applies, excludedByRuleOrPD⟩

/-- r 8.1(5), r 12.2(b): in a Part 8 claim, default judgment can never be
obtained, on any day. -/
theorem no_default_judgment (c : Part12.Claim) (h : c.exclusions.part8Claim = true) :
    ∀ t, ¬ c.mayObtainDefaultJudgment t := by
  rintro t ⟨he, -⟩
  simp [Part12.Exclusions.any, h] at he

/-- r 8.1(5): even where every other condition for default judgment is met
(the defendant has filed nothing, the time has long expired, no r 12.3(3) bar
applies, the certificate of service is filed), a claimant who used Part 8,
with no r 8.1(4) order, cannot have default judgment. -/
theorem no_default_judgment_even_in_default (s : Status) (c : Part12.Claim) (t : Date)
    (hs : s.usedPart8 = true) (ho : s.orderedToContinueOtherwise = false)
    (cc rp : Bool) (hc : c.exclusions = exclusionsFor s cc rp)
    (_hdefault : c.defaultOfAcknowledgment t)
    (_hbars : c.bars.any c.moneyClaim = false)
    (_hcert : c.certificateOfServiceFiled = true) :
    ¬ c.mayObtainDefaultJudgment t := by
  apply no_default_judgment c _ t
  simp [hc, exclusionsFor, Status.part8Applies, hs, ho]

/-- Conversely the r 12.2(b) exclusion ceases to apply once the court orders under
r 8.1(4) that the claim continue as if Part 8 had not been used. -/
theorem exclusion_lifts_on_r81_4_order (s : Status) (cc rp : Bool)
    (h : s.orderedToContinueOtherwise = true) :
    (exclusionsFor s cc rp).part8Claim = false := by
  simp [exclusionsFor, Status.part8Applies, h]

/-! ## r 8.2: contents of the claim form; service -/

/-- r 8.2(1): what a Part 8 claim form states, and the facts that decide
which statements are needed. -/
structure ClaimFormContents where
  /-- (a) that Part 8 applies. -/
  statesPart8Applies : Bool
  /-- (b)(i) the question the claimant wants the court to decide. -/
  statesQuestion : Bool
  /-- (b)(ii) the remedy sought and the legal basis for it. -/
  statesRemedyAndLegalBasis : Bool
  /-- The claim is made under an enactment... -/
  underEnactment : Bool
  /-- ...(c) and the claim form says which. -/
  statesEnactment : Bool
  /-- The claimant claims in a representative capacity... -/
  claimantRepresentative : Bool
  /-- ...(d) and the claim form says what it is. -/
  statesClaimantCapacity : Bool
  /-- The defendant is sued in a representative capacity... -/
  defendantRepresentative : Bool
  /-- ...(e) and the claim form says what it is. -/
  statesDefendantCapacity : Bool
  deriving DecidableEq, Repr

/-- r 8.2(1): the claim form contains everything required. -/
abbrev ClaimFormContents.complete (c : ClaimFormContents) : Prop :=
  c.statesPart8Applies = true
  ∧ (c.statesQuestion = true ∨ c.statesRemedyAndLegalBasis = true)
  ∧ (c.underEnactment = true → c.statesEnactment = true)
  ∧ (c.claimantRepresentative = true → c.statesClaimantCapacity = true)
  ∧ (c.defendantRepresentative = true → c.statesDefendantCapacity = true)

/-- A claim form that does not say Part 8 applies is never compliant. -/
theorem ClaimFormContents.needs_part8_statement (c : ClaimFormContents)
    (h : c.statesPart8Applies = false) : ¬ c.complete := by
  simp [ClaimFormContents.complete, h]

/-- r 8.2(2): unless another rule or practice direction applies, rr 7.5 and
7.6 govern service of a Part 8 claim form, so the r 7.5(1) step must be taken
by the same date as in a Part 7 claim. -/
def serviceStepDeadline (issued : Date) : Date := lastDayForStep issued

/-- r 8.2(2) and r 7.6: an extension application made late by a claimant
who did not act promptly fails in Part 8 exactly as in Part 7 (the same rule applies). -/
theorem late_extension_fails (a : ExtensionApplication)
    (hlate : a.periodEnds.num < a.madeOn.num) (hslow : a.actedPromptly = false) :
    ¬ a.courtMayExtend :=
  late_and_not_prompt_fails a hlate hslow

/-! ## r 8.2A: issue without naming defendants -/

/-- r 8.2A: a claim form issued without naming a defendant. Structural: the
practice direction (PD 8A) supplies the circumstances. -/
structure UnnamedDefendantIssue where
  /-- r 8.2A(1): a practice direction allows issue without naming a defendant
  in these circumstances. -/
  pdAllows : Bool
  /-- r 8.2A(2): the practice direction requires prior permission. -/
  permissionRequired : Bool
  /-- r 8.2A(3)(b): the application notice is accompanied by a copy of the
  proposed claim form. -/
  noticeWithCopyClaimForm : Bool
  /-- Permission has been given (r 8.2A(4): with directions). -/
  permissionGiven : Bool
  deriving DecidableEq, Repr

/-- r 8.2A: the claim form may be issued without naming a defendant. The
application notice need not be served on anyone (r 8.2A(3)(a)), so service
is not a condition. -/
abbrev UnnamedDefendantIssue.mayIssue (u : UnnamedDefendantIssue) : Prop :=
  u.pdAllows = true ∧
    (u.permissionRequired = true → u.noticeWithCopyClaimForm = true ∧ u.permissionGiven = true)

/-! ## r 8.3: acknowledgment of service -/

/-- r 8.3(1)(a): the last day for filing an acknowledgment of service: "not
more than 14 days after service of the claim form". Unlike r 10.3(1), the
period never runs from service of particulars of claim. -/
def aosDeadline (claimFormServed : Date) : Date := claimFormServed + 14

/-- r 8.3(1)(a) read with r 2.8. -/
abbrev aosInTime (cal : Calendar) (claimFormServed d : Date) : Prop :=
  withinDaysAfter cal 14 claimFormServed d

theorem aosInTime_iff (cal : Calendar) (cf d : Date) :
    aosInTime cal cf d ↔ cf.num ≤ d.num ∧ d.num ≤ (aosDeadline cf).num := by
  simp only [aosInTime, withinDaysAfter_long cal (by decide : 5 < 14), aosDeadline, add_num]

/-- The Part 8 acknowledgment deadline is the Part 10 deadline for a claim
whose particulars accompany the claim form. -/
theorem aosDeadline_eq_part10 (cf : Date) :
    aosDeadline cf = Part10.deadline cf .withClaimForm := rfl

/-- r 8.3(2): the contents of the acknowledgment of service. (r 8.3(3)(b)
also applies r 10.5, not modelled here.) -/
structure AoSContents where
  /-- (a) whether the defendant contests the claim. -/
  statesWhetherContests : Bool
  /-- The defendant seeks a remedy different from the claim form's... -/
  seeksDifferentRemedy : Bool
  /-- ...(b) and the acknowledgment says what it is. -/
  statesDifferentRemedy : Bool
  deriving DecidableEq, Repr

abbrev AoSContents.complete (a : AoSContents) : Prop :=
  a.statesWhetherContests = true ∧
    (a.seeksDifferentRemedy = true → a.statesDifferentRemedy = true)

/-- Where a claim form is deemed served on Monday 22 December 2025, the
acknowledgment is due by Monday 5 January 2026 (r 2.8(4) does not apply to a 14-day period,
so Christmas and New Year count). -/
example : aosDeadline (Date.ofYMD 2025 12 22) = Date.ofYMD 2026 1 5 := by decide
example : aosInTime Calendar.englandWales (Date.ofYMD 2025 12 22) (Date.ofYMD 2026 1 5) := by
  decide
example : ¬ aosInTime Calendar.englandWales (Date.ofYMD 2025 12 22) (Date.ofYMD 2026 1 6) := by
  decide

/-! ## r 8.4: consequence of not filing an acknowledgment of service -/

/-- A defendant's position at the hearing. -/
structure DefendantAtHearing where
  claimFormServed : Date
  /-- When (if ever) the defendant filed an acknowledgment of service. -/
  aosFiledOn : Option Date
  hearing : Date
  /-- The court has given permission to take part. -/
  permission : Bool
  deriving DecidableEq, Repr

namespace DefendantAtHearing

/-- r 8.4(1): the rule applies at the hearing.

Modelling choice: (a) "has failed to file" is judged at the hearing, so an
acknowledgment filed late but before the hearing takes the defendant outside
r 8.4 (contrast the "on the date judgment is entered" wording of r 12.3);
(b) the time has expired once the hearing is after the r 8.3 deadline. -/
abbrev r84Applies (d : DefendantAtHearing) : Prop :=
  Part12.Claim.filedBy d.aosFiledOn d.hearing = false ∧
    (aosDeadline d.claimFormServed).num < d.hearing.num

/-- r 8.4(2): the defendant may always attend; they may take part only if
r 8.4 does not apply or the court gives permission. -/
abbrev mayTakePart (d : DefendantAtHearing) : Prop := d.r84Applies → d.permission = true

/-- A defendant who acknowledged service on or before the hearing may take
part without permission. -/
theorem acknowledged_may_take_part (d : DefendantAtHearing) (a : Date)
    (ha : d.aosFiledOn = some a) (hle : a.num ≤ d.hearing.num) : d.mayTakePart := by
  rintro ⟨h, -⟩
  simp [Part12.Claim.filedBy, ha, hle] at h

/-- r 8.4(2): a defendant who never acknowledged service, at a hearing after
the r 8.3 period, needs the court's permission to take part. -/
theorem silent_defendant_needs_permission (d : DefendantAtHearing)
    (ha : d.aosFiledOn = none) (ht : (aosDeadline d.claimFormServed).num < d.hearing.num)
    (hp : d.permission = false) : ¬ d.mayTakePart := by
  intro h
  have := h ⟨by simp [Part12.Claim.filedBy, ha], ht⟩
  simp [hp] at this

/-- r 8.4 never applies at a hearing held within the acknowledgment period. -/
theorem no_r84_within_period (d : DefendantAtHearing)
    (h : d.hearing.num ≤ (aosDeadline d.claimFormServed).num) : d.mayTakePart := by
  rintro ⟨-, h'⟩; omega

end DefendantAtHearing

/-! ## r 8.5: filing and serving written evidence -/

/-- r 8.5(1)–(2), (7): the claimant's evidence. -/
structure ClaimantEvidence where
  /-- r 8.5(1): written evidence filed with the claim form. -/
  filedWithClaimForm : Bool
  /-- r 8.5(2): served on the defendant with the claim form. -/
  servedWithClaimForm : Bool
  /-- r 8.5(7): the claim form is verified by a statement of truth, so its
  contents may be relied on as evidence. -/
  claimFormVerified : Bool
  deriving DecidableEq, Repr

/-- r 8.5(1)–(2): the claimant's written evidence complies with r 8.5. -/
abbrev ClaimantEvidence.inAccordance (e : ClaimantEvidence) : Prop :=
  e.filedWithClaimForm = true ∧ e.servedWithClaimForm = true

/-- r 8.5(9)–(10): a written agreement extending time for evidence by up to
`max` days (14 for the defendant's evidence, 28 for evidence in reply).

Modelling choice: an agreed extension counts even if the agreement is not
filed as r 8.5(10) requires; the filing is recorded but not a condition (as
with the r 15.5(2) notification in `Part15.Extension`). -/
structure Agreement (max : Nat) where
  days : Nat
  le_max : days ≤ max
  /-- r 8.5(10): the agreement has been filed with the court in time. -/
  filed : Bool

def Agreement.none (max : Nat) : Agreement max := ⟨0, Nat.zero_le _, false⟩

/-- r 8.5(3): the defendant's position on jurisdiction.

[QA r8-5-3] r 8.5(3) reads "unless the defendant has indicated on their
acknowledgement of service an intention to contest jurisdiction, in which
case the evidence must be filed within fourteen days of filing the
acknowledgment of service if no such application is made". The paragraph
mentions no application before "such application". The application meant
is the one under r 11(1), which r 11(4)(a) requires to be made "within 14
days after filing an acknowledgment of service". The inserted words also
spell "acknowledgement" where the rest of the paragraph has
"acknowledgment", and write "fourteen" where r 8.5(5) and (9) have "14".
justice.gov.uk has the same words.

Modelling choice: "such application" is read as an application under r 11,
and "within fourteen days of filing" as ending on the 14th day after the
day of filing. -/
inductive Jurisdiction
  /-- No intention to contest jurisdiction indicated on the acknowledgment. -/
  | notContested
  /-- Intention to contest indicated, but no Part 11 application made. -/
  | contestedNoApplication
  /-- Intention to contest indicated and a Part 11 application made: r 8.5(3)
  is silent, and the timing is outside this model. -/
  | contestedApplicationMade
  deriving DecidableEq, Repr

/-- r 8.5(3), (9): the last day for the defendant to file (and, by r 8.5(4),
serve) written evidence: the day the acknowledgment is filed, or 14 days
after it where jurisdiction is contested but no application is made; plus any
agreed extension. `none` where a jurisdiction application has been made.

Modelling choice: r 8.5(3) says the evidence must be filed "when" the
acknowledgment is filed; the model reads that as "on the same day". -/
def defendantEvidenceDeadline (aosFiled : Date) (j : Jurisdiction) (ext : Agreement 14) :
    Option Date :=
  match j with
  | .notContested => some (aosFiled + ext.days)
  | .contestedNoApplication => some (aosFiled + (14 + ext.days))
  | .contestedApplicationMade => none

/-- r 8.5(5), (9): the last day for the claimant's evidence in reply: 14 days
after service of the defendant's evidence on the claimant, plus any agreed
extension (at most 28 days). -/
def replyDeadline (defendantEvidenceServed : Date) (ext : Agreement 28) : Date :=
  defendantEvidenceServed + (14 + ext.days)

/-- r 8.5(10): an agreement extending time for evidence in reply must be filed
within 48 hours of the agreement. -/
def minutesOf (t : Part06.Instant) : Nat := t.date.num * 1440 + t.minute

abbrev replyAgreementFiledInTime (agreedAt filedAt : Part06.Instant) : Prop :=
  minutesOf agreedAt ≤ minutesOf filedAt ∧ minutesOf filedAt ≤ minutesOf agreedAt + 48 * 60

/-- Where the agreement is made at 3 p.m. on Friday 7 March 2025, filing at
2.59 p.m. on Sunday 9 March is in time and filing at 3.01 p.m. is not (the
48 hours are clock hours). -/
example : replyAgreementFiledInTime (.at (Date.ofYMD 2025 3 7) 15 0) (.at (Date.ofYMD 2025 3 9) 14 59) ∧
    ¬ replyAgreementFiledInTime (.at (Date.ofYMD 2025 3 7) 15 0) (.at (Date.ofYMD 2025 3 9) 15 1) := by
  decide

/-- Without any agreement, a defendant who does not contest jurisdiction must
file evidence on the day of the acknowledgment. -/
theorem defendantEvidenceDeadline_plain (aos : Date) :
    defendantEvidenceDeadline aos .notContested (Agreement.none 14) = some aos := by
  simp [defendantEvidenceDeadline, Agreement.none]; rfl

/-- r 8.5(3), (9): a defendant who acknowledges service in time and does not
contest jurisdiction can never be required to file evidence later than
28 days after service of the claim form, nor (if contesting jurisdiction
without applying) later than 42 days, absent a court order under r 8.5(8). -/
theorem defendantEvidenceDeadline_le (cf aos : Date) (j : Jurisdiction) (ext : Agreement 14)
    (haos : aos.num ≤ (aosDeadline cf).num) (D : Date)
    (hD : defendantEvidenceDeadline aos j ext = some D) :
    D.num ≤ cf.num + (if j = .notContested then 28 else 42) := by
  have := ext.le_max
  simp only [aosDeadline, add_num] at haos
  cases j <;> simp only [defendantEvidenceDeadline, Option.some.injEq,
    reduceCtorEq] at hD <;> subst hD <;> simp <;> omega

/-- r 8.5(5), (9): evidence in reply can never be due more than 42 days after
service of the defendant's evidence, absent a court order. -/
theorem replyDeadline_le (s : Date) (ext : Agreement 28) :
    (replyDeadline s ext).num ≤ s.num + 42 := by
  have := ext.le_max; simp [replyDeadline]; omega

/-- The whole r 8.5 timetable. Where the defendant acknowledges service in
time, does not contest jurisdiction and serves evidence on the day it is due,
all written evidence is in, absent a court order, no later than 70 days after
service of the claim form (14 + 14 + 42). -/
theorem evidence_closes_within_70_days (cf aos D : Date) (dExt : Agreement 14)
    (rExt : Agreement 28) (haos : aos.num ≤ (aosDeadline cf).num)
    (hD : defendantEvidenceDeadline aos .notContested dExt = some D) :
    (replyDeadline D rExt).num ≤ cf.num + 70 := by
  have h1 := defendantEvidenceDeadline_le cf aos .notContested dExt haos D hD
  have h2 := replyDeadline_le D rExt
  simp at h1; omega

/-- A worked timetable. The claim form is deemed served on Monday 3 March
2025, and the acknowledgment is filed (with evidence, served by email that
day) on 17 March. With no agreed extensions, evidence in reply is due by
31 March 2025. With both
maximum agreed extensions (14 and 28 days), it is due by 12 May 2025. -/
example :
    aosInTime Calendar.englandWales (Date.ofYMD 2025 3 3) (Date.ofYMD 2025 3 17) ∧
    defendantEvidenceDeadline (Date.ofYMD 2025 3 17) .notContested (Agreement.none 14)
      = some (Date.ofYMD 2025 3 17) ∧
    replyDeadline (Date.ofYMD 2025 3 17) (Agreement.none 28) = Date.ofYMD 2025 3 31 ∧
    defendantEvidenceDeadline (Date.ofYMD 2025 3 17) .notContested ⟨14, by decide, true⟩
      = some (Date.ofYMD 2025 3 31) ∧
    replyDeadline (Date.ofYMD 2025 3 31) ⟨28, by decide, true⟩ = Date.ofYMD 2025 5 12 := by
  decide

/-! ## r 8.6: evidence at the hearing -/

/-- A piece of written evidence. -/
structure WrittenEvidence where
  /-- It was filed and served in accordance with r 8.5 (including any
  extension agreed under r 8.5(9) or ordered under r 8.5(8)). -/
  servedInAccordance : Bool
  /-- r 8.6(1)(b): the court has given permission to rely on it. -/
  permission : Bool
  deriving DecidableEq, Repr

/-- r 8.6(1): written evidence may be relied on at the hearing. -/
abbrev WrittenEvidence.mayRelyOn (e : WrittenEvidence) : Prop :=
  e.servedInAccordance = true ∨ e.permission = true

/-- The defendant's evidence is in accordance with r 8.5(3)–(4) if filed by
its deadline and served at the same time. -/
abbrev defendantEvidenceInAccordance (deadline : Option Date) (filedOn : Date)
    (servedAtSameTime : Bool) : Prop :=
  (∃ D, deadline = some D ∧ filedOn.num ≤ D.num) ∧ servedAtSameTime = true

/-- r 8.5(3) with r 8.6(1): a defendant who does not contest jurisdiction,
has no agreed extension and files evidence after the day of the
acknowledgment has not complied with r 8.5, so can rely on it only with the
court's permission. -/
theorem late_defendant_evidence_not_in_accordance (aos filed : Date) (served : Bool)
    (h : aos.num < filed.num) :
    ¬ defendantEvidenceInAccordance
        (defendantEvidenceDeadline aos .notContested (Agreement.none 14)) filed served := by
  rintro ⟨⟨D, hD, hle⟩, -⟩
  rw [defendantEvidenceDeadline_plain] at hD
  cases hD; omega

theorem WrittenEvidence.needs_permission (e : WrittenEvidence)
    (h : e.servedInAccordance = false) : e.mayRelyOn ↔ e.permission = true := by
  simp [WrittenEvidence.mayRelyOn, h]

/-- r 8.6(2)–(3): the court's further powers over evidence. Structural: both
are unconditional discretions. -/
inductive EvidencePower
  /-- r 8.6(2): require or permit oral evidence at the hearing. -/
  | oralEvidence
  /-- r 8.6(3): require a witness of written evidence to attend for
  cross-examination. -/
  | crossExamination
  deriving DecidableEq, Repr

/-! ## r 8.7: counterclaims and other additional claims -/

/-- A proposed counterclaim or other additional claim (r 20.2), with the
facts Part 20 uses to decide whether permission is needed. -/
structure AdditionalClaim where
  /-- Its kind under r 20.2 (`Part20.Kind`). -/
  kind : Part20.Kind
  /-- When the defendant making it filed an acknowledgment of service and a
  defence, if at all. -/
  position : Part20.DefendantPosition
  /-- The day it is filed (r 20.4), filed and served (r 20.6) or issued
  (r 20.7). -/
  madeOn : Date
  /-- r 20.6(2)(a)(ii): for a contribution notice against a party added
  later, when that party filed their defence. -/
  addedPartyDefence : Option Date
  /-- The court has given permission. -/
  permission : Bool
  deriving Repr

/-- Whether the additional claim may be made.

Outside Part 8, Part 20 says when permission is needed: rr 20.4(2),
20.6(2)(a) and 20.7(3), combined in `Part20.permissionNeeded`. Where the
Part 8 procedure is used, r 8.7 applies Part 20 except that no counterclaim
or other additional claim may be made without the court's permission. -/
abbrev AdditionalClaim.mayMake (cal : Calendar) (part8 : Bool) (a : AdditionalClaim) : Prop :=
  a.permission = true ∨
    (part8 = false ∧
      Part20.permissionNeeded cal a.kind a.position a.madeOn a.addedPartyDefence = false)

/-- r 8.7: in a Part 8 claim no counterclaim or other additional claim can be
made without the court's permission. -/
theorem AdditionalClaim.part8_needs_permission (cal : Calendar) (a : AdditionalClaim)
    (h : a.permission = false) : ¬ a.mayMake cal true := by
  simp [AdditionalClaim.mayMake, h]

/-- Outside Part 8, an additional claim of any kind made on the day the
defence is filed needs no permission (rr 20.4(2)(a), 20.6(2)(a)(i),
20.7(3)(a)); in a Part 8 claim r 8.7 requires permission even then. -/
theorem AdditionalClaim.with_defence_outside_part8 (cal : Calendar) (a : AdditionalClaim)
    (d : Date) (hd : a.position.defenceFiledOn = some d) (hm : a.madeOn = d) :
    a.mayMake cal false := by
  obtain ⟨k, ⟨aos, def_⟩, t, add, p⟩ := a
  simp only at hd hm
  subst hd hm
  exact Or.inr ⟨rfl, Part20.with_defence_never_needs_permission cal k t aos add⟩

/-- A counterclaim filed with the defence on 14 April 2026 needs no permission
in an ordinary claim, but in a Part 8 claim it needs permission. -/
example :
    let a : AdditionalClaim :=
      ⟨.counterclaimAgainstClaimant, ⟨some (Date.ofYMD 2026 4 1), some (Date.ofYMD 2026 4 14)⟩,
        Date.ofYMD 2026 4 14, none, false⟩
    a.mayMake Calendar.englandWales false ∧ ¬ a.mayMake Calendar.englandWales true := by
  decide

/-! ## r 8.8: defendant objecting to the Part 8 procedure -/

/-- An objection under r 8.8(1). -/
structure Objection where
  /-- (a) the defendant contends there is a substantial dispute of fact. -/
  contendsSubstantialDispute : Bool
  /-- (b) and that Part 8 is not required or permitted by a rule or PD. -/
  contendsNotRequiredOrPermitted : Bool
  /-- The defendant stated reasons when filing the acknowledgment. -/
  reasonsStatedWithAoS : Bool
  deriving DecidableEq, Repr

/-- r 8.8(1): the objection is properly raised. -/
abbrev Objection.properlyRaised (o : Objection) : Prop :=
  o.contendsSubstantialDispute = true ∧ o.contendsNotRequiredOrPermitted = true ∧
    o.reasonsStatedWithAoS = true

/-- r 8.8(1): the grounds of objection are made out on the facts. -/
abbrev Objection.wellFounded (q : Question) : Prop :=
  q.substantialDisputeOfFact = true ∧ q.provision ≠ .requiresOrPermits

/-- Well-founded r 8.8 grounds mean the claimant was not entitled to use
Part 8 under r 8.1(2). -/
theorem Objection.wellFounded_not_mayUse (q : Question) (h : Objection.wellFounded q) :
    ¬ q.mayUsePart8 := by
  rcases h with ⟨h1, h2⟩
  rintro (h | ⟨-, h⟩)
  · exact h2 h
  · simp [h1] at h

/-- Absent special provision, the r 8.8 grounds hold exactly when Part 8 was
not available under r 8.1(2). -/
theorem Objection.wellFounded_iff (q : Question) (h : q.provision = .none) :
    Objection.wellFounded q ↔ ¬ q.mayUsePart8 := by
  simp [Objection.wellFounded, Question.mayUsePart8, h]

/-- Where a rule or practice direction requires or permits Part 8, a
substantial dispute of fact is no ground of objection. -/
theorem Objection.none_when_permitted (q : Question) (h : q.provision = .requiresOrPermits) :
    ¬ Objection.wellFounded q := by
  simp [Objection.wellFounded, h]

/-! ## r 8.9: modifications to the general rules -/

/-- Rules and requirements whose application r 8.1, r 8.2(2), r 8.3(3), r 8.7
and r 8.9 address. -/
inductive Provision
  /-- Part 12 default judgment (r 8.1(5)). -/
  | part12DefaultJudgment
  /-- Part 15 (r 8.9(a)(ii)). -/
  | part15Defence
  /-- Part 16 (r 8.9(a)(i)). -/
  | part16StatementsOfCase
  /-- Time limits preventing a step before a defence is filed (r 8.9(a)(iii)). -/
  | timeLimitsBeforeDefence
  /-- The r 7.8 form for defending the claim (r 8.9(a)(iv)). -/
  | r7_8DefenceForm
  /-- The r 7.8 form for admitting the claim (r 8.9(b)(ii)). -/
  | r7_8AdmissionForm
  /-- Judgment by request on an admission (r 8.9(b)): r 14.2, which contains
  the request-for-judgment procedure (r 14.2(4)–(5)), "does not apply"
  (r 8.9(b)(i)).

  [QA r8-9-b-i-r14-2] r 8.9(b)(i) names the whole of r 14.2. Besides the
  request-for-judgment procedure (r 14.2(4)–(9)), r 14.2 contains the power
  to admit "by notice in writing" (r 14.2(1)), the reference to r 21.10
  (r 14.2(10)) and "The court’s permission is required to amend or withdraw
  an admission" (r 14.2(11)). Before Part 14 was substituted on 1 October
  2023, r 8.9(b)(i) named rr 14.4 to 14.7, which were then the four
  request-for-judgment rules, and the permission requirement was in
  r 14.1(5), which r 8.9 did not disapply.

  Modelling choice: this constructor stands for the request-for-judgment
  procedure only, which is what the opening words of r 8.9(b) ("the claimant
  may not obtain judgment by request on an admission and therefore—")
  explain. Whether r 14.2(1), (10) and (11) apply in a Part 8 claim is not
  modelled. -/
  | judgmentByRequestOnAdmission
  /-- Part 26 allocation (r 8.9(c)). -/
  | part26Allocation
  /-- rr 7.5–7.6 service of the claim form (r 8.2(2)). -/
  | r7_5And7_6Service
  /-- r 10.3(2) and r 10.5 (r 8.3(3)). -/
  | r10_3_2And10_5
  /-- Part 20, subject to permission (r 8.7). -/
  | part20AdditionalClaims
  deriving DecidableEq, Repr

/-- Whether the provision applies where the Part 8 procedure is followed.

Source check: r 8.9(b)(i) reads "rule 14.2 does not apply" on
legislation.gov.uk (words substituted (6.4.2024) by S.I. 2024/106 r 3);
justice.gov.uk prints "(i) rule 14.2 does apply; and", which contradicts
the opening words of (b), "the claimant may not obtain judgment by request
on an admission and therefore—" [QA r8-9-b-i]. The model follows
legislation.gov.uk: judgment by request on an admission is unavailable. -/
def appliesInPart8 : Provision → Bool
  | .part12DefaultJudgment => false
  | .part15Defence => false
  | .part16StatementsOfCase => false
  | .timeLimitsBeforeDefence => false
  | .r7_8DefenceForm => false
  | .r7_8AdmissionForm => false
  | .judgmentByRequestOnAdmission => false
  | .part26Allocation => false
  | .r7_5And7_6Service => true
  | .r10_3_2And10_5 => true
  | .part20AdditionalClaims => true

/-- r 8.9(c): a claim following the Part 8 procedure is treated as allocated
to the multi-track, whatever track Part 26 would otherwise give it. -/
def track (s : Status) (part26Track : Track) : Track :=
  if s.part8Applies then .multi else part26Track

/-- r 8.9(c): a Part 8 claim is on the multi-track however small its value. -/
theorem part8_multi_track (s : Status) (h : s.part8Applies = true) (t : Track) :
    track s t = .multi := by
  simp [track, h]

/-- r 8.9(a): no defence is required in a Part 8 claim, and none of Parts 12,
15 and 16 applies. -/
theorem no_defence_regime :
    appliesInPart8 .part15Defence = false ∧ appliesInPart8 .part16StatementsOfCase = false ∧
      appliesInPart8 .part12DefaultJudgment = false := by decide

/-- r 8.9(a)(iv), (b)(ii) agree with r 7.8(2): of the r 7.8(1) forms, neither
the defence form nor the admission form is required in a Part 8 claim. -/
theorem response_forms_not_required :
    appliesInPart8 .r7_8DefenceForm = false ∧ appliesInPart8 .r7_8AdmissionForm = false := by
  decide

/-- r 8.9(b)(i) (as amended by S.I. 2024/106): r 14.2 does not apply, so a
Part 8 claimant can never obtain judgment by request on an admission. -/
theorem no_judgment_on_admission : appliesInPart8 .judgmentByRequestOnAdmission = false := rfl

end Part08
end CPR
