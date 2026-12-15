import CPR.Basic.Date

/-!
# CPR Part 78: European Procedures (revoked, with savings)

Sources:
* <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part78>
  returns "page not found"; the rules index lists "Part 78 – European
  Procedures – REVOKED".
* <https://www.legislation.gov.uk/uksi/1998/3132/part/78> (current to
  14 December 2026): heading "PART 78 EUROPEAN ... PROCEDURES" followed only by
  a dotted line, with the annotation: Part 78 revoked (31.12.2020) by the
  Civil Procedure Rules 1998 (Amendment) (EU Exit) Regulations 2019 (S.I.
  2019/521), regs 1(1), 16 (with reg 27), as amended by S.I. 2020/1493.
* The pre-revocation text (version of 30 December 2020) at
  <https://www.legislation.gov.uk/uksi/1998/3132/part/78/2020-12-30>, used
  only for the list of rule numbers.
* S.I. 2019/521 reg 27 at
  <https://www.legislation.gov.uk/uksi/2019/521/regulation/27>, and the
  "relevant saving provision", reg 16 of S.I. 2018/1311, at
  <https://www.legislation.gov.uk/uksi/2018/1311/regulation/16>.

No rule of Part 78 is in the current text. What remains is the **saving**
in reg 27 of S.I. 2019/521, under which the old rules continue to apply on
and after IP completion day (11 p.m., 31 December 2020) to three classes of
case:

1. reg 27(1)–(2): proceedings to which the relevant saving provision
   applies, namely reg 16 of S.I. 2018/1311, which preserves the effect of
   Article 67(2)(d) and (3)(d) and (e) of the withdrawal agreement. Part 78
   as a whole continues to apply "for the purposes of those proceedings".
2. reg 27(3): an application under (old) r 78.24 for a mediation settlement
   enforcement order made before IP completion day: rr 78.24 and 78.25
   continue to apply to that application.
3. reg 27(4): a mediation to which the Cross-Border Mediation (EU Directive)
   Regulations 2011 applied before IP completion day: rr 78.23 and
   78.25–78.28 continue to apply so far as relevant to mediation evidence.

We model only this saving: which old rules apply to which saved case. The
old rules themselves are not formalised (they are no longer part of the
CPR, and the pre-revocation text is out of scope).

| Rule | Subject (pre-revocation) | Status |
|---|---|---|
| r 78.1 | Scope and interpretation | revoked (saved for reg 27(1) cases) |
| rr 78.2–78.11 | Section I: European order for payment | revoked (saved for reg 27(1) cases) |
| rr 78.12–78.22 | Section II: European small claims procedure | revoked (saved for reg 27(1) cases) |
| r 78.23 | Section III: scope (Mediation Directive) | revoked (saved: reg 27(1), (4)) |
| r 78.24 | Mediation settlement enforcement orders | revoked (saved: reg 27(1), (3)) |
| r 78.25 | MSEOs: foreign currency | revoked (saved: reg 27(1), (3), (4)) |
| rr 78.26–78.28 | Mediation evidence | revoked (saved: reg 27(1), (4)) |

Counts (28 rule numbers; rr 78.5A and 78.5B, inserted by S.I. 2017/889, are
not counted separately): revoked 28; the saving is formalised (`savedRules`).

Modelling choices are flagged below. Nothing could not be fetched; the
content of Article 67 of the withdrawal agreement was not fetched and is
represented only as the condition "the saving provision applies".
-/

namespace CPR
namespace Part78

/-- The rules of the revoked Part 78, as numbers 1–28 (r 78.n). -/
def allRules : List Nat := List.range' 1 28

/-- IP completion day: 31 December 2020 (11 p.m.). -/
def ipCompletionDay : Date := Date.ofYMD 2020 12 31

/-- The three saved classes of case in reg 27 of S.I. 2019/521. -/
inductive SavedCase
  /-- reg 27(1)–(2): proceedings to which reg 16 of S.I. 2018/1311 (via
  Article 67(2)(d), (3)(d), (e) of the withdrawal agreement) applies. -/
  | withdrawalAgreementProceedings
  /-- reg 27(3): an application under old r 78.24 made before IP completion
  day. -/
  | pendingMSEOApplication
  /-- reg 27(4): a mediation to which the 2011 Regulations applied before IP
  completion day (mediation evidence only). -/
  | crossBorderMediation
  deriving DecidableEq, Repr

