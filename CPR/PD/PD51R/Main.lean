import CPR.Part51.Main
import CPR.Part02.Time
import CPR.Part06.Service

/-!
# Practice Direction 51R: Online Civil Money Claims Pilot

Supplements CPR Part 51. PD 51R is a pilot scheme made under r 51.2, which
allows a practice direction to modify or disapply any provision of the Rules
for specified periods and in specified courts. It is linked here to the
`Part51.TemporaryPD` model of such practice directions (`pilot`).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/practice-direction-51r-online-court-pilot>,
page "Updated: Monday, 6 October 2025", as served on 18 December 2026. The
page's heading is "PRACTICE DIRECTION 51R – ONLINE CIVIL MONEY CLAIMS PILOT";
the URL says "online-court-pilot" and gives the same number. Practice
directions are not published on legislation.gov.uk, so the justice.gov.uk
page is the only published text. The rules it refers to are read from
legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026) through the Part
files.

The practice direction is in five files, each of which type-checks on its
own:
* `CPR/PD/PD51R/Main.lean` (this file): the saving provisions, Sections 1,
  2, 2A and 3, and the link to r 51.2;
* `CPR/PD/PD51R/Response.lean`: Sections 4, 4A, 5, 9, 10, 12 and 13
  (starting a claim, issue and service, Welsh, the defendant's response
  online and on paper, inactivity, statements of truth);
* `CPR/PD/PD51R/Defended.lean`: Sections 6, 6A and 6C (defended claims,
  mediation, legal adviser or judge, leaving the pilot after directions,
  budgets, trial readiness, pre-trial checklists);
* `CPR/PD/PD51R/Judgments.lean`: Sections 2B, 7, 11 and 15 (fixed costs,
  admissions, repayment plans, default judgment, payment of judgments);
* `CPR/PD/PD51R/Court.lean`: Sections 10A, 14, 16 to 21 and the Schedule to
  Section 20 (settlement and discontinuance, submission times, stays,
  applications, sending claims out, legal advisers, notices of change).

Money is in **pence** throughout (`pounds n = n * 100`).

