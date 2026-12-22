import CPR.Part02.Time
import CPR.Part23.Main
import CPR.Part70.Main

/-!
# CPR Part 72: Third Party Debt Orders

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/72> (up to date to
14 December 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part72>
(page "Updated: Monday, 14 August 2023"). The legislation.gov.uk text is modelled. Differences:

* r 72.7(2)(b) [QA r72-7-2-b]: justice.gov.uk reads "in County Court hearing
  centre proceedings, to any County Court hearing centre"; legislation.gov.uk
  reads "in [County Court] proceedings, to any [County Court hearing
  centre]". S.I. 2014/407, r 32(b), substituted "County Court hearing centre"
  for "county court" without saying which of the two occurrences;
  legislation.gov.uk applies it to the second and the general substitution
  in r 4(a)(ii) to the first. Nothing in the model turns on it (`Venue`).
* The other differences are in contents-table and "To the top" formatting
  only [QA b3-part72].

r 72.2(3) refers to s 40 Senior Courts Act 1981 and s 108 County Courts Act
1984; the conditions they list (s 40(3), s 108(3), as printed on
legislation.gov.uk) are modelled because r 72.2(3) cannot be read without
them. Neither the current text nor Part 72 as made (S.I. 2001/2792, Sch 3)
contains any "minimum balance" rule for building society accounts. The only
special treatment of deposit and share accounts is the list of withdrawal
conditions to be disregarded.

## Points in the official text

* r 72.2(2) [QA r72-2-2]: "an order under paragraph 1" lacks the brackets of
  "paragraph (1)" (`mayMakeFinalOrder`).
* r 72.2(3) and note [QA r72-2-3]: both sites print "section 40 of the
  Supreme Court Act 1981" and, in the note, "Section 40(3) of the Supreme
  Court Act 1981", as in S.I. 2001/2792, Sch 3, as made. The Constitutional
  Reform Act 2005, Sch 11 para 1(2), substitutes "Senior Courts Act 1981" for
  those words "wherever they occur in any enactment", and s 140(1)(c) makes
  "enactment" include subordinate legislation; so the law already reads
  "Senior Courts Act 1981", and legislation.gov.uk has not applied the change
  (`AccountCondition.disregarded`). Rule 70.2A(4)(a) uses "Senior Courts Act
  1981".
* r 72.3(1)(b)(ii) [QA r72-3-1-b-ii]: "section 2 of Practice Direction 70",
  meaning Section II of Practice Direction 70A (`IssueCourt.perPD70Section2`).
* r 72.6(2) [QA r72-6-2-creditor]: the bank or building society must
  disclose "to the court and the creditor"; paragraphs (3) and (4) of the
  same rule, and the rest of the Part, say "the judgment creditor", the term
  r 70.1(2)(a) defines for Parts 70 to 73 (`AccountDisclosure`).
* r 72.9 heading [QA part72-contents-r72-9]: the body heading reads "Effect
  of final third party order"; the contents entry reads "Effect of final
  third party debt order", the Part's own term (r 72.2(1)) (`Discharge`).

| Rule | Subject | Status |
|---|---|---|
| r 72.1 | Scope; "bank or building society" | formalised |
| r 72.2 | Final third party debt order; interim order first; withdrawal conditions disregarded | formalised |
| r 72.3 | Application: without notice; issuing court; PD 72 form; statement of truth | formalised (PD form: structural) |
| r 72.4 | Interim order: paper decision; amount to retain; binding on service; hearing ≥ 28 days after | formalised |
| r 72.5 | Service on third party (21 days) and on debtor (7 days after / 7 days before); certificate of service | formalised |
| r 72.6 | Bank search and disclosure within 7 days; other third parties' notice | formalised |
| r 72.7 | Hardship payment orders | formalised |
| r 72.8 | Objections, evidence 3 days before the hearing, powers at the hearing | formalised |
| r 72.9 | Effect of final order; discharge of the third party | formalised |
| r 72.10 | Money in court | formalised |
| r 72.11 | Costs retained first, in priority to the judgment debt | formalised |

Counts: 11 formalised, 0 partial, 0 structural, 0 omitted.

Money is in pence. Time limits use `CPR.Part02.Time`: the 28-, 21- and
7-day periods (rr 72.4(5), 72.5(1), 72.6) are over 5 days, so every day
counts; the 2- and 3-day periods (rr 72.5(2)(a), 72.7(5)(a), 72.8(4)) are
5 days or less, so weekends, bank holidays, Christmas Day and Good Friday
do not count (r 2.8(4)).

r 72.9(3) is set against r 70.6 (effect of setting aside the judgment,
`Part70.EnforcementStep.hasEffectOn`) in `setAside_order_lapses_discharge_stands`.
-/

namespace CPR
namespace Part72

open Date Part02

/-! ## r 72.1: scope and interpretation -/

/-- A third party alleged to owe money to the judgment debtor. -/
structure ThirdParty where
  /-- Within the jurisdiction (r 72.1(1)). -/
  withinJurisdiction : Bool
  /-- Carries on a business in the course of which it lawfully accepts
  deposits in the United Kingdom (r 72.1(2)). -/
  lawfullyAcceptsDepositsInUK : Bool
  deriving DecidableEq, Repr

