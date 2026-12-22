import CPR.Part02.Time

/-!
# CPR Part 45, Sections IV and V: the low value personal injury Protocols

Sources: Part 45 on legislation.gov.uk (up to date to 14 December 2026),
compared with the justice.gov.uk Part 45 page ("Updated: Saturday, 6 April
2024"), and PD 45 Tables
10–11 (page "Updated: Thursday, 28 March 2024"); see `CPR/Part45/Main.lean`
for URLs and the rule-status table of the whole Part. This file type-checks
on its own. As at 14 December 2026 the sources (both sites and the PD 45
page) show no difference of substance in Sections IV–V or Tables 10–11
(r 45.40(3) reads "determine", as substituted by S.I. 2024/839
r 11(5)).

## Points in the official text

* [QA r45-37-a] r 45.37(a) numbers both limbs "(i)": "(i) on the papers,
  Stage 3 Type A fixed costs; or (i) at a hearing, Stage 3 Type A and B
  fixed costs;". The second should be "(ii)" (see `r45_37`).
* [QA r45-59-r45-1-7-b-ii] r 45.1(7)(b)(ii) names "the Pre-action Protocol
  for Low Value Personal Injury Claims (Employers’ Liability and Public
  Liability) Claims", with "Claims" twice (see `Protocol.elpl`).

Section IV covers claims that have been or should have been started under
Part 8 in accordance with PD 49F (the Stage 3 Procedure) under the RTA
Protocol or the EL/PL Protocol (r 45.27). Section V covers claims that leave
the RTA Small Claims Protocol (whiplash portal claims).

| Rule / table | Status here |
|---|---|
| r 45.27 | formalised: scope |
| r 45.28 | formalised: only Table 10/11 costs and Section IX disbursements |
| r 45.29, Tables 10–11 | formalised: every cell; Types A, B, C |
| r 45.30 | formalised: order where judgment beats the defendant's Protocol offer |
| r 45.31 | formalised: child settlements, approved / not approved / approved later; (6) structural |
| r 45.32 | formalised |
| r 45.33 | formalised |
| r 45.34 | formalised: the £10,000 test excluding vehicle related damages |
| r 45.35 | formalised: when the court may cap costs at r 45.28; (3) exceptional circumstances; (4) interim payment cap |
| r 45.36 | formalised |
| r 45.37 | formalised |
| r 45.38 | formalised: the additional Type B fee and court fee, where the court orders them |
| r 45.39 | structural: Stage 1 and 2 costs already paid are taken into account |
| r 45.40 | formalised: when a costs-only application lies; (4) r 44.5 disapplied |
| r 45.41 | formalised: when the court may cap costs at fixed costs; the £10,000 / £5,000 valuations |
| r 45.42 | formalised: when Section VI applies as if under the RTA Protocol |

**Money is in pence.**
-/

namespace CPR
namespace Part45
namespace Protocols

open Date Part02

/-- `pounds n` is £`n` in pence. -/
def pounds (n : Nat) : Nat := n * 100

/-- r 45.1(7)(b): the relevant Protocol. -/
inductive Protocol
  /-- The Pre-Action Protocol for Personal Injury Claims in Road Traffic
  Accidents ("the RTA Protocol"): Table 10. -/
  | rta
  /-- The Pre-action Protocol for Low Value Personal Injury (Employers'
  Liability and Public Liability) Claims ("the EL/PL Protocol"): Table 11.
  [QA r45-59-r45-1-7-b-ii] r 45.1(7)(b)(ii) prints the title as "the
  Pre-action Protocol for Low Value Personal Injury Claims (Employers’
  Liability and Public Liability) Claims", with a surplus "Claims". -/
  | elpl
  deriving DecidableEq, Repr

/-- The items in Tables 10 and 11 (r 45.29(1)). -/
inductive Item
  | stage1
  | stage2
  /-- Stage 3 Type A fixed costs: the legal representative's costs. -/
  | typeA
  /-- Stage 3 Type B fixed costs: the advocate's costs. -/
  | typeB
  /-- Stage 3 Type C fixed costs: advice on the amount of damages where the
  claimant is a child. -/
  | typeC
  deriving DecidableEq, Repr

/-- **Tables 10 and 11** (pence). `over10000` says whether the value of the
claim for damages is more than £10,000.

| | RTA ≤ £10k | RTA > £10k | EL/PL ≤ £10k | EL/PL > £10k |
|---|---|---|---|---|
| Stage 1 | £200 | £200 | £300 | £300 |
| Stage 2 | £300 | £600 | £600 | £1,300 |
| Stage 3 Type A | £250 | £250 | £250 | £250 |
| Stage 3 Type B | £250 | £250 | £250 | £250 |
| Stage 3 Type C | £150 | £150 | £150 | £150 |
-/
def table (p : Protocol) (over10000 : Bool) (i : Item) : Nat :=
  match p, over10000, i with
  | .rta, _, .stage1 => pounds 200
  | .rta, false, .stage2 => pounds 300
  | .rta, true, .stage2 => pounds 600
  | .elpl, _, .stage1 => pounds 300
  | .elpl, false, .stage2 => pounds 600
  | .elpl, true, .stage2 => pounds 1300
  | _, _, .typeA => pounds 250
  | _, _, .typeB => pounds 250
  | _, _, .typeC => pounds 150

/-- Whether the value of the claim for damages (pence) is more than £10,000. -/
def over10000 (damages : Nat) : Bool := decide (pounds 10000 < damages)

/-- The sum of a list of table items. -/
def sumItems (p : Protocol) (o : Bool) (items : List Item) : Nat :=
  (items.map (table p o)).sum

/-- Stage 1 and 2 fixed costs. -/
def stages12 (p : Protocol) (o : Bool) : Nat := sumItems p o [.stage1, .stage2]

/-- Tables 10–11: EL/PL costs are never lower than RTA costs. -/
theorem elpl_ge_rta (o : Bool) (i : Item) : table .rta o i ≤ table .elpl o i := by
  cases o <;> cases i <;> decide

/-- Tables 10–11: a claim over £10,000 never attracts lower costs. -/
theorem over10000_ge (p : Protocol) (i : Item) : table p false i ≤ table p true i := by
  cases p <;> cases i <;> decide

/-- Tables 10–11: the Stage 3 items do not depend on the Protocol or the value. -/
theorem stage3_uniform (p p' : Protocol) (o o' : Bool) (i : Item)
    (h : i = .typeA ∨ i = .typeB ∨ i = .typeC) : table p o i = table p' o' i := by
  rcases h with h | h | h <;> subst h <;> cases p <;> cases p' <;> cases o <;> cases o' <;> rfl

/-- Table 10 boundary: Stage 2 is £300 for a £10,000 RTA claim and £600 for a
£10,000.01 claim. -/
example : table .rta (over10000 (pounds 10000)) .stage2 = pounds 300 := by decide
example : table .rta (over10000 (pounds 10000 + 1)) .stage2 = pounds 600 := by decide

/-! ## r 45.27–45.28: scope and the only costs allowed -/

/-- r 45.27(1): Section IV applies to claims that have been or should have
been started under Part 8 in accordance with PD 49F. -/
abbrev sectionIVApplies (startedOrShouldHaveStartedUnderStage3 : Bool) : Prop :=
  startedOrShouldHaveStartedUnderStage3 = true

/-- r 45.28: the only costs allowed are the Table 10/11 fixed costs and the
Section IX disbursements. -/
def allowedCosts (fixed disbursements : Nat) : Nat := fixed + disbursements

/-! ## r 45.30: judgment more than the defendant's Protocol offer -/

/-- How a Stage 3 claim is determined. -/
inductive Determination
  /-- On the papers. -/
  | papers
  /-- At a Stage 3 hearing. -/
  | hearing
  /-- At a Stage 3 hearing where the claimant is a child. -/
  | hearingChild
  deriving DecidableEq, Repr

/-- The Stage 3 items for a determination. -/
def stage3Items : Determination → List Item
  | .papers => [.typeA]
  | .hearing => [.typeA, .typeB]
  | .hearingChild => [.typeA, .typeB, .typeC]

/-- r 45.30: where r 36.30(1)(b) or (c) applies (judgment more than the
defendant's Protocol offer), the defendant pays (a) the Stage 1 and 2
fixed costs where not already paid, (b) the Stage 3 items for the mode of
determination, and (c) disbursements (added separately). -/
def r45_30 (p : Protocol) (o : Bool) (stages12AlreadyPaid : Bool) (det : Determination) : Nat :=
  (if stages12AlreadyPaid then 0 else stages12 p o) + sumItems p o (stage3Items det)

/-- r 45.30: an RTA claim over £10,000 decided at a hearing: £200 + £600 +
£250 + £250 = £1,300. -/
example : r45_30 .rta true false .hearing = pounds 1300 := by decide
/-- r 45.30: an EL/PL claim over £10,000 for a child decided at a hearing:
£300 + £1,300 + £250 + £250 + £150 = £2,250. -/
example : r45_30 .elpl true false .hearingChild = pounds 2250 := by decide

/-- r 45.30: the costs on the papers are no more than the costs at a hearing,
which are no more than the costs at a hearing where the claimant is a
child. -/
theorem r45_30_mono (p : Protocol) (o paid : Bool) :
    r45_30 p o paid .papers ≤ r45_30 p o paid .hearing ∧
      r45_30 p o paid .hearing ≤ r45_30 p o paid .hearingChild := by
  cases p <;> cases o <;> cases paid <;> decide

/-! ## r 45.31–45.32: child claimants -/

/-- r 45.31(1)(b): when the child settlement happens. -/
inductive ChildSettlement
  /-- (i) at Stage 2 of the relevant Protocol. -/
  | atStage2
  /-- (ii) after Stage 3 proceedings start, for more than the defendant's
  Protocol offer. -/
  | afterStage3Issue
  deriving DecidableEq, Repr

/-- The course of the approval application under r 45.31. -/
inductive ApprovalOutcome
  /-- (2) approved at the (first) settlement hearing. -/
  | approvedFirstHearing
  /-- (3) not approved at the first settlement hearing (and no later approval
  modelled). -/
  | notApproved
  /-- (4)–(5) not approved at the first hearing but approved at the second
  settlement hearing (Stage 2 case) or the Stage 3 hearing (Stage 3 case). -/
  | approvedLater
  /-- (7) a Stage 3 case not approved at the Stage 3 hearing. -/
  | notApprovedAtStage3Hearing
  deriving DecidableEq, Repr

/-- r 45.31(2), (3), (5), (7): the sums the court **shall** order the defendant to
pay (disbursements added separately; the r 45.31(6) discretionary extras
are not included).

Modelling choice: r 45.31(3) (Stage 1 and 2 costs where approval is
refused at the first hearing) and r 45.31(5) (Stage 3 A + C for the first
hearing and B for one hearing where approval is later given) are read as
cumulative where approval comes later; r 45.31(7) (Type A where a Stage 3
case is not approved at the Stage 3 hearing) is likewise added to the
r 45.31(3) sum.

r 45.31(7) begins "Where paragraph (1)(b)(ii) applies", so it gives nothing
for a settlement at Stage 2, which has no Stage 3 hearing. For that
combination the function returns the r 45.31(3) sum alone. -/
def r45_31 (p : Protocol) (o : Bool) : ChildSettlement → ApprovalOutcome → Nat
  | _, .approvedFirstHearing => stages12 p o + sumItems p o [.typeA, .typeB, .typeC]
  | _, .notApproved => stages12 p o
  | _, .approvedLater => stages12 p o + sumItems p o [.typeA, .typeC, .typeB]
  | .afterStage3Issue, .notApprovedAtStage3Hearing => stages12 p o + sumItems p o [.typeA]
  | .atStage2, .notApprovedAtStage3Hearing => stages12 p o

/-- r 45.31(7): for an RTA claim of no more than £10,000 settled after
Stage 3 proceedings start and not approved at the Stage 3 hearing, the
defendant pays Stage 1 £200, Stage 2 £300 and Type A £250, a total of £750.
The Type A sum is not added for a settlement at Stage 2. -/
example : r45_31 .rta false .afterStage3Issue .notApprovedAtStage3Hearing = 75000 ∧
    r45_31 .rta false .atStage2 .notApprovedAtStage3Hearing = 50000 := by decide

/-- r 45.31(6): the court's further discretion where approval comes later. -/
inductive R45_31_6Order
  /-- (a) the defendant pays an additional Type A and/or Type B. -/
  | defendantPaysExtra (typeA typeB : Bool)
  /-- (b) the claimant pays an amount equivalent to Type A and/or Type B. -/
  | claimantPays (typeA typeB : Bool)
  deriving DecidableEq, Repr

/-- r 45.31: approving the settlement never yields less than refusing it. -/
theorem r45_31_approval_ge (p : Protocol) (o : Bool) (c : ChildSettlement) :
    r45_31 p o c .notApproved ≤ r45_31 p o c .approvedFirstHearing := by
  cases p <;> cases o <;> cases c <;> decide

/-- r 45.32: a child's claim found not suitable for the Stage 3 Procedure:
Stage 1 and 2 plus Stage 3 Types A, B and C. -/
def r45_32 (p : Protocol) (o : Bool) : Nat := stages12 p o + sumItems p o [.typeA, .typeB, .typeC]

/-! ## r 45.33–45.34: additional amounts -/

/-- r 45.33: settlement after the Court Proceedings Pack is sent but before
Stage 3 proceedings are issued, for more than the defendant's Protocol
offer: an additional amount equal to Type A. -/
def r45_33Extra (p : Protocol) (o : Bool) (afterCPPBeforeIssue moreThanOffer : Bool) : Nat :=
  if afterCPPBeforeIssue && moreThanOffer then table p o .typeA else 0

/-- r 45.34: the value used for the £10,000 test: in an RTA Protocol claim
vehicle related damages are excluded (r 45.34(2)). -/
def r45_34Value (p : Protocol) (damages vehicleRelated : Nat) : Nat :=
  match p with
  | .rta => damages - vehicleRelated
  | .elpl => damages

/-- r 45.34(1): an additional amount equal to Type C where the value of the
claim for damages is more than £10,000 and a specialist's additional advice,
within their expertise and reasonably required to value the claim, has been
obtained. -/
def r45_34Extra (p : Protocol) (o : Bool) (damages vehicleRelated : Nat)
    (specialistAdviceWithinExpertiseReasonablyRequired : Bool) : Nat :=
  if pounds 10000 < r45_34Value p damages vehicleRelated
      && specialistAdviceWithinExpertiseReasonablyRequired
  then table p o .typeC else 0

/-- r 45.34(2): an RTA claim of £12,000 of which £3,000 is vehicle related
damages does not pass the £10,000 test; an EL/PL claim of £12,000 does. -/
example : r45_34Extra .rta true (pounds 12000) (pounds 3000) true = 0 := by decide
example : r45_34Extra .elpl true (pounds 12000) 0 true = pounds 150 := by decide

/-! ## r 45.35: failure to comply or electing not to continue -/

/-- The facts for r 45.35 where the claimant has left the Protocol and
started Part 7 proceedings and obtained judgment. -/
structure LeftProtocol where
  /-- (2)(a) the defendant did not proceed because the claimant gave
  insufficient information on the Claim Notification Form. -/
  insufficientCNF : Bool
  /-- (2)(b)(i) the claimant unreasonably discontinued the Protocol process. -/
  unreasonablyDiscontinued : Bool
  /-- (2)(b)(ii) the claimant unreasonably valued the claim at more than
  £25,000 to avoid the Protocol. -/
  unreasonablyOvervalued : Bool
  /-- (2)(b)(iii) the claimant acted unreasonably in any other way that caused
  the process to be discontinued. -/
  otherUnreasonableConduct : Bool
  /-- (2)(c) the claimant did not comply with the Protocol at all although
  the claim was within its scope. -/
  ignoredProtocol : Bool
  deriving DecidableEq, Repr

/-- r 45.35(2): when the court **may** limit the defendant's liability to the
r 45.28 fixed costs and Section IX disbursements. -/
abbrev mayLimitToProtocolCosts (l : LeftProtocol) : Prop :=
  l.insufficientCNF = true ∨ l.unreasonablyDiscontinued = true ∨
    l.unreasonablyOvervalued = true ∨ l.otherUnreasonableConduct = true ∨
    l.ignoredProtocol = true

/-- r 45.35(3): where the claimant did not comply with para 6.3A(2) of the RTA
Protocol, the court may not order the defendant to pay the claimant's costs
and disbursements save in exceptional circumstances. -/
abbrev mayOrderCostsDespite6_3A (complied6_3A exceptional : Bool) : Prop :=
  complied6_3A = true ∨ exceptional = true

/-- r 45.35(4): where proceedings were started under RTA Protocol para 7.29 or
EL/PL Protocol para 7.27 and the interim payment ordered is no more than
the one made under the Protocol, the defendant pays no more than Stage 1 and
2 fixed costs (plus disbursements). -/
def r45_35_4Cap (p : Protocol) (o : Bool) : Nat := stages12 p o

/-- r 45.35(5): nothing in Section VI or VII prevents a r 45.35 order. -/
def r45_35OverridesSectionsVIandVII : Bool := true

/-! ## r 45.36–45.38: settlement after issue, judgment not beating the offer, adjournment -/

/-- r 45.36(2)–(3): on a costs-only application under r 45.40 after Stage 3
proceedings were started: Stage 1 and 2 costs (where not already paid),
plus Type A if the settlement is more than the defendant's Protocol offer. -/
def r45_36 (p : Protocol) (o : Bool) (stages12AlreadyPaid moreThanOffer : Bool) : Nat :=
  (if stages12AlreadyPaid then 0 else stages12 p o) + (if moreThanOffer then table p o .typeA else 0)

/-- r 45.36: beating the Protocol offer is worth exactly one Type A fee (£250). -/
theorem r45_36_offer_worth_typeA (p : Protocol) (o paid : Bool) :
    r45_36 p o paid true = r45_36 p o paid false + pounds 250 := by
  cases p <;> cases o <;> cases paid <;> decide

/-- r 45.37: where r 36.30(1)(a) applies (judgment for no more than the
defendant's Protocol offer) the **claimant** pays Type A (papers) or Type A
and B (hearing), plus Stage 3 disbursements (not computed here).

[QA r45-37-a] Both limbs of r 45.37(a) are numbered "(i)" ("(i) on the
papers, ...; or (i) at a hearing, ..."); the model reads the second as (a)(ii).

Modelling choice: r 45.37 does not mention a child; a hearing involving a
child is treated as a hearing (A + B), Type C not being payable. -/
def r45_37 (p : Protocol) (o : Bool) : Determination → Nat
  | .papers => table p o .typeA
  | _ => sumItems p o [.typeA, .typeB]

/-- r 45.37: the claimant who fails to beat the offer at a hearing pays £500. -/
example : r45_37 .rta true .hearing = pounds 500 := by decide

/-- r 45.38: on adjourning a settlement hearing or Stage 3 hearing the court
may order a party to pay an additional Type B fee and the adjournment fee. -/
def r45_38Extra (p : Protocol) (o : Bool) (ordered : Bool) (courtFee : Nat) : Nat :=
  if ordered then table p o .typeB + courtFee else 0

/-! ## r 45.39–45.40 -/

/-- r 45.39: once the claim leaves the Protocol, any later costs order
(including Section VI or VII FRC) takes account of the Stage 1 and 2 costs
already paid.

Modelling choice: "take into account" is modelled as giving credit for the
sum paid, not exceeding the order. -/
def creditForStages12Paid (orderedCosts paidStages12 : Nat) : Nat := orderedCosts - paidStages12

/-- r 45.40(1): when a costs-only application lies after a claim is started
under Part 8 in accordance with PD 49F. -/
structure CostsOnly where
  /-- (a) agreement on all issues (including who pays costs), made or
  confirmed in writing. -/
  agreedAllIssuesInWriting : Bool
  /-- (b) failure to agree the amount of costs. -/
  amountNotAgreed : Bool
  /-- (c) proceedings started under Part 8 under PD 49F. -/
  stage3ProceedingsStarted : Bool
  deriving DecidableEq, Repr

/-- r 45.40(1)–(2): either party may then apply. -/
abbrev costsOnlyApplicationLies (c : CostsOnly) : Prop :=
  c.agreedAllIssuesInWriting = true ∧ c.amountNotAgreed = true ∧ c.stage3ProceedingsStarted = true

/-- r 45.40(4): r 44.5 (costs payable under a contract) does not apply. -/
def r44_5Applies : Bool := false

/-! ## Section V: the RTA Small Claims Protocol (rr 45.41–45.42) -/

/-- The facts for r 45.41: a claimant who did not comply with, or elected
not to continue under, the RTA Small Claims Protocol and started Part 7
proceedings not allocated to the small claims track, and obtained judgment. -/
structure LeftSmallClaimsProtocol where
  /-- The overall value placed on the claim by the claimant (pence). -/
  overallValuation : Nat
  /-- The value placed on the claim for damages for injury (pence). -/
  injuryValuation : Nat
  /-- (2)(a)(i): the court considers that valuation unreasonable. -/
  valuationUnreasonable : Bool
  /-- (2)(a)(ii): the claimant unreasonably elected not to proceed after the
  para 6.15(4)(b) RTA Protocol notification. -/
  unreasonableElection : Bool
  /-- (2)(a)(iii): other unreasonable conduct causing the process to end. -/
  otherUnreasonable : Bool
  /-- (2)(b): the claimant ignored the Protocol although the claim was within
  its scope. -/
  ignoredProtocol : Bool
  deriving DecidableEq, Repr

/-- r 45.41(2)(a)(i): valuing the claim above the RTA Small Claims Protocol
limits: more than £10,000 overall or more than £5,000 for injury. -/
def overvaluedOutOfProtocol (l : LeftSmallClaimsProtocol) : Bool :=
  decide (pounds 10000 < l.overallValuation) || decide (pounds 5000 < l.injuryValuation)

/-- r 45.41(2): when the court may limit the defendant's liability to fixed
costs and the PD 27B paras 1.13–1.14 disbursements. PD 27B is modelled in
`CPR/PD/PD27B/`; `PD27B.r45_41_and_para1_8` relates this rule to PD 27B
para 1.8(2)(a). -/
abbrev r45_41MayLimit (l : LeftSmallClaimsProtocol) : Prop :=
  (l.valuationUnreasonable = true ∧ overvaluedOutOfProtocol l = true)
    ∨ l.unreasonableElection = true ∨ l.otherUnreasonable = true ∨ l.ignoredProtocol = true

/-- r 45.41(2)(a)(i) boundary: an injury valuation of exactly £5,000 (overall
£9,000) is not an overvaluation; £5,000.01 is. -/
example : overvaluedOutOfProtocol ⟨pounds 9000, pounds 5000, true, false, false, false⟩ = false := by
  decide
example : overvaluedOutOfProtocol ⟨pounds 9000, pounds 5000 + 1, true, false, false, false⟩ = true := by
  decide

/-- r 45.42: whether Section VI applies "as though the claim had started under
the RTA Protocol" to a claim that left the RTA Small Claims Protocol and did
not proceed under the RTA Protocol, unless a r 45.41 order is made or the
claim left because a party became a protected party (r 21.1(2)). -/
def r45_42SectionVIApplies (leftSmallClaimsProtocol proceededUnderRTAProtocol r45_41OrderMade
    protectedParty : Bool) : Bool :=
  leftSmallClaimsProtocol && !proceededUnderRTAProtocol && !r45_41OrderMade && !protectedParty

end Protocols
end Part45
end CPR
