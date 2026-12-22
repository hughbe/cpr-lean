import CPR.Part79.Main

/-!
# CPR Part 79, Section 4: general provisions applicable to Sections 2 and 3 (rr 79.15–79.30)

This file continues `CPR.Part79.Main`, which has the sources, the
differences between the two source pages and the rule table for the whole
Part.

This Section is the Part 79 closed material procedure. Rules stated in the
same terms as in Parts 76, 80, 82 or 88 are modelled in `CPR.ClosedMaterial`
(r 79.2, r 79.18(1)–(2), r 79.19, r 79.20(6)(a), rr 79.21(1)–(2) and
79.26(1)–(2), r 79.22(1), r 79.23(3), r 79.25(2), (4), r 79.26(6), r 79.27,
r 79.28(1)–(2), r 79.29(3), (6), r 79.30). It follows the Part 76 / Part 80
pattern with several differences, each proved or noted below:
* the public authority party is "the appropriate Minister" (the Secretary of
  State or the Treasury, r 79.1(2)(ac));
* a hearing from which a party is excluded must be attended by a special
  advocate (r 79.17(2)), and the Minister may not rely on closed material
  unless a special advocate "attends the hearing" (r 79.25(1)(b));
* the schedule of issues is due at least 7 days before the hearing
  (rr 79.21(3)(c), 79.26(3)(c));
* there is a disclosure duty in both directions (r 79.23) and a redaction
  regime (rr 79.24, 79.25(3));
* the special advocate may apply to move material from the closed to the
  open judgment (r 79.28(3)–(5));
* there is no counterpart to r 76.26(4) (evidence otherwise inadmissible);
* the parties are "the appropriate Minister", the "specially represented
  party" and any other party, so the rules on notification (r 79.16: a
  special advocate appointed "for the purposes of the proceedings"), the
  special advocate's communications (r 79.20(3)(d)(ii): no administrative
  contact with any other party) and evidence (r 79.22(4)–(4A)) are modelled
  here over `Person`;
* closed material is defined by three categories (r 79.1(2)(d)), and where
  the Minister does not serve, the court may direct non-reliance or
  concessions but not withdrawal of the matter (r 79.26(7)(b)(i)).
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

/-- Under Part 79 a party is never excluded from a hearing unless a special
advocate attends to represent it. -/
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

/-- r 79.18(1)–(2): the facts bearing on the duty to notify the Attorney
General. Paragraph (2) has the structure of r 76.23(2), save that (2)(a)(i)
reads "oppose the claim, application or appeal", (2)(a)(ii) reads "apply for
permission to withhold closed material from a party and
that party’s legal representative" and (2)(b) speaks of "a party other than
the appropriate Minister"; the duty is
`ClosedMaterial.AGNoticeFacts.mustNotifyAG`, with
`ClosedMaterial.mustNotifyAG_of`. -/
abbrev AGNotice := ClosedMaterial.AGNoticeFacts AGTrigger

/-- r 79.18(3): while proceedings are pending without a special advocate,
"any party" (including the Minister, r 79.1(2)(g)) may request an
appointment. -/
def mayRequestAppointment : Person → Bool
  | .minister | .claimant | .otherParty => true
  | _ => false

/-! r 79.19: the special advocate's functions, "for example" (a
non-exhaustive list): `ClosedMaterial.SAFunction.fourLimbList`. -/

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

/-! r 79.20(6)(a) (the specially represented party writes to the special
advocate only through a legal representative, in writing):
`ClosedMaterial.PartyToSA`. -/

/-! ## r 79.21: consideration of the Minister's objection

rr 79.21(1) and 79.26(1): the court will fix a hearing unless (a), (b) or
(c): `ClosedMaterial.IssueFacts.mustFixHearing` (with `issue` set to
`.communicationObjection` for r 79.21 and `.withholdingApplication` for
r 79.26), and `ClosedMaterial.sa_heard_orally`. r 79.21(1)(b)(ii) reads "to
uphold or dismiss that objection" where r 76.29(2)(b) reads "to uphold that
objection"; in both, the condition is that the court is satisfied that it
would be just to decide without a hearing. rr 79.21(2), 79.26(2): notice of non-challenge
"within 14 days after" service, or such other period as the court directs:
`ClosedMaterial.nonChallengeNoticeInTime`. -/

/-- rr 79.21(3)(c), 79.26(3)(c): the schedule of issues is filed "at least
7 days before the hearing" (7 clear days, r 2.8(3)). -/
abbrev scheduleInTime (cal : Calendar) (hearing d : Date) : Prop :=
  atLeastDaysBefore cal 7 hearing d

theorem scheduleInTime_iff (cal : Calendar) (hearing d : Date) :
    scheduleInTime cal hearing d ↔ d.num + 8 ≤ hearing.num :=
  atLeastDaysBefore_long cal (by decide) hearing d

/-- rr 79.21(4), 79.26(4): the hearing "must take place in the absence of
the specially represented party and that party's legal representative".

Modelling choice: the rules name only the specially represented party. A
hearing under these rules is fixed "for the appropriate Minister and the
special advocate to make oral representations" (rr 79.21(1), 79.26(1)) and
concerns closed material, so any other party (other than the Minister) is
treated as absent too. -/
def mayAttendObjectionHearing : Person → Bool
  | .claimant | .claimantLawyer | .otherParty => false
  | _ => true