/-- The old rules that continue to apply in each saved case. -/
def savedRules : SavedCase → List Nat
  | .withdrawalAgreementProceedings => allRules
  | .pendingMSEOApplication => [24, 25]
  | .crossBorderMediation => [23, 25, 26, 27, 28]

/-- Facts about a matter arising on or after IP completion day. -/
structure Matter where
  /-- reg 27(1): the relevant saving provision applies to the proceedings. -/
  savingProvisionApplies : Bool
  /-- reg 27(3): an old r 78.24 MSEO application, and the date it was made. -/
  mseoApplicationMade : Option Date
  /-- reg 27(4): the date (if any) on which the 2011 Regulations first
  applied to the mediation. -/
  mediationDirectiveAppliedFrom : Option Date
  deriving DecidableEq, Repr

/-- Whether `d` is strictly before IP completion day.

Modelling choice: reg 27(3)–(4) say "before IP completion day". IP
completion day is defined as 11 p.m. on 31 December 2020; with whole dates
only, we treat anything dated 30 December 2020 or earlier as before it, and
anything on 31 December as not before it. -/
def beforeIPCompletion (d : Date) : Bool := d.num < ipCompletionDay.num

/-- The saved cases a matter falls within. -/
def Matter.cases (m : Matter) : List SavedCase :=
  (if m.savingProvisionApplies then [.withdrawalAgreementProceedings] else []) ++
  (match m.mseoApplicationMade with
    | some d => if beforeIPCompletion d then [.pendingMSEOApplication] else []
    | none => []) ++
  (match m.mediationDirectiveAppliedFrom with
    | some d => if beforeIPCompletion d then [.crossBorderMediation] else []
    | none => [])

/-- Whether old r 78.n applies to the matter (by virtue of reg 27). -/
def Matter.ruleApplies (m : Matter) (n : Nat) : Bool :=
  m.cases.any (fun c => (savedRules c).contains n)

/-- Every saved rule is a rule of the old Part. -/
theorem savedRules_sub (c : SavedCase) (n : Nat) (h : n ∈ savedRules c) : n ∈ allRules := by
  cases c <;> simp [savedRules, allRules] at h ⊢ <;> omega

/-- Outside the saving, Part 78 is entirely gone: for a matter in none of
the saved classes, no old rule applies. -/
theorem revoked_outside_saving (m : Matter) (h1 : m.savingProvisionApplies = false)
    (h2 : m.mseoApplicationMade = none) (h3 : m.mediationDirectiveAppliedFrom = none)
    (n : Nat) : m.ruleApplies n = false := by
  simp [Matter.ruleApplies, Matter.cases, h1, h2, h3]

/-- The European order for payment and small claims rules (Sections I and
II, rr 78.1–78.22) survive only for withdrawal-agreement proceedings: no
other saved class brings any of them back. -/
theorem sections_I_II_only_wa (c : SavedCase) (n : Nat) (hn : n ≤ 22)
    (h : n ∈ savedRules c) : c = .withdrawalAgreementProceedings := by
  cases c <;> simp [savedRules] at h ⊢ <;> omega

/-- r 78.25 (foreign currency) is saved in all three classes. -/
theorem r78_25_saved_everywhere (c : SavedCase) : 25 ∈ savedRules c := by
  cases c <;> decide

/-- An MSEO application made on IP completion day itself is not saved by
reg 27(3). -/
example : beforeIPCompletion (Date.ofYMD 2020 12 31) = false := by decide
example : beforeIPCompletion (Date.ofYMD 2020 12 30) = true := by decide

/-- A pending MSEO application from 2020 keeps rr 78.24–78.25, but not the
mediation evidence rules. -/
example :
    let m : Matter := ⟨false, some (Date.ofYMD 2020 11 2), none⟩
    m.ruleApplies 24 = true ∧ m.ruleApplies 26 = false := by decide

end Part78
end CPR
