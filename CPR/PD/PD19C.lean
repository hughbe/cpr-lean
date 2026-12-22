import CPR.Part19.DerivativeAndGroup

/-!
# Practice Direction 19C: Derivative Claims

Supplements CPR Part 19 (as the page says; its rule references are to
rr 19.9–19.9F, renumbered rr 19.14–19.20 on 6 April 2023).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part19/pd_part19c>,
page "Updated: Thursday, 6 April 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026),
through `CPR/Part19/DerivativeAndGroup.lean`.

[QA pd19c-duplicate] This page is the text of the derivative claims
practice direction as it stood before 6 April 2023. justice.gov.uk also
serves "Practice Direction 19A – Derivative Claims" (`CPR/PD/PD19A.lean`),
whose paras 1 to 4 correspond to paras 1, 5, 6 and 7 of this page, with the
rule numbers in force since 6 April 2023 and the Business and Property
Division in place of the Chancery Division. PD 19A para 1 gives the scope by
reference to r 19.14(1), and PD 19A para 4 has only the second sentence of
para 7, as a statement about "The order under rule 19.20". The remaining
provisions of this page are now rules, or spent:

| PD 19C | Now |
|--------|-----|
| para 2(1) | r 19.14(2) (claim form headed "Derivative Claim") |
| para 2(2) | r 19.19(2) (the same words without "as the case requires") |
| para 3    | r 19.15(8)(b) |
| para 4    | r 19.15(4)(a) ("a notice in the prescribed form") |
| para 7, first sentence | r 19.20 |
| para 8    | spent (claims begun before 1 October 2007) |

The model below states what each paragraph says, and the theorems show
where the page agrees with the rules as they now are.

| Para | Subject                                                     | Status |
|------|-------------------------------------------------------------|--------|
| 1    | Scope; claims under an s 996 order excluded                 | formalised |
| 2    | Claim form heading; request for an indemnity for costs      | formalised (linked to rr 19.14(2), 19.19) |
| 3    | Application for an order delaying notice                    | formalised (compared with r 19.15(8)) |
| 4    | The form sent to the company or other body                  | formalised |
| 5    | The prima facie case decision; costs of volunteering        | formalised |
| 6    | Hearing of permission applications                          | formalised |
| 7    | Condition restricting discontinuance or settlement          | formalised (linked to r 19.20) |
| 8    | Transitional provisions (claims begun before 1 October 2007) | formalised |

Counts: 8 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

Rule 19.9A cited in paras 3, 4 and 5 was renumbered r 19.15, and rr 19.9 to
19.9F cited in para 8(1) were renumbered rr 19.14 to 19.20, by S.I. 2023/105
r 12 (6 April 2023). Para 6(1) assigns High Court applications to the
Chancery Division; since 1 October 2026 claims are in the Business and
Property Division (S.I. 2026/817), and PD 19A para 3(1) assigns them to an
Insolvency and Companies List of that Division. Para 6(2) refers to "a county
court". Para 4 says that the form to be sent to the company "is set out at
the end of this practice direction"; the page ends with para 8 and the link
"Derivative claims (PDF, 123 KB)", which para 8(2) gives as the former
r 19.9, and prints no form. These points show that the
page is the superseded text; they are recorded together as
[QA pd19c-duplicate], which asks for the page to be withdrawn.
-/

namespace CPR
namespace PD19C

open Date Part02 Calendar Part19.Derivative

/-! ## Para 1: scope -/

/-- Para 1(a)–(b): the practice direction applies to derivative claims,
under Chapter 1 of Part 11 of the Companies Act 2006 or otherwise, and to
applications for permission to continue or take them over, but not to claims
in pursuance of an order under s 996. r 19.14(1) applies to the same
derivative claims and makes the same exclusion. -/
def applies (c : Claim) : Bool := !c.underS996Order

/-- Para 1 applies to a claim exactly when the claim is not made in pursuance
of an order under s 996. PD 19A para 1 takes its scope from r 19.14(1), and
r 19.14(1)(b) excludes the same claims. -/
theorem applies_iff (c : Claim) : applies c = true ↔ c.underS996Order = false := by
  simp [applies]

/-! ## Para 2: the claim form -/

/-- Para 2(1): the claim form must be headed "Derivative claim". Since
6 April 2023 r 19.14(2) requires the heading "Derivative Claim"; the field
`Claim.headedDerivativeClaim` records it. -/
def headingOk (c : Claim) : Bool := c.headedDerivativeClaim

