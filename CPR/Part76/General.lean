import CPR.Part76.Main

/-!
# CPR Part 76, Section 5: general provisions (rr 76.17–76.34)

Continuation of `CPR.Part76.Main`, split off for length; the module
docstring of `Main.lean` has the sources, the rule table for the whole Part
and the list of differences between justice.gov.uk and legislation.gov.uk.
This file holds the closed material procedure proper: hearings, the special
advocate, evidence, closed material, the order of filing, judgments and
reconsideration.
-/

namespace CPR
namespace Part76

open Date Part02

/-! ## Section 5: general provisions (rr 76.17–76.34) -/

/-- r 76.18: where control order proceedings must be issued. -/
def issueAddress : String :=
  "Administrative Court Office, Room C315, Royal Courts of Justice, Strand, London, WC2A 2LL"

/-- r 76.19: an application for an anonymity order. -/
structure AnonymityApplication where
  applicant : Applicant
  /-- (2): whether control order proceedings have been commenced. -/
  proceedingsCommenced : Bool
  /-- (3): whether notice is given to the other party. -/
  onNotice : Bool
  deriving DecidableEq, Repr

/-- r 76.19(1)–(3): either the controlled person or the Secretary of State
may apply, at any time, with or without notice. -/
abbrev AnonymityApplication.mayBeMade (_ : AnonymityApplication) : Prop := True

/-- Those who may be served with notice, receive material or be
communicated with. -/
inductive Person
  | court
  | secretaryOfState
  | relevantParty
  | relevantPartyLawyer
  | specialAdvocate
  | attorneyGeneral
  /-- Anyone else (administrative contacts, the public). -/
  | other
  deriving DecidableEq, Repr

/-- r 76.20: unless the court orders otherwise, it must serve notice of a
hearing on every party "whether or not entitled to attend" and on the
special advocate (if one is appointed for the hearing). -/
def mustNotify (courtOrdersOtherwise saAppointed : Bool) : Person → Bool
  | .secretaryOfState => !courtOrdersOtherwise
  | .relevantParty => !courtOrdersOtherwise
  | .specialAdvocate => !courtOrdersOtherwise && saAppointed
  | _ => false

/-- A relevant party excluded from a closed hearing is still told of it. -/
theorem excluded_party_still_notified (sa : Bool) : mustNotify false sa .relevantParty = true :=
  rfl

/-- r 76.21(1): proceedings that must be determined at a hearing. -/
inductive HearingKind
  /-- (a) full hearing under s 4(1)(b). -/
  | derogatingFullHearing
  /-- (b) hearing under s 3(2)(c) or (6)(b)/(c) directions. -/
  | nonDerogatingHearing
  /-- (c) s 10 appeal. -/
  | section10Appeal
  /-- (d) appeal to the Court of Appeal. -/
  | courtOfAppealAppeal
  /-- (e) hearing under r 76.29(2). -/
  | objectionHearing
  deriving DecidableEq, Repr

/-- r 76.21(2): circumstances displacing the hearing requirement for
appeals. -/
structure AppealCircumstances where
  /-- (a) appeal withdrawn by the controlled person. -/
  withdrawn : Bool
  /-- (b) the Secretary of State consents to the appeal being allowed. -/
  ssConsents : Bool
  /-- (c) controlled person outside the UK, or notice impracticable ... -/
  outsideUKOrNoticeImpracticable : Bool
  /-- ... and in either case unrepresented. -/
  unrepresented : Bool
  deriving DecidableEq, Repr

def AppealCircumstances.excepted (c : AppealCircumstances) : Bool :=
  c.withdrawn || c.ssConsents || (c.outsideUKOrNoticeImpracticable && c.unrepresented)

/-- r 76.21: whether the proceedings must be determined at a hearing. The
exceptions in r 76.21(2) apply only to appeals ((1)(c) and (d)). -/
def mustBeHeard (k : HearingKind) (c : AppealCircumstances) : Bool :=
  match k with
  | .section10Appeal | .courtOfAppealAppeal => !c.excepted
  | _ => true

