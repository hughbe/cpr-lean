import CPR.Part40.Main
import CPR.Part06.Service

/-!
# Practice Direction 40E: Reserved Judgments

Supplements CPR Part 40.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part40/pd_part40e>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                      | Status |
|---------|--------------------------------------------------------------|--------|
| 1.1     | Scope: reserved judgments to be handed down in writing       | formalised |
| 1.2     | "Relevant court office" and "working day"                    | formalised |
| 2.1     | Views on the arrangements for handing down                   | structural |
| 2.2     | Paras 2.3–2.9 apply unless the judgment is confidential or sensitive | formalised |
| 2.3     | Draft to legal representatives by 4pm, second working day before | formalised |
| 2.4–2.7 | Confidential supply of the draft to parties and organisations | formalised |
| 2.8     | Breach may be treated as contempt                            | formalised |
| 2.9     | Listing for judgment                                         | structural |
| 3.1     | Corrections to the draft                                     | formalised |
| 4.1     | Duty to seek to agree consequential orders                   | structural |
| 4.2–4.3 | Agreed draft orders: copies and contents; 12 noon on the working day before | formalised |
| 4.4     | Applications for consequential orders: 12 noon on the working day before | formalised |
| 4.5     | Consequential applications: paper in an appeal court, hearing otherwise | formalised |
| 5.1–5.2 | Attendance at handing down; costs of unnecessary attendance  | formalised |

Counts: 11 formalised, 0 partial, 3 structural, 0 omitted.

Times of day are minutes after midnight, as in `CPR.Part06.Instant`.

## Source check

The rules cited in the practice direction (r 52.1(3)(b), "appeal court")
are current on legislation.gov.uk to 14 December 2026, and r 52.1(3)(b)
still defines "appeal court" as the court to which an appeal is made
(excluding the Supreme Court). Para 4.5(a) adopts that meaning.

* [QA pd40e-page-link] The page opens, above the words "This Practice
  Direction supplements CPR Part 40", with a paragraph that consists only of
  the link text "pd_part40d", which points to the page for Practice
  Direction 40D. The left-hand menu also lists Practice Direction 40D as
  "PRACTICE DIRECTION 40D –" with no title.

"Working day" in para 1.2 is any day on which the relevant court office is
open, so the deadlines in paras 2.3, 4.2(b) and 4.4 are counted in court
office days and not under r 2.8. The model takes the opening days as an
input (`isOpen`); the dated examples use the England and Wales business
days.
-/

namespace CPR
namespace PD40E

open Date Calendar Part02 Part06

/-! ## Para 1: scope and interpretation -/

/-- Para 1.1: how the court intends to give a judgment. -/
structure JudgmentKind where
  /-- The judgment is reserved. -/
  reserved : Bool
  /-- The court intends to hand it down in writing. -/
  handedDownInWriting : Bool
  deriving DecidableEq, Repr

/-- Para 1.1: the practice direction applies to reserved judgments the court
intends to hand down in writing. -/
def JudgmentKind.applies (j : JudgmentKind) : Bool := j.reserved && j.handedDownInWriting

/-- An extempore judgment given orally is outside the practice direction. -/
theorem extempore_outside : (JudgmentKind.mk false false).applies = false := rfl

/-- Para 1.2(b): the `k+1`-th working day before `d`, where `isOpen` says
on which days the relevant court office (para 1.2(a)) is open. -/
def workingDayBefore (isOpen : Date → Bool) (k : Nat) (d : Date) : Option Date :=
  findBefore isOpen d k Calendar.defaultFuel

/-- Para 2.3: the second working day before handing down. -/
def secondWorkingDayBefore (isOpen : Date → Bool) (handDown : Date) : Option Date :=
  workingDayBefore isOpen 1 handDown

/-- Paras 4.2(b) and 4.4: the working day before handing down. -/
def workingDayBeforeHandDown (isOpen : Date → Bool) (handDown : Date) : Option Date :=
  workingDayBefore isOpen 0 handDown

/-- 4 p.m. (para 2.3). -/
def fourPm : Nat := 16 * 60

/-- 12 noon (paras 4.2(b), 4.4). -/
def noon : Nat := 12 * 60

/-- A step taken at instant `i` is taken by `minute` on the day `day`, or
on an earlier day. -/
abbrev byTimeOn (day : Option Date) (minute : Nat) (i : Instant) : Prop :=
  ∃ d, day = some d ∧ (i.date.num < d.num ∨ (i.date = d ∧ i.minute ≤ minute))

/-! ## Para 2: the draft judgment -/

/-- Para 2.2: the facts on which the provisions of para 2 depend. -/
structure Circumstances where
  /-- The judge is satisfied that the judgment will attract no special
  degree of confidentiality or sensitivity. -/
  noSpecialConfidentiality : Bool
  /-- The court has directed otherwise. -/
  courtDirectedOtherwise : Bool
  deriving DecidableEq, Repr

/-- Para 2.2: paras 2.3–2.9 apply. -/
def Circumstances.para2Applies (c : Circumstances) : Bool :=
  c.noSpecialConfidentiality && !c.courtDirectedOtherwise

