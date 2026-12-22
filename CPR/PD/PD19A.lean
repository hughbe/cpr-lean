import CPR.Part19.DerivativeAndGroup

/-!
# Practice Direction 19A: Derivative Claims

Supplements CPR Part 19 (rr 19.14–19.20).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part19/pd_part19a>,
page "Updated: Thursday, 20 April 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026),
through `CPR/Part19/DerivativeAndGroup.lean`.

| Para | Subject                                                        | Status |
|------|----------------------------------------------------------------|--------|
| 1    | Scope: derivative claims within r 19.14(1) and permission applications | formalised (linked to `Part19.Derivative.Claim`) |
| 2    | The prima facie case decision; the company's costs of volunteering | formalised |
| 3    | Assignment and judge: High Court and County Court              | formalised |
| 4    | When a r 19.20 order may be appropriate                        | formalised (linked to `Part19.Derivative.mayRestrictSettlement`) |

Counts: 4 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The rules cited (rr 19.14(1), 19.15(9), 19.20) are current on
legislation.gov.uk to 14 December 2026. Rule 19.15(9) is the paragraph under
which the court notifies a dismissal made without a hearing; the oral
hearing to reconsider it is requested under r 19.15(10). Points in the text:

* [QA pd19a-para3-2] Para 3(2) refers to an application made "in a county
  court". Since 22 April 2014 there is a single County Court (`Court`).
* [QA pd19c-duplicate] justice.gov.uk also serves "Practice Direction 19C –
  Derivative Claims" (`CPR/PD/PD19C.lean`). Paras 1 to 4 of this practice
  direction correspond to paras 1, 5, 6 and 7 of PD 19C, with the rule
  numbers that have applied since 6 April 2023 (S.I. 2023/105 r 12) and with
  the Business and Property Division in place of the Chancery Division. The
  other paragraphs of PD 19C (2, 3, 4 and 8) are now in rr 19.14(2),
  19.19(2), 19.15(8) and 19.15(4)(a), or are spent. PD 19A is the current
  text.

Para 3(1) assigns a High Court application to "an insolvency and Companies
List of the Business and Property Division". PD 49A names the same list as
"an Insolvency and Companies List of the Business and Property Division".
The Business and Property Division has existed since 1 October 2026
(S.I. 2026/817).
-/

namespace CPR
namespace PD19A

open Date Part02 Calendar Part19.Derivative

/-! ## Para 1: scope -/

/-- Para 1: the proceedings to which the practice direction applies. -/
inductive Proceeding
  /-- A derivative claim. -/
  | claim (c : Claim)
  /-- An application for permission to continue a derivative claim. -/
  | permissionToContinue (c : Claim)
  /-- An application for permission to take over a derivative claim
  (r 19.16, or r 19.17(1)(b)(ii)). -/
  | permissionToTakeOver (c : Claim)
  deriving Repr

/-- The derivative claim a proceeding concerns. -/
def Proceeding.claimOf : Proceeding → Claim
  | .claim c | .permissionToContinue c | .permissionToTakeOver c => c

/-- Para 1: the practice direction applies "within the scope of rule
19.14(1)": a derivative claim, of any body, that is not made pursuant to an
order under s 996 of the Companies Act 2006 (r 19.14(1)(b)). -/
def Proceeding.applies (p : Proceeding) : Bool := !p.claimOf.underS996Order

/-- A claim made pursuant to an s 996 order is outside the practice
direction, whatever kind of proceeding it is. -/
theorem s996_outside (p : Proceeding) (h : p.claimOf.underS996Order = true) :
    p.applies = false := by
  simp [Proceeding.applies, h]

