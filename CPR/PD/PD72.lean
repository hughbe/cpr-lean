import CPR.Part02.Time
import CPR.Part45.Commencement
import CPR.Part72.Main

/-!
# Practice Direction 72: Third Party Debt Orders

Supplements CPR Part 72.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part72/pd_part72>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026),
through `CPR/Part72/Main.lean` and `CPR/Part45/Commencement.lean`.

| Para    | Subject                                                        | Status |
|---------|----------------------------------------------------------------|--------|
| 1.1–1.3 | Application notice: form N349, contents, evidence about banks  | formalised |
| 2       | Amount to retain: judgment balance plus r 45.23 fixed costs    | formalised (linked to r 72.4(3) and Table 7) |
| 3.1–3.2 | Bank accounts caught by an interim order                       | formalised |
| 3A.1–3A.3 | Debts owed by a partnership: service; appearance            | formalised |
| 4       | Transfer on the debtor's application                           | formalised |
| 5.1–5.6 | Hardship payment orders                                        | formalised (linked to r 72.7) |
| 6       | Final orders: £1 left in a building society or credit union account | formalised (linked to r 72.2(1)) |

Counts: 7 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The rules cited (rr 45.23, 72.3, 72.4(2)–(3), 72.6(1)–(3), 72.7(2))
exist on legislation.gov.uk and say what the practice direction attributes
to them, except as follows.

* [QA pd72-para5-4] Para 5.4 says "Rule 72.7(3) requires an application for
  a hardship payment order to be served on the judgment creditor at least 2
  days before the court is to deal with the application". Rule 72.7(3) says
  that a judgment debtor may apply to one court only; the service
  requirement is r 72.7(5)(a) (`para5_4Service`).
* [QA pd72-para4] Para 4(b) reads "the County Court hearing centre serving
  the address, where the judgment debtor resides carries on business"; "or"
  is missing between "resides" and "carries on business" (`TransferTarget`).
* [QA pd72-para3a-1] Para 3A.1 reads "debts due or accruing due to a judgment
  creditor from a partnership". A third party debt order attaches a debt
  "due or accruing due to the judgment debtor from the third party"
  (r 72.2(1)(a)), and paras 3A.2 and 3A.3 treat the partnership as the third
  party, so "judgment debtor" is meant (`PartnershipServee`).
* [QA pd72-page-link] Above the line "This Practice Direction supplements
  Part 72" the page prints a link whose only text is
  "pd_part72?a=17734#id4541707". It is not part of the practice direction.

Para 5.4's "at least 2 days" is the r 72.7(5)(a) period, which is 5 days or
less, so Saturdays, Sundays, bank holidays, Christmas Day and Good Friday do
not count (r 2.8(4)). Money is in pence.
-/

namespace CPR
namespace PD72

open Date Part02 Calendar

/-! ## Para 1: the application notice -/

/-- Para 1.1: the application notice is in practice form N349. -/
def form : String := "N349"

/-- Para 1.2: the information in the application notice. -/
structure Notice where
  /-- (1) name and address of the judgment debtor. -/
  debtorNameAddress : Bool
  /-- (2) details of the judgment or order. -/
  judgmentDetails : Bool
  /-- (3) the amount remaining due. -/
  amountDue : Bool
  /-- Whether the judgment debt is payable by instalments. -/
  instalments : Bool
  /-- (4) instalments fallen due and unpaid. -/
  arrears : Bool
  /-- (5) name and address of the third party. -/
  thirdPartyNameAddress : Bool
  /-- Whether the third party is a bank or building society. -/
  bank : Bool
  /-- (6) branch address and account number, or a statement that the creditor
  does not know them. -/
  branchAndAccountOrUnknown : Bool
  /-- (7)(a)–(b) confirmation that the third party is within the jurisdiction
  and owes or holds money for the debtor. -/
  confirmation : Bool
  /-- Whether anyone else is known or believed to claim the money. -/
  otherClaimant : Bool
  /-- (8) that person's name, address if known, and the claim. -/
  otherClaimantDetails : Bool
  /-- (9) details of any other third party debt applications for the same
  judgment debt (true where there are none). -/
  otherApplications : Bool
  /-- (10) the sources or grounds of the creditor's knowledge or belief of
  items (7) to (9). -/
  sources : Bool
  deriving DecidableEq, Repr

