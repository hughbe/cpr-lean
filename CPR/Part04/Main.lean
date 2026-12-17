/-!
# CPR Part 4: forms

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/4>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part04>,
page "Updated: Thursday, 6 April 2023". The Part consists of a single rule,
printed on the page as "4." with paragraphs (1)–(7) (cited here as r 4.1).

| Rule | Title | Status |
|---|---|---|
| 4.1(1) | "Forms" includes model orders | formalised |
| 4.1(2) | Approved forms must be used | formalised |
| 4.1(3) | Other published forms may be used as appropriate | formalised |
| 4.1(4) | Variation required by the circumstances | formalised |
| 4.1(5) | No variation leaving out information or guidance (except model orders) | formalised |
| 4.1(6) | "Royal Arms" forms must bear a replica of the Royal Arms | formalised |
| 4.1(7) | Paper copies on request | formalised |

## Source check

On 14 Dec 2026 <https://www.legislation.gov.uk/uksi/1998/3132/part/4> was
"up to date with all changes known to be in force on or before 14 December
2026"; the only outstanding changes it listed were rr 77.1A(c) and 77.2A,
S.I. 2026/97. That text and the justice.gov.uk page have no differences of
substance. legislation.gov.uk prints the Part as a single rule "4" and its
annotations cite "rule 4(1)" etc.; this file keeps the citation "r 4.1(n)".
Paragraph (1) ("forms" includes model orders) and the last sentence of (5)
(no bar on varying model orders) were inserted, and the old (1)–(6)
renumbered (2)–(7), by S.I. 2025/106 (6 Apr 2025); the justice.gov.uk page
already shows this.
-/

namespace CPR
namespace Part04

/-- r 4.1(1)–(3): a form. "Forms" includes model orders (r 4.1(1)). -/
structure Form where
  /-- r 4.1(2): approved by the Civil Procedure Rule Committee. -/
  approvedByCPRC : Bool
  /-- Published online by HMCTS (for downloading, printing or other use) or
  incorporated in an online process specified by the Rules. -/
  publishedByHMCTS : Bool
  /-- r 4.1(1), (5): the form is a model order. -/
  isModelOrder : Bool
  /-- r 4.1(6): the form bears the words "Royal Arms". -/
  marksRoyalArms : Bool
  deriving DecidableEq, Repr

/-- How a document was produced for a particular case. -/
structure Production where
  /-- The form (if any) used. -/
  form : Option Form
  /-- Whether the form was varied. -/
  varied : Bool
  /-- r 4.1(4): the variation is required by the circumstances of the case. -/
  variationRequiredByCircumstances : Bool
  /-- r 4.1(5): the variation leaves out information or guidance the form
  contains. -/
  omitsInformationOrGuidance : Bool
  /-- r 4.1(6): a replica of the Royal Arms appears at the head of the first
  page. -/
  royalArmsReplicaAtHead : Bool
  deriving DecidableEq, Repr

/-- r 4.1(2): approved forms must be used "in the cases to which they apply".
`approvedFormApplies` says whether an approved form applies to this case. -/
abbrev mustUseApprovedForm (approvedFormApplies : Bool) (p : Production) : Prop :=
  approvedFormApplies = true →
    ∃ f, p.form = some f ∧ f.approvedByCPRC = true ∧ f.publishedByHMCTS = true

/-- r 4.1(3): a form may be used (as appropriate) if it is approved, or if
it is published by HMCTS though not approved.

Modelling choice: "as appropriate" is a matter of judgment and is not
modelled; any HMCTS-published form is treated as usable. -/
abbrev Form.mayBeUsed (f : Form) : Prop :=
  f.publishedByHMCTS = true

/-- r 4.1(4)–(5): whether any variation of the form is permitted. -/
abbrev variationPermitted (p : Production) : Prop :=
  p.varied = true →
    p.variationRequiredByCircumstances = true
      ∧ (p.omitsInformationOrGuidance = true → ∃ f, p.form = some f ∧ f.isModelOrder = true)

/-- r 4.1(6): Royal Arms requirement. -/
abbrev royalArmsOk (p : Production) : Prop :=
  ∀ f, p.form = some f → f.marksRoyalArms = true → p.royalArmsReplicaAtHead = true

/-- Overall compliance of a document with Part 4: the mandatory provisions
r 4.1(2), (4)–(5) and (6). r 4.1(3) is permissive ("may be used as
appropriate") and forbids nothing, so where no approved form applies a
document produced without a form, or on a form that is not published by
HMCTS, does not contravene Part 4. -/
abbrev compliant (approvedFormApplies : Bool) (p : Production) : Prop :=
  mustUseApprovedForm approvedFormApplies p
    ∧ variationPermitted p ∧ royalArmsOk p

/-- r 4.1(7): the court must supply a paper copy of a form, with relevant
explanatory material, on request by a person who cannot obtain access to the
forms published online. -/
abbrev courtMustSupplyPaperCopy (requested cannotAccessOnline : Bool) : Prop :=
  requested = true ∧ cannotAccessOnline = true

/-! ## Consequences -/

/-- r 4.1(5): a form that is not a model order can never be varied so as to
leave out information or guidance, however strongly the circumstances
require it. -/
theorem no_omission_unless_model_order (b : Bool) (p : Production) (f : Form)
    (hf : p.form = some f) (hm : f.isModelOrder = false) (hv : p.varied = true)
    (ho : p.omitsInformationOrGuidance = true) : ¬ compliant b p := by
  rintro ⟨-, hvar, -⟩
  obtain ⟨g, hg, hgm⟩ := (hvar hv).2 ho
  rw [hf] at hg; cases hg; simp_all

/-- r 4.1(4): a variation not required by the circumstances is never
permitted, even for a model order. -/
theorem variation_needs_circumstances (b : Bool) (p : Production) (hv : p.varied = true)
    (hr : p.variationRequiredByCircumstances = false) : ¬ compliant b p := by
  rintro ⟨-, hvar, -⟩
  simp_all

/-- r 4.1(2): where an approved form applies, a document produced without a
form does not comply. -/
theorem must_use_form (p : Production) (h : p.form = none) : ¬ compliant true p := by
  rintro ⟨hu, -⟩
  obtain ⟨f, hf, -⟩ := hu rfl
  simp_all

/-- A model order may be varied to leave out guidance where the case
requires it. -/
example : compliant true
    { form := some ⟨true, true, true, false⟩, varied := true,
      variationRequiredByCircumstances := true, omitsInformationOrGuidance := true,
      royalArmsReplicaAtHead := false } := by
  refine ⟨fun _ => ⟨_, rfl, rfl, rfl⟩, fun _ => ⟨rfl, fun _ => ⟨_, rfl, rfl⟩⟩, ?_⟩
  intro f hf; cases hf; intro h; cases h

/-- r 4.1(2)–(3): where no approved form applies, a document produced without
using any form complies with Part 4. -/
example : compliant false
    { form := none, varied := false, variationRequiredByCircumstances := false,
      omitsInformationOrGuidance := false, royalArmsReplicaAtHead := false } := by
  refine ⟨fun h => (by cases h), fun h => (by cases h), ?_⟩
  intro f hf; cases hf

/-- A "Royal Arms" form without the replica at the head of the first page
does not comply. -/
theorem royal_arms_required (b : Bool) (p : Production) (f : Form) (hf : p.form = some f)
    (hr : f.marksRoyalArms = true) (hn : p.royalArmsReplicaAtHead = false) : ¬ compliant b p := by
  rintro ⟨-, -, hra⟩
  simp_all

end Part04
end CPR