/-- A full hearing on a derogating order is always held, whatever the
circumstances. -/
theorem derogating_always_heard (c : AppealCircumstances) :
    mustBeHeard .derogatingFullHearing c = true := rfl

/-- A represented controlled person abroad still gets a hearing of their
appeal unless they withdraw or the Secretary of State consents. -/
theorem represented_abroad_heard (c : AppealCircumstances)
    (hw : c.withdrawn = false) (hs : c.ssConsents = false) (hr : c.unrepresented = false) :
    mustBeHeard .section10Appeal c = true := by
  simp [mustBeHeard, AppealCircumstances.excepted, hw, hs, hr]

/-- r 76.22: privacy of a hearing. -/
structure HearingPrivacy where
  /-- (1): the court considers exclusion of the relevant party and their
  lawyer necessary to secure non-disclosure contrary to the public interest. -/
  exclusionNecessary : Bool
  /-- (2): some other good reason for privacy. -/
  otherGoodReason : Bool
  deriving DecidableEq, Repr

/-- r 76.22(1): exclusion and privacy are then *mandatory* ("must"). -/
def HearingPrivacy.mustExcludeAndSitInPrivate (h : HearingPrivacy) : Bool :=
  h.exclusionNecessary

/-- r 76.22: the power to sit in private exists in either case. -/
def HearingPrivacy.maySitInPrivate (h : HearingPrivacy) : Bool :=
  h.exclusionNecessary || h.otherGoodReason

/-! ### r 76.23: notice to the Attorney General; special advocate -/

/-- r 76.23(1): the events on which notice must be given. -/
inductive AGTrigger
  /-- (a) application under s 4(1). -/
  | s4Application
  /-- (b) application under s 3(1)(a). -/
  | s3PermissionApplication
  /-- (c) reference under s 3(3). -/
  | s3Reference
  /-- (d) being served with an application, claim or notice of appeal. -/
  | servedWithProceedings
  deriving DecidableEq, Repr

structure AGNoticeFacts where
  trigger : AGTrigger
  /-- (2)(a)(i): the Secretary of State intends to oppose. -/
  intendsToOppose : Bool
  /-- (2)(a)(ii): the Secretary of State intends to withhold closed material. -/
  intendsToWithhold : Bool
  /-- (2)(b): a special advocate is already appointed for the relevant party ... -/
  saAlreadyAppointed : Bool
  /-- ... and is prevented by r 76.25 from communicating with that party. -/
  saGagged : Bool
  deriving DecidableEq, Repr

/-- r 76.23(1)–(2): the Secretary of State must immediately notify the
Attorney General unless (a) there is no intention to oppose *or* none to
withhold closed material, or (b) an un-gagged special advocate is already
appointed.

Modelling choice: (2)(a) reads "does not intend to (i) oppose ... or (ii)
withhold". We read it as "does not intend to oppose, or does not intend to
withhold" (either suffices to displace the duty). -/
def AGNoticeFacts.mustNotifyAG (f : AGNoticeFacts) : Bool :=
  !(!f.intendsToOppose || !f.intendsToWithhold ||
    (f.saAlreadyAppointed && !f.saGagged))

/-- Where the Secretary of State intends both to oppose and to withhold
closed material, and no special advocate is available who can still talk
to the relevant party, the Attorney General must be notified. -/
theorem mustNotifyAG_of (f : AGNoticeFacts) (ho : f.intendsToOppose = true)
    (hw : f.intendsToWithhold = true) (hsa : f.saAlreadyAppointed = false ∨ f.saGagged = true) :
    f.mustNotifyAG = true := by
  rcases hsa with h | h <;> simp [AGNoticeFacts.mustNotifyAG, ho, hw, h]

