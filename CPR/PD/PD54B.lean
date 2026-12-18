import CPR.Part06.Service
import CPR.Part54.Main

/-!
# Practice Direction 54B: Urgent applications and other applications for interim relief

Supplements CPR Part 54.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part54/pd_part54c>,
page "Updated: Tuesday, 7 February 2023", as served on 18 December 2026. The
page's own heading is "PRACTICE DIRECTION 54B – URGENT APPLICATIONS AND
OTHER APPLICATIONS FOR INTERIM RELIEF"; the address ends "pd_part54c", and
the number in the heading is used here. Practice directions are not
published on legislation.gov.uk, so the justice.gov.uk page is the only
published text. The rules of Part 54 are read from legislation.gov.uk
(SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1.1     | Hours for urgent applications; out-of-hours judge           | formalised |
| 1.2     | Form N463 and its contents                                  | formalised |
| 1.3     | The application bundle                                      | formalised |
| 1.4–1.6 | Where urgent applications are filed; venue unaffected       | formalised |
| 1.7     | Service on the defendant and interested parties             | formalised |
| 1.8     | Consideration by the court                                  | structural |
| 2.1–2.4 | Urgent applications for interim relief                      | formalised |
| 3.1–3.2 | Applications for expedition                                 | formalised |
| 4.1     | Other applications for interim relief                       | formalised |

Counts: 8 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The practice direction cites no rule. It refers to Practice Direction 54C
(venue, paras 1.5 and 1.6), whose page heading carries that number. Points
on the page:

* [QA pd54b-url] The page for Practice Direction 54B is published at an
  address ending "pd_part54c", while the page for Practice Direction 54C
  ends "pd_part54d". The numbers in the addresses are one higher than the
  numbers in the headings.
-/

namespace CPR
namespace PD54B

open Date Calendar Part06

/-! ## Para 1.1: when urgent applications are made to the court -/

/-- Para 1.1: 10am. -/
def opens : Nat := 10 * 60
/-- Para 1.1: 4.30pm (the same minute as `Part06.cutOff`). -/
def closes : Nat := 16 * 60 + 30

theorem closes_is_cutOff : closes = Part06.cutOff := rfl

/-- Para 1.1: the moment falls within the court's hours for urgent
applications, Monday to Friday, 10am to 4.30pm.

Modelling choice: para 1.1 names weekdays only and says nothing of bank
holidays, so a weekday bank holiday is treated as within the court's hours.
Whether the office is staffed that day is not modelled. -/
def withinCourtHours (i : Instant) : Bool :=
  i.date.weekday != .saturday && i.date.weekday != .sunday
    && opens ≤ i.minute && i.minute ≤ closes

/-- Para 1.1: to whom an urgent application is directed. -/
inductive UrgentForum
  | administrativeCourt
  /-- The King's Bench Division out of hours judge. -/
  | outOfHoursJudge
  deriving DecidableEq, Repr

def urgentForum (i : Instant) : UrgentForum :=
  if withinCourtHours i then .administrativeCourt else .outOfHoursJudge

/-! ## Paras 1.2–1.3: Form N463 and the application bundle -/

/-- Para 1.2: the contents of Form N463. -/
structure N463 where
  /-- All information required by the form. -/
  allInformation : Bool
  /-- Why the application needs urgent consideration. -/
  reasonsForUrgency : Bool
  /-- Why it was not made sooner. -/
  reasonsForDelay : Bool
  /-- The timescale requested. -/
  timescale : Bool
  signed : Bool
  /-- Supported by the statement of truth. -/
  statementOfTruth : Bool
  deriving DecidableEq, Repr

def N463.complete (f : N463) : Bool :=
  f.allInformation && f.reasonsForUrgency && f.reasonsForDelay && f.timescale && f.signed
    && f.statementOfTruth

/-- Para 1.3: the application bundle. -/
structure ApplicationBundle where
  indexedAndPaginated : Bool
  /-- Contains Form N463 and other material the practice direction requires. -/
  formAndRequiredMaterial : Bool
  /-- Should include pre-action communication about the claim. -/
  preActionCommunication : Bool
  /-- Should include communication with the defendant about the urgent
  application. -/
  urgentCommunication : Bool
  /-- An electronic version is prepared. -/
  electronic : Bool
  /-- Filed at the same time as Form N463. -/
  filedWithForm : Bool
  deriving DecidableEq, Repr

/-- Para 1.3: the "shall" requirements. -/
def ApplicationBundle.mandatoryMet (b : ApplicationBundle) : Bool :=
  b.indexedAndPaginated && b.formAndRequiredMaterial && b.electronic && b.filedWithForm

/-- Para 1.3: the "should" contents as well. -/
def ApplicationBundle.fullyMet (b : ApplicationBundle) : Bool :=
  b.mandatoryMet && b.preActionCommunication && b.urgentCommunication

theorem fully_implies_mandatory (b : ApplicationBundle) (h : b.fullyMet = true) :
    b.mandatoryMet = true := by
  simp only [ApplicationBundle.fullyMet, Bool.and_eq_true] at h; exact h.1.1

/-! ## Paras 1.4–1.6: where urgent applications are filed -/

/-- Paras 1.4–1.5: the offices. -/
inductive Office
  | london
  /-- An Administrative Court Office outside London (Practice Direction 54C). -/
  | regional
  deriving DecidableEq, Repr

/-- Para 1.4: how an urgent application is filed in London. -/
inductive LondonFiling
  | email
  /-- Delivery to the Administrative Court Office at the Royal Courts of
  Justice. -/
  | delivery
  deriving DecidableEq, Repr

/-- Para 1.6: the office where the urgent application is made does not by
itself decide where the claim continues; that is for Practice Direction 54C.
The venue of the claim is therefore a function of the Practice Direction 54C
venue, with the filing office as an argument that is not used. -/
def claimVenue (_filedAt : Office) (pd54CVenue : Office) : Office := pd54CVenue

theorem venue_independent_of_filing (a b v : Office) : claimVenue a v = claimVenue b v := rfl

/-! ## Para 1.7: service -/

/-- Para 1.7: when Form N463 and the bundle were served on a person, relative
to filing. -/
inductive ServiceTiming
  /-- (a) before filing. -/
  | beforeFiling
  /-- (b) when filing, where service before filing was not possible. -/
  | atFiling
  | afterFiling
  | notServed
  deriving DecidableEq, Repr

/-- Para 1.7: service on one person (the defendant or an interested party)
complies, and the person was told of the nature of the application and their
right to make representations. -/
def serviceComplies (t : ServiceTiming) (priorServicePossible advised : Bool) : Bool :=
  advised && match t with
    | .beforeFiling => true
    | .atFiling => !priorServicePossible
    | _ => false

/-- Service at filing is not enough where service beforehand was possible. -/
theorem at_filing_needs_impossibility :
    serviceComplies .atFiling true true = false := rfl

/-! ## Para 1.8: consideration by the court (structural) -/

/-- Para 1.8: the court considers the application within the time requested
wherever possible, may make any appropriate order, and wherever possible lets
the defendant and interested parties make representations. -/
structure Consideration where
  withinTimeRequested : Bool
  representationsInvited : Bool
  /-- A direction for an oral hearing within a specified time. -/
  oralHearingDirected : Bool
  deriving DecidableEq, Repr

/-! ## Section II: urgent applications for interim relief -/

/-- Paras 2.1–2.4: the requirements of an application for interim relief. -/
structure InterimReliefApplication where
  /-- 2.1: the grounds set out clearly and concisely. -/
  groundsStated : Bool
  /-- 2.2: supported by a witness statement verified by a statement of
  truth. -/
  witnessStatement : Bool
  /-- 2.2: covers all matters a court would reasonably consider material. -/
  materialMattersCovered : Bool
  /-- 2.3: identifies matters both supporting and undermining the
  application. -/
  fullAndFrankDisclosure : Bool
  /-- 2.4: includes a draft order setting out the relief. -/
  draftOrder : Bool
  deriving DecidableEq, Repr

def InterimReliefApplication.complies (a : InterimReliefApplication) : Bool :=
  a.groundsStated && a.witnessStatement && a.materialMattersCovered
    && a.fullAndFrankDisclosure && a.draftOrder

/-- An application that leaves out matters undermining it never complies
with para 2.3. -/
theorem must_disclose_adverse (a : InterimReliefApplication)
    (h : a.fullAndFrankDisclosure = false) : a.complies = false := by
  simp [InterimReliefApplication.complies, h]

/-! ## Section III: expedition -/

/-- Paras 3.1–3.2: an application for expedition. -/
structure ExpeditionApplication where
  /-- 3.1: why expedition is necessary. -/
  reasons : Bool
  /-- 3.1: the position of the defendant and interested parties. -/
  othersPositionStated : Bool
  /-- 3.1: in default, the steps taken to find out that position. -/
  stepsToAscertain : Bool
  /-- 3.2: a draft order with the timetable requested. -/
  draftTimetable : Bool
  deriving DecidableEq, Repr

def ExpeditionApplication.complies (a : ExpeditionApplication) : Bool :=
  a.reasons && (a.othersPositionStated || a.stepsToAscertain) && a.draftTimetable

/-! ## Section IV: other applications for interim relief -/

/-- Para 4.1: how a non-urgent application for interim relief is made. -/
inductive OtherInterimRoute
  /-- Included in the claim form. -/
  | inClaimForm
  /-- By application notice in Form N244. -/
  | n244
  deriving DecidableEq, Repr

/-- Para 4.1: paras 2.1–2.4 apply to such applications whichever route is
used, so the requirements are those of `InterimReliefApplication.complies`. -/
def otherInterimComplies (_route : OtherInterimRoute) (a : InterimReliefApplication) : Bool :=
  a.complies

theorem same_requirements (a : InterimReliefApplication) :
    otherInterimComplies .inClaimForm a = otherInterimComplies .n244 a := rfl

/-! ## Dated examples -/

abbrev ymd := Date.ofYMD

/-- Thursday 4 March 2027 at 4.30pm is within the hours in para 1.1; at
4.31pm the out-of-hours judge deals with it. -/
example : urgentForum (Instant.at (ymd 2027 3 4) 16 30) = .administrativeCourt := by decide
example : urgentForum (Instant.at (ymd 2027 3 4) 16 31) = .outOfHoursJudge := by decide

/-- Saturday 6 March 2027 at noon is outside the hours. -/
example : urgentForum (Instant.at (ymd 2027 3 6) 12 0) = .outOfHoursJudge := by decide

/-- Easter Monday, 29 March 2027, is a weekday, and para 1.1 does not
exclude bank holidays. -/
example : urgentForum (Instant.at (ymd 2027 3 29) 11 0) = .administrativeCourt := by decide

end PD54B
end CPR
