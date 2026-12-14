import CPR.Part80.Main

/-!
# CPR Part 80, Section 4: general provisions (rr 80.13–80.30)

Continuation of `CPR.Part80.Main` (sources, the differences between
justice.gov.uk and legislation.gov.uk, and the rule table are there).
This is the Part 80 closed material procedure. It follows Part 76 closely;
the differences from Part 76 are:
* r 80.14(2): an address for Court of Appeal filings;
* r 80.17(2) and (4): further exceptions to the hearing requirement
  (discontinued review hearings; Court of Appeal dismissal on request,
  allowance by consent, strike-out);
* r 80.23(2): an express continuing duty of search and disclosure;
* r 80.25(3): "no later than the end of 14 days after";
* r 80.25(7)(b)(i): besides withdrawing the matter, the court may direct
  concessions or other steps.
-/

namespace CPR
namespace Part80

open Date Part02

/-! ## rr 80.13–80.18 -/

/-- r 80.14: where proceedings are filed. -/
def filingAddress : AppealCourt → String
  /- (1) TPIM proceedings and relevant proceedings. -/
  | .highCourt =>
    "Administrative Court Office, Room C315, Royal Courts of Justice, Strand, London, WC2A 2LL"
  /- (2) appeals to the Court of Appeal. -/
  | .courtOfAppeal => "Civil Appeals Office, Room E307, Royal Courts of Justice, Strand, London, WC2A 2LL"

/-- r 80.15: the subject or the Secretary of State may apply for anonymity
at any time (even before proceedings) and without notice. -/
inductive AnonymityApplicant
  | subject
  | secretaryOfState
  deriving DecidableEq, Repr

inductive Person
  | court
  | secretaryOfState
  | relevantParty
  | relevantPartyLawyer
  | specialAdvocate
  | attorneyGeneral
  | other
  deriving DecidableEq, Repr

/-- r 80.16: unless the court directs otherwise, notice of a hearing goes to
every party (whether or not entitled to attend) and any special advocate. -/
def mustNotify (courtDirectsOtherwise saAppointed : Bool) : Person → Bool
  | .secretaryOfState | .relevantParty => !courtDirectsOtherwise
  | .specialAdvocate => !courtDirectsOtherwise && saAppointed
  | _ => false

/-- r 80.17(1): proceedings that must be determined at a hearing. -/
inductive HearingKind
  /-- (a) review hearing (s 9(1) TPIM Act / s 45(1) NSA). -/
  | reviewHearing
  /-- (b) appeal under s 16 TPIM Act / s 52 NSA. -/
  | appeal
  /-- (c) appeal to the Court of Appeal. -/
  | courtOfAppealAppeal
  /-- (d) hearing under r 80.25(2). -/
  | objectionHearing
  deriving DecidableEq, Repr

/-- r 80.17(2)–(4): circumstances displacing the hearing requirement. -/
structure Circumstances where
  /-- (2): the court discontinues the review hearing (s 9(3) / s 45(3)). -/
  reviewDiscontinued : Bool
  /-- (3)(a) appeal withdrawn by the subject. -/
  withdrawn : Bool
  /-- (3)(b) the Secretary of State consents to the appeal being allowed. -/
  ssConsents : Bool
  /-- (3)(c) subject outside the UK or notice impracticable ... -/
  outsideUKOrNoticeImpracticable : Bool
  /-- ... and unrepresented. -/
  unrepresented : Bool
  /-- (4)(a) the Court of Appeal grants the appellant's request to dismiss. -/
  caDismissesOnRequest : Bool
  /-- (4)(b) the Court of Appeal allows the appeal with consent. -/
  caAllowsByConsent : Bool
  /-- (4)(c) the Court of Appeal strikes out the appeal. -/
  caStrikesOut : Bool
  deriving DecidableEq, Repr

/-- r 80.17: whether a hearing is required. -/
def mustBeHeard (k : HearingKind) (c : Circumstances) : Bool :=
  match k with
  | .reviewHearing => !c.reviewDiscontinued
  | .appeal => !(c.withdrawn || c.ssConsents || (c.outsideUKOrNoticeImpracticable && c.unrepresented))
  | .courtOfAppealAppeal => !(c.caDismissesOnRequest || c.caAllowsByConsent || c.caStrikesOut)
  | .objectionHearing => true

/-- A r 80.25(2) hearing, once fixed, is always held. -/
theorem objection_hearing_always (c : Circumstances) : mustBeHeard .objectionHearing c = true :=
  rfl

/-- Each exception is tied to its own kind of proceedings: the subject's
being abroad and unrepresented never dispenses with a review hearing. -/
theorem review_not_excused_by_absence (c : Circumstances) (h : c.reviewDiscontinued = false) :
    mustBeHeard .reviewHearing c = true := by
  simp [mustBeHeard, h]

