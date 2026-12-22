/-!
# CPR Part 1: The Overriding Objective

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/1>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part01>
(page "Updated: Tuesday, 1 October 2024").

Part 1 states the purpose of the whole code rather than any procedure, so
most of it is *structural*: it names duties and lists the matters that make
up the objective. The model has the lists as finite types (proved complete), the
proportionality limb of r 1.1(2)(c) as a conjunction over its four factors,
and r 1.2(b) as a function saying which version of the objective governs the
interpretation of a rule in a given Part.

| Rule | Subject | Status |
|---|---|---|
| r 1.1(1) | The overriding objective: deal with cases justly and at proportionate cost | structural (`Objective`) |
| r 1.1(2) | Elements (a)–(g) of dealing justly and at proportionate cost | formalised (`Element`, `Assessment`, `Proportionality`) |
| r 1.2 | Court must seek to give effect to the objective when exercising powers or interpreting rules, subject to rr 76.2, 79.2, 80.2, 82.2, 88.2 | formalised (`CourtFunction`, `governingObjective`) |
| r 1.3 | Parties must help the court to further the objective | structural (`Duty`) |
| r 1.4(1) | Court must further the objective by active case management | structural (`Duty`) |
| r 1.4(2) | Elements (a)–(l) of active case management | formalised (`ManagementActivity`) |
| r 1.5 | Welsh language principles not undermined; parties must assist | structural (`Duty`) |
| r 1.6 | Vulnerable parties and witnesses: provision made by PD 1A | omitted here (the rule only refers to PD 1A, which is modelled in `CPR/PD/PD01A.lean`) |

Counts: formalised 3, structural 4, omitted 1.

## Source check

On 14 Dec 2026 <https://www.legislation.gov.uk/uksi/1998/3132/part/1> was
"up to date with all changes known to be in force on or before 14 December
2026"; the only outstanding changes it listed were rr 77.1A(c) and 77.2A,
inserted by S.I. 2026/97, which are outside Part 1. That text and the
justice.gov.uk page have no differences of substance. The differences of
wording are:
* r 1.2(b): legislation.gov.uk reads "subject to rules 76.2, 79.2, 80.2, 82.2
  and 88.2" (S.I. 2015/406); the justice.gov.uk page reads "76.2, 79.2 and
  80.2, 82.2 and 88.2". Same five rules [QA b3-part1].
* r 1.1(2)(e)–(g): the "and" after (e) was omitted, (f) (ADR) inserted and
  the old (f) renumbered (g) by S.I. 2024/839 (in force 1 Oct 2024); both
  sources agree on the resulting list, which is what `Element` models. The
  amendment left the list with no "and" before (g) [QA r1-1-2]; the
  justice.gov.uk page prints "f)" and adds "; and" after (f) [QA b3-part1].
* r 1.5(1): the justice.gov.uk page runs footnote numbers into the Act
  names [QA b3-part1].
* r 1.4(2)(e) (ordering or encouraging ADR) substituted by S.I. 2024/839;
  both sources agree.
-/

namespace CPR
namespace Part01

/-! ## r 1.1: the overriding objective -/

/-- r 1.1(2)(c)(i)–(iv): the matters to which the ways of dealing with a
case must be proportionate. -/
inductive ProportionalityFactor
  /-- (i) the amount of money involved. -/
  | amountOfMoney
  /-- (ii) the importance of the case. -/
  | importance
  /-- (iii) the complexity of the issues. -/
  | complexity
  /-- (iv) the financial position of each party. -/
  | financialPosition
  deriving DecidableEq, Repr

namespace ProportionalityFactor

def all : List ProportionalityFactor :=
  [amountOfMoney, importance, complexity, financialPosition]

theorem mem_all (f : ProportionalityFactor) : f ∈ all := by
  cases f <;> decide

theorem all_length : all.length = 4 := rfl

end ProportionalityFactor

/-- r 1.1(2)(a)–(g): what dealing with a case justly and at proportionate
cost includes, so far as is practicable.

