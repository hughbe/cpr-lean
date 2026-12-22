import CPR.Part02.Time
import CPR.Part03.Main

/-!
# CPR Part 31: Disclosure and Inspection of Documents

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/31>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part31>
(page "Updated: Saturday, 6 April 2024"). This file models the rules. Where
a rule points to PD 31A, 31B or 31C (r 31.5(4), r 31.5(9), r 31.6(c),
r 31.10(2), r 31.10(9), r 31.22(4)), the practice direction's answer is
recorded as a flag. PD 31A, PD 31B and PD 31C are modelled in
`CPR/PD/PD31A.lean`, `CPR/PD/PD31B.lean` and `CPR/PD/PD31C.lean`.

**Business and Property Courts.** Practice Direction 57AD (the disclosure
regime in the Business and Property Courts) is modelled in
`CPR/PD/PD57AD/`. The
legislation.gov.uk text of Part 31 says nothing about PD 57AD, so nothing
here records an exclusion of r 31.5 or any other rule for those courts. It is
PD 57AD itself that displaces Part 31, and it binds the parties
through r 57A.2(2) ("In proceedings in the Business and Property Division,
the parties must comply with practice directions under this Part"); there is
no rule-level "Part 57AD".

| Rule | Subject | Status |
|---|---|---|
| r 31.1 | Scope (not the small claims track) | formalised |
| r 31.2 | Meaning of disclosure | formalised |
| r 31.3 | Right of inspection and its exceptions | formalised: (1)(a)–(c), (2) |
| r 31.4 | Meaning of "document" and "copy" | formalised |
| r 31.5 | Disclosure in intermediate and multi-track claims | formalised: (2) when it applies, (3) report contents and 14-day timing, (4) EDQ, (5) 7-day discussion, (7) the menu of orders (with scope of (a), (b), (d), (e)); (6), (8), (9) structural; (1) omitted (S.I. 2024/106 r 8(a)) |
| r 31.6 | Standard disclosure: the three categories | formalised |
| r 31.7 | Duty of search | formalised: when the duty attaches (1), statement of categories not searched (3); (2) factors structural |
| r 31.8 | Control | formalised |
| r 31.9 | Copies | formalised |
| r 31.10 | Procedure for standard disclosure (list, disclosure statement) | formalised: (2)–(8); (9) structural |
| r 31.11 | Continuing duty | formalised (when the duty to notify arises); "immediately" structural |
| r 31.12 | Specific disclosure or inspection | formalised: the three kinds of order (2), specific inspection only of r 31.3(2) documents (3) |
| r 31.12A | Order to request a document from any person | formalised (when the power exists) |
| r 31.13 | Disclosure in stages | formalised |
| r 31.14 | Documents referred to in statements of case etc. | formalised (right of inspection vs. application for expert reports) |
| r 31.15 | Inspection and copying: 7-day limits | formalised |
| r 31.16 | Pre-action disclosure | formalised: (2) evidence, (3) all four conditions, (4) order contents; (5) structural |
| r 31.17 | Non-party disclosure | formalised: (2), (3), (4); (5) structural |
| r 31.18 | Other powers preserved | formalised (as a separate route) |
| r 31.19 | Withholding disclosure or inspection | formalised: (1)–(5), (7); (6), (8) structural |
| r 31.20 | Inadvertent inspection of privileged documents | formalised |
| r 31.21 | Consequence of failure to disclose or permit inspection | formalised |
| r 31.22 | Collateral use of disclosed documents | formalised: (1)(a)–(c), (2), (3), (4) |
| r 31.23 | False disclosure statements (contempt) | formalised: (1); (2) omitted 1.10.2012 (S.I. 2012/2208), permission now under r 81.3(5)(b) |

**Files.** rr 31.1–31.15 are in `CPR/Part31/Main.lean`; rr 31.16–31.23 are
in `CPR/Part31/Applications.lean`, which does not import Main and
type-checks on its own.

Counts: 24 rows (rr 31.1–31.23 and r 31.12A), all formalised; seven of
them (rr 31.5, 31.7, 31.10, 31.11, 31.16, 31.17, 31.19) have individual
paragraphs that are only structural, as the table says. No rule is omitted
or revoked as a whole; r 31.3(1)(d), r 31.5(1), r 31.14(1)(e) and r 31.23(2)
are omitted paragraphs.

## Source check

The legislation.gov.uk text,
<https://www.legislation.gov.uk/uksi/1998/3132/part/31>, is up to date with all
changes in force on or before 14 December 2026 (the "outstanding changes"
box lists only r 77.1A(c) and r 77.2A, S.I. 2026/97, outside Part 31).
The justice.gov.uk page carries r 31.12A
(inserted 6.4.2026 by S.I. 2026/97), the S.I. 2024/106 changes to r 31.5
(intermediate track; "if any"; r 31.5(1) omitted) and most of the
S.I. 2026/817 gender-neutral wording (1.10.2026). Differences between the
page and legislation.gov.uk:

* [QA r31-17-5-a-r31-19-3] The page does not have the S.I. 2026/817 wording
  in r 31.17(5)(a) ("no longer in his control" for "no longer in their
  control") or r 31.19(3) ("he has a right", "that he has such a right or
  duty", "the grounds on which he claims" for "they have", "they claim"),
  substituted by S.I. 2026/817 r 10(11)(b) and r 10(12). It does apply the
  other substitutions, including r 31.17(4)(b). No change of substance.
* [QA r31-23-2] r 31.23(2) (proceedings "only (a) by the Attorney General;
  or (b) with the permission of the court") was omitted on 1.10.2012 by
  S.I. 2012/2208 r 5(b) (annotation F60), but is still on the page, without
  its paragraph brackets. The model follows legislation.gov.uk:
  `mayBringContempt` is r 31.23(1) only, and `applicationMayProceed` adds
  the r 81.3(5)(b) permission requirement (theorem `needs_permission`, in
  `Applications.lean`).
* [QA r31-5-note-justice] r 31.5 ends with the note "(The court may make an
  order requiring standard disclosure under rule 28.3 ... and under rule
  29.2 ...)", which the page does not print. It is an explanatory note; not
  modelled.
* r 31.3(1): (a)–(c) joined by "or", with (d) omitted (S.I. 2019/521); same
  substance as the page.
* [QA b3-part31] The page places the note "(Rule 35.10(4) ...)" after
  r 31.14(2), where legislation.gov.uk has it after r 31.14(1), and shows
  the omitted r 31.14(1)(e) as "(e) Revoked."
* Docstrings that paraphrase with "he"/"his" are paraphrase only; the
  S.I. 2026/817 changes are not changes of substance.

## Points in the official text

The same on both sites unless stated:

* [QA r31-5-3-5-7] r 31.5(3) requires the disclosure report "Not less than
  14 days before the first case management conference, if any," (", if
  any," inserted by S.I. 2024/106 r 8(c)); r 31.5(5) ("Not less than seven
  days before the first case management conference") and r 31.5(7) ("At
  the first or any subsequent case management conference, the court will
  decide") were not amended. Paragraphs (3) to (8) apply to every
  intermediate and multi-track claim without a personal injury claim,
  whether or not a conference is fixed, and the court may give directions
  on allocation without one (r 28.2(3), r 29.2(1)). See `Claim.firstCMC`,
  `NoCMC` and `no_cmc_discussion_duty_has_no_date`.
* [QA r31-5-note] The note at the end of r 31.5 says the court may order
  standard disclosure "under rule 28.3 which deals with directions in
  relation to cases on the fast track". Since the substitution of Part 28 by
  S.I. 2023/572 (1 October 2023) r 28.3 is "Variation of case management
  timetable"; directions are given under r 28.2, r 28.7 (fast track) and
  r 28.14 (intermediate track). The note does not mention the intermediate
  track, to which r 31.5(2) has applied since S.I. 2024/106 r 8 (6 April
  2024). Not modelled.
* [QA part31-contents] The contents table lists r 31.5 as "Disclosure
  limited to standard disclosure"; the words after "Disclosure" in the body
  heading were omitted by S.I. 2013/1974 r 13 (1 October 2013). The table
  ends at r 31.22 and has no entry for r 31.23 (inserted by S.I. 2000/221
  r 16). The table lists r 31.8 as "...in a party’s control" where the body
  heading reads "...in party’s control". justice.gov.uk lists r 31.5 as
  "Disclosure", lists r 31.23, and has "in a party’s control" in both the
  table and the heading.
* [QA r31-19-1] r 31.19(1) reads "an order permitting him to withhold
  disclosure of a document". S.I. 2026/817 r 10 replaced "he", "his" and
  "him" elsewhere in Part 31 from 1 October 2026, including "he has" and "he
  claims" in r 31.19(3) (r 10(12)), but did not amend r 31.19(1). See
  `PublicInterestApplication` in `CPR/Part31/Applications.lean`.
* [QA r31-23-heading] The heading of r 31.23 on legislation.gov.uk reads
  "False, disclosure statements", as in its transcription of S.I. 2000/221
  r 16; justice.gov.uk reads "False disclosure statements".
-/

namespace CPR
namespace Part31

open Date Part02

/-! ## r 31.1: scope -/

/-- r 31.1(2): Part 31 applies to all claims except those on the small
claims track. -/
abbrev partApplies (t : Track) : Prop := t ≠ .smallClaims

/-- Part 31 does not apply on the small claims track. -/
theorem not_small_claims : ¬ partApplies .smallClaims := by decide

/-! ## r 31.4 and r 31.8: documents and control -/

/-- r 31.8(2): the three ways a document is (or was) in a party's control. -/
structure Control where
  /-- (a) it is or was in his physical possession. -/
  physicalPossession : Bool
  /-- (b) he has or has had a right to possession of it. -/
  rightToPossession : Bool
  /-- (c) he has or has had a right to inspect or take copies of it. -/
  rightToInspectOrCopy : Bool
  deriving DecidableEq, Repr

/-- r 31.8(2): control is any of the three. -/
def Control.holds (c : Control) : Bool :=
  c.physicalPossession || c.rightToPossession || c.rightToInspectOrCopy

/-- The facts about one item, as it stands for one party in one claim. -/
structure Document where
  /-- r 31.4: "anything in which information of any description is
  recorded" (paper, electronic files, metadata, audio, ...). -/
  recordsInformation : Bool
  /-- r 31.8(2) control at the time disclosure is given. -/
  controlNow : Control
  /-- r 31.8(1)–(2) control at some earlier time ("are or have been"). -/
  controlPast : Control
  /-- r 31.6(a): a document on which the party relies. -/
  reliedOn : Bool
  /-- r 31.6(b)(i): adversely affects his own case. -/
  adverseToOwnCase : Bool
  /-- r 31.6(b)(ii): adversely affects another party's case. -/
  adverseToAnotherCase : Bool
  /-- r 31.6(b)(iii): supports another party's case. -/
  supportsAnotherCase : Bool
  /-- r 31.6(c): required to be disclosed by a relevant practice direction. -/
  requiredByPD : Bool
  /-- r 31.5(7)(d): it is reasonable to suppose the document may contain
  information enabling the party to advance its own case or damage that of
  another party, or leading to an enquiry with either consequence. -/
  trainOfInquiry : Bool
  deriving DecidableEq, Repr

namespace Document

/-- r 31.4: the item is a "document". -/
abbrev isDocument (d : Document) : Prop := d.recordsInformation = true

/-- r 31.8(1): the document "is or has been" in the party's control. -/
def everInControl (d : Document) : Bool := d.controlNow.holds || d.controlPast.holds

/-- The five heads of r 31.6, grouped into its three categories (a), (b),
(c); (b) has three limbs. -/
inductive Category where
  | reliedOn              -- r 31.6(a)
  | adverseToOwnCase      -- r 31.6(b)(i)
  | adverseToAnotherCase  -- r 31.6(b)(ii)
  | supportsAnotherCase   -- r 31.6(b)(iii)
  | requiredByPD          -- r 31.6(c)
  deriving DecidableEq, Repr

/-- Which of the three r 31.6 categories (a), (b), (c) a head belongs to. -/
def Category.letter : Category → Char
  | .reliedOn => 'a'
  | .adverseToOwnCase | .adverseToAnotherCase | .supportsAnotherCase => 'b'
  | .requiredByPD => 'c'

/-- Does the document fall under head `c` of r 31.6? -/
def inCategory (d : Document) : Category → Bool
  | .reliedOn => d.reliedOn
  | .adverseToOwnCase => d.adverseToOwnCase
  | .adverseToAnotherCase => d.adverseToAnotherCase
  | .supportsAnotherCase => d.supportsAnotherCase
  | .requiredByPD => d.requiredByPD

/-- r 31.6(b): the adverse-or-supportive category. -/
def inB (d : Document) : Bool :=
  d.adverseToOwnCase || d.adverseToAnotherCase || d.supportsAnotherCase

/-- r 31.6: the document falls within one of the categories (a), (b), (c)
(ignoring control). -/
def inStandardCategory (d : Document) : Bool :=
  d.reliedOn || d.inB || d.requiredByPD

/-- r 31.6 with r 31.4 and r 31.8: standard disclosure "requires a party to
disclose only" documents in the r 31.6 categories, and (r 31.8(1)) only
those which are or have been in his control. -/
abbrev withinStandardDisclosure (d : Document) : Prop :=
  d.isDocument ∧ d.everInControl = true ∧ d.inStandardCategory = true

/-- **r 31.6**: a document is within standard disclosure exactly when it is
a document within the party's control (now or before) and it falls within
one of the r 31.6 heads. -/
theorem withinStandardDisclosure_iff (d : Document) :
    d.withinStandardDisclosure ↔
      d.isDocument ∧ d.everInControl = true ∧ ∃ c : Category, d.inCategory c = true := by
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨h1, h2, ?_⟩
    simp only [inStandardCategory, inB, Bool.or_eq_true] at h3
    rcases h3 with (h | ((h | h) | h)) | h
    · exact ⟨.reliedOn, h⟩
    · exact ⟨.adverseToOwnCase, h⟩
    · exact ⟨.adverseToAnotherCase, h⟩
    · exact ⟨.supportsAnotherCase, h⟩
    · exact ⟨.requiredByPD, h⟩
  · rintro ⟨h1, h2, c, hc⟩
    refine ⟨h1, h2, ?_⟩
    cases c <;> simp only [inCategory] at hc <;> simp [inStandardCategory, inB, hc]

/-- **r 31.6**: every document within standard disclosure is in one of the
three categories (a), (b) or (c). -/
theorem standard_disclosure_three_categories (d : Document)
    (h : d.withinStandardDisclosure) :
    ∃ c : Category, d.inCategory c = true ∧ c.letter ∈ ['a', 'b', 'c'] := by
  obtain ⟨-, -, c, hc⟩ := (withinStandardDisclosure_iff d).mp h
  exact ⟨c, hc, by cases c <;> decide⟩

/-- **r 31.8(1)**: a document never in the party's control is outside
standard disclosure, however damaging it may be. -/
theorem not_in_control_not_disclosable (d : Document) (h : d.everInControl = false) :
    ¬ d.withinStandardDisclosure := by
  rintro ⟨-, h', -⟩; simp_all

/-- r 31.8(1): a document the party once had but has since lost or parted
with is still within standard disclosure (its loss is then explained under
r 31.10(4)(b)). -/
theorem past_control_suffices (d : Document) (hd : d.isDocument)
    (hp : d.controlPast.holds = true) (hc : d.inStandardCategory = true) :
    d.withinStandardDisclosure :=
  ⟨hd, by simp [everInControl, hp], hc⟩

/-- **r 31.6**: a document that is merely relevant background, or that
only leads to a train of inquiry, is not within standard disclosure unless
it falls within one of the categories. -/
theorem train_of_inquiry_not_enough (d : Document)
    (h1 : d.reliedOn = false) (h2 : d.inB = false) (h3 : d.requiredByPD = false) :
    ¬ d.withinStandardDisclosure := by
  rintro ⟨-, -, h⟩; simp_all [inStandardCategory]

end Document

/-! ## r 31.2: meaning of disclosure -/

/-- r 31.2: a party discloses a document by stating that it exists or has
existed. A document that once existed but has been destroyed can still be
disclosed. -/
structure DisclosureAct where
  /-- The party states that the document exists or has existed. -/
  statesExistence : Bool
  /-- Whether the document still exists (irrelevant to disclosure). -/
  stillExists : Bool
  deriving DecidableEq, Repr

abbrev DisclosureAct.isDisclosure (a : DisclosureAct) : Prop := a.statesExistence = true

/-- r 31.2: whether the document still exists does not matter. -/
theorem disclosure_of_destroyed (a : DisclosureAct) (h : a.statesExistence = true) :
    ({ a with stillExists := false } : DisclosureAct).isDisclosure := h

/-! ## r 31.9: copies -/

/-- r 31.4 "copy" and r 31.9: a copy of a document already disclosed. -/
structure Copy where
  /-- r 31.9(2): the copy bears a modification, obliteration or other
  marking or feature. -/
  marked : Bool
  /-- r 31.9(2): the party intends to rely on the marking or feature. -/
  markingReliedOn : Bool
  /-- r 31.9(2): the marking or feature adversely affects his own case or
  another party's case, or supports another party's case. -/
  markingAdverseOrSupportive : Bool
  deriving DecidableEq, Repr

/-- r 31.9: a copy must be disclosed separately only if it is treated as a
separate document under r 31.9(2); otherwise r 31.9(1) says no more than one
copy need be disclosed. -/
abbrev Copy.separateDocument (c : Copy) : Prop :=
  c.marked = true ∧ (c.markingReliedOn = true ∨ c.markingAdverseOrSupportive = true)

/-- r 31.9(1): a clean copy never needs separate disclosure. -/
theorem clean_copy_not_separate (c : Copy) (h : c.marked = false) : ¬ c.separateDocument := by
  rintro ⟨h', -⟩; simp_all

/-! ## r 31.3: right of inspection -/

/-- The facts about a document that has been disclosed, for inspection. -/
structure Disclosed where
  doc : Document
  /-- r 31.3(1)(b), r 31.19: the disclosing party has a right or a duty to
  withhold inspection (privilege, public interest immunity, ...). -/
  rightOrDutyToWithhold : Bool
  /-- r 31.3(2)(a): the disclosing party considers inspection of the
  category or class to which the document belongs would be
  disproportionate to the issues in the case. -/
  consideredDisproportionate : Bool
  /-- r 31.3(2)(b): the disclosing party has stated in its disclosure
  statement that inspection will not be permitted on that ground. -/
  statedInDisclosureStatement : Bool
  /-- r 31.12(3): an order for specific inspection of the document. -/
  specificInspectionOrdered : Bool
  deriving DecidableEq, Repr

namespace Disclosed

/-- r 31.3(2): the proportionality exception.

Modelling choice: the exception is read as available only where (i) the
document was disclosed within r 31.6(b), (ii) the party considers
inspection disproportionate, and (iii) it has said so in its disclosure
statement, as r 31.3(2)(b) requires; and an order for specific inspection
under r 31.12(3) displaces it. -/
abbrev proportionalityException (x : Disclosed) : Prop :=
  x.doc.inB = true ∧ x.consideredDisproportionate = true
    ∧ x.statedInDisclosureStatement = true ∧ x.specificInspectionOrdered = false

/-- r 31.3(1): the receiving party has a right to inspect a disclosed
document except where (a) it is no longer in the disclosing party's
control, (b) the party has a right or duty to withhold inspection, or (c)
r 31.3(2) applies. -/
abbrev rightToInspect (x : Disclosed) : Prop :=
  x.doc.controlNow.holds = true ∧ x.rightOrDutyToWithhold = false
    ∧ ¬ x.proportionalityException

/-- **r 31.3**: the right to inspect fails only for one of the three
reasons in r 31.3(1)(a)–(c). -/
theorem no_inspection_reasons (x : Disclosed) (h : ¬ x.rightToInspect) :
    x.doc.controlNow.holds = false ∨ x.rightOrDutyToWithhold = true
      ∨ x.proportionalityException := by
  by_cases h1 : x.doc.controlNow.holds = true
  · by_cases h2 : x.rightOrDutyToWithhold = true
    · exact .inr (.inl h2)
    · exact .inr (.inr (Classical.byContradiction fun h3 => h ⟨h1, by simpa using h2, h3⟩))
  · exact .inl (by simpa using h1)

/-- r 31.3(2): proportionality cannot be used to refuse inspection of a
document disclosed only because the party relies on it (r 31.6(a)). -/
theorem relied_on_not_proportionality (x : Disclosed) (h : x.doc.inB = false) :
    ¬ x.proportionalityException := by
  rintro ⟨h', -⟩; simp_all

/-- r 31.12(3): an order for specific inspection removes the
proportionality ground for refusing inspection. -/
theorem specific_inspection_overrides (x : Disclosed) (h : x.specificInspectionOrdered = true) :
    ¬ x.proportionalityException := by
  rintro ⟨-, -, -, h'⟩; simp_all

/-- r 31.3(2)(b): a party who has not said so in its disclosure statement
cannot refuse inspection on grounds of proportionality. -/
theorem must_state_proportionality (x : Disclosed) (h : x.statedInDisclosureStatement = false) :
    ¬ x.proportionalityException := by
  rintro ⟨-, -, h', -⟩; simp_all

end Disclosed

/-! ## r 31.5: disclosure in intermediate and multi-track claims -/

/-- r 31.5(3)(a)–(e): contents of the disclosure report. -/
structure DisclosureReport where
  /-- (a) briefly describes the documents that exist or may exist that are
  or may be relevant to the matters in issue. -/
  describesDocuments : Bool
  /-- (b) describes where and with whom they are or may be located. -/
  describesLocation : Bool
  /-- (c) for electronic documents, describes how they are stored. -/
  describesElectronicStorage : Bool
  /-- (d) estimates the broad range of costs of standard disclosure. -/
  estimatesCosts : Bool
  /-- (e) states which of the r 31.5(7)/(8) directions are to be sought. -/
  statesDirectionsSought : Bool
  /-- r 31.5(3): verified by a statement of truth (Part 22). -/
  verified : Bool
  deriving DecidableEq, Repr

def DisclosureReport.complete (r : DisclosureReport) : Bool :=
  r.describesDocuments && r.describesLocation && r.describesElectronicStorage
    && r.estimatesCosts && r.statesDirectionsSought && r.verified

/-- r 31.5(7)(a)–(f): the menu of disclosure orders. -/
inductive DisclosureOrder where
  /-- (a) an order dispensing with disclosure. -/
  | dispense
  /-- (b) disclosure of the documents on which a party relies, with a
  request for any specific disclosure required from any other party. -/
  | reliedOnPlusRequests
  /-- (c) disclosure on an issue by issue basis, where practicable. -/
  | issueByIssue
  /-- (d) disclosure of documents it is reasonable to suppose may help or
  damage a case or lead to an enquiry with that consequence ("train of
  inquiry"). -/
  | trainOfInquiry
  /-- (e) standard disclosure. -/
  | standard
  /-- (f) any other order the court considers appropriate. -/
  | other
  deriving DecidableEq, Repr

/-- The documents an order requires to be disclosed (before applying the
control limit), where the rule itself fixes them; `none` for (c) and (f),
whose scope depends on the terms of the order. -/
def DisclosureOrder.scope : DisclosureOrder → Option (Document → Bool)
  | .dispense => some fun _ => false
  | .reliedOnPlusRequests => some fun d => d.reliedOn
  | .issueByIssue => none
  | .trainOfInquiry => some fun d => d.trainOfInquiry
  | .standard => some fun d => d.inStandardCategory
  | .other => none

/-- r 31.5(7): an order of type (b) never requires more than standard
disclosure would. -/
theorem reliedOn_within_standard (d : Document) (h : d.reliedOn = true) :
    d.inStandardCategory = true := by
  simp [Document.inStandardCategory, h]

/-- r 31.5(7)(a): an order dispensing with disclosure requires nothing. -/
theorem dispense_requires_nothing (d : Document) :
    (DisclosureOrder.dispense.scope.map (· d)) = some false := rfl

/-- The facts about an intermediate or multi-track claim relevant to
r 31.5. -/
structure Claim where
  cal : Calendar
  track : Track
  /-- r 31.5(2): the claim includes a claim for personal injuries. -/
  includesPersonalInjury : Bool
  /-- r 31.5(2): the court has ordered that paras (3)–(8) do not apply. -/
  courtOrderedOtherwise : Bool
  /-- Date of the first case management conference.

  [QA r31-5-3-5-7] r 31.5(3) says "the first case management conference, if
  any" (words inserted by S.I. 2024/106 r 8(c)); r 31.5(5) and (7) have no
  "if any". The rule does not say what is required when no case management
  conference is fixed (see `NoCMC`). Modelling choice: `Claim` covers only
  claims in which one is fixed. -/
  firstCMC : Date
  report : DisclosureReport
  reportFiledOn : Option Date
  reportServedOn : Option Date
  /-- r 31.5(4): whether the parties have exchanged an Electronic Documents
  Questionnaire (PD 31B), and if so whether it was filed with the report.
  PD 31B is modelled in `CPR/PD/PD31B.lean`. -/
  edqExchanged : Bool
  edqFiledWithReport : Bool
  /-- r 31.5(5): date on which the parties met or spoke to seek to agree a
  disclosure proposal. -/
  discussionOn : Option Date

namespace Claim

/-- r 31.5(2): paras (3)–(8) apply to intermediate and multi-track claims,
except those including a personal injury claim, unless the court orders
otherwise. -/
abbrev r31_5Applies (c : Claim) : Prop :=
  (c.track = .intermediate ∨ c.track = .multi) ∧ c.includesPersonalInjury = false
    ∧ c.courtOrderedOtherwise = false

/-- An act on day `o` (if done) at least `n` days before the first CMC. -/
def beforeCMC (c : Claim) (n : Nat) (o : Option Date) : Bool :=
  o.any fun d => decide (atLeastDaysBefore c.cal n c.firstCMC d)

/-- r 31.5(3): the report must be filed and served "not less than 14 days
before the first case management conference", and be complete and
verified; r 31.5(4): any exchanged EDQ is filed with it.

[QA r31-5-3-5-7] Only for a claim in which a conference is fixed; for the
case with none, see `NoCMC`. -/
abbrev reportComplies (c : Claim) : Prop :=
  c.beforeCMC 14 c.reportFiledOn = true ∧ c.beforeCMC 14 c.reportServedOn = true
    ∧ c.report.complete = true ∧ (c.edqExchanged = true → c.edqFiledWithReport = true)

/-- r 31.5(5): the parties must discuss and seek to agree a proposal "not
less than seven days before the first case management conference".

Modelling choice: the further occasions the court may direct under
r 31.5(5) are not modelled; only the mandatory pre-CMC discussion is.

[QA r31-5-3-5-7] Unlike r 31.5(3), paragraph (5) is not qualified by "if
any"; where no conference is fixed the duty has no date (`NoCMC`). -/
abbrev discussionComplies (c : Claim) : Prop := c.beforeCMC 7 c.discussionOn = true

/-- The 14 days are clear days (r 2.8(3)) and, being more than 5, include
weekends (r 2.8(4)): the report is in time iff it is filed on or before the
15th day before the CMC. -/
theorem report_filed_in_time_iff (c : Claim) (f : Date) (h : c.reportFiledOn = some f) :
    c.beforeCMC 14 c.reportFiledOn = true ↔ f.num + 15 ≤ c.firstCMC.num := by
  simp only [beforeCMC, h, Option.any_some, decide_eq_true_eq]
  exact atLeastDaysBefore_long c.cal (by decide) _ _

/-- r 31.5(5): the discussion is in time iff it takes place on or before
the 8th day before the CMC. -/
theorem discussion_in_time_iff (c : Claim) (d : Date) (h : c.discussionOn = some d) :
    c.discussionComplies ↔ d.num + 8 ≤ c.firstCMC.num := by
  simp only [discussionComplies, beforeCMC, h, Option.any_some, decide_eq_true_eq]
  exact atLeastDaysBefore_long c.cal (by decide) _ _

/-- A report filed in time is filed at least a week before the last day
for the r 31.5(5) discussion. -/
theorem report_precedes_discussion_deadline (c : Claim) (f : Date)
    (h : c.reportFiledOn = some f) (hc : c.beforeCMC 14 c.reportFiledOn = true) :
    f.num + 7 ≤ c.firstCMC.num - 8 := by
  have := (report_filed_in_time_iff c f h).mp hc; omega

/-- r 31.5(2): r 31.5(3)–(8) do not apply to a claim which includes a claim
for personal injuries. -/
theorem r31_5_not_PI (c : Claim) (h : c.includesPersonalInjury = true) : ¬ c.r31_5Applies := by
  rintro ⟨-, h', -⟩; simp_all

/-- r 31.5(2): r 31.5(3)–(8) do not apply to a fast track claim. -/
theorem r31_5_not_fast (c : Claim) (h : c.track = .fast) : ¬ c.r31_5Applies := by
  rintro ⟨h' | h', -, -⟩ <;> simp_all

/-- r 31.5(2): r 31.5(3)–(8) do not apply to a small claims track claim
(Part 31 as a whole does not apply to one, r 31.1(2)). -/
theorem r31_5_not_small (c : Claim) (h : c.track = .smallClaims) : ¬ c.r31_5Applies := by
  rintro ⟨h' | h', -, -⟩ <;> simp_all

end Claim

/-- [QA r31-5-3-5-7] r 31.5(3), (5) and (7) for a claim within r 31.5(2),
where the first case management conference may not be fixed (`firstCMC =
none`), as where the court gives directions on allocation to the
intermediate track without fixing one (r 28.2(3)). -/
structure NoCMC where
  /-- r 31.5(2): paragraphs (3) to (8) apply to the claim. -/
  r31_5Applies : Bool
  /-- The first case management conference, if one is fixed. -/
  firstCMC : Option Date
  deriving DecidableEq, Repr

namespace NoCMC

/-- r 31.5(3), with "if any": a report is due only where a conference is
fixed. -/
def reportDutyArises (c : NoCMC) : Bool := c.r31_5Applies && c.firstCMC.isSome

/-- r 31.5(5), without "if any": the duty to discuss arises whenever
paragraphs (3) to (8) apply. -/
def discussionDutyArises (c : NoCMC) : Bool := c.r31_5Applies

/-- r 31.5(5): the last day for the discussion ("not less than seven days
before", so on or before the 8th day before the conference: see
`Claim.discussion_in_time_iff`), if there is a conference to count back
from. -/
def discussionLastDay (c : NoCMC) : Option Date := c.firstCMC.map fun d => d - 8

/-- r 31.5(7): the occasion on which the court decides which disclosure
order to make, "At the first or any subsequent case management
conference". -/
def decisionOccasion (c : NoCMC) : Option Date := c.firstCMC

end NoCMC

/-- [QA r31-5-3-5-7] Where r 31.5(2) applies and no conference is fixed, the
report duty in (3) falls away ("if any"), but the duty to discuss in (5)
remains with no date by which to perform it, and (7) gives the court no
occasion on which to decide on disclosure. -/
theorem no_cmc_discussion_duty_has_no_date :
    let c : NoCMC := ⟨true, none⟩
    c.reportDutyArises = false ∧ c.discussionDutyArises = true ∧
      c.discussionLastDay = none ∧ c.decisionOccasion = none := by
  decide

/-- Where a conference is fixed (Friday 21 March 2025), all three paragraphs
have their dates: the last day for the discussion is Thursday 13 March. -/
example :
    let c : NoCMC := ⟨true, some (Date.ofYMD 2025 3 21)⟩
    c.reportDutyArises = true ∧ c.discussionLastDay = some (Date.ofYMD 2025 3 13) := by
  decide

/-- r 31.5(8): directions the court may give about how disclosure is to be
given (structural). -/
structure DisclosureDirections where
  /-- (a) what searches are to be undertaken, of where, for what, in
  respect of which time periods and by whom, and the extent of any search
  for electronically stored documents. -/
  searches : Bool
  /-- (b) whether lists of documents are required. -/
  lists : Bool
  /-- (c) how and when the disclosure statement is to be given. -/
  disclosureStatement : Bool
  /-- (d) in what format documents are to be disclosed. -/
  format : Bool
  /-- (e) what is required for documents which once existed but no longer
  exist. -/
  documentsNoLongerExisting : Bool
  /-- (f) whether disclosure is to take place in stages. -/
  staged : Bool
  deriving DecidableEq, Repr

/-- r 31.5(6): if the parties agree proposals for the scope of disclosure
and the court considers them appropriate, it may approve them without a
hearing (structural: the power exists in that case). -/
abbrev mayApproveWithoutHearing (agreed courtConsidersAppropriate : Bool) : Prop :=
  agreed = true ∧ courtConsidersAppropriate = true

/-- A first CMC on Friday 21 March 2025: the disclosure report must be
filed and served by Thursday 6 March, and the parties must discuss by
Thursday 13 March. -/
def exampleClaim (filed served discussed : Date) : Claim :=
  { cal := Calendar.englandWales, track := .multi, includesPersonalInjury := false,
    courtOrderedOtherwise := false, firstCMC := Date.ofYMD 2025 3 21,
    report := ⟨true, true, true, true, true, true⟩,
    reportFiledOn := some filed, reportServedOn := some served,
    edqExchanged := false, edqFiledWithReport := false, discussionOn := some discussed }

example : (exampleClaim (Date.ofYMD 2025 3 6) (Date.ofYMD 2025 3 6)
    (Date.ofYMD 2025 3 13)).reportComplies := by decide
example : ¬ (exampleClaim (Date.ofYMD 2025 3 7) (Date.ofYMD 2025 3 6)
    (Date.ofYMD 2025 3 13)).reportComplies := by decide
example : (exampleClaim (Date.ofYMD 2025 3 6) (Date.ofYMD 2025 3 6)
    (Date.ofYMD 2025 3 13)).discussionComplies := by decide
example : ¬ (exampleClaim (Date.ofYMD 2025 3 6) (Date.ofYMD 2025 3 6)
    (Date.ofYMD 2025 3 14)).discussionComplies := by decide
example : (exampleClaim (Date.ofYMD 2025 3 6) (Date.ofYMD 2025 3 6)
    (Date.ofYMD 2025 3 13)).r31_5Applies := by decide

/-! ## r 31.7: duty of search -/

/-- r 31.7(2): factors relevant to deciding the reasonableness of a search
(structural: recorded, not weighed). -/
structure SearchFactors where
  /-- (a) the number of documents involved. -/
  numberOfDocuments : Nat
  /-- (b) the nature and complexity of the proceedings. -/
  natureAndComplexity : String
  /-- (c) the ease and expense of retrieval of any particular document. -/
  easeAndExpenseOfRetrieval : String
  /-- (d) the significance of any document likely to be located. -/
  significance : String

/-- r 31.7(1): the duty to make a reasonable search extends to documents
falling within r 31.6(b) or (c). The rule does not mention r 31.6(a) (the
documents on which the party relies). -/
abbrev searchDutyExtendsTo (d : Document) : Prop :=
  d.inB = true ∨ d.requiredByPD = true

/-- r 31.7(3): what the disclosure statement says about the search. -/
structure SearchStatement where
  /-- The party has not searched for a category or class of document on
  the ground that to do so would be unreasonable. -/
  categoryNotSearched : Bool
  /-- He states this in his disclosure statement. -/
  statedInDisclosureStatement : Bool
  /-- He identifies the category or class. -/
  categoryIdentified : Bool
  deriving DecidableEq, Repr

abbrev SearchStatement.complies (s : SearchStatement) : Prop :=
  s.categoryNotSearched = true →
    s.statedInDisclosureStatement = true ∧ s.categoryIdentified = true

/-! ## r 31.10: procedure for standard disclosure -/

/-- r 31.10(2)–(5): the list of documents. -/
structure ListOfDocuments where
  /-- (2) in the relevant practice form (N265). -/
  inPracticeForm : Bool
  /-- (3) identifies the documents in a convenient order and manner and as
  concisely as possible. -/
  convenientAndConcise : Bool
  /-- (4)(a) indicates documents for which a right or duty to withhold
  inspection is claimed. -/
  indicatesWithheld : Bool
  /-- (4)(b)(i) indicates documents no longer in the party's control. -/
  indicatesNoLongerInControl : Bool
  /-- (4)(b)(ii) states what has happened to those documents. -/
  statesWhatHappened : Bool
  deriving DecidableEq, Repr

def ListOfDocuments.complete (l : ListOfDocuments) : Bool :=
  l.inPracticeForm && l.convenientAndConcise && l.indicatesWithheld
    && l.indicatesNoLongerInControl && l.statesWhatHappened

/-- r 31.10(6)–(7): the disclosure statement. -/
structure DisclosureStatement where
  /-- (6)(a) sets out the extent of the search made. -/
  setsOutSearch : Bool
  /-- (6)(b) certifies that the maker understands the duty to disclose. -/
  certifiesUnderstanding : Bool
  /-- (6)(c) certifies that to the best of his knowledge he has carried out
  that duty. -/
  certifiesCompliance : Bool
  /-- (7) where the party is a company, firm, association or other
  organisation: identifies the person making the statement. -/
  identifiesMaker : Bool
  /-- (7) and explains why he is the appropriate person to make it. -/
  explainsWhyAppropriate : Bool
  /-- (9) made by a person who is not a party, where permitted by a
  practice direction (structural). -/
  byNonPartyUnderPD : Bool
  deriving DecidableEq, Repr

def DisclosureStatement.complete (s : DisclosureStatement) (organisation : Bool) : Bool :=
  s.setsOutSearch && s.certifiesUnderstanding && s.certifiesCompliance
    && (!organisation || (s.identifiesMaker && s.explainsWhyAppropriate))

/-- How a party gave standard disclosure. -/
structure StandardDisclosure where
  organisation : Bool
  /-- (8)(a) the parties agreed in writing to disclose without a list. -/
  agreedNoList : Bool
  /-- (8)(b) the parties agreed in writing to disclose without a
  disclosure statement. -/
  agreedNoStatement : Bool
  list : Option ListOfDocuments
  statement : Option DisclosureStatement
  deriving DecidableEq, Repr

/-- r 31.10: a party gives standard disclosure properly when it serves a
complete list (unless dispensed with by written agreement) containing a
complete disclosure statement (unless likewise dispensed with).

Modelling choice: r 31.10(5) puts the statement inside the list; where the
parties have agreed to dispense with the list but not the statement, the
statement is treated as given separately. -/
abbrev StandardDisclosure.complies (s : StandardDisclosure) : Prop :=
  (s.agreedNoList = true ∨ s.list.any (·.complete) = true)
    ∧ (s.agreedNoStatement = true ∨ s.statement.any (·.complete s.organisation) = true)

/-- r 31.10(8): if the parties have agreed in writing to dispense with
both list and statement, nothing more is required by r 31.10. -/
theorem agreed_dispense_complies (s : StandardDisclosure)
    (h1 : s.agreedNoList = true) (h2 : s.agreedNoStatement = true) : s.complies :=
  ⟨.inl h1, .inl h2⟩

/-- r 31.10(7): a company's disclosure statement that does not identify
its maker is defective. -/
theorem organisation_must_identify_maker (s : DisclosureStatement)
    (h : s.identifiesMaker = false) : s.complete true = false := by
  simp [DisclosureStatement.complete, h]

/-! ## r 31.11: continuing duty -/

/-- r 31.11: the duty of disclosure continues until the proceedings are
concluded; if documents to which the duty extends come to a party's notice
at any time during the proceedings, he must immediately notify every other
party. -/
structure Proceedings where
  /-- When the list of documents was served (if it has been). -/
  listServedOn : Option Date
  /-- When the proceedings were concluded (if they have been). -/
  concludedOn : Option Date
  deriving DecidableEq, Repr

/-- Whether the proceedings are still running on day `t`. -/
def Proceedings.continuing (p : Proceedings) (t : Date) : Bool :=
  p.concludedOn.all (t.num < ·.num)

/-- r 31.11(2): a document within the duty that comes to the party's notice
on day `t` must be notified to every other party.

Modelling choice: "immediately" is structural (no fixed number of days). -/
abbrev mustNotify (p : Proceedings) (d : Document) (t : Date) : Prop :=
  d.withinStandardDisclosure ∧ p.continuing t = true

/-- **r 31.11**: serving the list does not end the duty: a document coming
to notice afterwards must still be notified while the proceedings
continue. -/
theorem duty_survives_list (p : Proceedings) (d : Document) (t l : Date)
    (_hl : p.listServedOn = some l) (_ht : l.num < t.num)
    (hd : d.withinStandardDisclosure) (hc : p.concludedOn = none) :
    mustNotify p d t :=
  ⟨hd, by simp [Proceedings.continuing, hc]⟩

/-- r 31.11(1): once the proceedings have concluded, there is no duty. -/
theorem no_duty_after_conclusion (p : Proceedings) (d : Document) (t e : Date)
    (he : p.concludedOn = some e) (ht : e.num ≤ t.num) : ¬ mustNotify p d t := by
  rintro ⟨-, h⟩
  simp [Proceedings.continuing, he] at h; omega

/-! ## r 31.12, r 31.12A, r 31.13: specific disclosure, requests, stages -/

/-- r 31.12(2): an order for specific disclosure requires a party to do
one or more of these. -/
inductive SpecificDisclosure where
  /-- (a) disclose documents or classes of documents specified. -/
  | discloseSpecified
  /-- (b) carry out a search to the extent stated. -/
  | search
  /-- (c) disclose any documents located as a result of that search. -/
  | discloseFound
  deriving DecidableEq, Repr

/-- r 31.12(3): an order for specific inspection may be made only for a
document which the disclosing party has declined to produce under
r 31.3(2) (proportionality). -/
abbrev maySpecificInspection (x : Disclosed) : Prop :=
  x.doc.inB = true ∧ x.consideredDisproportionate = true
    ∧ x.statedInDisclosureStatement = true

/-- r 31.12(3): specific inspection is never available for a document
which the party never withheld on grounds of proportionality. -/
theorem specific_inspection_needs_31_3_2 (x : Disclosed)
    (h : x.statedInDisclosureStatement = false) : ¬ maySpecificInspection x := by
  rintro ⟨-, -, h'⟩; simp_all

/-- r 31.12A: the court may order a party to request any person to produce
a document for disclosure and inspection where the document may support or
adversely affect the case of any party.

Modelling choice: r 31.12A is read as requiring that the document "may"
support or adversely affect a case, a lower threshold than r 31.17(3)(a)'s
"likely to". -/
abbrev mayOrderRequestToProduce (maySupportOrAffectAnyCase : Bool) : Prop :=
  maySupportOrAffectAnyCase = true

/-- r 31.13: disclosure or inspection may take place in stages where the
parties agree in writing or the court directs. -/
abbrev mayBeStaged (agreedInWriting courtDirects : Bool) : Prop :=
  agreedInWriting = true ∨ courtDirects = true

/-! ## r 31.14 and r 31.15: documents referred to; inspection and copying -/

/-- Where a document is mentioned (r 31.14). -/
inductive MentionedIn where
  | statementOfCase    -- r 31.14(1)(a)
  | witnessStatement   -- r 31.14(1)(b)
  | witnessSummary     -- r 31.14(1)(c)
  | affidavit          -- r 31.14(1)(d) ((e) revoked)
  | expertReport       -- r 31.14(2)
  deriving DecidableEq, Repr

/-- r 31.14(1): a party may inspect (as of right) a document mentioned in a
statement of case, witness statement, witness summary or affidavit. -/
def MentionedIn.inspectableAsOfRight : MentionedIn → Bool
  | .expertReport => false
  | _ => true

/-- r 31.14(2): for a document mentioned in an expert's report and not
already disclosed, a party may only apply for an order (subject to
r 35.10(4)). -/
theorem expert_report_needs_application :
    MentionedIn.expertReport.inspectableAsOfRight = false := rfl

/-- r 31.15: a request to inspect and (optionally) for a copy. -/
structure InspectionRequest where
  cal : Calendar
  /-- (a) written notice of the wish to inspect, and its date of receipt. -/
  noticeReceived : Date
  /-- (b) when inspection was permitted. -/
  inspectionPermittedOn : Option Date
  /-- (c) a request for a copy, with an undertaking to pay reasonable
  copying costs: the date the request was received. -/
  copyRequestReceived : Option Date
  undertakingToPay : Bool
  copySuppliedOn : Option Date

namespace InspectionRequest

/-- r 31.15(b): inspection must be permitted not more than 7 days after
the date on which the notice was received. -/
abbrev inspectionInTime (r : InspectionRequest) : Prop :=
  r.inspectionPermittedOn.any (fun d => decide (withinDaysAfter r.cal 7 r.noticeReceived d)) = true

/-- r 31.15(c): the duty to supply a copy arises only on a request
accompanied by an undertaking to pay reasonable copying costs. -/
abbrev copyDutyArises (r : InspectionRequest) : Prop :=
  r.copyRequestReceived.isSome = true ∧ r.undertakingToPay = true

/-- r 31.15(c): the copy must be supplied not more than 7 days after the
request was received. -/
abbrev copyInTime (r : InspectionRequest) : Prop :=
  match r.copyRequestReceived, r.copySuppliedOn with
  | some q, some s => withinDaysAfter r.cal 7 q s
  | _, _ => False

/-- r 31.15(b): inspection is in time iff on or within 7 calendar days
after receipt of the notice (weekends count, r 2.8(4)). -/
theorem inspectionInTime_iff (r : InspectionRequest) (d : Date)
    (h : r.inspectionPermittedOn = some d) :
    r.inspectionInTime ↔ r.noticeReceived.num ≤ d.num ∧ d.num ≤ r.noticeReceived.num + 7 := by
  simp only [inspectionInTime, h, Option.any_some, decide_eq_true_eq]
  exact withinDaysAfter_long r.cal (by decide) _ _

end InspectionRequest

/-- Notice received Wednesday 2 April 2025: inspection is due by Wednesday
9 April, Easter falling later. -/
example : (InspectionRequest.mk Calendar.englandWales (Date.ofYMD 2025 4 2)
    (some (Date.ofYMD 2025 4 9)) none false none).inspectionInTime := by decide
example : ¬ (InspectionRequest.mk Calendar.englandWales (Date.ofYMD 2025 4 2)
    (some (Date.ofYMD 2025 4 10)) none false none).inspectionInTime := by decide

/-! ## Worked examples -/

/-- A damaging email in the party's own inbox is within standard
disclosure; the same email never held by the party is not. -/
def damagingEmail (held : Bool) : Document :=
  { recordsInformation := true, controlNow := ⟨held, false, false⟩,
    controlPast := ⟨false, false, false⟩, reliedOn := false,
    adverseToOwnCase := true, adverseToAnotherCase := false,
    supportsAnotherCase := false, requiredByPD := false, trainOfInquiry := false }

example : (damagingEmail true).withinStandardDisclosure := by decide
example : ¬ (damagingEmail false).withinStandardDisclosure := by decide

/-- A privileged document is disclosed but inspection is withheld. -/
example : ¬ (Disclosed.mk (damagingEmail true) true false false false).rightToInspect := by
  decide
example : (Disclosed.mk (damagingEmail true) false false false false).rightToInspect := by
  decide

end Part31
end CPR
