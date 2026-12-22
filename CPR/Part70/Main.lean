import CPR.Part02.Time
import CPR.Part40.Main

/-!
# CPR Part 70: General Rules about Enforcement of Judgments and Orders

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/70> (up to date to
14 December 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part70>
(page "Updated: Tuesday, 6 April 2021"). The legislation.gov.uk text is modelled. The differences are:

* rr 70.2(1), 70.5(2A)(b), (5) and (8) [QA r70-2-1-r70-5]: justice.gov.uk
  says "Practice Direction 70"; legislation.gov.uk says "[Practice Direction
  70A]" (S.I. 2021/855, r 11, from 1 October 2021; the justice.gov.uk footer
  date is earlier). Nothing turns on the name.

## Points in the official text

* Part heading [QA part70-heading]: legislation.gov.uk prints "GENERAL RULES
  ABOUT ENFORCEMENT OFJUDGMENTS AND ORDERS", without a space;
  justice.gov.uk has "ENFORCEMENT OF JUDGMENTS AND ORDERS".
* r 70.1(2)(ca) [QA r70-1-2-ca]: "the court which made the judgment or order"
  means "the county court or the High Court", in lower case, although the
  paragraph was inserted in 2021; see `MakingCourt.countyCourtOrHighCourt`.
  Sub-paragraph (c) still ends "; and" although (ca) follows it, and (ca)
  ends with a full stop although (d) follows.
* r 70.1A heading [QA r70-1a-heading]: the contents table and the body head
  the rule "Application for order". The rule deals with fines imposed under
  the County Courts Act 1984 and provides for no application for an order
  (`Fine`).

The list of methods of enforcement referred to by r 70.2(1) is in Practice
Direction 70A para 1.1 (page "Updated: Thursday, 10 August 2023"); it is
modelled because r 70.2 cannot be read without it. PD 70A was formerly
Practice Direction 70. The whole of PD 70A is modelled in
`CPR/PD/PD70A.lean`.

| Rule | Subject | Status |
|---|---|---|
| r 70.1 | Scope; "judgment creditor", "judgment debtor", "judgment or order", "judgment or order for the payment of money" | formalised |
| r 70.1A | County Court fines: report, instalment default, warrant of control, repayment | formalised |
| r 70.2 | Methods of enforcement (PD 70A para 1.1); any method, several at once or in turn | formalised |
| r 70.2A | Act done at the expense of the disobedient party | formalised |
| r 70.3 | Transfer of High Court proceedings to the County Court for enforcement | formalised ((2) structural) |
| r 70.4 | Enforcement by or against a non-party | formalised |
| r 70.5 | Decisions of other bodies and compromises enforceable by enactment | formalised ((5), (8): PD form and content not modelled here; PD 70A paras 4.1–5.2 are modelled in `CPR/PD/PD70A.lean`) |
| r 70.6 | Effect of setting aside the judgment or order | formalised |
| r 70.7 | Debt respite scheme: practice direction may modify the Rules | structural |

Counts: 8 formalised, 0 partial, 1 structural (r 70.7), 0 omitted.
(r 70.3(2) and the PD-defined form of a r 70.5 application notice are
structural sub-paragraphs of formalised rules.)

Money is in pence. The only time limit in the Part, the 14 days of
r 70.5(7A), is over 5 days, so every day counts (r 2.8). Judgment
payment timing (r 40.11) is reused from `CPR.Part40.Main`.
-/

namespace CPR
namespace Part70

open Date Part02

/-! ## r 70.1: scope and interpretation -/