[QA r1-1-2] The list has no "and" before its last element. S.I. 2024/839
r 3(1) omitted the "and" at the end of (e) and inserted "(f)promoting or
using alternative dispute resolution;" without one, so (f) runs straight on
to "(g)enforcing compliance with rules, practice directions and orders." The
list is inclusive ("includes"), so the missing conjunction has no effect:
the type lists all seven elements. The justice.gov.uk page adds "; and"
after (f). -/
inductive Element
  /-- (a) ensuring the parties are on an equal footing and can participate
  fully, and that parties and witnesses can give their best evidence. -/
  | equalFooting
  /-- (b) saving expense. -/
  | savingExpense
  /-- (c) dealing with the case in ways which are proportionate to the four
  `ProportionalityFactor`s. -/
  | proportionateHandling
  /-- (d) ensuring that it is dealt with expeditiously and fairly. -/
  | expeditiousAndFair
  /-- (e) allotting an appropriate share of the court's resources, taking
  into account the need to allot resources to other cases. -/
  | appropriateShareOfResources
  /-- (f) promoting or using alternative dispute resolution. -/
  | alternativeDisputeResolution
  /-- (g) enforcing compliance with rules, practice directions and orders. -/
  | enforcingCompliance
  deriving DecidableEq, Repr

namespace Element

def all : List Element :=
  [equalFooting, savingExpense, proportionateHandling, expeditiousAndFair,
   appropriateShareOfResources, alternativeDisputeResolution, enforcingCompliance]

theorem mem_all (e : Element) : e ∈ all := by
  cases e <;> decide

theorem all_length : all.length = 7 := rfl

theorem all_nodup : all.Nodup := by decide

/-- The paragraph letter of each element, for citation. -/
def letter : Element → Char
  | equalFooting => 'a' | savingExpense => 'b' | proportionateHandling => 'c'
  | expeditiousAndFair => 'd' | appropriateShareOfResources => 'e'
  | alternativeDisputeResolution => 'f' | enforcingCompliance => 'g'

end Element

/-- r 1.1(2)(c): for a proposed way of dealing with a case, whether it is
proportionate to each of the four factors. -/
structure Proportionality where
  toAmount : Bool              -- (c)(i)
  toImportance : Bool          -- (c)(ii)
  toComplexity : Bool          -- (c)(iii)
  toFinancialPositions : Bool  -- (c)(iv)
  deriving DecidableEq, Repr

/-- The factor-by-factor reading of a `Proportionality` record. -/
def Proportionality.holds (p : Proportionality) : ProportionalityFactor → Bool
  | .amountOfMoney => p.toAmount
  | .importance => p.toImportance
  | .complexity => p.toComplexity
  | .financialPosition => p.toFinancialPositions

/-- r 1.1(2)(c) is met only if the handling is proportionate to *all four*
factors (the factors are joined by "and").

Modelling choice: the four factors are read conjunctively; the rule does not
say how they are weighed against each other, and weighing is not modelled. -/
abbrev Proportionality.proportionate (p : Proportionality) : Prop :=
  p.toAmount = true ∧ p.toImportance = true ∧ p.toComplexity = true ∧
    p.toFinancialPositions = true

theorem Proportionality.proportionate_iff (p : Proportionality) :
    p.proportionate ↔ ∀ f, p.holds f = true := by
  constructor
  · rintro ⟨h1, h2, h3, h4⟩ f
    cases f <;> assumption
  · intro h
    exact ⟨h .amountOfMoney, h .importance, h .complexity, h .financialPosition⟩

/-- Handling that is disproportionate to any one factor (for example to the
amount of money involved) fails r 1.1(2)(c), however important the case. -/
theorem Proportionality.not_proportionate_of (p : Proportionality)
    (f : ProportionalityFactor) (h : p.holds f = false) : ¬ p.proportionate := by
  intro hp
  rw [(Proportionality.proportionate_iff p).mp hp f] at h
  cases h