def Notice.complete (n : Notice) : Bool :=
  n.debtorNameAddress && n.judgmentDetails && n.amountDue && (!n.instalments || n.arrears)
    && n.thirdPartyNameAddress && (!n.bank || n.branchAndAccountOrUnknown) && n.confirmation
    && (!n.otherClaimant || n.otherClaimantDetails) && n.otherApplications && n.sources

/-- r 72.3(2)(a): the notice is in the form and has the information of PD 72. -/
def ruleNotice (n : Notice) (formUsed : String) (statementOfTruth : Bool) : Part72.ApplicationNotice :=
  ⟨n.complete && formUsed == form, statementOfTruth⟩

/-- Para 1.3: an interim order against a bank or building society is made
only if the notice contains evidence substantiating the belief that the
debtor has an account with it; speculative applications are not granted. -/
abbrev bankInterimOrderAvailable (n : Notice) (substantiatingEvidence : Bool) : Prop :=
  n.complete = true ∧ (n.bank = true → substantiatingEvidence = true)

/-! ## Para 2: the amount to be retained -/

/-- Para 2 with r 72.4(3)(b): the creditor's fixed costs included in the
interim order are those allowed under r 45.23 (Table 7) if the whole balance
of the judgment debt were recovered. -/
def fixedCosts (balance : Nat) : Nat := Part45.Commencement.table7ThirdPartyDebt balance

/-- r 72.4(3) with para 2: the interim order for a given balance. -/
def interimOrder (madeOn hearing : Date) (balance : Nat) : Part72.InterimOrder :=
  ⟨madeOn, hearing, balance, fixedCosts balance, none, none⟩

/-- The amount retained never exceeds the balance plus £98.50. -/
theorem retain_le (m h : Date) (b : Nat) :
    (interimOrder m h b).amountToRetain ≤ b + Part45.Commencement.pence 98 50 := by
  simp only [interimOrder, Part72.InterimOrder.amountToRetain, fixedCosts]
  have := Part45.Commencement.table7ThirdPartyDebt_le b
  omega

/-- A balance of £100: the costs are half of £100, so £150 is retained. A
balance of £1,000: £1,098.50 is retained. -/
example (m h : Date) : (interimOrder m h 10000).amountToRetain = 15000 := rfl
example (m h : Date) : (interimOrder m h 100000).amountToRetain = 109850 := by
  simp [interimOrder, Part72.InterimOrder.amountToRetain, fixedCosts,
    Part45.Commencement.table7ThirdPartyDebt, Part45.Commencement.pounds,
    Part45.Commencement.pence]

/-! ## Paras 3.1–3.2: accounts caught -/

/-- Paras 3.1–3.2: whether the bank must retain money in, and search for and
disclose, an account held in the names `holders`, where `debtors` are the
judgment debtors (persons and firms by number).

Para 3.1(1) catches accounts held solely by the debtor or, where there are
joint debtors, held jointly by them or solely by any of them. Under para
3.2(1) an account in the joint names of a debtor and someone else is not
caught, and under para 3.2(2), where the order is against a firm, accounts
in the names of individual members are not caught. The order may state
otherwise. -/
def accountCaught (debtors holders : List Nat) (orderStatesOtherwise : Bool) : Bool :=
  orderStatesOtherwise || (!holders.isEmpty && holders.all (· ∈ debtors))

/-- Para 3.2(1): a joint account of the debtor and a stranger is not caught
unless the order says so. -/
theorem joint_with_stranger_not_caught (d s : Nat) (h : s ≠ d) :
    accountCaught [d] [d, s] false = false := by
  simp [accountCaught, h]