/-! ## r 79.22: evidence

r 79.22(1) (Parts 31–33 do not apply): `ClosedMaterial.generalPartApplies`. -/

/-- r 79.22(4)–(4A): parties may adduce evidence and cross-examine in any part
of a hearing from which they are not excluded; the special advocate always.

[QA r79-22-4] r 79.22(4) reads "A party is entitled to adduce evidence and
to cross-examine witnesses during any part of a hearing from which a party
and that party’s legal representative are not excluded". Read literally,
the second "a party" may be any party, and the appropriate Minister is never
excluded, so every party would be entitled in every part of a hearing
(`mayAdduceEvidenceLiteral`). rr 76.26(5) and 80.22(5) tie the entitlement
to the party's own exclusion. Modelling choice: the second "a party" is read
as the party adducing the evidence. -/
def mayAdduceEvidence (who : Person) (partyExcluded : Bool) : Bool :=
  match who with
  | .minister | .specialAdvocate => true
  | .claimant | .otherParty => !partyExcluded
  | _ => false

/-- [QA r79-22-4] The literal reading of r 79.22(4): a party is entitled
where some party (here the appropriate Minister, who is never excluded) is
not excluded, so the specially represented party's own exclusion makes no
difference. Not adopted. -/
def mayAdduceEvidenceLiteral (who : Person) (_partyExcluded : Bool) : Bool :=
  match who with
  | .minister | .specialAdvocate | .claimant | .otherParty => true
  | _ => false

/-- [QA r79-22-4] The readings part in a closed part of a hearing: read
literally, the excluded claimant is entitled to adduce evidence there; on
the adopted reading it is not. -/
theorem adduce_readings_differ :
    mayAdduceEvidenceLiteral .claimant true = true ∧ mayAdduceEvidence .claimant true = false :=
  ⟨rfl, rfl⟩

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
must serve non-closed material that adversely affects its own case. -/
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

/-! r 79.23(3): the duty continues until the proceedings are determined
(`ClosedMaterial.dutyContinues`); r 79.23(4): material coming to attention
meanwhile must be filed and served "immediately". -/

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
choice as for `ClosedMaterial.ClosedState.mayRely`: permission to withhold is also
required.) -/
abbrev ClosedState.mayRely (s : ClosedState) : Prop :=
  s.saAppointed = true ∧ s.saAttends = true ∧ s.appliedForPermission = true ∧
    s.permissionGiven = true

/-- If an appointed special advocate does not attend, the Minister cannot
rely on closed material at that hearing, as if none had been appointed. -/
theorem no_reliance_if_sa_absent (s : ClosedState) (h : s.saAttends = false) : ¬ s.mayRely := by
  rintro ⟨-, h', -⟩
  rw [h] at h'
  cases h'

/-! r 79.25(2) (what is filed with the court and served on the special
advocate): `ClosedMaterial.ClosedFiling`; the summary under (2)(c) must be in
a form which can be served on "the specially represented party or that
party's legal representative". r 79.25(4) (amendment only with the special
advocate's agreement or the court's permission):
`ClosedMaterial.mayAmendClosed`. -/

/-! ## r 79.26: consideration of the Minister's application -/

/-- r 79.26(5): the court "will give permission" to withhold where it
considers disclosure would be contrary to the public interest. (Same
modelling choice as `ClosedMaterial.permissionToWithhold`, which models
rr 76.29(8), 80.25(8) and 88.28(8) over their own definition of material.) -/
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

/-! r 79.26(6) (summary directions): `ClosedMaterial.SummaryDirection`.

## rr 79.27–79.28: non-compliance and judgments

r 79.27: `ClosedMaterial.NonCompliance.mayProceedOnMaterial`. r 79.28(1)–(2)
("withhold all or some of its reasons"; separate judgment served on the
appropriate Minister and the special advocate):
`ClosedMaterial.Judgment.lawful`. -/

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

/-- r 79.28(5): both sides may file written submissions; the
court may decide with or without a hearing. -/
def writtenSubmissionsOpportunity : Person → Bool
  | .specialAdvocate | .minister => true
  | _ => false

/-! ## r 79.29: reconsideration

r 79.29(3) (the Minister may apply "within 5 days of being served with
notice") and r 79.29(6) (no service on another party before that time has
expired): `ClosedMaterial.reconsiderationInTime`,
`ClosedMaterial.courtMayServeParty` and `ClosedMaterial.courtMayServe_late`. -/

/-- r 79.29(4): what the Minister serves on any special advocate with the
application. Unlike r 76.33(4), (b) adds the order, direction or judgment
itself. -/
structure ReconsiderationService where
  copyOfApplication : Bool
  copyOfRelevantDocument : Bool
  copyOfNotice : Bool
  deriving DecidableEq, Repr

/-! r 79.30 (supply of court documents, extending to "any document relating
to such proceedings"): `ClosedMaterial.part5RuleApplies`. -/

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
example : ClosedMaterial.reconsiderationInTime ew (ymd 2026 12 9) (ymd 2026 12 16) := by decide
example : ClosedMaterial.courtMayServeParty ew (ymd 2026 12 9) (ymd 2026 12 17) := by decide

end GeneralExamples

end Part79
end CPR