/-- r 76.23(3)–(4): who may set an appointment in train. The Attorney
General "may appoint" (a discretion); while proceedings are pending without
a special advocate, the relevant party or the Secretary of State may ask. -/
def mayRequestAppointment : Person → Bool
  | .relevantParty | .secretaryOfState => true
  | _ => false

/-- r 76.24: the special advocate's functions. -/
inductive SAFunction
  /-- (a) submissions at hearings from which the party is excluded. -/
  | closedSubmissions
  /-- (b) adducing evidence and cross-examining witnesses at such hearings. -/
  | evidenceAndCrossExamination
  /-- (c) written submissions. -/
  | writtenSubmissions
  deriving DecidableEq, Repr

/-! ### r 76.25: special advocate communicating about the proceedings -/

/-- A communication by the special advocate about the proceedings. -/
structure SACommunication where
  recipient : Person
  /-- Whether the Secretary of State has served closed material on the
  special advocate (r 76.25(1)–(2)). -/
  afterClosedServed : Bool
  /-- Whether the court has given directions authorising it (r 76.25(4)). -/
  courtDirection : Bool
  /-- (3)(d): for an `other` recipient, communication is necessary for
  administrative purposes about matters not connected with the substance. -/
  administrativeOnly : Bool
  /-- (6)(b): the communication is only a written acknowledgment of receipt
  sent to the relevant party's legal representative. -/
  writtenAcknowledgment : Bool
  deriving DecidableEq, Repr

/-- r 76.25(3): persons the special advocate may always talk to. -/
def freeRecipient : Person → Bool
  | .court | .secretaryOfState | .attorneyGeneral => true
  | _ => false

/-- r 76.25(1)–(6): whether the communication is permitted. -/
def SACommunication.permitted (c : SACommunication) : Bool :=
  !c.afterClosedServed || c.courtDirection || freeRecipient c.recipient ||
    (c.recipient == .other && c.administrativeOnly) ||
    (c.recipient == .relevantPartyLawyer && c.writtenAcknowledgment)

/-- Before closed material is served the special advocate may talk freely,
including to the relevant party (r 76.25(1)). -/
theorem free_before_service (c : SACommunication) (h : c.afterClosedServed = false) :
    c.permitted = true := by
  simp [SACommunication.permitted, h]

/-- r 76.25(2): once closed material has been served on the special
advocate, communicating with the relevant party needs a court direction. -/
theorem gagged_after_service (c : SACommunication) (h : c.afterClosedServed = true)
    (hr : c.recipient = .relevantParty) (hp : c.permitted = true) :
    c.courtDirection = true := by
  simp [SACommunication.permitted, h, hr, freeRecipient] at hp
  exact hp

/-- With the relevant party's lawyer, the only thing allowed without a
direction is a written acknowledgment of receipt (r 76.25(6)(b)). -/
theorem lawyer_only_acknowledgment (c : SACommunication) (h : c.afterClosedServed = true)
    (hr : c.recipient = .relevantPartyLawyer) (hd : c.courtDirection = false)
    (hp : c.permitted = true) : c.writtenAcknowledgment = true := by
  simp [SACommunication.permitted, h, hr, hd, freeRecipient] at hp
  exact hp

/-- r 76.25(5)–(6)(a): the relevant party may still write to the special
advocate after service, but only through a legal representative in
writing. -/
structure PartyToSA where
  throughLegalRepresentative : Bool
  inWriting : Bool
  deriving DecidableEq, Repr

abbrev PartyToSA.permitted (p : PartyToSA) : Prop :=
  p.throughLegalRepresentative = true ∧ p.inWriting = true

/-! ## r 76.26: evidence -/

/-- r 76.26(1): Parts 31 (disclosure), 32 (evidence) and 33 (miscellaneous
evidence) do not apply in proceedings to which Part 76 applies. -/
def generalPartApplies (part : Nat) : Bool := !(part == 31 || part == 32 || part == 33)

