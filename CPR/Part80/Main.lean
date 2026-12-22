import CPR.ClosedMaterial

/-!
# CPR Part 80: Proceedings under the Terrorism Prevention and Investigation Measures Act 2011 and Part 2 of the National Security Act 2023

Sources:
* <https://www.legislation.gov.uk/uksi/1998/3132/part/80> (up to date with
  changes in force on or before 14 December 2026). **This file models the
  legislation.gov.uk text.**
* <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part80>
  (page "Updated: Monday, 30 January 2017").

## Differences between the sources (the model follows legislation.gov.uk)

* [QA part80-si2023-1397] The justice.gov.uk page predates the Civil
  Procedure (Amendment No. 4) Rules 2023 (S.I. 2023/1397, in force
  20 December 2023), which extended the whole Part to Part 2 of the National
  Security Act 2023 (prevention and investigation measures imposed by a
  "Part 2 notice"): the title, the definitions in r 80.1(3) ((a), (c)–(e),
  (fa), (fb), (g), (ha), (i), (j), (n)), and "or Part 2 notice / subject /
  relevant proceedings" throughout rr 80.3–80.19. The same S.I. inserted
  "TPIM" before "Act" in r 80.1(3)(k) and (l); justice.gov.uk reads "the
  Act" there and throughout. justice.gov.uk r 80.1(1)(a)
  reads "TPIM proceedings in the High Court" (legislation.gov.uk "TPIM
  proceedings and relevant proceedings in the High Court"). r 80.6(1)–(3)
  were substituted, but apart from the National Security Act wording the
  substituted text matches the justice.gov.uk text.
* [QA r80-8-1-a] r 80.8(1)(a): justice.gov.uk reads "subject to – (a) rules
  52.3, 52.4 and 52.6;"; legislation.gov.uk "(a) rule 80.2;". The
  justice.gov.uk wording repeats (2)(a), so that Part 52 would apply
  "subject to" the rules (2)(a) disapplies, and the r 80.2 qualification
  would be lost.
* [QA b3-part80] justice.gov.uk prints "section IV" for "section 4" in
  rr 80.8(1)(b) and 80.12(1)(b), and "rule 52.3, 52.4 and 52.6" for "rules
  …" in r 80.8(2)(a).

## Points in the official text

* [QA r80-7-part80-contents] r 80.7 still says "an appeal under section 16
  of the Act", although since S.I. 2023/1397 r 80.1(3)(a) defines "the TPIM
  Act" and no longer "the Act" (r 12 of that S.I. amended the heading and
  added the National Security Act words but left "the Act"). The table of
  contents entry for r 80.7 reads "Appeals under section 16 of the TPIM Act
  or section 53 of the National Security Act" (S.I. 2023/1397 r 5(b)), where
  the heading and the rule say section 52. See `disappliedPart52`.
* [QA r80-1-3-a] r 80.1(3)(a) reads "“the TPIM Act” means the Terrorism,
  Prevention and Investigation Measures Act 2011": the short title of the
  2011 Act has no comma after "Terrorism", and the Part 80 title gives it
  without the comma.
* [QA r80-19-3] r 80.19(3) reads "may request the Attorney General appoints
  a special advocate". See `ClosedMaterial.mayRequestAppointment`.
* [QA r80-12-3] r 80.12(3) excuses the parties to an appeal to the Court of
  Appeal from "paragraphs 6.3 to 6.6 of Practice Direction 52B and paragraph
  28 of Practice Direction 52C". Practice Direction 52B does not apply to
  appeals to the Court of Appeal (its para 1.1), and para 28 of Practice
  Direction 52C concerns appeals from the Immigration and Asylum Chamber of
  the Upper Tribunal. Rule 76.16(3) is in the same words. See
  `pdParagraphsDisapplied`.
* [QA r80-8-3-r80-12-3] rr 80.8(3) and 80.12(3) read "Rule 52.2 (all parties
  to comply with Practice Directions 52A to 52E) apply": the subject is the
  single rule 52.2, so the verb should be "applies". Rules 76.12(3),
  76.16(3) and 79.14B(2) have the same verb [QA r76-12-3-r79-14b-2];
  r 88.15(3) reads "applies". See `pdParagraphsDisapplied`.