| Para | Subject | Status |
|------|---------|--------|
| Saving provision | Claims saved from the 181st Update; PD 51ZE changes apply to claims submitted from 11am on 5 November 2024 | formalised |
| 1.1 | Definitions | formalised ("preferred court", "response form", "paper response form"; the other definitions name things used elsewhere) |
| 1.2 | Completing and signing forms | formalised |
| 2.1(1) | Purpose; who may or must use the pilot; 7 August 2017 to 6 April 2027; County Court | formalised (linked to `Part51.TemporaryPD`) |
| 2.1(2)–(2A) | Issue in the CTSC; postal and email addresses | formalised |
| 2.1(3) | Conditions for a claim to be within the pilot | formalised |
| 2.1(4), (6) | Omitted | omitted |
| 2.1(5) | The PD prevails until the claim is sent out | formalised |
| 2.1(5A)–(5C) | Represented claimants must use the pilot; 14 days' notice; the defendant's representative | formalised |
| 2.1(7) | Defendant's representative not registered with MyHMCTS: sent out on issue | formalised |
| 2A.1 | Fees and Help with Fees | formalised |
| 2B.1–2B.2 | Fixed costs on default and admission judgments; payment within 28 days of issue | formalised (`Judgments.lean`, linked to `Part45.Commencement`) |
| 3.1 | The court records steps and tells the parties | structural |
| 4.1 | Starting a claim; contents of the online claim form | formalised (`Response.lean`) |
| 4.2 | Amending the claim or response | structural (`Response.lean`) |
| 4.3 | Issue, service and limitation | formalised (`Response.lean`, linked to `Part07.lastDayForStep`) |
| 4A.1–4A.3 | Welsh language | formalised (`Response.lean`) |
| 5.A1–5.1 | Time and manner of an online response; extensions; Table A | formalised (`Response.lean`) |
| 5.2 | Defendant's online directions questionnaire | formalised (`Response.lean`) |
| 6.1 | Scope of Section 6; Sub-sections B and C | formalised (`Defended.lean`) |
| 6.2 | Claims up to £10,000: the claimant's 33 days, the mediation stay, referral | formalised (`Defended.lean`, linked to `Part26.MediationFacts`) |
| 6.3 | Claims over £10,000 | formalised (`Defended.lean`) |
| 6.4–6.8 | Omitted | omitted |
| 6A.1–6A.2 | At least one party represented: time to respond and extensions | formalised (`Defended.lean`) |
| 6A.3 | Defence and counterclaim | formalised (`Defended.lean`) |
| 6A.4 | Defence of the whole claim: questionnaire, the claimant's 28 days, default | formalised (`Defended.lean`, linked to r 26.4(9)) |
| 6A.5 | Defence of the whole of a claim up to £10,000 | formalised (`Defended.lean`) |
| 6A.6 | Defence of the whole of a claim over £10,000 | formalised (`Defended.lean`) |
| 6B | Omitted | omitted |
| 6C.1 | When a claim leaves the pilot after first directions | formalised (`Defended.lean`) |
| 6C.2 | Budgets: r 3.13(1)(a) disapplied | formalised (`Defended.lean`, linked to `Part03.CostsManagement.budgetTime`) |
| 6C.3 | Fast track: trial readiness certificate | formalised (`Defended.lean`, linked to `Part28.noticeOk`) |
| 6C.3A | Intermediate track and multi-track: pre-trial checklists | formalised (`Defended.lean`, linked to `Part28.mustSendChecklist`, `Part29.mustSendChecklist`) |
| 6C.4 | Fast track trial bundles (PD 28 paras 7.2(2)(c), 9.4) | structural (`Defended.lean`) |
| 6C.5 | Small claims: documents 21 days before the final hearing | formalised (`Defended.lean`) |
| 7.1 | Scope of Section 7 | formalised (`Judgments.lean`) |
| 7.2–7.3A | Full admission: what the claimant is told; represented defendant | formalised (`Judgments.lean`) |
| 7.4–7.9 | Full admission: payment within 5 days, acceptance, judgment, settlement agreements | formalised (`Judgments.lean`) |
| 7.10–7.15 | Affordability calculation (individual defendant) | partial (`Judgments.lean`; the Annex A formula is not in the page text) |
| 7.16–7.17 | Defendant not an individual; the claimant does not respond | formalised (`Judgments.lean`) |
| 7.18–7.36 | Omitted | omitted |
| 7.37–7.41D | Part admission accepted with the defendant's plan | formalised (`Judgments.lean`) |
| 7.42–7.42G | Part admission accepted, plan rejected | partial (`Judgments.lean`; Annex A formula as for 7.10–7.15) |
| 7.43–7.44 | Part admission rejected; the claimant does not respond | formalised (`Judgments.lean`) |
| 7.45–7.46 | Change of circumstances (Table A); withdrawing an admission | formalised (`Judgments.lean`, linked to `Part14.WithdrawalFactors`) |
| 7.47 | Informal admission | formalised (`Judgments.lean`) |
| 7.48 | Multi-party claims over £25,000 with differing responses | formalised (`Judgments.lean`) |
| Section 8 | Counterclaims | omitted (the Section is blank) |
| 9.1 | Alternative responses on Form N9B | formalised (`Response.lean`) |
| 10.A1–10.1 | Responding on paper | formalised (`Response.lean`) |
| 10.2 | Claim sent out after a paper response | formalised (`Response.lean`) |
| 10A.1 | Telling the court of a settlement | formalised (`Court.lean`) |
| 10A.2 | Discontinuance | formalised (`Court.lean`, linked to `Part38.effectiveDate`) |
| 11 (A1)–11.1 | Default judgment against a defendant in person | formalised (`Judgments.lean`) |
| 11.1A | When default judgment cannot be entered | formalised (`Judgments.lean`) |
| 11.1B | Default judgment against a represented defendant | formalised (`Judgments.lean`, linked to `Part12.Bars`) |
| 11.2 | Stay after 6 months without a response or a request | formalised (`Judgments.lean`) |
| 12.1 | Stay after 6 months without a step | formalised (`Response.lean`) |
| 13.1 | Statements of truth | formalised (`Response.lean`) |
| 14.1 | When a document is treated as submitted | formalised (`Court.lean`) |
| 14.1A | Responsibility for submitting on time; failed uploads | formalised (`Court.lean`) |
| 14.2–14.3 | Bulk scanning; PD 32 para 27.6 replaced | structural (`Court.lean`) |
| 14.4 | Uploading documents | structural (`Court.lean`) |
| 15.1 | Form of judgments; 19 days to pay | formalised (`Judgments.lean`, linked to `Part40.MoneyJudgment`) |
| 16.1 | Lifting a stay | structural (`Court.lean`) |
| 16A.1 | Referral to a judge or legal adviser | structural (`Court.lean`) |
| 16B.1 | Online applications | formalised (`Court.lean`, linked to `Part40.ConsentOrder`) |
| 16B.2 | Other applications | formalised (`Court.lean`) |
| 17.1 | Requests the pilot does not cater for | structural (`Court.lean`) |
| 18.1–18.2 | Sending out on request or for unsuitability | formalised (`Court.lean`) |
| 19.1 | How a claim is sent out | formalised (`Court.lean`) |
| 20.1 | Scope of Section 20 | structural (`Court.lean`) |
| 20.2 | Legal advisers: jurisdiction and general limits | formalised (`Court.lean`) |
| 20.3 | Reconsideration by a judge: 7 or 12 days | formalised (`Court.lean`) |
| Schedule to Section 20, Table A | Legal advisers' powers | formalised (`Court.lean`) |
| 21.1 | Notices of change of representation | formalised (`Court.lean`, linked to `Part42.Change`) |
| Annex A | Formula for the affordability calculation | omitted (published as a separate PDF linked from the page; not part of the page text) |

Counts: 60 formalised, 2 partial, 9 structural, 6 omitted (counting each
row of the table once).

The pilot's own time limits are periods "specified by a practice direction"
(r 2.8(1)(b)), so r 2.8 counts them: the 5-day periods of paras 7.3 and
16B.1(9) leave out Saturdays, Sundays, bank holidays, Christmas Day and Good
Friday (r 2.8(4)), and the longer periods count every day.