/-- **r 72.1(2)**: "bank or building society" includes any person carrying on
a business in the course of which they lawfully accept deposits in the UK. -/
def ThirdParty.isBank (t : ThirdParty) : Bool := t.lawfullyAcceptsDepositsInUK

/-- **r 72.1(1)**: the Part concerns money owed by a third party within the
jurisdiction. -/
def ThirdParty.inScope (t : ThirdParty) : Bool := t.withinJurisdiction

/-! ## r 72.2: the final order and the interim order first -/

/-- **r 72.2(1)**: the most a final order may require the third party to pay
is the debt due or accruing due to the judgment debtor, or so much of it as is
sufficient to satisfy the judgment debt and the costs of the application. -/
def finalOrderMax (debtOwedByThirdParty judgmentDebt costsOfApplication : Nat) : Nat :=
  min debtOwedByThirdParty (judgmentDebt + costsOfApplication)

/-- A final order never exceeds what the third party owes. -/
theorem finalOrder_le_debt (t j c : Nat) : finalOrderMax t j c ≤ t := Nat.min_le_left _ _

/-- A final order never exceeds the judgment debt plus the costs. -/
theorem finalOrder_le_needed (t j c : Nat) : finalOrderMax t j c ≤ j + c := Nat.min_le_right _ _

/-- If the third party owes enough, the creditor is paid in full. -/
theorem finalOrder_full (t j c : Nat) (h : j + c ≤ t) : finalOrderMax t j c = j + c :=
  Nat.min_eq_right h

/-- **r 72.2(2)**: the court will not make a final order without first making
an interim order under r 72.4(2). legislation.gov.uk prints "an order under
paragraph 1", without the brackets of "paragraph (1)" [QA r72-2-2]. -/
abbrev mayMakeFinalOrder (interimOrderMade : Bool) : Prop := interimOrderMade = true

/-- Conditions that may apply to withdrawals from an account. -/
inductive AccountCondition
  /-- A receipt for money deposited must be produced before withdrawal
  (r 72.2(3)). -/
  | receiptProduction
  /-- Notice is required before withdrawal (s 40(3)(a) SCA 1981; s 108(3)(a)
  CCA 1984). -/
  | noticeOfWithdrawal
  /-- A personal application must be made before withdrawal (s 40(3)(b);
  s 108(3)(b)). -/
  | personalApplication
  /-- A deposit book or share-account book must be produced (s 40(3)(c);
  s 108(3)(c)). -/
  | depositBookProduction
  /-- Any other prescribed condition (s 40(3)(d); s 108(3)(d)). -/
  | otherPrescribed
  /-- Any condition not in the lists. -/
  | unlisted
  deriving DecidableEq, Repr

/-- **r 72.2(3)** with s 40(3) Senior Courts Act 1981 / s 108(3) CCA 1984: the
conditions disregarded in deciding whether money in an account to which those
sections relate may be the subject of a third party debt order. The rule and
its note cite s 40 under the Act's former name, "Supreme Court Act 1981"; the
law reads "Senior Courts Act 1981" (Constitutional Reform Act 2005, Sch 11
para 1(2)), which legislation.gov.uk has not applied [QA r72-2-3]. -/
def AccountCondition.disregarded : AccountCondition → Bool
  | .unlisted => false
  | _ => true

/-- An account held by the judgment debtor. -/
structure Account where
  /-- A deposit account or withdrawable share account with a deposit-taker,
  i.e. an account to which s 40 SCA 1981 / s 108 CCA 1984 relates. -/
  sectionAccount : Bool
  conditions : List AccountCondition
  deriving DecidableEq, Repr

/-- The withdrawal conditions still to be taken into account under r 72.2(3).

Modelling choice: for an account to which s 40 / s 108 does not relate,
no condition is disregarded. The rule and the sections say only which
conditions are disregarded; whether a remaining condition prevents the money
being a debt "due or accruing due" is left to the general law. -/
def Account.relevantConditions (a : Account) : List AccountCondition :=
  if a.sectionAccount then a.conditions.filter (fun c => !c.disregarded) else a.conditions

/-- A building society share account requiring notice, a passbook and a
receipt is treated as free of conditions. -/
theorem listed_conditions_ignored :
    (Account.mk true [.noticeOfWithdrawal, .depositBookProduction, .receiptProduction]).relevantConditions
      = [] := by decide

/-- For a s 40 / s 108 account, only conditions not in the lists are taken into
account. -/
theorem relevantConditions_unlisted (a : Account) (h : a.sectionAccount = true)
    (c : AccountCondition) (hc : c ∈ a.relevantConditions) : c = .unlisted := by
  simp only [Account.relevantConditions, h, ite_true, List.mem_filter] at hc
  cases c <;> simp_all [AccountCondition.disregarded]

/-! ## r 72.3: the application -/

/-- Where the application must be issued (r 72.3(1)(b)). -/
inductive IssueCourt
  /-- The court which made the judgment or order. -/
  | makingCourt
  /-- The court to which the proceedings were transferred (r 72.3(1)(b)(i)). -/
  | transfereeCourt
  /-- In accordance with "section 2 of Practice Direction 70": judgments of
  the Civil National Business Centre (r 72.3(1)(b)(ii)). [QA r72-3-1-b-ii]
  The practice direction is now Practice Direction 70A, as in
  r 71.2(2)(b)(ii), and it has Sections I and II, not numbered sections.
  Modelling choice: read as Section II of Practice Direction 70A,
  "ENFORCEMENT PROCEEDINGS IN THE CIVIL NATIONAL BUSINESS CENTRE". -/
  | perPD70Section2
  deriving DecidableEq, Repr