* [QA part80-contents-r80-25-r80-29] The contents entries for rr 80.25 and
  80.29 read "Consideration of Secretary of State’s objection or
  application" and "Application by Secretary of State for reconsideration of
  decision". The headings over the two rules read "Consideration of the
  Secretary of State’s objection or application" and "Application by the
  Secretary of State for reconsideration of decision". justice.gov.uk prints
  "the" in both contents entries.

## Files

* `Main.lean` (this file): Sections 1–3 (rr 80.1–80.12).
* `General.lean`: Section 4 (rr 80.13–80.30), the closed material procedure.
  It imports this file.
* Rules stated in the same terms in Parts 76, 79, 82 or 88 are modelled in
  `CPR.ClosedMaterial` (opened in both Part 80 files); the table names the
  shared definition for each.

## Rule table

| Rule | Subject | Status | File |
|---|---|---|---|
| r 80.1 | Scope; definitions; public interest | formalised (`Regime`, `objectionTest`, `ClosedMaterial.Material`, `ClosedMaterial.PublicInterestGround`); (2) structural | Main |
| r 80.2 | Modified overriding objective | formalised (`ClosedMaterial.Step`, `governing`) | Main |
| r 80.3 | Scope of Section 2 | formalised (`Section2Matter`) | Main |
| r 80.4 | Permission application: what is filed | formalised (`MeasuresFiling`) | Main |
| r 80.5 | Reference of measures imposed without permission | formalised (`MeasuresFiling`) | Main |
| r 80.6 | Directions hearing within 7 days; review hearing directions | formalised (`directionsHearingOk`); (5) structural | Main |
| r 80.7 | rr 80.8–80.11 apply to s 16 / s 52 appeals | structural | Main |
| r 80.8 | Part 52 modified for appeals to the High Court | formalised (`disappliedPart52`, `pdParagraphsDisapplied`) | Main |
| r 80.9 | Notice of appeal | formalised (`NoticeOfAppeal`) | Main |
| r 80.10 | Time limit for appealing | formalised (`appealInTime`, `undeterminedAppealInTime`) | Main |
| r 80.11 | Secretary of State's reply within 14 days | formalised (`replyInTime`) | Main |
| r 80.12 | Part 52 modified for appeals to the Court of Appeal | formalised (`disappliedPart52`, `pdParagraphsDisapplied`) | Main |
| r 80.13 | Scope of Section 4 | structural | General |
| r 80.14 | Addresses for filing | formalised (`filingAddress`) | General |
| r 80.15 | Anonymity applications | structural | General |
| r 80.16 | Notification of hearing | formalised (`ClosedMaterial.mustNotify`) | General |
| r 80.17 | Proceedings determined at a hearing; exceptions | formalised (`mustBeHeard`) | General |
| r 80.18 | Hearings in private | formalised (`ClosedMaterial.HearingPrivacy`) | General |
| r 80.19 | Notice to the Attorney General | formalised (`AGTrigger`, `ClosedMaterial.AGNoticeFacts.mustNotifyAG`, `ClosedMaterial.mayRequestAppointment`) | General |
| r 80.20 | Functions of special advocate | formalised (`ClosedMaterial.SAFunction.threeLimbList`) | General |
| r 80.21 | Special advocate communications | formalised (`ClosedMaterial.SACommunication.permitted`, `ClosedMaterial.PartyToSA`) | General |
| r 80.22 | Evidence rules modified | formalised (`ClosedMaterial.generalPartApplies`, `ClosedMaterial.EvidenceForm`, `ClosedMaterial.mayAdduceEvidence`) | General |
| r 80.23 | Reasonable search; continuing duty | structural (`ClosedMaterial.dutyContinues`) | General |
| r 80.24 | Closed material | formalised (`ClosedMaterial.ClosedState`, `ClosedMaterial.ClosedFiling`, `ClosedMaterial.mayAmendClosed`) | General |
| r 80.25 | Consideration of objection or application | formalised (`ClosedMaterial.IssueFacts`, `ClosedMaterial.nonChallengeNoticeInTime`, `ClosedMaterial.mayAttendObjectionHearing`, `ClosedMaterial.SummaryDirection`, `availableConsequences`, `ClosedMaterial.permissionToWithhold`) | General |
| r 80.26 | Order of filing and service | formalised (`ClosedMaterial.FilingStep`, `ClosedMaterial.servedBySS`) | General |
| r 80.27 | Failure to comply with directions | formalised (`ClosedMaterial.NonCompliance`) | General |
| r 80.28 | Judgments | formalised (`ClosedMaterial.Judgment`) | General |
| r 80.29 | Reconsideration; 5 days | formalised (`ClosedMaterial.reconsiderationInTime`, `ClosedMaterial.courtMayServeParty`, `ClosedMaterial.ReconsiderationService`) | General |
| r 80.30 | rr 5.4, 5.4B, 5.4C disapplied | formalised (`ClosedMaterial.part5RuleApplies`) | General |

