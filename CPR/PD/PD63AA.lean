import CPR.Part63A.Main

/-!
# Practice Direction 63AA: Financial List

Supplements CPR Part 63A.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/financial-list/practice-direction-63aa-financial-list>,
page "Updated: Tuesday, 7 February 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| 1.1     | Scope                                                         | structural |
| 1.2     | Proceedings heard by a Financial List judge; urgent applications; enforcement | formalised |
| 1.3     | References to a Master or District Judge read as a Financial List judge | formalised |
| 1.4     | The Admiralty and Commercial Registry as administrative office | structural |
| 2.1–2.2 | Where claims are issued; marking of the claim form            | formalised (linked to `Part63A.properlyCommenced`) |
| 2.3     | Practice forms for Part 7 and Part 8 claims                   | formalised |
| 3.1–3.3 | Applications before issue                                     | formalised |
| 4.1–4.6 | Transfer to and from the Financial List                       | formalised (4.6 structural) |
| 5.1     | PD 58 paras 5 to 14 apply                                     | formalised |
| 6.1–6.2 | Financial Markets Test Case Scheme: qualifying claims         | formalised (linked to `Part63A.Claim.isFinancialListClaim`) |
| 6.3–6.5 | Parties, claim form and procedure in the Scheme               | formalised |

Counts: 9 formalised, 0 partial, 2 structural, 0 omitted.

## Source check

The rules cited in the practice direction (rr 30.3, 30.5, Part 63A) are
current on legislation.gov.uk to 14 December 2026. The names "King's Bench
Division" and "Business and Property Division" in paras 1.2 and 2.2 are
those of the rules as amended from 1 October 2026 by S.I. 2026/817
(r 63A.2). Points in the text:

* [QA pd63aa-para2-3] Para 2.3 requires a claimant to use "practice form NI
  (CCFL)" for a Part 7 claim. The Part 7 claim form is numbered N1, with the
  figure one; the companion reference to "practice form N208(CCFL)" for
  Part 8 claims uses the number of the Part 8 form N208.
* [QA pd63aa-para2-1] Para 2.1 requires claims to be issued "in either the
  Chancery Registry or the Admiralty and Commercial Registry". On
  legislation.gov.uk r 63A.2(1) requires them to be commenced in the
  "Business and Property Division at the Rolls Building", words substituted
  on 1 October 2026 for "Commercial Court or the Chancery Division in London"
  (S.I. 2026/817, r 21(1)(a)(ii)). Paras 1.2 and 2.2 use the name of the
  Business and Property Division; para 2.1 keeps a registry named after the
  Chancery Division (`Registry`).
-/

namespace CPR
namespace PD63AA

/-! ## Para 1.2–1.3: who hears proceedings in the list -/

/-- The judges named in paras 1.2–1.3. -/
inductive Judge
  /-- A Financial List judge (r 63A.4(3)). -/
  | financialList
  /-- The judge allocated to the claim (r 63A.4(2): the designated judge,
  who is a Financial List judge). -/
  | allocated
  /-- Another judge of the King's Bench Division or the Business and
  Property Division. -/
  | otherKBDOrBPD
  /-- A Master of the King's Bench Division or of the Business and Property
  Division, or a District Judge. -/
  | masterOrDJ
  deriving DecidableEq, Repr

/-- The matter, for para 1.2. -/
inductive Matter
  /-- (a) an urgent or vacation application. -/
  | urgentOrVacation
  /-- (b) enforcement of a Financial List judgment or order for the payment
  of money. -/
  | moneyEnforcement
  /-- Anything else, including an appeal from a Master or District Judge's
  decision made before transfer into the list. -/
  | other
  deriving DecidableEq, Repr

/-- The facts that decide para 1.2. -/
structure HearingFacts where
  /-- A Financial List judge is available. -/
  flJudgeAvailable : Bool
  /-- (b): the court has ordered otherwise. -/
  courtOrdersOtherwise : Bool
  /-- (b): the allocated judge has directed that enforcement go to a Master
  or District Judge. -/
  allocatedJudgeDirects : Bool
  deriving DecidableEq, Repr

/-- Para 1.2: the judge may hear or determine the matter.

Under (b) an application to enforce a money judgment goes to the allocated
judge, or to a Master or District Judge if that judge so directs, unless the
court orders otherwise.

Modelling choice: where the court orders otherwise, the order itself decides
who deals with the application. That is not modelled, and any Financial List
judge is then treated as able to deal with it. -/
def mayHear (f : HearingFacts) : Matter → Judge → Bool
  | .moneyEnforcement, .financialList => f.courtOrdersOtherwise
  | _, .financialList => true
  | _, .allocated => true
  | .urgentOrVacation, .otherKBDOrBPD => !f.flJudgeAvailable
  | .moneyEnforcement, .masterOrDJ => !f.courtOrdersOtherwise && f.allocatedJudgeDirects
  | _, _ => false