/-- **r 72.3(1)(b)**: transfer takes priority over the CNBC rule. -/
def issueCourt (transferred madeInCNBC : Bool) : IssueCourt :=
  if transferred then .transfereeCourt else if madeInCNBC then .perPD70Section2 else .makingCourt

/-- **r 72.3(2)**: the application notice. -/
structure ApplicationNotice where
  /-- In the form and with the information required by PD 72
  (r 72.3(2)(a)). -/
  pdFormAndInformation : Bool
  /-- Verified by a statement of truth (r 72.3(2)(b)). -/
  statementOfTruth : Bool
  deriving DecidableEq, Repr

def ApplicationNotice.complies (n : ApplicationNotice) : Bool :=
  n.pdFormAndInformation && n.statementOfTruth

/-- **r 72.3(1)(a)**: the application may be made without notice; **r 72.4(1)**:
it is initially dealt with by a judge without a hearing. -/
def mayBeWithoutNotice : Bool := true
def initiallyOnPaper : Bool := true

/-! ## r 72.4: the interim order -/

/-- An interim third party debt order and its service. Amounts in pence. -/
structure InterimOrder where
  madeOn : Date
  /-- The hearing fixed to consider a final order (r 72.4(2)(a)). -/
  hearing : Date
  /-- The amount remaining due under the judgment (r 72.4(3)(a)). -/
  remainingDue : Nat
  /-- The creditor's fixed costs of the application as specified in PD 72
  (r 72.4(3)(b)). PD 72 para 2 specifies the amount that r 45.23 would allow
  if the whole balance of the judgment debt were recovered. -/
  fixedCosts : Nat
  /-- When copies were served on the third party, if they have been. -/
  servedOnThirdParty : Option Date
  /-- When copies were served on the judgment debtor, if they have been. -/
  servedOnDebtor : Option Date
  deriving DecidableEq, Repr

/-- **r 72.4(3)**: the amount the third party must retain. -/
def InterimOrder.amountToRetain (o : InterimOrder) : Nat := o.remainingDue + o.fixedCosts

/-- **r 72.4(5)**: the hearing must be "not less than 28 days after" the order
is made. -/
abbrev InterimOrder.hearingDateValid (cal : Calendar) (o : InterimOrder) : Prop :=
  atLeastDaysAfter cal 28 o.madeOn o.hearing

theorem hearingDateValid_iff (cal : Calendar) (o : InterimOrder) :
    o.hearingDateValid cal ↔ o.madeOn.num + 29 ≤ o.hearing.num :=
  atLeastDaysAfter_long cal (by decide) _ _

/-- **r 72.4(2)(b), (4)**: the order binds the third party on day `d` if it
has been served on them on or before `d` and the hearing has not yet passed.

Modelling choice: "until that hearing" is read as including the hearing day
itself; what happens after the hearing depends on the order made under
r 72.8(6) (a final order, or discharge). -/
def InterimOrder.bindingOn (o : InterimOrder) (d : Date) : Bool :=
  match o.servedOnThirdParty with
  | none => false
  | some s => decide (s.num ≤ d.num) && decide (d.num ≤ o.hearing.num)

/-- **r 72.4(2)(b)**: whether a payment by the third party on day `d`, out of a
debt of `balance`, is permitted. While the order binds, the third party must
not make any payment which reduces what it owes below the amount specified,
except a payment allowed by a hardship payment order (r 72.7(6)), modelled by
`hardshipAllowance`. -/
def InterimOrder.paymentPermitted (o : InterimOrder) (hardshipAllowance : Nat) (d : Date)
    (balance payment : Nat) : Bool :=
  !o.bindingOn d || payment == 0 || decide (o.amountToRetain + payment ≤ balance)
    || decide (payment ≤ hardshipAllowance)

/-- **r 72.4(4)**: an interim order does not bind a third party who has not
been served, so any payment is permitted. -/
theorem not_binding_before_service (o : InterimOrder) (h : o.servedOnThirdParty = none)
    (ha : Nat) (d : Date) (b p : Nat) : o.paymentPermitted ha d b p = true := by
  simp [InterimOrder.paymentPermitted, InterimOrder.bindingOn, h]

/-- **r 72.4(4)**: the order binds only from service, so on any day before it
is served the third party may make any payment. -/
theorem binds_only_from_service (o : InterimOrder) (s d : Date)
    (h : o.servedOnThirdParty = some s) (hd : d.num < s.num) (ha b p : Nat) :
    o.paymentPermitted ha d b p = true := by
  simp only [InterimOrder.paymentPermitted, InterimOrder.bindingOn, h]
  have : decide (s.num ≤ d.num) = false := decide_eq_false (by omega)
  simp [this]

