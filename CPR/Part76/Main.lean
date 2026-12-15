import CPR.Part01.Main
import CPR.Part02.Time

/-!
# CPR Part 76: Proceedings under the Prevention of Terrorism Act 2005

Sources:
* <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part76>
  (page "Updated: Monday, 30 January 2017");
* <https://www.legislation.gov.uk/uksi/1998/3132/part/76> (stated to be up to
  date with all changes in force on or before 14 December 2026). **This file
  models the legislation.gov.uk text.**

## Status of the Part

The Prevention of Terrorism Act 2005 (control orders) was repealed by the
Terrorism Prevention and Investigation Measures Act 2011 (TPIMs, Part 80).
Part 76 has **not** been revoked: legislation.gov.uk prints all of
rr 76.1–76.34 as current text, with no revocation or saving annotation, and
the justice.gov.uk index still lists it. In practice it can now govern only
residual or transitional control order proceedings; that limitation comes
from the 2011 Act's transitional provisions, not from the rules, and is not
modelled. Everything below is the rule text as it stands.

Differences between the two sources (we follow legislation.gov.uk):
* r 76.12(2)(a): justice.gov.uk prints "rule 52.12 (permission)";
  legislation.gov.uk has "rules 52.3, 52.4 and 52.6 (permission)" (S.I.
  2016/788). justice.gov.uk therefore lists r 52.12 twice. (QA note: B2,
  justice.gov.uk error.)
* r 76.12(2)(b)–(c): legislation.gov.uk prints "52.12 (appellant's notice)"
  and "52.13 (respondent's notice)" without the word "rule", which
  justice.gov.uk keeps. S.I. 2016/788 r 13(1)(b)–(c) replaced only the
  numbers, so "rule" should still be there. (QA note: A4, legislation.gov.uk
  editorial error.)
* r 76.1(3)(g) (omitted 2008) is shown as a gap only on legislation.gov.uk.
* r 76.15: justice.gov.uk numbers the single paragraph "(1)".
* rr 76.12(3) and 76.16(3): justice.gov.uk lacks the ")" after "Practice
  Directions 52A to 52E".
* Section headings: "application" (justice) / "applications" (legislation)
  in the Section 2 heading; justice.gov.uk numbers the Sections I–V. No
  other wording differences.

## Files

* `Main.lean` (this file): rr 76.1–76.16 (scope, the modified overriding
  objective, Sections 2–4: control order applications, references, appeals
  and time limits).
* `General.lean`: Section 5, rr 76.17–76.34 (hearings, special advocate,
  evidence, closed material, order of filing, judgments, reconsideration,
  court documents). It imports this file.

## Rule table