/-- A Master never hears enforcement unless the allocated judge so directs. -/
theorem master_needs_direction (f : HearingFacts) (h : f.allocatedJudgeDirects = false) :
    mayHear f .moneyEnforcement .masterOrDJ = false := by
  simp [mayHear, h]

/-- Other matters, including appeals from pre-transfer decisions of a Master
or District Judge, go only to a Financial List judge. -/
theorem appeals_to_fl_judge (f : HearingFacts) (j : Judge) (h : mayHear f .other j = true) :
    j = .financialList ∨ j = .allocated := by
  cases j <;> simp_all [mayHear]

/-- Para 1.3: in other practice directions, a reference to a Master or
District Judge is read, for Financial List claims, as a reference to a
Financial List judge. -/
def readReference (inFinancialList : Bool) (j : Judge) : Judge :=
  if inFinancialList && j == .masterOrDJ then .financialList else j

/-! ## Para 2: starting proceedings -/

/-- Para 2.1: the registries in which a claim may be issued. Both are at the
Rolls Building (para 1.4; r 63A.2(1)).

[QA pd63aa-para2-1] Para 2.1 names "the Chancery Registry"; since 1 October
2026 r 63A.2(1) names the Business and Property Division in place of the
Commercial Court and the Chancery Division (S.I. 2026/817, r 21(1)(a)(ii)). -/
inductive Registry
  | chancery
  | admiraltyAndCommercial
  | other
  deriving DecidableEq, Repr

/-- Para 2.1: issue in a permitted registry. -/
def Registry.permitted : Registry → Bool
  | .other => false
  | _ => true

/-- Where the registry sits, for r 63A.2(1). -/
def Registry.venue : Registry → Part63A.Venue
  | .other => .elsewhere
  | _ => .bpdRollsBuilding

/-- A claim issued in a registry para 2.1 permits is commenced in the
Business and Property Division at the Rolls Building, as r 63A.2(1)
requires. -/
theorem para2_1_meets_r63A_2 (r : Registry) (h : r.permitted = true) :
    Part63A.properlyCommenced r.venue := by
  cases r <;> simp_all [Registry.permitted, Registry.venue, Part63A.properlyCommenced]

/-- Para 2.2: the claim form is marked "Business and Property Division,
Financial List". Para 2.3: the practice form. -/
inductive ClaimProcedure
  | part7
  | part8
  /-- An arbitration claim, for which para 2.3 prescribes no form. -/
  | arbitration
  deriving DecidableEq, Repr

/-- Para 2.3: the practice form to be used. [QA pd63aa-para2-3] -/
def practiceForm : ClaimProcedure → Option String
  | .part7 => some "N1(CCFL)"
  | .part8 => some "N208(CCFL)"
  | .arbitration => none

/-! ## Para 3: applications before issue -/

/-- Paras 3.1–3.2: an application before issue by an intending Financial
List claimant. -/
structure PreIssueApplication where
  /-- 3.1: made to a Financial List judge. -/
  toFLJudge : Bool
  /-- 3.2: the evidence states the intention to bring proceedings in the
  list. -/
  evidenceStatesIntention : Bool
  deriving DecidableEq, Repr

def PreIssueApplication.complies (a : PreIssueApplication) : Bool :=
  a.toFLJudge && a.evidenceStatesIntention

/-- Para 3.3: the Financial List judge may adjourn the application to a
Master or a non-Financial List judge if the proceedings should not be
brought in the list. -/
abbrev mayAdjournAway (shouldNotBeInList : Bool) : Prop := shouldNotBeInList = true

/-! ## Para 4: transfer -/

/-- Para 4.2: what a judge other than a Financial List judge may do with an
application to transfer into the list. -/
inductive NonFLResponse
  | adjournToFLJudge
  | dismiss
  deriving DecidableEq, Repr

/-- Paras 4.1–4.2: a judge's powers on an application to transfer into the
list. Only a Financial List judge may order the transfer (r 30.5(3) and
para 4.1); any other judge may only adjourn or dismiss. -/
inductive TransferInResponse
  | order
  | nonFL (r : NonFLResponse)
  deriving DecidableEq, Repr

def mayRespond (isFLJudge : Bool) : TransferInResponse → Bool
  | .order => isFLJudge
  | .nonFL _ => !isFLJudge

theorem only_fl_judge_orders : mayRespond false .order = false := rfl

/-- Paras 4.3–4.4: a transfer order made by a Financial List judge. -/
structure TransferOrder where
  /-- 4.4: the applicant gave notice of the application to the court in
  which the claim was proceeding, and the judge is satisfied of it. -/
  noticeToCurrentCourt : Bool
  /-- 4.3(a): the order transfers the proceedings to the Royal Courts of
  Justice. -/
  toRCJ : Bool
  deriving DecidableEq, Repr

def TransferOrder.valid (t : TransferOrder) : Bool := t.noticeToCurrentCourt && t.toRCJ

/-- Para 4.5: a defendant's application to transfer out of the list should
be made promptly and normally not later than the first case management
conference. -/
abbrev transferOutNormallyInTime (cmc applied : Date) : Prop := applied.num ≤ cmc.num

