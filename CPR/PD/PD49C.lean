import CPR.Part49.Main
import CPR.Part02.Time
import CPR.Part45.Commencement
import CPR.Basic.Track

/-!
# Practice Direction 49C: Consumer Credit Act 2006 – unfair relationships

Supplements CPR Part 49.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part49/practice-direction-49c-consumer-credit-act-2006-unfair-relationships>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).
"The Act" is the Consumer Credit Act 1974 (para 1.1); section numbers below
are of that Act.

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1–1.2   | Interpretation                                              | structural |
| 2.1–2.4   | When the Consumer Credit Act procedure must be used         | formalised (`mustUseProcedure`) |
| 3.1–3.3   | The provisions of the Act covered; land and money-only claims | formalised (`Provision`, `Claim.inScope`) |
| 4.1–4.2   | Goods claims made at the wrong hearing centre               | formalised (`goodsClaimRoute`) |
| 4.3       | Time order claims: where made                               | formalised |
| 5.1–5.3   | Hearing date fixed on issue; particulars served with the claim form | formalised |
| 5.4–5.6   | No acknowledgment or defence required; defence in 14 days; no Part 12 | formalised (`defenceInTime`, `defaultJudgmentAvailable`) |
| 5.7–5.8   | 28 days' notice of the hearing                              | formalised (`noticeInTime`) |
| 6.1–6.3   | Powers at the hearing; allocation                           | formalised (`hearingOutcome`) |
| 7.1–7.2   | Particulars of claim: goods under hire purchase or conditional sale | formalised (`GoodsParticulars`) |
| 7.3–7.4   | Particulars of claim: time orders                           | formalised (`TimeOrderParticulars`) |
| 7.5       | Particulars of claim: enforcement needing a court order     | formalised |
| 8.1–8.7   | Admission of goods claims under s 90(1)                     | partial (the period in para 8.3 cannot be identified) |
| 9.1–9.5   | Parties: s 141(5), assignees, deceased debtors              | formalised |
| 10.1–10.3 | Notice of intention to seek an unfair relationship order    | formalised (`unfairRelationshipNoticeInTime`) |

Counts: 13 formalised, 1 partial, 1 structural, 0 omitted.

## Source check

The rules the practice direction cites are read from the Part files
(`CPR/Part14/Main.lean`, `CPR/Part26/Main.lean`,
`CPR/Part45/Commencement.lean`), which follow legislation.gov.uk to
14 December 2026. Points in the text:

* [QA pd49c-para8-3] Para 8.3 says the defendant should admit "within the
  period for making an admission specified in rule 14.2(b)". Part 14 as
  substituted from 1 October 2023 specifies no period for making an
  admission, and r 14.2 has no paragraph (b) (`admissionPeriod`).
* [QA pd49c-para6-3] Para 6.3 applies "Rule 26.7 (3) and (4)" to
  allocation after the hearing. r 26.7(3) concerns claims referred to the
  Small Claims Mediation Service; the provisions on further information and
  allocation hearings are r 26.7(4) and (5) (`allocationRulesApplied`).
* [QA pd49c-para4-3-note] The note after para 4.3 says r 45.16(2)(b) allows
  fixed costs "where such a claim is made". Para 4.3 concerns time order
  claims; r 45.16(2)(b) concerns a fixed-date claim in which judgment is given
  for delivery of goods (`fixedCostsNoteApplies`).
* [QA pd49c-para4-2] Para 4.2(2) reads "if a claim is not made the County
  Court hearing centre", without "at".
* [QA pd49c-title] The title names the Consumer Credit Act 2006 and unfair
  relationships. Para 1.1 defines "the Act" as the Consumer Credit Act 1974,
  and the procedure covers every claim listed in para 3.1, of which one
  (para 3.1(5)) is an unfair relationship application.
* [QA pd49c-para8-1-footnote] On the justice.gov.uk page the footnote marker
  "1" after "section 90(1)" in para 8.1 links to the former PD 7B page; the
  page has no footnotes.
