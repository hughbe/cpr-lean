import CPR.Part15.Defence

/-!
# CPR Part 11: disputing the court's jurisdiction

Part 11 consists of a single rule, r 11. Paragraphs (1) to (9) are in force;
paragraph (10) is omitted.

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/11>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part11>
(page "Updated: Monday, 30 January 2017").

| Rule | Subject | Status |
|---|---|---|
| r 11(1) | Application for a declaration of no jurisdiction / non-exercise | formalised (`Ground`, `Application`) |
| r 11(2) | Acknowledgment must be filed first | formalised (`Dispute.properlyMade`) |
| r 11(3) | Acknowledging does not waive the right to dispute | formalised (`aos_alone_does_not_accept`) |
| r 11(4) | 14 days after filing the acknowledgment; evidence | formalised |
| r 11(5) | Failure to apply in time treated as acceptance of jurisdiction | formalised |
| r 11(6) | Further provision with a declaration | structural (`FurtherProvision`) |
| r 11(7) | No declaration: acknowledgment lapses, further acknowledgment, directions | formalised |
| r 11(8) | Further acknowledgment treated as acceptance of jurisdiction | formalised |
| r 11(9) | Evidence with application; no defence needed before hearing | formalised (`defenceTime`) |
| r 11(10) | — | revoked (omitted by S.I. 2001/4015, r 12(e), from 25 March 2002) |

## Source check

On 14 Dec 2026 <https://www.legislation.gov.uk/uksi/1998/3132/part/11> was
"up to date with all changes known to be in force on or before 14 December
2026". The page's "outstanding changes" box listed only the insertion of
rr 77.1A(c) and 77.2A by S.I. 2026/97, which do not affect Part 11. That text
and the justice.gov.uk text have no differences of substance. The latest
amendments to r 11 are S.I. 2001/4015 (r 11(4)(a), (5), (9), (10)) and
S.I. 2005/2292 (r 11(7)(c)), and both are already in the justice.gov.uk text.
-/

namespace CPR
namespace Part11

open Date Part02 Part07

/-! ## r 11(1)–(4): the application -/

/-- r 11(1): the two things a defendant may seek to argue. -/
inductive Ground
  /-- r 11(1)(a): the court has no jurisdiction to try the claim. -/
  | noJurisdiction
  /-- r 11(1)(b): the court should not exercise its jurisdiction (e.g.
  *forum non conveniens*). -/
  | shouldNotExercise
  deriving DecidableEq, Repr

/-- An application under r 11(1). -/
structure Application where
  ground : Ground
  madeOn : Date
  /-- r 11(4)(b), r 11(9): supported by written evidence, filed and served
  with the application notice. -/
  supportedByEvidence : Bool
  deriving Repr

/-- r 11(7): the court's decision on the application. -/
inductive Outcome
  /-- Not yet heard. -/
  | pending
  /-- r 11(6): a declaration that the court has no jurisdiction or will not
  exercise it. -/
  | declaration
  /-- r 11(7): no declaration made, on `decidedOn`; `directedDays` is any
  period the court directs under r 11(7)(b) in place of 14 days. -/
  | noDeclaration (decidedOn : Date) (directedDays : Option Nat)
  deriving DecidableEq, Repr

/-- The jurisdiction dispute in a claim. -/
structure Dispute where
  cal : Calendar
  /-- r 11(2): when the defendant filed an acknowledgment of service. -/
  aosFiledOn : Option Date
  /-- The r 11(1) application, if one has been (or is ever) made. -/
  application : Option Application
  outcome : Outcome
  /-- r 11(7)(b): when (if ever) a further acknowledgment was filed. -/
  furtherAosFiledOn : Option Date

/-- r 11(4)(a): the last day for the application: 14 days after filing the
acknowledgment (r 2.8: clear days, so the 14th day after). -/
def applicationLastDay (aos : Date) : Date := aos + 14

/-- r 11(4)(a): an application made on `d` is "within 14 days after filing an
acknowledgment of service" filed on `aos`. -/
abbrev applicationInTime (cal : Calendar) (aos d : Date) : Prop :=
  withinDaysAfter cal 14 aos d

