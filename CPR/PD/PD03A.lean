import CPR.Part03.Main

/-!
# Practice Direction 3A: Striking out a statement of case

Supplements CPR r 3.4.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part03/pd_part03a>,
page "Updated: Saturday, 1 October 2022", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| 1.1     | Scope: applications under r 3.4(2)(a) and (b)                  | structural |
| 1.2     | Particulars of claim within r 3.4(2)(a): examples              | formalised (linked to `Part03.StatementOfCase`) |
| 1.3     | Claims within r 3.4(2)(b): examples                            | formalised |
| 1.4     | Defences within r 3.4(2)(a): examples                          | formalised |
| 1.5     | Strike out or summary judgment, or both                       | structural |
| 1.6     | "shall/will be struck out or dismissed" is automatic           | formalised |
| 2.1–2.5 | Claim forms referred to a judge by a court officer             | formalised |
| 3.1–3.5 | Defences referred to a judge by a court officer                | formalised |
| 4.1–4.2 | Own initiative at any time; judgment on striking out          | formalised |
| 5.1–5.2 | Applications: Part 23 and PD 23A; evidence                     | structural |
| 6.1     | Summary judgment under Part 24                                 | structural |

Counts: 7 formalised, 0 partial, 4 structural, 0 omitted.

## Source check

Rules cited: r 3.2 (consulting a judge), r 3.4(2)(a)–(b), r 18.1, Part 23,
Part 24. All are current on legislation.gov.uk. r 3.4(2) also has
grounds (c) (non-compliance) and (d) (SLAPP claims), which PD 3A does not
address; the examples here are linked to grounds (a) and (b) of
`Part03.StatementOfCase.mayStrikeOut`.

* [QA pd03a-para2-1] Para 2.1 reads "The judge may on they own initiative";
  "they" should be "their".
* [QA pd03a-para5-1] Para 5.1 says that Practice Direction 23A "requires all
  applications to be made as soon as possible and before allocation if
  possible". PD 23A (page "Updated: Saturday, 6 April 2024") says in
  para 2.5 that an application should be made as soon as it appears
  necessary or desirable, and says nothing about making it before
  allocation.
-/

namespace CPR
namespace PD03A

open Part03

/-! ## Paras 1.2–1.4: examples of r 3.4(2)(a) and (b) -/

