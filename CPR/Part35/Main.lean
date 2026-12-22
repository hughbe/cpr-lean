import CPR.Part03.Main

/-!
# CPR Part 35: Experts and Assessors

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/35>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part35>
(page "Updated: Monday, 31 May 2021").

| Rule | Subject | Status |
|---|---|---|
| r 35.1 | Duty to restrict expert evidence | structural (a predicate over the evidence) |
| r 35.2 | Interpretation: "expert", "single joint expert" | formalised |
| r 35.3 | Experts' overriding duty to the court | formalised (which duty prevails in a conflict) |
| r 35.4 | Permission to call an expert or put in a report | formalised: (1) permission bar, (2) application contents, (3) scope, (3A) one expert per issue on small claims / fast track, (3B)–(3F) soft tissue and whiplash medical reports; the protocol definitions in (3G) are inputs; (4) structural |
| r 35.5 | Evidence by written report; attendance on small claims / fast track | formalised |
| r 35.6 | Written questions to experts | formalised: proportionality, once only, 28 days, clarification, the "unless" exceptions, answers part of the report, (4) sanctions |
| r 35.7 | Direction for a single joint expert; selection | formalised (when the power exists) |
| r 35.8 | Instructions to a single joint expert; fees | formalised: copies at the same time, fee cap and payment in before instruction, joint and several liability |
| r 35.9 | Direction to provide information | formalised (when the power exists) |
| r 35.10 | Contents of report; instructions not privileged | formalised: contents checklist (PD 35 compliance an input, which `PD35.toRule` in `CPR/PD/PD35.lean` computes), (4) when disclosure/questioning on instructions may be ordered |
| r 35.11 | Use by one party of a report disclosed by another | formalised |
| r 35.12 | Discussions between experts | formalised: power, statement, (4) without-prejudice content, (5) agreement not binding unless expressly agreed |
| r 35.13 | Failure to disclose a report | formalised |
| r 35.14 | Expert's request for directions | formalised: 7 and 4 days' notice (r 2.8 clear days; the 4-day period skips weekends and bank holidays); (3), a direction that a party be served with a copy of the directions, is not modelled |
| r 35.15 | Assessors | formalised: functions, report before trial, remuneration, deposit, the (7) public-money carve-out |

Counts: 14 formalised (r 35.4 takes the protocol definitions of (3G) as
inputs, and its (4) is structural), 1 structural (r 35.1).

Tracks are `CPR.Track` (r 26.1(2)).

## Source check

The legislation.gov.uk text,
<https://www.legislation.gov.uk/uksi/1998/3132/part/35>, is up to date with all
changes in force on or before 14 December 2026 (the "outstanding changes"
box lists only r 77.1A(c) and r 77.2A, S.I. 2026/97, outside Part 35).
There are no differences of substance. r 35.4(3A) and r 35.5(2) name only the small
claims and fast tracks, as modelled; for the intermediate track, r
26.9(7)(c)(ii) contemplates oral expert evidence from up to two experts per
party. The textual differences:

* [QA r35-4-note] After r 35.4(3A) legislation.gov.uk prints the note
  "(Paragraph 7 of Practice Direction 35 sets out some of the circumstances
  the court will consider when deciding whether expert evidence should be
  given by a single joint expert.)", inserted with (3A) by S.I. 2009/2092
  r 5(g) (1 October 2009). The justice.gov.uk page goes straight from (3A)
  to (3B). The note is not modelled.
* [QA part35-contents] The contents table on legislation.gov.uk reads
  "General requirement for expert evidence to be given in written report"
  (r 35.5) and "Power of court to direct party to provide information"
  (r 35.9). The headings over the two rules, and the contents table on
  justice.gov.uk, read "in a written report" and "direct a party". No
  effect on the model.
* [QA b3-part35] In r 35.15(1) justice.gov.uk has no space between the
  footnote marker after "County Courts Act 1984" and the words "as an
  assessor".
-/

namespace CPR
namespace Part35

open Date Part02

/-! ## r 35.1: duty to restrict expert evidence -/

/-- A piece of proposed or adduced expert evidence, for the purposes of
r 35.1. -/
structure EvidenceItem where
  /-- Is it reasonably required to resolve the proceedings? -/
  reasonablyRequired : Bool
  deriving DecidableEq, Repr

/-- r 35.1: expert evidence "shall be restricted" to what is reasonably
required to resolve the proceedings. This is a duty (of court and parties)
rather than a power; the model states it as a predicate on the
evidence. -/
abbrev restrictedAsRequired (es : List EvidenceItem) : Prop :=
  ∀ e ∈ es, e.reasonablyRequired = true

/-! ## r 35.2: definitions -/

/-- A person who may or may not be an "expert" within Part 35. -/
structure Person where
  /-- r 35.2(1): instructed to give or prepare expert evidence for the
  purpose of the proceedings. A treating doctor or a witness who happens to
  have expertise but is not so instructed is not an "expert" in this Part. -/
  instructedForProceedings : Bool
  /-- r 35.2(2): the number of parties on whose behalf the person is
  instructed to prepare a report for the court. -/
  instructingParties : Nat
  deriving DecidableEq, Repr