/-- r 80.18: privacy. Exclusion and privacy are mandatory where necessary to
secure non-disclosure; privacy is otherwise allowed for good reason. -/
structure HearingPrivacy where
  exclusionNecessary : Bool
  otherGoodReason : Bool
  deriving DecidableEq, Repr

def HearingPrivacy.mustExcludeAndSitInPrivate (h : HearingPrivacy) : Bool := h.exclusionNecessary

def HearingPrivacy.maySitInPrivate (h : HearingPrivacy) : Bool :=
  h.exclusionNecessary || h.otherGoodReason

/-! ## rr 80.19–80.21: special advocates -/

/-- r 80.19(1): events on which the Attorney General must be notified. -/
inductive AGTrigger
  /-- (a) application for permission (s 6(1)(b) TPIM Act / s 42(1)(b) NSA). -/
  | permissionApplication
  /-- (b) reference (Sch 2 para 3(1) / Sch 8 para 3(1)). -/
  | reference
  /-- (c) being served with an application, claim or notice of appeal. -/
  | servedWithProceedings
  deriving DecidableEq, Repr

structure AGNoticeFacts where
  trigger : AGTrigger
  intendsToOppose : Bool
  intendsToWithhold : Bool
  saAlreadyAppointed : Bool
  saGagged : Bool
  deriving DecidableEq, Repr

/-- r 80.19(1)–(2) (same reading of (2)(a) as `Part76`). -/
def AGNoticeFacts.mustNotifyAG (f : AGNoticeFacts) : Bool :=
  !(!f.intendsToOppose || !f.intendsToWithhold || (f.saAlreadyAppointed && !f.saGagged))

theorem mustNotifyAG_of (f : AGNoticeFacts) (ho : f.intendsToOppose = true)
    (hw : f.intendsToWithhold = true) (hsa : f.saAlreadyAppointed = false ∨ f.saGagged = true) :
    f.mustNotifyAG = true := by
  rcases hsa with h | h <;> simp [AGNoticeFacts.mustNotifyAG, ho, hw, h]

/-- An un-gagged special advocate already in place makes notice unnecessary. -/
theorem no_notice_if_sa_free (f : AGNoticeFacts) (ha : f.saAlreadyAppointed = true)
    (hg : f.saGagged = false) : f.mustNotifyAG = false := by
  simp [AGNoticeFacts.mustNotifyAG, ha, hg]

/-- r 80.20: functions of the special advocate. -/
inductive SAFunction
  | closedSubmissions
  | evidenceAndCrossExamination
  | writtenSubmissions
  deriving DecidableEq, Repr

structure SACommunication where
  recipient : Person
  afterClosedServed : Bool
  courtDirection : Bool
  administrativeOnly : Bool
  writtenAcknowledgment : Bool
  deriving DecidableEq, Repr

def freeRecipient : Person → Bool
  | .court | .secretaryOfState | .attorneyGeneral => true
  | _ => false

/-- r 80.21(1)–(6). -/
def SACommunication.permitted (c : SACommunication) : Bool :=
  !c.afterClosedServed || c.courtDirection || freeRecipient c.recipient ||
    (c.recipient == .other && c.administrativeOnly) ||
    (c.recipient == .relevantPartyLawyer && c.writtenAcknowledgment)

theorem free_before_service (c : SACommunication) (h : c.afterClosedServed = false) :
    c.permitted = true := by
  simp [SACommunication.permitted, h]

/-- r 80.21(2): after service of closed material, talking to the relevant
party requires a court direction. -/
theorem gagged_after_service (c : SACommunication) (h : c.afterClosedServed = true)
    (hr : c.recipient = .relevantParty) (hp : c.permitted = true) : c.courtDirection = true := by
  simpa [SACommunication.permitted, h, hr, freeRecipient] using hp

/-- r 80.21(6)(a): the relevant party may write to the special advocate only
through its legal representative, in writing. -/
abbrev partyMayWriteToSA (throughLawyer inWriting : Bool) : Prop :=
  throughLawyer = true ∧ inWriting = true

/-! ## rr 80.22–80.23: evidence and search -/

/-- r 80.22(1): Parts 31–33 do not apply. -/
def generalPartApplies (part : Nat) : Bool := !(part == 31 || part == 32 || part == 33)

/-- r 80.22(5)–(6). -/
def mayAdduceEvidence (who : Person) (partyExcluded : Bool) : Bool :=
  match who with
  | .secretaryOfState | .specialAdvocate => true
  | .relevantParty => !partyExcluded
  | _ => false

/-- r 80.22(4): the court may receive evidence that would otherwise be
inadmissible. -/
def mayReceiveOtherwiseInadmissible : Bool := true

/-- r 80.23(2): the duty to search, file and serve continues until the
proceedings are determined. -/
def dutyContinues (determined : Bool) : Bool := !determined

