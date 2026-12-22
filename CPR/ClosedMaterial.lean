import CPR.Part01.Main
import CPR.Part02.Time

/-!
# The closed material procedure common to Parts 76, 79, 80, 82 and 88

Five Parts of the CPR set out a closed material procedure:

* Part 76: Prevention of Terrorism Act 2005 (control orders), Section 5
  (rr 76.17–76.34);
* Part 79: Counter-Terrorism Act 2008, Terrorist Asset-Freezing etc. Act 2010
  and Sanctions and Anti-Money Laundering Act 2018, Section 4
  (rr 79.15–79.30);
* Part 80: Terrorism Prevention and Investigation Measures Act 2011 and Part 2
  of the National Security Act 2023, Section 4 (rr 80.13–80.30);
* Part 82: Justice and Security Act 2013, Sections I and II
  (rr 82.1–82.18);
* Part 88: Counter-Terrorism and Security Act 2015, Section IV
  (rr 88.16–88.33).

Many of their rules are stated in the same terms (on legislation.gov.uk,
up to date to 14 December 2026; Part 79 to 10 December 2026). This module
holds one definition for each such rule. Each Part's own file keeps the
rules whose text differs in substance (different persons, tests, periods or
courts) and imports this module for the rest.

## Shared definitions and the rules they model

| Definition | Part 76 | Part 79 | Part 80 | Part 82 | Part 88 |
|---|---|---|---|---|---|
| `PublicInterestGround`, `Material.contraryToPublicInterest` | r 76.1(4) | — | r 80.1(4) | — | r 88.1(3) |
| `ObjectionTest`, `Material`, `Material.isClosed`, `Material.isOpen` | r 76.1(3)(b), (f) | — | r 80.1(3)(b), (f) | — | r 88.1(2)(b), (e) |
| `Step`, `Step.compatible`, `Step.dutiesMet`, `qualifiedObjectiveMet` | r 76.2 | r 79.2 | r 80.2 | — | r 88.2 |
| `Person` | Section 5 | — | Section 4 | — | Section IV |
| `mustNotify` | r 76.20 | — | r 80.16 | — | r 88.19 |
| `HearingPrivacy` | r 76.22 | — | r 80.18 | — | — |
| `AttendedHearing` | — | — | — | r 82.6 | r 88.21 |
| `AGNoticeFacts`, `AGNoticeFacts.mustNotifyAG` | r 76.23(1)–(2) | r 79.18(1)–(2) | r 80.19(1)–(2) | — | r 88.22(1)–(2) |
| `mayRequestAppointment` | r 76.23(4) | — | r 80.19(3) | — | r 88.22(3) |
| `SAFunction` | r 76.24 | r 79.19 | r 80.20 | r 82.10 | r 88.23 |
| `SACommunication`, `SACommunication.permitted` | r 76.25 | — | r 80.21 | — | r 88.24 |
| `PartyToSA` | r 76.25(6)(a) | r 79.20(6)(a) | r 80.21(6)(a) | r 82.11(6)(a) | r 88.24(6)(a) |
| `generalPartApplies` | r 76.26(1) | r 79.22(1) | r 80.22(1) | — | r 88.25(1) |
| `EvidenceForm` | r 76.26(2)–(4) | — | r 80.22(2)–(4) | r 82.12(1)–(3) | r 88.25(2)–(4) |
| `mayAdduceEvidence` | r 76.26(5)–(5A) | — | r 80.22(5)–(6) | — | — |
| `Advocate`, `advocateMayAdduce` | — | — | — | r 82.12(4)–(5) | r 88.25(5)–(6) |
| `dutyContinues` | — | r 79.23(3) | r 80.23(2) | — | — |
| `ClosedState`, `ClosedState.mayRely` | r 76.28(1) | — | r 80.24(1) | — | r 88.27(1) |
| `ClosedFiling` | r 76.28(2) | r 79.25(2) | r 80.24(2) | — | r 88.27(2) |
| `mayAmendClosed` | r 76.28(3) | r 79.25(4) | r 80.24(3) | r 82.13(3) | r 88.27(3) |
| `Issue`, `IssueFacts`, `IssueFacts.mustFixHearing` | r 76.29(1)–(2) | rr 79.21(1), 79.26(1) | r 80.25(1)–(2) | — | r 88.28(1)–(2) |
| `nonChallengeNoticeInTime` | r 76.29(3) | rr 79.21(2), 79.26(2) | r 80.25(3) | r 82.14(3) | r 88.28(3) |
| `mayAttendObjectionHearing` | r 76.29(5) | — | r 80.25(5) | — | r 88.28(5) |
| `SummaryDirection` | r 76.29(6) | r 79.26(6) | r 80.25(6) | — | r 88.28(6) |
| `Consequence`, `availableConsequences` | r 76.29(7) | — | r 80.25(7) | — | r 88.28(7) |
| `permissionToWithhold` | r 76.29(8) | — | r 80.25(8) | — | r 88.28(8) |
| `FilingStep`, `Kind`, `servedBySS` | r 76.30 | — | r 80.26 | — | r 88.29 |
| `NonCompliance`, `NonCompliance.mayProceedOnMaterial` | r 76.31 | r 79.27 | r 80.27 | r 82.15 | r 88.30 |
| `Judgment`, `Judgment.lawful` | r 76.32 | r 79.28(1)–(2) | r 80.28 | — | r 88.31 |
| `reconsiderationInTime`, `courtMayServeParty` | r 76.33(3), (6) | r 79.29(3), (6) | r 80.29(2), (5) | r 82.17(2), (5) | r 88.32(2), (5) |
| `ReconsiderationService` | r 76.33(4) | — | r 80.29(3) | r 82.17(3) | r 88.32(3) |
| `part5RuleApplies` | r 76.34 | r 79.30 | r 80.30 | r 82.18 | r 88.33 |
| `AppealCourt` | rr 76.12, 76.16 | — | rr 80.8, 80.12, 80.14 | — | — |

A dash means that the Part has no rule in the same terms, or that its rule
is stated for that Part's own persons or test (for example r 79.26(5) and
r 82.14(10), which correspond to r 76.29(8)); that Part's own file models
its rule. Where the shared rules differ in wording without differing in
substance, the docstring below records the difference.

The persons differ from Part to Part: the Secretary of State and the
"relevant party" in Parts 76, 80 and 88; "the appropriate Minister" (the
Secretary of State or the Treasury) and the "specially represented party"
in Part 79; "the relevant person", the Secretary of State and the
"specially represented party" in Part 82. Definitions in this module that
name persons (`Person`, `mustNotify`, `SACommunication`, `servedBySS`, ...)
use the vocabulary of Parts 76, 80 and 88 and are used only by those Parts.
-/

namespace CPR
namespace ClosedMaterial

open Date Part02