Counts (30 rules): formalised 26, structural 4 (rr 80.7, 80.13, 80.15,
80.23), partial 0, omitted 0.
-/

namespace CPR
namespace Part80

open Date Part02 ClosedMaterial

/-! ## r 80.1: scope and interpretation -/

/-- The two statutory regimes the Part covers. -/
inductive Regime
  /-- Terrorism Prevention and Investigation Measures Act 2011 (TPIM notice,
  TPIM subject, TPIM proceedings). -/
  | tpim
  /-- National Security Act 2023, Part 2 (Part 2 notice, Part 2 subject,
  "relevant proceedings" under s 62(1)). -/
  | nsaPart2
  deriving DecidableEq, Repr

/-- The statutory provisions the rules cite for each regime (permission
application, reference, review hearing, appeal to the High Court, power to
appoint a special advocate). -/
structure Provisions where
  permission : String
  reference : String
  reviewHearing : String
  appeal : String
  specialAdvocate : String
  deriving DecidableEq, Repr

/-- rr 80.3, 80.6(4), 80.7, 80.17, 80.19: the parallel provisions. -/
def provisions : Regime → Provisions
  | .tpim => ⟨"s 6(1)(b)", "Sch 2 para 3(1)", "s 9(1)", "s 16", "Sch 4 para 10(1)"⟩
  | .nsaPart2 => ⟨"s 42(1)(b)", "Sch 8 para 3(1)", "s 45(1)", "s 52", "Sch 10 para 10(1)"⟩

/-- r 80.1(1): the proceedings covered. -/
inductive Proceedings
  | highCourt (r : Regime)
  | courtOfAppealAppeal (r : Regime)
  deriving DecidableEq, Repr

/-- r 80.1(3)(b), (f): closed material is relevant material the Secretary of
State objects to disclosing to a relevant party "on the grounds that it is
contrary to the public interest"; open material is the rest. r 80.1(4) (the
meaning of "contrary to the public interest") is
`ClosedMaterial.PublicInterestGround`. -/
abbrev objectionTest : ObjectionTest := .publicInterestObjection

/-- r 80.1(3)(h): every party other than the Secretary of State is a
relevant party. -/
inductive PartyRole
  | secretaryOfState
  | subject
  | otherParty
  deriving DecidableEq, Repr

def PartyRole.isRelevantParty : PartyRole → Bool
  | .secretaryOfState => false
  | _ => true

/-! ## r 80.2: modification to the overriding objective

r 80.2(1)–(3) are in the same terms as r 76.2 and are modelled by
`ClosedMaterial.Step`, `ClosedMaterial.Step.compatible`,
`ClosedMaterial.Step.dutiesMet` ("subject to paragraph (2)") and
`ClosedMaterial.qualifiedObjectiveMet`, with
`ClosedMaterial.disclosure_never_justified`. -/

