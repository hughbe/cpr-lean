import CPR.Part40.Main

/-!
# Practice Direction 40A: Accounts, Inquiries etc.

Supplements CPR Part 40.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part40/pd_part40a>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1–1.4   | Directions for accounts and inquiries; numbering            | structural |
| 2         | Verifying the account                                       | formalised |
| 3.1–3.3   | Objections: notice, contents, verification                  | formalised |
| 4         | Just allowances without express direction                   | structural |
| 5         | Hearing of an issue; points of claim and defence            | structural |
| 6.1–6.2   | Delay; Official Solicitor                                   | formalised (when the power exists) |
| 7         | Distribution to known persons                               | formalised (when the power exists) |
| 8         | Guardian's accounts                                         | structural |
| 9         | Who takes the account or makes the inquiry                  | formalised |
| 10        | Advertisements                                              | structural |
| 11.1–11.3 | Examination of claims                                       | formalised |
| 12        | Consideration of claims by the court                        | structural |
| 13        | Notice of decision to an absent claimant                    | formalised |
| 14        | Interest on debts of a deceased person                      | formalised |
| 15        | Interest on legacies from one year after death              | formalised |

Counts: 9 formalised, 0 partial, 6 structural, 0 omitted.

Money is in pence. Interest rates are inputs: the practice direction refers
to the rate a debt carries, the judgment-debt rate at the date of judgment,
and the basic rate on funds in court.

## Source check

The rules and practice directions cited (Part 22, PD 22, Part 23,
r 21.1(2)) say what the practice direction says of them. Points in the
text:

* [QA pd40a-para9] Para 9(2) assigns accounts "if the proceedings are in a
  county court" to a district judge. There has been a single County Court
  since 22 April 2014 (`Venue`, `takenBy`).
* [QA pd40a-this-rule] Paras 11.3 and 14(3) refer to "this rule"; they are
  paragraphs of a practice direction. Para 11.1(1) also ends with a full
  stop in the middle of the list (`ClaimsExamination`, `debtInterestStart`).
* [QA pd40a-contents] In the contents table the "Number" column is blank
  for every heading except "Management of Proceedings", which has
  "Para. 5.".
* [QA pd40a-page-link] Between the heading and "This Practice Direction
  supplements CPR Part 40" the page shows a link whose text is
  "pd_part40e", pointing to the PD 40E page.
-/

namespace CPR
namespace PD40A

open Date

/-! ## Paras 2 and 3: the account and objections -/

/-- Para 2: what the accounting party has done (unless the court orders
otherwise). -/
structure Account where
  /-- (1) the account is verified by affidavit or witness statement, with
  the account exhibited. -/
  verified : Bool
  /-- (2) the account is filed with the court. -/
  filed : Bool
  /-- (2) the other parties were notified of the filing at the same time,
  and of any verifying or supporting evidence. -/
  othersNotified : Bool
  deriving DecidableEq, Repr

def Account.complies (a : Account) : Bool := a.verified && a.filed && a.othersNotified

/-- Para 3.1: the contentions that need a notice of objection. -/
inductive Contention
  /-- (a) more was received than the account shows. -/
  | receivedMore
  /-- (b) the accounting party should be treated as having received more
  (wilful default). -/
  | treatedAsReceivedMore
  /-- (c) an item is wrong in amount. -/
  | itemWrong
  /-- (d) the account is inaccurate in another respect. -/
  | otherInaccuracy
  deriving DecidableEq, Repr

/-- Para 3.2–3.3: a written notice of objection. -/
structure Objection where
  contention : Contention
  /-- The objecting party is able to give the figure or details (para 3.2
  applies "so far as the objecting party is able"). -/
  able : Bool
  /-- (a), (b): the amount contended for. -/
  amountStated : Bool
  /-- (c): the respects in which the account is inaccurate. -/
  respectsSpecified : Bool
  /-- (d): the grounds of the contention. -/
  grounds : Bool
  /-- Para 3.3: the notice contains a statement of truth. -/
  statementOfTruth : Bool
  /-- Para 3.3: otherwise, it is exhibited to an affidavit or witness
  statement. -/
  verifiedByEvidence : Bool
  deriving DecidableEq, Repr

/-- Paras 3.2–3.3: the notice is in proper form. -/
def Objection.proper (o : Objection) : Bool :=
  let detail := match o.contention with
    | .receivedMore | .treatedAsReceivedMore => o.amountStated
    | .itemWrong | .otherInaccuracy => o.respectsSpecified
  (!o.able || (detail && o.grounds)) && (o.statementOfTruth || o.verifiedByEvidence)

/-- Para 3.3: an unverified notice is never in proper form. -/
theorem unverified_improper (o : Objection) (h1 : o.statementOfTruth = false)
    (h2 : o.verifiedByEvidence = false) : o.proper = false := by
  simp [Objection.proper, h1, h2]

/-! ## Paras 6 and 7: delay and distribution -/

/-- Para 6.1–6.2: the orders available where there is undue delay. -/
inductive DelayOrder
  | requireExplanation
  | management
  | stay
  | costs
  /-- Para 6.2: the Official Solicitor takes over the conduct. -/
  | officialSolicitor
  deriving DecidableEq, Repr

/-- Para 6.1: the power arises only where the delay appears undue. -/
abbrev mayOrderOnDelay (undueDelay : Bool) (_ : DelayOrder) : Prop := undueDelay = true

/-- Para 7: shares may be paid to known persons without a reserve for the
costs of finding the others, where there is or is likely to be difficulty
or delay in finding them. -/
abbrev mayDistributeToKnown (someKnown othersHardToFind : Bool) : Prop :=
  someKnown = true ∧ othersHardToFind = true

