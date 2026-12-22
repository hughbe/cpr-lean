import CPR.Part03.Main

/-!
# Practice Direction 3F: Requests for the appointment of an Advocate to the Court

Supplements CPR r 3.1.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/practice-direction-3g-requests-for-the-appointment-of-an-advocate-to-the-court>,
page "Updated: Thursday, 24 November 2022", as served on 18 December 2026.
The URL says "3g"; the page's own heading is "PRACTICE DIRECTION 3F –
REQUESTS FOR THE APPOINTMENT OF AN ADVOCATE TO THE COURT", so this file is
PD 3F. Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text.

The practice direction reproduces a memorandum agreed between the Attorney
General and the Lord Chief Justice dated 19 December 2001 (para 1). It is
guidance: it gives no party a right and sets no time limit.

| Para  | Subject                                                     | Status |
|-------|-------------------------------------------------------------|--------|
| 1–2   | Source of the guidance; who appoints an Advocate to the Court | formalised (para 2: who appoints) |
| 3     | When the court may seek an Advocate to the Court            | formalised |
| 4     | The role: represents no one; law, not evidence              | formalised (the refusal of representation as a bar; what the advocate is normally instructed to do) |
| 5–8   | Five situations distinguished, and what the court does in each | formalised |
| 9     | The court's request to the Attorney General                 | formalised (contents of the request) |
| 10    | The Attorney General's decision; withdrawal                 | structural |
| 11–12 | Requests to the Official Solicitor or CAFCASS; addresses    | formalised (para 11 condition, para 12 urgency) |

Counts: 6 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

* [QA pd03f-para2] Para 2 names "the Children & Family Court Advisory
  Service (CAFCASS)". The body established by s 11 of the Criminal Justice
  and Court Services Act 2000 is the Children and Family Court Advisory and
  Support Service (`Appointer.cafcass`).
* [QA pd03f-para5-a] Para 5(a) reads "where the court believe that the
  department may wish to be represented"; para 5(c) has "where the court
  believes".
* [QA pd03f-addresses] The address block after para 12 gives the Attorney
  General's Office at "5-8 The Sanctuary, London SW1P 3JS" and the Office of
  the Official Solicitor at "Victory House, 30-34 Kingsway, London WC2B 6EX"
  with the e-mail address "enquiries@offsol.gsi.gov.uk". On gov.uk on
  18 December 2026 both offices are at 102 Petty France, London, and the
  Official Solicitor and Public Trustee's general enquiries address is
  enquiries@ospt.gov.uk (`printedAddresses`).
* [QA pd03f-url] The page's URL names "practice-direction-3g" while the page
  is PD 3F; the PD 3E page has a URL naming "3f".
-/

namespace CPR
namespace PD03F

/-! ## Paras 1–2: who appoints -/

/-- Para 2: who appoints an Advocate to the Court.

[QA pd03f-para2] `cafcass` is the body the practice direction calls "the
Children & Family Court Advisory Service (CAFCASS)"; its statutory name is
the Children and Family Court Advisory and Support Service. -/
inductive Appointer
  /-- In most cases, following a request by the court. -/
  | attorneyGeneral
  | officialSolicitor
  | cafcass
  deriving DecidableEq, Repr

/-! ## Paras 3–4: when assistance may be sought -/

/-- The circumstances relevant to paras 3–4. -/
structure Circumstances where
  /-- Para 3: there is a danger of an important and difficult point of law
  being decided without the court hearing relevant argument. -/
  dangerOfUnarguedPoint : Bool
  /-- Para 4: the only reason is that a defendant in criminal proceedings
  refuses representation. -/
  onlyBecauseDefendantRefusesRepresentation : Bool
  deriving DecidableEq, Repr

/-- Paras 3–4: the court may properly seek the assistance of an Advocate to
the Court. -/
def Circumstances.maySeek (c : Circumstances) : Bool :=
  c.dangerOfUnarguedPoint && !c.onlyBecauseDefendantRefusesRepresentation

