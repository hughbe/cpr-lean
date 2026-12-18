import CPR.Part67.Main

/-!
# Practice Direction 67: Proceedings Relating to Solicitors

Supplements CPR Part 67.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part67/pd_part67>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).
"The Act" is the Solicitors Act 1974.

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| 1       | Scope: r 67.2 proceedings and 15 kinds of Part III claim      | formalised (linked to `Part67.Kind`) |
| 2.1–2.3 | Issue in, and referral to, the Costs Office; directions hearing on s 70 and s 71 claims | formalised |
| 3.1–3.3 | Jurisdiction (r 67.3(3)); which judge the claim is made to; referral | formalised (linked to `Part67.mayDetermine`) |
| 4       | Evidence (r 8.5) in claims for detailed assessment            | formalised |
| 5       | Drawing up and service of orders                              | formalised |

Counts: 5 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The rules cited (rr 8.5, 44.1(1), 67.2, 67.3, 67.3(3); PD 23A para 1) are
current on legislation.gov.uk to 14 December 2026. Point in the text:

* [QA pd67-contents] The contents table names para 4 "Evidence in
  proceedings for order and detailed assessment"; the heading in the body is
  "Evidence in proceedings for order for detailed assessment", which matches
  para 4's subject, a claim "for an order for the detailed assessment of a
  solicitor's bill of costs".
-/

namespace CPR
namespace PD67

open Date Part02 Part67

/-! ## Para 1: scope -/

/-- Para 1(1)–(15): the claims under r 67.3 and Part III of the Act to which
the practice direction applies, with proceedings under r 67.2. -/
inductive Claim
  /-- r 67.2: delivery of a bill or cash account, money or papers. -/
  | r67_2
  /-- (1) s 57(5): costs officer to enquire into a non-contentious business
  agreement. -/
  | s57_5
  /-- (2) s 61(1): enforce or set aside a contentious business agreement. -/
  | s61_1
  /-- (3) s 61(3): client's claim to examine a contentious business
  agreement. -/
  | s61_3
  /-- (4) s 61(5): re-opening a paid agreement. -/
  | s61_5
  /-- (5) s 62: examination where the client is a representative. -/
  | s62
  /-- (6) s 63: death, incapacity or change of solicitor before the
  agreement is performed. -/
  | s63
  /-- (7) s 64(3): assessment of a gross sum bill. -/
  | s64_3
  /-- (8) s 68: delivery of a bill and of documents. -/
  | s68
  /-- (9) s 69: leave to sue within one month of delivery of the bill. -/
  | s69
  /-- (10) s 70(1): assessment on the application of the party chargeable. -/
  | s70_1
  /-- (11) s 70(2): assessment on the application of either party. -/
  | s70_2
  /-- (12) s 70(3): assessment showing special circumstances. -/
  | s70_3
  /-- (13) s 71(1): assessment on the application of a third party. -/
  | s71_1
  /-- (14) s 71(3): assessment at the instance of a person interested in
  trust or estate property. -/
  | s71_3
  /-- (15) s 73: charging order. -/
  | s73
  deriving DecidableEq, Repr

/-- The kind of proceedings under r 67.1(1) to which each claim belongs. -/
def Claim.kind : Claim → Kind
  | .r67_2 => .deliveryOfBill
  | _ => .partIII

/-- Para 1(1)–(5): the claims about non-contentious and contentious business
agreements (ss 57(5), 61(1), 61(3), 61(5), 62). -/
def Claim.aboutAgreement : Claim → Bool
  | .s57_5 | .s61_1 | .s61_3 | .s61_5 | .s62 => true
  | _ => false

/-- Para 2.2A: claims under s 70 or s 71. -/
def Claim.assessmentUnderS70orS71 : Claim → Bool
  | .s70_1 | .s70_2 | .s70_3 | .s71_1 | .s71_3 => true
  | _ => false

/-! ## Para 2: proceedings in the Costs Office -/

/-- Where a Part 8 claim form is issued in the High Court in London. -/
inductive IssueOffice
  /-- The Costs Office (r 44.1(1), para 2.3). -/
  | costsOffice
  /-- Any other office of the High Court in London. -/
  | other
  deriving DecidableEq, Repr