* [QA pd49c-para7-2-j] Para 7.2(j) asks whether "a default notice or a notice
  under section 76(1) or section 88(1) of the Act" has been served. Section
  88(1) of the Consumer Credit Act 1974 prescribes the contents of a default
  notice, which is served under s 87(1). The notice of termination in
  non-default cases is given under s 98(1) (`GoodsParticulars`).

Time: under r 2.8(1)(b) the rules on computing time apply to the periods in
this practice direction. The 14 days of paras 5.5 and 10.2 and the 28 days of
para 5.7 are over 5 days, so every day counts (r 2.8(4)).
-/

namespace CPR
namespace PD49C

open Date Part02 Calendar

/-- The practice direction in the Part 49 list (r 49.1). -/
def pd : Part49.SpecialistPD := .pd49C

/-! ## Paras 2 and 3: scope of the Consumer Credit Act procedure -/

/-- Para 3.1: the provisions of the Act under which a claim brings the
procedure into play. -/
inductive Provision
  /-- (1) s 141: creditor's claim to enforce a regulated agreement relating
  to goods etc. -/
  | s141
  /-- (2) s 129: debtor's or hirer's claim for a time order. -/
  | s129
  /-- (3) s 90: creditor's claim to recover protected goods. -/
  | s90
  /-- (4) s 92(1): claim to enter premises to take possession of goods. -/
  | s92_1
  /-- (5) s 140B(2)(a): application for an order on an unfair
  relationship. -/
  | s140B_2_a
  /-- (6)(a) s 65(1): improperly executed agreement. -/
  | s65_1
  /-- (6)(b) s 86(2): death of debtor or hirer. -/
  | s86_2
  /-- (6)(c) s 111(2): default notice not served on surety. -/
  | s111_2
  /-- (6)(d) s 124(1) or (2): negotiable instrument. -/
  | s124
  /-- (6)(e) s 105(7)(a) or (b): security not in writing or improperly
  executed. -/
  | s105_7
  deriving DecidableEq, Repr

/-- A claim, as far as paras 2 and 3 are concerned. -/
structure Claim where
  provision : Provision
  /-- Para 3.2: the claim relates to the recovery of land. -/
  recoveryOfLand : Bool
  /-- Para 3.3: the agreement relates only to money. -/
  moneyOnly : Bool
  deriving DecidableEq, Repr

/-- Paras 3.1–3.3: the practice direction applies to the claim. -/
def Claim.inScope (c : Claim) : Bool :=
  !c.recoveryOfLand && !(c.provision == .s141 && c.moneyOnly)

/-- Para 2.1: the claimant must use the Consumer Credit Act procedure for a
claim within para 3. -/
def mustUseProcedure (c : Claim) : Bool := c.inScope

/-- Para 3.3: a creditor's s 141 claim on a money-only agreement is started by
a Part 7 claim form. -/
def mustUsePart7 (c : Claim) : Bool := c.provision == .s141 && c.moneyOnly && !c.recoveryOfLand

/-- A s 141 claim on a money-only agreement never uses the procedure; it goes
by Part 7 (para 3.3). -/
theorem money_only_s141_part7 (land : Bool) (h : land = false) :
    mustUseProcedure ⟨.s141, land, true⟩ = false ∧ mustUsePart7 ⟨.s141, land, true⟩ = true := by
  subst h; decide

/-- Any listed claim relating to the recovery of land is outside the
procedure (para 3.2). -/
theorem land_outside (p : Provision) (m : Bool) : mustUseProcedure ⟨p, true, m⟩ = false := by
  simp [mustUseProcedure, Claim.inScope]

/-! ## Para 4: where claims are made -/

/-- Paras 4.1–4.2 and 5.2: a goods claim made at a hearing centre that does
not serve the relevant address is issued there and sent to the centre that
does, which fixes the hearing date. -/
inductive GoodsClaimRoute
  /-- Issued and heard at the centre where it was made. -/
  | heardWhereMade
  /-- Issued where made, then sent to the centre serving the relevant
  address, which fixes the hearing date (para 5.2). -/
  | issuedThenSent
  deriving DecidableEq, Repr