/-- **Para 2.3**: the court provides the draft to the legal representatives
in time if it does so by 4 p.m. on the second working day before handing
down, unless the court directs another time (`otherTime`). -/
abbrev draftInTime (isOpen : Date → Bool) (handDown : Date) (otherTime : Option Instant)
    (i : Instant) : Prop :=
  match otherTime with
  | some t => i.date.num < t.date.num ∨ (i.date = t.date ∧ i.minute ≤ t.minute)
  | none => byTimeOn (secondWorkingDayBefore isOpen handDown) fourPm i

/-- Para 2.4: the conditions on which the draft may be supplied, in
confidence, to the parties themselves. -/
structure Confidentiality where
  /-- (a) neither the draft nor its substance is disclosed to any other
  person or used in the public domain. -/
  notDisclosed : Bool
  /-- (b) no action is taken, other than internally, in response to the
  draft before handing down. -/
  noExternalAction : Bool
  deriving DecidableEq, Repr

/-- Para 2.4 is observed. -/
def Confidentiality.observed (c : Confidentiality) : Bool := c.notDisclosed && c.noExternalAction

/-- Para 2.6: a party that is a partnership, company, government department,
local authority or similar organisation. -/
structure Organisation where
  /-- Additional copies were distributed within the organisation. -/
  distributedInternally : Bool
  /-- All reasonable steps were taken to preserve confidentiality. -/
  reasonableSteps : Bool
  deriving DecidableEq, Repr

/-- Para 2.6: internal distribution is permitted only with reasonable
steps to preserve confidentiality and with para 2.4 observed. -/
def Organisation.distributionPermitted (o : Organisation) (c : Confidentiality) : Bool :=
  !o.distributedInternally || (o.reasonableSteps && c.observed)

/-- **Para 2.8**: a breach of para 2.4, or a failure to take all reasonable
steps under para 2.6, may be treated as contempt of court. The power exists
in those cases only. -/
abbrev mayTreatAsContempt (c : Confidentiality) (o : Option Organisation) : Prop :=
  c.observed = false ∨
    (match o with
     | some org => org.distributedInternally = true ∧ org.reasonableSteps = false
     | none => False)

/-- A party that discloses the draft to the press is exposed to contempt
proceedings under para 2.8. -/
theorem disclosure_contempt (o : Option Organisation) :
    mayTreatAsContempt ⟨false, true⟩ o := Or.inl rfl

/-- A party that keeps the draft confidential, and is not an organisation
distributing it, cannot be treated as in contempt under para 2.8. -/
theorem confidential_no_contempt : ¬ mayTreatAsContempt ⟨true, true⟩ none := by
  simp [mayTreatAsContempt, Confidentiality.observed]

/-- Para 2.5: the legal representatives may pass on a draft received
electronically to their client in the same form. -/
def mayForwardElectronically (receivedElectronically sameForm : Bool) : Bool :=
  receivedElectronically && sameForm

/-! ## Para 3: corrections -/

/-- Para 3.1: proposed corrections to the draft. -/
structure Corrections where
  /-- The parties were told otherwise when the draft was circulated. -/
  toldOtherwise : Bool
  /-- Sent to the clerk of the judge who prepared the draft. -/
  sentToClerk : Bool
  /-- Copied to every other party. -/
  copiedToOthers : Bool
  deriving DecidableEq, Repr

/-- Para 3.1 is followed. -/
def Corrections.complies (c : Corrections) : Bool :=
  c.toldOtherwise || (c.sentToClerk && c.copiedToOthers)

/-! ## Para 4: orders consequential on judgment -/

/-- Paras 4.2 and 4.3: a draft agreed order. -/
structure AgreedOrder where
  /-- 4.2(a): faxed or emailed to the clerk to the judge. -/
  sentToClerk : Bool
  /-- 4.2(b): the number of copies filed, with completed backsheets. -/
  copiesFiled : Nat
  /-- 4.2(b): when the copies were filed in the relevant court office. -/
  filedAt : Instant
  /-- 4.3: bears the case reference. -/
  caseReference : Bool
  /-- 4.3: bears the date of handing down. -/
  handDownDate : Bool
  /-- 4.3: bears the name of the judge. -/
  judgeName : Bool
  deriving DecidableEq, Repr

/-- **Paras 4.2–4.3**: the draft agreed order complies. Four copies are filed
by 12 noon on the working day before handing down, and the order bears the
case reference, the date of handing down and the judge's name.

Modelling choice: on the page the words "by 12 noon on the working day
before handing down" are part of sub-paragraph (b), so the model applies the
time to the filing of the four copies and sets no time for the copy sent to
the clerk under sub-paragraph (a). -/
abbrev AgreedOrder.complies (isOpen : Date → Bool) (handDown : Date) (o : AgreedOrder) : Prop :=
  o.sentToClerk = true ∧ 4 ≤ o.copiesFiled ∧
    byTimeOn (workingDayBeforeHandDown isOpen handDown) noon o.filedAt ∧
    o.caseReference = true ∧ o.handDownDate = true ∧ o.judgeName = true