/-- Para 1 and r 19.18: every proceeding within the practice direction is
one for which rr 19.15–19.17 supply a permission procedure. -/
theorem within_scope_has_procedure (p : Proceeding) (h : p.applies = true) (t : Bool) :
    procedure p.claimOf.body p.claimOf.underS996Order t ≠ .none := by
  have h' : p.claimOf.underS996Order = false := by simpa [Proceeding.applies] using h
  rw [h']
  cases hb : p.claimOf.body <;> cases t <;> simp [procedure]

/-! ## Para 2: early intervention by the company -/

/-- The occasions on which the court decides whether the claimant's evidence
discloses a prima facie case (s 261(2) Companies Act 2006). -/
inductive Decision
  /-- The decision on the papers. -/
  | onPapers
  /-- An oral hearing to reconsider a dismissal notified under r 19.15(9),
  requested under r 19.15(10). -/
  | oralReconsideration
  deriving DecidableEq, Repr

/-- Para 2: whether the company is normally heard (by submissions on the
papers, or by attendance at the oral reconsideration). It is not, on either
occasion. -/
def companyNormallyHeard : Decision → Bool
  | _ => false

/-- Para 2: the company's participation at that stage. -/
structure Participation where
  /-- The company made a submission or attended. -/
  participated : Bool
  /-- The court invited it to do so. -/
  invitedByCourt : Bool
  deriving DecidableEq, Repr

/-- Para 2: whether the company will normally be allowed the costs of its
submission or attendance. A company that participates without an invitation
is not normally allowed those costs. Para 2 says nothing about invited participation, so the costs of that
are left to the court's general discretion; the value `true` here means
only that para 2 does not exclude them. -/
def Participation.costsNotNormallyExcluded (p : Participation) : Bool :=
  !p.participated || p.invitedByCourt

/-- A company that volunteers a submission without invitation will not
normally recover its costs. -/
theorem volunteer_no_costs :
    Participation.costsNotNormallyExcluded ⟨true, false⟩ = false := rfl

/-- Para 2 applies on both occasions on which the prima facie case is
decided. -/
theorem never_normally_heard (d : Decision) : companyNormallyHeard d = false := by
  cases d <;> rfl

/-! ## Para 3: hearing of permission applications -/

/-- The court in which the permission application is made. -/
inductive Court
  | highCourt
  /-- [QA pd19a-para3-2] Para 3(2) says "in a county court". Since
  22 April 2014 there is a single County Court (s A1 of the County Courts
  Act 1984, inserted by s 17 of the Crime and Courts Act 2013), and this
  constructor is that court. -/
  | countyCourt
  deriving DecidableEq, Repr

/-- Para 3: the judge who decides the permission application. -/
inductive Judge
  | highCourtJudge
  | circuitJudge
  deriving DecidableEq, Repr

/-- Para 3(1)–(2). -/
def judgeFor : Court → Judge
  | .highCourt => .highCourtJudge
  | .countyCourt => .circuitJudge

/-- Para 3(1): where a High Court application is assigned. -/
inductive Assignment
  /-- An Insolvency and Companies List of the Business and Property
  Division. -/
  | insolvencyAndCompaniesList
  deriving DecidableEq, Repr

/-- Para 3(1): only a High Court application is assigned to a list. -/
def assignmentFor : Court → Option Assignment
  | .highCourt => some .insolvencyAndCompaniesList
  | .countyCourt => none

/-- A permission application is never decided by a Master, ICC Judge or
District Judge: the judge is a High Court judge or a circuit judge. -/
theorem judge_cases (c : Court) :
    judgeFor c = .highCourtJudge ∨ judgeFor c = .circuitJudge := by
  cases c <;> simp [judgeFor]

/-! ## Para 4: discontinuance and settlement -/

/-- Para 4: the order under r 19.20 "may be appropriate" where a future
proposal to discontinue or settle might not come to the attention of members
who might wish to take over the claim. The power itself exists only once
permission to continue has been given (r 19.20). -/
abbrev orderMayBeAppropriate (permissionGiven membersMightNotLearn : Bool) : Prop :=
  mayRestrictSettlement permissionGiven ∧ membersMightNotLearn = true

/-- Para 4 does not enlarge r 19.20: before permission to continue is given,
no order can be appropriate however likely it is that members will not
hear of a settlement. -/
theorem no_order_before_permission (m : Bool) : ¬ orderMayBeAppropriate false m := by
  simp [orderMayBeAppropriate, mayRestrictSettlement]

/-- Once a r 19.20 order is made, a settlement needs the court's
permission. -/
theorem order_then_permission_needed : settlementNeedsPermission true = true := rfl

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- A claimant notified on Friday 24 December 2027 of a dismissal on the
papers (r 19.15(9)) may ask in writing for an oral reconsideration up to
Friday 31 December 2027 (r 19.15(10)(a) allows 7 days, so weekends and bank
holidays count under r 2.8(4)). -/
example : mayRequestOralHearing ew (ymd 2027 12 24) (ymd 2027 12 31) true := by decide
example : ¬ mayRequestOralHearing ew (ymd 2027 12 24) (ymd 2028 1 1) true := by decide

/-- A claim brought by a member of a trade union, not under an s 996 order,
is within the practice direction and goes through r 19.17. -/
example : (Proceeding.claim ⟨.tradeUnion, false, true, true⟩).applies = true := rfl
example : procedure .tradeUnion false false = .r19_17 := rfl

end PD19A
end CPR
