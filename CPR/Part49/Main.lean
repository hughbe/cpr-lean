import CPR.Basic.Date

/-!
# CPR Part 49: Specific Proceedings

Source: <https://www.legislation.gov.uk/uksi/1998/3132/rule/49.1> (revised text up to
date to 14 December 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part49>
(page "Updated: Saturday, 1 October 2022"). The practice directions are those listed under
Part 49 on the rules index
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules>.

Part 49 consists of a single rule, headed "Practice directions for specific
proceedings".

| Rule | Subject | Status |
|---|---|---|
| r 49.1 | Practice directions apply to the proceedings they describe and may modify or disapply any provision of the Rules in connection with them | formalised (the PDs' own contents are abstract here; PDs 49A–49H are modelled in `CPR/PD/PD49A.lean` to `CPR/PD/PD49H.lean`) |

Counts: 1 formalised, 0 partial, 0 structural, 0 omitted.

History (legislation.gov.uk annotations): Part 49 was substituted with effect
from 1 October 2022 by S.I. 2022/783, r 1(1), Sch 2; the words "and may modify
or disapply any provision of these Rules in connection with those
proceedings" were inserted in r 49.1 with effect from 6 April 2025 by
S.I. 2025/106, rr 1(1), 11. The justice.gov.uk page carries the inserted
words although its "Updated" date is earlier.

The model is abstract over the type `P` of proceedings and the type `R` of
provisions of the Rules: Part 49 says nothing about either beyond what a
practice direction does to them.

## Source check

As at 14 December 2026,
<https://www.legislation.gov.uk/uksi/1998/3132/part/49> states that it is
"up to date with all changes known to be in force on or before 14 December
2026"; its "outstanding changes" box lists only rr 77.1A(c) and 77.2A,
S.I. 2026/97, which are not in Part 49. The text of r 49.1 is the same on
both sites, and it has not been amended since S.I. 2025/106 (6 April 2025).
There is one difference:

* Part heading [QA part49-heading]: legislation.gov.uk (and Sch 2 to
  S.I. 2022/783 as made) heads the Part "SPECIFIC PROCEEDINGS"; the
  justice.gov.uk page reads "PART 49 – SPECIALIST PROCEEDINGS" and the rules
  index "Part 49 – Specialist Proceedings", the heading used before
  1 October 2022. The title above follows the instrument.

The list of Part 49 practice directions (`SpecialistPD`) matches the rules
index as at 14 December 2026: PDs 49A–49H.
-/

namespace CPR
namespace Part49

open Date

/-! ## The practice directions made under r 49.1 -/

/-- The practice directions listed under Part 49 on the rules index. -/
inductive SpecialistPD
  /-- PD 49A: Applications under the Companies Acts and related legislation. -/
  | pd49A
  /-- PD 49B: Mesothelioma claims. -/
  | pd49B
  /-- PD 49C: Consumer Credit Act 2006: unfair relationships. -/
  | pd49C
  /-- PD 49D: Claims for the recovery of taxes and duties. -/
  | pd49D
  /-- PD 49E: Alternative procedure for claims. -/
  | pd49E
  /-- PD 49F: Pre-Action Protocol for Low Value Personal Injury Claims in Road
  Traffic Accidents and Low Value Personal Injury (Employers' Liability and
  Public Liability) Claims: Stage 3 procedure. -/
  | pd49F
  /-- PD 49G: Applications under Part III of the Family Law Reform Act 1969
  for use of scientific tests to determine parentage. -/
  | pd49G
  /-- PD 49H: Enforcement of consumer protection law. -/
  | pd49H
  deriving DecidableEq, Repr

namespace SpecialistPD

def all : List SpecialistPD := [pd49A, pd49B, pd49C, pd49D, pd49E, pd49F, pd49G, pd49H]

theorem mem_all (p : SpecialistPD) : p ∈ all := by cases p <;> decide

theorem all_length : all.length = 8 := rfl

/-- The kind of proceedings each practice direction describes (r 49.1:
"proceedings of the types described in them"), as given by its title.

The title of PD 49C names the Consumer Credit Act 2006 and unfair
relationships, but para 1.1 defines "the Act" as the Consumer Credit Act
1974 and para 3.1 applies the practice direction to claims under many
sections of that Act, of which only ss 140A–140C concern unfair
relationships [QA pd49c-title]. PD 49C is modelled in
`CPR/PD/PD49C.lean`. -/
def subject : SpecialistPD → String
  | pd49A => "Applications under the Companies Acts and related legislation"
  | pd49B => "Mesothelioma claims"
  | pd49C => "Consumer Credit Act 2006: unfair relationships"
  | pd49D => "Claims for the recovery of taxes and duties"
  | pd49E => "Alternative procedure for claims"
  | pd49F => "Low value personal injury (RTA, EL and PL) claims: Stage 3 procedure"
  | pd49G => "Family Law Reform Act 1969 Part III: scientific tests of parentage"
  | pd49H => "Enforcement of consumer protection law"

/-- A commencement date stated against the practice direction on the rules
index ("comes into force 6 April 2025" for PD 49H); `none` where the index
states none. -/
def statedCommencement : SpecialistPD → Option Date
  | pd49H => some (ofYMD 2025 4 6)
  | _ => none

end SpecialistPD

/-! ## r 49.1 -/

/-- Date from which Part 49 in its present form has effect (substituted by
S.I. 2022/783). -/
def part49Substituted : Date := ofYMD 2022 10 1

/-- Date from which r 49.1 has contained the words "and may modify or
disapply any provision of these Rules" (S.I. 2025/106). -/
def modifyOrDisapplyFrom : Date := ofYMD 2025 4 6

/-- What a practice direction does to one provision of the Rules in the
proceedings it covers. -/
inductive Effect
  | unchanged
  | modified
  | disapplied
  deriving DecidableEq, Repr

namespace Effect

/-- Ordering by strength: unchanged < modified < disapplied. -/
def rank : Effect → Nat
  | unchanged => 0
  | modified => 1
  | disapplied => 2

/-- The stronger of two effects. -/
def join (a b : Effect) : Effect := if a.rank ≤ b.rank then b else a

end Effect

/-- A practice direction made under r 49.1, abstract over proceedings `P`
and provisions of the Rules `R`. -/
structure PracticeDirection (P R : Type) where
  pd : SpecialistPD
  /-- r 49.1: whether the proceedings are "of the types described in" the
  practice direction. -/
  describes : P → Bool
  /-- What the practice direction provides for each provision of the Rules,
  in connection with the proceedings it describes. -/
  provides : R → Effect

namespace PracticeDirection

variable {P R : Type}

/-- r 49.1: the practice direction applies to proceedings of the types it
describes. -/
abbrev appliesTo (pd : PracticeDirection P R) (p : P) : Prop := pd.describes p = true

/-- r 49.1: the effect on provision `r` in proceedings `p` on date `d`.

The practice direction has effect only in proceedings it describes, and
(under r 49.1 itself) only from 6 April 2025, when the power to modify or
disapply provisions of the Rules was added.

Modelling choice: before 6 April 2025 r 49.1 conferred no power to modify or
disapply the Rules, so any such provision in a Part 49 practice direction is
treated as having no effect *under r 49.1*. Whether some other source (e.g.
a rule in another Part referring to the practice direction) gave it effect
is not modelled. -/
def effectOn (pd : PracticeDirection P R) (d : Date) (p : P) (r : R) : Effect :=
  if pd.describes p = true ∧ modifyOrDisapplyFrom ≤ d then pd.provides r else .unchanged

/-- A Part 49 practice direction does nothing to the Rules in proceedings of
a type it does not describe. -/
theorem effectOn_not_described (pd : PracticeDirection P R) (d : Date) (p : P) (r : R)
    (h : pd.describes p = false) : pd.effectOn d p r = .unchanged := by
  simp [effectOn, h]

/-- Before 6 April 2025, r 49.1 gave a practice direction no power to modify
or disapply a rule. -/
theorem effectOn_before_power (pd : PracticeDirection P R) (d : Date) (p : P) (r : R)
    (h : d < modifyOrDisapplyFrom) : pd.effectOn d p r = .unchanged := by
  have : ¬ modifyOrDisapplyFrom ≤ d := by
    rw [Date.lt_iff] at h; rw [Date.le_iff]; omega
  simp [effectOn, this]

/-- From 6 April 2025, in proceedings it describes, the practice direction's
provision for a rule takes effect as written. -/
theorem effectOn_described (pd : PracticeDirection P R) (d : Date) (p : P) (r : R)
    (hp : pd.describes p = true) (hd : modifyOrDisapplyFrom ≤ d) :
    pd.effectOn d p r = pd.provides r := by
  simp [effectOn, hp, hd]

end PracticeDirection

/-- The combined effect of several Part 49 practice directions on one
provision.

Modelling choice: r 49.1 does not say what happens where two practice
directions describe the same proceedings; the model takes the strongest effect
(disapplication beats modification beats no change). -/
def combinedEffect {P R : Type} (pds : List (PracticeDirection P R)) (d : Date) (p : P)
    (r : R) : Effect :=
  pds.foldl (fun e pd => e.join (pd.effectOn d p r)) .unchanged

/-- r 49.1: a provision of the Rules applies (possibly as modified) unless an
applicable Part 49 practice direction disapplies it. -/
abbrev ruleApplies {P R : Type} (pds : List (PracticeDirection P R)) (d : Date) (p : P)
    (r : R) : Prop :=
  combinedEffect pds d p r ≠ .disapplied

/-- Helper: folding `join` over effects that are all `unchanged` leaves the
accumulator unchanged. -/
theorem foldl_join_unchanged {P R : Type} (pds : List (PracticeDirection P R)) (d : Date)
    (p : P) (r : R) (e : Effect)
    (h : ∀ pd ∈ pds, pd.effectOn d p r = .unchanged) :
    pds.foldl (fun e pd => e.join (pd.effectOn d p r)) e = e := by
  induction pds generalizing e with
  | nil => rfl
  | cons pd pds ih =>
    simp only [List.foldl_cons]
    have h1 : pd.effectOn d p r = .unchanged := h pd (List.mem_cons_self ..)
    rw [h1]
    have h2 : e.join .unchanged = e := by cases e <;> rfl
    rw [h2]
    exact ih e (fun q hq => h q (List.mem_cons_of_mem _ hq))

/-- In proceedings that no Part 49 practice direction describes, every
provision of the Rules applies unmodified. -/
theorem combined_unchanged_of_none_describes {P R : Type} (pds : List (PracticeDirection P R))
    (d : Date) (p : P) (r : R) (h : ∀ pd ∈ pds, pd.describes p = false) :
    combinedEffect pds d p r = .unchanged :=
  foldl_join_unchanged pds d p r .unchanged
    (fun pd hpd => pd.effectOn_not_described d p r (h pd hpd))

/-- Before 6 April 2025 no Part 49 practice direction could disapply a rule
under r 49.1. -/
theorem ruleApplies_before_power {P R : Type} (pds : List (PracticeDirection P R))
    (d : Date) (p : P) (r : R) (h : d < modifyOrDisapplyFrom) : ruleApplies pds d p r := by
  have : combinedEffect pds d p r = .unchanged :=
    foldl_join_unchanged pds d p r .unchanged
      (fun pd _ => pd.effectOn_before_power d p r h)
  simp [ruleApplies, this]

/-! ## Examples -/

/-- PD 49H came into force on the same day as the power in r 49.1 to modify
or disapply the Rules. -/
example : SpecialistPD.pd49H.statedCommencement = some modifyOrDisapplyFrom := rfl

/-- Part 49 in its present form predates the modification power. -/
example : part49Substituted < modifyOrDisapplyFrom := by decide

/-- An illustration in which proceedings are numbered and provisions are rule
numbers as strings: a PD 49B-style direction covering proceeding `1` that
disapplies "r X". -/
def toyPD : PracticeDirection Nat String :=
  ⟨.pd49B, fun p => p == 1, fun r => if r == "r X" then .disapplied else .unchanged⟩

example : ¬ ruleApplies [toyPD] (ofYMD 2026 12 14) 1 "r X" := by decide
example : ruleApplies [toyPD] (ofYMD 2026 12 14) 2 "r X" := by decide
example : ruleApplies [toyPD] (ofYMD 2024 12 14) 1 "r X" := by decide

end Part49
end CPR
