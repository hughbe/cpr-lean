import CPR.Part12.Rest
import CPR.Part24.Main

/-!
# CPR Part 66: Crown Proceedings

Sources:
* <https://www.legislation.gov.uk/uksi/1998/3132/part/66> (up to date to
  14 December 2026). **This file models the legislation.gov.uk text.**
* <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part66>
  (page "Updated: Thursday, 6 April 2023").

There are no differences of substance. justice.gov.uk prints r 66.6(1)(b) as
"Omitted" where legislation.gov.uk shows it as omitted (22 April 2014), and
ends (a) with "; and;"; otherwise only footnotes and amendment markers
differ [QA b3-part66].

## Points in the official text

* r 66.7(1)(c) [QA r66-7-1-c]: the bar on sequestration of money due from the
  Crown is tied to "an order for the appointment of a sequestrator under RSC
  Order 45", and RSC Order 45 was omitted in 2014. See `MoneyOrder`,
  `SequestrationSource`, `r66_7_1_c_bars_nothing`.

Part 66 itself says nothing about default or summary judgment: those
restrictions are in r 12.4(5) and r 24.4(2), which both use the
r 66.1(2) definition of "civil proceedings against the Crown". This file
connects them to that definition. **Note:** neither rule requires the
court's *permission* for default judgment against the Crown: r 12.4(5)
requires a request to be considered by a Master or District Judge who is
satisfied of proper service under s 18 Crown Proceedings Act 1947 and
r 6.10; r 24.4(2) makes a claimant wait for the r 15.4 defence period.

| Rule | Subject | Status |
|---|---|---|
| r 66.1 | Scope and interpretation | formalised (`Proceedings`) |
| r 66.2 | Application of the CPR | structural (`cprApplies`) |
| r 66.3 | Action on behalf of the Crown | formalised (`performer`); (2) nomination structural |
| r 66.4 | Counterclaims, other additional claims and set-off | formalised |
| r 66.5 | Applications in revenue matters (s 14) | formalised |
| r 66.6 | Enforcement against the Crown | formalised |
| r 66.7 | Money due from the Crown; s 27 applications | formalised |
-/

namespace CPR
namespace Part66

open Date Part02

/-! ## r 66.1: scope and interpretation -/

/-- r 66.1(1)–(2): the proceedings this Part covers. The definitions refer
to the Crown Proceedings Act 1947 ("the Act"). -/
inductive Proceedings
  /-- (2)(b) civil proceedings by the Crown: s 23(1) of the Act, excluding
  the s 23(3) proceedings. -/
  | byCrown
  /-- (2)(c) civil proceedings against the Crown: s 23(2), excluding the
  s 23(3) proceedings. -/
  | againstCrown
  /-- (2)(d) other civil proceedings to which the Crown is a party (s 38(4)). -/
  | crownOtherwiseParty
  /-- Proceedings to which the Crown is not a party. -/
  | noCrown
  deriving DecidableEq, Repr

/-- r 66.1(1): the Part applies. -/
def Proceedings.inScope : Proceedings → Bool
  | .noCrown => false
  | _ => true

/-! ## r 66.2: application of the Rules -/

/-- r 66.2: the CPR and their practice directions apply to proceedings
within r 66.1 unless this Part, a practice direction or any other enactment
provides otherwise (structural). -/
def cprApplies (otherwiseProvided : Bool) : Bool := !otherwiseProvided

/-! ## r 66.3: action on behalf of the Crown -/

/-- r 66.3(1)(a)–(e): the procedural functions the Crown may be permitted or
required to perform. -/
inductive Function
  | witnessStatement
  | affidavit
  | statementOfTruth
  | disclosureStatement
  | otherProceduralObligation
  deriving DecidableEq, Repr

inductive Performer
  /-- An appropriate officer acting on behalf of the Crown; r 66.3(2): the
  court may if necessary nominate one. -/
  | appropriateOfficer
  deriving DecidableEq, Repr