/-- The things which count as a "judgment or order" for Parts 70 to 73
(r 70.1(2)(c), (ca)). -/
inductive JudgmentKind
  /-- An ordinary judgment or order of the court. -/
  | ofCourt
  /-- An award the court has registered for enforcement (r 70.1(2)(c)(i)). -/
  | awardRegistered
  /-- An award the court has ordered to be enforced (r 70.1(2)(c)(ii)). -/
  | awardOrderedEnforced
  /-- An award the court has given permission to enforce (r 70.1(2)(c)(iii)). -/
  | awardPermissionToEnforce
  /-- An award enforceable under the recast Judgments Regulation
  (Regulation (EU) No. 1215/2012) (r 70.1(2)(ca)). -/
  | awardJudgmentsRegulation
  /-- Any other award (not within r 70.1(2)(c) or (ca)). -/
  | otherAward
  deriving DecidableEq, Repr

/-- r 70.1(2)(c), (ca): whether the thing is a "judgment or order" for the
purposes of Parts 70 to 73. -/
def JudgmentKind.isJudgmentOrOrder : JudgmentKind → Bool
  | .otherAward => false
  | _ => true

/-- The court treated as "the court which made the judgment or order". -/
inductive MakingCourt
  /-- The court that actually gave the judgment, or that registered the award
  or made the order for its enforcement (r 70.1(2)(c)). -/
  | actualOrRegistering
  /-- r 70.1(2)(ca): for a Judgments Regulation award, "the county court or
  the High Court". [QA r70-1-2-ca] The paragraph, inserted on 6 April 2021 by
  S.I. 2021/117, r 16(2), uses the lower-case "county court", which since
  2014 names no court; everywhere else the Part says "the County Court".
  Modelling choice: read as the County Court. -/
  | countyCourtOrHighCourt
  deriving DecidableEq, Repr

/-- r 70.1(2)(c), (ca): which court counts as the court which made it. -/
def JudgmentKind.makingCourt : JudgmentKind → Option MakingCourt
  | .otherAward => none
  | .awardJudgmentsRegulation => some .countyCourtOrHighCourt
  | _ => some .actualOrRegistering

/-- What a judgment or order requires to be paid, for r 70.1(2)(d). -/
inductive PaymentKind
  | money
  | costs
  | moneyIntoCourt
  /-- The judgment or order is not for payment at all (e.g. an injunction). -/
  | nonMoney
  deriving DecidableEq, Repr

/-- **r 70.1(2)(d)**: a "judgment or order for the payment of money" includes
one for costs but not one for payment of money into court. -/
def PaymentKind.isForPaymentOfMoney : PaymentKind → Bool
  | .money | .costs => true
  | .moneyIntoCourt | .nonMoney => false

/-- A person's relation to a judgment or order (r 70.1(2)(a), (b)). -/
structure Person where
  /-- Has obtained the judgment or order. -/
  obtained : Bool
  /-- Is otherwise entitled to enforce it (e.g. an assignee). -/
  entitledToEnforce : Bool
  /-- The judgment or order was given or made against this person. -/
  givenAgainst : Bool
  deriving DecidableEq, Repr

/-- **r 70.1(2)(a)**: "judgment creditor". -/
def Person.isJudgmentCreditor (p : Person) : Bool := p.obtained || p.entitledToEnforce

/-- **r 70.1(2)(b)**: "judgment debtor". -/
def Person.isJudgmentDebtor (p : Person) : Bool := p.givenAgainst

/-! ## r 70.1A: County Court fines -/

/-- A fine imposed under the County Courts Act 1984 (r 70.1A(1)). Amounts in
pence. -/
structure Fine where
  amount : Nat
  /-- Instalments (amount, due date); empty if payable in one sum. -/
  instalments : List (Nat × Date)
  /-- Single due date if not payable by instalments. -/
  dueDate : Date
  deriving Repr

/-- **r 70.1A(3)**: default in paying any one instalment may be treated as
default in payment of the whole fine. `paidByDue i` is the amount paid
towards instalment `i` by its due date (`paidByDue 0` is the amount paid by
the due date where the fine is payable in one sum).

