import CPR.Part52.Appeal
import CPR.Part52.Special

/-!
# Practice Direction 52E: Appeals by way of case stated

Supplements CPR Part 52.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part52/practice-direction-52e-appeals-by-way-of-case-stated>,
page "Updated: Thursday, 23 March 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                        | Status |
|-----------|----------------------------------------------------------------|--------|
| 1.1       | What an appeal by case stated is                               | structural |
| 1.2       | When Section I applies; subject to other provision             | formalised |
| 2.1       | Procedure for asking the Crown Court or a magistrates' court to state a case | structural |
| 2.2       | Appellant's notice within 10 days of the case stated           | formalised (both readings with r 52.12(2)(b)) |
| 2.3       | Documents lodged with the appellant's notice                   | formalised |
| 2.4       | Service within 4 days after filing                             | formalised |
| 3.1       | Procedure for asking a Minister or tribunal to state a case    | structural |
| 3.2       | Who signs a stated case                                        | formalised |
| 3.3–3.4   | Service of the stated case; cases stated without a request     | formalised (3.4 linked to r 52.27(2)) |
| 3.5–3.8   | Filing and service of the appellant's notice; 4 and 14 days    | formalised |
| 3.9       | The court's powers to amend or return the stated case          | structural |
| 3.10      | Minister or department entitled to be heard                    | formalised |
| 3.11–3.14 | Application for an order to state a case                       | formalised |

Counts: 9 formalised, 0 partial, 4 structural, 0 omitted.

## Source check

The practice direction cites Part 23 (para 3.12) and no rule of Part 52.
Part 23 and r 52.12, with which paras 2.2 and 3.5–3.8 are compared, are
current on legislation.gov.uk to 14 December 2026. Points in the text and the
page:

* [QA pd52e-para2-2] Para 2.2 requires the appellant's notice within 10 days
  of the case stated, and paras 3.5–3.8 set periods of 4 and 14 days for an
  appellant's notice. r 52.12(2)(b) fixes 21 days after the decision
  "subject to the specific provision about time limits in rules 52.8 to
  52.11 and Practice Direction 52D", and does not mention Practice Direction
  52E. Both readings are modelled (`para2_2_last_day`,
  `rule_reading_21_days`).
* [QA pd52e-para3-11] Para 3.11 reads "must be made to the court, which
  would be the appeal court if the case were stated". The comma leaves "the
  court" unidentified. The paragraph also prints "minister" where the term
  defined in para 3.1 is "Minister or tribunal etc." (`OrderApplication`).

* [QA pd52e-para1-2] Para 1.2(1) says "This section applies" where an appeal
  lies, or a question may be referred, by case stated, and para 1.2(2) makes
  "This section" subject to other provision. Section I contains only paras
  1.1 and 1.2, so the words limit nothing; they are read as referring to the
  whole practice direction (`appliesTo`).