/-- Para 3.1(1): with joint debtors, an account in the sole name of one of
them is caught. -/
example : accountCaught [1, 2] [2] false = true := by decide
/-- Para 3.2(2): an order against firm 10 does not catch the account of its
member 11. -/
example : accountCaught [10] [11] false = false := by decide

/-! ## Para 3A: debts owed by a partnership -/

/-- Para 3A.2: who may be served with an interim order relating to debts owed
by a partnership (r 72.4(2)).

[QA pd72-para3a-1] Para 3A.1 describes these debts as due "to a judgment
creditor from a partnership"; they are debts due to the judgment debtor from
a partnership, which is the third party. -/
inductive PartnershipServee
  /-- (1) a member of the partnership within the jurisdiction. -/
  | memberWithin
  /-- (2) a person authorised by a partner. -/
  | authorisedPerson
  /-- (3) a person having the control or management of the business. -/
  | manager
  /-- A member outside the jurisdiction, or anyone else. -/
  | other
  deriving DecidableEq, Repr

def PartnershipServee.valid : PartnershipServee → Bool
  | .other => false
  | _ => true

/-- Para 3A.3: where an order requires the partnership to appear, it is
enough for one partner to appear. -/
def partnershipAppears (partnersAppearing : Nat) : Bool := decide (1 ≤ partnersAppearing)

/-! ## Para 4: transfer -/

/-- Para 4: where the court may transfer an application that the debtor
wishes to oppose.

[QA pd72-para4] Para 4(b) reads "where the judgment debtor resides carries on
business", without "or"; it is read as "resides or carries on business".

Modelling choice: the page prints the words "where the judgment debtor
resides carries on business, or to another court" as the end of item (b).
They are read as applying to items (a) and (b) alike, because "to another
court" continues the opening words "transfer it to" and item (a) otherwise
does not say which district is meant. -/
inductive TransferTarget
  /-- (a) in the High Court, the court for the district where the debtor
  resides or carries on business. -/
  | highCourtDistrict
  /-- (b) in the County Court, the hearing centre serving the address where the
  debtor resides or carries on business. -/
  | debtorLocalCentre
  /-- Another court. -/
  | otherCourt
  deriving DecidableEq, Repr

def transferTargets : Part72.Proceedings → List TransferTarget
  | .highCourt => [.highCourtDistrict, .otherCourt]
  | .countyCourt => [.debtorLocalCentre, .otherCourt]

/-- Para 4: the transfer power arises only on an application by the debtor
who wishes to oppose. -/
abbrev mayTransfer (debtorApplies opposes : Bool) : Prop := debtorApplies = true ∧ opposes = true

/-! ## Para 5: hardship payment orders -/

/-- Paras 5.1–5.3: how a hardship application made at `venue` is handled. -/
structure HardshipHandling where
  /-- 5.1: treated as made in the interim order proceedings, under the same
  claim number. -/
  sameProceedings : Bool
  /-- 5.2: dealt with by the court to which it is made. -/
  dealtWithWhereMade : Bool
  /-- 5.3(1): the third party debt application is not transferred. -/
  mainApplicationTransferred : Bool
  /-- 5.3(2): copies of the application notice and interim order are sent to
  the hardship court where it differs. -/
  copiesSent : Bool
  deriving DecidableEq, Repr

def hardshipHandling (differentCourt : Bool) : HardshipHandling :=
  ⟨true, true, false, differentCourt⟩

/-- A hardship application in a permitted venue (r 72.7(2)) is dealt with
there, and the main application stays where it is. -/
theorem hardship_stays (v : Part72.Venue) (p : Part72.Proceedings) (b : Bool)
    (_ : v.validFor p = true) :
    (hardshipHandling b).dealtWithWhereMade = true ∧
      (hardshipHandling b).mainApplicationTransferred = false := ⟨rfl, rfl⟩

/-- Para 5.4: the service requirement for a hardship application, which the
paragraph attributes to r 72.7(3).