theorem no_standard_disclosure : generalPartApplies 31 = false := rfl

/-- r 76.26(5)–(5A): who may adduce evidence and cross-examine at a given
part of a hearing. Parties may do so only where they are not excluded; the
special advocate always may. -/
def mayAdduceEvidence (who : Person) (partyExcluded : Bool) : Bool :=
  match who with
  | .secretaryOfState => true
  | .relevantParty => !partyExcluded
  | .specialAdvocate => true
  | _ => false

/-- In a closed session the special advocate is the only one able to test
the Secretary of State's evidence on the relevant party's behalf. -/
theorem closed_session_sa_only :
    mayAdduceEvidence .relevantParty true = false ∧
      mayAdduceEvidence .specialAdvocate true = true := ⟨rfl, rfl⟩

/-! ## r 76.28: closed material -/

/-- The state of play on an item of closed material. -/
structure ClosedState where
  /-- r 76.28(1)(a): the Secretary of State has applied for permission to
  withhold. -/
  appliedForPermission : Bool
  /-- A special advocate has been appointed for the relevant party. -/
  saAppointed : Bool
  /-- r 76.29: the court has given permission to withhold. -/
  permissionGiven : Bool
  deriving DecidableEq, Repr

/-- r 76.28(1)(b): the Secretary of State may not rely on closed material at a
hearing on notice unless a special advocate has been appointed.

Modelling choice: r 76.28(1)(a) requires permission to withhold; we treat
reliance on still-withheld material as also needing that permission (or
r 76.29(7) would bite). -/
abbrev ClosedState.mayRely (s : ClosedState) : Prop :=
  s.saAppointed = true ∧ s.appliedForPermission = true ∧ s.permissionGiven = true

/-- No special advocate, no reliance on closed material. -/
theorem no_reliance_without_sa (s : ClosedState) (h : s.saAppointed = false) :
    ¬ s.mayRely := by
  rintro ⟨h', -⟩
  rw [h] at h'
  cases h'

/-- r 76.28(2): what is filed with the court and served on the special
advocate. -/
structure ClosedFiling where
  closedMaterial : Bool
  reasonsForWithholding : Bool
  /-- (c) whether the Secretary of State considers a summary possible
  without disclosure contrary to the public interest. -/
  summaryPossible : Bool
  summary : Bool
  deriving DecidableEq, Repr

abbrev ClosedFiling.complete (f : ClosedFiling) : Prop :=
  f.closedMaterial = true ∧ f.reasonsForWithholding = true ∧
    (f.summaryPossible = true → f.summary = true)

/-- r 76.28(3): amendment or supplement only with the special advocate's
agreement or the court's permission. -/
abbrev mayAmendClosed (saAgrees courtPermits : Bool) : Prop :=
  saAgrees = true ∨ courtPermits = true

/-! ## r 76.29: consideration of the Secretary of State's objection or
application -/

/-- r 76.29(1): what the court is considering. -/
inductive Issue
  /-- (1)(a): an objection under r 76.25(5)(b) to a proposed communication
  (or to its form). -/
  | communicationObjection
  /-- (1)(b): an application under r 76.28 to withhold closed material. -/
  | withholdingApplication
  deriving DecidableEq, Repr

structure IssueFacts where
  issue : Issue
  /-- (2)(a) the special advocate gives notice that they do not challenge. -/
  saDoesNotChallenge : Bool
  /-- (2)(b) the court previously considered the same or substantially the
  same objection or material ... -/
  previouslyConsidered : Bool
  /-- ... and is satisfied it would be just to decide without a hearing. -/
  justWithoutHearing : Bool
  /-- (2)(c) the Secretary of State and special advocate consent to a
  decision without a hearing. -/
  bothConsent : Bool
  deriving DecidableEq, Repr