/-- Para 2(1) and r 19.14(2)–(3): a claim within the practice direction is
properly started exactly when it is headed as required and the body is a
defendant. -/
theorem started_iff (c : Claim) (h : applies c = true) :
    properlyStarted c ↔ headingOk c = true ∧ c.bodyIsDefendant = true := by
  have h' : c.underS996Order = false := by simpa [applies] using h
  simp [properlyStarted, headingOk, h']

/-- Para 2(2): where the claimant seeks an order that the company or other
body indemnify the claimant against liability for costs, "this should be
stated in the permission application or claim form or both, as the case
requires". r 19.19(2) has the same words without "as the case requires". -/
structure IndemnityRequest where
  /-- What the indemnity is to cover (r 19.19(1)). -/
  scope : IndemnityScope
  statedInPermissionApplication : Bool
  statedInClaimForm : Bool
  deriving DecidableEq, Repr

/-- Para 2(2): the request is stated where the case requires.

Modelling choice: "as the case requires" is read as requiring the request
to appear in the document that relates to the costs sought: the permission
application for costs of that application, the claim form for costs of the
claim, and both for both. -/
def IndemnityRequest.stated (r : IndemnityRequest) : Bool :=
  match r.scope with
  | .permissionApplication => r.statedInPermissionApplication
  | .claim => r.statedInClaimForm
  | .both => r.statedInPermissionApplication && r.statedInClaimForm

/-- A request stated in both documents is always stated where the case
requires. -/
theorem both_documents_enough (s : IndemnityScope) :
    IndemnityRequest.stated ⟨s, true, true⟩ = true := by
  cases s <;> rfl

/-! ## Para 3: application for an order delaying notice -/

/-- Para 3: an application for an order delaying notice to the company
(r 19.9A(7), now r 19.15(7)). -/
structure DelayApplication where
  /-- (a) the reasons are stated in the application notice. -/
  reasonsInNotice : Bool
  /-- (b) any written evidence in support is filed with it. -/
  evidenceFiledWithIt : Bool
  /-- r 19.15(8)(a): the application is made without notice. -/
  withoutNotice : Bool
  deriving DecidableEq, Repr

/-- Para 3(a)–(b). -/
def DelayApplication.complies (a : DelayApplication) : Bool :=
  a.reasonsInNotice && a.evidenceFiledWithIt

/-- r 19.15(8)(b), as substituted by S.I. 2023/105 r 12(16)(b): the same two
requirements. r 19.15(8)(a) adds only that the application may be made
without notice, which is a permission and not a requirement. -/
def DelayApplication.compliesWithRule (a : DelayApplication) : Bool :=
  a.reasonsInNotice && a.evidenceFiledWithIt

/-- Para 3 and r 19.15(8) impose the same requirements, whether or not the
application is made on notice. -/
theorem para3_is_r19_15_8 (a : DelayApplication) : a.complies = a.compliesWithRule := rfl

/-! ## Para 4: the form sent to the company or other body -/

/-- Para 4: the separate versions of the form required by r 19.9A(4)(a) (now
the "prescribed form" of r 19.15(4)(a)). -/
inductive FormVersion
  /-- The version for claims involving a company. -/
  | company
  /-- The version for claims involving a body corporate of another kind or a
  trade union (r 19.17(4)–(5) applies r 19.15 to them). -/
  | otherBodyOrTradeUnion
  deriving DecidableEq, Repr

/-- Para 4: the version of the form for each body. -/
def formFor : Body → FormVersion
  | .companyCA2006 => .company
  | .otherBodyCorporate | .tradeUnion => .otherBodyOrTradeUnion

/-! ## Para 5: early intervention by the company -/

/-- Para 5: whether the company will normally be allowed the costs of a
submission or attendance. A company that participates without an invitation
is not normally allowed those costs. PD 19A para 2 has the same words, with
"rule 19.15(9)" for "rule 19.9A(9)". -/
def costsNotNormallyExcluded (participated invited : Bool) : Bool := !participated || invited

theorem volunteer_no_costs : costsNotNormallyExcluded true false = false := rfl

/-! ## Para 6: hearing of applications -/

/-- Para 6: the courts as the page names them. -/
inductive Court
  /-- Para 6(1): the High Court, with assignment to the Chancery Division. -/
  | highCourtChanceryDivision
  /-- Para 6(2): "a county court". Since 22 April 2014 there is one County
  Court. -/
  | countyCourt
  deriving DecidableEq, Repr

/-- Para 6: the judge who decides. -/
inductive Judge
  | highCourtJudge
  | circuitJudge
  deriving DecidableEq, Repr

def judgeFor : Court → Judge
  | .highCourtChanceryDivision => .highCourtJudge
  | .countyCourt => .circuitJudge

/-! ## Para 7: discontinuance -/

/-- Para 7: the court may, as a condition of permission to continue or take
over a derivative claim, order that the claim not be discontinued, settled
or compromised without its permission. The power arises only on granting
permission, as under r 19.20. The second sentence of para 7 says that such a
condition may be appropriate where a future proposal to discontinue or settle
might not come to the attention of members who might have an interest in
taking over the claim; PD 19A para 4 says the same of an order under
r 19.20. -/
abbrev mayImposeCondition (permissionGranted : Bool) : Prop :=
  mayRestrictSettlement permissionGranted

/-- Para 7 and r 19.20 give the power on the same occasion. -/
theorem para7_is_r19_20 (p : Bool) : mayImposeCondition p ↔ mayRestrictSettlement p :=
  Iff.rfl

/-! ## Para 8: transitional provisions -/

/-- Para 8(1): the date the derivative claim rules came into force. -/
def newRulesFrom : Date := ofYMD 2007 10 1

/-- Para 8(2): the rules in force before 1 October 2007 (the former
r 19.9) apply to derivative claims begun before that date. -/
def formerRulesApply (begun : Date) : Bool := decide (begun.num < newRulesFrom.num)

/-! ## Dated examples -/

abbrev ymd := Date.ofYMD

/-- A derivative claim begun on 28 September 2007 is governed by the former
r 19.9; one begun on 1 October 2007 is governed by the rules then new. -/
example : formerRulesApply (ymd 2007 9 28) = true := by decide
example : formerRulesApply (ymd 2007 10 1) = false := by decide

/-- A trade union member's claim uses the second version of the form. -/
example : formFor .tradeUnion = .otherBodyOrTradeUnion := rfl

end PD19C
end CPR