/-- r 11(4)(a) read with r 2.8: in time iff on or after the acknowledgment
and no later than 14 days after it. -/
theorem applicationInTime_iff (cal : Calendar) (aos d : Date) :
    applicationInTime cal aos d ↔ aos.num ≤ d.num ∧ d.num ≤ (applicationLastDay aos).num := by
  rw [applicationInTime, withinDaysAfter_long cal (by decide)]
  simp [applicationLastDay]

namespace Dispute

/-- r 11(4)(a): the defendant has made the application within the period. -/
abbrev appliedInTime (d : Dispute) : Prop :=
  match d.aosFiledOn, d.application with
  | some aos, some a => applicationInTime d.cal aos a.madeOn
  | _, _ => False

instance (d : Dispute) : Decidable d.appliedInTime := by
  unfold appliedInTime; split <;> infer_instance

/-- r 11(2), (4): the application is properly made: an acknowledgment was
filed first, it is in time, and it is supported by evidence.

Modelling choice: "must first file an acknowledgment of service" is read as
filing on or before the day of the application. -/
abbrev properlyMade (d : Dispute) : Prop :=
  d.appliedInTime ∧ d.application.any (·.supportedByEvidence) = true

/-- r 11(5): judged on day `t`, the defendant is treated as having accepted
that the court has jurisdiction to try the claim: it filed an acknowledgment,
the r 11(4) period has run out by `t`, and no application was made within it.

Modelling choice: r 11(5) speaks of "such an application within the period
specified in paragraph (4)", so the model tests timing only. An in-time application
that lacks evidence (r 11(4)(b)) is defective but is still an application
within the period; what follows from the defect is for the court (r 3.10). -/
abbrev acceptsUnderR11_5 (d : Dispute) (t : Date) : Prop :=
  match d.aosFiledOn with
  | some aos => (applicationLastDay aos).num < t.num ∧ ¬ d.appliedInTime
  | none => False

instance (d : Dispute) (t : Date) : Decidable (d.acceptsUnderR11_5 t) := by
  unfold acceptsUnderR11_5; split <;> infer_instance

/-- r 11(7)(b): the last day for a further acknowledgment after the court
declines to make a declaration: 14 days after the decision, or the period the
court directs.

Modelling choice: r 11(7)(b) says only "within 14 days"; the model counts
from the day of the court's decision on the application. -/
def furtherAosLastDay (decidedOn : Date) (directedDays : Option Nat) : Date :=
  decidedOn + directedDays.getD 14

/-- r 11(8): the defendant has filed a further acknowledgment in accordance
with r 11(7)(b) and is treated as accepting jurisdiction. -/
abbrev acceptsUnderR11_8 (d : Dispute) : Prop :=
  match d.outcome, d.furtherAosFiledOn with
  | .noDeclaration dec days, some f => dec.num ≤ f.num ∧ f.num ≤ (furtherAosLastDay dec days).num
  | _, _ => False

instance (d : Dispute) : Decidable d.acceptsUnderR11_8 := by
  unfold acceptsUnderR11_8; split <;> infer_instance

/-- The defendant is treated as having accepted jurisdiction (r 11(5) or
r 11(8)) as at day `t`. -/
abbrev treatedAsAcceptingJurisdiction (d : Dispute) (t : Date) : Prop :=
  d.acceptsUnderR11_5 t ∨ d.acceptsUnderR11_8

/-- r 11(7)(a): the original acknowledgment ceases to have effect once the
court decides not to make a declaration. -/
def originalAosEffective (d : Dispute) : Bool :=
  d.aosFiledOn.isSome &&
    match d.outcome with
    | .noDeclaration _ _ => false
    | _ => true

/-! ### Main results -/

/-- **r 11(5)**: a defendant who files an acknowledgment of service and makes
no application at all is, once the 14 days have passed, treated as having
accepted that the court has jurisdiction. -/
theorem aos_without_application_accepts (d : Dispute) (aos t : Date)
    (ha : d.aosFiledOn = some aos) (hn : d.application = none)
    (ht : aos.num + 14 < t.num) : d.treatedAsAcceptingJurisdiction t := by
  left
  simp only [acceptsUnderR11_5, ha, appliedInTime, hn, applicationLastDay, add_num]
  exact ⟨ht, id⟩