## Source check

The rules cited in the practice direction are current on legislation.gov.uk
to 14 December 2026, with the exceptions below. Practice Direction 7B and 7C
(para 2.1(5A)) are the Production Centre and Money Claim Online practice
directions in the current numbering of the rules index. Points in the text:

* [QA pd51r-para20-2-3-b] Paras 20.2(3)(b) and 20.3(2A)(c) refer to
  "paragraph 10.3". Section 10 has paras 10.A1, 10.1 and 10.2 only, so the
  exception in para 20.2(3)(b) and the 12-day period in para 20.3(2A) never
  apply (`Court.reconsiderationDays`).
* [QA pd51r-para14-1-2] Para 14.1(2) states three conditions and no
  consequence. The words "a judge must give directions to alter the time
  limit …", which complete it, are printed inside para 14.1A(2), between
  (c) and (d) (`Court.MalfunctionFacts`).
* [QA pd51r-para11] Section 11 opens with the heading "Defendant acting in
  person – when default judgment cannot be made" and an unnumbered paragraph
  "11.(A1)", which para 11.1(1)(A1) repeats. The contents table gives the
  heading as para 11.1A (`Judgments.defaultBarred`).
* [QA pd51r-para7-46-4] Para 7.46(4) applies "paragraph 7.2 of Civil
  Procedure Rule Practice Direction 14". The rules index marks PD 14
  "OMITTED"; the circumstances the court considers are in r 14.5
  (`Judgments.withdrawalFactors`).
* [QA pd51r-para6a-4-5-c] Para 6A.4(5)(c) says "an order will be made under
  CPR 26.4(9)". Rule 26.4(9) provides for a further notice and a strike-out
  "without further order of the court"; the orders are in r 26.4(10)
  (`Defended.claimantDefault`).
* [QA pd51r-para6-3-6-a] Paras 6.3(6)(a) and 6A.6(2)(a) let a legal adviser
  consider the forms only "if the amount claimed is £10,000 or less", but
  Sub-section C and para 6A.6 apply only to claims over £10,000. The legal
  adviser route never opens (`Defended.legal_adviser_never_6_3`).
* [QA pd51r-para6c-1] Para 6C.1 applies once forms are considered "under
  paragraphs 6A.5(5) or 6A.6(2)", which are in Section 6A (at least one party
  represented), yet its limb (c) deals with claims where neither party is
  represented. Claims considered under paras 6.2(9) and 6.3(6) are not
  mentioned (`Defended.para6C1Applies`).
* [QA pd51r-para1-1-quotes] In para 1.1 the definitions of "HMCTS",
  "MyHMCTS" and "preferred court" have no opening quotation mark, the
  definition of "MyHMCTS" has no closing semicolon, and the definition of
  "preferred court" ends with a stray closing quotation mark.
* [QA pd51r-para1-1-response-form] The definition of "response form" refers
  to "Table A to paragraph 5.1(3)". Table A follows para 5.1(2), which refers
  to it; para 5.1(3) is about extensions of time.
* [QA pd51r-para1-1-response-form-gap] The definition of "response form"
  covers the case where all parties act in person and the case where the
  claimant is represented. It does not cover a represented defendant facing a
  claimant in person, a case that paras 6A.2(1), 6A.4(6), 7.3A and
  21.1(2)(c) provide for (`responseFormDefined`).
* [QA pd51r-para1-1-paper-response-form] The definition of "paper response
  form" reads "Form OCON9X Form N9A and N9B". Form OCON9X appears nowhere
  else; para 10.1(3)(b) names Forms N9A and N9B as the paper response form
  (`paperResponseForms`).
* [QA pd51r-para2-1-3-d] In para 2.1(3)(d) the "or" stands after (i), and
  nothing joins (ii) to (iii), although the three are alternatives
  (`Route`).
* [QA pd51r-para5-1-4] Para 5.1(4) refers to an extension "agreed and
  recorded under subparagraph," with the number missing (`Response.responseDeadline`).
* [QA pd51r-para6-2] Para 6.2 runs from sub-paragraph (5A) to (8) with no
  (6) or (7) and no "Omitted" marker, and its closing note "(On a claim being
  sent out, … see paragraph 19.1(5)." has no closing bracket.
* [QA pd51r-para6a-5-5-a] Para 6A.5(5)(a) reads "under Section 20, Table A
  the “preferred court” (as defined) is one of …", without the "if" that
  paras 6.2(9)(a), 6.3(6)(a) and 6A.6(2)(a) have.
* [QA pd51r-para6c-slips] Para 6C.1(c)(v) reads "has not be allocated";
  para 6C.3A(3) ends "– Form N170)." with no opening bracket; the words that
  para 6C.4(2) inserts into PD 28 para 9.4 open with a quotation mark that is
  never closed.
* [QA pd51r-para7-slips] Para 7.41(1) reads "accepts the part admission and
  in full settlement"; paras 7.42D(1)(a)(iii) and 7.42E(1)(a)(iii) read "the
  settlement agreement if for repayment"; para 7.42E(1)(b) reads "reject to
  the settlement agreement"; para 7.45 numbers a sub-paragraph "2A)" with no
  opening bracket.
