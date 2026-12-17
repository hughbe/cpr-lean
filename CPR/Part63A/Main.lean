import CPR.Part30.Main
import CPR.Part16.Main

/-!
# CPR Part 63A: Financial List

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/63A> (stated to be up to
date to 14 December 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/financial-list>
(page "Updated: Monday, 30 January 2017"; the conventional URL `…/rules/part63a`
returns 404 and the index links to this one). The model follows the legislation.gov.uk text. The
justice.gov.uk text already carries the 1 October 2026 amendments of
S.I. 2026/817 ("must", "Business and Property Division", "President of the
Business and Property Division"; "judge" in r 63A.4(3) without the omitted
words). One difference:

* r 63A.2(1) [QA r63a-2-1]: justice.gov.uk reads "commenced in the Business
  and Property Division at the Rolls Building in London"; legislation.gov.uk
  reads "commenced in the [Business and Property Division at the Rolls
  Building]". S.I. 2026/817 substituted those words for "Commercial Court or
  the Chancery Division in London", so the words "in London" form no part of
  the rule. This is not a difference of substance (r 57A.1(a) puts the Rolls
  Building in London), and the model follows the legislation.gov.uk text
  (`properlyCommenced`).
* The other differences are "To the top" links and contents-table formatting
  [QA b3-part63a].

Money is in **pence** (`Part16.pounds`).

| Rule | Subject | Status |
|---|---|---|
| r 63A.1 | Scope; "Financial List claim"; "financial markets" | formalised |
| r 63A.2 | A single specialist list; commenced at the Rolls Building; joint responsibility | formalised |
| r 63A.3 | The CPR and PDs apply unless this Part or a PD provides otherwise | structural |
| r 63A.4 | Starting; designated Financial List judge; transfer; rr 58.5–58.13, 58.15 apply | formalised |

Counts (4 rules): formalised 3, partial 0, structural 1 (r 63A.3), omitted 0.
-/

namespace CPR
namespace Part63A

open Part16 (pounds)

/-! ## r 63A.1: scope and interpretation -/

/-- r 63A.1(2)(a): the subject matter a claim may principally relate to. -/
inductive Subject
  | loans
  | projectFinance
  | bankingTransactions
  /-- "derivatives and complex financial products". -/
  | derivativesAndComplexProducts
  | financialBenchmark
  | capitalOrCurrencyControls
  | bankGuarantees
  | bonds
  | debtSecurities
  | privateEquityDeals
  | hedgeFundDisputes
  | sovereignDebt
  | clearingAndSettlement
  deriving DecidableEq, Repr

/-- r 63A.1(3): markets included in "financial markets" (an inclusive list). -/
inductive Market
  /-- Fixed income: repos, bonds, credit derivatives, debt securities and
  commercial paper generally. -/
  | fixedIncome
  | equity
  | derivatives
  | loan
  | foreignCurrency
  | commodities
  deriving DecidableEq, Repr

/-- The facts about a claim relevant to r 63A.1(2). -/
structure Claim where
  /-- The listed subject matter the claim principally relates to, if any. -/
  principalSubject : Option Subject
  /-- The amount of the claim in pence (sterling, or its equivalent).

  Modelling choice: "£50 million or equivalent" is applied to the sterling
  equivalent of a foreign-currency claim, supplied here. -/
  value : Nat
  /-- (2)(b): the claim requires particular expertise in the financial markets. -/
  requiresMarketExpertise : Bool
  /-- (2)(c): it raises issues of general importance to the financial markets. -/
  generalImportance : Bool
  deriving DecidableEq, Repr

/-- r 63A.1(2)(a): the £50 million threshold, in pence. -/
def threshold : Nat := pounds 50000000

/-- r 63A.1(2): a "Financial List claim": (a) principally relates to a listed
subject **and** is for more than £50 million; or (b) requires particular
expertise in the financial markets; or (c) raises issues of general
importance to them. -/
abbrev Claim.isFinancialListClaim (c : Claim) : Prop :=
  (c.principalSubject.isSome = true ∧ threshold < c.value) ∨
    c.requiresMarketExpertise = true ∨ c.generalImportance = true

/-- A claim relating principally to listed subject matter, with no (b)/(c) feature. -/
def Claim.plain (s : Subject) (v : Nat) : Claim := ⟨some s, v, false, false⟩

/-- **The threshold is "more than" £50 million**: a loan claim for exactly
£50 million is not a Financial List claim under (a); £50,000,000.01 is. -/
example : ¬ (Claim.plain .loans (pounds 50000000)).isFinancialListClaim ∧
    (Claim.plain .loans (pounds 50000000 + 1)).isFinancialListClaim := by decide

/-- **Size alone is not enough**: a claim of any value outside the listed
subjects, needing no market expertise and raising no issue of general
importance, is not a Financial List claim. -/
theorem value_alone_insufficient (v : Nat) :
    ¬ (⟨none, v, false, false⟩ : Claim).isFinancialListClaim := by
  simp [Claim.isFinancialListClaim]

/-- **Limbs (b) and (c) have no value threshold**: a claim needing particular
market expertise qualifies whatever its value and subject. -/
theorem expertise_suffices (c : Claim) (h : c.requiresMarketExpertise = true) :
    c.isFinancialListClaim :=
  Or.inr (Or.inl h)

