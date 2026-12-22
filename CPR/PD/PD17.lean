import CPR.Part17.Main
import CPR.Part22.Main

/-!
# Practice Direction 17: Amendments to statements of case

Supplements CPR Part 17.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part17/pd_part17>,
page "Updated: Thursday, 6 April 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para          | Subject                                                 | Status |
|---------------|---------------------------------------------------------|--------|
| (unnumbered)  | Costs of an amendment                                   | structural |
| 1.1           | Hearing, or no hearing under r 23.8                     | structural |
| 1.2           | Documents filed with the application                    | formalised |
| 1.3           | Filing the amended statement within 14 days             | formalised |
| 1.4           | Statement of truth                                      | formalised (linked to r 22.1(2)) |
| 1.5           | Service of the order and amended statement              | formalised |
| 2.1           | Endorsement                                             | formalised (linked to r 17.1) |
| 2.2–2.3       | Showing the original text                               | structural |
| 2.4           | Order of colours                                        | formalised |

Counts: 6 formalised, 0 partial, 3 structural, 0 omitted.

## Source check

The rules cited (rr 17.1(1), 17.1(2)(a), 23.8; Parts 19 and 22) are current
on legislation.gov.uk to 14 December 2026, and the references to them are
correct. Points in the text:

* [QA pd17-para2-4-pd19a] The note after para 2.4 reads "(For information
  about changes to parties see Part 19 and Practice Direction 19A.)".
  Practice Direction 19A is headed "Derivative Claims" and its four
  paragraphs concern only derivative claims (`CPR/PD/PD19A.lean`). Changes
  of parties are in Section I of Part 19 (rr 19.2 to 19.7).
* The paragraph on costs that opens the practice direction has no number
  and no heading. It stands between the contents
  table and the heading "Applications to amend where the permission of the
  court is required". The contents table lists the two headings of the
  practice direction, that heading and "General" (before para 2.1), and
  gives no paragraph numbers.
-/

namespace CPR
namespace PD17

open Date Part02 Part17

/-- The unnumbered first paragraph: the party applying for an amendment will
usually be responsible for the costs of and arising from it. -/
def usuallyPaysCosts : Bool := true

/-! ## Paras 1.2–1.5: applications where permission is required -/

/-- Para 1.2: what the applicant files with the court. -/
structure ApplicationFiling where
  /-- (1) the application notice. -/
  notice : Bool
  /-- (2) a copy of the statement of case with the proposed amendments. -/
  draftAmended : Bool
  deriving DecidableEq, Repr

def ApplicationFiling.complete (f : ApplicationFiling) : Bool := f.notice && f.draftAmended

/-- Para 1.3: the period, in days, for filing the amended statement of case
after the order: 14, or the period the court directs. -/
def filingPeriod (directed : Option Nat) : Nat := directed.getD 14

/-- Para 1.3: the amended statement of case is filed in time. -/
abbrev filedInTime (cal : Calendar) (orderDate filed : Date) (directed : Option Nat) : Prop :=
  withinDaysAfter cal (filingPeriod directed) orderDate filed

/-- Para 1.3 with r 2.8: without a direction, the last day is 14 days after the
order. -/
theorem filedInTime_default_iff (cal : Calendar) (o f : Date) :
    filedInTime cal o f none ↔ o.num ≤ f.num ∧ f.num ≤ o.num + 14 :=
  withinDaysAfter_long cal (by decide) o f

/-- An order made on Friday 5 March 2027: the amended statement must be filed
by Friday 19 March. -/
example : filedInTime Calendar.englandWales (ofYMD 2027 3 5) (ofYMD 2027 3 19) none ∧
    ¬ filedInTime Calendar.englandWales (ofYMD 2027 3 5) (ofYMD 2027 3 22) none := by decide

/-- Para 1.4 restates r 22.1(2): the amended statement is verified unless the
court orders otherwise. -/
theorem verification_as_rule (courtOrdersOtherwise : Bool) :
    Part22.amendmentsMustBeVerified courtOrdersOtherwise = !courtOrdersOtherwise := rfl

/-- Para 1.5: the order and the amended statement are served on every party,
unless the court orders otherwise. -/
def serviceRequired (courtOrdersOtherwise : Bool) : Bool := !courtOrdersOtherwise

/-! ## Para 2.1: endorsement -/

/-- Para 2.1: the endorsement on the amended statement of case. -/
inductive Endorsement
  /-- 2.1(1): "Amended ... by Order of [Master/District Judge/Legal Adviser]
  dated ...". -/
  | byOrder
  /-- 2.1(2): "Amended ... under CPR [rule 17.1(1) or (2)(a)] dated ...". -/
  | underRule17_1
  deriving DecidableEq, Repr

/-- Para 2.1: the endorsement follows from whether permission was required
(r 17.1). -/
def endorsement (a : Amendment) : Endorsement :=
  if a.permissionRequired then .byOrder else .underRule17_1

/-- An amendment before service is endorsed "under CPR rule 17.1(1)". -/
theorem before_service_endorsement (a : Amendment) (h : a.served = false) :
    endorsement a = .underRule17_1 := by
  simp [endorsement, Amendment.permissionRequired, h]

/-- An amendment after service changing the parties is endorsed "by
Order" (r 17.1(3) requires an application to the court). -/
theorem party_change_endorsement (a : Amendment) (hs : a.served = true)
    (hd : a.givesEffectToDiscontinuance = false) (hc : a.changesParties = true) :
    endorsement a = .byOrder := by
  simp [endorsement, Amendment.permissionRequired, hs, hd, hc]

/-! ## Paras 2.2–2.4: showing amendments -/

/-- Para 2.2: how amendments are shown, if the court so directs. -/
inductive Display
  /-- The amended form need not show the original text. -/
  | cleanCopy
  /-- 2.2(1), 2.3: coloured amendments, deletions struck through and new
  text inserted or underlined in the same colour. -/
  | coloured
  /-- 2.2(2): a numerical code in a monochrome document. -/
  | numericalCode
  deriving DecidableEq, Repr

/-- Para 2.4: the colour for the `n`-th successive amendment (n ≥ 1): red,
green, violet, yellow. The practice direction gives no colour after the
fourth. -/
def colour : Nat → Option String
  | 1 => some "red"
  | 2 => some "green"
  | 3 => some "violet"
  | 4 => some "yellow"
  | _ => none

example : colour 1 = some "red" ∧ colour 3 = some "violet" ∧ colour 5 = none := by decide

end PD17
end CPR
