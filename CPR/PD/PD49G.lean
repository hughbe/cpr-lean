import CPR.Part49.Main

/-!
# Practice Direction 49G: Applications under Part III of the Family Law Reform Act 1969 for use of scientific tests to determine parentage

Supplements CPR Part 49.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part49/practice-direction-49g-applications-under-part-iii-of-the-family-law-reform-act-1969-for-use-of-scientific-tests-to-determine-parentage>,
page "Updated: Wednesday, 13 September 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The page states that the
practice direction comes into force on 1 October 2023.

| Para | Subject                                                        | Status |
|------|----------------------------------------------------------------|--------|
| 1.1  | Definitions: the Act, direction, responsible adult, samples, tests | formalised (`responsibleAdult`) |
| 1.2  | Application notice: name and address of the responsible adult | formalised (`NoticeContents`) |
| 1.3  | Service of the application notice                              | formalised (`noticeServedOn`) |
| 1.4  | Service of the direction; adjournment pending the report       | formalised (`directionServedOn`, `adjourned`) |
| 1.5  | Copies of the report                                           | formalised (`reportSentTo`) |

Counts: 5 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The practice direction cites no rule of the CPR. Points in the text:

* [QA pd49g-para1-1-3] Para 1.1(3)(b)(ii) ends with a full stop, although the
  list of definitions continues with sub-paragraphs (4) and (5); the other
  definitions end with a semicolon (`ResponsibleAdult`).
* [QA pd49g-justice-banner] The justice.gov.uk page still carries the line
  "PLEASE NOTE THIS PRACTICE DIRECTION COMES INTO FORCE ON 1 OCTOBER 2023"
  under its heading.
-/

namespace CPR
namespace PD49G

/-- The practice direction in the Part 49 list (r 49.1). -/
def pd : Part49.SpecialistPD := .pd49G

/-! ## Para 1.1: definitions -/

/-- A person who would be directed to give samples under s 20(1) of the Act. -/
structure Subject where
  /-- The person is under 16. -/
  under16 : Bool
  /-- The person lacks capacity (within the Mental Capacity Act 2005) to
  consent to the tests. -/
  lacksCapacity : Bool
  /-- For a person lacking capacity, someone has power under the 2005 Act to
  consent on their behalf. -/
  hasMCADecisionMaker : Bool
  deriving DecidableEq, Repr

/-- Para 1.1(3): who the responsible adult is. -/
inductive ResponsibleAdult
  /-- (a) the person with care and control of a child under 16 who does not
  lack capacity. -/
  | careAndControl
  /-- (b)(i) the person with power under the Mental Capacity Act 2005 to
  consent. -/
  | mcaDecisionMaker
  /-- (b)(ii) where there is none, the person with whom the subject lives or
  in whose care the subject is. -/
  | carer
  deriving DecidableEq, Repr

/-- Para 1.1(3): the responsible adult, if any. Lack of capacity takes
precedence: para (a) applies only to a child to whom para (b) does not
apply. -/
def responsibleAdult (s : Subject) : Option ResponsibleAdult :=
  if s.lacksCapacity then some (if s.hasMCADecisionMaker then .mcaDecisionMaker else .carer)
  else if s.under16 then some .careAndControl
  else none

/-- Para 1.2: there is a responsible adult exactly when the subject is under
16 or lacks capacity. -/
theorem responsibleAdult_isSome (s : Subject) :
    (responsibleAdult s).isSome = (s.under16 || s.lacksCapacity) := by
  cases h1 : s.lacksCapacity <;> cases h2 : s.under16 <;> cases h3 : s.hasMCADecisionMaker <;>
    simp [responsibleAdult, h1, h2, h3]

/-- For a child of 10 who lacks capacity and has a deputy with power to
consent, the deputy, not the person with care and control, is the responsible
adult. -/
example : responsibleAdult ⟨true, true, true⟩ = some .mcaDecisionMaker := rfl

/-! ## Para 1.2: the application notice -/

/-- Para 1.2: the application notice for a direction. -/
structure NoticeContents where
  subject : Subject
  /-- The name and address of the responsible adult are stated. -/
  statesResponsibleAdult : Bool
  deriving DecidableEq, Repr

def NoticeContents.complete (n : NoticeContents) : Bool :=
  (responsibleAdult n.subject).isNone || n.statesResponsibleAdult

/-! ## Paras 1.3–1.5: service, adjournment and the report -/

/-- Who serves, and on whom. -/
inductive Server
  | court
  | applicant
  deriving DecidableEq, Repr

/-- The persons concerned. -/
inductive Person
  /-- Every party other than the applicant (1.3(1)) or every party (1.4(1),
  1.5(1)). -/
  | parties
  /-- Any other person who would be, or is, directed to give samples. -/
  | otherSampleGivers
  /-- The responsible adult, where para 1.2 applies. -/
  | responsibleAdult
  deriving DecidableEq, Repr

/-- Para 1.3: unless the court orders otherwise, the court serves the
application notice on the other parties, and the applicant serves it
personally on other persons who would be directed to give samples and on the
responsible adult. -/
def noticeServedOn (para1_2Applies : Bool) : List (Server × Person) :=
  [(.court, .parties), (.applicant, .otherSampleGivers)]
    ++ (if para1_2Applies then [(.applicant, .responsibleAdult)] else [])

/-- Para 1.4(1)–(2): the direction is served by the same persons, on the
same persons, as the application notice under para 1.3. -/
def directionServedOn (para1_2Applies : Bool) : List (Server × Person) := noticeServedOn para1_2Applies

/-- Para 1.4(3): after a direction, further consideration of the proceedings
is adjourned until the court receives the report. -/
def adjourned (directionGiven reportReceived : Bool) : Bool := directionGiven && !reportReceived

/-- Para 1.5: the court officer sends a copy of the report to every party, to
the responsible adult where para 1.2 applies, and to every other person
directed to give samples. -/
def reportSentTo (para1_2Applies : Bool) : List Person :=
  [.parties, .otherSampleGivers] ++ (if para1_2Applies then [.responsibleAdult] else [])

/-- The applicant, not the court, serves the responsible adult. -/
theorem applicant_serves_responsible_adult :
    (Server.applicant, Person.responsibleAdult) ∈ noticeServedOn true ∧
    (Server.court, Person.responsibleAdult) ∉ noticeServedOn true := by decide

/-- Once the report is received the proceedings are no longer adjourned. -/
theorem report_ends_adjournment (d : Bool) : adjourned d true = false := by
  cases d <;> rfl

end PD49G
end CPR