/-- r 76.29(2): the court must fix a hearing for the Secretary of State and
the special advocate to make oral representations unless (a), (b) or (c). -/
def IssueFacts.mustFixHearing (f : IssueFacts) : Bool :=
  !(f.saDoesNotChallenge || (f.previouslyConsidered && f.justWithoutHearing) || f.bothConsent)

/-- The special advocate's right to be heard orally: if they challenge the
Secretary of State, have not consented to a paper decision, and the issue is
new to the court, there must be an oral hearing. -/
theorem sa_heard_orally (f : IssueFacts) (hc : f.saDoesNotChallenge = false)
    (hn : f.previouslyConsidered = false) (hcons : f.bothConsent = false) :
    f.mustFixHearing = true := by
  simp [IssueFacts.mustFixHearing, hc, hn, hcons]

/-- r 76.29(3): notice that the special advocate does not challenge must be
given within 14 days after service of the r 76.25(5)(b) notice or the
r 76.28(2) material, or such other period as the court directs. -/
abbrev nonChallengeNoticeInTime (cal : Calendar) (directed : Option Nat) (served d : Date) :
    Prop :=
  withinDaysAfter cal (directed.getD 14) served d

/-- r 76.29(4): the schedule of issues filed before a hearing. -/
structure Schedule where
  itemsInDispute : Bool
  briefReasons : Bool
  proposals : Bool
  filedBeforeHearing : Bool
  deriving DecidableEq, Repr

abbrev Schedule.compliant (s : Schedule) : Prop :=
  s.itemsInDispute = true ∧ s.briefReasons = true ∧ s.proposals = true ∧
    s.filedBeforeHearing = true

/-- r 76.29(5): who may attend a r 76.29 hearing. -/
def mayAttendObjectionHearing : Person → Bool
  | .relevantParty | .relevantPartyLawyer => false
  | _ => true

theorem party_absent_from_objection_hearing :
    mayAttendObjectionHearing .relevantParty = false ∧
      mayAttendObjectionHearing .relevantPartyLawyer = false ∧
      mayAttendObjectionHearing .specialAdvocate = true := ⟨rfl, rfl, rfl⟩

/-- r 76.29(8): the court must give permission to withhold where it
considers disclosure would be contrary to the public interest.

Modelling choice: the rule states only the "must" limb. Where disclosure
would *not* be contrary to the public interest the rules give no ground for
withholding (r 76.2(2) being the only justification), so we model
permission as given exactly when disclosure would be contrary. -/
def permissionToWithhold (m : Material) : Bool := m.contraryToPublicInterest

theorem must_permit (m : Material) (h : m.contraryToPublicInterest = true) :
    permissionToWithhold m = true := h

/-- r 76.29(6): on giving permission, the court must consider directing a
summary but must ensure no summary discloses anything contrary to the public
interest. -/
structure SummaryDirection where
  considered : Bool
  directed : Bool
  /-- Whether the directed summary contains material whose disclosure would
  be contrary to the public interest. -/
  containsContrary : Bool
  deriving DecidableEq, Repr

abbrev SummaryDirection.lawful (s : SummaryDirection) : Prop :=
  s.considered = true ∧ (s.directed = true → s.containsContrary = false)

/-- r 76.29(7): the court's options where it has refused permission (or
directed a summary) and the Secretary of State chooses not to serve. -/
inductive Consequence
  /-- (7)(b)(i): the matter is withdrawn from the court's consideration. -/
  | withdrawMatter
  /-- (7)(b)(ii): the Secretary of State may not rely on the material (or
  what is to be summarised). -/
  | noReliance
  deriving DecidableEq, Repr

/-- r 76.29(7)(b): which direction the court may give at a hearing on
notice. The Secretary of State is never required to serve (7)(a). -/
def availableConsequence (m : Material) : Consequence :=
  if m.mightAssistParty then .withdrawMatter else .noReliance