/-- r 35.2(1). -/
abbrev Person.isExpert (p : Person) : Prop := p.instructedForProceedings = true

/-- r 35.2(2): a single joint expert is an expert instructed on behalf of two
or more parties.

Modelling choice: the words "(including the claimant)" are read as confirming
that the claimant counts among the two or more parties, not as a requirement
that the claimant be one of them. -/
abbrev Person.isSingleJointExpert (p : Person) : Prop :=
  p.isExpert ∧ 2 ≤ p.instructingParties

/-- A single joint expert is an expert. -/
theorem Person.sje_isExpert (p : Person) (h : p.isSingleJointExpert) : p.isExpert := h.1

/-! ## r 35.3: the overriding duty to the court -/

/-- The obligations an expert may owe. -/
inductive Duty
  /-- r 35.3(1): to help the court on matters within the expert's expertise. -/
  | toCourt
  /-- An obligation to the person who instructed the expert. -/
  | toInstructingParty
  /-- An obligation to the person paying the expert. -/
  | toPayer
  deriving DecidableEq, Repr

/-- r 35.3(2): where the expert's duties conflict, which prevails. The duty
to the court overrides the other two; as between the other two the rule says
nothing, and the model returns the first. -/
def prevails : Duty → Duty → Duty
  | .toCourt, _ => .toCourt
  | _, .toCourt => .toCourt
  | d, _ => d

/-- **r 35.3(2)**: in any conflict involving the duty to the court, the duty
to the court prevails, whatever the order in which the duties are taken. -/
theorem court_duty_overrides (d : Duty) :
    prevails .toCourt d = .toCourt ∧ prevails d .toCourt = .toCourt := by
  cases d <;> exact ⟨rfl, rfl⟩

/-! ## r 35.4: the court's power to restrict expert evidence -/

/-- r 35.4(2): an application for permission to rely on expert evidence. -/
structure PermissionApplication where
  /-- r 35.4(2): an estimate of the costs of the proposed expert evidence. -/
  costsEstimate : Bool
  /-- r 35.4(2)(a): the field in which expert evidence is required. -/
  fieldIdentified : Bool
  /-- r 35.4(2)(a): the issues the expert evidence will address. -/
  issuesIdentified : Bool
  /-- r 35.4(2)(b): it is practicable to name the proposed expert. -/
  namingPracticable : Bool
  /-- r 35.4(2)(b): the proposed expert is named. -/
  expertNamed : Bool
  deriving DecidableEq, Repr

/-- r 35.4(2): the application contains what the rule requires. -/
abbrev PermissionApplication.complete (a : PermissionApplication) : Prop :=
  a.costsEstimate = true ∧ a.fieldIdentified = true ∧ a.issuesIdentified = true ∧
    (a.namingPracticable = true → a.expertNamed = true)

/-- r 35.4(3): permission is "in relation only to" the expert named or the
field identified. -/
inductive PermissionScope
  | namedExpert (name : String)
  | field (f : String)
  deriving DecidableEq, Repr

/-- The expert whose evidence a party proposes to call or put in. -/
structure ProposedExpert where
  name : String
  field : String
  deriving DecidableEq, Repr

/-- r 35.4(3): does a grant of permission cover this expert? -/
def PermissionScope.covers : PermissionScope → ProposedExpert → Bool
  | .namedExpert n, e => n == e.name
  | .field f, e => f == e.field

/-- r 35.4(1): a party may call an expert, or put in evidence an expert's
report, only if the court has given permission covering that expert. -/
abbrev mayAdduce (grants : List PermissionScope) (e : ProposedExpert) : Prop :=
  ∃ g ∈ grants, g.covers e = true

instance (grants : List PermissionScope) (e : ProposedExpert) :
    Decidable (mayAdduce grants e) :=
  inferInstanceAs (Decidable (∃ g ∈ grants, g.covers e = true))

/-- **r 35.4(1)**: no party may call an expert or put in evidence an expert's
report without the court's permission. -/
theorem no_expert_without_permission (e : ProposedExpert) : ¬ mayAdduce [] e := by
  rintro ⟨g, hg, -⟩
  cases hg

/-- **r 35.4(3)**: permission for a named expert does not extend to another
expert, even in the same field. -/
theorem named_permission_not_transferable (n : String) (e : ProposedExpert)
    (h : e.name ≠ n) : ¬ mayAdduce [.namedExpert n] e := by
  rintro ⟨g, hg, hc⟩
  simp only [List.mem_singleton] at hg
  subst hg
  simp only [PermissionScope.covers, beq_iff_eq] at hc
  exact h hc.symm

/-- r 35.4(3A): where a claim is allocated to the small claims track or the
fast track, permission will *normally* be for only one expert on a particular
issue. `some 1` is that normal ceiling; `none` means the rule sets no
default.

Modelling choice: "normally" states a default, not a bar, so this is the
default number per issue and not a hard limit. The intermediate track is
not within (3A).