/-- In Part 80 proceedings the r 80.2 objective governs every court function
(same modelling choice as `Part76.governing`). -/
def governing (_ : Part01.CourtFunction) : Part01.GoverningObjective := .subjectTo "80.2"

theorem governing_agrees_part01 :
    governing (.interpretingRule 80) = Part01.governingObjective (.interpretingRule 80) := by
  decide

theorem governing_part52 :
    Part01.governingObjective (.interpretingRule 52) = .standard ∧
      governing (.interpretingRule 52) = .subjectTo "80.2" := by decide

/-! ## Section 2: permission applications, references and appeals (rr 80.3–80.11) -/

/-- r 80.3: the matters in Section 2. -/
inductive Section2Matter
  | permissionApplication (r : Regime)
  | reference (r : Regime)
  | appeal (r : Regime)
  deriving DecidableEq, Repr

/-- rr 80.4–80.5: what the Secretary of State files on a permission
application or a reference. -/
structure MeasuresFiling where
  /-- r 80.4(a) / r 80.5(a): statement of reasons (on a reference, for
  imposing measures and for the measures specified). -/
  reasons : Bool
  /-- (b): "any relevant material of which the Secretary of State is aware at
  that stage" (contrast r 76.4(b) "all relevant material"). -/
  relevantMaterialKnown : Bool
  submissionsIfAny : Bool
  /-- (d): the proposed notice (r 80.4) or the notice (r 80.5). -/
  notice : Bool
  deriving DecidableEq, Repr

abbrev MeasuresFiling.complete (f : MeasuresFiling) : Prop :=
  f.reasons = true ∧ f.relevantMaterialKnown = true ∧ f.submissionsIfAny = true ∧
    f.notice = true

/-- r 80.6(1)–(3): the two routes to a directions hearing. -/
inductive DirectionsRoute
  /-- (2): permission given; the anchor is the date the notice is served on
  the subject. -/
  | permissionGiven
  /-- (3): notice confirmed on a reference; the anchor is the date of
  confirmation. -/
  | confirmedOnReference
  deriving DecidableEq, Repr

/-- r 80.6(2)–(3): unless the court otherwise directs, the directions hearing
is "no later than 7 days after" the anchor date. Unlike r 76.10(2)(b)(ii),
both routes use "no later than". -/
abbrev directionsHearingOk (cal : Calendar) (otherwiseDirected : Bool)
    (_ : DirectionsRoute) (anchor hearing : Date) : Prop :=
  otherwiseDirected = true ∨ withinDaysAfter cal 7 anchor hearing

theorem directionsHearingOk_iff (cal : Calendar) (r : DirectionsRoute) (a h : Date) :
    directionsHearingOk cal false r a h ↔ a.num ≤ h.num ∧ h.num ≤ a.num + 7 := by
  simp only [directionsHearingOk, withinDaysAfter_long cal (by decide : 5 < 7)]
  constructor
  · rintro (h | h)
    · cases h
    · exact h
  · exact Or.inr

/-- r 80.6(1): who may be present at the directions hearing. -/
inductive Attendee
  | subject
  | subjectLawyer
  | specialAdvocate
  | ssLawyer
  deriving DecidableEq, Repr

/-- r 80.8(2) and r 80.12(2): Part 52 rules disapplied, by
`ClosedMaterial.AppealCourt`. The appeals concerned are those named in
r 80.7: "an appeal under section 16 of the Act (appeals relating to a TPIM
notice) or section 52 of the National Security Act (appeals relating to a
Part 2 notice)".

[QA r80-7-part80-contents] "The Act" in r 80.7 is no longer a defined term:
r 80.1(3)(a) defines "the TPIM Act". The contents entry for r 80.7 cites
"section 53 of the National Security Act" where the rule and its heading cite
section 52. Modelling choice: "the Act" in r 80.7 is read as the TPIM Act;
r 80.8(1) and (2) name "section 16 of the TPIM Act or section 52 of the
National Security Act". -/
def disappliedPart52 : AppealCourt → List String
  | .highCourt => ["52.3", "52.4", "52.6", "52.12", "52.13", "52.21"]
  /- r 80.12(2): only r 52.12(1) (not the whole of r 52.12, as in
  r 76.16(2)) and r 52.13; rr 80.9 and 80.11 apply with modifications. -/
  | .courtOfAppeal => ["52.12(1)", "52.13"]