/-- r 66.3(1): every such function is performed by an appropriate officer. -/
def performer (_f : Function) : Performer := .appropriateOfficer

/-! ## r 66.4: counterclaims, other additional claims and set-off -/

/-- The name in which the proceedings are brought by or against the Crown. -/
inductive CrownName
  /-- r 66.4(3). -/
  | attorneyGeneral
  /-- r 66.4(4): a government department; whether the subject-matter of the
  cross-claim relates to that department. -/
  | department (subjectMatterRelates : Bool)
  /-- Proceedings not by or against the Crown in either name. -/
  | none
  deriving DecidableEq, Repr

/-- A counterclaim, other additional claim or defence of set-off. -/
structure CrossClaim where
  /-- The claim is a claim by the Crown. -/
  claimByCrown : Bool
  /-- r 66.4(1): the Crown's claim is for taxes, duties or penalties. -/
  crownClaimForTaxes : Bool
  /-- The cross-claim is made or raised by the defendant. -/
  byDefendant : Bool
  /-- r 66.4(2): the cross-claim is based on a claim for repayment of taxes,
  duties or penalties. -/
  basedOnTaxRepayment : Bool
  name : CrownName
  /-- The court's permission. -/
  permission : Bool
  deriving DecidableEq, Repr

namespace CrossClaim

/-- r 66.4(1)–(4): the cross-claim may be made or raised.

Modelling choice: paras (1) and (2) bind "the defendant" in a claim by the
Crown; paras (3) and (4) are not limited to any party and are read as
applying to whoever makes the counterclaim or additional claim or raises the
set-off. The bars in paras (1) and (2) cannot be lifted by permission. -/
abbrev mayRaise (c : CrossClaim) : Prop :=
  ¬ (c.claimByCrown = true ∧ c.byDefendant = true ∧ c.crownClaimForTaxes = true)
    ∧ ¬ (c.claimByCrown = true ∧ c.byDefendant = true ∧ c.basedOnTaxRepayment = true)
    ∧ (c.name = .attorneyGeneral → c.permission = true)
    ∧ (c.name = .department false → c.permission = true)

/-- r 66.4(1): against a Crown claim for taxes, duties or penalties the
defendant can never counterclaim or set off, even with permission. -/
theorem tax_claim_absolute (c : CrossClaim) (h1 : c.claimByCrown = true)
    (h2 : c.byDefendant = true) (h3 : c.crownClaimForTaxes = true) : ¬ c.mayRaise :=
  fun h => h.1 ⟨h1, h2, h3⟩

/-- r 66.4(2): in any claim by the Crown, a defendant's cross-claim for
repayment of taxes, duties or penalties is barred, even with permission. -/
theorem tax_repayment_barred (c : CrossClaim) (h1 : c.claimByCrown = true)
    (h2 : c.byDefendant = true) (h3 : c.basedOnTaxRepayment = true) : ¬ c.mayRaise :=
  fun h => h.2.1 ⟨h1, h2, h3⟩

/-- r 66.4(3): in Attorney-General proceedings no cross-claim may be made
or raised without permission. -/
theorem attorney_general_needs_permission (c : CrossClaim) (h : c.name = .attorneyGeneral)
    (hp : c.permission = false) : ¬ c.mayRaise := by
  rintro ⟨-, -, h3, -⟩
  rw [h3 h] at hp; cases hp

/-- r 66.4(4): in proceedings in a department's name, a cross-claim whose
subject-matter does not relate to that department needs permission. -/
theorem unrelated_department_needs_permission (c : CrossClaim) (h : c.name = .department false)
    (hp : c.permission = false) : ¬ c.mayRaise := by
  rintro ⟨-, -, -, h4⟩
  rw [h4 h] at hp; cases hp