/-- **Para 4.4**: written submissions for a consequential order are filed
with the clerk to the judge by 12 noon on the working day before handing
down. -/
abbrev applicationInTime (isOpen : Date → Bool) (handDown : Date) (filed : Instant) : Prop :=
  byTimeOn (workingDayBeforeHandDown isOpen handDown) noon filed

/-- Para 4.5: how a consequential application is determined. -/
inductive Determination
  | withoutHearing
  | atHearing
  deriving DecidableEq, Repr

/-- **Para 4.5**: unless the court orders otherwise, a consequential
application is determined without a hearing where judgment is given by an
appeal court (the court to which an appeal is made, r 52.1(3)(b)), and at a
hearing where it is given by any other court. -/
def determination (byAppealCourt : Bool) (courtOrder : Option Determination) : Determination :=
  match courtOrder with
  | some d => d
  | none => if byAppealCourt then .withoutHearing else .atHearing

/-! ## Para 5: attendance at handing down -/

/-- **Para 5.1**: where there is no oral hearing of a consequential
application, the advocates need not attend and one judge may hand down the
judgment. -/
def attendanceOptional (oralConsequentialHearing : Bool) : Bool := !oralConsequentialHearing

/-- **Para 5.2**: the court may disallow the costs of an advocate's
attendance only where para 5.1(a) applies and the court considers the
attendance unnecessary. -/
abbrev mayDisallowAttendanceCosts (oralConsequentialHearing attended unnecessary : Bool) :
    Prop :=
  attendanceOptional oralConsequentialHearing = true ∧ attended = true ∧ unnecessary = true

/-- In an appeal court, absent an order, there is no oral hearing of a
consequential application, so the advocates need not attend handing down. -/
theorem appeal_court_no_attendance :
    attendanceOptional (determination true none == .atHearing) = true := rfl

/-- In a court below, absent an order, the consequential application is
heard, and the costs of attendance cannot be disallowed under para 5.2. -/
theorem first_instance_attendance (u : Bool) :
    ¬ mayDisallowAttendanceCosts (determination false none == .atHearing) true u := by
  simp [mayDisallowAttendanceCosts, attendanceOptional, determination]

/-! ## Link with r 40.7 -/

/-- A reserved judgment handed down on day `d` with no later date specified
takes effect on `d` (r 40.7(1)): the circulation of the draft under para 2.3
does not bring the judgment into effect. -/
theorem takes_effect_on_hand_down (d : Date) :
    (Part40.Judgment.mk d none).takesEffect = d := rfl

/-! ## Dated examples -/

abbrev ewOpen : Date → Bool := Calendar.englandWales.isBusinessDay
abbrev ymd := Date.ofYMD

/-- For handing down on Tuesday 9 March 2027, the draft is due by 4 p.m. on
Friday 5 March, and agreed orders and consequential submissions are due by
12 noon on Monday 8 March. -/
example : secondWorkingDayBefore ewOpen (ymd 2027 3 9) = some (ymd 2027 3 5) := by decide
example : workingDayBeforeHandDown ewOpen (ymd 2027 3 9) = some (ymd 2027 3 8) := by decide
example : draftInTime ewOpen (ymd 2027 3 9) none (Instant.at (ymd 2027 3 5) 16 0) := by decide
example : ¬ draftInTime ewOpen (ymd 2027 3 9) none (Instant.at (ymd 2027 3 5) 16 1) := by decide
example : applicationInTime ewOpen (ymd 2027 3 9) (Instant.at (ymd 2027 3 8) 12 0) := by decide
example : ¬ applicationInTime ewOpen (ymd 2027 3 9) (Instant.at (ymd 2027 3 8) 12 30) := by decide

/-- For handing down on Tuesday 30 March 2027, Good Friday (26 March) and Easter
Monday (29 March) are not working days, so the working day before is
Thursday 25 March and the second working day before is Wednesday 24 March. -/
example : workingDayBeforeHandDown ewOpen (ymd 2027 3 30) = some (ymd 2027 3 25) := by decide
example : secondWorkingDayBefore ewOpen (ymd 2027 3 30) = some (ymd 2027 3 24) := by decide

/-- A court that directs that the draft be sent by 10 a.m. on the day
before handing down displaces the para 2.3 default. -/
example : draftInTime ewOpen (ymd 2027 3 9) (some (Instant.at (ymd 2027 3 8) 10 0))
    (Instant.at (ymd 2027 3 8) 9 30) := by decide

/-- Four copies of an agreed order with the required details, filed at
11.45 a.m. on Monday 8 March 2027 for handing down on Tuesday 9 March,
comply with paras 4.2–4.3. Three copies do not. -/
example : AgreedOrder.complies ewOpen (ymd 2027 3 9)
    ⟨true, 4, Instant.at (ymd 2027 3 8) 11 45, true, true, true⟩ := by decide
example : ¬ AgreedOrder.complies ewOpen (ymd 2027 3 9)
    ⟨true, 3, Instant.at (ymd 2027 3 8) 11 45, true, true, true⟩ := by decide

end PD40E
end CPR
