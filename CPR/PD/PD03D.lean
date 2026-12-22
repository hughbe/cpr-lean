import CPR.Part03.Costs

/-!
# Practice Direction 3D: Costs management

Supplements CPR Part 3 (Section II, rr 3.12–3.18).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part03/practice-direction-3e-costs-management>,
page "Updated: Thursday, 24 November 2022", as served on 18 December 2026.
The page's own heading reads "PRACTICE DIRECTION 3D – COSTS MANAGEMENT",
and that number is used here; the address carries "3e". Practice directions
are not published on legislation.gov.uk, so the justice.gov.uk page is the
only published text. The rules it refers to are read from legislation.gov.uk
(SI 1998/3132, up to date to 14 Dec 2026).

| Para  | Subject                                                        | Status |
|-------|----------------------------------------------------------------|--------|
| 1     | Claimant with life expectancy of 5 years or less               | formalised |
| 2     | Cases where a budget order may be particularly appropriate     | formalised (linked to r 3.12) |
| 3     | Documents to be lodged: Precedent H, budget discussion report, Precedent T | formalised |
| 4     | Budget format; first page only for smaller cases               | formalised (linked to r 3.13(1)) |
| 5     | Reasonable and proportionate costs of each phase               | structural |
| 6–7   | Where work goes in the budget; advice and correspondence in each phase | formalised (the phase table) |
| 8     | Budgeting costs not claimed in any phase; r 3.15(5) figures    | formalised (linked to r 3.15(5)) |
| 9     | Contingent costs; disputed costs                               | formalised |
| 10    | Assumptions                                                    | formalised |
| 11    | Budget discussion reports                                      | formalised (linked to r 3.13(2)) |
| 12    | Review of budgeted costs: no detailed assessment in advance    | structural |
| 13    | Oppressive behaviour                                           | structural |

Counts: 9 formalised, 0 partial, 3 structural, 0 omitted.

## Source check

Rules cited: Section II of Part 3, rr 3.13(2), 3.15(5), 3.15A and
44.3(5), 44.4(3), and Practice Direction 22 (which gives the statement of
truth for a costs budget). All are current on legislation.gov.uk and on
the PD 22 page.

* [QA pd03d-table-amendments] In the table after para 10, the row for the
  "Issue/statements of case" phase lists "Amendments to statements of case"
  as the last item of the "Includes" column, and its "Does NOT include"
  column is empty. Para 9 gives "applications to amend" as an example of a
  contingent cost, which is outside the main phases (`Item.phase`,
  `amendment_and_application_part_company`).
* [QA pd03d-slips] Para 1 reads "disapply cost management"; rr 3.12 to 3.18
  and the heading of the practice direction say "costs management". Para
  3(a) reads "Both are annexed, to this practice direction", with a comma
  after "annexed". Para 10(a) reads "in exceptional circumstance".
* [QA pd03d-contents] The contents table gives the first heading as
  "Production of costs budget"; the body heading is "A. Production of Costs
  Budgets". The body headings carry the letters A to G, which the contents
  table does not show.
* [QA pd03d-justice-url] The page's address reads
  `.../part03/practice-direction-3e-costs-management`, while the practice
  direction is numbered 3D in its heading. The costs capping practice
  direction, headed "PRACTICE DIRECTION 3E – COSTS CAPPING", is at
  `.../part03/practice-direction-3f-costs-capping`, so both addresses carry
  a letter one higher than the heading.
-/

namespace CPR
namespace PD03D

open Part03.CostsManagement

/-! ## Para 1: limited life expectancy -/

/-- Para 1: where the claimant's remaining life expectancy is 5 years or
less, the court will ordinarily disapply costs management under Section II
of Part 3. `lifeExpectancyYears` is the remaining life expectancy in whole
years, if limited. [QA pd03d-slips] Para 1 prints "cost management". -/
def ordinarilyDisapply (lifeExpectancyYears : Option Nat) : Bool :=
  match lifeExpectancyYears with
  | some y => decide (y ≤ 5)
  | none => false

example : ordinarilyDisapply (some 5) = true := by decide
example : ordinarilyDisapply (some 6) = false := by decide

/-! ## Para 2: when an order for budgets may be appropriate -/