* [QA pd51r-para7-9-za] In paras 7.9(1), 7.41C(1) and 7.41D(1) the
  condition lettered (za) stands after (a); in para 7.8(1) it stands first.
* [QA pd51r-para7-4-note] The notes to paras 7.4(6) and 7.7(3) say that a
  claimant must apply for "any costs other than court fees". Sub-paragraph
  (c) of each paragraph includes "any fixed costs that the claimant is
  entitled to in accordance with Section 2B", and the notes to paras 7.40(8)
  and 7.41B(3) say "court fees or fixed costs"
  (`Judgments.JudgmentPara.includesFixedCosts`).
* [QA pd51r-para7-15-8] Under paras 7.15(5)–(6) and 7.42F(5)–(6) the
  judgment states that the plan is to be determined and a judge orders it
  afterwards. Paras 7.15(8) and 7.42F(8) make a request to redetermine that
  plan on time if received "within 19 days after the date of the judgment".
  r 14.6(5) counts 14 days from the court officer's determination
  (`Judgments.no_time_after_late_plan`).
* [QA pd51r-para6-3-n180] The notes after paras 6.3(8) and 6A.6(4), for
  claims over £10,000, say that a party's online directions questionnaire
  "is treated as their completed directions questionnaire form N180 – see
  paragraph 19.1(5)". Para 19.1(5) says "form N180 or N181 as appropriate"
  (`Defended.no_allocation_notice_after_send_out`).
* [QA pd51r-section6-slips] Para 6.1(3) reads "Sub-section C applies –"
  without "if"; para 6.2(8) has the court send "the claim form" out of the
  pilot; para 6A.6(A2) has "£25,000 or less" in limb (a) and "£25,000 or
  more" in limb (b) (`Defended.para6A6A2`).
* [QA pd51r-para11-1-5-b] Para 11.1(5)(b) moves the first instalment to one
  month after judgment but, unlike every parallel provision in Section 7,
  says nothing about the later instalments (`Judgments.termsFor`).
* [QA pd51r-para11-1-slips] Paras 11.1(6) and 11.1B(6) read "repaid in
  immediately" and "paid in immediately"; the note to para 11.1(7) speaks of
  "court fees or fixed fees" where para 11.1B(7) has "fixed costs".
* [QA pd51r-para10-1-brackets] Para 10.1(1A) is followed by a stray ")";
  para 10.1(9) ends with a stray closing quotation mark; para 10A.2(1) opens
  with a stray ")".
* [QA pd51r-para14-4-1] Para 14.4(1)(b) reads "the all parties are
  unrepresented"; with (a), the two limbs cover every claim.
* [QA pd51r-schedule-table-a] The Schedule to Section 20 numbers its entries
  1, 2, 3, 5, 6, 7 and 8, with no entry 4 and no "Omitted" marker
  (`Court.TableAEntry`).
* [QA pd51r-contents] The contents table gives Sub-section B of Section 6 as
  "claim not exceeding £10,000 excluding interest an, and defendant defending
  the claim", heads Section 12 "SECTION 12 – – Parties acting in person",
  and names Sections 4, 8 and 13 differently from the body ("Starting an
  online claim" for "STARTING A CLAIM"; "(statements of truth)" for
  "(STATEMENT OF TRUTH)"). In the body, the heading of para 4.3 reads "Issue
  and service of the claim to the claim form", and the heading for the
  omitted paragraphs reads "Sections 7.18 to 7.36".

The pilot runs to 6 April 2027 (para 2.1(1)). The practice direction says
nothing about claims still in the pilot on that date; under r 51.2, as
modelled in `Part51.TemporaryPD`, its modifications then cease
(`pilot_ends`).
-/

namespace CPR
namespace PD51R

open Date Part02 Calendar Part06

/-- `pounds n` is £`n` in pence. -/
def pounds (n : Nat) : Nat := n * 100

/-! ## r 51.2: PD 51R as a pilot scheme -/

/-- The courts, for the purpose of r 51.2(b). -/
inductive CourtKind
  | countyCourt
  | highCourt
  deriving DecidableEq, Repr

/-- The provisions of the Rules that PD 51R modifies or disapplies for claims
in the pilot. Para 2.1(5) makes the practice direction prevail over any
conflicting provision while the claim is in the pilot. -/
inductive Provision
  /-- r 3.13(1)(a), disapplied by para 6C.2. -/
  | r3_13_1_a
  /-- r 7.5(1), modified by para 4.3(6)(b) (service through the OCMC
  website). -/
  | r7_5_1
  /-- r 12.4, modified by paras 11.1 and 11.1B (request through the OCMC
  website). -/
  | r12_4
  /-- r 14.6(5), modified by paras 7.12(6) and others (19 days for a
  redetermination request). -/
  | r14_6_5
  /-- r 15.4, modified by paras 5.1(1) and 6A.2(1) (28 days after issue). -/
  | r15_4
  /-- r 26.4, r 26.5 and r 26.6, disapplied once a defended claim is sent out
  (paras 6.2(14), 6.3(8), 6A.5(10), 6A.6(4)). -/
  | r26_4 | r26_5 | r26_6
  /-- r 26.7, disapplied where an order for allocation was made in the
  pilot (same paragraphs). -/
  | r26_7
  /-- rr 28.4 and 28.5, which do not apply except as para 6C.3(6) or
  6C.3A(4) provides. -/
  | r28_4 | r28_5
  /-- rr 29.6 and 29.7, which do not apply except as para 6C.3A(5)
  provides. -/
  | r29_6 | r29_7
  /-- r 38.3(1)(a) and r 38.5(1), modified by para 10A.2. -/
  | r38_3_1_a | r38_5_1
  /-- r 40.6(7)(c), disapplied by para 16B.1(8). -/
  | r40_6_7_c
  /-- r 40.11, modified by para 15.1(2) (19 days). -/
  | r40_11
  /-- r 42.2(2)(a), modified by para 21.1(1). -/
  | r42_2_2_a
  /-- r 45.18, modified by para 2B.2 (28 days from issue). -/
  | r45_18
  /-- Any other provision. -/
  | other
  deriving DecidableEq, Repr