On legislation.gov.uk (current to 14 Dec 2026), (3A) names only the small
claims track and the fast track. -/
def normalExpertsPerIssue : Track → Option Nat
  | .smallClaims => some 1
  | .fast => some 1
  | _ => none

/-- r 35.4(3A) does not apply to the multi-track. -/
example : normalExpertsPerIssue .multi = none := rfl

/-- r 35.5(2), r 35.4(3A): the tracks with the restrictive default. -/
def lowValueTrack : Track → Bool
  | .smallClaims => true
  | .fast => true
  | _ => false

theorem normalExpertsPerIssue_eq (t : Track) :
    normalExpertsPerIssue t = if lowValueTrack t then some 1 else none := by
  cases t <;> rfl

/-- r 35.4(3B)(b), (3C)(b): the disciplines whose further reports must be
fixed cost medical reports. -/
inductive Discipline
  | consultantOrthopaedicSurgeon
  | consultantAandE
  /-- registered with the General Medical Council. -/
  | generalPractitioner
  /-- registered with the Health and Care Professions Council. -/
  | physiotherapist
  | other (name : String)
  deriving DecidableEq, Repr

def Discipline.listed : Discipline → Bool
  | .other _ => false
  | _ => true

/-- The kind of personal injury claim for r 35.4(3B)–(3F). The definitions
of "soft tissue injury claim" and "whiplash injury" are in the protocols
named in r 35.4(3G) and are taken as inputs. -/
inductive InjuryClaim
  | softTissue
  | whiplash
  | otherClaim
  deriving DecidableEq, Repr

/-- A proposed medical report in a soft tissue or whiplash claim. -/
structure MedicalReport where
  /-- The report would be the first (initial) report. -/
  initial : Bool
  /-- It is a fixed cost medical report within the protocol definitions
  (r 35.4(3G)). -/
  fixedCost : Bool
  discipline : Discipline
  /-- r 35.4(3E): it concerns a more serious injury suffered on the same
  occasion as the whiplash injury. -/
  moreSeriousInjury : Bool
  /-- r 35.4(3E)(a): from a doctor on the GMC Specialist Register. -/
  gmcSpecialistRegister : Bool
  /-- r 35.4(3E)(b): it provides evidence of the whiplash injury. -/
  evidencesWhiplash : Bool
  deriving DecidableEq, Repr

/-- r 35.4(3E): the more-serious-injury report may be used instead of a fixed
cost medical report. -/
abbrev MedicalReport.seriousInjuryException (r : MedicalReport) : Prop :=
  r.moreSeriousInjury = true ∧ r.gmcSpecialistRegister = true ∧ r.evidencesWhiplash = true

/-- r 35.4(3B)(b), (3C)(a)(ii)–(b), (3E): whether permission for the report is
*available* in a soft tissue or whiplash claim, as to the fixed-cost
requirement. In other claims the sub-rules impose nothing.