/-- Once served, and until the hearing, a payment which takes the debt below
the amount specified is forbidden unless a hardship order allows it. -/
theorem binding_after_service (o : InterimOrder) (s d : Date)
    (h : o.servedOnThirdParty = some s) (h1 : s.num ≤ d.num) (h2 : d.num ≤ o.hearing.num)
    (b p : Nat) (hp : 0 < p) (hb : b < o.amountToRetain + p) :
    o.paymentPermitted 0 d b p = false := by
  simp only [InterimOrder.paymentPermitted, InterimOrder.bindingOn, h]
  have e1 : decide (s.num ≤ d.num) = true := decide_eq_true h1
  have e2 : decide (d.num ≤ o.hearing.num) = true := decide_eq_true h2
  have e3 : (p == 0) = false := by simp; omega
  have e4 : decide (o.amountToRetain + p ≤ b) = false := decide_eq_false (by omega)
  simp [e1, e2, e3, e4]
  omega

/-- Even while bound, the third party may pay out any excess over the amount
specified. -/
theorem excess_may_be_paid (o : InterimOrder) (d : Date) (b p : Nat)
    (h : o.amountToRetain + p ≤ b) : o.paymentPermitted 0 d b p = true := by
  simp [InterimOrder.paymentPermitted, h]

/-! ## r 72.5: service of the interim order -/

/-- **r 72.5(1)(a)**: on the third party, not less than 21 days before the
hearing. -/
abbrev InterimOrder.thirdPartyServedInTime (cal : Calendar) (o : InterimOrder) : Prop :=
  match o.servedOnThirdParty with
  | none => False
  | some t => atLeastDaysBefore cal 21 o.hearing t

instance (cal : Calendar) (o : InterimOrder) : Decidable (o.thirdPartyServedInTime cal) := by
  unfold InterimOrder.thirdPartyServedInTime; split <;> infer_instance

/-- **r 72.5(1)(b)**: on the judgment debtor not less than 7 days after service
on the third party and not less than 7 days before the hearing. -/
abbrev InterimOrder.debtorServedInTime (cal : Calendar) (o : InterimOrder) : Prop :=
  match o.servedOnThirdParty, o.servedOnDebtor with
  | some t, some d => atLeastDaysAfter cal 7 t d ∧ atLeastDaysBefore cal 7 o.hearing d
  | _, _ => False

instance (cal : Calendar) (o : InterimOrder) : Decidable (o.debtorServedInTime cal) := by
  unfold InterimOrder.debtorServedInTime; split <;> infer_instance

/-- **r 72.5(1)**: both service requirements. -/
abbrev InterimOrder.servedInTime (cal : Calendar) (o : InterimOrder) : Prop :=
  o.thirdPartyServedInTime cal ∧ o.debtorServedInTime cal

/-- r 72.5(1)(b) by calendar arithmetic: the debtor is served at least 8 days
after the third party and at least 8 days before the hearing. -/
theorem debtorServedInTime_iff (cal : Calendar) (o : InterimOrder) (t d : Date)
    (ht : o.servedOnThirdParty = some t) (hd : o.servedOnDebtor = some d) :
    o.debtorServedInTime cal ↔ t.num + 8 ≤ d.num ∧ d.num + 8 ≤ o.hearing.num := by
  simp only [InterimOrder.debtorServedInTime, ht, hd]
  rw [atLeastDaysAfter_long cal (by decide), atLeastDaysBefore_long cal (by decide)]

/-- Under r 72.5(1)(b), by the time the judgment debtor learns of the order
it already binds the third party, so the debtor cannot withdraw the money in
the account first. -/
theorem binding_when_debtor_served (cal : Calendar) (o : InterimOrder) (d : Date)
    (h : o.debtorServedInTime cal) (hd : o.servedOnDebtor = some d) :
    o.bindingOn d = true := by
  cases ht : o.servedOnThirdParty with
  | none => simp [InterimOrder.debtorServedInTime, ht] at h
  | some t =>
    have := (debtorServedInTime_iff cal o t d ht hd).mp h
    simp only [InterimOrder.bindingOn, ht, Bool.and_eq_true, decide_eq_true_eq]
    omega

/-- r 72.5(1) is always achievable when the hearing complies with r 72.4(5).
Serving the third party on the day the order is made and the debtor 8 days
later complies. -/
theorem service_always_possible (cal : Calendar) (o : InterimOrder)
    (hh : o.hearingDateValid cal) (ht : o.servedOnThirdParty = some o.madeOn)
    (hd : o.servedOnDebtor = some (o.madeOn + 8)) : o.servedInTime cal := by
  have hh' := (hearingDateValid_iff cal o).mp hh
  refine ⟨?_, ?_⟩
  · simp only [InterimOrder.thirdPartyServedInTime, ht]
    rw [atLeastDaysBefore_long cal (by decide)]
    omega
  · rw [debtorServedInTime_iff cal o o.madeOn _ ht hd]
    show o.madeOn.num + 8 ≤ o.madeOn.num + 8 ∧ o.madeOn.num + 8 + 8 ≤ o.hearing.num
    omega

/-- The debtor is always served strictly after the third party. -/
theorem debtor_after_thirdParty (cal : Calendar) (o : InterimOrder) (t d : Date)
    (ht : o.servedOnThirdParty = some t) (hd : o.servedOnDebtor = some d)
    (h : o.debtorServedInTime cal) : t.num < d.num := by
  have := (debtorServedInTime_iff cal o t d ht hd).mp h
  omega

