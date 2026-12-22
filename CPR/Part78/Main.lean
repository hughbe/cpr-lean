import CPR.Basic.Date

/-!
# CPR Part 78: European Procedures (revoked, with savings)

Sources:
* <https://www.legislation.gov.uk/uksi/1998/3132/part/78> (current to
  14 December 2026): heading "PART 78 EUROPEAN ... PROCEDURES" followed only by
  a dotted line, with the annotation: Part 78 revoked (31.12.2020) by the
  Civil Procedure Rules 1998 (Amendment) (EU Exit) Regulations 2019 (S.I.
  2019/521), regs 1(1), 16 (with reg 27), as amended by S.I. 2020/1493;
* justice.gov.uk has no page for Part 78: the address
  <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part78>
  returns HTTP 404 ("Page not found"). The rules index at
  <https://www.justice.gov.uk/courts/procedure-rules/civil/rules> lists
  "Part 78 – European Procedures – REVOKED" and "Practice Direction 78 –
  REVOKED" as plain text with no link. There is therefore no justice.gov.uk
  text of Part 78 to compare with legislation.gov.uk;
* The pre-revocation text (version of 30 December 2020) at
  <https://www.legislation.gov.uk/uksi/1998/3132/part/78/2020-12-30>, used
  only for the list of rule numbers;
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

The model covers only this saving: which old rules apply to which saved
case. The old rules themselves are not formalised (they are no longer part
of the CPR).

| Rule | Subject (pre-revocation) | Status |
|---|---|---|
| r 78.1 | Scope and interpretation | revoked (saved for reg 27(1) cases) |
| rr 78.2–78.11 | Section I: European order for payment (including rr 78.5A, 78.5B) | revoked (saved for reg 27(1) cases) |
| rr 78.12–78.22 | Section II: European small claims procedure | revoked (saved for reg 27(1) cases) |
| r 78.23 | Section III: scope (Mediation Directive) | revoked (saved: reg 27(1), (4)) |
| r 78.24 | Mediation settlement enforcement orders | revoked (saved: reg 27(1), (3)) |
| r 78.25 | MSEOs: foreign currency | revoked (saved: reg 27(1), (3), (4)) |
| rr 78.26–78.28 | Mediation evidence | revoked (saved: reg 27(1), (4)) |

Counts: 30 rules (rr 78.1–78.28, and rr 78.5A and 78.5B, inserted from
1 October 2017 by S.I. 2017/889 r 10(2)): revoked 30; the saving is
formalised (`savedRules`).

Modelling choices are flagged below. Article 67 of the withdrawal agreement
is represented only as the condition "the saving provision applies".
-/

namespace CPR
namespace Part78

/-- A rule number of the old Part 78: r 78.`num`, with an optional letter
(r 78.5A is `⟨5, some 'A'⟩`). -/
structure RuleNo where
  num : Nat
  letter : Option Char := none
  deriving DecidableEq, Repr

/-- r 78.`n`, with no letter. -/
def r (n : Nat) : RuleNo := ⟨n, none⟩

/-- The rules of Part 78 as it stood on 30 December 2020: rr 78.1–78.5,
78.5A, 78.5B and 78.6–78.28. -/
def allRules : List RuleNo :=
  (List.range' 1 5).map r ++ [⟨5, some 'A'⟩, ⟨5, some 'B'⟩] ++ (List.range' 6 23).map r

example : allRules.length = 30 := by decide

/-- The date on which IP completion day fell: 31 December 2020 (at
11.00 p.m.). -/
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
def savedRules : SavedCase → List RuleNo
  | .withdrawalAgreementProceedings => allRules
  | .pendingMSEOApplication => [r 24, r 25]
  | .crossBorderMediation => [r 23, r 25, r 26, r 27, r 28]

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

/-- Whether something done on day `d` was done before IP completion day.