Modelling choice: (3E) ("instead of a fixed cost medical report under
paragraph (3C)") is applied only to whiplash claims, and to both initial and
further reports. -/
abbrev fixedCostRequirementMet (c : InjuryClaim) (r : MedicalReport) : Prop :=
  match c with
  | .softTissue => (r.initial = true → r.fixedCost = true) ∧
      (r.initial = false → r.discipline.listed = true → r.fixedCost = true)
  | .whiplash => r.seriousInjuryException ∨
      ((r.initial = true → r.fixedCost = true) ∧
        (r.initial = false → r.discipline.listed = true → r.fixedCost = true))
  | .otherClaim => True

instance (c : InjuryClaim) (r : MedicalReport) : Decidable (fixedCostRequirementMet c r) := by
  unfold fixedCostRequirementMet; split <;> infer_instance

/-- **r 35.4(3B)(b)**: in a soft tissue injury claim permission cannot be
given initially for a report that is not a fixed cost medical report. -/
theorem softTissue_initial_must_be_fixed_cost (r : MedicalReport)
    (hi : r.initial = true) (hf : r.fixedCost = false) :
    ¬ fixedCostRequirementMet .softTissue r := by
  rintro ⟨h, -⟩
  simp_all

/-- r 35.4(3B)(b): a further report from a discipline outside the list (say,
a consultant psychiatrist) need not be a fixed cost report. -/
example : fixedCostRequirementMet .softTissue
    ⟨false, false, .other "psychiatrist", false, false, false⟩ := by decide

/-- r 35.4(3B)(a), (3C)(a)(i): permission may *normally* only be given for
one medical report; again a default, not a bar. -/
def normalMedicalReports : InjuryClaim → Option Nat
  | .softTissue => some 1
  | .whiplash => some 1
  | .otherClaim => none

/-- r 35.4(3D), (3F): where a whiplash claimant lives outside England and
Wales the first report must come from someone recognised in their country of
practice as a medical expert qualified for whiplash diagnosis and prognosis,
unless the claimant chooses to be examined in England or Wales, when (3C)
applies instead. -/
structure ForeignWhiplash where
  livesOutsideEW : Bool
  examinedInEW : Bool
  /-- r 35.4(3F)(i)–(ii). -/
  firstReportByRecognisedLocalExpert : Bool
  deriving DecidableEq, Repr

/-- r 35.4(3D): (3C) (fixed cost reports) applies.

Modelling choice: (3C) is expressed to apply to every claim for a whiplash
injury, and (3D) says only that it applies where a claimant living outside
England and Wales chooses to be examined in England or Wales. (3D) and
"Unless paragraph (3D) applies" in (3F) are read as implying that (3C) does
not govern the first report of a claimant who lives outside England and
Wales and is examined abroad; (3F) governs it instead. -/
abbrev ForeignWhiplash.rule3CApplies (f : ForeignWhiplash) : Prop :=
  f.livesOutsideEW = false ∨ f.examinedInEW = true

/-- r 35.4(3F): the local-expert requirement is met (or does not apply). -/
abbrev ForeignWhiplash.rule3FMet (f : ForeignWhiplash) : Prop :=
  f.rule3CApplies ∨ f.firstReportByRecognisedLocalExpert = true

/-- r 35.4(3D), (3F): exactly one of the two regimes governs a whiplash
claimant's first report. -/
theorem ForeignWhiplash.one_regime (f : ForeignWhiplash) :
    f.rule3CApplies ↔ ¬ (f.livesOutsideEW = true ∧ f.examinedInEW = false) := by
  obtain ⟨a, b, c⟩ := f
  cases a <;> cases b <;> simp [ForeignWhiplash.rule3CApplies]

/-! ## r 35.5: written reports; attendance on the lower tracks -/

/-- r 35.5(2): whether the court has power to direct an expert to attend a
hearing. On the small claims and fast tracks it may do so only if necessary
in the interests of justice. (On other tracks r 35.5(1) leaves it to the
court.) -/
abbrev mayDirectAttendance (t : Track) (necessaryInInterestsOfJustice : Bool) : Prop :=
  lowValueTrack t = true → necessaryInInterestsOfJustice = true

theorem fastTrack_attendance_needs_necessity :
    ¬ mayDirectAttendance .fast false := by decide

/-! ## r 35.6: written questions to experts -/

/-- The expert to whom questions are put (r 35.6(1)). -/
inductive Addressee
  /-- (a) an expert instructed by another party. -/
  | otherPartysExpert
  /-- (b) a single joint expert appointed under r 35.7. -/
  | singleJoint
  deriving DecidableEq, Repr

/-- A set of written questions about an expert's report. -/
structure Questions where
  addressee : Addressee
  /-- r 35.6(1): the questions are proportionate. -/
  proportionate : Bool
  /-- r 35.6(2)(a): whether questions have already been put to this expert
  about this report. -/
  previouslyPut : Bool
  /-- Date of service of the expert's report (r 35.6(2)(b)). -/
  reportServed : Date
  /-- Date the questions are put. -/
  putOn : Date
  /-- r 35.6(2)(c): for the purpose only of clarification of the report. -/
  clarificationOnly : Bool
  /-- r 35.6(2)(i): the court gives permission. -/
  courtPermission : Bool
  /-- r 35.6(2)(ii): the other party agrees. -/
  otherPartyAgrees : Bool
  deriving DecidableEq, Repr

/-- r 35.6(2)(b): "within 28 days of service of the expert's report". -/
abbrev Questions.inTime (cal : Calendar) (q : Questions) : Prop :=
  withinDaysAfter cal 28 q.reportServed q.putOn

/-- r 35.6(1)–(2): the questions are properly put.

Modelling choice: the "unless" proviso (court permission or the other party's
agreement) relaxes only the three restrictions in r 35.6(2); the requirement
in r 35.6(1) that the questions be proportionate is not lifted by it. -/
abbrev Questions.permitted (cal : Calendar) (q : Questions) : Prop :=
  q.proportionate = true ∧
    ((q.previouslyPut = false ∧ q.inTime cal ∧ q.clarificationOnly = true) ∨
      q.courtPermission = true ∨ q.otherPartyAgrees = true)

/-- r 35.6(2)(b) as dates: in time means on or before the 28th day after
service. -/
theorem Questions.inTime_iff (cal : Calendar) (q : Questions) :
    q.inTime cal ↔ q.reportServed.num ≤ q.putOn.num ∧ q.putOn.num ≤ q.reportServed.num + 28 :=
  withinDaysAfter_long cal (by decide) _ _

/-- **r 35.6(2)**: questions put more than 28 days after service of the
report, without the court's permission or the other party's agreement, are
not properly put, however proper their content. -/
theorem late_questions_not_permitted (cal : Calendar) (q : Questions)
    (hlate : q.reportServed.num + 28 < q.putOn.num)
    (hp : q.courtPermission = false) (ha : q.otherPartyAgrees = false) :
    ¬ q.permitted cal := by
  rintro ⟨-, ⟨-, ht, -⟩ | h | h⟩
  · rw [Questions.inTime_iff] at ht; omega
  · simp_all
  · simp_all

/-- **r 35.6(2)(c)**: questions going beyond clarification (e.g. asking the
expert to address a new issue) need permission or agreement. -/
theorem nonclarifying_questions_need_consent (cal : Calendar) (q : Questions)
    (hc : q.clarificationOnly = false) (hp : q.courtPermission = false)
    (ha : q.otherPartyAgrees = false) : ¬ q.permitted cal := by
  rintro ⟨-, ⟨-, -, h⟩ | h | h⟩ <;> simp_all

/-- **r 35.6(2)(a)**: a second round of questions needs permission or
agreement. -/
theorem second_round_needs_consent (cal : Calendar) (q : Questions)
    (hprev : q.previouslyPut = true) (hp : q.courtPermission = false)
    (ha : q.otherPartyAgrees = false) : ¬ q.permitted cal := by
  rintro ⟨-, ⟨h, -, -⟩ | h | h⟩ <;> simp_all

/-- The other party's agreement makes late questions permissible (so long as
they are proportionate). -/
theorem agreement_cures_lateness (cal : Calendar) (q : Questions)
    (hprop : q.proportionate = true) (ha : q.otherPartyAgrees = true) :
    q.permitted cal :=
  ⟨hprop, .inr (.inr ha)⟩