/-- How a certificate of service reaches the court (r 72.5(2)). -/
inductive Certificate
  | filedOn (d : Date)
  | producedAtHearing
  | notProvided
  deriving DecidableEq, Repr

/-- **r 72.5(2)**: a creditor who serves the order must file a certificate of
service not less than 2 days before the hearing or produce one at it. -/
abbrev certificateInTime (cal : Calendar) (hearing : Date) (servedByCreditor : Bool) :
    Certificate → Prop
  | .filedOn d => servedByCreditor = false ∨ atLeastDaysBefore cal 2 hearing d
  | .producedAtHearing => True
  | .notProvided => servedByCreditor = false

instance (cal : Calendar) (h : Date) (b : Bool) (c : Certificate) :
    Decidable (certificateInTime cal h b c) := by
  cases c <;> unfold certificateInTime <;> infer_instance

/-! ## r 72.6: obligations of third parties served -/

/-- The facts about one account of the judgment debtor with a bank. Pence. -/
structure AccountFacts where
  inCredit : Bool
  /-- The balance at the date the bank was served. -/
  balanceAtService : Nat
  deriving DecidableEq, Repr

/-- What the bank's disclosure for one account states (r 72.6(2)). The
disclosure is made "to the court and the creditor", meaning the judgment
creditor [QA r72-6-2-creditor]. -/
structure AccountDisclosure where
  /-- The account number (r 72.6(2)(a)). -/
  number : Bool
  /-- Whether it is in credit (r 72.6(2)(b)). -/
  creditStatus : Bool
  /-- Whether the balance is sufficient to cover the amount specified
  (r 72.6(2)(c)(i)). -/
  sufficiency : Bool
  /-- The balance at the date of service (r 72.6(2)(c)(ii)). -/
  balance : Bool
  /-- Whether the bank asserts any right to the money (set-off or otherwise)
  and, if so, the grounds (r 72.6(2)(c)(iii)). -/
  setOffPosition : Bool
  deriving DecidableEq, Repr

/-- **r 72.6(2)**: the disclosure for one account is complete. Items in (c)
are needed only if the account is in credit, and the balance under (c)(ii)
only if it is less than the amount specified. -/
def AccountDisclosure.complete (x : AccountDisclosure) (a : AccountFacts) (specified : Nat) : Bool :=
  x.number && x.creditStatus &&
    (!a.inCredit ||
      (x.sufficiency && x.setOffPosition && (decide (specified ≤ a.balanceAtService) || x.balance)))

/-- For an overdrawn account the number and credit status suffice. -/
theorem overdrawn_minimal (a : AccountFacts) (h : a.inCredit = false) (n : Nat) :
    (AccountDisclosure.mk true true false false false).complete a n = true := by
  simp [AccountDisclosure.complete, h]

/-- The response the third party must give (r 72.6(2)–(4)). -/
inductive Duty
  /-- r 72.6(1)–(2): search and disclose each account. -/
  | discloseAccounts
  /-- r 72.6(3): inform court and creditor that there is no account or that
  it is unable to comply. -/
  | informNoAccountOrUnable
  /-- r 72.6(4): a non-bank must notify in writing that it owes nothing or
  less than the amount specified. -/
  | notifyDispute
  /-- No response is required by r 72.6. -/
  | noneRequired
  deriving DecidableEq, Repr

/-- **r 72.6**: which duty applies. -/
def duty (isBank holdsAccount ableToComply claimsToOweLess : Bool) : Duty :=
  if isBank then
    if holdsAccount && ableToComply then .discloseAccounts else .informNoAccountOrUnable
  else if claimsToOweLess then .notifyDispute else .noneRequired

/-- A bank must always respond to an interim order in some way. -/
theorem bank_always_responds (h a c : Bool) : duty true h a c ≠ .noneRequired := by
  cases h <;> cases a <;> simp [duty]

/-- A non-bank third party that accepts it owes at least the amount specified
need not respond under r 72.6. -/
theorem nonbank_silent_if_accepts (h a : Bool) : duty false h a false = .noneRequired := rfl

/-- **r 72.6(2)–(4)**: every response is due "within 7 days of being served
with the order". Modelling choice: read as "within 7 days after" service
under r 2.8. -/
abbrev responseInTime (cal : Calendar) (servedOn respondedOn : Date) : Prop :=
  withinDaysAfter cal 7 servedOn respondedOn

theorem responseInTime_iff (cal : Calendar) (s r : Date) :
    responseInTime cal s r ↔ s.num ≤ r.num ∧ r.num ≤ s.num + 7 :=
  withinDaysAfter_long cal (by decide) _ _

/-! ## r 72.7: hardship payment orders -/

/-- The court in whose proceedings the order was made (r 72.7(2)). -/
inductive Proceedings
  | highCourt
  | countyCourt
  deriving DecidableEq, Repr

/-- Where a hardship application is made (r 72.7(2)). -/
inductive Venue
  | royalCourtsOfJustice
  | districtRegistry
  | countyCourtHearingCentre
  deriving DecidableEq, Repr