/-- **r 11(5)**: the same where the only application is made after the
period: a late application does not stop the deemed acceptance. -/
theorem late_application_accepts (d : Dispute) (aos t : Date) (a : Application)
    (ha : d.aosFiledOn = some aos) (happ : d.application = some a)
    (hlate : aos.num + 14 < a.madeOn.num) (ht : aos.num + 14 < t.num) :
    d.treatedAsAcceptingJurisdiction t := by
  left
  simp only [acceptsUnderR11_5, ha, appliedInTime, happ, applicationLastDay, add_num]
  refine ⟨ht, ?_⟩
  rw [applicationInTime_iff]
  simp [applicationLastDay]
  omega

/-- The general form: acknowledgment filed and no application within the
r 11(4) period, judged after the period. -/
theorem no_application_in_period_accepts (d : Dispute) (aos t : Date)
    (ha : d.aosFiledOn = some aos) (hno : ¬ d.appliedInTime)
    (ht : (applicationLastDay aos).num < t.num) : d.treatedAsAcceptingJurisdiction t := by
  left
  simp only [acceptsUnderR11_5, ha]
  exact ⟨ht, hno⟩

/-- **r 11(3)**: filing an acknowledgment does not by itself take away the
right to dispute jurisdiction: during the 14-day period there is no deemed
acceptance under r 11(5). -/
theorem aos_alone_does_not_accept (d : Dispute) (aos t : Date)
    (ha : d.aosFiledOn = some aos) (ht : t.num ≤ aos.num + 14) : ¬ d.acceptsUnderR11_5 t := by
  simp only [acceptsUnderR11_5, ha, applicationLastDay, add_num]
  omega

/-- An application within the period is never treated as an acceptance under
r 11(5). -/
theorem in_time_application_not_accepting (d : Dispute) (t : Date)
    (h : d.appliedInTime) : ¬ d.acceptsUnderR11_5 t := by
  unfold acceptsUnderR11_5
  split
  · exact fun ⟨_, h'⟩ => h' h
  · exact id

/-- **r 11(2)**: without an acknowledgment of service there can be no
properly made application. -/
theorem no_application_without_aos (d : Dispute) (h : d.aosFiledOn = none) :
    ¬ d.properlyMade := by
  rintro ⟨hin, -⟩
  simp only [appliedInTime, h] at hin

/-- r 11(5) does not apply to a defendant who never acknowledges service
(such a defendant risks default judgment instead, r 10.2). -/
theorem no_deemed_acceptance_without_aos (d : Dispute) (t : Date)
    (h : d.aosFiledOn = none) : ¬ d.acceptsUnderR11_5 t := by
  simp [acceptsUnderR11_5, h]

/-- **r 11(8)**: after the court declines a declaration, a further
acknowledgment filed within 14 days (no other period directed) is an
acceptance of jurisdiction. -/
theorem further_aos_accepts (d : Dispute) (dec f t : Date)
    (ho : d.outcome = .noDeclaration dec none) (hf : d.furtherAosFiledOn = some f)
    (h1 : dec.num ≤ f.num) (h2 : f.num ≤ dec.num + 14) :
    d.treatedAsAcceptingJurisdiction t := by
  right
  simp only [acceptsUnderR11_8, ho, hf, furtherAosLastDay, Option.getD_none, add_num]
  exact ⟨h1, h2⟩

/-- **r 11(7)(a)**: if the court makes no declaration the original
acknowledgment ceases to have effect. -/
theorem no_declaration_aos_lapses (d : Dispute) (dec : Date) (n : Option Nat)
    (ho : d.outcome = .noDeclaration dec n) : d.originalAosEffective = false := by
  simp [originalAosEffective, ho]

end Dispute

/-! ## r 11(6): further provision with a declaration -/

/-- r 11(6): the further provision an order containing a declaration may
make ("including", so the list is not closed). Structural. -/
structure FurtherProvision where
  setAsideClaimForm : Bool          -- (a)
  setAsideService : Bool            -- (b)
  /-- (c) discharging any order made before the claim was commenced or the
  claim form served. -/
  dischargePriorOrder : Bool
  stay : Bool                       -- (d)
  /-- Other provision (the list is inclusive). -/
  other : Bool
  deriving Repr

/-- r 11(6): further provision may be made in an order containing a
declaration.