/-- Report served Monday 3 March 2025: clarification questions may be put up
to Monday 31 March 2025, not on Tuesday 1 April. -/
example : (⟨.otherPartysExpert, true, false, Date.ofYMD 2025 3 3, Date.ofYMD 2025 3 31,
    true, false, false⟩ : Questions).permitted Calendar.englandWales := by decide
example : ¬ (⟨.otherPartysExpert, true, false, Date.ofYMD 2025 3 3, Date.ofYMD 2025 4 1,
    true, false, false⟩ : Questions).permitted Calendar.englandWales := by decide

/-- The 28-day period is over 5 days, so it runs through weekends and bank
holidays: a report served on Thursday 27 March 2025 must be questioned by
Thursday 24 April 2025, Easter notwithstanding. -/
example : lastDayWithin Calendar.englandWales 28 (Date.ofYMD 2025 3 27) =
    some (Date.ofYMD 2025 4 24) := by decide

/-- r 35.6(3): an expert's report together with the answers to questions put
under r 35.6(1). -/
structure Report where
  body : List String
  answers : List String
  deriving DecidableEq, Repr

/-- r 35.6(3): the answers are "treated as part of the expert's report", so
whatever is done with the report (disclosure, r 35.11 use at trial) carries
the answers with it. -/
def Report.contents (r : Report) : List String := r.body ++ r.answers

theorem Report.answers_part_of_report (r : Report) (a : String) (h : a ∈ r.answers) :
    a ∈ r.contents := List.mem_append_right _ h

/-- r 35.6(4)(i)–(ii): the orders available against the instructing party. -/
inductive NonAnswerSanction
  | mayNotRelyOnExpert
  | mayNotRecoverFees
  deriving DecidableEq, Repr

/-- r 35.6(4): the sanction power exists where a party put a written question
to an expert instructed by another party and the expert did not answer it.

Modelling choice: (4)(a) speaks only of "an expert instructed by another
party", so the r 35.6(4) power is not available against a single joint
expert's non-answer (other case management powers may be). -/
abbrev maySanctionNonAnswer (a : Addressee) (answered : Bool) (_s : NonAnswerSanction) : Prop :=
  a = .otherPartysExpert ∧ answered = false

theorem no_r35_6_4_sanction_for_sje (answered : Bool) (s : NonAnswerSanction) :
    ¬ maySanctionNonAnswer .singleJoint answered s := by
  rintro ⟨h, -⟩; cases h

/-! ## r 35.7: single joint experts -/

/-- r 35.7(1): the power to direct a single joint expert on an issue exists
where two or more parties wish to submit expert evidence on that issue. -/
abbrev mayDirectSingleJointExpert (partiesWishingToAdduce : Nat) : Prop :=
  2 ≤ partiesWishingToAdduce

/-- r 35.7(2): how the single joint expert is chosen. -/
inductive Selection
  /-- The relevant parties agree. -/
  | agreed
  /-- (a) the court selects from a list prepared or identified by the relevant
  parties. -/
  | courtFromPartiesList
  /-- (b) such other manner as the court directs. -/
  | otherManner
  deriving DecidableEq, Repr

/-- r 35.7(2): the court's selection routes are open only if the relevant
parties cannot agree. -/
abbrev selectionAvailable (partiesAgree : Bool) : Selection → Prop
  | .agreed => partiesAgree = true
  | _ => partiesAgree = false

/-! ## r 35.8: instructions to a single joint expert -/

/-- An instruction given by a relevant party to a single joint expert. -/
structure Instruction where
  sentToExpert : Date
  /-- The dates on which a copy went to each other relevant party
  (`none` = never). -/
  copiesToOthers : List (Option Date)
  deriving DecidableEq, Repr

/-- r 35.8(2): every other relevant party gets a copy "at the same time".