/-- Para 4: what an advocate might be asked to do. -/
inductive Task
  /-- Give assistance on the relevant law and its application to the facts. -/
  | assistOnLaw
  | leadEvidence
  | crossExamineWitnesses
  | investigateFacts
  deriving DecidableEq, Repr

/-- Para 4: an Advocate to the Court assists on the law and its application
to the facts, and "will not normally be instructed to lead evidence,
cross-examine witnesses, or investigate the facts". The word is "normally":
para 12 lets the court give the Official Solicitor directions "to obtain
documents, conduct investigations and enquiries", so this is the usual
position and not a bar. -/
def Task.normallyInstructed : Task → Bool
  | .assistOnLaw => true
  | _ => false

/-- Para 4: a criminal defendant's refusal of representation is never on its
own a reason to seek an Advocate to the Court. -/
theorem refusal_not_enough (c : Circumstances)
    (h : c.onlyBecauseDefendantRefusesRepresentation = true) : c.maySeek = false := by
  simp [Circumstances.maySeek, h]

/-- Para 3: without a danger of an important and difficult point going
unargued, the court does not seek one. -/
theorem needs_danger (c : Circumstances) (h : c.dangerOfUnarguedPoint = false) :
    c.maySeek = false := by
  simp [Circumstances.maySeek, h]

/-! ## Paras 5–8: situations to be distinguished -/

/-- Para 5: the five situations distinguished from those where an Advocate to
the Court is appropriate. -/
inductive Situation
  /-- (a) a point of law affecting an unrepresented government department.
  [QA pd03f-para5-a] Para 5(a) prints "the court believe". -/
  | departmentUnrepresented
  /-- (b) the Attorney General intervenes as guardian of the public interest. -/
  | attorneyIntervenes
  /-- (c) a litigant in person should seek free (pro bono) assistance. -/
  | litigantInPersonProBono
  /-- (d) an unrepresented criminal defendant, where the prosecutor has the
  duty to assist the court on the law. -/
  | unrepresentedCriminalDefendant
  /-- (e) sentencing appeals with issues of fact, where the prosecution ought
  to be represented. -/
  | sentencingAppealFacts
  deriving DecidableEq, Repr

/-- Paras 6–8: what the court does instead. -/
inductive Response
  /-- Para 6: invite the Attorney General to arrange for an advocate to be
  instructed for the department. -/
  | inviteArrangementForDepartment
  /-- Para 6: grant the Attorney General permission to intervene. -/
  | permitAttorneyToIntervene
  /-- Para 7: adjourn to allow the litigant to seek pro bono assistance. -/
  | adjournForProBono
  /-- Para 8: rely on the prosecutor's duty. -/
  | relyOnProsecutor
  /-- Para 8: request the attendance of the prosecutor. -/
  | requestProsecutorAttendance
  deriving DecidableEq, Repr

/-- Paras 6–8: the response for each situation. -/
def Situation.response : Situation → Response
  | .departmentUnrepresented => .inviteArrangementForDepartment
  | .attorneyIntervenes => .permitAttorneyToIntervene
  | .litigantInPersonProBono => .adjournForProBono
  | .unrepresentedCriminalDefendant => .relyOnProsecutor
  | .sentencingAppealFacts => .requestProsecutorAttendance

/-- Paras 6–7: whom the advocate who then appears represents. -/
inductive Represents
  | department
  | attorneyGeneral
  | litigant
  | prosecution
  deriving DecidableEq, Repr

/-- Paras 6–8: the person the advocate in each situation acts for. -/
def Situation.represents : Situation → Represents
  | .departmentUnrepresented => .department
  | .attorneyIntervenes => .attorneyGeneral
  | .litigantInPersonProBono => .litigant
  | .unrepresentedCriminalDefendant => .prosecution
  | .sentencingAppealFacts => .prosecution

/-- Paras 6–8 give each of the five situations in para 5 its own response:
`response` is injective. In each situation the advocate who appears acts
for someone (`represents`), and an Advocate to the Court represents no one
(para 4). -/
theorem responses_distinct (s t : Situation) (h : s.response = t.response) : s = t := by
  cases s <;> cases t <;> first | rfl | cases h

