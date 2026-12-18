import CPR.Part41.Main
import CPR.Part12.DefaultJudgment

/-!
# Practice Direction 41A: Provisional Damages

Supplements CPR Part 41 (Section I).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part41/pd_part41a>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1.1     | Particulars of claim (Part 16, PD 16)                        | structural |
| 2.1–2.6 | Judgment: contents; extensions; life of the claimant        | formalised (linked to r 41.2) |
| 3.1–3.6 | The case file: contents and preservation                    | formalised |
| 4.1–4.3 | Consent orders; child or protected party                    | formalised |
| 5.1–5.3 | No default judgment unless the claim is abandoned           | formalised (linked to rr 12.2(c), 12.3) |
| Annex   | Form of judgment                                            | formalised |

Counts: 5 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The rules cited (Parts 10, 15, 16, 21 and 23, r 41.2(3)) say what the
practice direction says of them. Para 5.1 is a provision of the kind
r 12.2(c) contemplates: a practice direction that excludes default
judgment (`excluded_no_default_judgment`). Points in the text and on the
page:

* [QA pd41a-para5-1] Para 5.1 applies where a defendant fails to file an
  acknowledgment of service "and" fails to file a defence. Read literally it
  reaches only judgment in default of acknowledgment, since judgment in
  default of defence presupposes an acknowledgment (`para5_1Literal`,
  `literal_misses_default_of_defence`).
* [QA pd41a-annex] Para (1) of the Annex order speaks of a disease the
  claimant may develop "at a future date"; para (2) says "if the claimant
  at a further date does develop" it (`AnnexOrder`).
* [QA pd41a-page-link] Between the heading and "This practice direction
  supplements CPR Part 41" the page shows a link whose text is
  "pd_part41b", pointing to the PD 41B page.
-/

namespace CPR
namespace PD41A

open Date

/-! ## Para 2: the judgment -/

/-- Para 2.3: the period for applying for further damages in respect of one
disease or type of deterioration. -/
inductive Period
  /-- A period ending on a date. -/
  | until (d : Date)
  /-- The duration of the claimant's life. -/
  | life
  deriving DecidableEq, Repr

/-- Para 2.1: one disease or type of deterioration in the judgment. -/
structure Item where
  /-- (1) the disease or type of deterioration, assumed not to occur and
  entitling the claimant to further damages if it does. -/
  condition : String
  /-- (3) the period for applying. -/
  period : Period
  deriving DecidableEq, Repr

/-- Para 2.1: the judgment at trial. -/
structure Judgment where
  /-- (1), (3) the diseases or deteriorations and their periods. -/
  items : List Item
  /-- (2) the award of immediate damages (pence). -/
  immediateDamages : Nat
  /-- (4), 2.4: the case file documents, set out in a schedule. -/
  caseFileSchedule : Bool
  deriving DecidableEq, Repr

/-- Para 2.1: the judgment contains everything listed. -/
def Judgment.complete (j : Judgment) : Bool := !j.items.isEmpty && j.caseFileSchedule

/-- The r 41.2(2) order corresponding to a judgment whose periods are all
fixed dates. -/
def Judgment.toRule (j : Judgment) : Part41.ProvisionalOrder :=
  ⟨j.items.filterMap fun i => match i.period with
    | .until d => some ⟨i.condition, d, []⟩
    | .life => none⟩

/-- A judgment complete under para 2.1 whose first period is a fixed date
gives an order that meets r 41.2(2)(a)–(b). -/
theorem complete_meets_rule (c : String) (d : Date) (rest : List Item) (m : Nat) (s : Bool) :
    (Judgment.toRule ⟨⟨c, .until d⟩ :: rest, m, s⟩).complete = true := by
  simp [Judgment.toRule, Part41.ProvisionalOrder.complete]

/-! ## Para 3: the case file -/

/-- Para 3.1: the case file is kept until the end of the period (as
extended). For a period of the claimant's life there is no date. -/
def preserveUntil : Period → Option Date
  | .until d => some d
  | .life => none

/-- Para 3.1 with r 41.2(3): the case file for a dated item is kept until the
latest extended date. -/
def preserveUntilExtended (s : Part41.Specified) : Date := s.deadline

/-- Extensions under r 41.2(3) never shorten the time the file is kept. -/
theorem preserve_at_least_original (s : Part41.Specified) :
    s.periodEnds.num ≤ (preserveUntilExtended s).num := Part41.deadline_ge s

/-- Para 3.2: what the case file normally contains. -/
structure CaseFile where
  judgment : Bool
  statementsOfCase : Bool
  transcriptOfJudgment : Bool
  medicalReports : Bool
  /-- (5) only the parts of the claimant's evidence the judge considers
  necessary. -/
  claimantEvidenceAsDirected : Bool
  deriving DecidableEq, Repr

def CaseFile.normal (f : CaseFile) : Bool :=
  f.judgment && f.statementsOfCase && f.transcriptOfJudgment && f.medicalReports
    && f.claimantEvidenceAsDirected

/-- Para 3.5: an application to extend the period should be accompanied by a
current medical report. -/
def extensionComplete (currentMedicalReport : Bool) : Bool := currentMedicalReport

/-! ## Para 4: consent orders -/