Modelling choice: r 11(6) says only that an order containing a declaration
"may also make further provision". It is read here as the sole source of
the listed kinds of provision on a Part 11 application; the rule does not
say that the court's other powers (for example the general power to stay
under r 3.1(2)) are excluded where no declaration is made. -/
abbrev mayMakeFurtherProvision (o : Outcome) (p : FurtherProvision) : Prop :=
  o = .declaration ∨
    (p.setAsideClaimForm = false ∧ p.setAsideService = false ∧ p.dischargePriorOrder = false
      ∧ p.stay = false ∧ p.other = false)

/-! ## Effect on the defence period (r 11(7)(c), r 11(9), r 15.4(2)) -/

/-- When the defence is due. -/
inductive DefenceTime
  /-- The ordinary r 15.4 deadline. -/
  | rule15_4 (lastDay : Date)
  /-- r 11(9)(a): no defence need be filed before the hearing of the
  application. -/
  | notBeforeHearing
  /-- r 11(7)(c): as the court directs, if a further acknowledgment is filed. -/
  | asDirected
  /-- After a declaration the court will not try the claim (r 11(6)); no
  defence is called for. -/
  | notRequired
  deriving DecidableEq, Repr

/-- r 11(9)(a), r 11(7)(c): when a defence is due in a Part 7 claim, given
the ordinary r 15.4 deadline `rule15Deadline`.

Modelling choice: r 11(9) applies whenever the defendant "makes an
application under this rule", so it is applied to any application, in time
or not. -/
def defenceTime (d : Dispute) (rule15Deadline : Date) : DefenceTime :=
  match d.application, d.outcome with
  | none, _ => .rule15_4 rule15Deadline
  | some _, .pending => .notBeforeHearing
  | some _, .noDeclaration _ _ => .asDirected
  | some _, .declaration => .notRequired

/-- r 11(9)(a): while the application is pending, the r 15.4 deadline does
not apply: the defendant need not file a defence before the hearing. -/
theorem pending_application_suspends_defence (d : Dispute) (dl : Date) (a : Application)
    (ha : d.application = some a) (ho : d.outcome = .pending) :
    defenceTime d dl = .notBeforeHearing := by
  simp [defenceTime, ha, ho]

/-- With no application the ordinary r 15.4 period applies, so acknowledging
service with a view to disputing jurisdiction but never applying leaves the
defendant with the usual 28 days from service of the particulars. -/
theorem no_application_ordinary_period (d : Dispute) (cf : Date) (p : Particulars)
    (ext : Part15.Extension) (h : d.application = none) :
    defenceTime d (Part15.deadline cf p true ext) = .rule15_4 (Part15.deadline cf p true ext) := by
  simp [defenceTime, h]

/-! ## Examples -/

/-- Where the acknowledgment is filed on Monday 3 March 2025, the application
must be made by 17 March. -/
def example1 : Dispute where
  cal := Calendar.englandWales
  aosFiledOn := some (ofYMD 2025 3 3)
  application := some ⟨.shouldNotExercise, ofYMD 2025 3 17, true⟩
  outcome := .pending
  furtherAosFiledOn := none

example : applicationLastDay (ofYMD 2025 3 3) = ofYMD 2025 3 17 := by decide
example : example1.properlyMade := by decide
example : ¬ example1.treatedAsAcceptingJurisdiction (ofYMD 2025 4 1) := by decide
example : defenceTime example1 (ofYMD 2025 3 31) = .notBeforeHearing := by decide

/-- Where the application is one day late (18 March), the defendant is treated
as accepting jurisdiction from 18 March. -/
def example2 : Dispute :=
  { example1 with application := some ⟨.noJurisdiction, ofYMD 2025 3 18, true⟩ }

example : ¬ example2.appliedInTime := by decide
example : ¬ example2.treatedAsAcceptingJurisdiction (ofYMD 2025 3 17) := by decide
example : example2.treatedAsAcceptingJurisdiction (ofYMD 2025 3 18) := by decide

/-- The court declines a declaration on 2 June 2025 and the defendant files a
further acknowledgment on 13 June. The defendant is treated as accepting
jurisdiction (r 11(8)). -/
def example3 : Dispute :=
  { example1 with outcome := .noDeclaration (ofYMD 2025 6 2) none,
                  furtherAosFiledOn := some (ofYMD 2025 6 13) }

example : example3.treatedAsAcceptingJurisdiction (ofYMD 2025 6 13) := by decide
example : example3.originalAosEffective = false := by decide

end Part11
end CPR