/-! ## Public interest and material (rr 76.1, 80.1, 88.1) -/

/-- r 76.1(4), r 80.1(4), r 88.1(3): disclosure is contrary to the public
interest if it is made contrary to the interests of national security, the
international relations of the United Kingdom or the detection and
prevention of crime, or in any other circumstances where disclosure is
likely to harm the public interest. (r 76.1(4) separates the first three
heads with commas only; the list is the same.) Part 79 has no definition of
its own; Part 82 uses the narrower test of damage to the interests of
national security. -/
inductive PublicInterestGround
  | nationalSecurity
  | internationalRelations
  | detectionAndPreventionOfCrime
  /-- "any other circumstances where disclosure is likely to harm the public
  interest". -/
  | otherLikelyHarm
  deriving DecidableEq, Repr

/-- The two definitions of closed and open material. -/
inductive ObjectionTest
  /-- r 76.1(3)(b), (f): closed material is relevant material the Secretary
  of State "objects to disclosing to a relevant party", on any ground. -/
  | anyObjection
  /-- r 80.1(3)(b), (f) and r 88.1(2)(b), (e): the objection must be "on the
  grounds that" disclosure is contrary to the public interest. -/
  | publicInterestObjection
  deriving DecidableEq, Repr

/-- An item of relevant material (r 76.1(3)(h), r 80.1(3)(g),
r 88.1(2)(f)). -/
structure Material where
  /-- The Secretary of State objects to disclosing it to a relevant party. -/
  ssObjects : Bool
  /-- The objection is made on the ground that disclosure is contrary to the
  public interest. -/
  onPublicInterestGround : Bool
  /-- The grounds (if any) on which its disclosure would be contrary to the
  public interest, as the court assesses them. -/
  harms : List PublicInterestGround
  /-- r 76.29(7)(b)(i), r 80.25(7)(b)(i), r 88.28(7)(b)(i): whether it, or
  anything required to be summarised, might be of assistance to the relevant
  party in relation to a matter under consideration by the court. -/
  mightAssistParty : Bool
  deriving DecidableEq, Repr

/-- r 76.1(4), r 80.1(4), r 88.1(3): disclosure is contrary to the public
interest iff at least one ground applies. -/
def Material.contraryToPublicInterest (m : Material) : Bool := !m.harms.isEmpty

/-- Under r 76.1(4), r 80.1(4) and r 88.1(3) any single ground, e.g.
international relations alone, makes disclosure contrary to the public
interest. -/
theorem Material.contrary_of_mem (m : Material) (g : PublicInterestGround)
    (h : g ∈ m.harms) : m.contraryToPublicInterest = true := by
  unfold Material.contraryToPublicInterest
  cases hm : m.harms with
  | nil => rw [hm] at h; cases h
  | cons _ _ => rfl

/-- Whether the Secretary of State's objection meets the given definition. -/
def Material.objectsUnder (m : Material) : ObjectionTest → Bool
  | .anyObjection => m.ssObjects
  | .publicInterestObjection => m.ssObjects && m.onPublicInterestGround

/-- r 76.1(3)(b), r 80.1(3)(b), r 88.1(2)(b): closed material. -/
def Material.isClosed (t : ObjectionTest) (m : Material) : Bool := m.objectsUnder t

/-- r 76.1(3)(f), r 80.1(3)(f), r 88.1(2)(e): open material. -/
def Material.isOpen (t : ObjectionTest) (m : Material) : Bool := !m.objectsUnder t

/-- Under either definition every item of relevant material is exactly one
of open and closed. -/
theorem Material.open_xor_closed (t : ObjectionTest) (m : Material) :
    m.isOpen t = !m.isClosed t := rfl

/-- Material that is closed under Parts 80 and 88 would be closed under
Part 76 too; the converse fails for an objection on another ground. -/
theorem Material.closed_publicInterest_imp_any (m : Material)
    (h : m.isClosed .publicInterestObjection = true) : m.isClosed .anyObjection = true := by
  simp only [Material.isClosed, Material.objectsUnder, Bool.and_eq_true] at h ⊢
  exact h.1

/-- Material subject to an objection on some other ground is closed material
under r 76.1(3)(b) and open material under r 80.1(3)(f) and r 88.1(2)(e). -/
example : (Material.mk true false [] false).isClosed .anyObjection = true ∧
    (Material.mk true false [] false).isOpen .publicInterestObjection = true := by decide

/-! ## The modified overriding objective (rr 76.2, 79.2, 80.2, 88.2) -/

/-- A step the court takes (or a reading of a rule it adopts) in proceedings
under Part 76, 79, 80 or 88. -/
structure Step where
  /-- The r 1.2 function the court is performing. -/
  function : Part01.CourtFunction
  /-- Whether the step would cause information to be disclosed contrary to
  the public interest (r 76.2(2), r 79.2(2), r 80.2(2), r 88.2(2)). -/
  disclosesContrary : Bool
  /-- Whether the court is satisfied that the material available enables it
  properly to determine the proceedings (r 76.2(3), r 79.2(3), r 80.2(3),
  r 88.2(3)). -/
  properlyDeterminable : Bool
  deriving DecidableEq, Repr