/-! ## Para 5.1: Practice Direction 58 -/

/-- Para 5.1: PD 58 para `n` applies to Financial List claims as to
Commercial Court claims. -/
def pd58Applies (n : Nat) : Bool := 5 ≤ n && n ≤ 14

/-- Ten paragraphs of PD 58 apply; paras 1 to 4 (scope, starting claims,
applications before issue, transfer) do not, PD 63AA paras 1 to 4 taking
their place. -/
example : ((List.range 20).filter pd58Applies).length = 10 ∧ pd58Applies 4 = false := by decide

/-! ## Para 6: Financial Markets Test Case Scheme -/

/-- Para 6.1: the features of a claim that make it a qualifying claim. -/
structure TestCase where
  /-- The claim as classified under r 63A.1(2). -/
  claim : Part63A.Claim
  /-- Started in the Financial List. -/
  startedInList : Bool
  /-- Raises issues of general importance. -/
  generalImportance : Bool
  /-- Immediately relevant authoritative English law guidance is needed. -/
  guidanceNeeded : Bool

/-- Para 6.1: a qualifying claim. -/
abbrev TestCase.qualifying (t : TestCase) : Prop :=
  t.claim.isFinancialListClaim ∧ t.startedInList = true ∧ t.generalImportance = true ∧
    t.guidanceNeeded = true

/-- A qualifying claim is one that r 63A.4(1) allows to be started in the
list. -/
theorem qualifying_may_start (t : TestCase) (h : t.qualifying) :
    Part63A.mayStartInList t.claim := h.1

/-- Para 6.3: the parties to a Scheme claim. -/
structure SchemeParties where
  /-- The claimant is or was actively in business in the relevant market. -/
  claimantInMarket : Bool
  /-- So is the defendant. -/
  defendantInMarket : Bool
  /-- The claim is brought by mutual agreement. -/
  mutualAgreement : Bool
  /-- The defendant has opposing interests on how the issues should be
  resolved. -/
  opposingInterests : Bool
  deriving DecidableEq, Repr

def SchemeParties.valid (p : SchemeParties) : Bool :=
  p.claimantInMarket && p.defendantInMarket && p.mutualAgreement && p.opposingInterests

/-- Para 6.2: no present cause of action between the parties is needed;
the Scheme claim depends only on the matters in paras 6.1 and 6.3. -/
abbrev mayIssueSchemeClaim (t : TestCase) (p : SchemeParties) (_causeOfAction : Bool) : Prop :=
  t.qualifying ∧ p.valid = true

/-- Para 6.5(a): what the judge at the first CMC or summary application must
be satisfied of before the claim proceeds to trial or summary
determination. -/
structure ProceedConditions where
  qualifying : Bool
  /-- It can be satisfactorily determined as a test case. -/
  determinableAsTestCase : Bool
  /-- The arguments of all with opposing interests will be properly put by
  those represented (with any body joined by permission). -/
  allArgumentsPut : Bool
  deriving DecidableEq, Repr

def ProceedConditions.met (c : ProceedConditions) : Bool :=
  c.qualifying && c.determinableAsTestCase && c.allArgumentsPut

/-- Para 6.5(d): the court that may hear the trial in a case of particular
importance or urgency. -/
inductive TrialCourt
  | singleFLJudge
  | twoFLJudges
  | flJudgeAndLordJustice
  deriving DecidableEq, Repr

def TrialCourt.available (importantOrUrgent : Bool) : TrialCourt → Bool
  | .singleFLJudge => true
  | _ => importantOrUrgent

/-- Para 6.5(c): the general rule on costs in the Scheme is no order as to
costs. -/
inductive CostsGeneralRule
  | noOrder
  | loserPays
  deriving DecidableEq, Repr

def costsGeneralRule (inScheme : Bool) : CostsGeneralRule :=
  if inScheme then .noOrder else .loserPays

/-! ## Examples -/

/-- A sovereign debt claim worth £60 million, requiring no special
expertise, raising issues of general importance on which guidance is
needed, and started in the list, is a qualifying claim. -/
example : TestCase.qualifying
    ⟨Part63A.Claim.plain .sovereignDebt (Part63A.threshold + 1000000000), true, true, true⟩ :=
  ⟨Part63A.listed_over_threshold _ _ (by decide), rfl, rfl, rfl⟩

example : mayHear ⟨false, false, false⟩ .urgentOrVacation .otherKBDOrBPD = true := rfl
example : mayHear ⟨true, false, false⟩ .urgentOrVacation .otherKBDOrBPD = false := rfl

/-- Para 1.2(b): without an order of the court or a direction of the
allocated judge, an application to enforce a money judgment goes to the
allocated judge and to no other judge. -/
example : mayHear ⟨true, false, false⟩ .moneyEnforcement .allocated = true ∧
    mayHear ⟨true, false, false⟩ .moneyEnforcement .financialList = false ∧
    mayHear ⟨true, false, false⟩ .moneyEnforcement .masterOrDJ = false := ⟨rfl, rfl, rfl⟩

end PD63AA
end CPR