/-- r 66.4(4): where the subject-matter relates to the department, and
neither (1) nor (2) applies, no permission is needed. -/
theorem related_department_free (c : CrossClaim) (h : c.name = .department true)
    (h1 : c.crownClaimForTaxes = false) (h2 : c.basedOnTaxRepayment = false) : c.mayRaise := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · rintro ⟨-, -, h'⟩; rw [h1] at h'; cases h'
  · rintro ⟨-, -, h'⟩; rw [h2] at h'; cases h'
  · intro h'; rw [h] at h'; cases h'
  · intro h'; rw [h] at h'; cases h'

/-- Permission removes the bars in (3) and (4) but never those in (1) or (2).
With permission, a cross-claim may be raised if and only if neither tax bar
applies. -/
theorem with_permission_iff (c : CrossClaim) (hp : c.permission = true) :
    c.mayRaise ↔
      ¬ (c.claimByCrown = true ∧ c.byDefendant = true ∧ c.crownClaimForTaxes = true)
        ∧ ¬ (c.claimByCrown = true ∧ c.byDefendant = true ∧ c.basedOnTaxRepayment = true) := by
  constructor
  · rintro ⟨h1, h2, -, -⟩; exact ⟨h1, h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1, h2, fun _ => hp, fun _ => hp⟩

end CrossClaim

/-! ## r 66.5: applications in revenue matters -/

/-- r 66.5: a summary application by the Crown under s 14 of the Act. -/
structure RevenueApplication where
  /-- (2) in the High Court. -/
  highCourt : Bool
  /-- (2) using the Part 8 procedure. -/
  part8 : Bool
  /-- (3) the title of the claim form clearly identifies the matters giving
  rise to the application. -/
  titleIdentifiesMatters : Bool
  deriving DecidableEq, Repr

abbrev RevenueApplication.ok (a : RevenueApplication) : Prop :=
  a.highCourt = true ∧ a.part8 = true ∧ a.titleIdentifiesMatters = true

/-- r 66.5(2): no s 14 application in the County Court. -/
theorem revenue_not_county_court (a : RevenueApplication) (h : a.highCourt = false) : ¬ a.ok := by
  rintro ⟨h', -⟩; rw [h] at h'; cases h'

/-! ## r 66.6: enforcement against the Crown -/

/-- The enforcement provisions mentioned in r 66.6(1). -/
inductive Provision
  | r40_8A
  | r70_2A
  /-- A whole Part of the CPR, by number. -/
  | part (n : Nat)
  /-- CCR Order 28 (Sch 2). -/
  | ccrOrder28
  deriving DecidableEq, Repr

/-- r 66.6(1)(a), (c): the provisions which do not apply to any order against
the Crown: rr 40.8A and 70.2A, Parts 69 to 73, 81, 83, 84 and 89, and CCR
Order 28 ((1)(b) was omitted in 2014). -/
def Provision.disappliedAgainstCrown : Provision → Bool
  | .r40_8A | .r70_2A | .ccrOrder28 => true
  | .part n => (69 ≤ n && n ≤ 73) || n == 81 || n == 83 || n == 84 || n == 89

/-- r 66.6(2): against whom the judgment or order is made. -/
inductive Respondent
  | crown
  | governmentDepartment
  /-- An officer of the Crown as such. -/
  | officerAsSuch
  /-- Anyone else (including an officer in a personal capacity). -/
  | other
  deriving DecidableEq, Repr

/-- r 66.6(2)(a)–(d): the proceedings in which it is made. -/
inductive Forum
  | civilProceedingsByOrAgainstCrown
  | administrativeCourt
  | arbitrationCrownParty
  | otherCivilProceedingsCrownParty
  | other
  deriving DecidableEq, Repr

/-- r 66.6(2): "order against the Crown". -/
def isOrderAgainstCrown (r : Respondent) (f : Forum) : Bool :=
  r != .other && f != .other

/-- Whether provision `p` is available to enforce an order made against `r`
in `f`. -/
def available (p : Provision) (r : Respondent) (f : Forum) : Bool :=
  !(isOrderAgainstCrown r f && p.disappliedAgainstCrown)

