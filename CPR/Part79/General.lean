import CPR.Part79.Main

/-!
# CPR Part 79, Section 4: general provisions applicable to Sections 2 and 3 (rr 79.15–79.30)

Continuation of `CPR.Part79.Main` (sources, differences between the two
source pages and the rule table for the whole Part are there).

This Section is the Part 79 closed material procedure. It follows the
Part 76 / Part 80 pattern with several differences, each proved or noted
below:
* the court acts for "the appropriate Minister" (Secretary of State or
  Treasury);
* a hearing from which a party is excluded must be attended by a special
  advocate (r 79.17(2)), and the Minister may not rely on closed material
  unless a special advocate "attends the hearing" (r 79.25(1)(b));
* the schedule of issues is due at least 7 days before the hearing
  (rr 79.21(3)(c), 79.26(3)(c));
* there is a disclosure duty in both directions (r 79.23) and a redaction
  regime (rr 79.24, 79.25(3));
* the special advocate may apply to move material from the closed to the
  open judgment (r 79.28(3)–(5));
* there is no counterpart to r 76.26(4) (evidence otherwise inadmissible).
-/

namespace CPR
namespace Part79

open Date Part02

/-! ## rr 79.15–79.17: scope, forum, notification, hearings -/

/-- r 79.15: Section 4 applies to all proceedings in Sections 2 and 3. -/
inductive Proceedings
  | section2Application
  | section3Appeal
  /-- An appeal to the Court of Appeal (rr 79.13, 79.14D). -/
  | courtOfAppealAppeal
  deriving DecidableEq, Repr

inductive Court
  | administrativeCourt
  | courtOfAppeal
  deriving DecidableEq, Repr

/-- r 79.15A: a Section 2 application and a Section 3 appeal must be started
and heard in the Administrative Court. -/
def forum : Proceedings → Court
  | .section2Application | .section3Appeal => .administrativeCourt
  | .courtOfAppealAppeal => .courtOfAppeal

/-- r 79.16: unless the court orders otherwise, notice of a hearing goes to
every party (whether or not entitled to attend) and to any special
advocate. -/
def mustNotify (courtOrdersOtherwise saAppointed : Bool) : Person → Bool
  | .minister | .claimant | .otherParty => !courtOrdersOtherwise
  | .specialAdvocate => !courtOrdersOtherwise && saAppointed
  | _ => false

/-- r 79.17(1)(a)–(e): circumstances in which no hearing is required. -/
structure NoHearingCircumstances where
  /-- (a) claimant withdraws. -/
  claimantWithdraws : Bool
  /-- (b) the Minister consents to the claim being allowed. -/
  ministerConsents : Bool
  /-- (c) appellant withdraws an appeal. -/
  appellantWithdraws : Bool
  /-- (d) respondent consents to the appeal being allowed. -/
  respondentConsents : Bool
  /-- (e) the parties agree to a determination without a hearing. -/
  partiesAgree : Bool
  deriving DecidableEq, Repr

/-- r 79.17(1): all Section 2 and 3 proceedings must be determined at a
hearing unless one of (a)–(e) applies. -/
def mustBeHeard (c : NoHearingCircumstances) : Bool :=
  !(c.claimantWithdraws || c.ministerConsents || c.appellantWithdraws ||
    c.respondentConsents || c.partiesAgree)

/-- Contested proceedings in which nobody has agreed to a paper
determination are always heard. -/
theorem contested_heard : mustBeHeard ⟨false, false, false, false, false⟩ = true := rfl

/-- r 79.17(2): a hearing (or part) from which a party other than the
Minister and its legal representative is excluded. -/
structure ClosedHearing where
  /-- The court considers exclusion necessary to secure non-disclosure. -/
  exclusionNecessary : Bool
  /-- The part is conducted in private. -/
  inPrivate : Bool
  /-- A special advocate attends to represent the excluded party. -/
  saAttends : Bool
  deriving DecidableEq, Repr

/-- r 79.17(2): where exclusion is necessary the court will direct it and
sit in private, "but attended by a special advocate". -/
abbrev ClosedHearing.lawful (h : ClosedHearing) : Prop :=
  h.exclusionNecessary = true → h.inPrivate = true ∧ h.saAttends = true