/-- What PD 51R does to each provision. -/
def provides : Provision → Part51.Effect
  | .r3_13_1_a | .r26_4 | .r26_5 | .r26_6 | .r40_6_7_c => .disapplied
  | .other => .unchanged
  | _ => .modified

/-- Para 2.1(1): the pilot runs from 7 August 2017 to 6 April 2027. -/
def pilotPeriod : Part51.Period := ⟨ofYMD 2017 8 7, ofYMD 2027 4 6⟩

/-- PD 51R as a practice direction under r 51.2.

Modelling choice: the page does not give the date on which the practice
direction was made; the first day of the pilot is used. Para 2.1(1) says
the pilot "applies in the County Court". -/
def pilot : Part51.TemporaryPD CourtKind Provision where
  ground := .pilot
  purpose := ⟨true, false⟩
  made := pilotPeriod.start
  periods := [pilotPeriod]
  courts := fun c => c == .countyCourt
  provides := provides

/-- The pilot is authorised by r 51.2: it is a pilot scheme made after
15 October 2001. -/
theorem pilot_authorised : pilot.authorised := by decide

/-- On 18 December 2026 the pilot disapplies r 3.13(1)(a) in the County
Court. -/
example : pilot.effectOn (ofYMD 2026 12 18) .countyCourt .r3_13_1_a = .disapplied := by decide

/-- The pilot has no effect in the High Court. -/
theorem no_effect_high_court (d : Date) (r : Provision) :
    pilot.effectOn d .highCourt r = .unchanged :=
  Part51.TemporaryPD.effectOn_other_court _ _ _ _ rfl

/-- From 7 April 2027 the pilot no longer modifies or disapplies any
provision in any court. -/
theorem pilot_ends (d : Date) (h : ofYMD 2027 4 6 < d) (c : CourtKind) (r : Provision) :
    pilot.effectOn d c r = .unchanged := by
  apply Part51.TemporaryPD.effectOn_after_periods
  intro p hp
  simp only [pilot, List.mem_singleton] at hp
  subst hp
  exact h

/-- The last day of the pilot is 6 April 2027. -/
example : pilot.lastDay = ofYMD 2027 4 6 := by decide

/-- PD 51R is listed on the rules index as a live Part 51 practice direction,
with the title the page gives. -/
theorem listed_on_index :
    Part51.Part51PD.status .pd51R = .listed ∧
      Part51.Part51PD.title .pd51R = "Online Civil Money Claims Pilot" ∧
      Part51.Part51PD.titleNamesPilot .pd51R = true := ⟨rfl, rfl, rfl⟩

/-! ## Saving provisions -/

/-- 11am on 5 November 2024: the PD 51ZE changes to PD 51R made by the 174th
and 177th Updates apply only to claims submitted on Online Civil Money Claims
at or after this time. -/
def mediationChangesFrom : Instant := Instant.at (ofYMD 2024 11 5) 11 0

/-- Whether instant `a` is at or after instant `b`. -/
def atOrAfter (a b : Instant) : Bool :=
  decide (b.date.num < a.date.num) || (a.date == b.date && decide (b.minute ≤ a.minute))

/-- The PD 51ZE changes apply to a claim submitted at instant `t`. -/
def mediationChangesApply (t : Instant) : Bool := atOrAfter t mediationChangesFrom

example : mediationChangesApply (Instant.at (ofYMD 2024 11 5) 11 0) = true := by decide
example : mediationChangesApply (Instant.at (ofYMD 2024 11 5) 10 59) = false := by decide

/-- The facts that save a claim from the amendments made by the 181st
Update. -/
structure Saved181 where
  /-- (a) the day the claim was started in the pilot; the claim is saved if
  that day is before 8 October 2024. -/
  started : Date
  /-- (b) an application for Help with Fees was made. -/
  helpWithFees : Bool
  /-- (c) the claim is still in the pilot at 11am on 27 February 2025. -/
  inPilotAt27Feb2025 : Bool
  deriving DecidableEq, Repr

/-- The 181st Update amendments do not apply to the claim. -/
def Saved181.saved (s : Saved181) : Bool :=
  decide (s.started.num < (ofYMD 2024 10 8).num) && s.helpWithFees && s.inPilotAt27Feb2025