/-- r 76.2(1)–(2), r 79.2(1)–(2), r 80.2(1)–(2), r 88.2(1)–(2): the
overriding objective, and "so far as relevant" (r 88.2(1): "so far as
possible") any other rule, must be read and given effect compatibly with the
court's duty to ensure that information is not disclosed contrary to the
public interest. (r 79.2(2) says "will ensure" where the others say "must
ensure".) -/
abbrev Step.compatible (s : Step) : Prop := s.disclosesContrary = false

/-- r 76.2(3), r 80.2(3), r 88.2(3): "subject to paragraph (2)", the court
must satisfy itself that the material available enables it properly to
determine proceedings.

Modelling choice: r 79.2(3) says "Without prejudice to paragraph (2)" where
the other three say "Subject to paragraph (2)"; we read both as leaving the
non-disclosure duty paramount. -/
abbrev Step.dutiesMet (s : Step) : Prop :=
  s.compatible ∧ s.properlyDeterminable = true

/-- The Part 1 objective as qualified by r 76.2, r 79.2, r 80.2 or r 88.2:
the r 1.1 objective is met *and* the step is compatible with the
non-disclosure duty. -/
abbrev qualifiedObjectiveMet (o : Part01.Objective) (s : Step) : Prop :=
  o.met ∧ s.compatible

/-- The non-disclosure duty prevails over the whole of r 1.1: however fully
the ordinary objective is met (equal footing, r 1.1(2)(a), included), a step
that discloses information contrary to the public interest is never in
accordance with the qualified objective. -/
theorem disclosure_never_justified (o : Part01.Objective) (s : Step)
    (h : s.disclosesContrary = true) : ¬ qualifiedObjectiveMet o s := by
  rintro ⟨-, hc⟩
  rw [hc] at h
  cases h

/-- Paragraph (3) is "subject to paragraph (2)": proper determination can
never license disclosure. -/
theorem properDetermination_subordinate (s : Step) (h : s.disclosesContrary = true) :
    ¬ s.dutiesMet := by
  rintro ⟨hc, -⟩
  rw [hc] at h
  cases h

/-! ## Persons (Parts 76, 80 and 88) -/

/-- Those who may be served with notice, receive material or be
communicated with in proceedings under Parts 76, 80 and 88. -/
inductive Person
  | court
  | secretaryOfState
  /-- r 76.1(3)(i) (para 11 of the Schedule to the 2005 Act), r 80.1(3)(h),
  r 88.1(2)(g): any party other than the Secretary of State. -/
  | relevantParty
  | relevantPartyLawyer
  | specialAdvocate
  | attorneyGeneral
  /-- Anyone else (administrative contacts, the public). -/
  | other
  deriving DecidableEq, Repr

/-! ## Hearings (rr 76.20, 76.22, 80.16, 80.18, 82.6, 88.19, 88.21) -/

/-- r 76.20, r 80.16, r 88.19: unless the court orders (r 76.20) or directs
(rr 80.16, 88.19) otherwise, it must (r 80.16: "will") serve notice of a
hearing on every
party "whether or not entitled to attend that hearing" and, if one has been
appointed for the purposes of the hearing, on the special advocate or those
instructing them. -/
def mustNotify (courtDirectsOtherwise saAppointed : Bool) : Person → Bool
  | .secretaryOfState => !courtDirectsOtherwise
  | .relevantParty => !courtDirectsOtherwise
  | .specialAdvocate => !courtDirectsOtherwise && saAppointed
  | _ => false

/-- A relevant party excluded from a closed hearing is still told of it. -/
theorem excluded_party_still_notified (sa : Bool) : mustNotify false sa .relevantParty = true :=
  rfl

/-- r 76.22, r 80.18: privacy of a hearing. Neither rule requires a special
advocate to attend the closed part (contrast `AttendedHearing`). -/
structure HearingPrivacy where
  /-- (1): the court considers exclusion of the relevant party and their
  legal representative necessary to secure that information is not disclosed
  contrary to the public interest. -/
  exclusionNecessary : Bool
  /-- (2): some other good reason for privacy. -/
  otherGoodReason : Bool
  deriving DecidableEq, Repr

/-- r 76.22(1), r 80.18(1): exclusion and privacy are then mandatory
("must"). -/
def HearingPrivacy.mustExcludeAndSitInPrivate (h : HearingPrivacy) : Bool :=
  h.exclusionNecessary

/-- r 76.22, r 80.18: the power to sit in private exists in either case. -/
def HearingPrivacy.maySitInPrivate (h : HearingPrivacy) : Bool :=
  h.exclusionNecessary || h.otherGoodReason

/-- r 82.6 and r 88.21: one part of a hearing. Both rules require the
closed part to be "attended by a special advocate to represent the interests
of the excluded party" and allow privacy "for any other good reason".
(r 79.17(2) also requires the special advocate but has no "other good
reason" paragraph; Part 79 models it itself.) -/
structure AttendedHearing where
  /-- (1): the court considers it necessary to exclude a party and its legal
  representative to secure that information is not disclosed: under
  r 88.21(1) where disclosure would be contrary to the public interest, under
  r 82.6(1) where it would be damaging to the interests of national
  security. -/
  exclusionNecessary : Bool
  /-- (2): any other good reason to sit in private. -/
  otherGoodReason : Bool
  partyExcluded : Bool
  inPrivate : Bool
  saAttends : Bool
  deriving DecidableEq, Repr

/-- r 82.6, r 88.21: if exclusion is necessary the court must direct it and
sit in private attended by a special advocate; a party is excluded only on
that ground; privacy needs that ground or another good reason.

Modelling choice: paragraph (1) is the only basis in either Part for
excluding a party, so exclusion without the court considering it necessary
does not comply. -/
abbrev AttendedHearing.complies (h : AttendedHearing) : Prop :=
  (h.exclusionNecessary = true →
      h.partyExcluded = true ∧ h.inPrivate = true ∧ h.saAttends = true)
    ∧ (h.partyExcluded = true → h.exclusionNecessary = true)
    ∧ (h.inPrivate = true → h.exclusionNecessary = true ∨ h.otherGoodReason = true)

/-- A party is never excluded from a compliant hearing unless it is in
private and a special advocate attends to represent the excluded party. -/
theorem excluded_party_represented (h : AttendedHearing) (hc : h.complies)
    (hx : h.partyExcluded = true) : h.inPrivate = true ∧ h.saAttends = true :=
  (hc.1 (hc.2.1 hx)).2

/-! ## Notice to the Attorney General (rr 76.23, 79.18, 80.19, 88.22) -/

/-- The facts bearing on the duty to notify the Attorney General. `Trigger`
is the Part's own list of events in paragraph (1) (r 76.23(1)(a)–(d),
r 79.18(1)(a)–(b), r 80.19(1)(a)–(c), r 88.22(1)(a)–(c)). -/
structure AGNoticeFacts (Trigger : Type) where
  trigger : Trigger
  /-- (2)(a)(i): the Secretary of State (r 79.18: the appropriate Minister)
  intends to oppose. -/
  intendsToOppose : Bool
  /-- (2)(a)(ii): intends to "withhold closed material from a relevant party"
  (rr 76.23, 80.19, 88.22) or to "apply for permission to withhold closed
  material from a party and that party's legal representative"
  (r 79.18). -/
  intendsToWithhold : Bool
  /-- (2)(b): a special advocate has already been appointed to represent the
  relevant party (r 79.18: a party other than the appropriate Minister) ... -/
  saAlreadyAppointed : Bool
  /-- ... and is prevented from communicating with that party by r 76.25,
  r 79.20, r 80.21 or r 88.24. -/
  saGagged : Bool
  deriving DecidableEq, Repr

/-- r 76.23(1)–(2), r 79.18(1)–(2), r 80.19(1)–(2), r 88.22(1)–(2): on a
paragraph (1) event the Secretary of State (appropriate Minister) must
immediately notify the Attorney General unless (a) there is no intention to
oppose *or* none to withhold closed material, or (b) a special advocate who is
not prevented from communicating with the party is already appointed.

[QA r76-23-r79-18-r80-19-r88-22] Paragraph (2)(a) puts a negative before
two alternatives, and can be read two ways. r 88.22(2)(a) and r 80.19(2)(a)
read "the Secretary of State does not intend to— (i) oppose the application,
claim or appeal; or (ii) withhold closed material from a relevant party";
r 76.23(2)(a)(i) reads "oppose the appeal or application", and
r 79.18(2)(a)(ii) "apply for permission to withhold closed material from a
party and that party's legal representative". Read limb by limb, either
absence of intention displaces the duty, so notice is needed only where the
Secretary of State intends both to oppose and to withhold. Read as "intends
neither to oppose nor to withhold" (`AGNoticeFacts.mustNotifyAGNeither`),
notice is needed where either is intended. `agNotice_readings_differ` shows
that the readings differ where the Secretary of State opposes but has no
closed material to withhold.

Modelling choice: the model adopts the limb-by-limb reading, which fits the
purpose of the rule, because a special advocate is needed only where closed
material is withheld. The four
rules have the same structure, so one reading governs them all. -/
def AGNoticeFacts.mustNotifyAG {T : Type} (f : AGNoticeFacts T) : Bool :=
  !(!f.intendsToOppose || !f.intendsToWithhold ||
    (f.saAlreadyAppointed && !f.saGagged))

/-- Where the Secretary of State intends both to oppose and to withhold
closed material, and no special advocate is available who can still
communicate with the represented party, the Attorney General must be notified. -/
theorem mustNotifyAG_of {T : Type} (f : AGNoticeFacts T) (ho : f.intendsToOppose = true)
    (hw : f.intendsToWithhold = true) (hsa : f.saAlreadyAppointed = false ∨ f.saGagged = true) :
    f.mustNotifyAG = true := by
  rcases hsa with h | h <;> simp [AGNoticeFacts.mustNotifyAG, ho, hw, h]

/-- If a special advocate who is not prevented from communicating with the
party is already in place, notice is unnecessary. -/
theorem no_notice_if_sa_free {T : Type} (f : AGNoticeFacts T) (ha : f.saAlreadyAppointed = true)
    (hg : f.saGagged = false) : f.mustNotifyAG = false := by
  simp [AGNoticeFacts.mustNotifyAG, ha, hg]

/-- Without an intention to withhold closed material there is no duty to
notify, even if the Secretary of State opposes. -/
theorem no_notice_without_closed_material {T : Type} (f : AGNoticeFacts T)
    (hw : f.intendsToWithhold = false) : f.mustNotifyAG = false := by
  simp [AGNoticeFacts.mustNotifyAG, hw]

/-- [QA r76-23-r79-18-r80-19-r88-22] The other reading of paragraph (2)(a):
the exception applies only where the Secretary of State "intends neither to
oppose nor to withhold". The model does not adopt it (see
`AGNoticeFacts.mustNotifyAG`). -/
def AGNoticeFacts.mustNotifyAGNeither {T : Type} (f : AGNoticeFacts T) : Bool :=
  !((!f.intendsToOppose && !f.intendsToWithhold) ||
    (f.saAlreadyAppointed && !f.saGagged))

/-- [QA r76-23-r79-18-r80-19-r88-22] The two readings differ: the Secretary
of State opposes, has no closed material to withhold, and no special advocate
has been appointed. Read limb by limb, no notice is needed; read as "intends
neither", the Attorney General must be notified. -/
theorem agNotice_readings_differ {T : Type} (t : T) :
    (AGNoticeFacts.mk t true false false false).mustNotifyAG = false ∧
      (AGNoticeFacts.mk t true false false false).mustNotifyAGNeither = true := ⟨rfl, rfl⟩

/-- r 76.23(4), r 80.19(3), r 88.22(3): while proceedings are pending
without a special advocate, "a relevant party or the Secretary of State" may
ask the Attorney General to appoint one. (r 79.18(3) and r 82.9(4) say "any
party", with r 82.9(4) adding the Secretary of State; those Parts model
them.)

[QA r80-19-3] r 80.19(3) reads "may request the Attorney General appoints a
special advocate": the verb does not fit "request". r 76.23(4) has "request
the [Attorney General] to appoint" and r 88.22(3) "request that the Attorney
General appoint". The model gives the three rules the same effect. -/
def mayRequestAppointment : Person → Bool
  | .relevantParty | .secretaryOfState => true
  | _ => false

/-! ## The special advocate (rr 76.24–76.25, 79.19–79.20, 80.20–80.21,
82.10–82.11, 88.23–88.24) -/