/-- Para 4.1: the steps for a consent order. -/
structure ConsentApplication where
  /-- Made under Part 23. -/
  part23 : Bool
  childOrProtectedParty : Bool
  /-- The court's approval is sought (needed for a child or protected
  party). -/
  approvalSought : Bool
  deriving DecidableEq, Repr

def ConsentApplication.proper (a : ConsentApplication) : Bool :=
  a.part23 && (!a.childOrProtectedParty || a.approvalSought)

/-- Para 4.2(2): the case file documents normally directed in a consent
judgment. -/
structure ConsentCaseFile where
  consentJudgment : Bool
  statementsOfCase : Bool
  agreedFacts : Bool
  agreedMedicalReports : Bool
  deriving DecidableEq, Repr

/-! ## Para 5: default judgment -/

/-- Para 5.1 on its words, on day `t`: the defendant has filed neither an
acknowledgment of service nor a defence, and the claimant has not abandoned
the claim for provisional damages.

[QA pd41a-para5-1] The two failures are joined by "and". -/
def para5_1Literal (c : Part12.Claim) (t : Date) (abandoned : Bool) : Bool :=
  !c.aosBy t && !c.defenceBy t && !abandoned

/-- Para 5.1 read as covering a failure to file either document: whichever
default the claimant relies on, no defence has been filed. -/
def para5_1Either (c : Part12.Claim) (t : Date) (abandoned : Bool) : Bool :=
  !c.defenceBy t && !abandoned

/-- [QA pd41a-para5-1] Where the defendant has acknowledged service but filed
no defence (r 12.3(2)(a)), the literal reading of para 5.1 does not apply,
so nothing in the practice direction stops a request for default judgment
on a provisional damages claim. -/
theorem literal_misses_default_of_defence (c : Part12.Claim) (t : Date) (a : Bool)
    (h : c.defaultOfDefence t) : para5_1Literal c t a = false := by
  obtain ⟨h1, -, -⟩ := h
  simp [para5_1Literal, h1]

/-- In default of acknowledgment the two readings agree. -/
theorem readings_agree_on_acknowledgment (c : Part12.Claim) (t : Date) (a : Bool)
    (h : c.defaultOfAcknowledgment t) : para5_1Literal c t a = para5_1Either c t a := by
  obtain ⟨h1, h2, -⟩ := h
  simp [para5_1Literal, para5_1Either, h1, h2]

/-- In default of defence the wider reading excludes default judgment unless
the claim is abandoned. -/
theorem either_covers_default_of_defence (c : Part12.Claim) (t : Date)
    (h : c.defaultOfDefence t) : para5_1Either c t false = true := by
  obtain ⟨-, h2, -⟩ := h
  simp [para5_1Either, h2]

/-- Where para 5.1 applies, it is an exclusion under r 12.2(c), and default
judgment cannot be obtained. -/
theorem excluded_no_default_judgment (c : Part12.Claim) (t : Date)
    (h : c.exclusions.excludedByRuleOrPD = true) : ¬ c.mayObtainDefaultJudgment t := by
  rintro ⟨hx, -⟩
  simp [Part12.Exclusions.any, h] at hx

/-- Para 5.2: the issues the Master or district judge normally directs. -/
inductive Issue
  /-- (1) whether the claim is appropriate for provisional damages, and on
  what terms. -/
  | appropriateness
  /-- (2) the amount of immediate damages. -/
  | immediateAmount
  deriving DecidableEq, Repr

/-! ## The Annex -/

/-- The Annex: an award of provisional damages after trial.

[QA pd41a-annex] Para (2) reads "if the claimant at a further date does
develop that [disease][type of deterioration]"; para (1) refers to the
assumption that the claimant would not "at a future date" develop it. -/
structure AnnexOrder where
  /-- (1) immediate damages, split into special damages, general damages and
  future earnings, each with interest where given (pence). -/
  special : Nat
  general : Nat
  futureEarnings : Nat
  interest : Nat
  /-- (1)–(2) the disease or deterioration and the period. -/
  item : Item
  /-- (3) the schedule of case file documents. -/
  schedule : Bool
  deriving DecidableEq, Repr

/-- The total of immediate damages in para (1) of the Annex order. -/
def AnnexOrder.immediate (o : AnnexOrder) : Nat :=
  o.special + o.general + o.futureEarnings + o.interest

/-! ## Examples -/

abbrev ymd := Date.ofYMD

/-- Under a judgment for mesothelioma with a period to 31 December 2035, the
case file is kept until then. If the period is extended on application to
31 December 2040, the file is kept until that date. -/
example : preserveUntilExtended ⟨"mesothelioma", ymd 2035 12 31, []⟩ = ymd 2035 12 31 := by
  decide
example : preserveUntilExtended ⟨"mesothelioma", ymd 2035 12 31, [ymd 2040 12 31]⟩ =
    ymd 2040 12 31 := by decide

/-- A period for the claimant's life (para 2.3) has no end date for the case
file. -/
example : preserveUntil .life = none := rfl

/-- A consent judgment for a child claimant without the court's approval is
not properly sought (para 4.1). -/
example : ConsentApplication.proper ⟨true, true, false⟩ = false := rfl

end PD41A
end CPR