/-- Under Part 79 no party is ever shut out of a hearing without a special
advocate in the room to represent it. -/
theorem no_closed_hearing_without_sa (h : ClosedHearing) (hl : h.lawful)
    (he : h.exclusionNecessary = true) : h.saAttends = true := (hl he).2

/-! ## r 79.18: notice to the Attorney General -/

/-- r 79.18(1): the events on which notice must be given. -/
inductive AGTrigger
  /-- (a) the Minister is served with a claim form, application notice or
  appeal notice. -/
  | servedWithProceedings
  /-- (b) the Minister intends to file an appeal notice. -/
  | intendsToAppeal
  deriving DecidableEq, Repr

structure AGNoticeFacts where
  trigger : AGTrigger
  /-- (2)(a)(i) intends to oppose. -/
  intendsToOppose : Bool
  /-- (2)(a)(ii) intends to apply to withhold closed material. -/
  intendsToWithhold : Bool
  /-- (2)(b) a special advocate already represents a party other than the
  Minister ... -/
  saAlreadyAppointed : Bool
  /-- ... but is prevented by r 79.20 from communicating with that party. -/
  saGagged : Bool
  deriving DecidableEq, Repr

/-- r 79.18(1)–(2): whether the Minister must immediately notify the
Attorney General (same reading of "(a) does not intend to (i) ... or (ii)"
as for r 76.23(2)). -/
def AGNoticeFacts.mustNotifyAG (f : AGNoticeFacts) : Bool :=
  !(!f.intendsToOppose || !f.intendsToWithhold || (f.saAlreadyAppointed && !f.saGagged))

theorem mustNotifyAG_of (f : AGNoticeFacts) (ho : f.intendsToOppose = true)
    (hw : f.intendsToWithhold = true) (hsa : f.saAlreadyAppointed = false ∨ f.saGagged = true) :
    f.mustNotifyAG = true := by
  rcases hsa with h | h <;> simp [AGNoticeFacts.mustNotifyAG, ho, hw, h]

/-- r 79.18(3): while proceedings are pending without a special advocate,
"any party" (including the Minister, r 79.1(2)(g)) may request an
appointment. -/
def mayRequestAppointment : Person → Bool
  | .minister | .claimant | .otherParty => true
  | _ => false

/-- r 79.19: the special advocate's functions ("for example"). -/
inductive SAFunction
  | closedSubmissions
  | evidenceAndCrossExamination
  | applicationsAndDirections
  | writtenSubmissions
  deriving DecidableEq, Repr

/-! ## r 79.20: special advocate communications -/

structure SACommunication where
  recipient : Person
  /-- Whether the Minister has served closed material on the special
  advocate. -/
  afterClosedServed : Bool
  courtDirection : Bool
  administrativeOnly : Bool
  /-- (6)(b) a written acknowledgment of receipt to the specially
  represented party's legal representative. -/
  writtenAcknowledgment : Bool
  deriving DecidableEq, Repr

def freeRecipient : Person → Bool
  | .court | .minister | .attorneyGeneral => true
  | _ => false

/-- r 79.20(1)–(6). Under (3)(d) the administrative exception does not
extend to the specially represented party, its lawyer, or *any other party*
(other than the Minister) and its lawyer. -/
def SACommunication.permitted (c : SACommunication) : Bool :=
  !c.afterClosedServed || c.courtDirection || freeRecipient c.recipient ||
    (c.recipient == .other && c.administrativeOnly) ||
    (c.recipient == .claimantLawyer && c.writtenAcknowledgment)

theorem gagged_after_service (c : SACommunication) (h : c.afterClosedServed = true)
    (hr : c.recipient = .claimant ∨ c.recipient = .otherParty) (hp : c.permitted = true) :
    c.courtDirection = true := by
  rcases hr with hr | hr <;>
    simpa [SACommunication.permitted, h, hr, freeRecipient] using hp

/-! ## r 79.21: consideration of the Minister's objection -/

/-- r 79.21(1) and r 79.26(1): facts bearing on whether an oral hearing must
be fixed. -/
structure IssueFacts where
  saDoesNotChallenge : Bool
  previouslyConsidered : Bool
  justWithoutHearing : Bool
  bothConsent : Bool
  deriving DecidableEq, Repr

/-- rr 79.21(1), 79.26(1): the court will fix a hearing for the Minister and
the special advocate to make oral representations unless (a), (b) or (c). -/
def IssueFacts.mustFixHearing (f : IssueFacts) : Bool :=
  !(f.saDoesNotChallenge || (f.previouslyConsidered && f.justWithoutHearing) || f.bothConsent)