[QA pd72-para5-4] The requirement is in r 72.7(5)(a); r 72.7(3) limits the
debtor to one court. This definition is `Part72.hardshipNoticeInTime`. -/
abbrev para5_4Service (cal : Calendar) (courtOrdered : Bool) (hearing : Date)
    (served : Option Date) : Prop :=
  Part72.hardshipNoticeInTime cal courtOrdered hearing served

/-- Para 5.4: in exceptional urgency the debtor may apply without notice to
the creditor, and a judge decides whether to deal with it without service or
direct service. Para 5.5: if dealt with without service, the judge will
normally, where possible, have the creditor informed and allow representations
by telephone or other means. -/
inductive UrgentCourse
  | dealtWithWithoutService
  | serviceDirected
  deriving DecidableEq, Repr

abbrev mayApplyWithoutNotice (exceptionalUrgency : Bool) : Prop := exceptionalUrgency = true

/-- Para 5.6: the documentary evidence that should support the application
(r 72.7(4)(a) requires detailed evidence). -/
structure HardshipEvidence where
  bankStatements : Bool
  wageSlips : Bool
  mortgageStatements : Bool
  /-- Other documents proving the financial position and need. -/
  otherDocuments : Bool
  deriving DecidableEq, Repr

def HardshipEvidence.documentary (e : HardshipEvidence) : Bool :=
  e.bankStatements || e.wageSlips || e.mortgageStatements || e.otherDocuments

/-! ## Para 6: £1 minimum in a building society or credit union account -/

/-- Para 6: £1 in pence. -/
def minimumBalance : Nat := 100

/-- Para 6 with r 72.2(1): the most a final order may require a building
society or credit union to pay out of an account with `balance` in it. -/
def finalOrderMax (balance judgmentDebt costs : Nat) (societyOrCreditUnion : Bool) : Nat :=
  if societyOrCreditUnion then min (balance - minimumBalance) (judgmentDebt + costs)
  else Part72.finalOrderMax balance judgmentDebt costs

/-- A building society or credit union account with at least £1 in it is never
reduced below £1. -/
theorem leaves_one_pound (b j c : Nat) (hb : minimumBalance ≤ b) :
    minimumBalance ≤ b - finalOrderMax b j c true := by
  simp only [finalOrderMax, ite_true]
  have := Nat.min_le_left (b - minimumBalance) (j + c)
  omega

/-- Para 6 only lowers the r 72.2(1) maximum. -/
theorem para6_le_rule (b j c : Nat) (s : Bool) :
    finalOrderMax b j c s ≤ Part72.finalOrderMax b j c := by
  cases s
  · simp [finalOrderMax]
  · simp only [finalOrderMax, ite_true, Part72.finalOrderMax]
    have := Nat.sub_le b minimumBalance
    simp only [Nat.le_min, Nat.min_le_right, and_true]
    exact Nat.le_trans (Nat.min_le_left _ _) this

/-- An account with £250 against a debt of £400 and costs of £98.50: a bank
pays £250, a building society £249. -/
example : finalOrderMax 25000 40000 9850 false = 25000 ∧
    finalOrderMax 25000 40000 9850 true = 24900 := by decide

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 5.4 (r 72.7(5)(a)): for a hardship hearing on Tuesday 29 December
2026, Christmas Day, the weekend and Monday 28 December (the Boxing Day bank
holiday) do not count, so the 2 clear days are Wednesday 23 and Thursday
24 December, and the notice must be served on the creditor by Tuesday
22 December 2026. -/
example : para5_4Service ew false (ymd 2026 12 29) (some (ymd 2026 12 22)) := by decide
example : ¬ para5_4Service ew false (ymd 2026 12 29) (some (ymd 2026 12 23)) := by decide
/-- The court may order otherwise (para 5.4, first sentence). -/
example : para5_4Service ew true (ymd 2026 12 29) none := by decide
example : (ymd 2026 12 29).weekday = .tuesday ∧ (ymd 2026 12 22).weekday = .tuesday := by decide

end PD72
end CPR