| Rule | Subject | Status |
|---|---|---|
| r 76.1 | Scope and interpretation; open/closed material; public interest (4) | formalised (`Proceedings`, `Material`, `PublicInterestGround`); (2) structural |
| r 76.2 | Modified overriding objective | formalised (`Step.compatible`, `governing`; linked to `Part01.governingObjective`) |
| r 76.3 | Scope of Section 2; Part 23 disapplied | formalised (`part23Applies`) |
| r 76.4 | Application for derogating control order: what is filed | formalised (`DerogatingApplication`) |
| r 76.5 | Further hearing within 7 days; directions for full hearing | formalised (`furtherHearingInTime`); (2)–(3) structural |
| r 76.6 | Applications on notice: renewal, revocation, modification | formalised (`OnNoticeApplication`) |
| r 76.7 | Scope of Section 3 | formalised (`Section3Matter`) |
| r 76.8 | Permission application: what is filed | formalised (`PermissionApplication`) |
| r 76.9 | Reference under s 3(3): what is filed "promptly" | partial (`ReferenceFiling`; "promptly" not quantified) |
| r 76.10 | Directions hearing dates | formalised (`directionsHearingOk`) |
| r 76.11 | Rules 76.12–76.15 apply to s 10 appeals | structural |
| r 76.12 | Part 52 modified for s 10 appeals | formalised (`disappliedPart52`) |
| r 76.13 | Notice of appeal: filing, service, contents | formalised (`NoticeOfAppeal`) |
| r 76.14 | Time limit for appealing | formalised (`appealInTime`, `undeterminedAppealInTime`) |
| r 76.15 | Secretary of State's reply within 14 days | formalised (`replyInTime`, `Reply`) |
| r 76.16 | Part 52 modified for appeals to the Court of Appeal | formalised (`disappliedPart52`) |
| r 76.17 | Scope of Section 5 | structural (`Proceedings`) |
| r 76.18 | Address for issue | formalised (`issueAddress`) |
| r 76.19 | Anonymity applications | structural (`AnonymityApplication`: either side, any time, with or without notice) |
| r 76.20 | Notification of hearing | formalised (`mustNotify`) |
| r 76.21 | Proceedings that must be determined at a hearing | formalised (`mustBeHeard`) |
| r 76.22 | Hearings in private | formalised (`HearingPrivacy`) |
| r 76.23 | Notice to the Attorney General; appointment of special advocate | formalised (`mustNotifyAG`) |
| r 76.24 | Functions of the special advocate | formalised (`SAFunction`) |
| r 76.25 | Special advocate: communicating about the proceedings | formalised (`SACommunication.permitted`) |
| r 76.26 | Evidence and disclosure rules modified | formalised (`generalPartApplies`, `mayAdduceEvidence`); (2)–(4), (6) structural |
| r 76.27 | Reasonable search for relevant material | structural |
| r 76.28 | Closed material: permission, reliance, service on special advocate | formalised |
| r 76.29 | Consideration of the Secretary of State's objection or application | formalised |
| r 76.30 | Order of filing and serving material | formalised (`FilingStep`, `servedBySS`) |
| r 76.31 | Failure to comply with directions | formalised (`mayProceedOnAvailableMaterial`) |
| r 76.32 | Judgments: withheld reasons | formalised (`Judgment`) |
| r 76.33 | Secretary of State's reconsideration application; 5 days | formalised (`reconsiderationInTime`, `courtMayServeParty`) |
| r 76.34 | rr 5.4, 5.4B, 5.4C disapplied unless the court directs | formalised (`part5RuleApplies`) |

Counts (34 rules): formalised 29, partial 1 (r 76.9), structural 4
(rr 76.11, 76.17, 76.19, 76.27), omitted 0. Paragraphs marked structural
inside formalised rules are noted in the table.

## Shared closed material pattern

Parts 76, 79 and 80 (and Sub-section 2 of Section 3 of Part 77) share one
pattern: relevant material splits into *open* and *closed* material; closed
material goes only to the court and a special advocate; the Minister needs
the court's permission to withhold it and may not rely on it without a
special advocate; the special advocate may not talk to the represented party
once closed material is served; the court must hold an oral hearing on the
Minister's objection unless one of three exceptions applies. These files
cannot import each other until they are built, so each defines the pattern
locally under its own namespace.
-/

namespace CPR
namespace Part76

open Date Part02

/-! ## r 76.1: scope and interpretation -/

/-- r 76.1(1) and r 76.17: the proceedings to which the Part (and Section 5)
applies. -/
inductive Proceedings
  /-- r 76.1(1)(a): control order proceedings in the High Court. -/
  | highCourtControlOrder
  /-- r 76.1(1)(b): appeals to the Court of Appeal from the High Court in
  such proceedings. -/
  | courtOfAppealAppeal
  deriving DecidableEq, Repr

/-- r 76.1(4): the circumstances in which disclosure is contrary to the
public interest. -/
inductive PublicInterestGround
  | nationalSecurity
  | internationalRelations
  | detectionAndPreventionOfCrime
  /-- "any other circumstances where disclosure is likely to harm the public
  interest". -/
  | otherLikelyHarm
  deriving DecidableEq, Repr

