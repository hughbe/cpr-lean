import CPR.Part83.Main
import CPR.Part83.Writs

/-!
# Practice Direction 83: Writs and Warrants – General Provisions

Supplements CPR Part 83.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-83-writs-and-warrants-general-provisions/37-practice-direction-83-writs-and-warrants-general-provisions>,
page "Updated: Saturday, 1 October 2022", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026),
through `CPR/Part83/Main.lean` and `CPR/Part83/Writs.lean`, and Schedule 7 to
the Courts Act 2003 from its legislation.gov.uk text.

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| 1       | Part 83 read with Part 84 and the TCG Regulations 2013        | structural |
| 2       | Notice of extension under r 83.3(7)(b): Form 71               | formalised |
| 2A      | Notice of eviction under r 83.8A: Forms N54 and N54A          | formalised |
| 3.1–3.3 | Forms of writs of control, delivery and possession            | formalised |
| 4.1–4.2 | r 83.12 sales: writs to which it applies; Courts Act 2003 Sch 7 | formalised |
| 5.1–5.3 | Writs of possession: Forms PF92, MO92B, MO92C                 | formalised (linked to r 83.13) |
| 6       | Request for a warrant of control: Form N323                   | formalised |

Counts: 6 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The rules cited (rr 40.14A, 83.1, 83.3, 83.3(7)(b), 83.8A, 83.12, 83.13,
83.15, 83.19) exist on legislation.gov.uk and say what the practice direction
attributes to them. Paragraph 10(3) of Schedule 7 to the Courts Act 2003
(legislation.gov.uk, up to date to 18 Dec 2026) says what para 4.2
attributes to it, with "the notice prescribed by Civil Procedure Rules"
where para 4.2 has "the notice prescribed by these Rules". Points in the
text:

* [QA pd83-contents] The contents table names Section IV "Warrant of
  Control"; the heading in the body reads "Section IV – Warrants". The table
  has "Forms of Writs" where the heading in the body reads "Forms of writs"
  (`Section`).
* [QA pd83-paras5-2-5-3] Paras 5.2 and 5.3 each end "should be in Form …,
  and a completed draft of which form should accompany the application
  notice seeking permission". The relative clause "a completed draft of
  which form" is joined to the main clause by "and" (`possessionForm`).
-/

namespace CPR
namespace PD83

open Date Part83

/-- The Sections of the practice direction.

[QA pd83-contents] The contents table and the body give Section IV different
titles. -/
inductive Section
  | scopeAndInterpretation
  | writsAndWarrants
  | writs
  | warrants
  deriving DecidableEq, Repr

/-! ## Para 1: scope -/

/-- Para 1: for writs and warrants relating to taking control of goods, Part 83
is read with Part 84 and the Taking Control of Goods Regulations 2013. -/
def readWith (p : Process) : List String :=
  if p.isControl then ["CPR Part 84", "Taking Control of Goods Regulations 2013"] else []

/-! ## Paras 2–3 and 6: forms -/

/-- The prescribed forms. -/
inductive Form
  /-- Para 2: notice of extension (r 83.3(7)(b)). -/
  | f71
  /-- Para 2A: notice of eviction (r 83.8A). -/
  | n54
  /-- Para 2A: further notice of eviction. -/
  | n54A
  /-- Para 3.1: writs of control, Forms 53 to 57. -/
  | writOfControl (n : Nat)
  /-- Para 3.2: writs of delivery, Forms 64 and 65. -/
  | writOfDelivery (n : Nat)
  /-- Para 3.3: writs of possession, Forms 66 and 66A. -/
  | f66
  | f66A
  /-- Para 5.1: application for a writ of possession on a transferred County
  Court judgment. -/
  | pf92
  /-- Para 5.2: order for permission against trespassers after 3 months. -/
  | mo92B
  /-- Para 5.3: order for permission to enforce a s 33D Immigration Act 2014
  notice. -/
  | mo92C
  /-- Para 6: request for a warrant of control. -/
  | n323
  deriving DecidableEq, Repr

/-- Paras 3.1–3.3 and 6: whether a form is one prescribed for the process. -/
def Form.fitsProcess : Form → Process → Bool
  | .writOfControl n, .writOfControl => decide (53 ≤ n ∧ n ≤ 57)
  | .writOfDelivery n, .writOfDelivery => n == 64 || n == 65
  | .f66, .writOfPossession | .f66A, .writOfPossession => true
  | .n323, .warrantOfControl => true
  | _, _ => false

theorem form60_not_control : (Form.writOfControl 60).fitsProcess .writOfControl = false := rfl

/-- Para 2 with r 83.3(7)(b): the notice of extension of a writ is in Form 71;
the extension of a warrant is evidenced by endorsement instead. -/
def extensionForm (e : ExtensionEvidence) : Option Form :=
  match e with
  | .sealedNotice => some .f71
  | _ => none

/-- Para 2A: the form of an eviction notice under r 83.8A. -/
def evictionForm (further : Bool) : Form := if further then .n54A else .n54

/-! ## Para 4: sale otherwise than by auction -/

/-- Para 4.1: r 83.12 applies only to writs that do not confer power to use
the Schedule 12 procedure: (a) writs of delivery with no element of taking
control of goods, and (b) ecclesiastical writs. -/
def rule83_12Applies (w : Writ) : Bool :=
  !w.confersTCG &&
    (w.kind == .writOfDelivery || w.kind == .writOfFiFaDeBonisEcclesiasticis
      || w.kind == .writOfSequestrariDeBonisEcclesiasticis)