/-- The functions of a special advocate, "to represent the interests of" the
relevant party (r 79.19: a party other than the appropriate Minister;
r 82.10: the specially represented party). -/
inductive SAFunction
  /-- (a): making submissions at any hearing (or part) from which the party
  and its legal representatives are excluded. -/
  | closedSubmissions
  /-- (b): adducing evidence and cross-examining witnesses at such a
  hearing. -/
  | evidenceAndCrossExamination
  /-- r 79.19(c), r 82.10(c), r 88.23(c): making applications to the court
  or seeking directions where necessary. rr 76.24 and 80.20 do not list
  it. -/
  | applicationsAndDirections
  /-- Making written submissions to the court (r 76.24(c), r 80.20(c);
  r 79.19(d), r 82.10(d), r 88.23(d)). -/
  | writtenSubmissions
  deriving DecidableEq, Repr

/-- r 76.24 and r 80.20: the three functions. -/
def SAFunction.threeLimbList : List SAFunction :=
  [.closedSubmissions, .evidenceAndCrossExamination, .writtenSubmissions]

/-- r 79.19, r 82.10, r 88.23: the four functions. r 79.19 introduces its
list with "for example", so in Part 79 it is not exhaustive. -/
def SAFunction.fourLimbList : List SAFunction :=
  [.closedSubmissions, .evidenceAndCrossExamination, .applicationsAndDirections,
    .writtenSubmissions]

/-- Making applications and seeking directions is a listed function in
Parts 79, 82 and 88 but not in Parts 76 and 80. -/
theorem applications_listed_only_in_four :
    .applicationsAndDirections ∉ SAFunction.threeLimbList ∧
      .applicationsAndDirections ∈ SAFunction.fourLimbList := by decide

/-- A communication by the special advocate about the proceedings
(r 76.25, r 80.21, r 88.24). -/
structure SACommunication where
  recipient : Person
  /-- Whether the Secretary of State has served closed material on the
  special advocate ((1)–(2)). -/
  afterClosedServed : Bool
  /-- Whether the court has given directions authorising it ((4)). -/
  courtDirection : Bool
  /-- (3)(d): for an `other` recipient, communication is necessary for
  administrative purposes about matters not connected with the substance. -/
  administrativeOnly : Bool
  /-- (6)(b): the communication is only a written acknowledgment of receipt
  sent to the relevant party's legal representative. -/
  writtenAcknowledgment : Bool
  deriving DecidableEq, Repr

