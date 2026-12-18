import CPR.Basic.Date

/-!
# Practice Direction 47, Schedule 2: phases, tasks, activities and expenses

Supplements CPR Part 47. Source and paragraph table:
`CPR/PD/PD47/Main.lean`. This file covers Schedule 2, which para 5.A2(a)
requires electronic bills to use, and type-checks on its own.

Schedule 2 has five paragraphs: (1) a table of 15 phases, each with the
matching phase of Precedent H where there is one; (2) a table of 41 tasks
grouped by phase; (3) 10 activities; (4) expense categories, which "include
but are not limited to" the 15 listed; (5) a reference to Precedent S for
descriptions of the tasks and activities.

* [QA pd47-schedule2-phase14] Paragraph 1 names phase 14 "Costs Management
  Conference"; the table of tasks in paragraph 2 heads the same phase "Costs
  Management Hearing", and its only task, 37, is "Costs Management Hearing"
  (`phase14_names_differ`).
-/

namespace CPR
namespace PD47

/-- A row of the Schedule 2 table of phases: number, name in the bill of
costs, and the matching phase in Precedent H (`none` where the table says
"N/A"). -/
structure PhaseRow where
  number : Nat
  billName : String
  precedentH : Option String
  deriving DecidableEq, Repr

/-- Schedule 2 para 1: the phases. -/
def phases : List PhaseRow :=
  [⟨1, "Initial and Pre-Action Protocol Work", some "Pre-Action Costs"⟩,
   ⟨2, "Issue / Statements of Case", some "Issue / Statements of Case"⟩,
   ⟨3, "Case Management Conference", some "CMC"⟩,
   ⟨4, "Disclosure", some "Disclosure"⟩,
   ⟨5, "Witness statements", some "Witness statements"⟩,
   ⟨6, "Expert reports", some "Expert reports"⟩,
   ⟨7, "Pre-Trial Review", some "PTR"⟩,
   ⟨8, "Trial preparation", some "Trial preparation"⟩,
   ⟨9, "Trial", some "Trial"⟩,
   ⟨10, "ADR / Settlement", some "ADR / Settlement discussions"⟩,
   ⟨11, "Interim Applications and Hearings (Interlocutory Applications)", some "Contingencies"⟩,
   ⟨12, "Funding", none⟩,
   ⟨13, "Budgeting incl. costs estimates", none⟩,
   ⟨14, "Costs Management Conference", none⟩,
   ⟨15, "Costs Assessment", none⟩]

/-- Schedule 2 para 2: the phase headings in the table of tasks. -/
def taskTablePhaseNames : List (Nat × String) :=
  [(1, "Initial and Pre-Action Protocol Work"), (2, "Issue / Statements of Case"),
   (3, "Case Management Conference"), (4, "Disclosure"), (5, "Witness statements"),
   (6, "Expert reports"), (7, "Pre-Trial Review"), (8, "Trial preparation"), (9, "Trial"),
   (10, "ADR / Settlement"), (11, "Interim Applications and Hearings (Interlocutory Applications)"),
   (12, "Funding"), (13, "Budgeting incl. costs estimates"), (14, "Costs Management Hearing"),
   (15, "Costs Assessment")]