/-! ## Para 1.1: definitions -/

/-- Para 1.1, "preferred court": the hearing centres named in the parties'
online directions questionnaires. -/
structure PreferredCourtFacts where
  /-- The defendant is an individual. -/
  defendantIndividual : Bool
  /-- The hearing centre in the claimant's online directions questionnaire,
  if the claimant has submitted one. -/
  claimantCentre : Option String
  /-- The hearing centre in the defendant's online directions
  questionnaire. -/
  defendantCentre : Option String
  deriving DecidableEq, Repr

/-- Para 1.1, "preferred court": (a) the claimant's centre if the defendant
is not an individual and the claimant has submitted a questionnaire;
(b) in all other cases the defendant's centre.

[QA pd51r-para1-1-quotes] The definition has no opening quotation mark and
ends with a stray closing one. -/
def preferredCourt (f : PreferredCourtFacts) : Option String :=
  if !f.defendantIndividual && f.claimantCentre.isSome then f.claimantCentre
  else f.defendantCentre

/-- Where the defendant is an individual, the preferred court is always the
defendant's choice. -/
theorem individual_defendant_chooses (f : PreferredCourtFacts)
    (h : f.defendantIndividual = true) : preferredCourt f = f.defendantCentre := by
  simp [preferredCourt, h]

/-- Who is represented by a legal representative. -/
structure Representation where
  claimant : Bool
  defendant : Bool
  deriving DecidableEq, Repr

/-- All parties act in person. -/
def Representation.allInPerson (r : Representation) : Bool := !r.claimant && !r.defendant

/-- At least one party is represented (the scope of Section 6A, para
6A.1(1)). -/
def Representation.anyRepresented (r : Representation) : Bool := r.claimant || r.defendant

/-- Para 1.1, "response form": limb (a) covers claims where all parties act
in person; limb (b) covers claims where the claimant is represented, whether
or not the defendant is.

[QA pd51r-para1-1-response-form] Limb (a) refers to "Table A to paragraph
5.1(3)"; Table A belongs to para 5.1(2).
[QA pd51r-para1-1-response-form-gap] Neither limb covers a represented
defendant facing a claimant in person. -/
def responseFormDefined (r : Representation) : Bool := r.allInPerson || r.claimant

/-- [QA pd51r-para1-1-response-form-gap] A represented defendant whose
opponent acts in person must respond "by completing and submitting the
response form" (para 6A.2(1), Section 6A applying because one party is
represented), but "response form" has no meaning in that case. -/
theorem response_form_gap :
    (Representation.mk false true).anyRepresented = true ∧
      responseFormDefined ⟨false, true⟩ = false := by decide

/-- The paper forms a defendant may use. -/
inductive PaperForm
  | ocon9x | n9a | n9b | n180 | n181
  deriving DecidableEq, Repr

/-- Para 10.1(3)(b): the "paper response form" is Forms N9A and N9B.

[QA pd51r-para1-1-paper-response-form] The definition in para 1.1 reads
"Form OCON9X Form N9A and N9B". Form OCON9X appears nowhere else in the
practice direction. -/
def paperResponseForms : List PaperForm := [.n9a, .n9b]

/-- Para 1.1 as printed also names Form OCON9X. -/
def paperResponseFormsAsDefined : List PaperForm := [.ocon9x, .n9a, .n9b]

/-- "Stay" (para 1.1): only steps allowed by the Rules, this practice
direction or the terms of the stay may be taken while proceedings are
stayed. -/
abbrev stepAllowedDuringStay (allowedByRules allowedByStay : Bool) : Prop :=
  allowedByRules = true ∨ allowedByStay = true

/-! ## Para 1.2: completing and signing forms -/

/-- Para 1.2(1): each part of a form is either relevant to the proceedings
or not, and completed or not. A party completes the form by completing every
relevant part. -/
def formCompleted (parts : List (Bool × Bool)) : Bool :=
  parts.all (fun p => !p.1 || p.2)

/-- An irrelevant part may be left blank. -/
example : formCompleted [(true, true), (false, false)] = true := by decide

/-- How a form is signed (para 1.2(2)). -/
inductive Signature
  /-- The person's name entered in the required field of an online form. -/
  | nameEnteredOnline
  /-- Signed by hand on a paper form. -/
  | manual
  /-- The person's name typed at the appropriate place on a paper form. -/
  | typedOnPaper
  deriving DecidableEq, Repr

/-- Para 1.2(2): a name entered in the required field signs an online form.
A manual signature or a name typed at the appropriate place signs a paper
form. -/
def Signature.signs (online : Bool) : Signature → Bool
  | .nameEnteredOnline => online
  | .manual | .typedOnPaper => !online

/-! ## Para 2.1: scope of the pilot -/

/-- Para 2.1(3)(d): the three alternative representation routes.

[QA pd51r-para2-1-3-d] The printed text puts "or" after (i) and nothing
between (ii) and (iii); they are read as alternatives, as paras 2.1(3)(f)
and 4.3(3) read them. -/
inductive Route
  /-- (d)(i): the claimant acts in person and believes the defendant will
  not be represented. -/
  | inPerson
  /-- (d)(ii): both parties are represented by representatives registered
  with MyHMCTS, and the claimant will not apply for Help with Fees. -/
  | bothRepresented
  /-- (d)(iii): the claimant is represented by a MyHMCTS-registered
  representative, believes the defendant will not be represented, and will
  not apply for Help with Fees. -/
  | claimantRepresented
  deriving DecidableEq, Repr

