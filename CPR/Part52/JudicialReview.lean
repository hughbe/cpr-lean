import CPR.Part02.Time

/-!
# CPR Part 52, Section III: judicial review appeals, planning statutory
review appeals and appeals from the Employment Appeal Tribunal
(rr 52.8–52.11)

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/52>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part52>,
page "Updated: Sunday, 1 October 2023". The rule-status table for the whole
Part is in `CPR/Part52/Main.lean`. This file type-checks on its own and
shares no definitions with the other Part 52 files (names are kept distinct
so the files can be imported together).

Each rule here sets a 7-day limit running "of" a decision or of service of
an order; as explained in `Main.lean`, "within 7 days of" is read as
"within 7 days after" (`Part02.withinDaysAfter`).
-/

namespace CPR
namespace Part52

open Date Part02


/-- How the High Court refused permission to apply for judicial review
(r 52.8) or planning statutory review (r 52.10). -/
inductive HCRefusalKind
  /-- Refused at a hearing (rr 52.8(1), 52.10(1)). -/
  | atHearing
  /-- r 52.8(2), first limb: JR of a decision of the Upper Tribunal, refused
  on the papers. -/
  | papersUpperTribunalDecision
  /-- Refused on the papers and recorded totally without merit under
  r 23.12 (rr 52.8(2), 52.10(2)). -/
  | papersTWM
  /-- Any other paper refusal (the remedy is renewal in the High Court, not
  an appeal). -/
  | papersOther
  deriving DecidableEq, Repr

/-- A refusal by the High Court of permission to apply for judicial review
(r 52.8) or planning statutory review (r 52.10). -/
structure HCRefusal where
  kind : HCRefusalKind
  /-- Planning statutory review (r 52.10) rather than judicial review (r 52.8). -/
  planning : Bool
  decisionDate : Date
  /-- Date of service of the order refusing permission. -/
  orderServed : Date
  /-- r 52.8(1): an appeal is precluded by s 18(1) Senior Courts Act 1981. -/
  precludedBySCA18 : Bool
  deriving Repr

namespace HCRefusal

/-- rr 52.8(1)–(2), 52.10(1)–(2): an application for permission to appeal
may be made to the Court of Appeal. The Upper Tribunal limb exists only for
judicial review; the s 18(1) preclusion is stated only in r 52.8(1). -/
abbrev mayApplyToCA (r : HCRefusal) : Prop :=
  (r.kind = .atHearing ∧ (r.planning = false → r.precludedBySCA18 = false))
  ∨ (r.kind = .papersUpperTribunalDecision ∧ r.planning = false)
  ∨ r.kind = .papersTWM

/-- rr 52.8(3)–(4), 52.10(3)–(4): time runs from the decision (refusal at a
hearing) or from service of the order (refusal on the papers). -/
def clockStart (r : HCRefusal) : Date :=
  if r.kind = .atHearing then r.decisionDate else r.orderServed

/-- The 7-day limit of rr 52.8(3)–(4), 52.10(3)–(4). -/
abbrev inTime (cal : Calendar) (r : HCRefusal) (applied : Date) : Prop :=
  withinDaysAfter cal 7 r.clockStart applied

theorem inTime_iff (cal : Calendar) (r : HCRefusal) (applied : Date) :
    r.inTime cal applied ↔ r.clockStart.num ≤ applied.num ∧ applied.num ≤ r.clockStart.num + 7 :=
  withinDaysAfter_long cal (by decide) _ _