/-- Para 2.1: a Part 8 claim in the High Court in London is issued in the
right office. Claims of types (1)–(5) must be issued in the Costs Office;
others may be. -/
def issueOk (c : Claim) (o : IssueOffice) : Bool :=
  !c.aboutAgreement || o == .costsOffice

theorem agreement_claims_costs_office (c : Claim) (h : c.aboutAgreement = true) :
    issueOk c .other = false := by
  simp [issueOk, h]

theorem costs_office_always_ok (c : Claim) : issueOk c .costsOffice = true := by
  simp [issueOk]

/-- Para 2.2: a claim made by Part 8 claim form in a district registry, or
by Part 23 application notice in existing High Court proceedings, may be
referred to the Costs Office. -/
def mayBeReferred (inDistrictRegistry : Bool) (v : Vehicle) (inExistingHCProceedings : Bool) :
    Bool :=
  (inDistrictRegistry && v == .part8ClaimForm)
    || (inExistingHCProceedings && v == .part23ApplicationNotice)

/-- Para 2.2A: what the court does on a s 70 or s 71 claim made by Part 8
claim form in the Costs Office. -/
inductive FirstStep
  /-- A hearing at which directions will be given. -/
  | directionsHearing
  /-- An order for detailed assessment, where the claim is not contested. -/
  | assessmentOrder
  deriving DecidableEq, Repr

def firstStep (contested : Bool) : FirstStep :=
  if contested then .directionsHearing else .assessmentOrder

/-- Para 2.2A: neither party need file or serve evidence before the
directions hearing. -/
def evidenceBeforeHearingRequired : Bool := false

/-! ## Para 3: jurisdiction and allocation between judges -/

/-- Para 3.2: the judges to whom a claim listed in para 1 should normally be
made. -/
inductive Judge
  | master
  | costsJudge
  | districtJudge
  | highCourtJudge
  deriving DecidableEq, Repr

/-- Para 3.2: a claim may be made directly to a High Court judge only in
exceptional circumstances. -/
def madeToRightJudge (j : Judge) (exceptional : Bool) : Bool :=
  j != .highCourtJudge || exceptional

/-- r 67.3(3), cited by para 3.1: the judges who may determine a High Court
claim under Part III of the Act. A High Court judge may always determine it,
so para 3.2 governs the normal route, not jurisdiction. -/
theorem high_court_judge_has_jurisdiction (b : Business) :
    mayDetermine .highCourtJudge b = true := rfl

/-- Para 3.3 and PD 23A para 1: a Master or District Judge may refer the
claim to a higher judge. -/
def mayReferUp (j : Judge) : Bool := j == .master || j == .districtJudge

/-! ## Para 4: evidence -/

/-- Para 4: in a Part 8 claim for an order for detailed assessment, the
parties need comply with r 8.5 (filing and service of evidence) only if the
claim will be contested or the court so directs. -/
def r8_5Applies (contested courtDirects : Bool) : Bool := contested || courtDirects

theorem uncontested_no_evidence : r8_5Applies false false = false := rfl

/-! ## Para 5: drawing up and service of orders -/

/-- Who draws up and serves an order. -/
inductive Drafter
  | partyWhoApplied
  | court
  deriving DecidableEq, Repr

/-- Para 5: unless the court orders otherwise, an order in Costs Office
proceedings under the practice direction is drawn up and served by the party
who made the claim or application. -/
def drafter (courtOrdersOtherwise : Option Drafter) : Drafter :=
  courtOrdersOtherwise.getD .partyWhoApplied

/-! ## Examples -/

/-- A client's claim under s 70(1) for assessment of a bill, issued in the
Costs Office and not contested: an order for detailed assessment is made at
once, and r 8.5 does not apply. -/
example : issueOk .s70_1 .costsOffice = true ∧ firstStep false = .assessmentOrder
    ∧ r8_5Applies false false = false := ⟨rfl, rfl, rfl⟩

/-- A s 61(3) claim to examine a contentious business agreement cannot be
issued in another office of the High Court in London. -/
example : issueOk .s61_3 .other = false := rfl

end PD67
end CPR