/-! ## r 80.24: closed material -/

structure ClosedState where
  appliedForPermission : Bool
  saAppointed : Bool
  permissionGiven : Bool
  deriving DecidableEq, Repr

/-- r 80.24(1)(b) (modelling choice as `Part76.ClosedState.mayRely`). -/
abbrev ClosedState.mayRely (s : ClosedState) : Prop :=
  s.saAppointed = true ∧ s.appliedForPermission = true ∧ s.permissionGiven = true

theorem no_reliance_without_sa (s : ClosedState) (h : s.saAppointed = false) : ¬ s.mayRely := by
  rintro ⟨h', -⟩
  rw [h] at h'
  cases h'

/-- r 80.24(2): filed with the court and served on the special advocate. -/
structure ClosedFiling where
  closedMaterial : Bool
  reasons : Bool
  summaryPossible : Bool
  summary : Bool
  deriving DecidableEq, Repr

abbrev ClosedFiling.complete (f : ClosedFiling) : Prop :=
  f.closedMaterial = true ∧ f.reasons = true ∧ (f.summaryPossible = true → f.summary = true)

/-- r 80.24(3). -/
abbrev mayAmendClosed (saAgrees courtPermits : Bool) : Prop :=
  saAgrees = true ∨ courtPermits = true

/-! ## r 80.25: consideration of the objection or application -/

structure IssueFacts where
  saDoesNotChallenge : Bool
  previouslyConsidered : Bool
  justWithoutHearing : Bool
  bothConsent : Bool
  deriving DecidableEq, Repr

/-- r 80.25(2). -/
def IssueFacts.mustFixHearing (f : IssueFacts) : Bool :=
  !(f.saDoesNotChallenge || (f.previouslyConsidered && f.justWithoutHearing) || f.bothConsent)

theorem sa_heard_orally (f : IssueFacts) (hc : f.saDoesNotChallenge = false)
    (hn : f.previouslyConsidered = false) (hcons : f.bothConsent = false) :
    f.mustFixHearing = true := by
  simp [IssueFacts.mustFixHearing, hc, hn, hcons]

/-- Each of the three exceptions on its own removes the obligation. -/
theorem each_exception_suffices (f : IssueFacts)
    (h : f.saDoesNotChallenge = true ∨ (f.previouslyConsidered = true ∧ f.justWithoutHearing = true)
      ∨ f.bothConsent = true) : f.mustFixHearing = false := by
  rcases h with h | ⟨h1, h2⟩ | h <;> simp [IssueFacts.mustFixHearing, *]

/-- r 80.25(3): "no later than the end of 14 days after" service, or other
period directed. -/
abbrev nonChallengeNoticeInTime (cal : Calendar) (directed : Option Nat) (served d : Date) :
    Prop :=
  withinDaysAfter cal (directed.getD 14) served d

/-- r 80.25(5): the relevant party and its lawyer are absent. -/
def mayAttendObjectionHearing : Person → Bool
  | .relevantParty | .relevantPartyLawyer => false
  | _ => true

/-- r 80.25(8): the court must give permission where disclosure would be
contrary to the public interest (modelling choice as in `Part76`). -/
def permissionToWithhold (m : Material) : Bool := m.contraryToPublicInterest

theorem must_permit (m : Material) (h : m.contraryToPublicInterest = true) :
    permissionToWithhold m = true := h

/-- r 80.25(6). -/
structure SummaryDirection where
  considered : Bool
  directed : Bool
  containsContrary : Bool
  deriving DecidableEq, Repr

abbrev SummaryDirection.lawful (s : SummaryDirection) : Prop :=
  s.considered = true ∧ (s.directed = true → s.containsContrary = false)

/-- r 80.25(7)(b). -/
inductive Consequence
  /-- (i) the matter is withdrawn, or the Secretary of State makes
  concessions or takes other steps as the court specifies. -/
  | withdrawOrConcessions
  /-- (ii) no reliance on the material. -/
  | noReliance
  deriving DecidableEq, Repr

def availableConsequence (m : Material) : Consequence :=
  if m.mightAssistParty then .withdrawOrConcessions else .noReliance

theorem helpful_material_withdraws (m : Material) (h : m.mightAssistParty = true) :
    availableConsequence m = .withdrawOrConcessions := by
  simp [availableConsequence, h]

/-! ## r 80.26: order of filing and service -/

inductive FilingStep
  | a_ssFilesRelevant
  | b_ssServesOpen
  | c_partyEvidence
  | d_ssFilesFurther
  | e_ssServesFurtherOpen
  | f_ssServesClosedOnSA
  | g_submissions
  deriving DecidableEq, Repr