theorem sa_heard_orally (f : IssueFacts) (hc : f.saDoesNotChallenge = false)
    (hn : f.previouslyConsidered = false) (hcons : f.bothConsent = false) :
    f.mustFixHearing = true := by
  simp [IssueFacts.mustFixHearing, hc, hn, hcons]

/-- rr 79.21(2), 79.26(2): the special advocate's notice of non-challenge
within 14 days of service, or such other period as the court directs. -/
abbrev nonChallengeNoticeInTime (cal : Calendar) (directed : Option Nat) (served d : Date) :
    Prop :=
  withinDaysAfter cal (directed.getD 14) served d

/-- rr 79.21(3)(c), 79.26(3)(c): the schedule of issues is filed "at least
7 days before the hearing" (7 clear days, r 2.8(3)). -/
abbrev scheduleInTime (cal : Calendar) (hearing d : Date) : Prop :=
  atLeastDaysBefore cal 7 hearing d

theorem scheduleInTime_iff (cal : Calendar) (hearing d : Date) :
    scheduleInTime cal hearing d ↔ d.num + 8 ≤ hearing.num :=
  atLeastDaysBefore_long cal (by decide) hearing d

/-- rr 79.21(4), 79.26(4): who may attend the hearing. -/
def mayAttendObjectionHearing : Person → Bool
  | .claimant | .claimantLawyer | .otherParty => false
  | _ => true

/-! ## r 79.22: evidence -/

/-- r 79.22(1): Parts 31–33 do not apply. -/
def generalPartApplies (part : Nat) : Bool := !(part == 31 || part == 32 || part == 33)

/-- r 79.22(4)–(4A): parties may adduce evidence and cross-examine in any part
of a hearing from which they are not excluded; the special advocate always. -/
def mayAdduceEvidence (who : Person) (partyExcluded : Bool) : Bool :=
  match who with
  | .minister | .specialAdvocate => true
  | .claimant | .otherParty => !partyExcluded
  | _ => false

/-- r 79.22(2): how a witness's evidence may be given. Unlike r 76.26(2)(b)
and r 80.22(2)(b) ("in writing ... as the court directs"), the written form
is a witness statement; and there is no counterpart to r 76.26(4) or
r 80.22(4) letting the court receive otherwise inadmissible evidence. -/
inductive WitnessEvidenceForm
  | oral
  | witnessStatement
  deriving DecidableEq, Repr

/-! ## r 79.23: search for, filing and service of material -/

/-- r 79.23(1)(b): material other than closed material that the disclosing
party must file and serve. -/
structure DisclosableItem where
  closed : Bool
  reliedOn : Bool
  adverseToDiscloser : Bool
  supportsOtherParty : Bool
  deriving DecidableEq, Repr

/-- r 79.23(1)(b), (4): whether the item must be filed and served (on the
other party and any special advocate). Closed material is dealt with under
r 79.25 instead. -/
def DisclosableItem.mustServe (i : DisclosableItem) : Bool :=
  !i.closed && (i.reliedOn || i.adverseToDiscloser || i.supportsOtherParty)

/-- The disclosure duty is two-way and includes adverse material: a party
must serve non-closed material that hurts its own case. -/
theorem adverse_must_be_served (i : DisclosableItem) (hc : i.closed = false)
    (ha : i.adverseToDiscloser = true) : i.mustServe = true := by
  simp [DisclosableItem.mustServe, hc, ha]

/-- r 79.23(2): factors relevant to the reasonableness of a search. -/
inductive SearchFactor
  | amountOfMaterial
  | natureAndComplexity
  | control
  | easeAndExpenseOfRetrieval
  | significance
  deriving DecidableEq, Repr

/-- r 79.23(3): the duty continues until the proceedings are determined;
r 79.23(4): material coming to attention meanwhile must be filed and served
"immediately". -/
def dutyContinues (determined : Bool) : Bool := !determined

/-! ## rr 79.24–79.25: redaction and closed material -/

