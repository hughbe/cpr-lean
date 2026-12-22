import CPR.Part82.Main

/-!
# CPR Part 82 (continued): declarations under s 6 Justice and Security Act 2013

This file covers Sections III to VI of Part 82 (rr 82.19–82.32): notification of the
Secretary of State, notice of intention to apply for a declaration (and its
effect on default judgment under r 12.3(3)(d)), the application and its
directions, the special advocate's position statement, review and revocation
of declarations, review of certification, and appeals. The rule-status table
for the whole Part, the sources and the differences between them are in
`CPR/Part82/Main.lean`.
-/

namespace CPR
namespace Part82

open Date Part02

/-- r 82.19: Section III concerns applications under s 6(2) for a
declaration that the proceedings are proceedings in which a closed material
application may be made. Structural. -/
def sectionIIIConcerns : Matter := .declarationApplication

/-! ## r 82.20: notification to a Secretary of State who is not a party -/

/-- r 82.20(4): the Secretary of State's possible responses. -/
inductive SoSResponse
  /-- (a) confirms an intention to apply for a declaration. -/
  | willApply
  /-- (b) confirms no intention to apply. -/
  | willNotApply
  /-- (c) requests further time to consider. -/
  | requestsTime
  deriving DecidableEq, Repr

/-- r 82.20(4): the response is due within 14 days of notification. -/
abbrev responseInTime (cal : Calendar) (notified responded : Date) : Prop :=
  withinDaysAfter cal 14 notified responded

/-- The court's power or duty to stay under r 82.20(5). -/
inductive StayPower
  | mustStay
  | mayStay
  deriving DecidableEq, Repr

/-- **r 82.20(5)**: once the Secretary of State has been notified the court
may stay; it must stay if the response is (a) or (c). -/
def stay : Option SoSResponse → StayPower
  | some .willApply | some .requestsTime => .mustStay
  | _ => .mayStay

/-- A request for more time compels a stay just as an intention to apply does. -/
example : stay (some .requestsTime) = .mustStay ∧ stay (some .willNotApply) = .mayStay := by decide

/-- r 82.20(2)(a)(ii), (3)(a): pending the Secretary of State's response, the
party must not disclose the material unless and to the extent the court
directs. -/
def partyMayDisclose (courtDirects : Bool) : Bool := courtDirects

/-! ## r 82.21: notice of intention to apply for a declaration -/

/-- A person's intended s 6(2) application. -/
structure Intention where
  /-- The day the r 82.21(1)(a) notice was served. -/
  noticeServed : Date
  /-- Served on the court, on every other party and (if not a party) on the
  Secretary of State. -/
  servedOnAll : Bool
  /-- When (if ever) the application was made. -/
  applicationMade : Option Date
  /-- When (if ever) the application (or the intention) was dealt with. -/
  dealtWith : Option Date
  deriving Repr

namespace Intention

/-- **r 82.21(1)(a)**: the application is made in time if the notice was
served on all those required at least 14 days before it. -/
abbrev applicationInTime (cal : Calendar) (x : Intention) (applied : Date) : Prop :=
  x.servedOnAll = true ∧ atLeastDaysBefore cal 14 applied x.noticeServed

/-- Fourteen clear days: the application may be made no earlier than the
15th day after the notice. -/
theorem applicationInTime_iff (cal : Calendar) (x : Intention) (applied : Date) :
    x.applicationInTime cal applied ↔
      x.servedOnAll = true ∧ x.noticeServed.num + 15 ≤ applied.num := by
  simp only [applicationInTime, atLeastDaysBefore_long cal (by decide : 5 < 14)]

/-- r 12.3(3)(d): on day `t` notice has been given and the application has
not been dealt with. -/
def pendingOn (x : Intention) (t : Date) : Bool :=
  decide (x.noticeServed.num ≤ t.num) && !(x.dealtWith.any (·.num ≤ t.num))

/-- The r 12.3(3) bars with this notice taken into account on day `t`. -/
def withNotice (b : Part12.Bars) (x : Intention) (t : Date) : Part12.Bars :=
  { b with pendingJSADeclaration := b.pendingJSADeclaration || x.pendingOn t }