/-- Paras 4.1(1) and 4.2(1): the route of a goods claim. `centreServesAddress`
says whether the centre where the claim is made serves the relevant address
(the debtor's residence or business, then or at the last payment, under
para 4.1; the defendant's, or where the goods are, under para 4.2). -/
def goodsClaimRoute (centreServesAddress : Bool) : GoodsClaimRoute :=
  if centreServesAddress then .heardWhereMade else .issuedThenSent

/-- Para 4.3: a time order claim under s 129(1)(b) or (ba) must be made at the
hearing centre where the debtor or hirer resides or carries on business. -/
def timeOrderCentreCorrect (centreServesDebtorAddress : Bool) : Bool := centreServesDebtorAddress

/-- [QA pd49c-para4-3-note] The note after para 4.3 cites r 45.16(2)(b) for
fixed costs "where such a claim is made". r 45.16(2)(b) is the case of a
fixed-date claim in which judgment is given for delivery of goods
(`Part45.Commencement.Case.goodsFixedDate`). The note fits a goods claim under paras 4.1
and 4.2, and has no application to a time order claim under para 4.3, in
which the claimant is the debtor and no goods are delivered. -/
def fixedCostsNoteApplies (c : Part45.Commencement.Case) : Bool :=
  match c with
  | .goodsFixedDate _ => true
  | _ => false

/-- A goods claim worth £500 is within Section II of Part 45. -/
example : (Part45.Commencement.Case.goodsFixedDate 50000).inSectionII = true := by decide
example : fixedCostsNoteApplies (.goodsFixedDate 50000) = true := rfl

/-! ## Para 5: the procedure -/

/-- Para 5.1: in a claim to which para 3 applies the court fixes a hearing
date when the claim form is issued. Para 5.2 says which hearing centre fixes
it for a goods claim made at another centre (`goodsClaimRoute`). -/
def hearingDateFixedOnIssue (c : Claim) : Bool := mustUseProcedure c

/-- Para 5.3: the particulars of claim are served with the claim form. -/
def particularsServedWithClaimForm : Bool := true

/-- Para 5.5: a defence filed on day `filed` is within 14 days of service of
the particulars of claim on `served`.

Modelling choice: "within 14 days of service" is read as within 14 days
after service. -/
abbrev defenceInTime (cal : Calendar) (served filed : Date) : Prop :=
  withinDaysAfter cal 14 served filed

theorem defenceInTime_iff (cal : Calendar) (served filed : Date) :
    defenceInTime cal served filed ↔ served.num ≤ filed.num ∧ filed.num ≤ served.num + 14 :=
  withinDaysAfter_long cal (by decide) served filed

/-- Para 5.4: the defendant need not file an acknowledgment of service or a
defence. Para 5.5: where a defence is filed late and the defendant later
relies on it, the court may take the failure into account on costs; lateness
does not bar the defence. The function reports only whether the defence is
out of time. Whether the defendant later relies on it is not an input. -/
def lateDefenceIsCostsFactor (cal : Calendar) (served filed : Date) : Bool :=
  !decide (defenceInTime cal served filed)

/-- Para 5.6: Part 12 does not apply, so no default judgment is available
under the procedure. -/
def defaultJudgmentAvailable (usingProcedure : Bool) : Bool := !usingProcedure

/-- Para 5.7: notice of the hearing date given on `notified` is at least 28 days
before the hearing on `hearing`. -/
abbrev noticeInTime (cal : Calendar) (hearing notified : Date) : Prop :=
  atLeastDaysBefore cal 28 hearing notified

theorem noticeInTime_iff (cal : Calendar) (hearing notified : Date) :
    noticeInTime cal hearing notified ↔ notified.num + 29 ≤ hearing.num :=
  atLeastDaysBefore_long cal (by decide) hearing notified

/-- Para 5.8: where the claimant serves the claim form, notice of the hearing
date is served with it unless the claim form states the date. -/
def separateNoticeNeeded (claimantServes dateInClaimForm : Bool) : Bool :=
  claimantServes && !dateInClaimForm

/-! ## Para 6: powers at the hearing -/

/-- Para 6: what the court does on the hearing date. -/
inductive HearingOutcome
  /-- 6.1: the claim is disposed of. -/
  | disposed
  /-- 6.2(1): a defence is filed; the court allocates or gives directions to
  enable allocation. -/
  | allocateOrDirections
  /-- 6.2(2): no defence; any order or direction. -/
  | anyOrder
  deriving DecidableEq, Repr

def hearingOutcome (disposedOf defenceFiled : Bool) : HearingOutcome :=
  if disposedOf then .disposed
  else if defenceFiled then .allocateOrDirections else .anyOrder

/-- Para 6.3: the provisions of r 26.7 the paragraph applies to allocation,
as printed.

[QA pd49c-para6-3] Para 6.3 applies r 26.7(3) and (4). r 26.7(3) concerns
claims referred to the Mediation Service under r 26.6. Before 1 October 2023
the paragraph applied former r 26.5(3) to (5). Former r 26.5(3) provided for
further information and r 26.5(4) for an allocation hearing; r 26.5(5) was
omitted from 1 April 2013. In the substituted Part 26 those provisions are
r 26.7(4) and (5). -/
def allocationRulesApplied : List String := ["26.7(3)", "26.7(4)", "26.9", "26.10", "26.11",
  "26.12", "26.13", "26.14", "26.15", "26.16", "26.17", "26.18"]

/-- The provision on allocation hearings, r 26.7(5), is not among them. -/
example : "26.7(5)" ∉ allocationRulesApplied := by decide

/-! ## Para 7: particulars of claim -/

/-- Para 7.2: the particulars in a claim for delivery of goods under a
regulated hire purchase or conditional sale agreement not let to a
company or other corporation, in this order. -/
structure GoodsParticulars where
  /-- 7.1: the claim is stated to be a Consumer Credit Act claim. -/
  statesCCAClaim : Bool
  /-- (a) date of the agreement. -/
  date : Bool
  /-- (b) parties. -/
  parties : Bool
  /-- (c) number or other identification. -/
  identification : Bool
  /-- Whether the claimant was an original party. -/
  claimantOriginalParty : Bool
  /-- (d) how the creditor's rights passed to the claimant. -/
  howRightsPassed : Bool
  /-- (e) place of signing by the defendant, if known. -/
  placeSigned : Bool
  /-- (f) goods claimed. -/
  goods : Bool
  /-- (g) total price. -/
  totalPrice : Bool
  /-- (h) paid-up sum. -/
  paidUp : Bool
  /-- (i) unpaid balance. -/
  unpaidBalance : Bool
  /-- (j) whether a default notice or s 76(1) or 88(1) notice was served, and
  when and how. [QA pd49c-para7-2-j] Section 88(1) sets out what a default
  notice must contain; the non-default notice of termination is under
  s 98(1). -/
  noticeDetails : Bool
  /-- (k) date the right to demand delivery accrued. -/
  rightAccrued : Bool
  /-- (l) any amount claimed as an alternative to delivery. -/
  alternativeAmount : Bool
  /-- (m) any amount claimed in addition, with grounds. -/
  additionalAmount : Bool
  deriving DecidableEq, Repr

def GoodsParticulars.complete (g : GoodsParticulars) : Bool :=
  g.statesCCAClaim && g.date && g.parties && g.identification
    && (g.claimantOriginalParty || g.howRightsPassed) && g.placeSigned && g.goods
    && g.totalPrice && g.paidUp && g.unpaidBalance && g.noticeDetails && g.rightAccrued
    && g.alternativeAmount && g.additionalAmount

/-- Para 7.2(2): the list applies only where the goods are let to a person
other than a company or other corporation. -/
def goodsParticularsRequired (regulatedHPOrCS letToCorporation : Bool) : Bool :=
  regulatedHPOrCS && !letToCorporation

/-- Para 7.3: the particulars in a debtor's or hirer's claim for a time
order under s 129(1)(b) or (ba), in this order. -/
structure TimeOrderParticulars where
  statesCCAClaim : Bool
  /-- (1)–(3) date, parties and identification of the agreement. -/
  agreement : Bool
  /-- (4) details of sureties. -/
  sureties : Bool
  /-- Whether the defendant was an original party. -/
  defendantOriginalParty : Bool
  /-- (5) the original party's name. -/
  originalParty : Bool
  /-- (6) names and addresses of persons to be served. -/
  personsToServe : Bool
  /-- (7) where the claimant signed. -/
  placeSigned : Bool
  /-- (8) the notice giving rise to the claim. -/
  notice : Bool
  /-- (9) the admitted unpaid balance, arrears and payment terms. -/
  balance : Bool
  /-- (10) proposals for payment, with means. -/
  proposals : Bool
  /-- Whether the claim relates to a non-payment breach. -/
  otherBreach : Bool
  /-- (11) proposals for remedying it. -/
  remedyProposals : Bool
  /-- The claim is under s 129(1)(ba). -/
  underBA : Bool
  /-- Para 7.4: a copy of the s 129A(1)(a) notice is attached. -/
  s129ANoticeAttached : Bool
  deriving DecidableEq, Repr

def TimeOrderParticulars.complete (t : TimeOrderParticulars) : Bool :=
  t.statesCCAClaim && t.agreement && t.sureties && (t.defendantOriginalParty || t.originalParty)
    && t.personsToServe && t.placeSigned && t.notice && t.balance && t.proposals
    && (!t.otherBreach || t.remedyProposals) && (!t.underBA || t.s129ANoticeAttached)

/-- Para 7.5: the provisions requiring a court order for enforcement, for
which the particulars must state the circumstances. -/
def needsCourtOrderStatement : Provision → Bool
  | .s65_1 | .s105_7 | .s111_2 | .s124 | .s86_2 => true
  | _ => false

/-! ## Para 8: admission of goods claims -/

/-- Paras 8.1–8.2: the defendant's admission, in practice form N9C, offering
terms for suspending a return order under s 135(1)(b). -/
structure Admission where
  filedOn : Date
  /-- The offer of terms. -/
  offersTerms : Bool
  deriving DecidableEq, Repr

/-- Para 8.3: the period for making an admission "specified in rule 14.2(b)".

[QA pd49c-para8-3] Part 14 as substituted from 1 October 2023 specifies no
period for making an admission (see `CPR/Part14/Main.lean`), and r 14.2 has
no paragraph (b). The period is therefore `none`: no admission can be shown
to be late under para 8.3, and the costs consequence in its second sentence
cannot arise. -/
def admissionPeriod : Option Nat := none

/-- Para 8.3: the court may treat a late admission as a factor on costs.
With no identifiable period this is never available. -/
def lateAdmissionCostsFactor (cal : Calendar) (served : Date) (a : Admission) : Bool :=
  match admissionPeriod with
  | some n => !decide (withinDaysAfter cal n served a.filedOn)
  | none => false

theorem lateAdmission_never (cal : Calendar) (served : Date) (a : Admission) :
    lateAdmissionCostsFactor cal served a = false := rfl

/-- Paras 8.5–8.7: what follows an admission and offer. -/
inductive AdmissionOutcome
  /-- 8.5–8.6: the claimant requests judgment (form N228); judgment in the
  terms of the admission and offer, with costs. -/
  | judgmentOnTerms
  /-- 8.7: the claimant does not accept and the defendant does not appear;
  the admission and offer may be evidence for ss 129(2)(a) and 135(2). -/
  | admissionAsEvidence
  /-- Otherwise the claim proceeds to the hearing. -/
  | toHearing
  deriving DecidableEq, Repr

def admissionOutcome (claimantRequestsJudgment defendantAppears : Bool) : AdmissionOutcome :=
  if claimantRequestsJudgment then .judgmentOnTerms
  else if defendantAppears then .toHearing else .admissionAsEvidence

/-! ## Para 9: parties -/

/-- Para 9.1: the court may dispense with s 141(5) if the claim form has not
been served on the debtor or surety and the claimant applies before or at
the hearing. -/
abbrev mayDispenseS141_5 (claimFormServedOnDebtorOrSurety applied : Bool) : Prop :=
  claimFormServedOnDebtorOrSurety = false ∧ applied = true

/-- Para 9.2: s 141(5) does not apply to a former creditor whose rights passed
to the claimant by operation of law or assignment, unless the court orders
otherwise. -/
def formerCreditorMustBeParty (rightsPassedToClaimant courtOrders : Bool) : Bool :=
  !rightsPassedToClaimant || courtOrders

/-- Paras 9.3–9.5: in a s 86(2) claim the personal representatives must be
parties if there is a grant; if not, the claimant applies under Part 23
(without notice, before issue) for directions about parties. -/
inductive DeceasedDebtorStep
  | joinPersonalRepresentatives
  | applyForDirections
  deriving DecidableEq, Repr

def deceasedDebtorStep (grantMade : Bool) : DeceasedDebtorStep :=
  if grantMade then .joinPersonalRepresentatives else .applyForDirections

/-! ## Para 10: notice of an unfair relationship application -/

/-- Para 10.1(3): the limbs of s 140B(2) under which the order is sought in
existing proceedings. -/
inductive S140BRoute
  /-- s 140B(2)(b): proceedings to enforce the agreement or a related
  agreement. -/
  | enforcementProceedings
  /-- s 140B(2)(c): other proceedings in which the amount paid or payable is
  relevant. -/
  | otherProceedings
  deriving DecidableEq, Repr

/-- Para 10.2: notice served on day `notified` is within 14 days of service of
the claim form on `served`.

Modelling choice: "within 14 days of service" is read as within 14 days
after service. -/
abbrev unfairRelationshipNoticeInTime (cal : Calendar) (served notified : Date) : Prop :=
  withinDaysAfter cal 14 served notified

/-- Para 10.3: a debtor or surety who serves the notice is treated as having
filed a defence, so on the hearing date para 6.2(1) applies. -/
def treatedAsDefence (noticeServed defenceFiled : Bool) : Bool := noticeServed || defenceFiled

theorem notice_leads_to_allocation (d : Bool) :
    hearingOutcome false (treatedAsDefence true d) = .allocateOrDirections := rfl

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Where the particulars are served on Monday 7 June 2027, a defence is in
time under para 5.5 up to Monday 21 June 2027. -/
example : defenceInTime ew (ymd 2027 6 7) (ymd 2027 6 21) := by decide
example : ¬ defenceInTime ew (ymd 2027 6 7) (ymd 2027 6 22) := by decide
example : (ymd 2027 6 7).weekday = .monday ∧ (ymd 2027 6 21).weekday = .monday := by decide

/-- For a hearing on Wednesday 1 September 2027, notice of the hearing date
must be given by Tuesday 3 August 2027, leaving the 28 clear days 4 to
31 August. -/
example : noticeInTime ew (ymd 2027 9 1) (ymd 2027 8 3) := by decide
example : ¬ noticeInTime ew (ymd 2027 9 1) (ymd 2027 8 4) := by decide
example : (ymd 2027 9 1).weekday = .wednesday ∧ (ymd 2027 8 3).weekday = .tuesday := by decide

/-- Where the claim form is served on Thursday 23 December 2027, the para 10.2
notice is in time up to Thursday 6 January 2028. Christmas Day and the bank
holidays count, because the period is over 5 days. -/
example : unfairRelationshipNoticeInTime ew (ymd 2027 12 23) (ymd 2028 1 6) := by decide
example : ¬ unfairRelationshipNoticeInTime ew (ymd 2027 12 23) (ymd 2028 1 7) := by decide
example : (ymd 2027 12 23).weekday = .thursday ∧ (ymd 2028 1 6).weekday = .thursday := by decide

end PD49C
end CPR