/-- r 76.25(3)(a)–(c), r 80.21(3)(a)–(c), r 88.24(3)(a)–(c): persons the
special advocate may always communicate with. -/
def freeRecipient : Person → Bool
  | .court | .secretaryOfState | .attorneyGeneral => true
  | _ => false

/-- r 76.25(1)–(6), r 80.21(1)–(6), r 88.24(1)–(6): whether the
communication is permitted. rr 80.21(2) and 88.24(2) cross-refer to the
acknowledgment in (6)(b); r 76.25(2) does not, but r 76.25(6)(b) permits it
in the same terms. r 88.24(5)(a) also requires the court to tell the
Secretary of State the content and form of the proposed communication.

Part 79 (r 79.20(3)(d) excludes every other party, not only the represented
party, from the administrative exception) and Part 82 (r 82.11(3A) allows
communication with the agreement of the relevant person and the Secretary of
State) model their own rules. -/
def SACommunication.permitted (c : SACommunication) : Bool :=
  !c.afterClosedServed || c.courtDirection || freeRecipient c.recipient ||
    (c.recipient == .other && c.administrativeOnly) ||
    (c.recipient == .relevantPartyLawyer && c.writtenAcknowledgment)

/-- Before closed material is served the special advocate may communicate freely,
including to the relevant party ((1)). -/
theorem free_before_service (c : SACommunication) (h : c.afterClosedServed = false) :
    c.permitted = true := by
  simp [SACommunication.permitted, h]

/-- (2): once closed material has been served on the special advocate,
communicating with the relevant party needs a court direction. -/
theorem gagged_after_service (c : SACommunication) (h : c.afterClosedServed = true)
    (hr : c.recipient = .relevantParty) (hp : c.permitted = true) :
    c.courtDirection = true := by
  simp [SACommunication.permitted, h, hr, freeRecipient] at hp
  exact hp

/-- With the relevant party's lawyer, the only thing allowed without a
direction is a written acknowledgment of receipt ((6)(b)). -/
theorem lawyer_only_acknowledgment (c : SACommunication) (h : c.afterClosedServed = true)
    (hr : c.recipient = .relevantPartyLawyer) (hd : c.courtDirection = false)
    (hp : c.permitted = true) : c.writtenAcknowledgment = true := by
  simp [SACommunication.permitted, h, hr, hd, freeRecipient] at hp
  exact hp

/-- r 76.25(6)(a), r 79.20(6)(a), r 80.21(6)(a), r 82.11(6)(a),
r 88.24(6)(a): after service the represented party may still communicate
with the special advocate, but only through a legal representative and in
writing. -/
structure PartyToSA where
  throughLegalRepresentative : Bool
  inWriting : Bool
  deriving DecidableEq, Repr

abbrev PartyToSA.permitted (p : PartyToSA) : Prop :=
  p.throughLegalRepresentative = true ∧ p.inWriting = true

/-! ## Evidence (rr 76.26, 79.22, 80.22, 82.12, 88.25) -/

/-- r 76.26(1), r 79.22(1), r 80.22(1), r 88.25(1): Parts 31 (disclosure),
32 (evidence) and 33 (miscellaneous rules about evidence) do not apply. -/
def generalPartApplies (part : Nat) : Bool := !(part == 31 || part == 32 || part == 33)

theorem no_standard_disclosure : generalPartApplies 31 = false := rfl

/-- r 76.26(2)–(4), r 80.22(2)–(4), r 82.12(1)–(3), r 88.25(2)–(4): the
forms of evidence the court may receive. (r 79.22(2) differs: a witness's
written evidence is a witness statement, and Part 79 has no paragraph
admitting otherwise inadmissible evidence.) -/
inductive EvidenceForm
  /-- Orally before the court. -/
  | oral
  /-- In writing, in such manner and at such time as the court directs. -/
  | writtenAsDirected
  /-- In documentary or any other form. -/
  | documentaryOrOther
  /-- Evidence that would not, but for the rule, be admissible in a court of
  law. -/
  | otherwiseInadmissible
  deriving DecidableEq, Repr

/-- r 76.26(5)–(5A), r 80.22(5)–(6): parties may adduce evidence and
cross-examine only where they are not excluded; the special advocate
"shall be entitled" to do so without qualification. -/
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

/-- r 82.12(4)–(5), r 88.25(5)–(6): the represented party and the special
advocate. -/
inductive Advocate
  | party
  | specialAdvocate
  deriving DecidableEq, Repr

/-- r 82.12(4)–(5), r 88.25(5)–(6): a party may adduce evidence and
cross-examine in any part of a hearing from which it is not excluded; a
special advocate "only during" a part from which the represented party is
excluded. -/
def advocateMayAdduce (partyExcluded : Bool) : Advocate → Bool
  | .party => !partyExcluded
  | .specialAdvocate => partyExcluded

/-- Under rr 82.12 and 88.25, in every part of a hearing exactly one of the
represented party and the special advocate may adduce evidence and
cross-examine. -/
theorem exactly_one_adduces (e : Bool) :
    advocateMayAdduce e .party = !advocateMayAdduce e .specialAdvocate := by
  cases e <;> rfl

/-- The two texts differ: in an open part of a hearing the special advocate
may adduce evidence under rr 76.26(5A) and 80.22(6) but not under
rr 82.12(5) and 88.25(6). -/
theorem sa_open_hearing_contrast :
    mayAdduceEvidence .specialAdvocate false = true ∧
      advocateMayAdduce false .specialAdvocate = false := ⟨rfl, rfl⟩

/-! ## Search (rr 79.23, 80.23) -/

/-- r 79.23(3), r 80.23(2): the duty to search for, file and serve material
continues until the proceedings have been determined. The duty is on "a
party" in Part 79 (r 79.23(1)) and on the Secretary of State in Part 80
(r 80.23(1)); rr 76.27 and 88.26 state the duty without a continuation
paragraph. -/
def dutyContinues (determined : Bool) : Bool := !determined

/-! ## Closed material (rr 76.28, 79.25, 80.24, 82.13, 88.27) -/

/-- The position on an item of closed material (r 76.28(1),
r 80.24(1), r 88.27(1)). -/
structure ClosedState where
  /-- (1)(a): the Secretary of State has applied for permission to
  withhold. -/
  appliedForPermission : Bool
  /-- A special advocate has been appointed for the relevant party. -/
  saAppointed : Bool
  /-- The court has given permission to withhold (r 76.29, r 80.25,
  r 88.28). -/
  permissionGiven : Bool
  deriving DecidableEq, Repr

/-- r 76.28(1)(b), r 80.24(1)(b), r 88.27(1)(b): the Secretary of State may
not rely on closed material "at a hearing on notice" unless a special
advocate has been appointed. The rules say nothing about hearings without
notice. (r 79.25(1)(b) differs: "at a hearing", and the special advocate
must also attend; r 82.13(1)(b) concerns the relevant person's sensitive
material.)