Modelling choice: "at the same time" is read as the same day. -/
abbrev Instruction.compliant (i : Instruction) : Prop :=
  ∀ c ∈ i.copiesToOthers, c = some i.sentToExpert

/-- r 35.8(4): pre-instruction directions. -/
structure FeeDirections where
  /-- (a) a cap on fees and expenses (pence); `none` = no cap. -/
  cap : Option Nat
  /-- (b) some or all of the relevant parties must pay that amount into
  court. -/
  paymentInRequired : Bool
  /-- Whether the payment in has been made. -/
  paidIn : Bool
  deriving DecidableEq, Repr

/-- r 35.8(4): the power to cap fees or require payment in may be used only
"before an expert is instructed". -/
abbrev mayGiveFeeDirections (expertInstructed : Bool) : Prop := expertInstructed = false

/-- The amount recoverable by the expert for fees and expenses, given the fee
claimed (pence), under any cap set by r 35.8(4)(a). -/
def FeeDirections.recoverable (f : FeeDirections) (claimed : Nat) : Nat :=
  match f.cap with
  | some c => min claimed c
  | none => claimed

theorem FeeDirections.recoverable_le_cap (f : FeeDirections) (c claimed : Nat)
    (h : f.cap = some c) : f.recoverable claimed ≤ c := by
  simp [FeeDirections.recoverable, h, Nat.min_le_right]

/-- r 35.8(5): how much the expert may claim from one relevant party, given
the total fee and, if the court has otherwise directed, that party's
directed share (pence). -/
def liabilityOfParty (total : Nat) (directedShare : Option Nat) : Nat :=
  match directedShare with
  | some s => s
  | none => total

/-- **r 35.8(5)**: unless the court otherwise directs, the relevant parties
are jointly and severally liable, so the expert may look to any one of them
for the whole fee. -/
theorem jointly_and_severally_liable (total : Nat) : liabilityOfParty total none = total := rfl

/-! ## r 35.9: information not reasonably available to another party -/

/-- r 35.9: the power to direct a party to record information in a document,
file it and serve it on the other party exists where the party has access to
information not reasonably available to that other party. -/
abbrev mayDirectInformation (hasAccess reasonablyAvailableToOther : Bool) : Prop :=
  hasAccess = true ∧ reasonablyAvailableToOther = false

/-! ## r 35.10: contents of report -/

/-- r 35.10(1)–(3): what a report must contain. -/
structure ReportContents where
  /-- (1) compliance with Practice Direction 35, taken as an input here.
  PD 35 is modelled in `CPR/PD/PD35.lean`, where `PD35.toRule` sets this
  field from the paras 3.2–3.3 contents and `PD35.complete_meets_r35_10` shows
  that a complete report meets r 35.10. -/
  compliesWithPD35 : Bool
  /-- (2) at the end, a statement that the expert understands and has
  complied with their duty to the court. -/
  statementOfDutyAtEnd : Bool
  /-- (3) the substance of all material instructions, written or oral. -/
  substanceOfInstructions : Bool
  deriving DecidableEq, Repr

abbrev ReportContents.complete (r : ReportContents) : Prop :=
  r.compliesWithPD35 = true ∧ r.statementOfDutyAtEnd = true ∧ r.substanceOfInstructions = true

/-- The orders a party may seek about the instructions (r 35.10(4)). -/
inductive InstructionsOrder
  /-- (a) disclosure of a specific document. -/
  | disclosureOfDocument
  /-- (b) questioning in court by a party other than the instructing party. -/
  | questioningByOtherParty
  /-- Questioning in court by the instructing party itself, which (b)
  excepts. -/
  | questioningByInstructingParty
  deriving DecidableEq, Repr

/-- r 35.10(4): the instructions are not privileged, but the court will not
order disclosure of a specific document or permit questioning (other than by
the instructing party) unless satisfied there are reasonable grounds to
consider the statement of instructions inaccurate or incomplete. -/
abbrev courtMayOrderOnInstructions (reasonableGroundsInaccurate : Bool) :
    InstructionsOrder → Prop
  | .questioningByInstructingParty => True
  | _ => reasonableGroundsInaccurate = true

instance (b : Bool) (o : InstructionsOrder) : Decidable (courtMayOrderOnInstructions b o) := by
  cases o <;> unfold courtMayOrderOnInstructions <;> infer_instance

/-- **r 35.10(4)**: without reasonable grounds to doubt the statement of
instructions, the other side can get neither disclosure of a specific
instruction document nor cross-examination on the instructions. -/
theorem no_instructions_disclosure_without_grounds :
    ¬ courtMayOrderOnInstructions false .disclosureOfDocument ∧
      ¬ courtMayOrderOnInstructions false .questioningByOtherParty := by decide

/-! ## rr 35.11, 35.13: use of reports at trial

This section combines r 35.4(1) (permission), r 35.11 (any party may use a
disclosed report) and r 35.13 (an undisclosed report cannot be used without
permission).
-/

/-- The parties, for the purposes of who may use a report. -/
inductive Party
  | claimant (i : Nat)
  | defendant (i : Nat)
  deriving DecidableEq, Repr