/-! ## Para 9: who takes the account -/

/-- Where the proceedings are. [QA pd40a-para9] Para 9(2) says "a county
court"; the model has the single County Court. -/
inductive Venue
  | highCourt
  | countyCourt
  deriving DecidableEq, Repr

/-- The judge who takes the account or makes the inquiry. -/
inductive Taker
  | masterOrDistrictJudge
  | districtJudge
  /-- The court ordered otherwise. -/
  | asOrdered
  deriving DecidableEq, Repr

/-- Para 9: unless the court orders otherwise, a Master or district judge in
the High Court, and a district judge in the County Court. -/
def takenBy (v : Venue) (orderedOtherwise : Bool) : Taker :=
  if orderedOtherwise then .asOrdered
  else match v with
    | .highCourt => .masterOrDistrictJudge
    | .countyCourt => .districtJudge

/-! ## Paras 11 to 13: claims against an estate or fund -/

/-- Para 11.1 and 11.3: what a party directed to examine claims must do.

[QA pd40a-this-rule] Para 11.3 refers to "the written evidence required by
this rule". -/
structure ClaimsExamination where
  /-- 11.1(1) the claims were examined. -/
  examined : Bool
  /-- 11.1(2) the party determined which are valid, so far as able. -/
  determined : Bool
  /-- 11.1(3)(a) the written evidence states the findings and reasons. -/
  findingsAndReasons : Bool
  /-- 11.1(3)(b) it lists other debts that are or may be owed (accounts of
  debts only, not inquiries for next of kin under 11.2). -/
  otherDebtsListed : Bool
  /-- Whether this is an account of debts (11.1) rather than an inquiry for
  next of kin or other claimants (11.2). -/
  accountOfDebts : Bool
  deriving DecidableEq, Repr

def ClaimsExamination.complete (c : ClaimsExamination) : Bool :=
  c.examined && c.determined && c.findingsAndReasons && (!c.accountOfDebts || c.otherDebtsListed)

/-- Para 13: the court serves notice of its decision on a claimant who was
not present when the claim was allowed or disallowed. -/
def noticeOfDecision (claimantPresent : Bool) : Bool := !claimantPresent

/-! ## Para 14: interest on debts of a deceased person -/

/-- The rate on a debt, in basis points a year. -/
inductive DebtRate
  /-- (1)(a) the debt carries interest at this rate. -/
  | carries (bp : Nat)
  /-- (1)(b) any other debt: the judgment-debt rate at the date of
  judgment. -/
  | none
  deriving DecidableEq, Repr

/-- Para 14(1): the rate allowed, given the judgment-debt rate at the date of
judgment, or `none` where no interest is allowed (insolvent estate, or the
court orders otherwise). For expenses incurred after the judgment,
para 14(3)(b) puts the date they became payable in place of the date of the
judgment, so `judgmentRate` is then the judgment-debt rate at that date. -/
def debtInterestRate (insolventOrOrdered : Bool) (r : DebtRate) (judgmentRate : Nat) :
    Option Nat :=
  if insolventOrOrdered then none
  else match r with
    | .carries bp => some bp
    | .none => some judgmentRate

/-- Para 14(1)(b), (3)(b): the day from which interest runs on a debt that
carries none of its own. For expenses incurred after the judgment it is
the day they became payable.

[QA pd40a-this-rule] Para 14(3) begins "For the purpose of this rule". -/
def debtInterestStart (judgment : Date) (expensePayable : Option Date) : Date :=
  match expensePayable with
  | some d => if judgment.num < d.num then d else judgment
  | none => judgment

/-- Para 14(2): interest allowed under para 14(1)(b) is paid only out of
what remains after (a) the costs of the proceedings directed to be paid out
of the estate, (b) the established debts, and (c) the interest on those of
the debts that by law carry interest (`contractualInterest`). -/
def fundForJudgmentRateInterest (assets costs debts contractualInterest : Nat) : Nat :=
  assets - costs - debts - contractualInterest

/-- If the estate does not cover the costs, the debts and the interest on the
debts that carry interest, no para 14(1)(b) interest is paid. -/
theorem no_surplus_no_interest (a c d i : Nat) (h : a ≤ c + d + i) :
    fundForJudgmentRateInterest a c d i = 0 := by
  simp only [fundForJudgmentRateInterest]; omega

/-- An insolvent estate pays no interest under para 14. -/
theorem insolvent_no_interest (r : DebtRate) (j : Nat) : debtInterestRate true r j = none := rfl

/-! ## Para 15: interest on legacies -/

/-- Para 15: interest on a legacy begins one year after the testator's death
(subject to the will and any order). -/
def legacyInterestStart (death : Date) : Date := death.addMonths 12

/-! ## Examples -/

abbrev ymd := Date.ofYMD

/-- Where a testator died on 14 March 2025, interest on legacies runs from
14 March 2026. For a death on 29 February 2024 the year ends on
28 February 2025. -/
example : legacyInterestStart (ymd 2025 3 14) = ymd 2026 3 14 := by decide
example : legacyInterestStart (ymd 2024 2 29) = ymd 2025 2 28 := by decide

/-- Funeral expenses payable on 1 June 2026, after a judgment of 10 March
2026, carry interest from 1 June 2026 (para 14(3)(b)). -/
example : debtInterestStart (ymd 2026 3 10) (some (ymd 2026 6 1)) = ymd 2026 6 1 := by decide

/-- An estate of £100,000 with £20,000 costs, £70,000 debts and £4,000 of
interest on the debts that carry interest leaves £6,000 for para 14(1)(b)
interest. -/
example : fundForJudgmentRateInterest 10000000 2000000 7000000 400000 = 600000 := by decide

end PD40A
end CPR