def FilingStep.index : FilingStep → Nat
  | .a_ssFilesRelevant => 0 | .b_ssServesOpen => 1 | .c_partyEvidence => 2
  | .d_ssFilesFurther => 3 | .e_ssServesFurtherOpen => 4
  | .f_ssServesClosedOnSA => 5 | .g_submissions => 6

inductive Kind
  | openMaterial
  | closedMaterial
  deriving DecidableEq, Repr

def servedBySS : FilingStep → List (Person × Kind)
  | .b_ssServesOpen => [(.relevantParty, .openMaterial), (.specialAdvocate, .openMaterial)]
  | .e_ssServesFurtherOpen =>
    [(.relevantParty, .openMaterial), (.specialAdvocate, .openMaterial)]
  | .f_ssServesClosedOnSA => [(.specialAdvocate, .closedMaterial)]
  | _ => []

/-- r 80.26: closed material is served on nobody but the special advocate. -/
theorem closed_only_to_sa (s : FilingStep) (p : Person)
    (h : (p, Kind.closedMaterial) ∈ servedBySS s) : p = .specialAdvocate := by
  cases s <;> simp [servedBySS] at h
  exact h

theorem closed_never_to_party (s : FilingStep) :
    (Person.relevantParty, Kind.closedMaterial) ∉ servedBySS s := by
  intro h
  cases closed_only_to_sa s _ h

theorem closed_after_party_evidence :
    FilingStep.c_partyEvidence.index < FilingStep.f_ssServesClosedOnSA.index := by decide

/-! ## rr 80.27–80.30 -/

structure NonCompliance where
  noticeServed : Bool
  noticeComplete : Bool
  compliedWithinLimit : Bool
  deriving DecidableEq, Repr

/-- r 80.27. -/
abbrev NonCompliance.mayProceed (n : NonCompliance) : Prop :=
  n.noticeServed = true ∧ n.noticeComplete = true ∧ n.compliedWithinLimit = false

structure Judgment where
  fullReasonsDisclosable : Bool
  openIncludesFullReasons : Bool
  closedJudgmentServed : Bool
  deriving DecidableEq, Repr

/-- r 80.28. -/
abbrev Judgment.lawful (j : Judgment) : Prop :=
  (j.fullReasonsDisclosable = true → j.openIncludesFullReasons = true) ∧
    (j.openIncludesFullReasons = false → j.closedJudgmentServed = true)

/-- r 80.29(2): the Secretary of State may apply within 5 days (r 2.8(4)
applies). -/
abbrev reconsiderationInTime (cal : Calendar) (noticeServed d : Date) : Prop :=
  withinDaysAfter cal 5 noticeServed d

/-- r 80.29(5): no service on the relevant party before that time expires. -/
abbrev courtMayServeParty (cal : Calendar) (noticeServed d : Date) : Prop :=
  noticeServed.num ≤ d.num ∧ ¬ reconsiderationInTime cal noticeServed d

theorem courtMayServe_late (cal : Calendar) (e d : Date) (h : courtMayServeParty cal e d) :
    e.num + 6 ≤ d.num := by
  rcases h with ⟨h1, h2⟩
  have hle := clearDays_le cal 5 e d
  simp only [reconsiderationInTime, withinDaysAfter] at h2
  omega

/-- r 80.30. -/
def part5RuleApplies (courtDirects : Bool) (rule : String) : Bool :=
  courtDirects || !(rule == "5.4" || rule == "5.4B" || rule == "5.4C")

/-! ## Examples -/

section GeneralExamples

/-- r 80.29: notice served on the Secretary of State on Thursday 24 December
2026. Christmas Day, both weekends, the substitute Boxing Day holiday
(Monday 28 December) and New Year's Day do not count, so the five days are
29, 30, 31 December, 4 and 5 January: the Secretary of State may apply until
Tuesday 5 January 2027 and the court may serve the subject from Wednesday
6 January. -/
example : reconsiderationInTime ew (ymd 2026 12 24) (ymd 2027 1 5) := by decide
example : ¬ reconsiderationInTime ew (ymd 2026 12 24) (ymd 2027 1 6) := by decide
example : ¬ courtMayServeParty ew (ymd 2026 12 24) (ymd 2027 1 5) := by decide
example : courtMayServeParty ew (ymd 2026 12 24) (ymd 2027 1 6) := by decide

/-- r 80.25(3): material served on the special advocate on 1 December 2026:
notice of non-challenge by 15 December, or by a directed date. -/
example : nonChallengeNoticeInTime ew none (ymd 2026 12 1) (ymd 2026 12 15) := by decide
example : ¬ nonChallengeNoticeInTime ew none (ymd 2026 12 1) (ymd 2026 12 16) := by decide
example : nonChallengeNoticeInTime ew (some 21) (ymd 2026 12 1) (ymd 2026 12 22) := by decide

end GeneralExamples

end Part80
end CPR