Modelling choice: paragraph (1)(a) requires permission to withhold; we
treat reliance on still-withheld material as also needing that permission
(or r 76.29(7), r 80.25(7), r 88.28(7) would apply). -/
abbrev ClosedState.mayRely (s : ClosedState) : Prop :=
  s.saAppointed = true ∧ s.appliedForPermission = true ∧ s.permissionGiven = true

/-- Without a special advocate, the Secretary of State may not rely on
closed material at a hearing on notice. -/
theorem no_reliance_without_sa (s : ClosedState) (h : s.saAppointed = false) :
    ¬ s.mayRely := by
  rintro ⟨h', -⟩
  rw [h] at h'
  cases h'

/-- r 76.28(2), r 79.25(2), r 80.24(2), r 88.27(2): what is filed with the
court and served on the special advocate. (r 82.13(2) lists only (a) and (b):
Part 82 has no summary at this stage.) -/
structure ClosedFiling where
  /-- (a) the closed material. -/
  closedMaterial : Bool
  /-- (b) a statement of the reasons for withholding it from the represented
  party. -/
  reasons : Bool
  /-- (c) whether the filer considers it possible to summarise the material
  without disclosing information contrary to the public interest. -/
  summaryPossible : Bool
  /-- (c) a summary in a form which can be served on the represented
  party. -/
  summary : Bool
  deriving DecidableEq, Repr

abbrev ClosedFiling.complete (f : ClosedFiling) : Prop :=
  f.closedMaterial = true ∧ f.reasons = true ∧ (f.summaryPossible = true → f.summary = true)

/-- r 76.28(3), r 79.25(4), r 80.24(3), r 82.13(3), r 88.27(3): material
filed under the rule may be amended or supplemented at any time, but only
with the special advocate's agreement or the court's permission. -/
abbrev mayAmendClosed (saAgrees courtPermits : Bool) : Prop :=
  saAgrees = true ∨ courtPermits = true

/-! ## Consideration of an objection or application (rr 76.29, 79.21,
79.26, 80.25, 82.14, 88.28) -/

/-- What the court is considering. -/
inductive Issue
  /-- r 76.29(1)(a), r 79.21(1), r 80.25(1)(a), r 88.28(1)(a): an objection
  under paragraph (5)(b) of the communication rule to a proposed
  communication by the special advocate (or to its form). -/
  | communicationObjection
  /-- r 76.29(1)(b), r 79.26(1), r 80.25(1)(b), r 88.28(1)(b): an
  application for permission to withhold closed material. -/
  | withholdingApplication
  deriving DecidableEq, Repr

/-- The facts bearing on whether an oral hearing must be fixed. -/
structure IssueFacts where
  issue : Issue
  /-- (2)(a) (r 79.21(1)(a), r 79.26(1)(a)): the special advocate gives
  notice that they do not challenge. -/
  saDoesNotChallenge : Bool
  /-- (2)(b) (r 79.21(1)(b)(i), r 79.26(1)(b)(i)): the court has previously
  considered the same or substantially the same objection or material ... -/
  previouslyConsidered : Bool
  /-- ... and is satisfied that it would be just "to uphold that objection
  or to give permission without a hearing" (rr 76.29(2)(b), 80.25(2)(b);
  r 88.28(2)(b): "to give permission or uphold the objection";
  r 79.26(1)(b)(ii): "to give permission"). Only r 79.21(1)(b)(ii) extends
  to dismissing the objection: "to uphold or dismiss that objection". -/
  justWithoutHearing : Bool
  /-- (2)(c) (r 79.21(1)(c), r 79.26(1)(c)): the Secretary of State
  (appropriate Minister) and the special advocate consent to a decision
  without a hearing. -/
  bothConsent : Bool
  deriving DecidableEq, Repr

/-- r 76.29(2), r 79.21(1), r 79.26(1), r 80.25(2), r 88.28(2): the court
must fix a hearing for the Secretary of State (appropriate Minister) and the
special advocate to make oral representations unless (a), (b) or (c).
(r 82.14(2) has a fourth exception and requires all three of the relevant
person, the Secretary of State and the special advocate to consent; Part 82
models it.) -/
def IssueFacts.mustFixHearing (f : IssueFacts) : Bool :=
  !(f.saDoesNotChallenge || (f.previouslyConsidered && f.justWithoutHearing) || f.bothConsent)

/-- The special advocate's right to be heard orally: if they challenge, have
not consented to a paper decision, and the issue is new to the court, there
must be an oral hearing. -/
theorem sa_heard_orally (f : IssueFacts) (hc : f.saDoesNotChallenge = false)
    (hn : f.previouslyConsidered = false) (hcons : f.bothConsent = false) :
    f.mustFixHearing = true := by
  simp [IssueFacts.mustFixHearing, hc, hn, hcons]

/-- Each of the three exceptions on its own removes the obligation. -/
theorem each_exception_suffices (f : IssueFacts)
    (h : f.saDoesNotChallenge = true ∨ (f.previouslyConsidered = true ∧ f.justWithoutHearing = true)
      ∨ f.bothConsent = true) : f.mustFixHearing = false := by
  rcases h with h | ⟨h1, h2⟩ | h <;> simp [IssueFacts.mustFixHearing, *]

/-- r 76.29(3), r 79.21(2), r 79.26(2), r 80.25(3), r 82.14(3), r 88.28(3):
notice that the special advocate does not challenge is due within 14 days
after service of the objection or the closed material (rr 80.25(3),
82.14(3), 88.28(3): "no later than the end of 14 days after"), or such
other period as the court directs. -/
abbrev nonChallengeNoticeInTime (cal : Calendar) (directed : Option Nat) (served d : Date) :
    Prop :=
  withinDaysAfter cal (directed.getD 14) served d

/-- Without a direction, the notice is due on or before the 14th day after
service. -/
theorem nonChallengeNoticeInTime_default (cal : Calendar) (s d : Date) :
    nonChallengeNoticeInTime cal none s d ↔ s.num ≤ d.num ∧ d.num ≤ s.num + 14 := by
  simp only [nonChallengeNoticeInTime, Option.getD_none,
    withinDaysAfter_long cal (by decide : 5 < 14)]

/-- r 76.29(5), r 80.25(5), r 88.28(5): the hearing takes place in the
absence of the relevant party and its legal representative. -/
def mayAttendObjectionHearing : Person → Bool
  | .relevantParty | .relevantPartyLawyer => false
  | _ => true

theorem party_absent_from_objection_hearing :
    mayAttendObjectionHearing .relevantParty = false ∧
      mayAttendObjectionHearing .relevantPartyLawyer = false ∧
      mayAttendObjectionHearing .specialAdvocate = true := ⟨rfl, rfl, rfl⟩