end Intention

/-- **r 82.21 / r 12.3(3)(d)**: while notice of an intended s 6(2)
application is outstanding, no default judgment may be obtained, whatever
the defendant's default. -/
theorem notice_bars_default_judgment (c : Part12.Claim) (t : Date)
    (h : c.bars.pendingJSADeclaration = true) : ¬ c.mayObtainDefaultJudgment t := by
  rintro ⟨-, -, -, hb⟩
  simp [Part12.Bars.any, h] at hb

/-- The same, starting from the notice itself: once a r 82.21 notice has been
served and until the application is dealt with, the claim cannot go to
default judgment. -/
theorem pending_notice_bars (c : Part12.Claim) (x : Intention) (t : Date)
    (h : x.pendingOn t = true) :
    ¬ ({ c with bars := Intention.withNotice c.bars x t } : Part12.Claim).mayObtainDefaultJudgment t :=
  notice_bars_default_judgment _ t (by simp [Intention.withNotice, h])

/-- Notice served on Monday 1 June 2026: the application may be made on
Tuesday 16 June 2026 but not on Monday 15 June. -/
example : (Intention.mk (ofYMD 2026 6 1) true none none).applicationInTime
    Calendar.englandWales (ofYMD 2026 6 16) := by decide

example : ¬ (Intention.mk (ofYMD 2026 6 1) true none none).applicationInTime
    Calendar.englandWales (ofYMD 2026 6 15) := by decide

/-- The notice bars default judgment from the day it is served until the
day the application is dealt with (here 20 July 2026). -/
example : (Intention.mk (ofYMD 2026 6 1) true (some (ofYMD 2026 6 16))
    (some (ofYMD 2026 7 20))).pendingOn (ofYMD 2026 7 19) = true ∧
    (Intention.mk (ofYMD 2026 6 1) true (some (ofYMD 2026 6 16))
    (some (ofYMD 2026 7 20))).pendingOn (ofYMD 2026 7 20) = false := by decide

/-- r 82.21(1)(b), (2)–(3): the person may at any time apply for a stay
pending the application or its consideration; the court may stay on that
application or of its own motion, on conditions (including a time for
applying or confirming no application). -/
def mayStayUnder82_21 (stayApplied courtOwnMotion : Bool) : Bool := stayApplied || courtOwnMotion

/-! ## r 82.22: the application for a declaration -/

structure DeclarationApplication where
  applicantIsSoS : Bool
  /-- (1)(a) statement of reasons and any additional written submissions. -/
  statementOfReasons : Bool
  /-- (1)(b) the material for which the first s 6 condition is said to be met. -/
  material : Bool
  /-- (1)(c) details of any special advocate already appointed. -/
  saDetails : Bool
  /-- (2) for the Secretary of State: reasons for not claiming public
  interest immunity (or advising another to). -/
  reasonsForNoPII : Bool
  deriving DecidableEq, Repr

/-- r 82.22(1)–(2). -/
def DeclarationApplication.complete (a : DeclarationApplication) : Bool :=
  a.statementOfReasons && a.material && a.saDetails && (!a.applicantIsSoS || a.reasonsForNoPII)

/-- The Secretary of State must always explain why public interest immunity
was not claimed. -/
theorem sos_must_explain_pii (a : DeclarationApplication) (hs : a.applicantIsSoS = true)
    (hp : a.reasonsForNoPII = false) : a.complete = false := by
  simp [DeclarationApplication.complete, hs, hp]

/-! ## r 82.23: directions for hearing of the application -/

/-- r 82.23(1A): the closed documents the court may direct. -/
inductive DraftClosed
  | summary
  | defence
  deriving DecidableEq, Repr

/-- r 82.23(1A): a draft closed summary may be directed where necessary; a
draft closed defence only after first considering whether a summary is
sufficient.

[QA r82-23-1a-b] Paragraph (1A) ends "as the court considers appropriate
(“a draft closed defence”);", with a semicolon, although (1B) is a separate
paragraph. The slip has no effect on the rule. -/
def DraftClosed.mayDirect (necessary summaryConsidered : Bool) : DraftClosed → Bool
  | .summary => necessary
  | .defence => necessary && summaryConsidered