Modelling choice: reg 27(3)–(4) say "before IP completion day", and IP
completion day is 11.00 p.m. on 31 December 2020 (s 39(1) European Union
(Withdrawal Agreement) Act 2020). With whole dates only, anything dated
31 December 2020 or earlier is treated as before it: all but the last hour
of 31 December precedes 11.00 p.m. An act in that last hour is not
distinguished, and anything dated 1 January 2021 or later is not before
it. -/
def beforeIPCompletion (d : Date) : Bool := d.num ≤ ipCompletionDay.num

/-- The saved cases a matter falls within. -/
def Matter.cases (m : Matter) : List SavedCase :=
  (if m.savingProvisionApplies then [.withdrawalAgreementProceedings] else []) ++
  (match m.mseoApplicationMade with
    | some d => if beforeIPCompletion d then [.pendingMSEOApplication] else []
    | none => []) ++
  (match m.mediationDirectiveAppliedFrom with
    | some d => if beforeIPCompletion d then [.crossBorderMediation] else []
    | none => [])

/-- Whether old rule `k` applies to the matter (by virtue of reg 27). -/
def Matter.ruleApplies (m : Matter) (k : RuleNo) : Bool :=
  m.cases.any (fun c => (savedRules c).contains k)

/-- Every saved rule is a rule of the old Part. -/
theorem savedRules_sub (c : SavedCase) : ∀ k ∈ savedRules c, k ∈ allRules := by
  cases c <;> decide

/-- reg 27(3) and (4) save only Section III rules (rr 78.23–78.28). -/
theorem saved_section_III (c : SavedCase) (hc : c ≠ .withdrawalAgreementProceedings) :
    ∀ k ∈ savedRules c, 23 ≤ k.num := by
  cases c <;> first | exact absurd rfl hc | decide

/-- For a matter in none of the saved classes, no rule of the old Part 78
applies. -/
theorem revoked_outside_saving (m : Matter) (h1 : m.savingProvisionApplies = false)
    (h2 : m.mseoApplicationMade = none) (h3 : m.mediationDirectiveAppliedFrom = none)
    (k : RuleNo) : m.ruleApplies k = false := by
  simp [Matter.ruleApplies, Matter.cases, h1, h2, h3]

/-- The European order for payment and small claims rules (r 78.1 and
Sections I and II, rr 78.1–78.22 including rr 78.5A and 78.5B) apply only
in withdrawal-agreement proceedings; no other saved class applies any of
them. -/
theorem sections_I_II_only_wa (c : SavedCase) (k : RuleNo) (hn : k.num ≤ 22)
    (h : k ∈ savedRules c) : c = .withdrawalAgreementProceedings := by
  by_cases hc : c = .withdrawalAgreementProceedings
  · exact hc
  · have := saved_section_III c hc k h
    omega

/-- r 78.25 (foreign currency) is saved in all three classes. -/
theorem r78_25_saved_everywhere (c : SavedCase) : r 25 ∈ savedRules c := by
  cases c <;> decide

/-- rr 78.5A and 78.5B (an EOP application treated as a Part 7 claim or an
ESCP claim) apply in withdrawal-agreement proceedings. -/
example : (Matter.mk true none none).ruleApplies ⟨5, some 'A'⟩ = true ∧
    (Matter.mk true none none).ruleApplies ⟨5, some 'B'⟩ = true := by decide

/-- An MSEO application made during 31 December 2020 (before 11.00 p.m.)
is saved by reg 27(3); one made on 1 January 2021 is not. -/
example : beforeIPCompletion (Date.ofYMD 2020 12 31) = true := by decide
example : beforeIPCompletion (Date.ofYMD 2021 1 1) = false := by decide

example :
    let m : Matter := ⟨false, some (Date.ofYMD 2021 1 1), none⟩
    m.ruleApplies (r 24) = false := by decide

/-- A pending MSEO application from 2020 keeps rr 78.24–78.25, but not the
mediation evidence rules. -/
example :
    let m : Matter := ⟨false, some (Date.ofYMD 2020 11 2), none⟩
    m.ruleApplies (r 24) = true ∧ m.ruleApplies (r 26) = false
      ∧ m.ruleApplies ⟨5, some 'A'⟩ = false := by decide

end Part78
end CPR