/-- An assessment of how a case is being, or is proposed to be, dealt with,
against the listed elements of r 1.1(2). -/
structure Assessment where
  /-- Whether pursuing the element is practicable in the case ("so far as is
  practicable", r 1.1(2)). -/
  practicable : Element → Bool
  /-- Whether the element is secured. -/
  secured : Element → Bool

/-- The listed elements of r 1.1(2) are met: every practicable element is
secured.

Modelling choice: r 1.1(2) says dealing justly "includes" these elements,
so the list is not exhaustive. Meeting every practicable listed element is
treated as a *necessary* condition of dealing with a case justly and at
proportionate cost (`Objective.met` below), never as sufficient. -/
abbrev Assessment.listedElementsMet (a : Assessment) : Prop :=
  ∀ e ∈ Element.all, a.practicable e = true → a.secured e = true

/-- Only practicable elements are demanded: an element that cannot
practicably be pursued never makes the listed elements fail. -/
theorem Assessment.impracticable_not_required (a : Assessment) (e : Element)
    (h : a.practicable e = false) (hrest : ∀ e', e' ≠ e → a.practicable e' = true →
      a.secured e' = true) : a.listedElementsMet := by
  intro e' _ hp
  by_cases he : e' = e
  · subst he; rw [h] at hp; cases hp
  · exact hrest e' he hp

/-- r 1.1(1): the overriding objective of enabling the court to deal with
cases justly and at proportionate cost. `otherMatters` stands for whatever
beyond the listed elements justice requires in the case. -/
structure Objective where
  assessment : Assessment
  /-- Matters outside the r 1.1(2) list (the list "includes"). -/
  otherMatters : Bool

/-- The objective is met when the listed elements are met and nothing else
required by justice is left undone. -/
abbrev Objective.met (o : Objective) : Prop :=
  o.assessment.listedElementsMet ∧ o.otherMatters = true

/-- Failing a practicable listed element (for example, practicable ADR not
promoted, r 1.1(2)(f)) means the objective is not met. -/
theorem Objective.not_met_of_element (o : Objective) (e : Element)
    (hp : o.assessment.practicable e = true) (hs : o.assessment.secured e = false) :
    ¬ o.met := by
  rintro ⟨h, -⟩
  rw [h e (Element.mem_all e) hp] at hs
  cases hs

/-! ## r 1.2: application by the court of the overriding objective -/

/-- The two occasions in r 1.2 on which the court must seek to give effect
to the overriding objective. -/
inductive CourtFunction
  /-- r 1.2(a): exercising any power given to it by the Rules. -/
  | exercisingPower
  /-- r 1.2(b): interpreting any rule, identified by the number of its Part. -/
  | interpretingRule (part : Nat)
  deriving DecidableEq, Repr

/-- The Parts whose own r N.2 modifies the overriding objective (r 1.2(b):
"subject to rules 76.2, 79.2, 80.2, 82.2 and 88.2").

Source check: wording as on legislation.gov.uk (S.I. 2015/406); the
justice.gov.uk page has "76.2, 79.2 and 80.2, 82.2 and 88.2". Same list
[QA b3-part1]. -/
def modifyingParts : List Nat := [76, 79, 80, 82, 88]

/-- Which version of the objective the court must seek to give effect to. -/
inductive GoverningObjective
  | standard
  /-- The r 1.1 objective as qualified by the named rule (e.g. "76.2"). -/
  | subjectTo (rule : String)
  deriving DecidableEq, Repr

/-- r 1.2: the objective that governs a court function.

Modelling choice: r 1.2 attaches "subject to rules 76.2, …" to
paragraph (b) only. It is read as qualifying the objective when the court
interprets a rule *in* Part 76, 79, 80, 82 or 88, leaving the exercise of
powers under r 1.2(a) governed by the unqualified objective, since the
qualification is not attached to (a). Those Parts' own rules may say more;
they are outside this file. -/
def governingObjective : CourtFunction → GoverningObjective
  | .exercisingPower => .standard
  | .interpretingRule p =>
    if p ∈ modifyingParts then .subjectTo s!"{p}.2" else .standard

/-- Under r 1.2 the court must seek to give effect to *some* version of the
objective whenever it exercises a power or interprets a rule, and the only
qualified versions are those of the five listed rules. -/
theorem governingObjective_cases (c : CourtFunction) :
    governingObjective c = .standard ∨
      ∃ p ∈ modifyingParts, governingObjective c = .subjectTo s!"{p}.2" := by
  cases c with
  | exercisingPower => exact Or.inl rfl
  | interpretingRule p =>
    by_cases h : p ∈ modifyingParts
    · exact Or.inr ⟨p, h, by simp [governingObjective, h]⟩
    · exact Or.inl (by simp [governingObjective, h])

/-- Outside Parts 76, 79, 80, 82 and 88, every rule is interpreted under
the unqualified objective. -/
theorem standard_outside_modifying_parts (p : Nat) (h : p ∉ modifyingParts) :
    governingObjective (.interpretingRule p) = .standard := by
  simp [governingObjective, h]

example : governingObjective (.interpretingRule 3) = .standard := by decide
example : governingObjective (.interpretingRule 76) = .subjectTo "76.2" := by decide

/-! ## r 1.4(2): active case management -/

/-- r 1.4(2)(a)–(l): what active case management includes. -/
inductive ManagementActivity
  | encouragingCooperation        -- (a)
  | identifyingIssuesEarly        -- (b)
  | summaryDisposalOfIssues       -- (c) deciding which issues need full trial
  | orderingIssues                -- (d)
  | alternativeDisputeResolution  -- (e) ordering, encouraging, facilitating ADR
  | helpingSettlement             -- (f)
  | fixingTimetables              -- (g)
  | costBenefitOfSteps            -- (h)
  | manyAspectsAtOnce             -- (i)
  | withoutAttendance             -- (j)
  | usingTechnology               -- (k)
  | trialDirections               -- (l)
  deriving DecidableEq, Repr

namespace ManagementActivity

def all : List ManagementActivity :=
  [encouragingCooperation, identifyingIssuesEarly, summaryDisposalOfIssues,
   orderingIssues, alternativeDisputeResolution, helpingSettlement,
   fixingTimetables, costBenefitOfSteps, manyAspectsAtOnce, withoutAttendance,
   usingTechnology, trialDirections]

theorem mem_all (m : ManagementActivity) : m ∈ all := by
  cases m <;> decide

theorem all_length : all.length = 12 := rfl

end ManagementActivity

/-- ADR appears both as an element of the objective (r 1.1(2)(f)) and as
part of active case management (r 1.4(2)(e)). -/
theorem adr_in_objective_and_management :
    Element.alternativeDisputeResolution ∈ Element.all ∧
      ManagementActivity.alternativeDisputeResolution ∈ ManagementActivity.all :=
  ⟨Element.mem_all _, ManagementActivity.mem_all _⟩

/-! ## rr 1.2–1.5: who owes which duty -/

/-- Those on whom Part 1 places duties. -/
inductive Actor
  | court
  | parties
  deriving DecidableEq, Repr

/-- The duties in Part 1. -/
inductive Duty
  /-- r 1.2: seek to give effect to the objective. -/
  | giveEffect
  /-- r 1.3: help the court to further the objective. -/
  | helpFurther
  /-- r 1.4(1): further the objective by actively managing cases. -/
  | activelyManage
  /-- r 1.5(2): assist the court to put the Welsh language principles of
  r 1.5(1) into effect. -/
  | assistWelshLanguage
  deriving DecidableEq, Repr

/-- Who owes each duty. -/
def Duty.owedBy : Duty → Actor
  | .giveEffect => .court
  | .helpFurther => .parties
  | .activelyManage => .court
  | .assistWelshLanguage => .parties

/-- The parties' duties under Part 1 are exactly rr 1.3 and 1.5(2). -/
theorem parties_duties (d : Duty) :
    d.owedBy = .parties ↔ d = .helpFurther ∨ d = .assistWelshLanguage := by
  cases d <;> decide

end Part01
end CPR
