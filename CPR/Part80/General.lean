import CPR.Part80.Main

/-!
# CPR Part 80, Section 4: general provisions (rr 80.13–80.30)

This file continues `CPR.Part80.Main`, which has the sources, the
differences between justice.gov.uk and legislation.gov.uk, and the rule
table.
This is the Part 80 closed material procedure. Rules stated in the same
terms as in Part 76 (and in some cases Parts 79, 82 and 88) are modelled in
`CPR.ClosedMaterial`; this file keeps the rules particular to Part 80. The
differences from Part 76 are:
* r 80.14(2): an address for Court of Appeal filings;
* r 80.17(2) and (4): further exceptions to the hearing requirement
  (discontinued review hearings; Court of Appeal dismissal on request,
  allowance by consent, strike-out);
* r 80.23(2): an express continuing duty of search and disclosure;
* r 80.25(3): "no later than the end of 14 days after";
* r 80.25(7)(b)(i): besides withdrawing the matter, the court may direct
  concessions or other steps;
* r 80.26(a): the Secretary of State files "any relevant material of which
  the Secretary of State is aware" (r 76.30(a): "all relevant material").
-/

namespace CPR
namespace Part80

open Date Part02 ClosedMaterial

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

/-! r 80.16 (notification of hearing): `ClosedMaterial.mustNotify`, over
`ClosedMaterial.Person`. -/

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

/-! r 80.18 (hearings in private): `ClosedMaterial.HearingPrivacy`. -/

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

/-- r 80.19(1)–(2): the facts bearing on the duty to notify the Attorney
General; the duty is `ClosedMaterial.AGNoticeFacts.mustNotifyAG`, with
`ClosedMaterial.mustNotifyAG_of` and `ClosedMaterial.no_notice_if_sa_free`.
r 80.19(3): `ClosedMaterial.mayRequestAppointment`. -/
abbrev AGNotice := AGNoticeFacts AGTrigger

/-! r 80.20 (functions of the special advocate):
`ClosedMaterial.SAFunction.threeLimbList`. r 80.21 (communicating about the
proceedings): `ClosedMaterial.SACommunication.permitted`, with
`ClosedMaterial.free_before_service` and
`ClosedMaterial.gagged_after_service`; r 80.21(6)(a):
`ClosedMaterial.PartyToSA`. -/

/-! ## rr 80.22–80.30

r 80.22 (evidence): (1) `ClosedMaterial.generalPartApplies`; (2)–(4)
`ClosedMaterial.EvidenceForm` ((4): evidence otherwise inadmissible); (5)–(6)
`ClosedMaterial.mayAdduceEvidence`. r 80.23(2): `ClosedMaterial.dutyContinues`.

r 80.24 (closed material): `ClosedMaterial.ClosedState.mayRely`,
`ClosedMaterial.no_reliance_without_sa`, `ClosedMaterial.ClosedFiling`,
`ClosedMaterial.mayAmendClosed`.

r 80.25 (consideration of the objection or application): (1)–(2)
`ClosedMaterial.IssueFacts.mustFixHearing`, with
`ClosedMaterial.sa_heard_orally` and `ClosedMaterial.each_exception_suffices`;
(3) `ClosedMaterial.nonChallengeNoticeInTime`; (5)
`ClosedMaterial.mayAttendObjectionHearing`; (6)
`ClosedMaterial.SummaryDirection`; (8) `ClosedMaterial.permissionToWithhold`.

r 80.26 (order of filing and service): `ClosedMaterial.FilingStep`,
`ClosedMaterial.servedBySS`, `ClosedMaterial.closed_only_to_sa`.
r 80.27: `ClosedMaterial.NonCompliance.mayProceedOnMaterial`. r 80.28:
`ClosedMaterial.Judgment.lawful`. r 80.29(2), (5):
`ClosedMaterial.reconsiderationInTime`, `ClosedMaterial.courtMayServeParty`;
r 80.29(3): `ClosedMaterial.ReconsiderationService`. r 80.30:
`ClosedMaterial.part5RuleApplies`. -/

/-- r 80.25(7)(b): the directions available at a hearing on notice where the
Secretary of State does not serve. Limb (i) allows the court to direct that
the matter is withdrawn "or that the Secretary of State makes such
concessions or takes such other steps as the court specifies". -/
abbrev availableConsequences (m : Material) : List Consequence :=
  ClosedMaterial.availableConsequences true m

/-- Where the material might assist the relevant party, both limb (i)
directions are available: withdrawal of the matter, or concessions or other
steps. -/
theorem helpful_material_withdraws (m : Material) (h : m.mightAssistParty = true) :
    availableConsequences m = [.withdrawMatter, .concessionsOrSteps] := by
  simp [availableConsequences, ClosedMaterial.availableConsequences, h]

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