/-- r 79.24 and r 79.25(3): material redacted on grounds other than legal
professional privilege. -/
structure Redaction where
  /-- Whether the ground is legal professional privilege. -/
  privilege : Bool
  /-- r 79.24(a): the other party is told it has been redacted and why. -/
  partyNotified : Bool
  /-- r 79.24(b) / r 79.25(3)(a): an unredacted copy and explanation are
  filed with the court. -/
  unredactedFiled : Bool
  deriving DecidableEq, Repr

abbrev Redaction.compliant (r : Redaction) : Prop :=
  r.privilege = false → r.partyNotified = true ∧ r.unredactedFiled = true

/-- The Minister's position at a hearing on an item of closed material. -/
structure ClosedState where
  appliedForPermission : Bool
  saAppointed : Bool
  /-- r 79.25(1)(b): the special advocate attends the hearing. -/
  saAttends : Bool
  permissionGiven : Bool
  deriving DecidableEq, Repr

/-- r 79.25(1)(b): the Minister may not rely on closed material at a hearing
unless a special advocate has been appointed *and attends*. (Modelling
choice as for `Part76.ClosedState.mayRely`: permission to withhold is also
required.) -/
abbrev ClosedState.mayRely (s : ClosedState) : Prop :=
  s.saAppointed = true ∧ s.saAttends = true ∧ s.appliedForPermission = true ∧
    s.permissionGiven = true

/-- An appointed special advocate who does not attend is as good as none:
the Minister cannot rely on closed material at that hearing. -/
theorem no_reliance_if_sa_absent (s : ClosedState) (h : s.saAttends = false) : ¬ s.mayRely := by
  rintro ⟨-, h', -⟩
  rw [h] at h'
  cases h'

/-- r 79.25(2): what is filed with the court and served on the special
advocate. -/
structure ClosedFiling where
  closedMaterial : Bool
  reasons : Bool
  summaryPossible : Bool
  summary : Bool
  deriving DecidableEq, Repr

abbrev ClosedFiling.complete (f : ClosedFiling) : Prop :=
  f.closedMaterial = true ∧ f.reasons = true ∧ (f.summaryPossible = true → f.summary = true)

/-- r 79.25(4): amendment only with the special advocate's agreement or the
court's permission. -/
abbrev mayAmendClosed (saAgrees courtPermits : Bool) : Prop :=
  saAgrees = true ∨ courtPermits = true

/-! ## r 79.26: consideration of the Minister's application -/

/-- r 79.26(5): the court "will give permission" to withhold where it
considers disclosure would be contrary to the public interest. (Same
modelling choice as `Part76.permissionToWithhold`.) -/
def permissionToWithhold (m : Material) : Bool := m.contraryToPublicInterest

theorem must_permit (m : Material) (h : m.contraryToPublicInterest = true) :
    permissionToWithhold m = true := h

/-- r 79.26(7)(b): the court's options where it refused permission (or
directed a summary) and the Minister does not serve. -/
inductive Consequence
  /-- (i) the Minister must not rely on the material, or must make
  concessions or take other steps as the court specifies. -/
  | noRelianceOrConcessions
  /-- (ii) the Minister does not rely on the material (or summarised part). -/
  | noReliance
  deriving DecidableEq, Repr

/-- r 79.26(7)(b): (i) applies where the material might adversely affect the
Minister's case or support the specially represented party's case. Unlike
r 76.29(7)(b)(i), the court cannot withdraw the matter from consideration;
instead it may require concessions. -/
def availableConsequence (m : Material) : Consequence :=
  if m.helpsOtherSide then .noRelianceOrConcessions else .noReliance

theorem helpful_material_concessions (m : Material) (h : m.helpsOtherSide = true) :
    availableConsequence m = .noRelianceOrConcessions := by
  simp [availableConsequence, h]

/-- r 79.26(6): on permission, the court considers directing a summary but
ensures it contains nothing contrary to the public interest. -/
structure SummaryDirection where
  considered : Bool
  directed : Bool
  containsContrary : Bool
  deriving DecidableEq, Repr

abbrev SummaryDirection.lawful (s : SummaryDirection) : Prop :=
  s.considered = true ∧ (s.directed = true → s.containsContrary = false)

/-! ## rr 79.27–79.28: non-compliance and judgments -/

structure NonCompliance where
  noticeServed : Bool
  noticeComplete : Bool
  compliedWithinLimit : Bool
  deriving DecidableEq, Repr