/-- An appeal to the High Court under s 16 TPIM Act / s 52 NSA needs no
permission. -/
theorem appeal_no_permission : "52.3" ∈ disappliedPart52 .highCourt := by decide

/-- r 80.8(3) and r 80.12(3): r 52.2 (all parties to comply with Practice
Directions 52A to 52E) applies, but the parties "shall not be required to
comply with" the paragraphs listed here, each given as (practice direction,
paragraphs). r 80.8(3) names "paragraphs 5.1 to 5.3 of Practice Direction
52A and paragraphs 6.3 to 6.6 of Practice Direction 52B"; r 80.12(3) names
"paragraphs 6.3 to 6.6 of Practice Direction 52B and paragraph 28 of
Practice Direction 52C".

[QA r80-12-3] Neither provision named in r 80.12(3) can apply to an appeal
to the Court of Appeal against an order of the High Court in TPIM
proceedings or relevant proceedings. Practice Direction 52B para 1.1 applies
that practice direction to appeals within the County Court, from the County
Court to the High Court and within the High Court. Practice Direction 52C
para 28 is headed "Appeals from the Upper Tribunal Immigration and Asylum
Chamber" and provides for those appeals only. The list records r 80.12(3)
as written; `courtOfAppeal_exemptions_inapplicable` states the consequence.

[QA r80-8-3-r80-12-3] Both paragraphs read "Rule 52.2 (all parties to comply
with Practice Directions 52A to 52E) apply"; the verb should be
"applies". -/
def pdParagraphsDisapplied : AppealCourt → List (String × String)
  | .highCourt => [("52A", "5.1–5.3"), ("52B", "6.3–6.6")]
  | .courtOfAppeal => [("52B", "6.3–6.6"), ("52C", "28")]

/-- Whether a paragraph named in r 80.8(3) or r 80.12(3) is one that, by its
own practice direction, can govern an appeal to the Court of Appeal against
an order of the High Court. The function is meant for the three groups of
paragraphs that those two rules name and for no other paragraph. It returns
`true` for paragraphs 5.1 to 5.3 of Practice Direction 52A, which is
"Appeals: general provisions" (its para 1.1). It returns `false` for
paragraphs 6.3 to 6.6 of Practice Direction 52B, because that practice
direction does not apply to appeals to the Court of Appeal (para 1.1). It
returns `false` for para 28 of Practice Direction 52C, which applies only to
appeals from the Immigration and Asylum Chamber of the Upper Tribunal.

The function returns `false` for every paragraph of Practice Direction 52C.
That answer is right for para 28 only: the other paragraphs of Practice
Direction 52C do govern appeals to the Court of Appeal, and the function
does not decide the question for them. -/
def governsHighCourtToCourtOfAppeal : String × String → Bool
  | ("52A", _) => true
  | _ => false

/-- [QA r80-12-3] None of the paragraphs that r 80.12(3) excuses the parties
from is one that would otherwise govern an appeal to the Court of Appeal
against an order of the High Court, so as written the exemption in
r 80.12(3) excuses the parties from nothing. -/
theorem courtOfAppeal_exemptions_inapplicable :
    (pdParagraphsDisapplied .courtOfAppeal).all
      (fun p => !governsHighCourtToCourtOfAppeal p) = true := by decide

/-- r 80.9: notice of appeal. -/
structure NoticeOfAppeal where
  filed : Bool
  servedOnSS : Bool
  grounds : Bool
  namesAndAddresses : Bool
  /-- (4): copy of the notice imposing measures. -/
  copyOfMeasuresNotice : Bool
  /-- (4)(a)–(c), "as relevant": the extension, revival or variation notice,
  the application to the Secretary of State, and the decision. -/
  relevantDocuments : Bool
  /-- (3): optional anonymity application. -/
  anonymityApplication : Bool
  deriving DecidableEq, Repr