/-- The facts about one expert's report as at trial. -/
structure ReportAtTrial where
  /-- The party who instructed the expert (or obtained the report). -/
  owner : Party
  /-- r 35.4(1): the court has given permission covering this expert. -/
  permission35_4 : Bool
  /-- The report has been disclosed (by its owner). -/
  disclosed : Bool
  /-- r 35.13: the court has permitted the owner to use the undisclosed
  report or call the expert. -/
  permission35_13 : Bool
  deriving DecidableEq, Repr

/-- Whether `user` may use the report as evidence at trial (or, for the owner,
call the expert to give oral evidence).

* r 35.4(1): nobody may put the report in evidence without permission.
* r 35.11: once disclosed, *any* party may use it.
* r 35.13: if not disclosed, the owner may not use it, or call the expert,
  without the court's permission.

Modelling choice: r 35.11 is read as subject to r 35.4(1), so a disclosed
report can be used only if permission covers that expert (in practice the
permission given to the disclosing party). A non-owner cannot use a report
that has not been disclosed: r 35.13's permission is given to "a party who
fails to disclose", i.e. the owner. -/
abbrev ReportAtTrial.mayUse (r : ReportAtTrial) (user : Party) : Prop :=
  r.permission35_4 = true ∧
    (r.disclosed = true ∨ (user = r.owner ∧ r.permission35_13 = true))

/-- **r 35.4(1)**: without the court's permission no party, owner or not, may
put an expert's report in evidence. -/
theorem ReportAtTrial.no_use_without_permission (r : ReportAtTrial) (u : Party)
    (h : r.permission35_4 = false) : ¬ r.mayUse u := by
  rintro ⟨h', -⟩; simp_all

/-- **r 35.13**: a party who fails to disclose an expert's report may not use
it at trial (or call the expert) without the court's permission. -/
theorem ReportAtTrial.undisclosed_needs_permission (r : ReportAtTrial)
    (hd : r.disclosed = false) (hp : r.permission35_13 = false) : ¬ r.mayUse r.owner := by
  rintro ⟨-, h | ⟨-, h⟩⟩ <;> simp_all

/-- **r 35.11**: once a party has disclosed a report for which permission
has been given, any party, including an opponent, may use it at trial. The
disclosing party cannot prevent this by deciding not to rely on it. -/
theorem ReportAtTrial.disclosed_usable_by_any (r : ReportAtTrial) (u : Party)
    (hp : r.permission35_4 = true) (hd : r.disclosed = true) : r.mayUse u :=
  ⟨hp, .inl hd⟩

/-- An opponent can never use an undisclosed report. -/
theorem ReportAtTrial.opponent_cannot_use_undisclosed (r : ReportAtTrial) (u : Party)
    (hu : u ≠ r.owner) (hd : r.disclosed = false) : ¬ r.mayUse u := by
  rintro ⟨-, h | ⟨h, -⟩⟩
  · simp_all
  · exact hu h

/-! ## r 35.12: discussions between experts -/

/-- r 35.12(1)–(3): the directions the court may give "at any stage". -/
structure DiscussionDirection where
  /-- (2) the issues the experts must discuss (empty = unspecified). -/
  specifiedIssues : List String
  /-- (3) a joint statement of issues agreed and disagreed, with reasons for
  disagreement. -/
  statementRequired : Bool
  deriving DecidableEq, Repr

/-- r 35.12(3): the experts' joint statement. -/
structure JointStatement where
  agreed : List String
  disagreed : List String
  /-- A summary of reasons is given for each disagreed issue. -/
  reasonsForEachDisagreement : Bool
  deriving DecidableEq, Repr

abbrev JointStatement.compliant (s : JointStatement) : Prop :=
  s.disagreed = [] ∨ s.reasonsForEachDisagreement = true

/-- r 35.12(4): the content of the discussion may be referred to at trial
only if the parties agree. (The joint statement is a separate document.) -/
abbrev discussionReferable (partiesAgree : Bool) : Prop := partiesAgree = true

/-- r 35.12(5): an agreement between the experts binds the parties only if
the parties expressly agree to be bound. -/
abbrev expertsAgreementBinds (expertsAgreed partiesExpresslyAgreeToBeBound : Bool) : Prop :=
  expertsAgreed = true ∧ partiesExpresslyAgreeToBeBound = true

/-- **r 35.12(5)**: the experts' agreement alone never binds the parties. -/
theorem experts_agreement_alone_not_binding (a : Bool) : ¬ expertsAgreementBinds a false := by
  rintro ⟨-, h⟩; cases h

/-! ## r 35.14: expert's request for directions -/

/-- An expert's written request for directions (r 35.14(1)). -/
structure DirectionsRequest where
  filedOn : Date
  /-- When a copy went to the instructing party. -/
  copyToInstructing : Option Date
  /-- When a copy went to each other party. -/
  copiesToOthers : List (Option Date)
  /-- r 35.14(2): the court has ordered otherwise. -/
  courtOrderedOtherwise : Bool
  deriving DecidableEq, Repr

