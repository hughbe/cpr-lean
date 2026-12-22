import CPR.Part44.Main
import CPR.Part44.QOCS
import CPR.Part06.Service

/-!
# Practice Direction 44: General Rules about Costs

Supplements CPR Part 44.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-44-general-rules-about-costs/part-44-general-rules-about-costs2>,
page "Updated: Saturday, 6 April 2024", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para       | Subject                                                       | Status |
|------------|---------------------------------------------------------------|--------|
| 1.1        | Signature of costs documents; statements of truth             | formalised |
| 1.2        | Form N260 and model bills                                     | structural |
| 2.1–2.6    | VAT: scope, registration number, entitlement, disputes       | formalised |
| 2.7–2.10   | VAT rate changes: election, apportionment, variation before final certificate | formalised |
| 2.11       | Disbursements not classified as such for VAT purposes         | formalised |
| 2.12–2.14  | No VAT: litigants in person, Government Departments, s 194(3) orders | formalised |
| 3.1–3.7    | Costs budgets where no costs management order: the 20% difference | formalised |
| 4.1–4.2    | Costs orders and the table of their effect                    | formalised |
| 5.1–5.2    | Fees of counsel; conveyancing counsel                         | formalised |
| 6.1–6.2    | Indemnity and standard bases                                  | formalised (linked to `Part44.Item`) |
| 7.1–7.3    | Contractual costs and mortgages                               | formalised |
| 8.1–8.3    | Procedure for assessing costs                                 | formalised (linked to `Part44.Procedure`) |
| 9.1–9.4    | Summary assessment: when, mortgagees, consent orders          | formalised |
| 9.5–9.6    | Statement of costs: contents and time for filing              | formalised |
| 9.7–9.10   | No summary assessment by a costs officer, legal aid, children; consent | formalised |
| 10.1–10.3  | Duty to notify under r 44.8                                   | formalised (linked to `Part44.NotifyCase`) |
| 11.1–11.3  | Misconduct under r 44.11                                      | formalised |
| 12.1–12.7  | Qualified one-way costs shifting                              | formalised (linked to `Part44.ThirdPartyHead`) |

Counts: 17 formalised, 0 partial, 1 structural, 0 omitted.

Money is in pence. Percentages are whole numbers.

## Source check

The rules cited (rr 3.15, 25.1(1)(o), 38.4, 44.2, 44.3, 44.5, 44.6, 44.8,
44.11, 44.16, 46.2, 47.22–47.24) and PD 46 para 2.1 are read from
legislation.gov.uk and justice.gov.uk as at 14 and 18 December 2026.
r 25.1(1)(o) is the power to direct a party to file accounts, as para
7.3(1) says. Points in the text:

* [QA pd44-para1-2] Para 1.2 says Precedents A, B and C are in the
  "Schedule of Costs Precedents annexed to this Practice Direction". The
  Schedule is annexed to Practice Direction 47, as para 2.5 of PD 44 and
  PD 47 itself say.
* [QA pd44-para2-1] Para 2.1 reads "claims for VAT) which are made"; the
  closing bracket has no opening bracket.
* [QA pd44-para2-6] Para 2.6 refers to "a bill from a solicitor to the
  solicitor’s legal representative’s own client"; the bill meant is one
  from a solicitor to the solicitor's own client.
* [QA pd44-para2-10] The heading before para 2.10, and its contents entry,
  read "the conclusion of a detailed settlement"; para 2.10 itself refers to
  "the conclusion of a detailed assessment".
* [QA pd44-para4-2] In the table in para 4.2, the entry for "Claimant’s/
  Defendant’s costs in case/application" reads "is awarded costs at the end
  the proceedings"; the word "of" is missing.
* [QA pd44-para4-2-costs-in-case] In the same entry, the second sentence
  says that where another party is awarded costs at the end, "the party in
  whose favour the final costs order is made is not liable to pay the costs
  of any other party" in respect of that part. It does not say whether that
  party recovers its own costs of that part. See `CostsOrder.recovers`.