/-- An item of relevant material (r 76.1(3)(h)). -/
structure Material where
  /-- Whether the Secretary of State objects to disclosing it to the
  relevant party. -/
  ssObjects : Bool
  /-- The r 76.1(4) grounds (if any) on which its disclosure would be
  contrary to the public interest, as the court assesses them. -/
  harms : List PublicInterestGround
  /-- r 76.29(7)(b)(i): whether it, or anything required to be summarised,
  might assist the relevant party on a matter under consideration. -/
  mightAssistParty : Bool
  deriving DecidableEq, Repr

/-- r 76.1(4): disclosure is contrary to the public interest iff at least one
ground applies. -/
def Material.contraryToPublicInterest (m : Material) : Bool := !m.harms.isEmpty

/-- r 76.1(3)(b): closed material is relevant material the Secretary of
State objects to disclosing to a relevant party. -/
def Material.isClosed (m : Material) : Bool := m.ssObjects

/-- r 76.1(3)(f): open material is relevant material the Secretary of State
does not object to disclosing. -/
def Material.isOpen (m : Material) : Bool := !m.ssObjects

/-- Every item of relevant material is exactly one of open and closed. -/
theorem Material.open_xor_closed (m : Material) : m.isOpen = !m.isClosed := rfl

/-- Under r 76.1(4) any single ground, e.g. international relations alone,
makes disclosure contrary to the public interest. -/
theorem Material.contrary_of_mem (m : Material) (g : PublicInterestGround)
    (h : g ∈ m.harms) : m.contraryToPublicInterest = true := by
  unfold Material.contraryToPublicInterest
  cases hm : m.harms with
  | nil => rw [hm] at h; cases h
  | cons _ _ => rfl

/-! ## r 76.2: modification to the overriding objective -/

/-- A step the court takes (or a reading of a rule it adopts) in Part 76
proceedings. -/
structure Step where
  /-- The r 1.2 function the court is performing. -/
  function : Part01.CourtFunction
  /-- Whether the step would cause information to be disclosed contrary to
  the public interest (r 76.2(2)). -/
  disclosesContrary : Bool
  /-- Whether the court is satisfied that the material available enables it
  properly to determine the proceedings (r 76.2(3)). -/
  properlyDeterminable : Bool
  deriving DecidableEq, Repr

/-- r 76.2(1)–(2): the overriding objective, "and so far as relevant any
other rule", must be read and given effect compatibly with the duty to
ensure that information is not disclosed contrary to the public interest. -/
abbrev Step.compatible (s : Step) : Prop := s.disclosesContrary = false

/-- r 76.2(3): subject to (2), the court must satisfy itself that the
material available enables it properly to determine proceedings. -/
abbrev Step.dutiesMet (s : Step) : Prop :=
  s.compatible ∧ s.properlyDeterminable = true

/-- The Part 1 objective as qualified by r 76.2: the r 1.1 objective is met
*and* the step is compatible with the non-disclosure duty. -/
abbrev qualifiedObjectiveMet (o : Part01.Objective) (s : Step) : Prop :=
  o.met ∧ s.compatible

/-- r 76.2(2) prevails over the whole of r 1.1: however fully the ordinary
objective is met (equal footing, r 1.1(2)(a), included), a step that
discloses information contrary to the public interest is never in
accordance with the qualified objective. -/
theorem disclosure_never_justified (o : Part01.Objective) (s : Step)
    (h : s.disclosesContrary = true) : ¬ qualifiedObjectiveMet o s := by
  rintro ⟨-, hc⟩
  rw [hc] at h
  cases h

/-- r 76.2(3) is "subject to paragraph (2)": proper determination can never
license disclosure. -/
theorem properDetermination_subordinate (s : Step) (h : s.disclosesContrary = true) :
    ¬ s.dutiesMet := by
  rintro ⟨hc, -⟩
  rw [hc] at h
  cases h

/-- The objective governing any court function in proceedings to which
Part 76 applies.