abbrev NoticeOfAppeal.compliant (n : NoticeOfAppeal) : Prop :=
  n.filed = true ∧ n.servedOnSS = true ∧ n.grounds = true ∧ n.namesAndAddresses = true ∧
    n.copyOfMeasuresNotice = true ∧ n.relevantDocuments = true

/-- r 80.10(1): "no later than 28 days after receiving" the extension,
revival or variation notice, or notice of the Secretary of State's
decision. -/
abbrev appealInTime (cal : Calendar) (received d : Date) : Prop :=
  withinDaysAfter cal 28 received d

/-- r 80.10(2): where the Secretary of State has not determined an
application, the notice of appeal is filed "no earlier than 28 days" and "no
later than 42 days" after the date on which the Secretary of State
**received** the application (r 76.14(2): the date it was made). Same
clear-days modelling choice as `Part76.undeterminedAppealInTime`. -/
abbrev undeterminedAppealInTime (cal : Calendar) (ssReceived d : Date) : Prop :=
  atLeastDaysAfter cal 28 ssReceived d ∧ withinDaysAfter cal 42 ssReceived d

theorem appealInTime_iff (cal : Calendar) (received d : Date) :
    appealInTime cal received d ↔ received.num ≤ d.num ∧ d.num ≤ received.num + 28 :=
  withinDaysAfter_long cal (by decide) received d

theorem undeterminedAppealInTime_iff (cal : Calendar) (e d : Date) :
    undeterminedAppealInTime cal e d ↔ e.num + 29 ≤ d.num ∧ d.num ≤ e.num + 42 := by
  simp only [undeterminedAppealInTime, atLeastDaysAfter_long cal (by decide : 5 < 28),
    withinDaysAfter_long cal (by decide : 5 < 42)]
  omega

/-- The window for appealing a non-determination is exactly 14 days long:
the 29th to the 42nd day after receipt. -/
theorem undetermined_window (cal : Calendar) (e : Date) :
    undeterminedAppealInTime cal e (e + 29) ∧ undeterminedAppealInTime cal e (e + 42) ∧
      ¬ undeterminedAppealInTime cal e (e + 28) ∧ ¬ undeterminedAppealInTime cal e (e + 43) := by
  simp only [undeterminedAppealInTime_iff, add_num]
  omega

/-- r 80.11: if opposing, the Secretary of State files relevant material and
submissions and serves open material on the subject "no later than 14 days
after being served with the notice of appeal". -/
abbrev replyInTime (cal : Calendar) (served d : Date) : Prop := withinDaysAfter cal 14 served d

/-! ## Examples -/

section Examples

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- r 80.6(2): TPIM notice served on the subject on Thursday 3 December
2026: directions hearing no later than Thursday 10 December. -/
example : directionsHearingOk ew false .permissionGiven (ymd 2026 12 3) (ymd 2026 12 10) := by
  decide
example : ¬ directionsHearingOk ew false .permissionGiven (ymd 2026 12 3) (ymd 2026 12 11) := by
  decide

/-- r 80.10(2): the Secretary of State received a variation application on
Monday 9 November 2026 and has not decided it. The appeal may be filed from
Tuesday 8 December to Monday 21 December 2026. -/
example : ¬ undeterminedAppealInTime ew (ymd 2026 11 9) (ymd 2026 12 7) := by decide
example : undeterminedAppealInTime ew (ymd 2026 11 9) (ymd 2026 12 8) := by decide
example : undeterminedAppealInTime ew (ymd 2026 11 9) (ymd 2026 12 21) := by decide
example : ¬ undeterminedAppealInTime ew (ymd 2026 11 9) (ymd 2026 12 22) := by decide

/-- r 80.11: notice of appeal served on the Secretary of State on Monday
7 December 2026: reply due by Monday 21 December. -/
example : replyInTime ew (ymd 2026 12 7) (ymd 2026 12 21) := by decide
example : ¬ replyInTime ew (ymd 2026 12 7) (ymd 2026 12 22) := by decide

end Examples

end Part80
end CPR