Modelling choice: r 70.1A(3) says default on an instalment "may be taken"
as default on the whole fine; the model always takes it so. -/
def Fine.inDefault (f : Fine) (paidByDue : Nat → Nat) (today : Date) : Bool :=
  if f.instalments.isEmpty then
    decide (f.dueDate.num < today.num) && decide (paidByDue 0 < f.amount)
  else
    (List.range f.instalments.length).any fun i =>
      match f.instalments[i]? with
      | some (amt, due) => decide (due.num < today.num) && decide (paidByDue i < amt)
      | none => false

/-- The sum that may be pursued on default (r 70.1A(3)): the whole fine. -/
def Fine.enforceableOnDefault (f : Fine) : Nat := f.amount

/-- **r 70.1A(2)**: the court officer must report an unpaid fine to a judge as
soon as reasonably possible. -/
def mustReportToJudge (finePaidAsOrdered : Bool) : Bool := !finePaidAsOrdered

/-- **r 70.1A(4)**: an order that a fine be enforced by warrant of control is
treated as an application for the warrant made at the time of the order. -/
def warrantApplicationDate (orderMadeOn : Date) : Date := orderMadeOn

/-- **r 70.1A(5)**: the court may order repayment of all or part of a paid fine
where later evidence satisfies it that, had it been given earlier, no fine or
a smaller fine would have been imposed. The power exists only then. -/
structure RepaymentApplication where
  finePaid : Bool
  /-- The court is satisfied that earlier evidence would have meant no fine
  or a smaller fine. -/
  satisfiedLowerFine : Bool
  deriving DecidableEq, Repr

abbrev RepaymentApplication.mayOrderRepayment (a : RepaymentApplication) : Prop :=
  a.finePaid = true ∧ a.satisfiedLowerFine = true

/-- Where default on an instalment is taken as default on the whole fine
(r 70.1A(3) says it "may be taken" so, and the model always takes it so),
missing a single instalment puts the whole fine in default, however much
has been paid on the other instalments. -/
theorem one_missed_instalment_defaults_whole (amt : Nat) (due today : Date)
    (rest : List (Nat × Date)) (total : Nat) (d : Date) (paid : Nat → Nat)
    (hlate : due.num < today.num) (hshort : paid 0 < amt) :
    (Fine.mk total ((amt, due) :: rest) d).inDefault paid today = true := by
  simp only [Fine.inDefault, List.isEmpty_cons, Bool.false_eq_true, ite_false,
    List.any_eq_true, List.mem_range, List.length_cons]
  exact ⟨0, by omega, by simp [hlate, hshort]⟩

/-! ## r 70.2: methods of enforcement

r 70.2(1) refers to the practice direction for the methods of enforcing a
judgment or order for the payment of money. PD 70A para 1.1 lists them. -/

/-- The methods of enforcing a money judgment (PD 70A para 1.1). -/
inductive Method
  /-- Writ of control (High Court) or warrant of control (County Court):
  Parts 83 and 84 (para 1.1(1)). -/
  | controlOfGoods
  /-- Third party debt order: Part 72 (para 1.1(2)). -/
  | thirdPartyDebtOrder
  /-- Charging order, stop order or stop notice: Part 73 (para 1.1(3)). -/
  | chargingOrder
  /-- Attachment of earnings order, County Court only: Part 89 (para 1.1(4)). -/
  | attachmentOfEarnings
  /-- Appointment of a receiver: Part 69 (para 1.1(5)). -/
  | receiver
  deriving DecidableEq, Repr

/-- All the methods listed in PD 70A para 1.1. -/
def Method.all : List Method :=
  [.controlOfGoods, .thirdPartyDebtOrder, .chargingOrder, .attachmentOfEarnings, .receiver]

/-- The CPR Part(s) governing each method. -/
def Method.parts : Method → List Nat
  | .controlOfGoods => [83, 84]
  | .thirdPartyDebtOrder => [72]
  | .chargingOrder => [73]
  | .attachmentOfEarnings => [89]
  | .receiver => [69]