Modelling choice: r 76.2(1) says the objective "and so far as relevant any
other rule" must be "read *and given effect*" compatibly with r 76.2(2). So
in Part 76 proceedings the qualified objective governs both the exercise of
powers (r 1.2(a)) and the interpretation of rules in *other* Parts applied
by Part 76 (e.g. Part 52 via r 76.12). This is wider than the reading in
`Part01.governingObjective`, which attaches the qualification only to
interpreting rules *in* Part 76; see `governing_vs_part01`. -/
def governing (_ : Part01.CourtFunction) : Part01.GoverningObjective :=
  .subjectTo "76.2"

/-- The two models agree on interpreting a Part 76 rule. -/
theorem governing_agrees_part01 :
    governing (.interpretingRule 76) = Part01.governingObjective (.interpretingRule 76) := by
  decide

/-- Where they differ: Part 1 alone gives the unqualified objective for the
exercise of powers and for Part 52; inside Part 76 proceedings r 76.2(1)
qualifies both. -/
theorem governing_vs_part01 :
    Part01.governingObjective .exercisingPower = .standard ∧
      governing .exercisingPower = .subjectTo "76.2" ∧
      Part01.governingObjective (.interpretingRule 52) = .standard ∧
      governing (.interpretingRule 52) = .subjectTo "76.2" := by
  decide

/-- Part 76 is one of the five Parts listed in r 1.2(b). -/
theorem listed_in_r1_2 : 76 ∈ Part01.modifyingParts := by decide

/-! ## Section 2: derogating control orders (rr 76.3–76.6) -/

/-- r 76.3(2): Part 23 does not apply to an application under Section 2. -/
def part23Applies (section2 : Bool) : Bool := !section2

/-- r 76.4: what the Secretary of State must file on applying under s 4(1)
for a derogating control order. -/
structure DerogatingApplication where
  /-- (a)(i) statement of reasons for making the order. -/
  reasonsForOrder : Bool
  /-- (a)(ii) statement of reasons for imposing each obligation. -/
  reasonsForEachObligation : Bool
  /-- (b) all relevant material. -/
  allRelevantMaterial : Bool
  /-- (c) any written submissions (only if there are any). -/
  writtenSubmissionsIfAny : Bool
  /-- (d) a draft of the order sought. -/
  draftOrder : Bool
  deriving DecidableEq, Repr

abbrev DerogatingApplication.complete (a : DerogatingApplication) : Prop :=
  a.reasonsForOrder = true ∧ a.reasonsForEachObligation = true ∧
    a.allRelevantMaterial = true ∧ a.writtenSubmissionsIfAny = true ∧
    a.draftOrder = true

/-- r 76.5(1): on making a derogating control order under s 4(3) the court
must immediately fix a further hearing which, unless the court otherwise
directs, is "no later than 7 days from the date that the order is made". -/
abbrev furtherHearingInTime (cal : Calendar) (otherwiseDirected : Bool)
    (made hearing : Date) : Prop :=
  otherwiseDirected = true ∨ withinDaysAfter cal 7 made hearing

/-- Absent a contrary direction, the r 76.5 hearing is at the latest one
week after the order. -/
theorem furtherHearing_iff (cal : Calendar) (made hearing : Date) :
    furtherHearingInTime cal false made hearing ↔
      made.num ≤ hearing.num ∧ hearing.num ≤ made.num + 7 := by
  simp only [furtherHearingInTime, withinDaysAfter_long cal (by decide : 5 < 7)]
  constructor
  · rintro (h | h)
    · cases h
    · exact h
  · exact Or.inr

/-- r 76.6(1): the applications on notice governed by r 76.6. -/
inductive OnNoticeKind
  /-- s 4(9): renewal. -/
  | renewal
  /-- s 7(4): revocation. -/
  | revocation
  /-- s 7(4): modification of obligations. -/
  | modification
  deriving DecidableEq, Repr

/-- Who makes a r 76.6 application. -/
inductive Applicant
  | secretaryOfState
  | controlledPerson
  deriving DecidableEq, Repr