* [QA pd52e-contents] The contents table has no entry for para 2.2 ("Filing
  of appellant's notice"), which has its own heading in the body.
* [QA pd52e-page-link] The page shows, above the line "This Practice
  Direction supplements CPR Part 52", a link whose text is
  "practice-direction-52d-statutory-appeals-and-appeals-subject-to-special-provision"
  and which points to the PD 52D page.

r 2.8 applies to periods in a practice direction (r 2.8(1)(b)). The 4 days
of paras 2.4 and 3.5 are periods of 5 days or less, so Saturdays, Sundays,
bank holidays, Christmas Day and Good Friday do not count (r 2.8(4)). The
10 and 14 days of paras 2.2, 3.6, 3.8 and 3.14 count every day.
-/

namespace CPR
namespace PD52E

open Date Part02 Calendar

/-! ## Section I: introduction -/

/-- Para 1.2(1): the two kinds of enactment the practice direction serves. -/
inductive CaseStatedRoute
  /-- (a) an appeal lies to the court by way of case stated. -/
  | appeal
  /-- (b) a question of law may be referred to the court by way of case
  stated. -/
  | reference
  deriving DecidableEq, Repr

/-- Para 1.2: the practice direction applies where an enactment provides a
case-stated route, unless an enactment or PD 52A, 52B or 52D makes specific
provision for that category of appeal.

[QA pd52e-para1-2] Modelling choice: "This section" in para 1.2 is read as
"This Practice Direction". -/
def appliesTo (route : Option CaseStatedRoute) (specificProvision : Bool) : Bool :=
  route.isSome && !specificProvision

/-- An appeal on the ordinary Part 52 route, with no case stated, is outside
the practice direction. -/
theorem no_route_no_application (s : Bool) : appliesTo none s = false := rfl

/-! ## Section II: case stated by the Crown Court or a magistrates' court -/

/-- Para 2.1: where the procedure for asking the lower court to state a case
is found. -/
inductive ApplicationRules
  /-- Criminal proceedings: the Criminal Procedure Rules. -/
  | criminalProcedureRules
  /-- Civil proceedings in the Crown Court: the Crown Court Rules 1982. -/
  | crownCourtRules1982
  /-- Civil proceedings in a magistrates' court: the Magistrates' Courts
  Rules 1981. -/
  | magistratesCourtsRules1981
  deriving DecidableEq, Repr

/-- The court that stated the case (Section II). -/
inductive LowerCourt
  | crownCourt
  | magistratesCourt
  deriving DecidableEq, Repr

/-- Para 2.1: the rules that govern the application to state a case. -/
def applicationRules (c : LowerCourt) (criminal : Bool) : ApplicationRules :=
  if criminal then .criminalProcedureRules
  else match c with
    | .crownCourt => .crownCourtRules1982
    | .magistratesCourt => .magistratesCourtsRules1981

/-- Para 2.2: the appellant's notice is filed within 10 days of the date of
the case stated.

Modelling choice: "within 10 days of" is read as "within 10 days after",
as elsewhere in Part 52 (`Part02.withinDaysAfter`). -/
abbrev noticeInTime (cal : Calendar) (stated filed : Date) : Prop :=
  withinDaysAfter cal 10 stated filed

/-- Para 2.2 read as a special period displacing the 21 days of
r 52.12(2)(b). With the date of the case stated as the decision date and no
direction by the lower court, the last day is then 10 days after the case is
stated.

[QA pd52e-para2-2] Modelling choice: r 52.12(2)(b) makes the 21 days
"subject to the specific provision about time limits in rules 52.8 to 52.11
and Practice Direction 52D". It does not name Practice Direction 52E. This
theorem gives the reading in which para 2.2 is followed;
`rule_reading_21_days` gives the reading in which r 52.12(2)(b) is applied
as written. -/
theorem para2_2_last_day (cal : Calendar) (a : Part52.AppellantsNotice)
    (h : a.lowerCourtPeriod = none) (h' : a.specialPeriod = some 10) :
    a.lastDay cal = a.decisionDate + 10 := by
  simp [Part52.AppellantsNotice.lastDay, Part52.AppellantsNotice.period, h, h',
    Part52.lastDayAfter_long cal (by decide : 5 < 10)]

/-- A notice filed within 10 days after the case stated is in time under
r 52.12 read with para 2.2. -/
theorem para2_2_in_time (cal : Calendar) (isOpen : Date → Bool) (a : Part52.AppellantsNotice)
    (h : a.lowerCourtPeriod = none) (h' : a.specialPeriod = some 10)
    (hw : noticeInTime cal a.decisionDate a.filed) : a.inTime cal isOpen := by
  left; left
  rw [para2_2_last_day cal a h h']
  have := ((withinDaysAfter_long cal (by decide : 5 < 10) _ _).mp hw).2
  simpa using this

/-- [QA pd52e-para2-2] Applying r 52.12(2)(b) as written, with no lower-court
direction and no special period, the appellant has 21 days from the case
stated, 11 days more than para 2.2 allows. -/
theorem rule_reading_21_days (cal : Calendar) (a : Part52.AppellantsNotice)
    (h : a.lowerCourtPeriod = none) (h' : a.specialPeriod = none) :
    a.lastDay cal = a.decisionDate + 21 :=
  Part52.AppellantsNotice.lastDay_default cal a h h'

/-- Para 2.3: the documents lodged with the appellant's notice. -/
structure SectionIIDocuments where
  /-- (a) the stated case. -/
  statedCase : Bool
  /-- (b) a copy of the judgment, order or decision on which the case was
  stated. -/
  judgmentCopy : Bool
  /-- Whether that judgment, order or decision was itself given on appeal. -/
  givenOnAppeal : Bool
  /-- (c) a copy of the judgment, order or decision appealed from. -/
  decisionAppealedFrom : Bool
  deriving DecidableEq, Repr

/-- Para 2.3: every required document is lodged. Item (c) is needed only
where the decision was itself given on appeal. -/
def SectionIIDocuments.complete (d : SectionIIDocuments) : Bool :=
  d.statedCase && d.judgmentCopy && (!d.givenOnAppeal || d.decisionAppealedFrom)

/-- Where the magistrates' or Crown Court decided at first instance, the
two documents in (a) and (b) are enough. -/
theorem first_instance_two_documents :
    SectionIIDocuments.complete ⟨true, true, false, false⟩ = true := rfl

/-- Para 2.4: the notice and documents are served on every respondent within
4 days after filing. Four days is a short period (r 2.8(4)). -/
abbrev serviceInTime (cal : Calendar) (filed : Date) (served : List Date) : Prop :=
  ∀ s ∈ served, withinDaysAfter cal 4 filed s

/-- The last day for service under para 2.4. -/
def lastServiceDay (cal : Calendar) (filed : Date) : Option Date :=
  lastDayWithin cal 4 filed

/-- r 2.8(4) never shortens time: service on the 4th calendar day after
filing is always in time under para 2.4. -/
theorem four_calendar_days_enough (cal : Calendar) (filed : Date) :
    withinDaysAfter cal 4 filed (filed + 4) := by
  refine ⟨by show filed.num ≤ filed.num + 4; omega, ?_⟩
  have h := clearDays_le cal 4 filed (filed + 4)
  have h2 : (filed + 4).num = filed.num + 4 := rfl
  rw [h2] at h; omega

/-! ## Section III: case stated by a Minister, department, tribunal or other person -/

/-- Para 3.2: the body stating the case. -/
inductive StatingBody
  /-- A tribunal with a chairman or president. -/
  | tribunalWithChair
  /-- Any other tribunal. -/
  | tribunalWithoutChair
  /-- Any other person (a Minister, government department or other person). -/
  | otherPerson
  deriving DecidableEq, Repr

/-- Para 3.2: who signs. -/
inductive Signatory
  | chairOrPresident
  /-- The member or members of the tribunal. -/
  | members
  /-- The person stating the case. -/
  | thatPerson
  /-- A person authorised by the person stating the case. -/
  | authorisedPerson
  | other
  deriving DecidableEq, Repr

/-- Para 3.2: the stated case is signed by the right person. -/
def properlySigned : StatingBody → Signatory → Bool
  | .tribunalWithChair, .chairOrPresident => true
  | .tribunalWithoutChair, .members => true
  | .otherPerson, .thatPerson => true
  | .otherPerson, .authorisedPerson => true
  | _, _ => false

/-- A tribunal with a chairman cannot have its case signed by the members
alone. -/
theorem chaired_tribunal_needs_chair :
    properlySigned .tribunalWithChair .members = false := rfl

/-- How the case came to be stated (paras 3.3 and 3.4). -/
inductive Trigger
  /-- 3.3(a): a party requested it. -/
  | partyRequest
  /-- 3.3(b): a party applied to the court (paras 3.11–3.14). -/
  | courtOrder
  /-- 3.4: the enactment allows the Minister or tribunal to state a case
  without a request. -/
  | withoutRequest
  deriving DecidableEq, Repr

/-- Para 3.4 sits with r 52.27(2): a tribunal within s 11(1) Tribunals and
Inquiries Act 1992 may state a case of its own initiative, which is a case
stated "without a request being made". -/
theorem own_initiative_is_para3_4 (requested : Bool) :
    Part52.tribunalMayStateCase true requested = true := by
  cases requested <;> rfl

/-- Paras 3.5 and 3.6: who must file the appellant's notice and the stated
case. -/
inductive Filer
  /-- 3.5: the party on whom the stated case was served. -/
  | servedParty
  /-- 3.6: the Minister or tribunal itself. -/
  | ministerOrTribunal
  deriving DecidableEq, Repr

def filerFor : Trigger → Filer
  | .withoutRequest => .ministerOrTribunal
  | _ => .servedParty

/-- Paras 3.5 and 3.6: the period for filing and service, in days, and
whether it runs from service on the party (3.5) or from stating the case
(3.6). -/
def filingPeriod : Trigger → Nat
  | .withoutRequest => 14
  | _ => 4

theorem request_four_days : filingPeriod .partyRequest = 4 := rfl
theorem own_motion_fourteen_days : filingPeriod .withoutRequest = 14 := rfl

/-- The facts for paras 3.5, 3.7 and 3.8. -/
structure Section3Timeline where
  /-- The day the stated case was served on the party (para 3.3). -/
  servedOnParty : Date
  /-- The day that party filed and served the appellant's notice, if it did. -/
  partyFiled : Option Date
  deriving DecidableEq, Repr

/-- Para 3.5: the served party files and serves within 4 days after the
stated case was served on it. -/
def Section3Timeline.partyInTime (cal : Calendar) (t : Section3Timeline) : Bool :=
  match t.partyFiled with
  | some d => decide (withinDaysAfter cal 4 t.servedOnParty d)
  | none => false

/-- Para 3.8: the last day on which the served party may file under para 3.5. -/
def Section3Timeline.partyLastDay (cal : Calendar) (t : Section3Timeline) : Option Date :=
  lastDayWithin cal 4 t.servedOnParty

/-- Paras 3.7–3.8: any other party may file and serve on day `d` if the
served party did not file in accordance with para 3.5, and `d` is within
14 days from the last day for the served party. -/
abbrev Section3Timeline.otherPartyMayFile (cal : Calendar) (t : Section3Timeline) (d : Date) : Prop :=
  t.partyInTime cal = false ∧ ∃ last, t.partyLastDay cal = some last ∧ withinDaysAfter cal 14 last d

/-- Where the served party has filed in time, no other party may file under
para 3.7. -/
theorem no_other_filer_if_party_filed (cal : Calendar) (t : Section3Timeline) (d : Date)
    (h : t.partyInTime cal = true) : ¬ t.otherPartyMayFile cal d := by
  rintro ⟨h', -⟩; rw [h] at h'; cases h'

/-- Para 3.4(b): the notice to the other parties names the party served and
the date of service. -/
structure Para3_4Notice where
  namesPartyServed : Bool
  givesDateOfService : Bool
  deriving DecidableEq, Repr

def Para3_4Notice.complete (n : Para3_4Notice) : Bool :=
  n.namesPartyServed && n.givesDateOfService

/-- Para 3.9: the court's powers over the stated case. -/
inductive Para3_9Power
  | amend
  | returnForAmendment
  | drawInferences
  deriving DecidableEq, Repr

/-- Para 3.10: a Minister or government department that stated the case is
entitled to appear and make representations. A tribunal is not given that
right by para 3.10. -/
def entitledToBeHeard : StatingBody → Bool → Bool
  | .otherPerson, isMinisterOrDepartment => isMinisterOrDepartment
  | _, _ => false

/-- Paras 3.11–3.14: an application for an order directing a Minister or
tribunal to state a case or refer a question.

[QA pd52e-para3-11] Para 3.11 is read as requiring the application to be
made to the court which would be the appeal court if the case were stated. -/
structure OrderApplication where
  /-- 3.11: made to the court that would be the appeal court. -/
  toAppealCourt : Bool
  /-- 3.12: made under Part 23. -/
  underPart23 : Bool
  /-- 3.13(a) the grounds of the application. -/
  grounds : Bool
  /-- 3.13(b) the question of law. -/
  questionOfLaw : Bool
  /-- 3.13(c) any reasons given for refusing to state a case. -/
  reasonsGiven : Bool
  /-- Whether the Minister or tribunal gave reasons for the refusal. -/
  refusalReasonsExist : Bool
  /-- The day the appellant received notice of the refusal. -/
  refusalReceived : Date
  /-- The day the notice was filed. -/
  filed : Date
  /-- The days of service on (a) the Minister, department, secretary of the
  tribunal or other person and (b) every party. -/
  served : List Date
  deriving DecidableEq, Repr

/-- Paras 3.11–3.14 are met. -/
abbrev OrderApplication.complies (cal : Calendar) (a : OrderApplication) : Prop :=
  a.toAppealCourt = true ∧ a.underPart23 = true ∧ a.grounds = true ∧ a.questionOfLaw = true
    ∧ (a.refusalReasonsExist = true → a.reasonsGiven = true)
    ∧ withinDaysAfter cal 14 a.refusalReceived a.filed
    ∧ ∀ s ∈ a.served, withinDaysAfter cal 14 a.refusalReceived s

/-- An application filed 15 days after notice of the refusal is late. -/
theorem order_application_day_15_late (cal : Calendar) (a : OrderApplication)
    (h : a.filed.num = a.refusalReceived.num + 15) : ¬ a.complies cal := by
  rintro ⟨-, -, -, -, -, hf, -⟩
  rw [withinDaysAfter_long cal (by decide)] at hf; omega

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 2.2: a case stated on Monday 1 March 2027 must be followed by an
appellant's notice by Thursday 11 March 2027. -/
example : noticeInTime ew (ymd 2027 3 1) (ymd 2027 3 11) := by decide
example : ¬ noticeInTime ew (ymd 2027 3 1) (ymd 2027 3 12) := by decide

/-- [QA pd52e-para2-2] Under r 52.12(2)(b) as written, the same case stated
gives until Monday 22 March 2027. -/
example : (ymd 2027 3 1) + 21 = ymd 2027 3 22 := by decide

/-- Para 2.4: a notice filed on Thursday 4 March 2027 must be served by
Wednesday 10 March 2027; the weekend does not count. -/
example : lastServiceDay ew (ymd 2027 3 4) = some (ymd 2027 3 10) := by decide
example : serviceInTime ew (ymd 2027 3 4) [ymd 2027 3 10] := by decide
example : ¬ serviceInTime ew (ymd 2027 3 4) [ymd 2027 3 11] := by decide

/-- Para 2.4 over Easter: a notice filed on Wednesday 24 March 2027 may be
served up to Thursday 1 April 2027, since Good Friday, the weekend and
Easter Monday do not count. -/
example : lastServiceDay ew (ymd 2027 3 24) = some (ymd 2027 4 1) := by decide

/-- Paras 3.5, 3.7 and 3.8: a stated case served on Thursday 4 March 2027,
with no notice filed by the served party, lets another party file until
Wednesday 24 March 2027 (14 days after Wednesday 10 March). -/
example : (Section3Timeline.mk (ymd 2027 3 4) none).otherPartyMayFile ew (ymd 2027 3 24) := by
  decide
example : ¬ (Section3Timeline.mk (ymd 2027 3 4) none).otherPartyMayFile ew (ymd 2027 3 25) := by
  decide

end PD52E
end CPR