/-- **r 72.7(2)**: in High Court proceedings the application may be made to the
RCJ or any district registry, and in County Court proceedings to any County
Court hearing centre. justice.gov.uk
reads "in County Court hearing centre proceedings" in (b) [QA r72-7-2-b]. -/
def Venue.validFor : Venue → Proceedings → Bool
  | .royalCourtsOfJustice, .highCourt | .districtRegistry, .highCourt => true
  | .countyCourtHearingCentre, .countyCourt => true
  | _, _ => false

/-- A hardship application. -/
structure HardshipApplication where
  /-- The judgment debtor is an individual (r 72.7(1)(a)). -/
  debtorIndividual : Bool
  /-- Prevented from withdrawing money from an account with a bank or building
  society by the interim order (r 72.7(1)(b)). -/
  preventedFromWithdrawing : Bool
  /-- The debtor or their family is suffering hardship in meeting ordinary
  living expenses as a result (r 72.7(1)(c)). -/
  hardship : Bool
  proceedings : Proceedings
  venue : Venue
  /-- The number of other courts to which the debtor has already applied for
  a hardship payment order (r 72.7(3)). -/
  otherCourtsApplied : Nat
  /-- Detailed evidence of why the amount requested is needed
  (r 72.7(4)(a)). -/
  detailedEvidence : Bool
  /-- Verified by a statement of truth (r 72.7(4)(b)). -/
  statementOfTruth : Bool
  deriving DecidableEq, Repr

/-- **r 72.7(1)–(4)**: a hardship payment order may be made when the three
conditions of (1) are met, the application is made in a permitted venue (2)
and to one court only (3), and the notice gives detailed evidence and is
verified by a statement of truth (4). -/
abbrev HardshipApplication.mayMakeOrder (a : HardshipApplication) : Prop :=
  a.debtorIndividual = true ∧ a.preventedFromWithdrawing = true ∧ a.hardship = true ∧
    a.venue.validFor a.proceedings = true ∧ a.otherCourtsApplied = 0 ∧
    a.detailedEvidence = true ∧ a.statementOfTruth = true

/-- A company or other non-individual debtor can never obtain a hardship
payment order. -/
theorem no_hardship_for_company (a : HardshipApplication) (h : a.debtorIndividual = false) :
    ¬ a.mayMakeOrder := by
  intro ⟨h1, _⟩; rw [h] at h1; exact Bool.false_ne_true h1

/-- **r 72.7(3)**: a second application to a different court cannot succeed. -/
theorem one_court_only (a : HardshipApplication) (h : 0 < a.otherCourtsApplied) :
    ¬ a.mayMakeOrder := by
  intro ⟨_, _, _, _, h5, _⟩; omega

/-- **r 72.7(5)**: unless the court orders otherwise, the notice must be served
on the creditor at least 2 days before the hearing (r 2.8(4) applies), but
need not be served on the third party. -/
abbrev hardshipNoticeInTime (cal : Calendar) (courtOrderedOtherwise : Bool) (hearing : Date)
    (servedOnCreditor : Option Date) : Prop :=
  courtOrderedOtherwise = true ∨
    match servedOnCreditor with
    | none => False
    | some d => atLeastDaysBefore cal 2 hearing d

instance (cal : Calendar) (b : Bool) (h : Date) (s : Option Date) :
    Decidable (hardshipNoticeInTime cal b h s) := by
  unfold hardshipNoticeInTime; split <;> infer_instance

/-- **r 72.7(5)(b)**: service on the third party is not required. -/
def mustServeThirdParty : Bool := false

/-- **r 72.7(6)**: a hardship payment order may permit one or more payments out
of the account and specify the payees. -/
structure HardshipOrder where
  /-- (amount in pence, payee) for each permitted payment. -/
  payments : List (Nat × String)
  deriving DecidableEq, Repr

/-- The total a hardship order permits, used by `InterimOrder.paymentPermitted`. -/
def HardshipOrder.allowance (h : HardshipOrder) : Nat := (h.payments.map (·.1)).sum

/-! ## r 72.8: further consideration of the application -/

/-- Written evidence required before the hearing (r 72.8(1)–(3)). -/
inductive EvidenceKind
  /-- Objection by the debtor or third party, with grounds (r 72.8(1)). -/
  | objection
  /-- Knowledge or belief that someone else claims the money (r 72.8(2)). -/
  | otherClaimant
  /-- The creditor disputes a r 72.6 notice by the third party (r 72.8(3)). -/
  | creditorDisputesNotice
  deriving DecidableEq, Repr

/-- **r 72.8(4)**: evidence must be filed and served as soon as possible and
in any event not less than 3 days before the hearing (r 2.8(4) applies).
Only the outer limit is modelled; "as soon as possible" is not. -/
abbrev evidenceInTime (cal : Calendar) (hearing filedAndServed : Date) : Prop :=
  atLeastDaysBefore cal 3 hearing filedAndServed