/-- r 76.6(2)–(3): what an application on notice comprises. -/
structure OnNoticeApplication where
  kind : OnNoticeKind
  applicant : Applicant
  /-- (2)(a)(i) / (3)(a) statement of reasons. -/
  reasons : Bool
  /-- (2)(a)(ii) all relevant material (Secretary of State only). -/
  allRelevantMaterial : Bool
  /-- (3)(b) any written evidence relied on (controlled person only). -/
  writtenEvidence : Bool
  /-- (2)(a)(iii) / (3)(c) any written submissions. -/
  submissions : Bool
  /-- (2)(a)(iv) draft order; (3)(d) "where appropriate". -/
  draftOrder : Bool
  /-- (3)(d): whether a draft is appropriate in the controlled person's case. -/
  draftAppropriate : Bool
  /-- (2)(b): open material served on the controlled person or their legal
  representative; (3): the application served on the Secretary of State. -/
  served : Bool
  deriving DecidableEq, Repr

/-- r 76.6(2)–(3): the application is properly made. Under (2)(b) the
Secretary of State serves only *open* material; closed material is filed with
the court (and rr 76.28–76.29 then apply). -/
abbrev OnNoticeApplication.properlyMade (a : OnNoticeApplication) : Prop :=
  match a.applicant with
  | .secretaryOfState =>
    a.reasons = true ∧ a.allRelevantMaterial = true ∧ a.submissions = true ∧
      a.draftOrder = true ∧ a.served = true
  | .controlledPerson =>
    a.reasons = true ∧ a.writtenEvidence = true ∧ a.submissions = true ∧
      (a.draftAppropriate = true → a.draftOrder = true) ∧ a.served = true

/-! ## Section 3: non-derogating control orders (rr 76.7–76.15) -/

/-- r 76.7: the matters in Section 3. -/
inductive Section3Matter
  /-- (a) s 3(1)(a): application for permission. -/
  | permissionApplication
  /-- (b) s 3(3): reference of an order made without permission. -/
  | reference
  /-- (c) s 10: appeal relating to a non-derogating control order. -/
  | section10Appeal
  deriving DecidableEq, Repr

/-- r 76.8: what is filed on a permission application. -/
structure PermissionApplication where
  reasons : Bool
  allRelevantMaterial : Bool
  submissionsIfAny : Bool
  proposedOrder : Bool
  deriving DecidableEq, Repr

abbrev PermissionApplication.complete (a : PermissionApplication) : Prop :=
  a.reasons = true ∧ a.allRelevantMaterial = true ∧ a.submissionsIfAny = true ∧
    a.proposedOrder = true

/-- r 76.9(2): what the Secretary of State must file on a reference under
s 3(3). The rule says "promptly", which is not quantified. -/
structure ReferenceFiling where
  reasonsForOrder : Bool
  reasonsForObligations : Bool
  allRelevantMaterial : Bool
  submissionsIfAny : Bool
  deriving DecidableEq, Repr

abbrev ReferenceFiling.complete (r : ReferenceFiling) : Prop :=
  r.reasonsForOrder = true ∧ r.reasonsForObligations = true ∧
    r.allRelevantMaterial = true ∧ r.submissionsIfAny = true

/-- r 76.10(1): the directions to which the hearing date rules attach. -/
inductive DirectionsUnder
  /-- s 3(2)(c): after permission. -/
  | s3_2c
  /-- s 3(6)(b) or (c): after determination on a reference. -/
  | s3_6
  deriving DecidableEq, Repr

/-- r 76.10(2)(b): the date of the further hearing, unless the court
otherwise directs. `anchor` is, for s 3(2)(c), the date notice of the terms
of the order is delivered under s 7(8); for s 3(6), the date of the court's
determination on the reference.

Modelling choice: (b)(i) says "no later than 7 days from" delivery, but
(b)(ii) says the date "must be 7 days from" the determination. We read
(ii) literally: the hearing is fixed for exactly the seventh day. -/
abbrev directionsHearingOk (cal : Calendar) (otherwiseDirected : Bool)
    (u : DirectionsUnder) (anchor hearing : Date) : Prop :=
  otherwiseDirected = true ∨
    match u with
    | .s3_2c => withinDaysAfter cal 7 anchor hearing
    | .s3_6 => hearing = anchor + 7