/-- r 66.6(1)(a): no receiver (Part 69), charging order (Part 73), third
party debt order (Part 72) or attachment of earnings (Part 89) to enforce an
order against the Crown. -/
theorem no_execution_against_crown (r : Respondent) (f : Forum)
    (h : isOrderAgainstCrown r f = true) :
    ∀ n ∈ [69, 70, 71, 72, 73, 81, 83, 84, 89], available (.part n) r f = false := by
  intro n hn
  simp only [available, h, Bool.true_and, Bool.not_eq_false']
  simp at hn
  rcases hn with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl

/-- An order against an officer personally is not an "order against the
Crown", so r 66.6 does not apply to it. -/
theorem officer_personally_unaffected (p : Provision) (f : Forum) :
    available p .other f = true := by
  simp [available, isOrderAgainstCrown]

/-- r 66.6(3): an application under s 25(1) of the Act for a separate
certificate of costs may be made without notice. -/
def costsCertificateWithoutNotice : Bool := true

/-! ## r 66.7: money due from the Crown -/

/-- r 66.7(1): orders which may not be made or have effect in respect of
money due from the Crown. -/
inductive MoneyOrder
  /-- (a) third party debt order (Part 72). -/
  | thirdPartyDebt
  /-- (b) appointment of a receiver (Part 69). -/
  | receiver
  /-- (c) "an order for the appointment of a sequestrator under RSC Order
  45". [QA r66-7-1-c] RSC Order 45 (Sch 1) was omitted on 6 April 2014
  (S.I. 2014/407, r 37(b)); writs of sequestration are now governed by
  Part 83 (rr 83.2(3)(g), 83.14A) and Part 81. Rule 66.6(1)(a) was updated to
  refer to "Parts 69 to 73, 81, 83, 84 and 89", but r 66.7(1)(c) was not. -/
  | sequestrator
  deriving DecidableEq, Repr

/-- r 66.7(2): money "due from the Crown" includes money accruing due and
money alleged to be due or accruing due. -/
structure CrownMoney where
  due : Bool
  accruingDue : Bool
  allegedDueOrAccruing : Bool
  deriving DecidableEq, Repr

def CrownMoney.isDueFromCrown (m : CrownMoney) : Bool :=
  m.due || m.accruingDue || m.allegedDueOrAccruing

/-- r 66.7(1): none of the three orders may be made, or have effect, in
respect of money due from the Crown. -/
abbrev mayMakeOver (_o : MoneyOrder) (m : CrownMoney) : Prop := m.isDueFromCrown = false

/-- The provision under which sequestration is ordered. -/
inductive SequestrationSource
  /-- RSC Order 45, the provision r 66.7(1)(c) names; omitted in 2014. -/
  | rscOrder45
  /-- Part 81 (contempt of court). -/
  | part81
  /-- Part 83 (writs of sequestration, rr 83.2(3)(g), 83.14A). -/
  | part83
  deriving DecidableEq, Repr

/-- Whether sequestration can now be ordered under the provision. -/
def SequestrationSource.inForce : SequestrationSource → Bool
  | .rscOrder45 => false
  | _ => true

/-- r 66.7(1)(c) read literally: it bars a sequestration over money due from
the Crown only where the order is made "under RSC Order 45". -/
def r66_7_1_c_bars (src : SequestrationSource) (m : CrownMoney) : Bool :=
  src == .rscOrder45 && m.isDueFromCrown

/-- [QA r66-7-1-c] Read literally, r 66.7(1)(c) bars only sequestration under
a provision that no longer exists, so the bar has nothing to apply to. -/
theorem r66_7_1_c_bars_nothing (src : SequestrationSource) (m : CrownMoney)
    (h : r66_7_1_c_bars src m = true) : src.inForce = false := by
  cases src <;> simp_all [r66_7_1_c_bars, SequestrationSource.inForce]

/-- [QA r66-7-1-c] A writ of sequestration under Part 83 over money due from the
Crown is not caught by the literal words of r 66.7(1)(c). -/
example : r66_7_1_c_bars .part83 ⟨true, false, false⟩ = false ∧
    r66_7_1_c_bars .rscOrder45 ⟨true, false, false⟩ = true := by decide

/-- r 66.7(1)(b), (2): no receiver over money merely alleged to be accruing
due from the Crown. -/
theorem no_receiver_over_alleged_crown_money (m : CrownMoney)
    (h : m.allegedDueOrAccruing = true) : ¬ mayMakeOver .receiver m := by
  simp [mayMakeOver, CrownMoney.isDueFromCrown, h]

/-- r 66.7(3)–(6): an application under s 27 of the Act to restrain a person
from receiving money payable by the Crown and direct payment elsewhere. -/
structure Section27Application where
  cal : Calendar
  /-- (3) may be made under Part 23. -/
  part23 : Bool
  /-- (4) written evidence of the facts, in particular identifying the debt. -/
  writtenEvidence : Bool
  identifiesDebt : Bool
  /-- (5) the debt is money in a National Savings Bank account. -/
  nationalSavingsAccount : Bool
  /-- (5) the witness identifies the account number and the branch name and
  address, or it is not possible to do so. -/
  accountDetailsIfPossible : Bool
  /-- (6) service of notice and evidence on the Crown and on the person to be
  restrained. -/
  servedOnCrown : Option Date
  servedOnPerson : Option Date
  hearing : Date

namespace Section27Application

/-- r 66.7(6): "at least 7 days before the hearing". -/
abbrev servedInTime (a : Section27Application) (o : Option Date) : Prop :=
  ∃ d, o = some d ∧ atLeastDaysBefore a.cal 7 a.hearing d

abbrev ok (a : Section27Application) : Prop :=
  a.writtenEvidence = true ∧ a.identifiesDebt = true
    ∧ (a.nationalSavingsAccount = true → a.accountDetailsIfPossible = true)
    ∧ a.servedInTime a.servedOnCrown ∧ a.servedInTime a.servedOnPerson

/-- r 66.7(6): service at least 7 clear days before the hearing means
service no later than 8 days before it, on each of the Crown and the person
to be restrained. -/
theorem service_bound (a : Section27Application) (h : a.ok) :
    ∃ c p, a.servedOnCrown = some c ∧ a.servedOnPerson = some p
      ∧ c.num + 8 ≤ a.hearing.num ∧ p.num + 8 ≤ a.hearing.num := by
  obtain ⟨-, -, -, ⟨c, hc, hc'⟩, ⟨p, hp, hp'⟩⟩ := h
  exact ⟨c, p, hc, hp, (atLeastDaysBefore_long a.cal (by decide) _ _).1 hc',
    (atLeastDaysBefore_long a.cal (by decide) _ _).1 hp'⟩

/-- r 66.7(6)(a): the Crown must be served; an application served only on the
person to be restrained fails. -/
theorem crown_must_be_served (a : Section27Application) (h : a.servedOnCrown = none) : ¬ a.ok := by
  rintro ⟨-, -, -, ⟨c, hc, -⟩, -⟩
  rw [h] at hc; cases hc

end Section27Application

/-- r 66.7(7): r 72.8 applies to a s 27 application as to a third party debt
application, except that the court has no power to order enforcement to
issue against the Crown. -/
def r72_8PowerToOrderEnforcementAgainstCrown : Bool := false

/-! ## The r 66.1(2) definition in Parts 12 and 24 -/

/-- r 12.4(5): in civil proceedings against the Crown, as defined in
r 66.1(2), a request for default judgment is considered by a Master or
District Judge who must be satisfied of service under s 18 of the Act and
r 6.10. -/
abbrev mayEnterDefaultOnRequest (p : Proceedings) (c : Part12.Claim) (t : Date)
    (r : Part12.CrownRequest) : Prop :=
  c.mayObtainDefaultJudgment t ∧ (p = .againstCrown → r.mayEnter = true)

/-- r 12.4(5): against the Crown, even where every Part 12 condition is met,
no default judgment is entered on a request unless the Master or District
Judge is satisfied that the claim form and particulars were properly served
on the Crown. -/
theorem crown_default_needs_proper_service (c : Part12.Claim) (t : Date)
    (r : Part12.CrownRequest) (h : r.satisfiedOfProperService = false) :
    ¬ mayEnterDefaultOnRequest .againstCrown c t r := by
  rintro ⟨-, hr⟩
  have := hr rfl
  simp [Part12.CrownRequest.mayEnter, h] at this

/-- r 12.4(5) protects only the Crown as defendant: in proceedings *by* the
Crown, or where the Crown is otherwise a party, default judgment on a
request follows the ordinary Part 12 conditions. -/
theorem crown_claimant_ordinary (p : Proceedings) (hp : p ≠ .againstCrown) (c : Part12.Claim)
    (t : Date) (r : Part12.CrownRequest) :
    mayEnterDefaultOnRequest p c t r ↔ c.mayObtainDefaultJudgment t := by
  constructor
  · exact fun h => h.1
  · exact fun h => ⟨h, fun h' => absurd h' hp⟩

/-- A defendant Crown that acknowledges service and defends in time can
never suffer default judgment (Part 12 alone gives this). -/
theorem diligent_crown_safe (p : Proceedings) (c : Part12.Claim) (a d : Date)
    (ha : c.aosFiledOn = some a) (ha' : a.num ≤ c.aosDeadline.num)
    (hd : c.defenceFiledOn = some d) (hd' : d.num ≤ c.defenceDeadline.num)
    (r : Part12.CrownRequest) : ∀ t, ¬ mayEnterDefaultOnRequest p c t r :=
  fun t h => Part12.Claim.diligent_defendant_safe c a d ha ha' hd hd' t h.1

/-- The r 24.4(2) flag in `Part24.Application`, read off r 66.1(2)(c). -/
def crownFlag (p : Proceedings) : Bool := p == .againstCrown

/-- r 24.4(2) with r 66.1(2)(c): in civil proceedings against the Crown a
claimant cannot apply for summary judgment on or before the last day for the
Crown's defence, even with permission. -/
theorem no_early_summary_judgment_against_crown (a : Part24.Application)
    (hk : a.crownProceedings = crownFlag .againstCrown) (hc : a.applicant = .claimant)
    (ht : a.madeOn.num ≤ a.crownDefenceDeadline.num) : ¬ a.mayApply :=
  Part24.Application.crown_no_early_application a hc hk ht

/-- In proceedings *by* the Crown the r 24.4(2) restriction does not apply. -/
theorem crown_claimant_no_r24_4_2 : crownFlag .byCrown = false := rfl

/-! ## Examples -/

section Examples

private def ymd := Date.ofYMD

/-- For a s 27 application listed for Monday 18 January 2027, notice must be
served on the Crown and the person restrained by Sunday 10 January. -/
private def s27 (c p : Date) : Section27Application :=
  ⟨Calendar.englandWales, true, true, true, false, false, some c, some p, ymd 2027 1 18⟩

example : (s27 (ymd 2027 1 10) (ymd 2027 1 8)).ok := by decide
example : ¬ (s27 (ymd 2027 1 11) (ymd 2027 1 8)).ok := by decide

/-- A taxpayer sued by HMRC (a department) for unpaid VAT cannot set off a
repayment claim, even with the court's permission. -/
example : ¬ (⟨true, true, true, true, .department true, true⟩ : CrossClaim).mayRaise := by decide

/-- A contractor sued by a department over a building contract may
counterclaim on that contract without permission. -/
example : (⟨true, false, true, false, .department true, false⟩ : CrossClaim).mayRaise := by decide

/-- But a counterclaim against the Attorney-General needs permission. -/
example : ¬ (⟨false, false, true, false, .attorneyGeneral, false⟩ : CrossClaim).mayRaise := by
  decide

end Examples

end Part66
end CPR
