import CPR.Part02.Time

/-!
# CPR Part 45, Section VIII: claims for noise induced hearing loss

Sources: Part 45 on legislation.gov.uk (up to date to 14 December 2026),
compared with the justice.gov.uk Part 45 page ("Updated: Saturday, 6 April
2024"), and PD 45
Table 15 (page "Updated: Thursday, 28 March 2024"); see
`CPR/Part45/Main.lean` for URLs and the rule-status table of the whole
Part. This file type-checks on its own. As at 14 December 2026 the sources
(both sites and the PD 45 page) show no difference of substance in
Section VIII or Table 15.

| Rule / table | Status here |
|---|---|
| r 45.52 | formalised: scope (Annex E of the Disease and Illness Protocol, fast track) |
| r 45.53, Table 15 | formalised: every cell, including the printed "Maximum possible" row (proved equal to 3B + L1 + L2 + L3) |
| r 45.54 | formalised: active defendants; one set of Stage 2 costs; split admission |
| r 45.55 | formalised: preliminary issue on limitation |
| r 45.56 | omitted (revoked): omitted on 6 April 2024 by S.I. 2024/106 r 9(7) (legislation.gov.uk, 14 Dec 2026) |

**Money is in pence.**

## Points in the official text

* [QA r45-54-1] r 45.54(1) is printed "(1) ) In Table 15, the reference to
  the number of defendants is to the number of active defendants against
  whom the claimant obtains a settlement or an award of damages.", with a
  stray ")".
* [QA pd45-table15-defendants] Table 15 has columns for "1 Defendant",
  "2 Defendants" and "3 Defendants" only, and r 45.53(1) allows only "the
  fixed costs in Table 15". For four or more active defendants the table
  gives no figure (`table15_no_figure_four_defendants`).
* [QA r45-52-2] r 45.52(2) begins "Subject to rule 45.6(3)". Rule 45.6(3)
  defines "the value of the claim" "For the purposes of paragraph (2)(a)",
  and r 45.6(2) concerns "the fixed costs in Table 12 and Table 14" only.
  Table 15 has no figure that depends on damages or on the value of the
  claim, so the words have nothing to qualify in Section VIII
  (`sectionVIIIApplies`).
-/

namespace CPR
namespace Part45
namespace NIHL

open Date Part02

/-- `pounds n` is £`n` in pence. -/
def pounds (n : Nat) : Nat := n * 100

/-! ## r 45.52–45.53: scope and amount -/

/-- r 45.52(1): Section VIII applies to a noise induced hearing loss claim
that has been or should have been started under Annex E of the Pre-Action
Protocol for Disease and Illness Claims and would normally be or is
allocated to the fast track. (2): subject to r 45.6(3), or unless a rule
in Section VIII provides otherwise, the costs apply to claimants and
defendants alike.

[QA r45-52-2] r 45.6(3) defines "the value of the claim" for r 45.6(2)(a),
which applies to Tables 12 and 14. The Table 15 functions (`table15Pre`,
`table15Add`, `table15`) take the stage and the number of defendants and no
damages figure, so the model gives the same sums to claimants and
defendants. -/
abbrev sectionVIIIApplies (annexE fastTrack : Bool) : Prop := annexE = true ∧ fastTrack = true

/-- Table 15 pre-litigation stages. -/
inductive PreLitigation
  /-- 2A: liability admitted, papers not prepared to start proceedings. -/
  | s2A
  /-- 2B: liability admitted, papers prepared to start proceedings. -/
  | s2B
  /-- 3A: liability disputed, papers not prepared to start proceedings. -/
  | s3A
  /-- 3B: liability disputed, papers prepared to start proceedings. -/
  | s3B
  deriving DecidableEq, Repr

/-- Order of the pre-litigation stages. -/
def PreLitigation.toNat : PreLitigation → Nat
  | .s2A => 0
  | .s2B => 1
  | .s3A => 2
  | .s3B => 3

/-- Table 15 post-litigation stages (each adds to the earlier figures). -/
inductive Litigation
  /-- Not issued. -/
  | none
  /-- L1: on or after issue, before allocation under Part 26. -/
  | L1
  /-- L2: on or after allocation, before listing for trial. -/
  | L2
  /-- L3: on or after listing, before trial. -/
  | L3
  deriving DecidableEq, Repr

/-- Order of the post-litigation stages. -/
def Litigation.toNat : Litigation → Nat
  | .none => 0
  | .L1 => 1
  | .L2 => 2
  | .L3 => 3

/-- **Table 15, Stage A (pre-litigation)**, pence, by number of defendants
(`r 45.54(1)`: active defendants against whom the claimant obtains a
settlement or award; [QA r45-54-1] the paragraph is printed with a stray
")" after "(1)").

| | 1 defendant | 2 defendants | 3 defendants |
|---|---|---|---|
| 2A | £2,994 | £3,613 | £4,129 |
| 2B | £3,613 | £4,129 | £4,749 |
| 3A | £4,129 | £4,749 | £5,368 |
| 3B | £4,749 | £5,368 | £5,988 |

[QA pd45-table15-defendants] Modelling choice: the table has columns for
1, 2 and 3 defendants only; for any other number the result is `none` (the
table is silent). -/
def table15Pre (s : PreLitigation) (n : Nat) : Option Nat :=
  match s, n with
  | .s2A, 1 => some (pounds 2994)
  | .s2A, 2 => some (pounds 3613)
  | .s2A, 3 => some (pounds 4129)
  | .s2B, 1 => some (pounds 3613)
  | .s2B, 2 => some (pounds 4129)
  | .s2B, 3 => some (pounds 4749)
  | .s3A, 1 => some (pounds 4129)
  | .s3A, 2 => some (pounds 4749)
  | .s3A, 3 => some (pounds 5368)
  | .s3B, 1 => some (pounds 4749)
  | .s3B, 2 => some (pounds 5368)
  | .s3B, 3 => some (pounds 5988)
  | _, _ => none

/-- **Table 15, Stage B (post-litigation)**: the amount *added* for each of
L1, L2, L3, by number of defendants.

| | 1 | 2 | 3 |
|---|---|---|---|
| L1 | add £1,961 | add £2,374 | add £2,787 |
| L2 | add a further £1,961 | £2,374 | £2,787 |
| L3 | add a further £2,271 | £2,684 | £3,097 |
-/
def table15Add (l : Litigation) (n : Nat) : Option Nat :=
  match l, n with
  | .none, 1 | .none, 2 | .none, 3 => some 0
  | .L1, 1 => some (pounds 1961)
  | .L1, 2 => some (pounds 2374)
  | .L1, 3 => some (pounds 2787)
  | .L2, 1 => some (pounds 1961)
  | .L2, 2 => some (pounds 2374)
  | .L2, 3 => some (pounds 2787)
  | .L3, 1 => some (pounds 2271)
  | .L3, 2 => some (pounds 2684)
  | .L3, 3 => some (pounds 3097)
  | _, _ => none

/-- **Table 15, Stage C**: trial advocacy fee, "single fee irrespective of
value or number of defendants": £1,652. -/
def table15Advocacy : Nat := pounds 1652

/-- The printed "Maximum possible (3B+L1+L2+L3)" row: £10,942 / £12,800 / £14,659. -/
def table15PrintedMax : Nat → Option Nat
  | 1 => some (pounds 10942)
  | 2 => some (pounds 12800)
  | 3 => some (pounds 14659)
  | _ => none

/-- The litigation stages reached, in order. -/
def Litigation.reached : Litigation → List Litigation
  | .none => []
  | .L1 => [.L1]
  | .L2 => [.L1, .L2]
  | .L3 => [.L1, .L2, .L3]

/-- r 45.53: the Table 15 fixed costs (excluding the trial advocacy fee) for
pre-litigation stage `s`, litigation stage `l` and `n` defendants.

Modelling choice: once proceedings are issued the L1–L3 additions are added
to the pre-litigation figure that applied when the claim was issued
(normally 3B, as the printed maximum row assumes). -/
def table15 (s : PreLitigation) (l : Litigation) (n : Nat) : Option Nat :=
  match table15Pre s n, table15Add .L1 n, table15Add .L2 n, table15Add .L3 n with
  | some p, some a1, some a2, some a3 =>
    some (p + match l with
      | .none => 0
      | .L1 => a1
      | .L2 => a1 + a2
      | .L3 => a1 + a2 + a3)
  | _, _, _, _ => none

/-- [QA pd45-table15-defendants] With four active defendants Table 15 gives
no figure at any stage, though r 45.53(1) allows only Table 15 costs. -/
theorem table15_no_figure_four_defendants (s : PreLitigation) (l : Litigation) :
    table15 s l 4 = none := by
  cases s <;> cases l <;> rfl

/-- r 45.53(2): additional pre-litigation advice is within Stage A and not
separately recoverable. -/
def preLitigationAdviceRecoverable : Bool := false

/-- **The printed maximum row is correct**: 3B + L1 + L2 + L3 equals the
printed figure for 1, 2 and 3 defendants. -/
theorem table15_printed_max_correct (n : Nat) (h : 1 ≤ n ∧ n ≤ 3) :
    table15 .s3B .L3 n = table15PrintedMax n := by
  obtain ⟨h1, h3⟩ := h
  have : n = 1 ∨ n = 2 ∨ n = 3 := by omega
  rcases this with rfl | rfl | rfl <;> decide

/-- Both figures exist and the first is at most the second. -/
def optLe : Option Nat → Option Nat → Bool
  | some x, some y => decide (x ≤ y)
  | _, _ => false

/-- Table 15 is monotone in the pre-litigation stage (2A ≤ 2B ≤ 3A ≤ 3B), at
every litigation stage, for 1–3 defendants. -/
theorem table15_mono_pre (s s' : PreLitigation) (l : Litigation) (n : Nat)
    (h : s.toNat ≤ s'.toNat) (hn : 1 ≤ n ∧ n ≤ 3) :
    optLe (table15 s l n) (table15 s' l n) = true := by
  obtain ⟨h1, h3⟩ := hn
  have : n = 1 ∨ n = 2 ∨ n = 3 := by omega
  rcases this with rfl | rfl | rfl <;> cases s <;> cases s' <;>
    simp only [PreLitigation.toNat] at h <;> cases l <;> first | omega | decide

/-- Table 15 is monotone in the litigation stage. -/
theorem table15_mono_lit (s : PreLitigation) (l l' : Litigation) (n : Nat)
    (h : l.toNat ≤ l'.toNat) (hn : 1 ≤ n ∧ n ≤ 3) :
    optLe (table15 s l n) (table15 s l' n) = true := by
  obtain ⟨h1, h3⟩ := hn
  have : n = 1 ∨ n = 2 ∨ n = 3 := by omega
  rcases this with rfl | rfl | rfl <;> cases l <;> cases l' <;>
    simp only [Litigation.toNat] at h <;> cases s <;> first | omega | decide

/-- Every Table 15 figure is at most the printed maximum for the number of
defendants. -/
theorem table15_le_max (s : PreLitigation) (l : Litigation) (n : Nat) (hn : 1 ≤ n ∧ n ≤ 3) :
    optLe (table15 s l n) (table15PrintedMax n) = true := by
  obtain ⟨h1, h3⟩ := hn
  have : n = 1 ∨ n = 2 ∨ n = 3 := by omega
  rcases this with rfl | rfl | rfl <;> cases s <;> cases l <;> decide

/-- Table 15 is monotone in the number of defendants. -/
theorem table15_mono_defendants (s : PreLitigation) (l : Litigation) :
    optLe (table15 s l 1) (table15 s l 2) = true ∧ optLe (table15 s l 2) (table15 s l 3) = true := by
  cases s <;> cases l <;> decide

/-- Table 15 has no column for four defendants. -/
example : table15 .s3B .L3 4 = none := by decide

/-- A two-defendant claim with liability disputed, settled after allocation:
£5,368 + £2,374 + £2,374 = £10,116. -/
example : table15 .s3B .L2 2 = some (pounds 10116) := by decide

/-! ## r 45.54: more than one defendant -/

/-- r 45.54(2): where all defendants admit liability and coordinate
settlement, only one set of Stage 2 costs is allowed: the Stage 2 sum for
the number of defendants (`n`). -/
def allAdmitCoordinated (stage : PreLitigation) (n : Nat) : Option Nat := table15Pre stage n

/-- r 45.54(3): at least one defendant admits liability and settles
pre-litigation and at least one denies it. The admitting defendants pay
100% of the 2A or 2B costs; the later stages apply to the others, with
credit for what is already payable, so that no stage pays more than its
applicable costs. Given the admitting defendants' share `admittedShare`
and the full stage figure `stageFigure` for the remaining defendants, the
remaining defendants pay the balance. -/
def remainingDefendantsPay (stageFigure admittedShare : Nat) : Nat := stageFigure - admittedShare

/-- r 45.54(3)(b): the claimant's total never exceeds the applicable stage
costs (once credit is given), unless the admitted share alone exceeds them. -/
theorem split_admission_capped (stageFigure admittedShare : Nat) (h : admittedShare ≤ stageFigure) :
    admittedShare + remainingDefendantsPay stageFigure admittedShare = stageFigure := by
  unfold remainingDefendantsPay; omega

/-! ## r 45.55: preliminary issue on limitation -/

/-- r 45.55: where the claimant wins a preliminary issue on limitation with
costs: (a) the fixed costs may include the stages that would apply as if it
were the trial of the claim, including the trial advocacy fee; (b) if the
claimant then succeeds on damages, additional fixed costs for the litigation
stages only, starting with L2. `reachedAtEnd` is the litigation stage at the
end of the claim. -/
def limitationAdditional (reachedAtEnd : Litigation) (n : Nat) : Option Nat :=
  match reachedAtEnd with
  | .none | .L1 => some 0
  | .L2 => table15Add .L2 n
  | .L3 => (table15Add .L2 n).bind (fun a => (table15Add .L3 n).map (a + ·))

/-- r 45.55(b): with one defendant, where the claimant wins on limitation and
the claim concludes at L3, the claimant recovers a further £1,961 + £2,271 =
£4,232. -/
example : limitationAdditional .L3 1 = some (pounds 4232) := by decide

end NIHL
end Part45
end CPR