/-- Under r 76.10(2)(b)(ii), absent a direction, only one date is possible. -/
theorem s3_6_date_unique (cal : Calendar) (anchor h₁ h₂ : Date)
    (h1 : directionsHearingOk cal false .s3_6 anchor h₁)
    (h2 : directionsHearingOk cal false .s3_6 anchor h₂) : h₁ = h₂ := by
  rcases h1 with h1 | h1
  · cases h1
  rcases h2 with h2 | h2
  · cases h2
  exact h1.trans h2.symm

/-- r 76.12(2) (s 10 appeals to the High Court) and r 76.16(2) (appeals to
the Court of Appeal): Part 52 rules that do not apply. -/
inductive AppealCourt
  | highCourtSection10
  | courtOfAppeal
  deriving DecidableEq, Repr

def disappliedPart52 : AppealCourt → List String
  /- r 76.12(2): permission (52.3, 52.4, 52.6), appellant's notice (52.12),
  respondent's notice (52.13), hearing of appeals (52.21). -/
  | .highCourtSection10 => ["52.3", "52.4", "52.6", "52.12", "52.13", "52.21"]
  /- r 76.16(2): appellant's and respondent's notices; rr 76.13 and 76.15
  apply instead with appropriate modifications. -/
  | .courtOfAppeal => ["52.12", "52.13"]

/-- Every Part 52 rule disapplied in the Court of Appeal is also disapplied
for a s 10 appeal to the High Court. -/
theorem disapplied_ca_subset (r : String) (h : r ∈ disappliedPart52 .courtOfAppeal) :
    r ∈ disappliedPart52 .highCourtSection10 := by
  simp [disappliedPart52] at h ⊢
  rcases h with h | h <;> simp [h]

/-- r 76.12(2)(a): a s 10 appeal needs no permission to appeal under
Part 52. -/
theorem s10_no_permission : "52.3" ∈ disappliedPart52 .highCourtSection10 := by decide

/-- r 76.13: the notice of appeal. -/
structure NoticeOfAppeal where
  /-- (1)(a) filed with the court. -/
  filed : Bool
  /-- (1)(b) a copy, with accompanying documents, served on the Secretary
  of State. -/
  servedOnSS : Bool
  /-- (2)(a) grounds. -/
  grounds : Bool
  /-- (2)(b) name and address of the controlled person and any legal
  representative. -/
  namesAndAddresses : Bool
  /-- (4)(a) copy of the order appealed. -/
  copyOfOrder : Bool
  /-- (4)(b) copy of the Secretary of State's decision on a revocation or
  modification application (where the appeal concerns one). -/
  copyOfDecision : Bool
  /-- Whether the appeal concerns such a decision. -/
  concernsDecision : Bool
  /-- (3) optional application for anonymity under r 76.19. -/
  anonymityApplication : Bool
  deriving DecidableEq, Repr

/-- r 76.13: a compliant notice (the anonymity application is optional).

Modelling choice: r 76.13(4) is printed as a cumulative list ((a) the order
and (b) the decision); we require (b) only where the appeal concerns a
decision of the Secretary of State, since otherwise there is none to file. -/
abbrev NoticeOfAppeal.compliant (n : NoticeOfAppeal) : Prop :=
  n.filed = true ∧ n.servedOnSS = true ∧ n.grounds = true ∧
    n.namesAndAddresses = true ∧ n.copyOfOrder = true ∧
    (n.concernsDecision = true → n.copyOfDecision = true)

/-- r 76.14(1): notice of appeal "no later than 28 days after receiving" the
notice of the terms of the order, renewal or modification, or notice of the
Secretary of State's decision. -/
abbrev appealInTime (cal : Calendar) (received d : Date) : Prop :=
  withinDaysAfter cal 28 received d