/-- Whichever direction is available, the unserved material cannot be used
against the relevant party: either the matter it bears on is withdrawn, or
reliance on it is barred. -/
theorem refused_material_never_used (m : Material) :
    availableConsequence m = .withdrawMatter ∨ availableConsequence m = .noReliance := by
  unfold availableConsequence
  cases m.mightAssistParty <;> simp

/-- Material that might help the relevant party is never merely excluded
from the Secretary of State's case: the whole matter goes. -/
theorem helpful_material_withdraws (m : Material) (h : m.mightAssistParty = true) :
    availableConsequence m = .withdrawMatter := by
  simp [availableConsequence, h]

/-! ## r 76.30: order of filing and service -/

/-- r 76.30(a)–(g), in order. -/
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

/-- Kind of material served. -/
inductive Kind
  | openMaterial
  | closedMaterial
  deriving DecidableEq, Repr

/-- What the Secretary of State serves, and on whom, at each step of
r 76.30. Service on "the relevant party or his legal representative" is
modelled as service on the relevant party. -/
def servedBySS : FilingStep → List (Person × Kind)
  | .b_ssServesOpen => [(.relevantParty, .openMaterial), (.specialAdvocate, .openMaterial)]
  | .e_ssServesFurtherOpen =>
    [(.relevantParty, .openMaterial), (.specialAdvocate, .openMaterial)]
  | .f_ssServesClosedOnSA => [(.specialAdvocate, .closedMaterial)]
  | _ => []

/-- The central guarantee of the closed material procedure: in the r 76.30
sequence closed material is served on nobody but the special advocate. -/
theorem closed_only_to_sa (s : FilingStep) (p : Person)
    (h : (p, Kind.closedMaterial) ∈ servedBySS s) : p = .specialAdvocate := by
  cases s <;> simp [servedBySS] at h
  exact h

/-- In particular, closed material is never served on the relevant party. -/
theorem closed_never_to_party (s : FilingStep) :
    (Person.relevantParty, Kind.closedMaterial) ∉ servedBySS s := by
  intro h
  cases closed_only_to_sa s _ h

/-- Closed material reaches the special advocate only after the relevant
party has filed its evidence (step (f) follows step (c)). This is what lets
the special advocate take instructions before being gagged by r 76.25(2). -/
theorem closed_after_party_evidence :
    FilingStep.c_partyEvidence.index < FilingStep.f_ssServesClosedOnSA.index := by decide

/-! ## r 76.31: failure to comply with directions -/

/-- r 76.31: the court may proceed on the material available only after it
has served a notice stating the failure, a time limit and the consequence,
and that notice has not been complied with in time. -/
structure NonCompliance where
  noticeServed : Bool
  /-- (1)(a)–(c): the notice states the failure, a time limit and the
  warning. -/
  noticeComplete : Bool
  compliedWithinLimit : Bool
  deriving DecidableEq, Repr

abbrev NonCompliance.mayProceedOnAvailableMaterial (n : NonCompliance) : Prop :=
  n.noticeServed = true ∧ n.noticeComplete = true ∧ n.compliedWithinLimit = false

theorem no_proceeding_without_notice (n : NonCompliance) (h : n.noticeServed = false) :
    ¬ n.mayProceedOnAvailableMaterial := by
  rintro ⟨h', -⟩
  rw [h] at h'
  cases h'

/-! ## r 76.32: judgments -/

structure Judgment where
  /-- (1): reasons can be given in full without disclosure contrary to the
  public interest. -/
  fullReasonsDisclosable : Bool
  /-- The open judgment includes the full reasons. -/
  openIncludesFullReasons : Bool
  /-- (2): a separate written judgment with the reasons is served on the
  Secretary of State and the special advocate. -/
  closedJudgmentServed : Bool
  deriving DecidableEq, Repr