* [QA pd44-para2-11-5] Para 2.11(5) ends "not to the client" with no full
  stop.
* [QA pd44-lsc] Paras 9.5(3)(b), 9.8 and 10.1 refer to an "LSC funded
  client" and to "the LSC". The Legal Services Commission was abolished on
  1 April 2013 by s 38 of the Legal Aid, Sentencing and Punishment of
  Offenders Act 2012; paras 9.5(3)(c) and 9.8 already cover civil legal
  services under Part 1 of that Act.
* [QA pd44-para8-1] Para 8.1 says r 44.6 allows the court either to make a
  summary assessment or to order a detailed assessment. Since 1 October
  2025 (S.I. 2025/893 r 7) r 44.6(1) also allows the court to give
  directions for a summary assessment at a later date (r 44.6(1)(b)), and
  r 44.6(2) allows another judge who could have decided the claim or
  application to make that assessment if there is good reason. Para 9.7
  still provides only for "a further hearing before the same judge". See
  `para8_1Options`, `para9_7Judge`.

Para 9.5(4)(a) sets a period of 2 days, so r 2.8(4) applies: Saturdays,
Sundays, bank holidays, Christmas Day and Good Friday do not count. The
24 hours of para 9.5(4)(b) are counted in hours.
-/

namespace CPR
namespace PD44

open Date Part02 Part06 Part44 Part44.QOCS

/-! ## Para 1: documents and forms -/

/-- **Para 1.1**: a statement of truth is required in assessment
proceedings only where a rule or practice direction requires it or the
court orders it. -/
def statementOfTruthRequired (ruleOrPdRequires courtOrders : Bool) : Bool :=
  ruleOrPdRequires || courtOrders

/-- Para 1.2: a bill departing from the model forms explains the departure
in its background information.

[QA pd44-para1-2] The model forms are Precedents A, B and C in the Schedule
of Costs Precedents annexed to Practice Direction 47. -/
def departureExplained (departsFromModel explanationGiven : Bool) : Bool :=
  !departsFromModel || explanationGiven

/-! ## Para 2: VAT -/

/-- **Paras 2.3–2.4**: the VAT that may be included in a claim for costs:
only the part the receiving party cannot recover as input tax.
`recoverablePct` is the percentage it can recover. -/
def vatClaimable (vat recoverablePct : Nat) : Nat :=
  vat * (100 - min recoverablePct 100) / 100

/-- A receiving party able to recover all its VAT as input tax claims none. -/
theorem fully_recoverable_none (vat : Nat) : vatClaimable vat 100 = 0 := by
  simp [vatClaimable]

/-- A receiving party who recovers no VAT claims all of it. -/
theorem none_recoverable_all (vat : Nat) : vatClaimable vat 0 = vat := by
  simp [vatClaimable]

/-- The claimable VAT never exceeds the VAT charged. -/
theorem vatClaimable_le (vat p : Nat) : vatClaimable vat p ≤ vat := by
  unfold vatClaimable
  have : vat * (100 - min p 100) ≤ vat * 100 := Nat.mul_le_mul_left _ (by omega)
  have := Nat.div_le_div_right (c := 100) this
  simpa using this

/-- Paras 2.12–2.14 and 2.11: the facts about the costs or the item that
decide whether VAT may be included.