/-- r 76.29(8), r 80.25(8), r 88.28(8): the court must give permission to
withhold closed material where it considers disclosure would be contrary to
the public interest.

[QA r88-28-6-8] r 88.28(8) reads "The court must give permission to the
Secretary of State to withhold sensitive material where it considers that
disclosure of that material would be contrary to the public interest", and
r 88.28(6) and (7) also say "sensitive material". That is the term of
Part 82; Part 88 defines and elsewhere uses "closed material"
(r 88.1(2)(b)), as do r 76.29(8) and r 80.25(8). Modelling choice:
"sensitive material" in r 88.28(6)–(8) is read as closed material.

Modelling choice: the rules state only the "must" limb. Where disclosure
would *not* be contrary to the public interest the rules give no ground for
withholding (paragraph (2) of the modified overriding objective being the
only justification), so we model permission as given exactly when
disclosure would be contrary. -/
def permissionToWithhold (m : Material) : Bool := m.contraryToPublicInterest

theorem must_permit (m : Material) (h : m.contraryToPublicInterest = true) :
    permissionToWithhold m = true := h

/-- r 76.29(6), r 79.26(6), r 80.25(6), r 88.28(6): on giving permission,
the court must consider directing a summary but must ensure that no summary
contains material whose disclosure would be contrary to the public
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

/-- r 76.29(7)(b), r 80.25(7)(b), r 88.28(7)(b): the directions the court
may give at a hearing on notice where it has refused permission (or directed
a summary) and the Secretary of State chooses not to serve. The Secretary of
State is never required to serve ((7)(a)). -/
inductive Consequence
  /-- (7)(b)(i): the matter is withdrawn from the court's consideration. -/
  | withdrawMatter
  /-- r 80.25(7)(b)(i), r 88.28(7)(b)(i): the Secretary of State makes such
  concessions or takes such other steps as the court specifies. -/
  | concessionsOrSteps
  /-- (7)(b)(ii): the Secretary of State may not rely on the material (or
  what is to be summarised). -/
  | noReliance
  deriving DecidableEq, Repr

/-- r 76.29(7)(b), r 80.25(7)(b), r 88.28(7)(b): the directions available.
Limb (i) applies where the material might assist the relevant party, limb
(ii) "in any other case". `concessionsLimb` records the one textual
difference: r 76.29(7)(b)(i) allows only withdrawal of the matter
(`false`); r 80.25(7)(b)(i) and r 88.28(7)(b)(i) add "or that the Secretary
of State makes such concessions or takes such other steps" (`true`).
(r 79.26(7)(b) and r 82.14(9)(b) use a different test and no withdrawal;
those Parts model them.) -/
def availableConsequences (concessionsLimb : Bool) (m : Material) : List Consequence :=
  if m.mightAssistParty then
    if concessionsLimb then [.withdrawMatter, .concessionsOrSteps] else [.withdrawMatter]
  else [.noReliance]

/-- Where the Secretary of State keeps back material the court would not let
be withheld, the court always has some direction available. -/
theorem some_consequence (c : Bool) (m : Material) : availableConsequences c m ≠ [] := by
  unfold availableConsequences
  cases m.mightAssistParty <;> cases c <;> simp

/-- Material that might help the relevant party can always lead to the
withdrawal of the matter, not merely to its exclusion from the Secretary of
State's case. -/
theorem helpful_material_withdraws (c : Bool) (m : Material) (h : m.mightAssistParty = true) :
    .withdrawMatter ∈ availableConsequences c m := by
  cases c <;> simp [availableConsequences, h]

/-- Concessions or other steps are available only under the
concessions limb. -/
theorem concessions_need_limb (m : Material) :
    .concessionsOrSteps ∉ availableConsequences false m := by
  unfold availableConsequences
  cases m.mightAssistParty <;> simp

/-! ## Order of filing and service (rr 76.30, 80.26, 88.29) -/

/-- r 76.30(a)–(g), r 80.26(a)–(g), r 88.29(a)–(g), in order, subject to any
directions of the court. -/
inductive FilingStep
  /-- (a) the Secretary of State files relevant material: "all relevant
  material" (r 76.30(a)); "any relevant material of which the Secretary of
  State is aware" (r 80.26(a), r 88.29(a)). -/
  | a_ssFilesRelevant
  /-- (b) the Secretary of State serves open material on the relevant party
  and the special advocate. -/
  | b_ssServesOpen
  /-- (c) the relevant party files and serves its written evidence. -/
  | c_partyEvidence
  /-- (d) the Secretary of State files any further relevant material. -/
  | d_ssFilesFurther
  /-- (e) the Secretary of State serves further open material. -/
  | e_ssServesFurtherOpen
  /-- (f) the Secretary of State serves closed material on the special
  advocate. -/
  | f_ssServesClosedOnSA
  /-- (g) written submissions as directed. -/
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

/-- What the Secretary of State serves, and on whom, at each step. Service
on "the relevant party or [their] legal representative" is modelled as
service on the relevant party. -/
def servedBySS : FilingStep → List (Person × Kind)
  | .b_ssServesOpen => [(.relevantParty, .openMaterial), (.specialAdvocate, .openMaterial)]
  | .e_ssServesFurtherOpen =>
    [(.relevantParty, .openMaterial), (.specialAdvocate, .openMaterial)]
  | .f_ssServesClosedOnSA => [(.specialAdvocate, .closedMaterial)]
  | _ => []

/-- In the filing sequence closed material is served on nobody but the special advocate. -/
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
the special advocate take instructions before the communication bar of
r 76.25(2), r 80.21(2) or r 88.24(2) applies. -/
theorem closed_after_party_evidence :
    FilingStep.c_partyEvidence.index < FilingStep.f_ssServesClosedOnSA.index := by decide

/-- By default the relevant party files its evidence only after the
Secretary of State has served the open material, and written submissions
come last. -/
theorem party_evidence_after_open_material :
    FilingStep.b_ssServesOpen.index < FilingStep.c_partyEvidence.index ∧
      ∀ s : FilingStep, s.index ≤ FilingStep.g_submissions.index := by
  refine ⟨by decide, fun s => ?_⟩
  cases s <;> decide

/-! ## Failure to comply with directions (rr 76.31, 79.27, 80.27, 82.15,
88.30) -/