/-- Schedule 2 para 2: the tasks, as (task number, phase number, name). -/
def tasks : List (Nat × Nat × String) :=
  [(1, 1, "Factual investigation"),
   (2, 1, "Legal investigation"),
   (3, 1, "Pre-action protocol (or similar) work"),
   (4, 2, "Issue and Serve Proceedings and Preparation of Statement(s) of Case"),
   (5, 2, "Review of Other Party(s)’ Statements of Case"),
   (6, 2, "Requests for Further Information"),
   (7, 2, "Amendment of Statements of Case"),
   (8, 3, "Case Management Conference"),
   (9, 4, "Preparation of the disclosure report and the disclosure proposal"),
   (10, 4, "Obtaining and reviewing documents"),
   (11, 4, "Preparing and serving disclosure lists"),
   (12, 4, "Inspection and review of the other side’s disclosure for work undertaken after exchange of disclosure lists."),
   (13, 5, "Taking, preparing and finalising witness statement(s)"),
   (14, 5, "Reviewing Other Party(s)’ witness statement(s)"),
   (15, 6, "Own expert evidence"),
   (16, 6, "Other Party(s)’ expert evidence"),
   (17, 6, "Joint expert evidence"),
   (18, 7, "Pre-Trial Review"),
   (19, 8, "Preparation of trial bundles"),
   (20, 8, "General work regarding preparation for trial"),
   (21, 9, "Advocacy"),
   (22, 9, "Support of advocates"),
   (23, 9, "Judgment and post-trial activity"),
   (24, 10, "Mediation"),
   (25, 10, "Other Settlement Matters"),
   (26, 11, "Applications relating to originating process or Statement of Case or for default or summary judgment"),
   (27, 11, "Applications for an injunction or committal"),
   (28, 11, "Applications for disclosure or Further Information"),
   (29, 11, "Applications concerning evidence"),
   (30, 11, "Applications relating to Costs alone"),
   (31, 11, "Permission applications"),
   (32, 11, "Other applications"),
   (33, 12, "Funding"),
   (34, 13, "Budgeting – own side’s costs"),
   (35, 13, "Budgeting – Precedent H"),
   (36, 13, "Budgeting – between the parties"),
   (37, 14, "Costs Management Hearing"),
   (38, 15, "Preparing costs claim"),
   (39, 15, "Points of dispute, Replies and Negotiations"),
   (40, 15, "Hearings"),
   (41, 15, "Post Assessment Work (excluding Hearings)")]

/-- Schedule 2 para 3: the activities. -/
def activities : List (Nat × String) :=
  [(1, "Appear For/Attend"), (2, "Communicate (with Outside Counsel)"),
   (3, "Communicate (with client)"), (4, "Communicate (witnesses)"), (5, "Communicate (experts)"),
   (6, "Communicate (Other Party(s)/other outside lawyers)"), (7, "Communicate (other external)"),
   (8, "Communicate (internally within legal team)"), (9, "Billable Travel Time"),
   (10, "Plan, Prepare, Draft, Review")]

/-- Schedule 2 para 4: the expense categories listed. The list is not
exhaustive. -/
def expenses : List (Nat × String) :=
  [(1, "Counsel’s Fees"), (2, "Experts’ Fees"), (3, "Court Fees"),
   (4, "Arbitrators’ or Mediators’ Fees"), (5, "Witness Expenses"), (6, "Transcripts"),
   (7, "Litigation Support Suppliers (incl. eDisclosure)"),
   (8, "Consultants, Other Professionals or Foreign Lawyers"), (9, "Travel Expenses"),
   (10, "Copying/Imaging"), (11, "ATEI Premiums"), (12, "Medical Records"),
   (13, "Translation Costs"), (14, "Bank Fees"), (15, "Process Server")]

/-- The phase a task belongs to. -/
def taskPhase (t : Nat) : Option Nat := (tasks.find? (·.1 == t)).map (·.2.1)

/-- The tasks of a phase. -/
def phaseTasks (p : Nat) : List Nat := (tasks.filter (·.2.1 == p)).map (·.1)

/-- Phases, tasks and activities are numbered consecutively from 1. -/
theorem numbered_consecutively :
    phases.map (·.number) = List.range' 1 15 ∧ tasks.map (·.1) = List.range' 1 41 ∧
      activities.map (·.1) = List.range' 1 10 ∧ expenses.map (·.1) = List.range' 1 15 := by
  decide

/-- Every phase has at least one task, and every task belongs to one of the
15 phases. -/
theorem every_phase_has_a_task : (List.range' 1 15).all (fun p => !(phaseTasks p).isEmpty) = true ∧
    tasks.all (fun t => decide (1 ≤ t.2.1 ∧ t.2.1 ≤ 15)) = true := by decide

/-- Interim applications (phase 11) have seven tasks, 26 to 32. -/
example : phaseTasks 11 = [26, 27, 28, 29, 30, 31, 32] := by decide
example : taskPhase 35 = some 13 := by decide

/-- Phases 12 to 15 have no Precedent H counterpart. -/
theorem no_precedentH_phases :
    (phases.filter (·.precedentH.isNone)).map (·.number) = [12, 13, 14, 15] := by decide

/-- [QA pd47-schedule2-phase14] The two tables agree on the name of every
phase except phase 14. -/
theorem phase14_names_differ :
    (phases.zip taskTablePhaseNames).filter (fun r => r.1.billName != r.2.2) =
      [(⟨14, "Costs Management Conference", none⟩, (14, "Costs Management Hearing"))] := by
  decide

end PD47
end CPR