/-- A writ of control always confers the power to use the procedure, so
r 83.12 never applies to it. -/
theorem control_outside_83_12 (b : Bool) : rule83_12Applies ⟨.writOfControl, b⟩ = false := by
  cases b <;> rfl

/-- r 83.12(6) and (7): whether an execution creditor named in the
enforcement officer's list was served with the application notice not less
than 3 days before the hearing. `none` is a creditor who was not served. -/
def servedInTime (cal : Calendar) (hearing : Date) : Option Date → Bool
  | none => false
  | some d => decide (saleNoticeOk cal hearing d)

/-- Para 4.2 with Sch 7 para 10(3) to the Courts Act 2003: where the person
who seized the goods has notice of other executions, the court does not
consider an application to sell privately until the notice prescribed by the
Rules (r 83.12(6) and (7)) has been given to the other execution
creditors. -/
def mayConsiderPrivateSale (cal : Calendar) (hearing : Date)
    (otherCreditorsServed : List (Option Date)) : Bool :=
  otherCreditorsServed.all (servedInTime cal hearing)

/-- If any other execution creditor has not been served, the court does not
consider the sale. -/
theorem unserved_blocks (cal : Calendar) (h : Date) (l : List (Option Date)) :
    mayConsiderPrivateSale cal h (none :: l) = false := rfl

/-! ## Para 5: writs of possession -/

/-- Paras 5.1–5.3: the form for an application for a writ of possession
(Form PF92) or for the order giving permission to issue one (Forms MO92B and
MO92C). `transferredCountyCourt` is true where the judgment or order is one
of the County Court transferred to the High Court for enforcement. Paras 5.1
and 5.2 deal only with such judgments and orders; para 5.3 deals with a
notice under s 33D of the Immigration Act 2014, which is not a judgment.

[QA pd83-paras5-2-5-3] Paras 5.2 and 5.3 join "a completed draft of which
form should accompany the application notice" to the main clause with
"and". -/
def possessionForm (w : PossessionWrit) (transferredCountyCourt : Bool) : Option Form :=
  if w.immigrationNotice then some .mo92C
  else if !transferredCountyCourt then none
  else if w.againstTrespasser && trespasserNeedsPermission w.orderDate w.issueDate then some .mo92B
  else some .pf92

/-- Para 5.1: the documents filed with Form PF92. -/
structure PF92Filing where
  /-- (a)(i) the County Court judgment or order for possession. -/
  judgment : Bool
  /-- (a)(ii) the order or certificate transferring enforcement. -/
  transferDocument : Bool
  /-- (b) a draft of the writ. -/
  draftWrit : Bool
  deriving DecidableEq, Repr

def PF92Filing.complete (f : PF92Filing) : Bool := f.judgment && f.transferDocument && f.draftWrit

/-- Form PF92 is used only where no permission is needed (para 5.1). -/
theorem pf92_no_permission (w : PossessionWrit) (t : Bool)
    (h : possessionForm w t = some .pf92) :
    w.immigrationNotice = false ∧
      (w.againstTrespasser && trespasserNeedsPermission w.orderDate w.issueDate) = false := by
  unfold possessionForm at h
  cases hi : w.immigrationNotice <;>
    cases hp : (w.againstTrespasser && trespasserNeedsPermission w.orderDate w.issueDate) <;>
    cases t <;> simp_all

/-! ## Dated examples -/

abbrev ymd := Date.ofYMD

abbrev trespass (issue : Date) : PossessionWrit :=
  ⟨false, true, ymd 2027 1 12, issue, true, false, false, false⟩

/-- Paras 5.1 and 5.2: a County Court possession order against trespassers of
Tuesday 12 January 2027, transferred to the High Court. An application on
Monday 12 April 2027 uses Form PF92; one on Tuesday 13 April 2027 needs
permission and the order is drawn in Form MO92B. -/
example : possessionForm (trespass (ymd 2027 4 12)) true = some .pf92 := by decide
example : possessionForm (trespass (ymd 2027 4 13)) true = some .mo92B := by decide
example : (ymd 2027 1 12).weekday = .tuesday ∧ (ymd 2027 4 12).weekday = .monday ∧
    (ymd 2027 4 13).weekday = .tuesday := by decide

/-- Para 5.2 deals only with a judgment or order of the County Court: the
practice direction prescribes no form where the order against trespassers
was made in the High Court. -/
example : possessionForm (trespass (ymd 2027 4 13)) false = none := by decide

/-- Para 4.2: for a hearing on Monday 11 January 2027, the court may consider
the sale if both other execution creditors were served by Tuesday 5 January;
it may not if one was served on Wednesday 6 January. -/
example : mayConsiderPrivateSale Calendar.englandWales (ymd 2027 1 11)
    [some (ymd 2027 1 5), some (ymd 2027 1 4)] = true := by decide
example : mayConsiderPrivateSale Calendar.englandWales (ymd 2027 1 11)
    [some (ymd 2027 1 5), some (ymd 2027 1 6)] = false := by decide
example : (ymd 2027 1 11).weekday = .monday ∧ (ymd 2027 1 5).weekday = .tuesday ∧
    (ymd 2027 1 6).weekday = .wednesday := by decide

end PD83
end CPR