/-- Where a party or the special advocate fails to comply with a direction,
the court may serve a notice; the facts about it. -/
structure NonCompliance where
  noticeServed : Bool
  /-- (1)(a): the notice states the respect in which the person has failed to
  comply. -/
  statesRespect : Bool
  /-- (1)(b): the time limit for complying. -/
  timeLimit : Date
  /-- (1)(c): the notice warns that the court may proceed to determine the
  proceedings on the material available to it (rr 82.15, 88.30: "before
  it"). -/
  warnsMayProceed : Bool
  /-- Whether the person complied within the time limit. -/
  compliedWithinLimit : Bool
  deriving DecidableEq, Repr

/-- r 76.31(2), r 79.27(2), r 80.27(2), r 82.15(2), r 88.30(2): the court
may proceed on the material only after a complete notice, the expiry of its
time limit and continued non-compliance. -/
abbrev NonCompliance.mayProceedOnMaterial (n : NonCompliance) (today : Date) : Prop :=
  n.noticeServed = true ∧ n.statesRespect = true ∧ n.warnsMayProceed = true ∧
    n.timeLimit.num < today.num ∧ n.compliedWithinLimit = false

theorem no_proceeding_without_notice (n : NonCompliance) (t : Date) (h : n.noticeServed = false) :
    ¬ n.mayProceedOnMaterial t := by
  rintro ⟨h', -⟩
  rw [h] at h'
  cases h'

/-- The court cannot proceed while the time limit is still running. -/
theorem no_proceeding_within_limit (n : NonCompliance) (t : Date) (h : t.num ≤ n.timeLimit.num) :
    ¬ n.mayProceedOnMaterial t := by
  rintro ⟨-, -, -, h', -⟩
  omega

/-! ## Judgments (rr 76.32, 79.28, 80.28, 88.31) -/

/-- A judgment in proceedings under Part 76, 79, 80 or 88. -/
structure Judgment where
  /-- (1): the reasons can be given in full without disclosing information
  contrary to the public interest. -/
  fullReasonsDisclosable : Bool
  /-- The open judgment includes the full reasons. -/
  openIncludesFullReasons : Bool
  /-- (2): a separate written judgment with the reasons is served on the
  Secretary of State (r 79.28(2): the appropriate Minister) and the special
  advocate. -/
  closedJudgmentServed : Bool
  deriving DecidableEq, Repr

/-- r 76.32, r 79.28(1)–(2), r 80.28, r 88.31: reasons may be withheld only
"if and to the extent that" they cannot be given without disclosure contrary
to the public interest, and if the open judgment lacks full reasons a
separate judgment must be served. (r 82.16 uses the national security test
and adds the relevant person as a recipient; Part 82 models it.) -/
abbrev Judgment.lawful (j : Judgment) : Prop :=
  (j.fullReasonsDisclosable = true → j.openIncludesFullReasons = true) ∧
    (j.openIncludesFullReasons = false → j.closedJudgmentServed = true)

/-- Reasons are never withheld from a lawful judgment without a separate
judgment giving them. -/
theorem withheld_reasons_served (j : Judgment) (h : j.lawful)
    (hw : j.openIncludesFullReasons = false) : j.closedJudgmentServed = true ∧
      j.fullReasonsDisclosable = false := by
  refine ⟨h.2 hw, ?_⟩
  cases hf : j.fullReasonsDisclosable
  · rfl
  · rw [h.1 hf] at hw; cases hw

/-! ## Reconsideration before service on the represented party
(rr 76.33, 79.29, 80.29, 82.17, 88.32) -/

/-- r 76.33(3), r 79.29(3), r 80.29(2), r 82.17(2), r 88.32(2): the
Secretary of State (r 79.29: the appropriate Minister; r 82.17: the
Secretary of State or the relevant person) may apply "within 5 days of being
served with notice". As a period of 5 days or less, r 2.8(4) excludes
weekends, bank holidays, Christmas Day and Good Friday. -/
abbrev reconsiderationInTime (cal : Calendar) (noticeServed d : Date) : Prop :=
  withinDaysAfter cal 5 noticeServed d

/-- r 76.33(6), r 79.29(6), r 80.29(5), r 82.17(5), r 88.32(5): the court
may serve the represented party on day `d` only once the time to apply has
expired.

[QA r88-32-5-part88-contents] r 88.32(5) bars service "before the time for
the Secretary of State or relevant person to make an application under
paragraph (2) has expired", and the Part 88 contents entry reads
"Application by the Secretary of State or relevant person for
reconsideration of decision". "Relevant person" is a Part 82 term
(r 82.17(2)); Part 88 has none, and only the Secretary of State may apply
under r 88.32(2). Modelling choice: the time in r 88.32(5) is the Secretary
of State's 5 days. -/
abbrev courtMayServeParty (cal : Calendar) (noticeServed d : Date) : Prop :=
  noticeServed.num ≤ d.num ∧ ¬ reconsiderationInTime cal noticeServed d

/-- While the application may still be made, the court may not serve. -/
theorem no_service_in_window (cal : Calendar) (e d : Date)
    (h : reconsiderationInTime cal e d) : ¬ courtMayServeParty cal e d :=
  fun ⟨_, h'⟩ => h' h

/-- r 2.8(4) can only lengthen the period: the court can never serve the
represented party earlier than the sixth calendar day after the day on which
it served the notice. -/
theorem courtMayServe_late (cal : Calendar) (e d : Date)
    (h : courtMayServeParty cal e d) : e.num + 6 ≤ d.num := by
  rcases h with ⟨h1, h2⟩
  have hle := clearDays_le cal 5 e d
  simp only [reconsiderationInTime, withinDaysAfter] at h2
  omega

/-- r 76.33(4), r 80.29(3), r 82.17(3), r 88.32(3): what is served on the
special advocate (r 82.17(3): without "if one has been appointed") with the
application. (r 79.29(4) adds a copy of the order, direction or judgment
itself; Part 79 models it.) -/
structure ReconsiderationService where
  /-- (a) a copy of the application. -/
  copyOfApplication : Bool
  /-- (b) a copy of the court's notice. -/
  copyOfNotice : Bool
  deriving DecidableEq, Repr

/-! ## Supply of court documents (rr 76.34, 79.30, 80.30, 82.18, 88.33) -/

/-- r 76.34, r 79.30, r 80.30, r 82.18, r 88.33: unless the court directs
otherwise, r 5.4 (register of claims), r 5.4B and r 5.4C (supply of
documents to a party and a non-party) do not apply. (r 79.30 extends this to
"any document relating to such proceedings".) -/
def part5RuleApplies (courtDirects : Bool) (rule : String) : Bool :=
  courtDirects || !(rule == "5.4" || rule == "5.4B" || rule == "5.4C")

theorem no_nonparty_access : part5RuleApplies false "5.4C" = false := rfl

/-! ## Courts (Parts 76 and 80) -/

/-- The two courts in which Parts 76 and 80 place proceedings: the High
Court (control order and TPIM proceedings, and the statutory appeals under
s 10 of the 2005 Act, s 16 of the TPIM Act and s 52 of the National Security
Act) and the Court of Appeal. -/
inductive AppealCourt
  | highCourt
  | courtOfAppeal
  deriving DecidableEq, Repr

end ClosedMaterial
end CPR