/-- The court in which enforcement is sought. -/
inductive Court
  | highCourt
  | countyCourt
  deriving DecidableEq, Repr

/-- PD 70A para 1.1(4): an attachment of earnings order is available only in
the County Court; the other methods are not so limited by the list. -/
def Method.availableIn : Method → Court → Bool
  | .attachmentOfEarnings, c => c == .countyCourt
  | _, _ => true

/-- **r 70.2(2)**: an enforcement plan: the methods the creditor proposes,
each with the date on which it is begun. -/
structure EnforcementPlan where
  court : Court
  steps : List (Method × Date)
  /-- An enactment, rule or practice direction provides otherwise
  (r 70.2(2), opening words). -/
  restricted : Bool

/-- **r 70.2(2)**: the creditor may use any available method, and more than one,
"either at the same time or one after another", unless an enactment, rule or
practice direction provides otherwise. -/
abbrev EnforcementPlan.permitted (p : EnforcementPlan) : Prop :=
  p.restricted = false ∧ ∀ s ∈ p.steps, s.1.availableIn p.court = true

/-- Using several methods on the same day is allowed (r 70.2(2)(b)). -/
theorem simultaneous_methods_permitted (d : Date) :
    (EnforcementPlan.mk .countyCourt
      [(.controlOfGoods, d), (.thirdPartyDebtOrder, d), (.chargingOrder, d),
       (.attachmentOfEarnings, d)] false).permitted := by
  refine ⟨rfl, ?_⟩
  intro s hs
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hs
  rcases hs with h | h | h | h <;> subst h <;> rfl

/-- In the High Court every method except attachment of earnings is
available. -/
theorem highCourt_available (m : Method) :
    m.availableIn .highCourt = true ↔ m ≠ .attachmentOfEarnings := by
  cases m <;> simp [Method.availableIn]

/-- A plan including attachment of earnings in the High Court is never
permitted. -/
theorem no_attachment_of_earnings_in_highCourt (p : EnforcementPlan) (d : Date)
    (hc : p.court = .highCourt) (hm : (Method.attachmentOfEarnings, d) ∈ p.steps) :
    ¬ p.permitted := by
  intro ⟨_, h⟩
  have := h _ hm
  rw [hc] at this
  simp [Method.availableIn] at this

/-- Further orders against a judgment debtor which PD 70A para 1.2 lists
alongside the methods of para 1.1. -/
inductive FurtherOrder
  /-- An order in contempt proceedings under Part 81, only if the debtor is
  found in contempt (para 1.2(1)). -/
  | contempt
  /-- In the High Court, a writ of sequestration under Part 83 (para 1.2(2)). -/
  | sequestration
  deriving DecidableEq, Repr

/-- PD 70A para 1.2: when each further order may be made. -/
def FurtherOrder.mayBeMade : FurtherOrder → Court → (foundInContempt : Bool) → Bool
  | .contempt, _, c => c
  | .sequestration, ct, _ => ct == .highCourt

/-! ## r 70.2A: act done at the expense of the disobedient party -/

/-- The kind of order that has not been complied with (r 70.2A(1)). -/
inductive OrderKind
  | mandatoryOrder
  | injunction
  | specificPerformance
  /-- Any other judgment or order, e.g. for the payment of money. -/
  | other
  deriving DecidableEq, Repr

/-- **r 70.2A(1)**: a "disobedient party" has not complied with a mandatory
order, an injunction or a judgment or order for specific performance. -/
def isDisobedientParty (k : OrderKind) (complied : Bool) : Bool :=
  k != .other && !complied

/-- Who may be directed to do the act (r 70.2A(2)). -/
inductive Doer
  /-- The party who obtained the order or judgment (r 70.2A(2)(a)). -/
  | obtainingParty
  /-- Some other person appointed by the court (r 70.2A(2)(b)). -/
  | appointee
  deriving DecidableEq, Repr