/-- Para 2.1(3)(i): where the claimant's address for service is. -/
inductive Region
  | englandWales
  | scotlandOrNI
  | outsideUK
  deriving DecidableEq, Repr

/-- Para 2.1(3): the facts that decide whether a claim is within the
pilot. -/
structure ClaimFacts where
  /-- (a) a claim for a specified amount of money only. -/
  specifiedAmountOnly : Bool
  /-- (b) the claim would ordinarily follow the Part 8 procedure. -/
  part8 : Bool
  /-- (c) the claim is brought under the Consumer Credit Act 1974. -/
  cca1974 : Bool
  /-- (c) it is brought under s 141 of that Act to enforce a regulated
  agreement relating only to money. -/
  cca141MoneyOnly : Bool
  /-- (d) the representation route, if any applies. -/
  route : Option Route
  /-- (e) a claim for personal injury. -/
  personalInjury : Bool
  /-- (f) the number of claimants. -/
  claimants : Nat
  /-- (f) the number of defendants. -/
  defendants : Nat
  /-- (g) an individual claimant is aged 18 or over (true for a claimant
  that is not an individual). -/
  claimantAdultIfIndividual : Bool
  /-- (h) the claimant is a protected party. -/
  claimantProtected : Bool
  /-- (i) the claimant's postal address for service. -/
  claimantAddress : Region
  /-- (j) the claimant has an email address for the case. -/
  claimantEmail : Bool
  /-- (l) the claim is conducted in English (screens in Welsh allowed for a
  party in person). -/
  english : Bool
  /-- (m) a civil proceedings order, all proceedings order or civil
  restraint order is in force against the claimant. -/
  claimantRestrained : Bool
  /-- (n)(ii) the defendant has a postal address for service in England and
  Wales. -/
  defendantAddressEW : Bool
  /-- (n)(iii) an individual defendant is 18 or over. -/
  defendantAdultIfIndividual : Bool
  /-- (n)(iv) the defendant is a protected party. -/
  defendantProtected : Bool
  /-- (n)(v) the defendant is the Crown. -/
  defendantCrown : Bool
  deriving DecidableEq, Repr

/-- Para 2.1(3)(f): the permitted numbers of parties on each route. -/
def partiesOk : Route → Nat → Nat → Bool
  | .inPerson, c, d | .claimantRepresented, c, d => c == 1 && d == 1
  | .bothRepresented, c, d => (c == 1 && (d == 1 || d == 2)) || (c == 2 && d == 1)

/-- Para 2.1(3)(i): the claimant's address for service is in the UK if the
claimant acts in person, and in England and Wales if represented. -/
def addressOk : Route → Region → Bool
  | .inPerson, r => r != .outsideUK
  | _, r => r == .englandWales

/-- Para 2.1(3): every condition is met. -/
def ClaimFacts.suitable (c : ClaimFacts) : Bool :=
  match c.route with
  | none => false
  | some rt =>
    c.specifiedAmountOnly && !c.part8 && (!c.cca1974 || c.cca141MoneyOnly)
      && !c.personalInjury && partiesOk rt c.claimants c.defendants
      && c.claimantAdultIfIndividual && !c.claimantProtected
      && addressOk rt c.claimantAddress && c.claimantEmail && c.english
      && !c.claimantRestrained && c.defendantAddressEW && c.defendantAdultIfIndividual
      && !c.defendantProtected && !c.defendantCrown

/-- A claim with three defendants is never within the pilot. -/
theorem three_defendants_outside (c : ClaimFacts) (h : c.defendants = 3) :
    c.suitable = false := by
  unfold ClaimFacts.suitable
  cases hr : c.route with
  | none => rfl
  | some rt => cases rt <;> simp [partiesOk, h]

/-- A claim against the Crown is never within the pilot. -/
theorem crown_outside (c : ClaimFacts) (h : c.defendantCrown = true) : c.suitable = false := by
  unfold ClaimFacts.suitable
  cases c.route <;> simp [h]

/-- A typical claim: one claimant in person with an address in Scotland, one
defendant in England, £2,000 for unpaid invoices. -/
def scottishClaimant : ClaimFacts where
  specifiedAmountOnly := true
  part8 := false
  cca1974 := false
  cca141MoneyOnly := false
  route := some .inPerson
  personalInjury := false
  claimants := 1
  defendants := 1
  claimantAdultIfIndividual := true
  claimantProtected := false
  claimantAddress := .scotlandOrNI
  claimantEmail := true
  english := true
  claimantRestrained := false
  defendantAddressEW := true
  defendantAdultIfIndividual := true
  defendantProtected := false
  defendantCrown := false

/-- A claimant in person with a Scottish address may use the pilot; the same
claimant acting through a representative may not (para 2.1(3)(i)). -/
example : scottishClaimant.suitable = true ∧
    { scottishClaimant with route := some .claimantRepresented }.suitable = false := by decide