/-- Under (a), any listed subject over the threshold qualifies. -/
theorem listed_over_threshold (s : Subject) (v : Nat) (h : threshold < v) :
    (Claim.plain s v).isFinancialListClaim :=
  Or.inl ⟨rfl, h⟩

/-! ## r 63A.2: the specialist list -/

/-- Where a claim might be commenced. -/
inductive Venue
  /-- The Business and Property Division at the Rolls Building. -/
  | bpdRollsBuilding
  | elsewhere
  deriving DecidableEq, Repr

/-- r 63A.2(1): the Financial List is a single specialist list; claims in it
must be commenced in the Business and Property Division at the Rolls
Building. justice.gov.uk adds "in London" after "Rolls Building", words that
S.I. 2026/817 replaced [QA r63a-2-1]. -/
abbrev properlyCommenced (v : Venue) : Prop := v = .bpdRollsBuilding

/-- r 63A.2(2): those with joint overall responsibility for the list. -/
inductive Responsible
  | presidentOfBPD
  | judgeInChargeOfCommercialCourt
  deriving DecidableEq, Repr

def responsible : List Responsible := [.presidentOfBPD, .judgeInChargeOfCommercialCourt]

/-! ## r 63A.3: application of the CPR -/

/-- r 63A.3: the Rules and their practice directions apply to Financial List
claims unless Part 63A or a practice direction provides otherwise.
Structural. -/
def cprProvisionApplies (displacedByPart63AOrPD : Bool) : Bool := !displacedByPart63AOrPD

/-! ## r 63A.4: proceedings in the Financial List -/

/-- r 63A.4(1): a Financial List claim may be started in the Financial List.

Modelling choice: (1) is read as the condition for starting a claim there;
other claims may reach the list only by transfer. -/
abbrev mayStartInList (c : Claim) : Prop := c.isFinancialListClaim

/-- A judge, for r 63A.4(2)–(3). -/
structure Judge where
  /-- (3): authorised to try claims in the Financial List. -/
  authorisedForFinancialList : Bool
  deriving DecidableEq, Repr

/-- r 63A.4(3): a Financial List judge is a judge so authorised. -/
abbrev Judge.isFinancialListJudge (j : Judge) : Prop := j.authorisedForFinancialList = true

/-- r 63A.4(2): every claim in the list is allocated, at the first case
management conference, to a designated judge who is a Financial List judge. -/
structure Designation where
  judge : Judge
  /-- Made at the first CMC. -/
  atFirstCMC : Bool
  deriving DecidableEq, Repr

abbrev Designation.valid (d : Designation) : Prop :=
  d.atFirstCMC = true ∧ d.judge.isFinancialListJudge

/-- r 63A.4(4): a transfer out of the Financial List. r 30.5 applies, except
that a Financial List judge may order transfer to any other specialist list. -/
structure Transfer where
  /-- The transfer considered under r 30.5 (`Part30.ListTransfer`). -/
  underR30_5 : Part30.ListTransfer
  /-- Ordered by a Financial List judge. -/
  byFinancialListJudge : Bool
  /-- The destination is another specialist list. -/
  toOtherSpecialistList : Bool

/-- r 63A.4(4): the transfer may be ordered.

Modelling choice: the exception is read as an additional route that frees a
Financial List judge from the r 30.5 requirements (that the order be made by a
judge dealing with the destination list, and, between lists of the Business
and Property Division, the consent of the President or nominee). -/
abbrev Transfer.mayOrder (t : Transfer) : Prop :=
  t.underR30_5.valid ∨ (t.byFinancialListJudge = true ∧ t.toOtherSpecialistList = true)

/-- **A Financial List judge may send a claim to another specialist list
without the President's consent** that r 30.5(4) would otherwise require. -/
theorem fl_judge_needs_no_consent (t : Transfer) (hj : t.byFinancialListJudge = true)
    (hl : t.toOtherSpecialistList = true) (_hc : t.underR30_5.presidentOrNomineeConsent = false) :
    t.mayOrder :=
  Or.inr ⟨hj, hl⟩

/-- Without the r 63A.4(4) exception, the same transfer between Business and
Property Division lists would fail r 30.5(4). -/
theorem r30_5_alone_fails (t : Transfer) (hb : t.underR30_5.betweenBPDLists = true)
    (hc : t.underR30_5.presidentOrNomineeConsent = false) : ¬ t.underR30_5.valid :=
  Part30.bpd_needs_consent _ hb hc

/-- r 63A.4(5): rule 58.`n` applies to Financial List claims as it applies to
claims in the Commercial List: rr 58.5–58.13 and 58.15. -/
def part58Applies (n : Nat) : Bool := (5 ≤ n && n ≤ 13) || n == 15

/-- r 58.14 and rr 58.1–58.4 are not applied; exactly ten rules of Part 58 are. -/
example : part58Applies 14 = false ∧ part58Applies 4 = false ∧ part58Applies 15 = true ∧
    ((List.range 20).filter part58Applies).length = 10 := by decide

end Part63A
end CPR