/-- **r 70.2A(2)**: the court may direct that the act be done by another person
(so far as practicable) only where such an order has not been complied with.
The power is without prejudice to s 39 Senior Courts Act 1981 and contempt
(r 70.2A(4)). -/
abbrev mayDirectActByAnother (k : OrderKind) (complied practicable : Bool) (_ : Doer) : Prop :=
  isDisobedientParty k complied = true ∧ practicable = true

/-- **r 70.2A(3)**: the costs of doing the act fall on the disobedient party;
once ascertained (as the court directs) execution may issue for that amount
and costs. Amounts in pence. -/
def executionAmount (ascertainedExpenses costs : Nat) : Nat := ascertainedExpenses + costs

/-- r 70.2A is not a method of enforcing a money judgment: it is never
available where the order disobeyed is of another kind. -/
theorem no_substitute_performance_for_other (complied practicable : Bool) (d : Doer) :
    ¬ mayDirectActByAnother .other complied practicable d := by
  intro ⟨h, _⟩; simp [isDisobedientParty] at h

/-- The execution amount always covers the expenses of doing the act. -/
theorem execution_covers_expenses (e c : Nat) : e ≤ executionAmount e c :=
  Nat.le_add_right e c

/-! ## r 70.3: transfer for enforcement -/

/-- **r 70.3(1)**: to enforce a High Court judgment or order in the County
Court the creditor must apply to the High Court for a transfer order, subject
to r 83.17. (r 83.19 governs transfer the other way.) `rule83_17Applies` is
whether r 83.17 displaces the requirement. -/
def mustApplyToHighCourtForTransfer (madeIn enforceIn : Court) (rule83_17Applies : Bool) : Bool :=
  madeIn == .highCourt && enforceIn == .countyCourt && !rule83_17Applies

/-- No transfer application is needed to enforce in the court which made the
judgment. -/
theorem no_transfer_same_court (c : Court) (b : Bool) :
    mustApplyToHighCourtForTransfer c c b = false := by
  cases c <;> simp [mustApplyToHighCourtForTransfer]

/-! ## r 70.4: non-parties -/

/-- **r 70.4**: a judgment or order in favour of or against a non-party may be
enforced by or against them by the same methods as if they were a party. -/
def methodsAvailableTo (_isParty : Bool) (court : Court) : List Method :=
  Method.all.filter (·.availableIn court)

/-- The methods do not depend on party status. -/
theorem nonparty_same_methods (c : Court) :
    methodsAvailableTo false c = methodsAvailableTo true c := rfl

/-! ## r 70.5: decisions of other bodies and compromises -/

/-- What the enactment makes enforceable (r 70.5(1)). -/
inductive Enforceable
  /-- A decision of a court, tribunal, body or person other than the High
  Court or the County Court (r 70.5(1)(a)). -/
  | decision
  /-- A compromise (r 70.5(1)(b)). -/
  | compromise
  deriving DecidableEq, Repr

/-- Matters excluded by r 70.5(2). -/
inductive Excluded
  /-- A judgment to which Part 74 applies (r 70.5(2)(a)). -/
  | part74
  /-- An arbitration award (r 70.5(2)(b)). -/
  | arbitration
  /-- An order to which RSC Order 115 applies (r 70.5(2)(c)). -/
  | rscOrder115
  /-- Part 75 traffic enforcement proceedings (r 70.5(2)(d)). -/
  | part75
  deriving DecidableEq, Repr

/-- How the enactment makes the decision or compromise enforceable. -/
inductive EnactmentRoute
  /-- Enforceable as if it were a court order, or sums recoverable as if
  payable under a court order, without more (r 70.5(1), (2A)). -/
  | direct
  /-- Enforceable or recoverable "if a court so orders" (r 70.5(3)). -/
  | ifCourtOrders
  /-- Enforceable as a High Court order if registered (r 70.5(8)). -/
  | ifRegistered
  /-- The enactment does not provide for enforcement as a court order. -/
  | none
  deriving DecidableEq, Repr