/-- `o` happened at least `n` clear days (r 2.8) before `e`. -/
abbrev givenAtLeastBefore (cal : Calendar) (n : Nat) (e : Date) : Option Date → Prop
  | none => False
  | some d => atLeastDaysBefore cal n e d

instance (cal : Calendar) (n : Nat) (e : Date) (o : Option Date) :
    Decidable (givenAtLeastBefore cal n e o) := by
  cases o <;> unfold givenAtLeastBefore <;> infer_instance

/-- r 35.14(2): copies to the instructing party at least 7 days, and to all
other parties at least 4 days, before filing. The 4-day period is "5 days or
less", so by r 2.8(4) weekends and bank holidays do not count. -/
abbrev DirectionsRequest.compliant (cal : Calendar) (r : DirectionsRequest) : Prop :=
  r.courtOrderedOtherwise = true ∨
    (givenAtLeastBefore cal 7 r.filedOn r.copyToInstructing ∧
      ∀ c ∈ r.copiesToOthers, givenAtLeastBefore cal 4 r.filedOn c)

/-- r 35.14(2)(a) as dates: the instructing party's copy must be sent no later
than 8 days before the filing date. -/
theorem instructing_copy_iff (cal : Calendar) (e d : Date) :
    givenAtLeastBefore cal 7 e (some d) ↔ d.num + 8 ≤ e.num :=
  atLeastDaysBefore_long cal (by decide) e d

/-- Filing on Friday 16 May 2025: the instructing party's copy is due by
Thursday 8 May. For the other parties, the 4 clear days must be business
days (12–15 May), so the last day is Sunday 11 May (in practice Friday 9
May); Monday 12 May is too late. -/
example : lastDayBefore Calendar.englandWales 7 (Date.ofYMD 2025 5 16) =
    some (Date.ofYMD 2025 5 8) := by decide
example : lastDayBefore Calendar.englandWales 4 (Date.ofYMD 2025 5 16) =
    some (Date.ofYMD 2025 5 11) := by decide
example : DirectionsRequest.compliant Calendar.englandWales
    ⟨Date.ofYMD 2025 5 16, some (Date.ofYMD 2025 5 8), [some (Date.ofYMD 2025 5 9)], false⟩ := by
  decide
/-- A copy to the other side sent on Monday 12 May is too late. -/
example : ¬ DirectionsRequest.compliant Calendar.englandWales
    ⟨Date.ofYMD 2025 5 16, some (Date.ofYMD 2025 5 8), [some (Date.ofYMD 2025 5 12)], false⟩ := by
  decide

/-! ## r 35.15: assessors -/

/-- The statutory bases for appointing an assessor (r 35.15(1)). -/
inductive AssessorPower
  /-- Senior Courts Act 1981, s 70. -/
  | sca1981s70
  /-- County Courts Act 1984, s 63. -/
  | cca1984s63
  deriving DecidableEq, Repr

/-- An assessor's appointment and the directions about it. -/
structure Assessor where
  appointedUnder : AssessorPower
  /-- r 35.15(3)(a): directed to prepare a report for the court. -/
  reportDirected : Bool
  /-- r 35.15(3)(b): directed to attend the trial to advise the court. -/
  attendanceDirected : Bool
  /-- The date of any report, and the trial start date. -/
  reportDate : Option Date
  trialStarts : Date
  /-- r 35.15(7): remuneration paid out of money provided by Parliament. -/
  publicMoney : Bool
  /-- r 35.15(6): a deposit has been ordered. -/
  depositOrdered : Bool
  depositPaid : Bool
  deriving DecidableEq, Repr

/-- r 35.15(4): a report prepared before the trial began is sent to each
party, and each may use it at trial. -/
abbrev Assessor.reportGoesToParties (a : Assessor) : Prop :=
  ∃ d, a.reportDate = some d ∧ d.num < a.trialStarts.num

/-- r 35.15(5), (7): the court fixes the remuneration and it forms part of
the costs of the proceedings, unless paid out of public money. -/
abbrev Assessor.remunerationPartOfCosts (a : Assessor) : Prop := a.publicMoney = false

/-- r 35.15(6)–(7): whether the assessor may be asked to act. -/
abbrev Assessor.mayBeAskedToAct (a : Assessor) : Prop :=
  a.publicMoney = true ∨ a.depositOrdered = false ∨ a.depositPaid = true

/-- **r 35.15(6)**: where the court has ordered a deposit for a privately
funded assessor, the assessor is not asked to act until it is paid. -/
theorem Assessor.waits_for_deposit (a : Assessor) (hpub : a.publicMoney = false)
    (ho : a.depositOrdered = true) (hp : a.depositPaid = false) : ¬ a.mayBeAskedToAct := by
  rintro (h | h | h) <;> simp_all

/-- **r 35.15(7)**: a publicly funded assessor may be asked to act without
any deposit being paid. -/
theorem Assessor.public_no_deposit_wait (a : Assessor) (h : a.publicMoney = true) :
    a.mayBeAskedToAct := .inl h

end Part35
end CPR