/-- Serving evidence earlier is always in time if a later day was. -/
theorem earlier_evidence_inTime (cal : Calendar) (h d d' : Date)
    (hd : evidenceInTime cal h d) (hle : d'.num ≤ d.num) : evidenceInTime cal h d' :=
  Part23.atLeastDaysBefore_of_le cal 3 h d d' hd hle

/-- **r 72.8(5)**: the court serves notice of the application and the hearing on
any person it is told may have a claim to the money. -/
def courtServesClaimant (notifiedOfPossibleClaim : Bool) : Bool := notifiedOfPossibleClaim

/-- **r 72.8(6)**: what the court may do at the hearing. -/
inductive HearingOutcome
  | finalOrder
  | dischargeAndDismiss
  | decideIssues
  | directTrial
  deriving DecidableEq, Repr

/-- **r 72.8(6)(a), r 72.2(2)**: a final order may be made only at the hearing
of an interim order. -/
abbrev outcomeAvailable (interimOrderMade : Bool) : HearingOutcome → Prop
  | .finalOrder => interimOrderMade = true
  | _ => True

/-! ## r 72.9: effect of the final order

The body heading of r 72.9 reads "Effect of final third party order"; the
contents entry, and the Part's own term (r 72.2(1)), have "final third party
debt order" [QA part72-contents-r72-9]. -/

/-- The position of a third party who has paid under (or had enforced against
it) a third party debt order (r 72.9, headed "Effect of final third party
order" [QA part72-contents-r72-9]). Amounts in pence. -/
structure Discharge where
  /-- What the third party owed the judgment debtor. -/
  debtToJudgmentDebtor : Nat
  /-- Paid to the creditor under the order, or realised by enforcement
  (r 72.9(2)). -/
  paidOrRealised : Nat
  /-- The order, or the original judgment, has since been set aside. -/
  laterSetAside : Bool
  deriving DecidableEq, Repr

/-- **r 72.9(2)–(3)**: what the third party still owes the judgment debtor.
The third party is discharged to the extent paid or realised, even if the third party debt
order or the original judgment is later set aside. -/
def Discharge.stillOwed (x : Discharge) : Nat := x.debtToJudgmentDebtor - x.paidOrRealised

/-- **r 72.9(3)**: setting aside makes no difference to the discharge. (Contrast
r 70.6, under which enforcement generally ceases to have effect when the
judgment is set aside: r 72.9(3) protects a third party who has already
paid.) -/
theorem setAside_irrelevant (t p : Nat) (b : Bool) :
    (Discharge.mk t p b).stillOwed = (Discharge.mk t p false).stillOwed := rfl

/-- **r 72.9(3) against r 70.6**: once the judgment is set aside, a third
party debt order taken to enforce it ceases to have effect unless the court
orders otherwise (r 70.6), yet a third party who has already paid stays
discharged to the extent of the payment (r 72.9(3)). -/
theorem setAside_order_lapses_discharge_stands (d s t : Date) (h : s.num ≤ t.num)
    (owed paid : Nat) :
    (Part70.EnforcementStep.mk .thirdPartyDebtOrder d).hasEffectOn (some s) false t = false ∧
      (Discharge.mk owed paid true).stillOwed = owed - paid :=
  ⟨Part70.setAside_ends_enforcement _ s t h, rfl⟩

/-- Paying the whole debt discharges the third party entirely. -/
theorem full_payment_discharges (x : Discharge) (h : x.debtToJudgmentDebtor ≤ x.paidOrRealised) :
    x.stillOwed = 0 := by
  simp [Discharge.stillOwed]; omega

/-- **r 72.9(1)**: a final order is enforceable as an order to pay money. -/
def finalOrderEnforceableAsMoneyOrder : Bool := true

/-! ## r 72.10: money in court -/

/-- **r 72.10(1)(a)**: money standing to the debtor's credit in court cannot be
the subject of a third party debt order. -/
abbrev mayApplyForTPDO (moneyIsInCourt : Bool) : Prop := moneyIsInCourt = false

/-- **r 72.10(1)(b)**: the creditor may instead apply for payment out of so much
as is sufficient to satisfy the judgment and the costs of the application. -/
def paymentOutMax (moneyInCourt judgmentDebt costs : Nat) : Nat :=
  min moneyInCourt (judgmentDebt + costs)

/-- **r 72.10(2)**: the application notice must be served on the debtor and
the Accountant General at the Court Funds Office. -/
structure MoneyInCourtService where
  onDebtor : Bool
  onAccountantGeneral : Bool
  deriving DecidableEq, Repr

def MoneyInCourtService.complies (s : MoneyInCourtService) : Bool :=
  s.onDebtor && s.onAccountantGeneral

/-- **r 72.10(3)**: once an application notice is issued, the money must not
be paid out until the application is disposed of. -/
def mayPayOut (applicationIssued disposedOf : Bool) : Bool := !applicationIssued || disposedOf

theorem frozen_pending (b : Bool) : mayPayOut true false = false ∧ mayPayOut false b = true := by
  simp [mayPayOut]

/-! ## r 72.11: costs -/

/-- **r 72.11**: how money recovered under an order under r 72.2 or r 72.10 is
applied where the creditor is awarded costs: costs first, in priority to the
judgment debt, unless the court otherwise directs. Returns (towards costs,
towards judgment debt).

Modelling choice: "unless the court otherwise directs" appears only in
r 72.11(a) (retaining the costs out of the money recovered). Where the court
does so direct, nothing is retained for costs, and the whole sum recovered
is treated here as going to the judgment debt; r 72.11(b) (costs deemed paid
first) is read as having nothing to operate on in that case. -/
def allocate (recovered costs : Nat) (courtOtherwiseDirects : Bool) : Nat × Nat :=
  if courtOtherwiseDirects then (0, recovered)
  else (min recovered costs, recovered - min recovered costs)

/-- Every penny recovered is applied. -/
theorem allocate_sum (r c : Nat) (b : Bool) :
    (allocate r c b).1 + (allocate r c b).2 = r := by
  cases b <;> simp [allocate] <;> omega

/-- Absent a contrary direction, nothing goes to the judgment debt until the
costs are fully recovered. -/
theorem costs_first (r c : Nat) (h : r ≤ c) : (allocate r c false).2 = 0 := by
  simp [allocate]; omega

/-- Absent a contrary direction, the judgment debt is reduced by exactly what
is recovered over the costs. -/
theorem debt_reduction (r c : Nat) : (allocate r c false).2 = r - c := by
  simp [allocate]; omega

/-! ## Worked timeline -/

section Examples

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- An interim order made on Monday 14 December 2026 for £5,000 remaining due
plus £98.50 fixed costs (PD 72 para 2; PD 45 Table 7 allows £98.50 under
r 45.23 on the making of a final third party debt order where £150 or more
is recovered). The hearing is fixed for Tuesday 12 January 2027 (29 days
later), the third party is served on Wednesday 16 December 2026 and the
debtor on Thursday 24 December 2026. -/
private def ex : InterimOrder :=
  { madeOn := ymd 2026 12 14, hearing := ymd 2027 1 12
    remainingDue := 500000, fixedCosts := 9850
    servedOnThirdParty := some (ymd 2026 12 16)
    servedOnDebtor := some (ymd 2026 12 24) }

/-- r 72.4(3): the bank must retain £5,098.50. -/
example : ex.amountToRetain = 509850 := rfl

/-- r 72.4(5): 12 January 2027 is the earliest valid hearing date (28 clear
days: 15 December – 11 January). -/
example : ex.hearingDateValid ew := by decide
example : ¬ ({ ex with hearing := ymd 2027 1 11 } : InterimOrder).hearingDateValid ew := by decide
example : Part02.earliestDayAfter ew 28 (ymd 2026 12 14) = some (ymd 2027 1 12) := by decide

/-- r 72.5(1): both services are in time. -/
example : ex.servedInTime ew := by decide

/-- r 72.5(1)(b)(i): serving the debtor on Wednesday 23 December 2026 (only 6
clear days after the third party) would be too early. -/
example : ¬ (InterimOrder.mk (ymd 2026 12 14) (ymd 2027 1 12) 500000 9850
    (some (ymd 2026 12 16)) (some (ymd 2026 12 23))).debtorServedInTime ew := by
  decide

/-- r 72.5(1)(a): the latest day for serving the third party is Monday
21 December 2026. -/
example : Part02.lastDayBefore ew 21 (ymd 2027 1 12) = some (ymd 2026 12 21) := by decide

/-- r 72.4(4): the bank may honour a £1,000 cheque on Tuesday 15 December
2026 (before service), but not on Thursday 17 December when the balance is
£5,500. -/
example : ex.paymentPermitted 0 (ymd 2026 12 15) 550000 100000 = true := by decide
example : ex.paymentPermitted 0 (ymd 2026 12 17) 550000 100000 = false := by decide
/-- It may still pay £401.50, leaving exactly £5,098.50. -/
example : ex.paymentPermitted 0 (ymd 2026 12 17) 550000 40150 = true := by decide
example : ex.paymentPermitted 0 (ymd 2026 12 17) 550000 40151 = false := by decide

/-- r 72.6: served Wednesday 16 December 2026, the bank must disclose by
Wednesday 23 December 2026. -/
example : responseInTime ew (ymd 2026 12 16) (ymd 2026 12 23) := by decide
example : ¬ responseInTime ew (ymd 2026 12 16) (ymd 2026 12 24) := by decide

/-- r 72.7(5): for a hardship hearing on Tuesday 29 December 2026, the
creditor must be served by Tuesday 22 December (Christmas Day, the weekend and
the Boxing Day substitute holiday on Monday 28 December do not count). -/
example : hardshipNoticeInTime ew false (ymd 2026 12 29) (some (ymd 2026 12 22)) := by decide
example : ¬ hardshipNoticeInTime ew false (ymd 2026 12 29) (some (ymd 2026 12 23)) := by decide

/-- r 72.8(4): for the hearing on Tuesday 12 January 2027, evidence must be
filed and served by Wednesday 6 January 2027 (clear days 7, 8 and 11
January). -/
example : evidenceInTime ew (ymd 2027 1 12) (ymd 2027 1 6) := by decide
example : ¬ evidenceInTime ew (ymd 2027 1 12) (ymd 2027 1 7) := by decide

/-- r 72.5(2): a certificate of service filed on Thursday 7 January 2027 is in
time for the 12 January hearing; one filed on Friday 8 January is not. -/
example : certificateInTime ew (ymd 2027 1 12) true (.filedOn (ymd 2027 1 7)) := by decide
example : ¬ certificateInTime ew (ymd 2027 1 12) true (.filedOn (ymd 2027 1 8)) := by decide

/-- r 72.11: of £300 recovered, with costs of £98.50, £98.50 goes to the
costs and £201.50 reduces the judgment debt. -/
example : allocate 30000 9850 false = (9850, 20150) := rfl

end Examples

end Part72
end CPR