/-- Para 1.2: features of particulars of claim that may bring them within
r 3.4(2)(a). -/
inductive ClaimDefect
  /-- (1) no facts indicating what the claim is about (e.g. "Money owed
  £5000"). -/
  | noFacts
  /-- (2) incoherent and making no sense. -/
  | incoherent
  /-- (3) coherent facts which, even if true, disclose no legally
  recognisable claim. -/
  | noLegalClaim
  deriving DecidableEq, Repr

/-- Para 1.3: features of a claim that may bring it within r 3.4(2)(b). -/
inductive AbuseFeature
  | vexatious
  | scurrilous
  | obviouslyIllFounded
  deriving DecidableEq, Repr

/-- Para 1.4: features of a defence that may bring it within r 3.4(2)(a). -/
inductive DefenceDefect
  /-- (1) a bare denial, or no coherent statement of facts. -/
  | bareDenial
  /-- (2) coherent facts that would not amount in law to a defence even if
  true. -/
  | noLegalDefence
  deriving DecidableEq, Repr

/-- What the court concludes about a statement of case, in the terms of the
para 1.2–1.4 examples. -/
structure Findings where
  claimDefects : List ClaimDefect
  abuse : List AbuseFeature
  defenceDefects : List DefenceDefect
  deriving DecidableEq, Repr

/-- The r 3.4(2) facts that follow from the para 1.2–1.4 findings, for a
statement of case of the given role. Claim defects bear only on a claimant's
statement of case; defence defects only on a defendant's. -/
def Findings.toStatement (f : Findings) (role : Role) : StatementOfCase where
  of := role
  noReasonableGrounds :=
    match role with
    | .claimant => !f.claimDefects.isEmpty
    | .defendant => !f.defenceDefects.isEmpty
  abuseOrObstruction := role == .claimant && !f.abuse.isEmpty
  failures := []
  slappClaim := false
  claimantShowedLikelySuccess := false

/-- Particulars of claim with any para 1.2 defect may be struck out under
r 3.4(2)(a). -/
theorem claim_defect_strikable (f : Findings) (h : f.claimDefects ≠ []) :
    (f.toStatement .claimant).mayStrikeOut := by
  left
  cases hc : f.claimDefects with
  | nil => exact absurd hc h
  | cons _ _ => simp [Findings.toStatement, hc]

/-- A bare denial may be struck out under r 3.4(2)(a). -/
theorem bare_denial_strikable :
    (Findings.toStatement ⟨[], [], [.bareDenial]⟩ .defendant).mayStrikeOut := by decide

/-- A vexatious claim may be struck out under r 3.4(2)(b). -/
example : (Findings.toStatement ⟨[], [.vexatious], []⟩ .claimant).mayStrikeOut := by decide

/-- Without any of the para 1.2–1.4 features (and with no other ground), the
examples give no power to strike out. -/
example : ¬ (Findings.toStatement ⟨[], [], []⟩ .claimant).mayStrikeOut := by decide

/-! ## Para 1.6: automatic striking out -/

/-- The wording of a rule, practice direction or order about striking out or
dismissal. -/
inductive Wording
  /-- "shall be struck out or dismissed". -/
  | shall
  /-- "will be struck out or dismissed". -/
  | will
  /-- Any other wording, e.g. "may be struck out". -/
  | other
  deriving DecidableEq, Repr

/-- Para 1.6: "shall" or "will" wording makes the striking out or dismissal
automatic, with no further order needed. -/
def Wording.automatic : Wording → Bool
  | .shall | .will => true
  | .other => false

/-! ## Paras 2–3: referral by a court officer -/

/-- Para 2.1: the court officer issues a claim form that may fall within
r 3.4(2)(a) or (b), and may then consult a judge under r 3.2 before
returning it or serving it. -/
structure Referral where
  /-- The officer believes the claim form may fall within r 3.4(2)(a)–(b). -/
  officerDoubts : Bool
  /-- The claim form has been issued. -/
  issued : Bool
  /-- The officer has consulted a judge (r 3.2). -/
  consulted : Bool
  deriving DecidableEq, Repr

/-- Para 2.1: the officer should issue the claim form even where they doubt
it; consulting a judge comes after issue. -/
def Referral.proper (r : Referral) : Bool := r.issued && (!r.consulted || r.officerDoubts)

/-- Para 2.3: orders the judge may make on a referred claim. -/
inductive ClaimOrder
  /-- (1) the claim be stayed until further order. -/
  | stay
  /-- (2) the claim form be retained and not served until the stay is lifted. -/
  | retainClaimForm
  /-- (3) no application to lift the stay be heard unless specified documents
  are filed. -/
  | documentsBeforeLifting
  /-- Any other order designed to ensure the claim proceeds in accordance
  with the rules (para 2.1, last sentence). -/
  | other
  deriving DecidableEq, Repr

/-- Paras 3.2 and 3.4: orders the judge may make on a referred defence. -/
inductive DefenceOrder
  /-- 3.2: strike the document out, with or without extending time for a
  proper defence. -/
  | strikeOut (extendTime : Bool)
  /-- 3.4: an order under r 18.1 to clarify the defence or give additional
  information, which may provide for strike-out on non-compliance. -/
  | r18Order (strikeOutIfNoCompliance : Bool)
  deriving DecidableEq, Repr

/-- [QA pd03a-para2-1] Paras 2.1 and 3.2: the judge's power on a referral
arises on the judge's own initiative. Para 3.2: a defence may be struck out
only if the judge decides it falls within r 3.4(2)(a) or (b).

Modelling choice: para 3.4 begins "Alternatively the judge may make an
order under rule 18.1". It is read as a power that does not depend on the
para 3.2 decision, so an order for clarification is available whatever the
judge decides about r 3.4(2)(a) or (b). -/
def mayMakeDefenceOrder (withinGround : Bool) : DefenceOrder → Bool
  | .strikeOut _ => withinGround
  | .r18Order _ => true

/-- Paras 2.5 and 3.5: a judge's decision to let a claim or defence proceed
does not prevent the other party applying for any order. -/
def otherPartyMayStillApply (_judgeLetItProceed : Bool) : Bool := true

theorem referral_no_bar (b : Bool) : otherPartyMayStillApply b = true := rfl

/-! ## Para 4: general provisions -/

/-- Para 4.1: the court may exercise its powers under r 3.4(2)(a)–(b) on
application or of its own initiative, at any time. Para 4.2: where a judge
strikes out at a hearing, the judge may enter judgment for the other party
as that party appears entitled to. -/
def mayEnterJudgment (struckOutAtHearing : Bool) : Bool := struckOutAtHearing

/-! ## Para 5: applications -/

/-- Para 5.2: whether evidence in support should be filed and served. Many
applications need none; the applicant should consider whether facts need
to be proved. Para 5.1 refers applicants to Part 23 and PD 23A
([QA pd03a-para5-1]: it describes PD 23A as requiring applications before
allocation, which PD 23A does not say). -/
def evidenceAdvisable (factsNeedProof : Bool) : Bool := factsNeedProof

end PD03A
end CPR