[QA pd44-para2-11-5] Para 2.11(5) ends "not to the client" with no full
stop. -/
structure VatItem where
  /-- 2.12: the work was done by a litigant in person. -/
  litigantInPerson : Bool
  /-- 2.13: costs paid to a Government Department for services of its
  legal staff. -/
  governmentLegalStaff : Bool
  /-- 2.14: the bill is presented under an order under s 194(3) of the
  Legal Services Act 2007. -/
  section194Order : Bool
  /-- 2.11(4)(b): a payment made by the legal representative as agent for
  the receiving party (for example court fees or an expert's fee), which is
  a disbursement for VAT purposes. -/
  agentPayment : Bool
  deriving DecidableEq, Repr

/-- **Paras 2.11–2.14**: VAT may be included for the item. Payments that
are part of the legal representative's services, including overheads and
supplies made to the representative (2.11(2), (3), (4)(a), (5)), carry VAT;
payments made as agent (2.11(4)(b), (6)) do not. -/
def VatItem.vatIncluded (v : VatItem) : Bool :=
  !v.litigantInPerson && !v.governmentLegalStaff && !v.section194Order && !v.agentPayment

/-- A solicitor acting in person claims no VAT on the work (para 2.12). -/
theorem solicitor_in_person_no_vat (g s a : Bool) :
    (VatItem.mk true g s a).vatIncluded = false := rfl

/-- Para 2.8: the rate charged where the rate of VAT changes during a
supply. Unless a contrary indication is given in writing, the supplier is
assumed to have elected the lower rate. -/
def rateAssumed (oldRate newRate : Nat) (contraryIndicationInWriting : Option Nat) : Nat :=
  contraryIndicationInWriting.getD (min oldRate newRate)

/-- Para 2.9: work before, on and after the date of a change of rate is
shown in separate parts. Given the work items as (day number, pence), the
two parts split at the change date. -/
def apportion (changeDay : Date) (work : List (Date × Nat)) : Nat × Nat :=
  ((work.filter (fun w => w.1.num < changeDay.num)).foldr (fun w a => w.2 + a) 0,
   (work.filter (fun w => changeDay.num ≤ w.1.num)).foldr (fun w a => w.2 + a) 0)

/-- **Para 2.10**: a party may apply to vary a detailed assessment for a
change in the rate of VAT only before the final costs certificate is
issued.

Modelling choice: dates are whole days. A change of rate on the day the
assessment concludes is within para 2.10, and a change or an application on
the day the certificate is issued is not.

[QA pd44-para2-10] The heading before para 2.10 says "detailed settlement".
-/
abbrev mayVaryForRateChange (rateChangedOn : Date) (assessmentConcluded : Date)
    (finalCertificate : Option Date) (applicationOn : Date) : Prop :=
  assessmentConcluded.num ≤ rateChangedOn.num ∧
    match finalCertificate with
    | some c => rateChangedOn.num < c.num ∧ applicationOn.num < c.num
    | none => True

/-! ## Para 3: costs budgets without a costs management order -/

/-- **Para 3.1**: Section 3 applies where the parties filed budgets under
PD 3D but no costs management order was made under r 3.15. -/
def para3Applies (budgetsFiled cmoMade : Bool) : Bool := budgetsFiled && !cmoMade

/-- **Paras 3.2, 3.5**: there is a difference of 20% or more between the
costs claimed and the budget.

Modelling choice: the difference is measured as a percentage of the
budget, in either direction. -/
def differs20 (claimed budget : Nat) : Bool :=
  let diff := if claimed ≤ budget then budget - claimed else claimed - budget
  decide (budget ≤ 5 * diff)

/-- Para 3.2: with such a difference the receiving party must give a
statement of reasons with the bill. -/
def reasonsStatementRequired (budgetsFiled cmoMade : Bool) (claimed budget : Nat) : Bool :=
  para3Applies budgetsFiled cmoMade && differs20 claimed budget

/-- **Para 3.6**: the power to restrict recoverable costs for the paying
party's reasonable reliance exists only where the difference is 20% or
more and the paying party reasonably relied on the budget. -/
abbrev mayRestrictForReliance (claimed budget : Nat) (reasonablyRelied : Bool) : Prop :=
  differs20 claimed budget = true ∧ reasonablyRelied = true

/-- **Para 3.7**: the court may treat the difference as evidence of
unreasonable or disproportionate costs only where the difference is 20% or
more and no satisfactory explanation is given. -/
abbrev mayTreatDifferenceAsEvidence (claimed budget : Nat) (satisfactoryExplanation : Bool) :
    Prop :=
  differs20 claimed budget = true ∧ satisfactoryExplanation = false

/-- Costs claimed of £24,000 against a budget of £20,000 differ by exactly
20%; £23,999 does not reach 20%. -/
example : differs20 2400000 2000000 = true := by decide
example : differs20 2399900 2000000 = false := by decide

/-- A bill 10% over budget never engages the para 3.6 power. -/
theorem ten_percent_no_restriction (r : Bool) : ¬ mayRestrictForReliance 2200000 2000000 r := by
  simp [mayRestrictForReliance, differs20]

/-! ## Para 4: the costs orders the court commonly makes -/

/-- A party to the proceedings. -/
abbrev Party := Part44.Side

/-- Para 4.2: the costs orders in the table. -/
inductive CostsOrder
  /-- "Costs" or "costs in any event" for the party. -/
  | inAnyEvent (p : Party)
  /-- "Costs in the case" or "costs in the application". -/
  | inTheCase
  /-- "Costs reserved". `later` is any later order about these costs. -/
  | reserved (later : Option CostsOrder)
  /-- "Claimant's (or defendant's) costs in case/application". -/
  | partyCostsInCase (p : Party)
  /-- "Costs thrown away" for the party. -/
  | thrownAway (p : Party)
  /-- "Costs of and caused by" for the party. -/
  | ofAndCausedBy (p : Party)
  /-- "Costs here and below" for the party. -/
  | hereAndBelow (p : Party)
  /-- "No order as to costs" or "each party to pay own costs". -/
  | noOrder
  deriving Repr

/-- **Para 4.2**: who recovers the costs of the part of the proceedings to
which the order relates ([QA pd44-para4-2] for the missing "of" in the
table), given the party (if any) awarded costs at the end
of the proceedings. `none` means that each party bears its own costs of that
part.

Modelling choice: under "Claimant's/Defendant's costs in case/application",
where another party is awarded costs at the end, the model gives the costs
of that part to no one.

[QA pd44-para4-2-costs-in-case] The table says for that case only that "the
party in whose favour the final costs order is made is not liable to pay
the costs of any other party" in respect of that part. It does not say
whether the party awarded costs at the end recovers its own costs of that
part. -/
def CostsOrder.recovers : CostsOrder → Option Party → Option Party
  | .inAnyEvent p, _ => some p
  | .inTheCase, final => final
  | .reserved none, final => final
  | .reserved (some o), final => o.recovers final
  | .partyCostsInCase p, final => if final = some p then some p else none
  | .thrownAway p, _ => some p
  | .ofAndCausedBy p, _ => some p
  | .hereAndBelow p, _ => some p
  | .noOrder, _ => none

/-- Costs reserved, with no later order, are costs in the case. -/
theorem reserved_is_costs_in_case (final : Option Party) :
    (CostsOrder.reserved none).recovers final = CostsOrder.inTheCase.recovers final := rfl

/-- A party with "costs in any event" recovers them whoever wins. -/
theorem in_any_event (p : Party) (f g : Option Party) :
    (CostsOrder.inAnyEvent p).recovers f = (CostsOrder.inAnyEvent p).recovers g := rfl

/-- In the model, a party with its "costs in the case" never has to pay the
other side's costs of that part, even if the other side wins at the end.
This follows from the modelling choice in `CostsOrder.recovers`
[QA pd44-para4-2-costs-in-case]. -/
theorem party_costs_in_case_never_pays (p : Party) (final : Option Party) :
    (CostsOrder.partyCostsInCase p).recovers final ≠ some p.other := by
  unfold CostsOrder.recovers
  split
  · intro h; cases p <;> simp_all [Side.other]
  · simp

/-- Where the order on an application is "claimant's costs in the case" and
the defendant wins at trial, neither party recovers the costs of the
application from the other. -/
example : (CostsOrder.partyCostsInCase .claimant).recovers (some .defendant) = none := rfl

/-! ## Para 5: fees of counsel -/

/-- **Para 5.1(2)**: the court will generally state an opinion on whether
the hearing was fit for counsel only where (a) the paying party asks, (b)
more than one counsel appeared for a party, or (c) the court wishes to
record that the case was not fit for counsel. -/
def opinionOnCounselExpected (payingPartyAsks moreThanOneCounsel notFit : Bool) : Bool :=
  payingPartyAsks || moreThanOneCounsel || notFit

/-- Para 5.2(2): the route of appeal against a decision on conveyancing
counsel's fees. -/
inductive FeeAppealRoute
  /-- Part 52. -/
  | part52
  /-- rr 47.22–47.24, from an authorised court officer. -/
  | rules47_22to24
  deriving DecidableEq, Repr

def feeAppealRoute (byAuthorisedCourtOfficer : Bool) : FeeAppealRoute :=
  if byAuthorisedCourtOfficer then .rules47_22to24 else .part52

/-! ## Para 6: the bases of assessment -/

/-- **Para 6.1(a)** and **6.2(a)**: on either basis the court disallows
costs it finds to have been unreasonably incurred (r 44.3(1)). -/
theorem unreasonably_incurred_disallowed (i : Item) (h : i.reasonablyIncurred = .no)
    (prop : Bool) : i.standard prop = 0 ∧ i.indemnity = 0 :=
  Item.unreasonable_disallowed i h prop

/-- **Para 6.2(d)**: on the standard basis the court disallows costs about
whose reasonableness it is in doubt; para 6.1 has no such limb, and on the
indemnity basis the doubt goes to the receiving party (r 44.3(3)). -/
theorem doubtful_items (i : Item) (h : i.reasonablyIncurred = .doubtful) (prop : Bool) :
    i.standard prop = 0 ∧ i.indemnity = min i.claimed (i.reasonableUpTo + i.reasonableDoubt) :=
  Item.doubtful_item i h prop

/-! ## Para 7: costs payable under a contract; mortgages -/

/-- Para 7.2(5): the grounds on which a court may refuse a mortgagee costs
in whole or in part. -/
inductive RefusalGround
  /-- (a) the s 51 discretion. -/
  | section51
  /-- (b) the equitable power to fix the terms of redemption. -/
  | redemptionTerms
  /-- (c) the extent of the contractual right to add costs to the
  security. -/
  | contractualExtent
  deriving DecidableEq, Repr

/-- **Para 7.2(6)**: an order for costs deprives a mortgagee of its right to
add costs to the security only if made with reference to that right and
after an adjudication that the mortgagee should be deprived of them. -/
def deprivesSecurityRight (madeWithReferenceToRights adjudicated : Bool) : Bool :=
  madeWithReferenceToRights && adjudicated

/-- **Para 7.1**: r 44.5 applies only when the court is assessing costs
payable under a contract; it does not oblige the court to assess, nor the
mortgagee to apply for an order. -/
def rule44_5Engaged (courtAssessingContractualCosts : Bool) : Bool :=
  courtAssessingContractualCosts

/-- **Para 7.3**: where the contract lets the mortgagee add litigation
costs to the security or require the mortgagor to pay them, the mortgagor
may apply for an account of the mortgagee's costs (r 25.1(1)(o)), and the
disputed costs may be assessed under r 44.5. -/
def mortgagorMayApplyForAccount (mayAddToSecurity mayRequirePayment : Bool) : Bool :=
  mayAddToSecurity || mayRequirePayment

/-! ## Para 8: procedure for assessing costs -/

/-- **Para 8.1**: the procedures para 8.1 describes.

[QA pd44-para8-1] Para 8.1 names only summary assessment and detailed
assessment. r 44.6(1) has, since 1 October 2025, a third option, (b): directions
for a summary assessment at a later date (`Part44.Procedure.summaryLater`). -/
def para8_1Options : List Procedure := [.summaryNow, .detailed]

/-- The procedures r 44.6(1) now allows. -/
def rule44_6Options : List Procedure := [.summaryNow, .summaryLater, .detailed]

/-- [QA pd44-para8-1] Para 8.1 does not list the later summary
assessment; r 44.6(1) does. -/
theorem para8_1_omits_later :
    Procedure.summaryLater ∉ para8_1Options ∧ Procedure.summaryLater ∈ rule44_6Options := by
  decide

/-- **Para 8.2**: an order for costs that says nothing else is an order for
detailed assessment. -/
def defaultProcedure (orderProvides : Option Procedure) : Procedure :=
  orderProvides.getD .detailed

/-- **Para 8.3**: where some costs are fixed and some are not, only those
not fixed are assessed. Fixed and other costs are given in pence. -/
def toBeAssessed (fixedPart otherPart : Nat) : Nat × Nat := (fixedPart, otherPart)

/-! ## Para 9: summary assessment -/

/-- **Para 9.1**: the court should consider summary assessment whenever it
makes an order about costs that does not provide only for fixed costs. -/
def shouldConsiderSummary (onlyFixedCosts : Bool) : Bool := !onlyFixedCosts

/-- Para 9.2: the hearing at which the order is made. -/
structure Hearing where
  /-- (a) the trial of a fast track case. -/
  fastTrackTrial : Bool
  /-- (b) the length of any other hearing, in minutes. -/
  lengthMinutes : Nat
  /-- Para 9.2: there is good reason not to assess summarily (for example,
  substantial grounds for disputing the sum that cannot be dealt with
  summarily). -/
  goodReasonNot : Bool
  /-- Para 9.3: mortgagee's costs in proceedings relating to a mortgage. -/
  mortgageeCosts : Bool
  /-- Para 9.3: the mortgagee asks for its costs to be paid by another
  party. -/
  mortgageeSeeksOrder : Bool
  deriving DecidableEq, Repr

/-- One court day, in minutes. -/
def oneDay : Nat := 24 * 60

/-- **Paras 9.2–9.3**: the general rule calls for a summary assessment.

Modelling choice: "a hearing which has lasted not more than one day" is
read as a hearing that has not run into a second day; the model measures
it as at most 24 hours of hearing time. -/
def Hearing.summaryGeneralRule (h : Hearing) : Bool :=
  (h.fastTrackTrial || decide (h.lengthMinutes ≤ oneDay)) && !h.goodReasonNot
    && (!h.mortgageeCosts || h.mortgageeSeeksOrder)

/-- A mortgagee who does not ask for an order for costs against another
party is outside the para 9.2 general rule. -/
theorem mortgagee_outside (h : Hearing) (hm : h.mortgageeCosts = true)
    (hs : h.mortgageeSeeksOrder = false) : h.summaryGeneralRule = false := by
  simp [Hearing.summaryGeneralRule, hm, hs]

/-- Para 9.5(2): the statement of costs. -/
structure Statement where
  /-- (a) hours claimed. -/
  hours : Bool
  /-- (b) hourly rate. -/
  hourlyRate : Bool
  /-- (c) grade of fee earner. -/
  grade : Bool
  /-- (d) amount and nature of disbursements other than counsel's fee for
  appearing. -/
  disbursements : Bool
  /-- (e) legal representative's costs of attending the hearing. -/
  attendance : Bool
  /-- (f) counsel's fees. -/
  counselFees : Bool
  /-- (g) VAT on these amounts. -/
  vat : Bool
  /-- 9.5(3): signed by the party or its legal representative. -/
  signed : Bool
  /-- 9.5(3): the party is legally aided or represented by an employee. -/
  certificateExempt : Bool
  /-- 9.5(3): includes the certificate at the end of Form N260. -/
  n260Certificate : Bool
  deriving DecidableEq, Repr

/-- **Para 9.5(2)–(3)**: the statement is complete. -/
def Statement.complete (s : Statement) : Bool :=
  s.hours && s.hourlyRate && s.grade && s.disbursements && s.attendance && s.counselFees && s.vat
    && s.signed && (s.certificateExempt || s.n260Certificate)

/-- At least 24 hours separate instant `a` from the later instant `b`
(minutes within a day run from 0 to 1439). -/
abbrev atLeast24HoursBefore (a b : Instant) : Prop :=
  a.date.num + 1 < b.date.num ∨ (a.date.num + 1 = b.date.num ∧ a.minute ≤ b.minute)

/-- **Para 9.5(4)**: the statement is filed and served in time: for a fast
track trial, at least 2 days before the trial (r 2.8); for any other
hearing, at least 24 hours before the time fixed. -/
abbrev statementInTime (cal : Calendar) (fastTrackTrial : Bool) (hearing filed : Instant) : Prop :=
  if fastTrackTrial then atLeastDaysBefore cal 2 hearing.date filed.date
  else atLeast24HoursBefore filed hearing

/-- **Para 9.7**: who may make a summary assessment the court could not make
on the day.

[QA pd44-para8-1] Para 9.7 provides for a further hearing "before the same
judge"; r 44.6(2) also allows another judge who could have decided the claim
or application to make the assessment if there is good reason
(`Part44.otherJudgeMayAssess`). -/
def para9_7Judge (sameJudge : Bool) : Bool := sameJudge

/-- [QA pd44-para8-1] On the facts r 44.6(2) describes, para 9.7 does
not allow another judge to assess, and the rule does. -/
theorem para9_7_narrower :
    para9_7Judge false = false ∧ otherJudgeMayAssess true true true := ⟨rfl, rfl, rfl, rfl⟩

/-- Para 9.7: a costs officer cannot be ordered to make a summary
assessment. -/
def costsOfficerMaySummarilyAssess : Bool := false

/-- Paras 9.8–9.9: the receiving party.

[QA pd44-lsc] Para 9.8 also names an "LSC funded client"; the model's
`legallyAided` covers every category para 9.8 lists. -/
structure ReceivingParty where
  /-- 9.8: an assisted person or a person receiving civil legal services
  under Part 1 of the 2012 Act. -/
  legallyAided : Bool
  /-- 9.9: a child or protected party. -/
  childOrProtected : Bool
  /-- 9.9(1): the legal representative has waived the right to further
  costs. -/
  waived : Bool
  deriving DecidableEq, Repr

/-- **Paras 9.8–9.9(1)**: the court may summarily assess the receiving
party's costs. -/
def ReceivingParty.maySummarilyAssess (r : ReceivingParty) : Bool :=
  !r.legallyAided && (!r.childOrProtected || r.waived)

/-- Para 9.9(2): costs payable *by* a child may be summarily assessed; only
costs payable *to* a child are restricted. -/
def childPayingMayBeAssessed : Bool := true

/-- **Para 9.10**: an agreed costs order states that it is by consent. -/
def agreedCostsOrderOk (amountAgreed statesConsent : Bool) : Bool :=
  !amountAgreed || statesConsent

/-! ## Para 10: duty to notify under r 44.8 -/

/-- Para 10.1: who is a "party" to be notified under r 44.8.

[QA pd44-lsc] Para 10.1 names "the LSC" among the funders. -/
inductive Notifiable
  | theParty
  /-- An insurer, trade union, the Lord Chancellor or another person who
  instructed the representative or is liable for its fees. -/
  | funder
  deriving DecidableEq, Repr

/-- **Para 10.2**: the notification also explains why the order was made. -/
def notificationComplete (n : NotifyCase) (cal : Calendar) (explained : Bool) : Bool :=
  n.complied cal && explained

/-- **Para 10.3**: the court may require evidence of reasonable steps to
comply with r 44.8 only where the r 44.8 duty arose. -/
abbrev mayRequireEvidence (n : NotifyCase) : Prop := n.dutyArises

/-! ## Para 11: misconduct -/

/-- **Para 11.1**: before an order under r 44.11, the party or legal
representative is given a reasonable opportunity to make written
submissions or, if the legal representative wishes, to attend a hearing. -/
def misconductOrderProcedureOk (opportunityGiven : Bool) : Bool := opportunityGiven

/-! ## Para 12: qualified one-way costs shifting -/

/-- **Para 12.2**: a credit hire claim pursued for the hire company is a
claim for another's financial benefit within r 44.16(2)(a). -/
def creditHire : ThirdPartyHead := .other

/-- **Para 12.3**: care given free by relatives and friends (personal care,
domestic help, childminding, home maintenance, decorating, gardening,
chauffeuring) is "gratuitous provision of care", which is excluded from
r 44.16(2)(a). -/
def careByRelatives : ThirdPartyHead := .gratuitousCare

/-- A claim including credit hire engages r 44.16(2)(a); one whose only
third-party head is care by relatives does not. -/
theorem credit_hire_engages :
    (Rule44_16.mk false [creditHire] false).ground2a = true ∧
      (Rule44_16.mk false [careByRelatives] false).ground2a = false := ⟨rfl, rfl⟩

/-- Para 12.4: how issues of fundamental dishonesty are dealt with. -/
inductive DishonestyStage
  /-- (a) at trial: normally determined there. -/
  | trial
  /-- (b) after settlement: only in exceptional circumstances. -/
  | settled
  /-- (c) after a notice of discontinuance not set aside under r 38.4: the
  court may direct a determination. -/
  | discontinued
  deriving DecidableEq, Repr

/-- **Para 12.4**: whether the issue may be determined in the
proceedings. -/
def DishonestyStage.mayDetermine : DishonestyStage → Bool → Bool
  | .trial, _ => true
  | .settled, exceptional => exceptional
  | .discontinued, _ => true

/-- **Para 12.6**: in a case under r 44.16(1) or (2)(a), the court will
normally order costs even beyond the claimant's damages, interest and
costs: the QOCS cap does not limit such an order. -/
def para12_6Applies (r : Rule44_16) : Bool := r.fundamentallyDishonest || r.ground2a

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 9.5(4)(a): for a fast track trial on Tuesday 9 March 2027, the 2 clear
days are Friday 5 and Monday 8 March, so the statement of costs must be
filed and served by Thursday 4 March. -/
example : statementInTime ew true (Instant.at (ymd 2027 3 9) 10 0) (Instant.at (ymd 2027 3 4) 17 0) := by
  decide
example : ¬ statementInTime ew true (Instant.at (ymd 2027 3 9) 10 0) (Instant.at (ymd 2027 3 5) 9 0) := by
  decide

/-- Para 9.5(4)(b): for an application listed at 10.30 a.m. on Tuesday 9 March
2027, a statement filed at 10.30 a.m. on Monday 8 March is in time and one
filed at 10.31 a.m. is not. -/
example : statementInTime ew false (Instant.at (ymd 2027 3 9) 10 30) (Instant.at (ymd 2027 3 8) 10 30) := by
  decide
example : ¬ statementInTime ew false (Instant.at (ymd 2027 3 9) 10 30)
    (Instant.at (ymd 2027 3 8) 10 31) := by decide

/-- Para 9.5(4)(b) counts hours, so the weekend counts: for an application at
10 a.m. on Monday 8 March 2027, a statement filed at 9 a.m. on Sunday 7 March
is in time. -/
example : statementInTime ew false (Instant.at (ymd 2027 3 8) 10 0) (Instant.at (ymd 2027 3 7) 9 0) := by
  decide

/-- Paras 2.3–2.4: where a bill carries £2,000 of VAT and 40% of it is
recoverable as input tax, £1,200 may be claimed. -/
example : vatClaimable 200000 40 = 120000 := by decide

/-- Para 2.10: the rate of VAT changes on 1 June 2027, after a detailed
assessment concluded on 20 May. An application on 10 June may be made if no
final costs certificate has been issued, and not if one was issued on
5 June. -/
example : mayVaryForRateChange (ymd 2027 6 1) (ymd 2027 5 20) none (ymd 2027 6 10) := by decide
example : ¬ mayVaryForRateChange (ymd 2027 6 1) (ymd 2027 5 20) (some (ymd 2027 6 5))
    (ymd 2027 6 10) := by decide

end PD44
end CPR