/-! ## Para 9: the request -/

/-- Para 9: the court's request to the Attorney General. -/
structure Request where
  /-- The circumstances that have occurred. -/
  circumstances : Bool
  /-- The point of law on which assistance is sought. -/
  pointOfLaw : Bool
  /-- The nature of the assistance required. -/
  natureOfAssistance : Bool
  /-- Whether written submissions suffice or oral submissions are needed. -/
  writtenOrOral : Bool
  /-- Ordinarily in writing. -/
  inWriting : Bool
  /-- The papers the Attorney General needs to understand the case. -/
  papers : Bool
  deriving DecidableEq, Repr

/-- Para 9: the request has everything para 9 asks for. Para 9 says the
request "should ordinarily be made in writing and be accompanied by the
papers"; para 12 allows telephone requests in cases of extreme urgency.

Modelling choice: "ordinarily" is read as a requirement whose only stated
exception is the telephone request of para 12. That sentence stands under
the heading "Requests to the Official Solicitor or CAFCASS", so the
exception is given to those requests only. The papers are required with a
written request. Para 9 tells the court to consider whether written
submissions would be enough; `writtenOrOral` records that the request says
which is wanted. -/
def Request.complete (r : Request) (extremeUrgencyToOSOrCafcass : Bool) : Bool :=
  r.circumstances && r.pointOfLaw && r.natureOfAssistance && r.writtenOrOral
    && (r.inWriting || extremeUrgencyToOSOrCafcass) && (r.papers || !r.inWriting)

/-- On that reading, a request to the Attorney General that is not in
writing is not complete under para 9. -/
theorem attorney_needs_writing (r : Request) (h : r.inWriting = false) :
    r.complete false = false := by
  simp [Request.complete, h]

/-! ## Para 10: the decision -/

/-- Para 10: who may ask the Advocate to the Court to withdraw where
circumstances change. -/
inductive MayAskWithdrawal
  | court
  | attorneyGeneral
  deriving DecidableEq, Repr

/-! ## Paras 11–12: the Official Solicitor and CAFCASS -/

/-- Para 11: a request may go to the Official Solicitor or CAFCASS where
their experience of representing children and adults under disability gives
rise to special experience of the issue. -/
def mayRequestFrom (a : Appointer) (specialExperience : Bool) : Bool :=
  match a with
  | .attorneyGeneral => true
  | .officialSolicitor | .cafcass => specialExperience

/-- [QA pd03f-addresses] The addresses printed after para 12. -/
structure Address where
  office : String
  address : String
  email : Option String
  deriving DecidableEq, Repr

/-- [QA pd03f-addresses] The addresses as printed. -/
def printedAddresses : List Address :=
  [⟨"Attorney General's Office", "5-8 The Sanctuary, London SW1P 3JS", none⟩,
   ⟨"Office of the Official Solicitor to the Senior Courts",
     "Victory House, 30-34 Kingsway, London WC2B 6EX", some "enquiries@offsol.gsi.gov.uk"⟩]

/-- [QA pd03f-addresses] The addresses on gov.uk on 18 December 2026. -/
def currentAddresses : List Address :=
  [⟨"Attorney General's Office", "102 Petty France, London SW1H 9EA", none⟩,
   ⟨"Office of the Official Solicitor to the Senior Courts",
     "102 Petty France, London SW1H 9AJ", some "enquiries@ospt.gov.uk"⟩]

example : printedAddresses ≠ currentAddresses := by decide

/-- r 3.1(2)(p): a request for an Advocate to the Court is a step the court
takes in managing the case, within its power to "take any other step"
(`Part03.Power.otherStep`). -/
def requestPower : Part03.Power := .otherStep

/-! ## Website -/

/-- [QA pd03f-url] The number the URL gives the practice direction, and the
number in its heading. -/
def urlNumber : String := "3G"
def headingNumber : String := "3F"

example : urlNumber ≠ headingNumber := by decide

end PD03F
end CPR