/-- r 76.14(2): where the Secretary of State has failed to determine a
revocation or modification application, notice of appeal must be filed "no
earlier than 28 days" and "no later than 42 days" after the date the
application was made.

Modelling choice: "no earlier than 28 days after" is read, like "at least
28 days after", as 28 clear days (r 2.8(3)), so the first permissible day
is the 29th day after the application. -/
abbrev undeterminedAppealInTime (cal : Calendar) (applicationMade d : Date) : Prop :=
  atLeastDaysAfter cal 28 applicationMade d ∧ withinDaysAfter cal 42 applicationMade d

theorem appealInTime_iff (cal : Calendar) (received d : Date) :
    appealInTime cal received d ↔ received.num ≤ d.num ∧ d.num ≤ received.num + 28 :=
  withinDaysAfter_long cal (by decide) received d

/-- The r 76.14(2) window is the 29th to the 42nd day after the application. -/
theorem undeterminedAppealInTime_iff (cal : Calendar) (e d : Date) :
    undeterminedAppealInTime cal e d ↔ e.num + 29 ≤ d.num ∧ d.num ≤ e.num + 42 := by
  simp only [undeterminedAppealInTime, atLeastDaysAfter_long cal (by decide : 5 < 28),
    withinDaysAfter_long cal (by decide : 5 < 42)]
  omega

/-- An appeal against a failure to determine cannot be brought early: in
the first 28 days after the application it is always premature. -/
theorem undetermined_not_early (cal : Calendar) (e d : Date)
    (h : d.num ≤ e.num + 28) : ¬ undeterminedAppealInTime cal e d := by
  rw [undeterminedAppealInTime_iff]
  omega

/-- r 76.15: if opposing a s 10 appeal, the Secretary of State must, no later
than 14 days after service of the notice of appeal, file all relevant
material and any written submissions and serve open material on the
controlled person. -/
abbrev replyInTime (cal : Calendar) (servedWithNotice d : Date) : Prop :=
  withinDaysAfter cal 14 servedWithNotice d

structure Reply where
  filesAllRelevantMaterial : Bool
  filesSubmissionsIfAny : Bool
  servesOpenMaterial : Bool
  /-- Whether closed material is served on the controlled person (it never
  should be: r 76.15(b) speaks only of open material). -/
  servesClosedOnParty : Bool
  deriving DecidableEq, Repr

abbrev Reply.compliant (r : Reply) : Prop :=
  r.filesAllRelevantMaterial = true ∧ r.filesSubmissionsIfAny = true ∧
    r.servesOpenMaterial = true ∧ r.servesClosedOnParty = false

/-! ## Worked examples with real dates -/

section Examples

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- r 76.14(1): notice of a modification received 2 November 2026; the last
day for the notice of appeal is 30 November 2026. -/
example : appealInTime ew (ymd 2026 11 2) (ymd 2026 11 30) := by decide
example : ¬ appealInTime ew (ymd 2026 11 2) (ymd 2026 12 1) := by decide

/-- r 76.14(2): revocation application made 1 October 2026 and not
determined. Filing on 29 October is premature; 30 October to 12 November is
the window. -/
example : ¬ undeterminedAppealInTime ew (ymd 2026 10 1) (ymd 2026 10 29) := by decide
example : undeterminedAppealInTime ew (ymd 2026 10 1) (ymd 2026 10 30) := by decide
example : undeterminedAppealInTime ew (ymd 2026 10 1) (ymd 2026 11 12) := by decide
example : ¬ undeterminedAppealInTime ew (ymd 2026 10 1) (ymd 2026 11 13) := by decide

/-- r 76.5: order made Tuesday 1 December 2026; the further hearing must be
fixed for no later than Tuesday 8 December. -/
example : furtherHearingInTime ew false (ymd 2026 12 1) (ymd 2026 12 8) := by decide
example : ¬ furtherHearingInTime ew false (ymd 2026 12 1) (ymd 2026 12 9) := by decide

end Examples

end Part76
end CPR