/-- r 76.32: reasons may be withheld only so far as necessary, and if the
open judgment lacks full reasons a closed judgment must be served. -/
abbrev Judgment.lawful (j : Judgment) : Prop :=
  (j.fullReasonsDisclosable = true → j.openIncludesFullReasons = true) ∧
    (j.openIncludesFullReasons = false → j.closedJudgmentServed = true)

/-! ## r 76.33: reconsideration on the Secretary of State's application -/

/-- r 76.33(3): the Secretary of State may apply "within 5 days of being
served with notice". As a period of 5 days or less, r 2.8(4) excludes
weekends and bank holidays. -/
abbrev reconsiderationInTime (cal : Calendar) (noticeServed d : Date) : Prop :=
  withinDaysAfter cal 5 noticeServed d

/-- r 76.33(6): the court may serve the relevant party on day `d` only once
the Secretary of State's time to apply has expired. -/
abbrev courtMayServeParty (cal : Calendar) (noticeServed d : Date) : Prop :=
  noticeServed.num ≤ d.num ∧ ¬ reconsiderationInTime cal noticeServed d

/-- While the Secretary of State may still apply, the court may not serve. -/
theorem no_service_in_window (cal : Calendar) (e d : Date)
    (h : reconsiderationInTime cal e d) : ¬ courtMayServeParty cal e d :=
  fun ⟨_, h'⟩ => h' h

/-- r 2.8(4) can only lengthen the r 76.33 window: the court can never serve
the relevant party within 6 calendar days of serving the notice on the
Secretary of State. -/
theorem courtMayServe_late (cal : Calendar) (e d : Date)
    (h : courtMayServeParty cal e d) : e.num + 6 ≤ d.num := by
  rcases h with ⟨h1, h2⟩
  have hle := clearDays_le cal 5 e d
  simp only [reconsiderationInTime, withinDaysAfter] at h2
  omega

/-- r 76.33(4): documents served on the special advocate with the
application. -/
structure ReconsiderationService where
  copyOfApplication : Bool
  copyOfNotice : Bool
  deriving DecidableEq, Repr

/-- r 76.33(5): r 76.29, except (6) and (7), applies to the application if a
special advocate has been appointed. -/
def r76_29ParagraphApplies (saAppointed : Bool) (para : Nat) : Bool :=
  saAppointed && para != 6 && para != 7

/-! ## r 76.34: supply of court documents -/

/-- r 76.34: unless the court directs otherwise, r 5.4 (register of claims),
r 5.4B and r 5.4C (supply of documents) do not apply. -/
def part5RuleApplies (courtDirects : Bool) (rule : String) : Bool :=
  courtDirects || !(rule == "5.4" || rule == "5.4B" || rule == "5.4C")

theorem no_nonparty_access : part5RuleApplies false "5.4C" = false := rfl

/-! ## Worked examples with real dates -/

section Examples

/-- r 76.33: notice served on the Secretary of State on Friday 4 December
2026. The weekend does not count (r 2.8(4)), so the last day to apply is
Friday 11 December and the court may serve the relevant party from Saturday
12 December. -/
example : (ymd 2026 12 4).weekday = .friday := by decide
example : reconsiderationInTime ew (ymd 2026 12 4) (ymd 2026 12 11) := by decide
example : ¬ reconsiderationInTime ew (ymd 2026 12 4) (ymd 2026 12 12) := by decide
example : ¬ courtMayServeParty ew (ymd 2026 12 4) (ymd 2026 12 11) := by decide
example : courtMayServeParty ew (ymd 2026 12 4) (ymd 2026 12 12) := by decide

/-- Over Christmas 2026: notice served Monday 21 December. Christmas Day
(Friday) and the substitute Boxing Day bank holiday (Monday 28th) do not
count, so the window runs to Wednesday 30 December. -/
example : reconsiderationInTime ew (ymd 2026 12 21) (ymd 2026 12 30) := by decide
example : courtMayServeParty ew (ymd 2026 12 21) (ymd 2026 12 31) := by decide

end Examples

end Part76
end CPR