/-- Para 2(a)–(f): cases where an order for costs budgets may be
particularly appropriate. -/
inductive AppropriateCase
  /-- (a) unfair prejudice petitions under s 994 Companies Act 2006. -/
  | unfairPrejudice
  /-- (b) disqualification proceedings under the Company Directors
  Disqualification Act 1986. -/
  | disqualification
  /-- (c) applications under the Trusts of Land and Appointment of Trustees
  Act 1996. -/
  | trustsOfLand
  /-- (d) claims under the Inheritance (Provision for Family and
  Dependants) Act 1975. -/
  | inheritance
  /-- (e) Part 8 or other claims with a substantial dispute of fact or
  likely to require oral evidence or extensive disclosure. -/
  | substantialDispute
  /-- (f) personal injury and clinical negligence cases where the value of
  the claim is £10 million or more. -/
  | highValuePI
  deriving DecidableEq, Repr

/-- Para 2(f) concerns claims that r 3.12(1)(a) takes outside costs
management: a claim for £10 million or more commenced on or after
22 April 2014 is subject to Section II only if the court orders so under
r 3.12(1A). -/
theorem para2f_needs_order (c : Claim) (p : Nat)
    (hd : valueExceptionStart.num ≤ c.commenced.num) (hv : c.value = .quantified p)
    (hp : tenMillion ≤ p) : c.sectionApplies ↔ c.courtOrderedApplication = true := by
  constructor
  · intro h
    cases ho : c.courtOrderedApplication
    · exact absurd h (Claim.not_applies_ten_million c p hd hv hp ho)
    · rfl
  · intro h; exact Or.inr h

/-! ## Paras 3–4: documents and format -/

/-- Para 3: the documents lodged for costs budgeting. -/
inductive Precedent
  /-- Precedent H, the budget (Annex A). -/
  | H
  /-- Precedent R, the budget discussion report (Annex B). -/
  | R
  /-- Precedent T, for variations under r 3.15A (Annex C). -/
  | T
  deriving DecidableEq, Repr

/-- Para 3(a): save in exceptional circumstances or where the court orders
otherwise, the parties are not expected to lodge anything other than
Precedent H and the budget discussion report; para 3(b): Precedent T is
used for a variation under r 3.15A. -/
def expectedForLodging (variation : Bool) : List Precedent :=
  if variation then [.T] else [.H, .R]

/-- £25,000, in pounds (para 4(b)). -/
def twentyFiveThousand : Nat := 25000

/-- Para 4(b): only the first page of Precedent H is used where the party's
total costs (incurred and estimated) do not exceed £25,000 or the value of
the claim stated on the claim form is less than £50,000. Amounts in pounds.

Modelling choice: a claim form that states no value satisfies only the
costs limb. -/
def firstPageOnly (totalCosts : Nat) (statedValue : Option Nat) : Bool :=
  decide (totalCosts ≤ twentyFiveThousand) ||
    match statedValue with
    | some v => decide (v < fiftyThousand)
    | none => false

/-- Para 4(b) and r 3.13(1)(a) use the same £50,000 line: whenever the
budget is due with the directions questionnaire under r 3.13(1)(a), only the
first page of Precedent H is used. -/
theorem dq_budget_first_page (costs v : Nat)
    (h : budgetTime (some v) = .withDirectionsQuestionnaire) : firstPageOnly costs (some v) = true := by
  simp only [budgetTime] at h
  by_cases hv : v < fiftyThousand
  · simp [firstPageOnly, hv]
  · simp [hv] at h

example : firstPageOnly 30000 (some 49999) = true := by decide
example : firstPageOnly 25000 (some 80000) = true := by decide
example : firstPageOnly 25001 (some 50000) = false := by decide

/-- Para 10(b): written assumptions are not normally required where only
the first page is lodged. -/
def assumptionsNormallyRequired (totalCosts : Nat) (statedValue : Option Nat) : Bool :=
  !firstPageOnly totalCosts statedValue

/-! ## Paras 6–9: the phases of the budget -/

/-- The phases of Precedent H in the para 6 table. -/
inductive Phase
  | preAction
  | issueStatementsOfCase
  | cmc
  | disclosure
  | witnessStatements
  | expertReports
  | ptr
  | trialPreparation
  | trial
  | adrSettlement
  /-- Para 9: the contingent cost sections. -/
  | contingent
  deriving DecidableEq, Repr

def Phase.all : List Phase :=
  [.preAction, .issueStatementsOfCase, .cmc, .disclosure, .witnessStatements, .expertReports,
   .ptr, .trialPreparation, .trial, .adrSettlement, .contingent]

theorem Phase.mem_all (p : Phase) : p ∈ Phase.all := by cases p <;> decide