/-- r 79.27: the court may proceed on the available material only after an
unanswered notice. -/
abbrev NonCompliance.mayProceed (n : NonCompliance) : Prop :=
  n.noticeServed = true ∧ n.noticeComplete = true ∧ n.compliedWithinLimit = false

/-- r 79.28: a judgment with withheld reasons. -/
structure Judgment where
  fullReasonsDisclosable : Bool
  openIncludesFullReasons : Bool
  /-- (2): separate written judgment served on the Minister and special
  advocate. -/
  closedJudgmentServed : Bool
  deriving DecidableEq, Repr

abbrev Judgment.lawful (j : Judgment) : Prop :=
  (j.fullReasonsDisclosable = true → j.openIncludesFullReasons = true) ∧
    (j.openIncludesFullReasons = false → j.closedJudgmentServed = true)

/-- r 79.28(3)–(5): the special advocate's application to move material from
the closed judgment into the open one. -/
structure AmendmentApplication where
  /-- (3): ground: the closed judgment contains material not in the open
  judgment whose disclosure would not be contrary to the public interest. -/
  groundStated : Bool
  /-- (4): copy served on the Minister. -/
  servedOnMinister : Bool
  deriving DecidableEq, Repr

/-- r 79.28(3): only available once a separate written judgment has been
served under (2). -/
abbrev mayApplyToAmend (closedJudgmentServed : Bool) (a : AmendmentApplication) : Prop :=
  closedJudgmentServed = true ∧ a.groundStated = true ∧ a.servedOnMinister = true

/-- r 79.28(5): both sides get the chance to file written submissions; the
court may decide with or without a hearing. -/
def writtenSubmissionsOpportunity : Person → Bool
  | .specialAdvocate | .minister => true
  | _ => false

/-! ## r 79.29: reconsideration -/

/-- r 79.29(3): the Minister may apply "within 5 days of being served with
notice"; a short period, so r 2.8(4) applies. -/
abbrev reconsiderationInTime (cal : Calendar) (noticeServed d : Date) : Prop :=
  withinDaysAfter cal 5 noticeServed d

/-- r 79.29(6): the court will not serve another party before the Minister's
time to apply has expired. -/
abbrev courtMayServeParty (cal : Calendar) (noticeServed d : Date) : Prop :=
  noticeServed.num ≤ d.num ∧ ¬ reconsiderationInTime cal noticeServed d

theorem courtMayServe_late (cal : Calendar) (e d : Date) (h : courtMayServeParty cal e d) :
    e.num + 6 ≤ d.num := by
  rcases h with ⟨h1, h2⟩
  have hle := clearDays_le cal 5 e d
  simp only [reconsiderationInTime, withinDaysAfter] at h2
  omega

/-- r 79.29(4): what the Minister serves on any special advocate with the
application. Unlike r 76.33(4), (b) adds the order, direction or judgment
itself. -/
structure ReconsiderationService where
  copyOfApplication : Bool
  copyOfRelevantDocument : Bool
  copyOfNotice : Bool
  deriving DecidableEq, Repr

/-! ## r 79.30: supply of court documents -/

/-- r 79.30: unless the court directs otherwise, rr 5.4, 5.4B and 5.4C do not
apply to the proceedings "or to any document relating to such
proceedings". -/
def part5RuleApplies (courtDirects : Bool) (rule : String) : Bool :=
  courtDirects || !(rule == "5.4" || rule == "5.4B" || rule == "5.4C")

/-! ## Examples -/

section GeneralExamples

/-- rr 79.21(3)(c), 79.26(3)(c): hearing fixed for Monday 14 December 2026;
seven clear days (7–13 December) must intervene, so the schedule must be
filed by Sunday 6 December (in practice Friday 4 December). -/
example : scheduleInTime ew (ymd 2026 12 14) (ymd 2026 12 6) := by decide
example : ¬ scheduleInTime ew (ymd 2026 12 14) (ymd 2026 12 7) := by decide
example : lastDayBefore ew 7 (ymd 2026 12 14) = some (ymd 2026 12 6) := by decide

/-- r 79.29: notice served on the Minister on Wednesday 9 December 2026: the
Minister may apply until Wednesday 16 December. -/
example : reconsiderationInTime ew (ymd 2026 12 9) (ymd 2026 12 16) := by decide
example : courtMayServeParty ew (ymd 2026 12 9) (ymd 2026 12 17) := by decide

end GeneralExamples

end Part79
end CPR