/-- The same claim brought by represented claimants against represented
defendants, all with addresses in England and Wales. -/
def representedClaim (claimants defendants : Nat) : ClaimFacts :=
  { scottishClaimant with
    route := some .bothRepresented
    claimantAddress := .englandWales
    claimants := claimants
    defendants := defendants }

/-- Two represented claimants against two defendants are outside the pilot;
one claimant against two defendants is inside it (para 2.1(3)(f)(ii)). -/
example : (representedClaim 2 2).suitable = false ∧ (representedClaim 1 2).suitable = true := by
  decide

/-- Para 2.1(1): a claimant in person may use the pilot for a claim within
it; a represented claimant must use it where para 2.1(5A) applies. -/
inductive Use
  | notAvailable
  | optional
  | mandatory
  deriving DecidableEq, Repr

/-- Para 2.1(5A): the facts deciding whether a represented claimant must
use the pilot. -/
structure MandatoryFacts where
  /-- The conditions of para 2.1(3) are met, or would be met if both
  representatives were registered with MyHMCTS. -/
  conditionsMetIfRegistered : Bool
  /-- The claim is started under PD 7B, PD 7C or PD 51ZB. -/
  otherProcedure : Bool
  deriving DecidableEq, Repr

/-- Para 2.1(1) and (5A): how the pilot is available to a claimant. -/
def use (claimantRepresented : Bool) (suitable : Bool) (m : MandatoryFacts) : Use :=
  if claimantRepresented then
    if m.conditionsMetIfRegistered && !m.otherProcedure then .mandatory else .notAvailable
  else if suitable then .optional else .notAvailable

/-- Para 2.1(5C)(a): the claimant gives the defendant at least 14 days'
notice before starting the claim. The notice and the start are clear days
apart (r 2.8(3)). -/
abbrev noticeOk (cal : Calendar) (noticeGiven started : Date) : Prop :=
  atLeastDaysBefore cal 14 started noticeGiven

/-- Para 2.1(5B)–(5C): the defendant's representative must register with
MyHMCTS, notify the claimant and give an email address, and the claimant
must give that address in the online claim form. -/
abbrev para5BApplies (cal : Calendar) (noticeGiven started : Date) (defendantInstructed : Bool) :
    Prop :=
  noticeOk cal noticeGiven started ∧ defendantInstructed = true

/-- Notice given on Monday 1 February 2027 allows the claim to start on
Tuesday 16 February 2027 but not on Monday 15 February (14 clear days). -/
example : noticeOk Calendar.englandWales (ofYMD 2027 2 1) (ofYMD 2027 2 16) := by decide
example : ¬ noticeOk Calendar.englandWales (ofYMD 2027 2 1) (ofYMD 2027 2 15) := by decide

/-- Para 2.1(7): where both parties are represented but the defendant's
representative is not registered with MyHMCTS when the claim is issued, the
claim is sent out of the pilot as soon as it is issued. -/
def sentOutOnIssue (r : Representation) (defendantRepRegistered : Bool) : Bool :=
  r.claimant && r.defendant && !defendantRepRegistered

/-- Para 2.1(2): where paper documents go. -/
inductive PostalAddress
  /-- (a) HMCTS CMC, PO Box 12747, Harlow, CM20 9RA. -/
  | harlow
  /-- (b) the hearing centre that made an order or is to manage the claim. -/
  | hearingCentre
  deriving DecidableEq, Repr

/-- Para 2.1(2) and (2A): the hearing centre's address is used once the
parties have an order from a judge there or are told the claim is to be
managed there; otherwise the CTSC addresses. -/
def postalAddress (managedAtHearingCentre : Bool) : PostalAddress :=
  if managedAtHearingCentre then .hearingCentre else .harlow

/-- Para 2.1(5): the practice direction governs the claim, and prevails over
any conflicting provision, until the claim is sent out. After that the rest
of the Rules apply, with the changes the practice direction or the court's
orders make for sending out. -/
def pdGoverns (sentOut : Bool) : Bool := !sentOut

/-! ## Para 2A.1: fees -/

/-- Para 2A.1(1): a party may take a step on Online Civil Money Claims only
on payment of the fee, unless the party acts in person and has applied for
Help with Fees. -/
def mayTakeStep (inPerson helpWithFeesApplied feePaid : Bool) : Bool :=
  (inPerson && helpWithFeesApplied) || feePaid

/-- A represented party who has applied for Help with Fees must still pay
before taking a step. -/
theorem represented_must_pay (h : Bool) : mayTakeStep false h false = false := by
  cases h <;> rfl

/-! ## Para 3.1: records of steps (structural) -/

/-- Para 3.1: when a party takes a formal step on Online Civil Money Claims
the court records the step and its date, tells that party, and tells the
other parties unless an order or the practice direction provides
otherwise. -/
structure StepRecord where
  date : Date
  toldParty : Bool
  toldOthers : Bool
  othersExcluded : Bool
  deriving DecidableEq, Repr

/-- Para 3.1(2)–(3): the court has told everyone it must. -/
def StepRecord.complete (s : StepRecord) : Bool := s.toldParty && (s.othersExcluded || s.toldOthers)

end PD51R
end CPR