structure OtherBodyMatter where
  subject : Enforceable
  route : EnactmentRoute
  /-- Set if the matter falls in one of the r 70.5(2) exclusions. -/
  excluded : Option Excluded
  /-- r 70.5(4A): the compromise requires the payee to do something besides
  discontinuing or not starting proceedings. -/
  requiresMoreThanDiscontinuing : Bool
  deriving DecidableEq, Repr

/-- **r 70.5(1)–(2)**: whether the rule applies. -/
def OtherBodyMatter.ruleApplies (m : OtherBodyMatter) : Bool :=
  m.route != .none && m.excluded.isNone

/-- **r 70.5(4A)**: a "conditional compromise". -/
def OtherBodyMatter.isConditionalCompromise (m : OtherBodyMatter) : Bool :=
  m.subject == .compromise && m.requiresMoreThanDiscontinuing

/-- The procedure r 70.5 prescribes. -/
inductive Procedure
  /-- r 70.5(2A): apply directly for a specific method under Parts 71–73,
  81, 83, 84, 89 or CCR Order 28, filing a copy of the decision or
  compromise and giving the PD 70A information. -/
  | applyForMethod
  /-- r 70.5(3)–(7A): apply for an order that it be enforceable. -/
  | applyForOrder
  /-- r 70.5(8): apply to the High Court for registration under PD 70A. -/
  | applyForRegistration
  deriving DecidableEq, Repr

/-- The procedure applicable, if r 70.5 applies at all. -/
def OtherBodyMatter.procedure (m : OtherBodyMatter) : Option Procedure :=
  if !m.ruleApplies then none else
  match m.route with
  | .direct => some .applyForMethod
  | .ifCourtOrders => some .applyForOrder
  | .ifRegistered => some .applyForRegistration
  | .none => none

/-- **r 70.5(4)(a), (4A)**: an application for an order may be made without
notice unless it concerns a conditional compromise. -/
def OtherBodyMatter.mayBeWithoutNotice (m : OtherBodyMatter) : Bool :=
  !m.isConditionalCompromise

/-- **r 70.5(7)**: a court officer may deal with the application without a
hearing unless it concerns a conditional compromise. -/
def OtherBodyMatter.officerMayDealWithoutHearing (m : OtherBodyMatter) : Bool :=
  !m.isConditionalCompromise

/-- **r 70.5(4)(b)**: the court to which an application for an order is made:
that for the district where the respondent resides or carries on business,
unless an enactment, rule or PD provides otherwise or the court otherwise
orders. -/
def correctCourt (respondentDistrictCourt : String) (otherProvisionOrOrder : Option String) : String :=
  otherProvisionOrOrder.getD respondentDistrictCourt

/-- Contents of a r 70.5 application for an order (r 70.5(5)–(6)). -/
structure ApplicationForOrder where
  /-- In the form required by PD 70A (r 70.5(5)(a)). -/
  inPDForm : Bool
  /-- Contains the PD 70A information (r 70.5(5)(b)). -/
  hasPDInformation : Bool
  /-- A copy of the decision or compromise is filed with it (r 70.5(6)). -/
  copyFiled : Bool
  deriving DecidableEq, Repr

def ApplicationForOrder.complete (a : ApplicationForOrder) : Bool :=
  a.inPDForm && a.hasPDInformation && a.copyFiled

/-- **r 70.5(2A)**: the requirements for a direct application for a method. -/
structure DirectApplication where
  /-- A copy of the decision or compromise is filed (r 70.5(2A)(a)). -/
  copyFiled : Bool
  /-- The PD 70A information is provided (r 70.5(2A)(b)). -/
  pdInformation : Bool
  deriving DecidableEq, Repr