/-- An ordinary paper refusal (not of an Upper Tribunal decision, not
certified TWM) gives no route to the Court of Appeal under Part 52. -/
theorem papersOther_no_route (r : HCRefusal) (h : r.kind = .papersOther) : ¬ r.mayApplyToCA := by
  rintro (⟨h', -⟩ | ⟨h', -⟩ | h') <;> simp_all

/-- Where s 18(1) SCA 1981 precludes an appeal, a judicial review refused at
a hearing cannot go to the Court of Appeal. -/
theorem precluded_no_route (r : HCRefusal) (hk : r.kind = .atHearing) (hp : r.planning = false)
    (hs : r.precludedBySCA18 = true) : ¬ r.mayApplyToCA := by
  rintro (⟨-, h⟩ | ⟨h, -⟩ | h)
  · simp_all
  · simp_all
  · simp_all

end HCRefusal

/-- rr 52.8(5)–(6), 52.10(5)–(6): if the Court of Appeal, instead of giving
permission to appeal, gives permission to apply for judicial review or
planning statutory review, the case proceeds in the High Court unless the
Court of Appeal orders otherwise. -/
def proceedsInHighCourt (caOrdersOtherwise : Bool) : Bool := !caOrdersOtherwise

/-- Where JR permission is refused at a hearing on Monday 2 December 2024,
the application to the Court of Appeal is due by Monday 9 December 2024. -/
example : HCRefusal.inTime Calendar.englandWales
    ⟨.atHearing, false, Date.ofYMD 2024 12 2, Date.ofYMD 2024 12 4, false⟩
    (Date.ofYMD 2024 12 9) := by decide
example : ¬ HCRefusal.inTime Calendar.englandWales
    ⟨.atHearing, false, Date.ofYMD 2024 12 2, Date.ofYMD 2024 12 4, false⟩
    (Date.ofYMD 2024 12 10) := by decide
/-- If instead it was refused on the papers as totally without merit and the
order was served on Wednesday 4 December, the last day is Wednesday
11 December. -/
example : HCRefusal.inTime Calendar.englandWales
    ⟨.papersTWM, false, Date.ofYMD 2024 12 2, Date.ofYMD 2024 12 4, false⟩
    (Date.ofYMD 2024 12 11) := by decide

/-- r 52.9: a refusal by the Upper Tribunal of permission to bring judicial
review proceedings. -/
structure UTRefusal where
  /-- (1) refused at a hearing; otherwise (2) determined on the papers. -/
  jrRefusedAtHearing : Bool
  /-- (2) recorded as totally without merit. -/
  recordedTWM : Bool
  /-- The Upper Tribunal has refused permission to appeal to the CA. -/
  permissionToAppealRefused : Bool
  /-- The refusal of permission to appeal was made at a hearing (r 52.9(3)(a))
  rather than on the papers (r 52.9(3)(b)). -/
  ptaRefusedAtHearing : Bool
  ptaRefusalDate : Date
  ptaOrderServed : Date
  deriving Repr

namespace UTRefusal

/-- r 52.9(1)–(2). -/
abbrev mayApplyToCA (r : UTRefusal) : Prop :=
  r.permissionToAppealRefused = true ∧ (r.jrRefusedAtHearing = true ∨ r.recordedTWM = true)

/-- r 52.9(3): time runs from the decision refusing permission to appeal if
made at a hearing, otherwise from service of the order. -/
def clockStart (r : UTRefusal) : Date :=
  if r.ptaRefusedAtHearing then r.ptaRefusalDate else r.ptaOrderServed

abbrev inTime (cal : Calendar) (r : UTRefusal) (applied : Date) : Prop :=
  withinDaysAfter cal 7 r.clockStart applied

/-- The Upper Tribunal must first have refused permission to appeal. -/
theorem needs_UT_refusal (r : UTRefusal) (h : r.permissionToAppealRefused = false) :
    ¬ r.mayApplyToCA := fun ⟨h', _⟩ => by simp_all

end UTRefusal

/-- r 52.11(1): what happened in the Employment Appeal Tribunal. -/
inductive EATTrigger
  /-- (a) notice under r 3(7) EAT Rules 1993 given and an order made under
  r 3(7ZA). -/
  | rule37NoticeAnd7ZAOrder (noticeServed : Date)
  /-- (b) a direction under r 3(10) that no further action be taken. -/
  | rule310Direction (directionDate : Date)
  deriving DecidableEq, Repr

/-- r 52.11(2): time runs from service of the r 3(7) notice or from the
r 3(10) direction, as the case may be. -/
def EATTrigger.clockStart : EATTrigger → Date
  | .rule37NoticeAnd7ZAOrder d => d
  | .rule310Direction d => d

abbrev EATTrigger.inTime (cal : Calendar) (t : EATTrigger) (applied : Date) : Prop :=
  withinDaysAfter cal 7 t.clockStart applied

/-- r 52.11(3): the Court of Appeal may, instead of giving permission, direct
that the EAT notice or direction be of no effect, but only if the permission
test is met.

[QA r52-11-3] r 52.11(3) ends "but such a direction shall not be given unless
the test for the grant of permission to appeal under rule 52.6(2) is met".
r 52.6(2) states no test: it lets an order giving permission "limit the
issues to be heard" and "be made subject to conditions"
(`r52_6_paragraphStatesTest`, `r52_6_2_states_no_test`). The test is in
r 52.6(1) ("permission to appeal may be given only where— (a) the court
considers that the appeal would have a real prospect of success; or
(b) there is some other compelling reason for the appeal to be heard"). The
reference has been to r 52.6(2) since S.I. 2016/788, Sch, as made.

Modelling choice: the r 52.6(1) test is used. -/
abbrev mayDirectNoEffect (realProspect otherCompellingReason : Bool) : Prop :=
  realProspect = true ∨ otherCompellingReason = true

theorem noEffect_needs_test : ¬ mayDirectNoEffect false false := by decide

/-- Which paragraphs of r 52.6 state a test for permission to appeal:
(1) does; (2) only allows issues to be limited and conditions imposed. -/
def r52_6_paragraphStatesTest : Nat → Bool
  | 1 => true
  | _ => false

/-- **r 52.11(3)** [QA r52-11-3]: the paragraph it names, r 52.6(2), states
no test; the only test in r 52.6 is in paragraph (1). -/
theorem r52_6_2_states_no_test :
    r52_6_paragraphStatesTest 2 = false ∧ r52_6_paragraphStatesTest 1 = true := ⟨rfl, rfl⟩

end Part52
end CPR