/-- Items of work whose phase is settled by the para 6 table (its "Includes"
or "Does NOT include" column, or a note) or by para 9. -/
inductive Item
  /-- Preparation of the costs budget for the first CMC (para 8). -/
  | budgetPreparation
  /-- Amendments to statements of case. The table lists them in the
  "Includes" column of the "Issue/statements of case" row
  ([QA pd03d-table-amendments]). -/
  | amendments
  /-- Arranging for witnesses or experts to attend trial. -/
  | arrangingAttendance
  /-- Obtaining permission to adduce expert evidence. The table says
  "include in CMC or a separate application"; `Item.phase` gives the CMC
  phase. -/
  | expertPermission
  /-- Counsel's brief fee for trial. -/
  | briefFee
  /-- Assembling or copying bundles (not fee earners' work). -/
  | copyingBundles
  /-- The trial of preliminary issues, applications to amend, applications
  for disclosure against third parties, applications about meaning in libel
  cases (the para 9 examples). -/
  | contingentApplication
  deriving DecidableEq, Repr

/-- Where the para 6 table and para 9 place each item. `none` means the item
is not claimed in any phase. -/
def Item.phase : Item → Option Phase
  | .budgetPreparation => none
  | .amendments => some .issueStatementsOfCase
  | .arrangingAttendance => some .trialPreparation
  | .expertPermission => some .cmc
  | .briefFee => some .trialPreparation
  | .copyingBundles => none
  | .contingentApplication => some .contingent

/-- Para 8: the cost of preparing the budget is claimed in no phase; the
r 3.15(5) figures are inserted after approval. Those figures are at most the
higher of £1,000 and 1% of the incurred and budgeted costs for Precedent H,
and 2% for other budgeting costs (amounts in pence). -/
def para8Figures (totalPence : Nat) : Nat × Nat :=
  (precedentHCap totalPence, otherBudgetingCap totalPence)

theorem budget_not_in_any_phase : Item.budgetPreparation.phase = none := rfl

/-- [QA pd03d-table-amendments] The table puts amendments to statements of
case in the "Issue/statements of case" phase, while para 9 puts an
application to amend in the contingent cost sections. The two items fall in
different parts of the budget. -/
theorem amendment_and_application_part_company :
    Item.amendments.phase = some .issueStatementsOfCase ∧
      Item.contingentApplication.phase = some .contingent ∧
      Item.amendments.phase ≠ Item.contingentApplication.phase := by decide

/-- For incurred and budgeted costs of £400,000, the para 8 figures are
£4,000 and £8,000. -/
example : para8Figures 40000000 = (400000, 800000) := by decide

/-- Para 9: a cost goes in the budget only if it is more likely than not to
be incurred; a disputed cost goes in its phase, "if necessary marked as
disputed".

Modelling choice: "if necessary" is read as requiring the mark whenever
the cost is disputed. -/
structure Cost where
  moreLikelyThanNot : Bool
  disputed : Bool
  markedDisputed : Bool
  deriving DecidableEq, Repr

def Cost.properlyIncluded (c : Cost) : Bool :=
  c.moreLikelyThanNot && (!c.disputed || c.markedDisputed)

/-! ## Para 11: budget discussion reports -/

/-- Para 11: the contents of the budget discussion report required by
r 3.13(2). -/
structure BDRContents where
  /-- (a) the figures agreed for each phase. -/
  agreedFigures : Bool
  /-- (b) the figures not agreed for each phase. -/
  disputedFigures : Bool
  /-- (c) a brief summary of the grounds of dispute. -/
  groundsSummary : Bool
  deriving DecidableEq, Repr

def BDRContents.complete (b : BDRContents) : Bool :=
  b.agreedFigures && b.disputedFigures && b.groundsSummary

/-- A party that is not a litigant in person must file a budget discussion
report under r 3.13(2) whenever another party has filed a budget; para 11
then fixes its contents. -/
theorem bdr_required (lip : Bool) (h : lip = false) : Part03.CostsManagement.mustFileBDR lip true = true := by
  simp [Part03.CostsManagement.mustFileBDR, h]

/-! ## Dated example -/

/-- For a first CMC on Tuesday 6 July 2027, the budget (r 3.13(1)(b)) is due
by Monday 14 June and the budget discussion report (r 3.13(2), contents under
para 11) by Monday 28 June. -/
example : budgetInTime Calendar.englandWales (Date.ofYMD 2027 7 6) (Date.ofYMD 2027 6 14) ∧
    ¬ budgetInTime Calendar.englandWales (Date.ofYMD 2027 7 6) (Date.ofYMD 2027 6 15) ∧
    bdrInTime Calendar.englandWales (Date.ofYMD 2027 7 6) (Date.ofYMD 2027 6 28) ∧
    ¬ bdrInTime Calendar.englandWales (Date.ofYMD 2027 7 6) (Date.ofYMD 2027 6 29) := by decide

end PD03D
end CPR