def DirectApplication.complete (a : DirectApplication) : Bool := a.copyFiled && a.pdInformation

/-- The respondent's response to an application concerning a conditional
compromise (r 70.5(7A)). -/
structure ConditionalResponse where
  applicationServedOn : Date
  /-- The date a response was filed, if any. -/
  responseFiledOn : Option Date
  deriving DecidableEq, Repr

/-- The result under r 70.5(7A). -/
inductive ConditionalOutcome
  /-- r 70.5(7A)(a): no response in time; "the court will make the order". -/
  | orderMade
  /-- r 70.5(7A)(b): the court makes such order as appears appropriate. -/
  | asAppropriate
  deriving DecidableEq, Repr

/-- **r 70.5(7A)**: a response is in time if filed within 14 days of service
of the application notice. Modelling choice: "within 14 days of service" is
read as "within 14 days after" service under r 2.8. -/
abbrev ConditionalResponse.inTime (cal : Calendar) (r : ConditionalResponse) : Prop :=
  match r.responseFiledOn with
  | none => False
  | some d => withinDaysAfter cal 14 r.applicationServedOn d

instance (cal : Calendar) (r : ConditionalResponse) : Decidable (r.inTime cal) := by
  unfold ConditionalResponse.inTime; split <;> infer_instance

/-- **r 70.5(7A)**: the outcome. -/
def ConditionalResponse.outcome (r : ConditionalResponse) : ConditionalOutcome :=
  match r.responseFiledOn with
  | none => .orderMade
  | some d => if d.num ≤ r.applicationServedOn.num + 14 ∧ r.applicationServedOn.num ≤ d.num
      then .asAppropriate else .orderMade

/-- The computed outcome agrees with the r 2.8 reading of the 14 days. -/
theorem outcome_spec (cal : Calendar) (r : ConditionalResponse) :
    r.outcome = .asAppropriate ↔ r.inTime cal := by
  unfold ConditionalResponse.outcome ConditionalResponse.inTime
  cases h : r.responseFiledOn with
  | none => simp
  | some d =>
    simp only
    rw [withinDaysAfter_long cal (by decide)]
    by_cases hc : d.num ≤ r.applicationServedOn.num + 14 ∧ r.applicationServedOn.num ≤ d.num
    · simp only [hc, and_self, ite_true]
    · simp only [hc, ite_false, reduceCtorEq, false_iff]; intro ⟨a, b⟩; exact hc ⟨b, a⟩

/-- A conditional compromise must be enforced on notice, and never by a court
officer on paper. -/
theorem conditional_compromise_on_notice (m : OtherBodyMatter)
    (h : m.isConditionalCompromise = true) :
    m.mayBeWithoutNotice = false ∧ m.officerMayDealWithoutHearing = false := by
  simp [OtherBodyMatter.mayBeWithoutNotice, OtherBodyMatter.officerMayDealWithoutHearing, h]

/-- A tribunal decision (not a compromise) may always be dealt with without
notice. -/
theorem decision_without_notice (m : OtherBodyMatter) (h : m.subject = .decision) :
    m.mayBeWithoutNotice = true := by
  simp [OtherBodyMatter.mayBeWithoutNotice, OtherBodyMatter.isConditionalCompromise, h]

/-- An arbitration award is never within r 70.5. -/
theorem arbitration_excluded (m : OtherBodyMatter) (h : m.excluded = some .arbitration) :
    m.procedure = none := by
  simp [OtherBodyMatter.procedure, OtherBodyMatter.ruleApplies, h]

/-- If the application is served on Monday 7 December 2026, a response filed
on Monday 21 December is in time; one filed on Tuesday 22 December is not, and the
court will make the order. -/
example : (ConditionalResponse.mk (ofYMD 2026 12 7) (some (ofYMD 2026 12 21))).inTime
    Calendar.englandWales := by decide
