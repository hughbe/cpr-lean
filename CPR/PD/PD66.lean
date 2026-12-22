import CPR.Part66.Main
import CPR.Part30.Main
import CPR.Part06.ClaimForm

/-!
# Practice Direction 66: Crown Proceedings

Supplements CPR Part 66.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part66/pd_part66>,
page "Updated: Wednesday, 24 March 2021", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para     | Subject                                                       | Status |
|----------|---------------------------------------------------------------|--------|
| 1.1      | Transfer: the r 30.3(2) circumstances                         | formalised (linked to `Part30.CriteriaOrder`) |
| 1.2      | The Attorney General's note on venue                          | formalised (linked to `Part30.criteriaConsidered`) |
| 2.1      | Service of documents on the Crown under r 6.10 or r 6.23(7); the s 17 list | formalised (linked to `Part06.crownRecipient`) |
| Annex 1  | The Attorney General's note: venue factors                   | structural (factors listed; HMRC's Manchester lawyers formalised) |

Counts: 3 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The rules cited (rr 6.10, 6.23(7), 30.2(1), 30.2(4), 30.3(2), 30.3(2)(h))
are current on legislation.gov.uk to 14 December 2026, and the words of
r 30.3(2)(h) quoted in the note match the rule. Points in the text:

* [QA pd66-para1-1] Para 1.1 describes r 30.2(1) as "transfer between
  county courts". Since 22 April 2014 there is a single County Court, and
  r 30.2(1) provides for transfer between County Court hearing centres
  (`criteriaOrders`).
* [QA pd66-annex-heading] The note's heading "Factors be taken into account
  generally" omits "to"; the title of Annex 1 has "Factors to be taken into
  Consideration" (`NoteFactor`).
* [QA pd66-page-link] Above the line "This Practice Direction supplements
  CPR Part 66" the page shows a link whose only text is "part66", pointing
  to the Part 66 page.
-/

namespace CPR
namespace PD66

open Date Part02 Part30

/-! ## Para 1: transfer -/

/-- Para 1.1: the orders for which r 30.3(2) sets out the circumstances:
ss 40(2), 41(1) and 42(2) of the County Courts Act 1984, r 30.2(1) and
r 30.2(4). [QA pd66-para1-1] Para 1.1 describes r 30.2(1) as "transfer between
county courts"; the rule is about transfer between County Court hearing
centres. -/
def criteriaOrders : List CriteriaOrder :=
  [.cca .s40_2, .cca .s41_1, .cca .s42_2, .r30_2_1, .r30_2_4]

/-- Para 1.1 lists every order to which r 30.3(1) applies the criteria. -/
theorem criteriaOrders_complete (o : CriteriaOrder) : o ∈ criteriaOrders := by
  cases o with
  | cca c => cases c <;> decide
  | _ => decide

/-- Para 1.2: in deciding a question of venue under r 30.3(2) in Crown
proceedings, the court has regard to the r 30.3(2) matters and also to the
Attorney General's note. -/
abbrev regardHad (crownProceedings : Bool) (considered : List Criterion) (noteConsidered : Bool) :
    Prop :=
  criteriaConsidered crownProceedings considered ∧ (crownProceedings = true → noteConsidered = true)

/-- In Crown proceedings, a venue decision that considers every r 30.3(2)
matter but not the Attorney General's note does not follow para 1.2. -/
theorem note_needed_in_crown_proceedings (considered : List Criterion) :
    ¬ regardHad true considered false := by
  simp [regardHad]

/-- Para 1.2 adds nothing outside Crown proceedings. -/
theorem note_irrelevant_otherwise (considered : List Criterion) (n : Bool) :
    regardHad false considered n ↔ criteriaConsidered false considered := by
  simp [regardHad]

/-! ## Para 2: service of documents -/

/-- Para 2.1: documents required to be served on the Crown in proceedings by
or against the Crown are served in accordance with r 6.10 (the claim form)
or r 6.23(7) (other documents, served as if they were a claim form). Either
way the recipient is the one r 6.10 names. -/
def recipient (d : Part06.CrownDefendant) : Part06.CrownRecipient := Part06.crownRecipient d

/-- Para 2.1 and r 6.10(a): proceedings against the Attorney General are
served on the Treasury Solicitor. -/
theorem attorney_general_treasury_solicitor :
    recipient .attorneyGeneral = .treasurySolicitor := rfl

/-! ## Annex 1: the Attorney General's note -/

/-- The note's factors, under its headings "Location", "Precedent value" and
"Special Considerations in relation to HM Revenue and Customs" (the heading
above "Location" reads "Factors be taken into account generally";
[QA pd66-annex-heading]). They are matters for the court's discretion. -/
inductive NoteFactor
  /-- Central government bodies, witnesses, lawyers and officials are based
  in London, and the cost of moving them may be disproportionate. -/
  | londonBased
  /-- A case of precedent value or general public importance may suit the
  Royal Courts of Justice. -/
  | precedentValue
  /-- HMRC litigation lawyers in Manchester. -/
  | hmrcManchester
  deriving DecidableEq, Repr

/-- The note: a venue dispute between a claimant and a government
department should be dealt with at a case management conference. -/
def disputeDealtWithAtCMC : Bool := true

/-- The note: HMRC's Manchester lawyers deal with judicial reviews and tax
litigation where conducting it outside London makes sense, typically where
the claimant's or appellant's address is in, or north of, Birmingham. -/
def manchesterTypicallySuitable (judicialReviewOrTax inOrNorthOfBirmingham : Bool) : Bool :=
  judicialReviewOrTax && inOrNorthOfBirmingham

theorem manchester_not_for_other_litigation (b : Bool) :
    manchesterTypicallySuitable false b = false := rfl

/-! ## Examples -/

/-- A claim against the Home Office: the County Court considers transfer to
the High Court under s 42(2) County Courts Act 1984. The order is one to which
r 30.3(2) and para 1.2 apply. -/
example : CriteriaOrder.cca .s42_2 ∈ criteriaOrders := by decide

/-- Considering all eight r 30.3(2) matters and the note satisfies para 1.2. -/
example : regardHad true Criterion.all true := by decide

end PD66
end CPR