/-- r 82.23(1C): "A draft closed defence is not a statement of case."

Modelling choice: r 82.23(1C) speaks only of the draft closed defence. The
draft closed summary, which r 82.23(1A)(a) calls "a draft response
document", is treated in the same way. -/
def DraftClosed.isStatementOfCase (_ : DraftClosed) : Bool := false

/-- r 82.23(1B)(a): disclosed only to the r 82.3(2) closed recipients. -/
def DraftClosed.mayDisclose (_ : DraftClosed) (sos : SoSPosition) (r : Recipient) : Bool :=
  closedRecipient sos r

/-- r 82.23(1B)(b): a draft closed summary or draft closed defence "shall not
be relied upon other than in determining whether to make a declaration under
section 6(2) of the Act". -/
def DraftClosed.mayBeReliedOn (_ : DraftClosed) (determiningDeclaration : Bool) : Bool :=
  determiningDeclaration

/-- r 82.23(1): a directions hearing must be directed unless the application
can be determined on the papers. [QA r82-23-1a-1c] On legislation.gov.uk the
closing words of paragraph (1) ("and must give directions for a directions
hearing unless …") are printed after (1A)–(1C); they belong to paragraph (1),
after which S.I. 2025/893 r 11(2) inserted (1A)–(1C). -/
def directionsHearingRequired (onPapers : Bool) : Bool := !onPapers

/-! ## rr 82.24–82.26: after the application -/

/-- r 82.24: the applicant's notice of outcome. -/
structure OutcomeNotice where
  determined : Date
  served : Date
  /-- The notice states only whether the application was granted or refused. -/
  onlyGrantedOrRefused : Bool
  deriving DecidableEq, Repr

/-- r 82.24(1)–(2): served within 7 days of the determination and limited
to the outcome. -/
abbrev OutcomeNotice.complies (cal : Calendar) (n : OutcomeNotice) : Prop :=
  withinDaysAfter cal 7 n.determined n.served ∧ n.onlyGrantedOrRefused = true

theorem outcome_notice_window (cal : Calendar) (n : OutcomeNotice) (h : n.complies cal) :
    n.served.num ≤ n.determined.num + 7 :=
  ((withinDaysAfter_long cal (by decide) _ _).mp h.1).2

/-- r 82.25: on a declaration the court must join the Secretary of State as
a party, unless already a party or the Secretary of State notifies the court
in writing of not wishing to be joined. -/
def mustJoinSoS (declarationMade sosIsParty sosDeclinesInWriting : Bool) : Bool :=
  declarationMade && !sosIsParty && !sosDeclinesInWriting

/-- r 82.26: the directions the court must give after a declaration.
Structural. -/
structure DirectionsAfterDeclaration where
  /-- (1) further case management and/or a directions hearing. -/
  caseManagement : Bool
  /-- (2)(a) a hearing of a closed material application, unless on the papers. -/
  closedMaterialHearing : Bool
  /-- (2)(b) a date for written evidence and submissions. -/
  timetable : Bool
  deriving DecidableEq, Repr

def DirectionsAfterDeclaration.complies (d : DirectionsAfterDeclaration) (onPapers : Bool) : Bool :=
  d.caseManagement && (onPapers || (d.closedMaterialHearing && d.timetable))

/-! ## r 82.26A: special advocate's position statement -/

structure PositionStatement where
  /-- Limited to matters arising substantially out of undisclosed sensitive
  material (r 82.26A(1)). -/
  limitedToClosedMatters : Bool
  /-- Contradicts the represented party's statement of case or grounds
  (forbidden by r 82.26A(2)). -/
  contradictsParty : Bool
  /-- The day the court gave permission to withhold sensitive material. -/
  permissionGiven : Date
  filed : Date
  deriving DecidableEq, Repr

namespace PositionStatement

/-- r 82.26A(1)–(3): within scope, not contradictory, and filed within 28
days after permission to withhold (or such other period as directed). -/
abbrev valid (cal : Calendar) (directedDays : Option Nat) (p : PositionStatement) : Prop :=
  p.limitedToClosedMatters = true ∧ p.contradictsParty = false
    ∧ withinDaysAfter cal (directedDays.getD 28) p.permissionGiven p.filed

/-- r 82.26A(5): disclosed only to the court, the relevant person and the
Secretary of State (where not the relevant person but a party). -/
def mayDisclose (sos : SoSPosition) : Recipient → Bool
  | .court | .relevantPerson => true
  | .secretaryOfState => !sos.isRelevantPerson && sos.isParty
  | _ => false

/-- The position statement never goes to the represented party. -/
theorem not_to_represented_party (sos : SoSPosition) :
    mayDisclose sos .speciallyRepresentedParty = false := rfl

/-- r 82.26A(7): no statement of truth (r 22.1) is needed. -/
def needsStatementOfTruth : Bool := false

/-- A position statement that contradicts the represented party's case is
never valid. -/
theorem no_contradiction (cal : Calendar) (o : Option Nat) (p : PositionStatement)
    (h : p.contradictsParty = true) : ¬ p.valid cal o := by
  rintro ⟨-, h', -⟩; simp_all

end PositionStatement

/-- Permission to withhold given on 2 November 2026: the position statement
is due by 30 November 2026. -/
example : (PositionStatement.mk true false (ofYMD 2026 11 2) (ofYMD 2026 11 30)).valid
    Calendar.englandWales none := by decide

example : ¬ (PositionStatement.mk true false (ofYMD 2026 11 2) (ofYMD 2026 12 1)).valid
    Calendar.englandWales none := by decide

/-! ## Section IV (rr 82.27–82.30): review and revocation -/

/-- r 82.28(3), r 82.29(3): each party (and the Secretary of State) and the
special advocate respond within 28 days of the court's notification. -/
abbrev revocationResponseInTime (cal : Calendar) (notified responded : Date) : Prop :=
  withinDaysAfter cal 28 notified responded

/-- r 82.28(5), r 82.29(5), r 82.31(7): a hearing under these rules takes
place in the absence of the represented party and its lawyer. -/
def representedPartyMayAttendReviewHearing : Bool := false

/-- r 82.29(1): an application for revocation under s 7(4)(a). -/
structure RevocationApplication where
  statementOfReasons : Bool
  writtenSubmissions : Bool
  deriving DecidableEq, Repr

def RevocationApplication.complete (a : RevocationApplication) : Bool :=
  a.statementOfReasons && a.writtenSubmissions

/-- r 82.30(4): when the pre-trial disclosure exercise is complete. -/
structure DisclosureState where
  /-- r 31.5(2) applies to the claim (multi-track, other than personal
  injury). -/
  rule31_5_2Applies : Bool
  /-- Disclosure equivalent to standard disclosure completed. -/
  standardEquivalentDone : Bool
  /-- Disclosure equivalent to that directed under r 31.5(7)–(8) completed. -/
  directedEquivalentDone : Bool
  deriving DecidableEq, Repr

def DisclosureState.complete (d : DisclosureState) : Bool :=
  if d.rule31_5_2Applies then d.directedEquivalentDone else d.standardEquivalentDone

/-- **r 82.30(1)**: once pre-trial disclosure is complete in proceedings
with a declaration, the court must review the declaration. -/
def formalReviewDue (declarationInForce : Bool) (d : DisclosureState) : Bool :=
  declarationInForce && d.complete

/-- r 82.30(2)–(3): if the declaration may no longer serve the fair and
effective administration of justice, the court follows r 82.28(2)–(5);
otherwise it may so declare without a hearing. -/
inductive ReviewOutcome
  | proceedUnder82_28
  | declareContinuesWithoutHearing
  deriving DecidableEq, Repr

def reviewOutcome (mayNoLongerServeJustice : Bool) : ReviewOutcome :=
  if mayNoLongerServeJustice then .proceedUnder82_28 else .declareContinuesWithoutHearing

/-! ## r 82.31: review of certification under s 18 -/

/-- The court seised of the proceedings in which the certificate issued. -/
inductive Seised
  | highCourt
  | countyCourt
  | courtOfAppeal
  deriving DecidableEq, Repr

inductive FilingCourt
  | highCourt
  | courtOfAppeal
  deriving DecidableEq, Repr

/-- r 82.31(2): the High Court if the High Court or County Court is seised;
the Court of Appeal if it is. -/
def certificateCourt : Seised → FilingCourt
  | .highCourt | .countyCourt => .highCourt
  | .courtOfAppeal => .courtOfAppeal

/-- r 82.31(4)–(5): the response timetable.

Modelling choice: r 82.31(4) requires the Secretary of State to "file, and
serve upon the special advocate" the response within 28 days, and r 82.31(5)
runs the special advocate's 28 days from "being served under paragraph (4)".
The model uses one date, `sosResponded`, for the filing of the response and
its service on the special advocate. -/
structure CertificateReview where
  notified : Date
  /-- The Secretary of State's response: within 28 days of notification. -/
  sosResponded : Date
  /-- The special advocate's response: within 28 days of service of the
  Secretary of State's response. -/
  saResponded : Date
  deriving DecidableEq, Repr

abbrev CertificateReview.timely (cal : Calendar) (r : CertificateReview) : Prop :=
  withinDaysAfter cal 28 r.notified r.sosResponded
    ∧ withinDaysAfter cal 28 r.sosResponded r.saResponded

/-- If both respond in time, the whole exchange is over within 56 days of
notification. -/
theorem certificate_exchange_bound (cal : Calendar) (r : CertificateReview) (h : r.timely cal) :
    r.saResponded.num ≤ r.notified.num + 56 := by
  have h1 := (withinDaysAfter_long cal (by decide) _ _).mp h.1
  have h2 := (withinDaysAfter_long cal (by decide) _ _).mp h.2
  omega

/-- r 82.28(4), r 82.29(4), r 82.31(6): what the court does on or after
receipt of the responses. Under r 82.28(4) the court "may" take one of the
two courses; under rr 82.29(4) and 82.31(6) it "must".

[QA r82-31-6-a-i] r 82.31(6)(a)(i) describes the hearing as one "to
determine whether the certificate should be revoked". The application under
r 82.31(1) is "to have a certificate issued under section 17(3)(e) of the
Act set aside", and r 82.31(4)(a), (4)(b) and (5)(a) speak of "the setting
aside of the certificate". "Revoked" is the word rr 82.28(4)(a)(i) and
82.29(4)(a)(i) use of a declaration. Modelling choice: the hearing under
r 82.31(6)(a)(i) determines whether the certificate should be set aside. -/
inductive AfterResponses
  /-- (a): directions for a hearing, with a date and time for written
  evidence and submissions. -/
  | directHearing
  /-- (b): determine the issue without a hearing. -/
  | determineWithoutHearing
  deriving DecidableEq, Repr

/-! ## r 82.32: appeals -/

/-- r 82.32: Part 52 applies to the appeal subject to r 82.2, Section II of
Part 82 and service of the appellant's notice on any special advocate.

[QA r82-32-2-b] r 82.32(2)(b) reads "Section 2 of this Part". The Sections
of Part 82 are numbered I to VI, and Section II is headed "General
provisions". Modelling choice: "Section 2" is read as Section II. -/
structure AppealModification where
  subjectTo82_2 : Bool
  subjectToSectionII : Bool
  noticeServedOnSA : Bool
  deriving DecidableEq, Repr

def AppealModification.complies (a : AppealModification) (saAppointed : Bool) : Bool :=
  a.subjectTo82_2 && a.subjectToSectionII && (!saAppointed || a.noticeServedOnSA)

/-- r 82.32(2)(a) makes the appeal subject to r 82.2. The rules of Part 82
that apply on the appeal are interpreted under the objective as qualified by
r 82.2, not under the unqualified r 1.1 objective. -/
theorem appeal_objective :
    Part01.governingObjective (.interpretingRule 82) = .subjectTo "82.2" := by
  decide

end Part82
end CPR