example : ¬ (ConditionalResponse.mk (ofYMD 2026 12 7) (some (ofYMD 2026 12 22))).inTime
    Calendar.englandWales := by decide
example : (ConditionalResponse.mk (ofYMD 2026 12 7) (some (ofYMD 2026 12 22))).outcome
    = .orderMade := by decide
example : (ConditionalResponse.mk (ofYMD 2026 12 7) none).outcome = .orderMade := rfl

/-! ## r 70.6: effect of setting aside -/

/-- An enforcement step taken under a judgment or order. -/
structure EnforcementStep where
  method : Method
  takenOn : Date
  deriving DecidableEq, Repr

/-- **r 70.6**: if the judgment or order is set aside, any enforcement of it
ceases to have effect unless the court otherwise orders.
`setAsideOn` is the date of the setting aside (if any); `courtPreserves` is
whether the court has ordered otherwise.

Modelling choice: enforcement "ceases" to have effect from the setting
aside; the rule does not say whether its effect before that date is undone,
so the model only says it has no effect on and after that date. -/
def EnforcementStep.hasEffectOn (_ : EnforcementStep) (setAsideOn : Option Date)
    (courtPreserves : Bool) (d : Date) : Bool :=
  match setAsideOn with
  | none => true
  | some s => courtPreserves || decide (d.num < s.num)

/-- Without an order preserving it, every enforcement step is ineffective
once the judgment is set aside. -/
theorem setAside_ends_enforcement (e : EnforcementStep) (s d : Date) (h : s.num ≤ d.num) :
    e.hasEffectOn (some s) false d = false := by
  simp [EnforcementStep.hasEffectOn]; omega

/-- The court may order otherwise, and the enforcement then continues to have
effect. -/
theorem court_may_preserve (e : EnforcementStep) (s d : Date) :
    e.hasEffectOn (some s) true d = true := by
  simp [EnforcementStep.hasEffectOn]

/-! ## Link to r 40.11: when a money judgment is unpaid

Part 70 does not itself say when enforcement may begin. The judgment
or order fixes the time for payment (r 40.11, `Part40.MoneyJudgment`);
the next definition records when a debtor is out of time, which in practice
is when the creditor turns to the methods of r 70.2. -/

/-- Modelling choice: a money judgment is "in default" on day `d` if it is not
stayed and `d` is after the last day for payment computed by r 40.11. Part 70
does not state this condition; it is included only to connect the methods of
enforcement with the time for payment. -/
def inDefaultOn (j : Part40.MoneyJudgment) (d : Date) : Bool :=
  match j.lastDay with
  | none => false
  | some l => decide (l.num < d.num)

/-- A judgment of 1 December 2025 with no other date is not in default on
15 December but is on 16 December (14 days, r 40.11). -/
example : inDefaultOn ⟨ofYMD 2025 12 1, none, none, false⟩ (ofYMD 2025 12 15) = false := by decide
example : inDefaultOn ⟨ofYMD 2025 12 1, none, none, false⟩ (ofYMD 2025 12 16) = true := by decide

/-- A stayed judgment is never in default. -/
theorem stayed_never_in_default (j : Part40.MoneyJudgment) (h : j.stayed = true) (d : Date) :
    inDefaultOn j d = false := by
  simp [inDefaultOn, Part40.MoneyJudgment.lastDay, h]

/-! ## r 70.7: debt respite scheme -/

/-- **r 70.7**: a practice direction may make provision for, and modify or
disapply any provision of the Rules in relation to, a debt respite scheme
under s 7 Financial Guidance and Claims Act 2018 (the Breathing Space
regulations). The rule is modelled as structural, and whether a provision is
disapplied is an input. -/
structure DebtRespite where
  /-- The PD disapplies the relevant provision for this debtor. -/
  pdDisapplies : Bool
  deriving DecidableEq, Repr

def DebtRespite.ruleApplies (r : DebtRespite) : Bool := !r.pdDisapplies

end Part70
end CPR
