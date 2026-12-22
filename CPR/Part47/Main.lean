import CPR.Part02.Time

/-!
# CPR Part 47: Procedure for detailed assessment of costs and default provisions

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/47>
(the definitive text, up to date to 11 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-47-procedure-for-detailed-assessment>
(page "Updated: Wednesday, 6 April 2022"). legislation.gov.uk heads the Part
"PROCEDURE FOR DETAILED ASSESSMENT OF COSTS AND DEFAULT PROVISIONS", and
Practice Direction 47 has the same title. The justice.gov.uk page is headed
"PART 47 – PROCEDURE FOR ASSESSMENT OF COSTS AND DEFAULT PROVISIONS", without
"DETAILED" [QA part47-heading].

The Part is in three files, each of which type-checks on its own:
* `CPR/Part47/Main.lean` (this file): rr 47.1–47.14 — the timetable for
  commencement, sanctions for delay, points of dispute, default costs
  certificates, replies and requests for a hearing;
* `CPR/Part47/Provisional.lean`: r 47.15 (provisional assessment);
* `CPR/Part47/Rest.lean`: rr 47.16–47.24 (certificates, legal aid and fund
  assessments, costs of the assessment and Part 36 offers in it, appeals from
  authorised court officers).

Two figures the rules leave to Practice Direction 47 are read from it,
because the rules cannot be applied without them (PD 47 page, "Updated:
Wednesday, 6 April 2022"):
* PD 47 para 14.1: the r 47.15(1) limit for provisional assessment is
  **£75,000**;
* PD 47 para 10.7: the fixed costs in a default costs certificate
  (r 47.11(3)) are **£80** plus the court fee on issue of the certificate.

Money is in **pence** throughout.

| Rule | Subject | Status |
|---|---|---|
| r 47.1 | No detailed assessment until the conclusion of the proceedings unless ordered | formalised |
| r 47.2 | No stay pending appeal unless the court orders | formalised |
| r 47.3 | Powers of an authorised court officer and their exceptions; objection | formalised |
| r 47.4 | Venue: appropriate office; Costs Office; other County Court hearing centre | formalised (the meaning of "appropriate office" is in PD 47 and is an input) |
| r 47.5 | Application of Section II | formalised |
| r 47.6 | Commencement by service of notice, bill (and breakdown); relevant persons become parties | formalised ((1)(c): "a breakdown of the costs claimed for each phase of the proceedings") |
| r 47.7 | Table: 3 months from judgment / lifting of stay / discontinuance / dismissal of set-aside / Part 36 right to costs | formalised |
| r 47.8 | Sanction for delay in commencing: unless order (costs), or interest only | formalised (when each sanction is available); (4)–(5) legal aid substitution formalised |
| r 47.9 | Points of dispute within 21 days; late points; when a default costs certificate may be requested or issued | formalised |
| r 47.10 | Agreed costs: either party may apply for a certificate at the r 47.4 venue | formalised |
| r 47.11 | Default costs certificate: request, order to pay, fixed costs (£80 + fee), copy to charity | formalised |
| r 47.12 | Setting aside: mandatory if not entitled; discretionary for good reason; copy to charity | formalised |
| r 47.13 | Optional reply within 21 days after service of the points of dispute | formalised |
| r 47.14 | Request for hearing within 3 months of expiry of the commencement period; sanctions; who may be heard; items; appeal time | formalised |
| r 47.15 | Provisional assessment (≤ £75,000, commenced on/after 1 April 2013); £1,500 cap; 21-day request for oral hearing; 14 days' notice; 20% costs rule (`Provisional.lean`) | formalised ((2)–(4) structural: procedure in PD 47 para 14) |
| r 47.16 | Interim costs certificate (`Rest.lean`) | formalised |
| r 47.17 | Final costs certificate; completed bill within 14 days (`Rest.lean`) | formalised |
| r 47.18 | Legal aid assessments (`Rest.lean`) | formalised (with a gap the rule leaves) |
| r 47.19 | Assessment out of another fund (`Rest.lean`) | formalised |
| r 47.20 | Costs of the assessment; Part 36 as modified (`Rest.lean`) | formalised (Part 36 from `CPR.Part36`, read with the r 47.20(4) modifications) |
| r 47.21 | Right of appeal from an authorised court officer (`Rest.lean`) | formalised |
| r 47.22 | Appeal to a costs judge or district judge of the High Court (`Rest.lean`) | formalised |
| r 47.23 | Appeal notice within 21 days; court's steps (`Rest.lean`) | formalised |
| r 47.24 | Re-hearing; any order (`Rest.lean`) | structural |

Counts for the whole Part (24 rules): 23 formalised, 0 partial,
1 structural (r 47.24), 0 omitted.

r 47.6(1)(c) reads "(c) if required by Practice Direction 47, a breakdown
of the costs claimed for each phase of the proceedings" on
legislation.gov.uk ("if required by Practice Direction 47," substituted by
S.I. 2017/889 r 5(a)(ii), 1 October 2017). [QA r47-6-1-c] The justice.gov.uk
page prints "(c) if required by Practice Direction 47," and nothing after it,
so it never says what must be served; r 47.6(2) there ("the bill and, if
required by Practice Direction 47, the breakdown") still shows that the
breakdown is meant. The model follows legislation.gov.uk.

Rules 44.11 (misconduct), 46.4, 46.8 (wasted costs) and 52.12 appear here
only as the names of powers or of the time for appealing (`Power`,
`appealTimeRunsFrom`); r 47.3 and r 47.14(7) turn on which power or which
hearing is in question, not on the conditions of those rules, so the facts
they decide are inputs.

## Source check

As at 14 December 2026,
<https://www.legislation.gov.uk/uksi/1998/3132/part/47> states for this
Part it is "up to date with all changes known to be in force on or
before **11 December 2026**" (not 14 December like the neighbouring Parts);
its outstanding-changes box lists only S.I. 2026/97 r 7(3)(c), (4),
inserting rr 77.1A(c) and 77.2A, which do not touch Part 47. The latest
amendment to Part 47 shown is S.I. 2022/101 r 14 (r 47.3(1)(b)(ii),
6 April 2022), already reflected on the justice.gov.uk page. Differences
from justice.gov.uk:

* Part heading: legislation.gov.uk reads "PROCEDURE FOR DETAILED ASSESSMENT
  OF COSTS AND DEFAULT PROVISIONS" (Part substituted by S.I. 2013/262, in
  force 1 April 2013); the justice.gov.uk page heading and browser title omit
  "DETAILED" [QA part47-heading].
* r 47.6(1)(c): truncated on justice.gov.uk; full text on legislation.gov.uk
  (see above), which the model follows [QA r47-6-1-c].
* r 47.8(3)(b): both sites read "later than the period specified in rule
  47.7". r 47.8(1) covers a period specified "(a) in rule 47.7; or (b) by any
  direction of the court", and r 47.14(4)(b) reads "later than the period
  specified in paragraph (1)" [QA r47-8-3-b]; see
  `Timetable.commencementDelay`.
* r 47.15(2): both sites read "as modified by paragraph 14 Practice
  Direction 47", without "of" [QA r47-15-2]; see `Provisional.lean`.
* r 47.18(5): both sites read "Where paragraph (3) does not apply", which
  leaves without a procedure the case where notice of the client's interest
  has been given but there is no paragraph (4) certificate [QA r47-18-5]; see
  `LegalAidRequest.firstStep` in `Rest.lean`.
* Section VI heading: legislation.gov.uk reads "Detailed Assessment
  Procedure for Costs of A LSC Funded Client or [, an Assisted Person or
  Person to Whom Legal Aid is Made Available] where Costs are Payable out of
  the Community Legal Service Fund [or by the Lord Chancellor under Part 1 of
  the Legal Aid, Sentencing and Punishment of Offenders Act 2012]". S.I.
  2013/534 Sch para 2(c)(i) substituted ", an Assisted Person or Person to
  Whom Legal Aid is Made Available" for "or an Assisted Person", but
  legislation.gov.uk kept the replaced "or", so the heading reads "Client or ,
  an Assisted Person". The law has no "or" there; justice.gov.uk applies the
  amendment correctly [QA part47-s6-heading].
* r 47.18 heading and r 47.18(1): both sites say "Community Legal Services
  Fund"; the fund (Access to Justice Act 1999 s 5), r 47.8(4), r 47.19(1) and
  the Section VI heading say "Community Legal Service Fund" [QA r47-18-1].
* r 47.8(4) still treats "the Legal Services Commission" as the paying party
  [QA r47-8-4]; see `LegalAidPayer`.
* Contents table (legislation.gov.uk): S.I. 2013/534 amended the Section VI
  and r 47.18 headings but not the contents table, which still reads
  "SECTION VI – DETAILED ASSESSMENT PROCEDURE FOR COSTS OF A LSC FUNDED
  CLIENT OR AN ASSISTED PERSON WHERE COSTS ARE PAYABLE OUT OF THE COMMUNITY
  LEGAL SERVICE FUND" and "Detailed assessment procedure where costs are
  payable out of the community legal service fund"; its r 47.24 entry reads
  "Powers of court on appeal", the heading "Powers of the court on appeal".
  The justice.gov.uk contents table shows the amended Section VI heading
  [QA part47-contents-section-vi-r47-18].
* Otherwise only typography: justice.gov.uk prints "district judge" in lower
  case in rr 47.3(2) and 47.22 (legislation.gov.uk: "District Judge"), sets
  headings in a different case, uses single quotes and runs footnote numbers
  into Act years [QA b3-part47]. No differences of substance.

PD 47 (justice.gov.uk page, still "Updated: Wednesday, 6 April 2022"):
para 14.1 (£75,000) and para 10.7 (£80 plus the court fee) unchanged; none
of the 163rd–199th Practice Direction Updates amends PD 47.
-/

namespace CPR
namespace Part47

open Date Part02

/-! ## Section I: general rules about detailed assessment -/

/-! ### r 47.1: time when detailed assessment may be carried out -/

/-- The facts that decide whether costs may be assessed by the detailed
procedure now (r 47.1). -/
structure Timing where
  /-- The proceedings (or the relevant part of them) have concluded; PD 47
  para 1.1 says when that is. -/
  proceedingsConcluded : Bool
  /-- The court has ordered the costs to be assessed immediately. -/
  immediateAssessmentOrdered : Bool
  deriving DecidableEq, Repr

/-- r 47.1: the general rule is no detailed assessment before the
conclusion of the proceedings, but the court may order it immediately. -/
abbrev Timing.mayAssess (t : Timing) : Prop :=
  t.proceedingsConcluded = true ∨ t.immediateAssessmentOrdered = true

/-- **r 47.1**: without an order for immediate assessment, costs cannot be
assessed by the detailed procedure while the proceedings are still going. -/
theorem Timing.not_before_conclusion (t : Timing) (h1 : t.proceedingsConcluded = false)
    (h2 : t.immediateAssessmentOrdered = false) : ¬ t.mayAssess := by
  simp [Timing.mayAssess, h1, h2]

/-! ### r 47.2: no stay pending appeal -/

/-- An appeal against the order for costs (or the substantive decision). -/
structure PendingAppeal where
  /-- An appeal is pending. -/
  appealPending : Bool
  /-- The court has ordered that detailed assessment be stayed. -/
  stayOrdered : Bool
  deriving DecidableEq, Repr

/-- r 47.2: detailed assessment is stayed only if the court so orders. -/
abbrev PendingAppeal.assessmentStayed (a : PendingAppeal) : Prop := a.stayOrdered = true

/-- **r 47.2**: an appeal on its own never stays detailed assessment. -/
theorem PendingAppeal.appeal_alone_no_stay (a : PendingAppeal) (h : a.stayOrdered = false) :
    ¬ a.assessmentStayed := by
  simp [PendingAppeal.assessmentStayed, h]

/-! ### r 47.3: powers of an authorised court officer -/

/-- Who makes the detailed assessment. -/
inductive Assessor
  | authorisedCourtOfficer
  | costsJudge
  | districtJudge
  deriving DecidableEq, Repr

/-- Powers of the court relevant to r 47.3(1). -/
inductive Power
  /-- The general powers of the court when making a detailed assessment. -/
  | general
  /-- (1)(a) a wasted costs order (r 46.8). -/
  | wastedCosts
  /-- (1)(b)(i) an order under r 44.11 (misconduct). -/
  | misconduct
  /-- (1)(b)(ii) r 47.8 sanction for delay in commencing. -/
  | delayInCommencing
  /-- (1)(b)(ii) r 47.14(3)–(4) sanction for delay in requesting a hearing. -/
  | delayInRequestingHearing
  /-- (1)(b)(iii) an order under r 47.3(2) on an objection. -/
  | orderOnObjection
  /-- (1)(c) assessing costs payable to a solicitor by the solicitor's own
  client; the flag records whether they are assessed under r 46.4 (money
  payable to a child or protected party). -/
  | solicitorClient (underRule46_4 : Bool)
  deriving DecidableEq, Repr

/-- r 47.3(1): an authorised court officer has all the court's powers on a
detailed assessment except those listed.

Modelling choice: the rule restricts only authorised court officers, so a
costs judge or district judge is modelled as having every listed power. -/
def Assessor.hasPower : Assessor → Power → Bool
  | .authorisedCourtOfficer, .general => true
  | .authorisedCourtOfficer, .solicitorClient b => b
  | .authorisedCourtOfficer, _ => false
  | _, _ => true

/-- **r 47.3(1)(b)(ii)**: an authorised court officer can impose neither of
the delay sanctions (r 47.8, r 47.14(3)–(4)), nor make a wasted costs or
misconduct order. The official text prints the cross-reference as
"47.14.(3) and (4)", with a stray full stop; the model reads r 47.14(3) and
(4) [QA r47-3-1-b-ii]. -/
theorem aco_cannot_sanction :
    Assessor.authorisedCourtOfficer.hasPower .delayInCommencing = false ∧
    Assessor.authorisedCourtOfficer.hasPower .delayInRequestingHearing = false ∧
    Assessor.authorisedCourtOfficer.hasPower .wastedCosts = false ∧
    Assessor.authorisedCourtOfficer.hasPower .misconduct = false := by decide

/-- **r 47.3(1)(c)**: an authorised court officer assesses solicitor-and-own-
client costs only under r 46.4. -/
theorem aco_solicitor_client (b : Bool) :
    Assessor.authorisedCourtOfficer.hasPower (.solicitorClient b) = b := by
  cases b <;> rfl

/-- r 47.3(2): where a party objects to assessment by an authorised court
officer, the court may order it to be made by a costs judge or a district
judge. The power exists only on an objection. -/
abbrev mayOrderJudicialAssessment (partyObjects : Bool) (to : Assessor) : Prop :=
  partyObjects = true ∧ to ≠ .authorisedCourtOfficer

/-! ### r 47.4: venue -/

/-- The court in which the costs were incurred or assessment proceeds. -/
inductive CourtLevel
  | highCourt
  | countyCourt
  deriving DecidableEq, Repr

/-- The place at which applications and requests must be made or filed. -/
inductive Venue
  /-- r 47.4(1): the appropriate office, as PD 47 defines it. -/
  | appropriateOffice
  /-- r 47.4(2): the Costs Office, if the court so directs. -/
  | costsOffice
  /-- r 47.4(3): another County Court hearing centre, if so directed. -/
  | otherCountyCourtHearingCentre
  deriving DecidableEq, Repr

/-- r 47.4(2)–(3): whether the court may direct that a venue is to be the
appropriate office. Any court may direct the Costs Office; only the County
Court may direct another County Court hearing centre. -/
def mayDirectVenue (court : CourtLevel) : Venue → Bool
  | .appropriateOffice => true
  | .costsOffice => true
  | .otherCountyCourtHearingCentre => court == .countyCourt

/-- r 47.4(4): a direction under r 47.4(3) does not require the proceedings
to be transferred (transfer itself is under r 30.2). -/
def transferNeededForVenueDirection : Bool := false

/-- **r 47.4(3)**: the High Court cannot direct a County Court hearing centre
to be the appropriate office. -/
example : mayDirectVenue .highCourt .otherCountyCourtHearingCentre = false := by decide

/-! ## Section II: costs payable by one party to another; commencement -/

/-! ### r 47.5: application of Section II -/

/-- Who pays the costs being assessed. -/
inductive Liability
  /-- r 47.5(a): costs payable by one party to another. -/
  | partyToParty
  /-- r 47.5(b): a sum payable to the prescribed charity under s 194(3)
  Legal Services Act 2007 (pro bono costs). -/
  | toPrescribedCharity
  /-- Costs payable by a client to the client's own solicitor (Part 46). -/
  | solicitorAndOwnClient
  /-- Costs payable out of the Community Legal Service Fund or by the Lord
  Chancellor (Section VI, r 47.18). -/
  | legalAid
  /-- Costs payable out of any other fund (r 47.19). -/
  | otherFund
  deriving DecidableEq, Repr

/-- r 47.5: Section II (and Sections III and IV, which build on it) applies
to party-and-party costs and to pro bono sums payable to the charity. The
rule says "a cost officer"; the term defined in r 44.1(1) is "costs
officer", and the model reads it so [QA r47-5]. -/
def Liability.sectionIIApplies : Liability → Bool
  | .partyToParty => true
  | .toPrescribedCharity => true
  | _ => false

/-! ### r 47.6: commencement -/

/-- What the receiving party serves on the paying party (r 47.6(1)) and on
other relevant persons (r 47.6(2)). -/
structure NoticeOfCommencement where
  /-- (1)(a) notice of commencement in the relevant practice form (N252). -/
  noticeInPracticeForm : Bool
  /-- (1)(b) a copy or copies of the bill of costs as PD 47 requires. -/
  billServed : Bool
  /-- (1)(c) PD 47 requires "a breakdown of the costs claimed for each phase
  of the proceedings". [QA r47-6-1-c] justice.gov.uk prints only "(c) if
  required by Practice Direction 47," and omits the object. -/
  breakdownRequired : Bool
  /-- The breakdown was served. -/
  breakdownServed : Bool
  /-- (2) copies served on every other relevant person PD 47 specifies. -/
  relevantPersonsServed : Bool
  deriving DecidableEq, Repr

/-- r 47.6(1): detailed assessment proceedings are commenced by serving the
notice, the bill and (if required) the breakdown on the paying party.

Modelling choice: r 47.6(2) is a further duty ("must also serve"), not a
condition of commencement, so failing to serve relevant persons does not
stop the proceedings being commenced. -/
abbrev NoticeOfCommencement.commences (n : NoticeOfCommencement) : Prop :=
  n.noticeInPracticeForm = true ∧ n.billServed = true ∧
    (n.breakdownRequired = true → n.breakdownServed = true)

/-- A person concerned in the assessment. -/
inductive Participant
  | receivingParty
  | payingParty
  /-- Another relevant person; the flag records whether a copy of the notice
  of commencement was served on them under r 47.6(2). -/
  | relevantPerson (served : Bool)
  deriving DecidableEq, Repr

/-- r 47.6(3): the parties to the detailed assessment proceedings are the
paying and receiving parties and every person served under r 47.6(2). -/
def Participant.isParty : Participant → Bool
  | .receivingParty => true
  | .payingParty => true
  | .relevantPerson s => s

/-! ### r 47.7: period for commencing detailed assessment proceedings -/

/-- The source of the right to detailed assessment (the three rows of the
r 47.7 table). -/
inductive Source
  /-- A judgment, direction, order, award or other determination, with the
  date of any order lifting a stay of assessment pending appeal. -/
  | judgment (date : Date) (stayLiftedOn : Option Date)
  /-- Discontinuance under Part 38: the date of service of the notice of
  discontinuance (r 38.3), and the date of dismissal of any application to
  set it aside (r 38.4). -/
  | discontinuance (noticeServed : Date) (setAsideDismissedOn : Option Date)
  /-- Acceptance of a Part 36 offer: the date on which the right to costs
  arose. -/
  | part36Acceptance (rightToCostsArose : Date)
  deriving DecidableEq, Repr

/-- The date from which the 3 months under r 47.7 run. -/
def Source.trigger : Source → Date
  | .judgment d none => d
  | .judgment _ (some lifted) => lifted
  | .discontinuance s none => s
  | .discontinuance _ (some dismissed) => dismissed
  | .part36Acceptance a => a

/-- r 47.7: the last day for commencing detailed assessment proceedings.

Modelling choice: "3 months after the date" is read as "on or before the
corresponding date 3 calendar months later" (r 2.10 and `Date.addMonths`,
the *Dodds v Walker* corresponding-date rule), as for r 7.5.

Modelling choice: for discontinuance the table gives two alternatives joined
by "or". Where an application to set the notice aside has been dismissed the
period is taken to run from the dismissal (the later date); otherwise from
service of the notice. Likewise where assessment was stayed pending appeal,
the period runs from the order lifting the stay. -/
def Source.periodEnd (s : Source) : Date := s.trigger.addMonths 3

/-- The timetable of a party-and-party detailed assessment. -/
structure Timetable where
  /-- The source of the right to assessment (r 47.7 table). -/
  source : Source
  /-- A period for commencing specified by a direction of the court
  (r 47.8(1)(b), r 47.14(1)(b)), given as its last day. -/
  directedEnd : Option Date := none
  deriving DecidableEq, Repr

/-- The last day for commencing: the court's direction if any, otherwise the
r 47.7 period. -/
def Timetable.commencementDeadline (t : Timetable) : Date :=
  t.directedEnd.getD t.source.periodEnd

/-- Commencing (serving the notice of commencement) on day `d` is in time. -/
abbrev Timetable.commencedInTime (t : Timetable) (d : Date) : Prop :=
  d.num ≤ t.commencementDeadline.num

/-- r 47.14(1): the last day for filing a request for a detailed assessment
hearing, "within 3 months of the expiry of the period for commencing".

Modelling choice: the period for commencing expires at the end of its last
day, and the request is in time on or before the corresponding date 3
calendar months after that day. The deadline runs from the *expiry of the
period*, not from the date on which the receiving party actually commenced. -/
def Timetable.hearingRequestDeadline (t : Timetable) : Date :=
  t.commencementDeadline.addMonths 3

/-- **r 47.14(1)**: the hearing-request deadline does not move if the
receiving party commences early; it depends only on the source of the right
(and any direction). -/
theorem Timetable.hearingRequestDeadline_eq (t : Timetable) :
    t.hearingRequestDeadline = (t.directedEnd.getD (t.source.trigger.addMonths 3)).addMonths 3 :=
  rfl

/-- Dated example (r 47.7, judgment). Judgment on Monday 15 January 2024: the
receiving party must commence by Monday 15 April 2024, and (if points of
dispute are served) request a hearing by Monday 15 July 2024. -/
example : (Timetable.mk (.judgment (Date.ofYMD 2024 1 15) none) none).commencementDeadline
    = Date.ofYMD 2024 4 15 := by decide
example : (Timetable.mk (.judgment (Date.ofYMD 2024 1 15) none) none).hearingRequestDeadline
    = Date.ofYMD 2024 7 15 := by decide

/-- Dated example (r 47.7, stay lifted). Judgment on 1 February 2024 with
assessment stayed pending appeal; the stay is lifted on 20 May 2024. The
period ends on 20 August 2024, not 1 May 2024. -/
example : (Source.judgment (Date.ofYMD 2024 2 1) (some (Date.ofYMD 2024 5 20))).periodEnd
    = Date.ofYMD 2024 8 20 := by decide

/-- Dated example (r 47.7, discontinuance). Notice of discontinuance served
on 31 January 2025: April has no 31st, so the period ends on 30 April 2025. If
an application to set the notice aside is dismissed on 14 March 2025, it ends
on 14 June 2025 instead. -/
example : (Source.discontinuance (Date.ofYMD 2025 1 31) none).periodEnd
    = Date.ofYMD 2025 4 30 := by decide
example : (Source.discontinuance (Date.ofYMD 2025 1 31) (some (Date.ofYMD 2025 3 14))).periodEnd
    = Date.ofYMD 2025 6 14 := by decide

/-- Dated example (r 47.7, Part 36). The right to costs arises on acceptance
on 2 September 2024: commence by 2 December 2024. -/
example : (Source.part36Acceptance (Date.ofYMD 2024 9 2)).periodEnd
    = Date.ofYMD 2024 12 2 := by decide

/-- Dated example (r 47.14(1), month ends). Judgment on 30 November 2023:
commence by Thursday 29 February 2024 (leap year), and request a hearing by
29 May 2024 — one day *earlier* than six calendar months after judgment
(30 May 2024), because the two 3-month periods are chained through
February. -/
example : (Timetable.mk (.judgment (Date.ofYMD 2023 11 30) none) none).commencementDeadline
    = Date.ofYMD 2024 2 29 := by decide
example : (Timetable.mk (.judgment (Date.ofYMD 2023 11 30) none) none).hearingRequestDeadline
    = Date.ofYMD 2024 5 29 := by decide
example : (Date.ofYMD 2023 11 30).addMonths 6 = Date.ofYMD 2024 5 30 := by decide

/-! ### r 47.8 and r 47.14(2)–(4): sanctions for delay

The two rules have the same shape. If the receiving party misses the time
for a step (commencing, r 47.8; requesting a hearing, r 47.14), *either*
the paying party applies for an order requiring the step within a time the
court fixes, and the court may direct that unless it is taken all or part of
the costs will be disallowed (r 47.8(1)–(2), r 47.14(2)–(3)); *or*, if no
such application is made and the step is taken late, the court may disallow
all or part of the interest on the costs (Judgments Act 1838 s 17 or County Courts
Act 1984 s 74), but impose no other sanction except under r 44.11
(r 47.8(3), r 47.14(4)).
-/

/-- The facts of a delay case under r 47.8 or r 47.14(2)–(4). -/
structure DelayCase where
  /-- The last day for the step (r 47.7, r 47.14(1), or a direction). -/
  deadline : Date
  /-- When the receiving party took the step, if it has. -/
  stepTaken : Option Date
  /-- When the paying party applied under r 47.8(1) / r 47.14(2), if it did. -/
  application : Option Date
  /-- The last day the court fixed in an unless direction under r 47.8(2) /
  r 47.14(3), if it made one. -/
  unlessDeadline : Option Date
  deriving DecidableEq, Repr

/-- The sanctions the two rules provide (r 44.11 misconduct orders are
outside both rules and always remain available in a proper case). -/
inductive Sanction
  /-- Disallowing all or part of the costs (r 47.8(2), r 47.14(3)). -/
  | disallowCosts
  /-- Disallowing all or part of the interest (r 47.8(3), r 47.14(4)). -/
  | disallowInterest
  deriving DecidableEq, Repr

/-- The step had not been taken by day `a`. -/
def DelayCase.notTakenBy (c : DelayCase) (a : Date) : Bool :=
  c.stepTaken.all (fun t => decide (a.num < t.num))

/-- The step was taken, but after the deadline. -/
def DelayCase.takenLate (c : DelayCase) : Bool :=
  c.stepTaken.any (fun t => decide (c.deadline.num < t.num))

/-- r 47.8(1) / r 47.14(2): the paying party made an application at a time
when the receiving party had failed to take the step within the period.

Modelling choice: an application is available only after the deadline has
passed and while the step is still untaken; once the receiving party has
taken the step late, only the interest sanction remains. -/
def DelayCase.applicationMade (c : DelayCase) : Bool :=
  c.application.any (fun a => decide (c.deadline.num < a.num) && c.notTakenBy a)

/-- When each sanction is available.

* Costs: on a proper application the court made an unless direction and the
  receiving party did not take the step within the time it fixed
  (r 47.8(2), r 47.14(3)).
* Interest: the paying party "has not made an application in accordance
  with" r 47.8(1) / r 47.14(2) and the step was taken late (r 47.8(3),
  r 47.14(4)). An application recorded in `application` that was made
  before the period ended, or after the step had been taken, is not one under
  those paragraphs (`applicationMade` is false) and does not remove the
  interest sanction. -/
def DelayCase.mayImpose (c : DelayCase) : Sanction → Bool
  | .disallowCosts => c.applicationMade && c.unlessDeadline.any (fun u => c.notTakenBy u)
  | .disallowInterest => !c.applicationMade && c.takenLate

/-- **r 47.8 / r 47.14**: a receiving party who takes the step in time
faces neither delay sanction. -/
theorem DelayCase.inTime_no_sanction (c : DelayCase) (t : Date) (ht : c.stepTaken = some t)
    (hle : t.num ≤ c.deadline.num) (s : Sanction) : c.mayImpose s = false := by
  rcases c with ⟨dl, st, app, ud⟩
  simp only at ht hle
  subst ht
  cases s with
  | disallowCosts =>
    cases app with
    | none => simp [mayImpose, applicationMade]
    | some a =>
      simp only [mayImpose, applicationMade, notTakenBy, Option.any_some, Option.all_some,
        Bool.and_eq_false_iff]
      left
      simp only [decide_eq_false_iff_not]
      omega
  | disallowInterest =>
    simp only [mayImpose, takenLate, Option.any_some, Bool.and_eq_false_iff,
      decide_eq_false_iff_not]
    right; omega

/-- **r 47.8(3) / r 47.14(4)**: where the paying party has not applied, the
court can never disallow costs for the delay (only interest, or a r 44.11
order). -/
theorem DelayCase.no_application_no_costs_sanction (c : DelayCase) (h : c.application = none) :
    c.mayImpose .disallowCosts = false := by
  simp [mayImpose, applicationMade, h]

/-- **r 47.8(3)(a) / r 47.14(4)(a)**: a paying party who makes an
application in accordance with r 47.8(1) / r 47.14(2) gives up the interest
sanction. -/
theorem DelayCase.application_excludes_interest_sanction (c : DelayCase)
    (h : c.applicationMade = true) : c.mayImpose .disallowInterest = false := by
  simp [mayImpose, h]

/-- **r 47.8(3) / r 47.14(4)**: the interest sanction is available exactly
when the step was taken late and no application was made in accordance with
r 47.8(1) / r 47.14(2). -/
theorem DelayCase.interest_sanction_iff (c : DelayCase) :
    c.mayImpose .disallowInterest = true ↔ c.applicationMade = false ∧ c.takenLate = true := by
  simp [mayImpose]

/-- **r 47.8 / r 47.14**: the two sanctions are alternatives. A case in which
the costs may be disallowed is never one in which the interest may be. -/
theorem DelayCase.costs_excludes_interest (c : DelayCase)
    (h : c.mayImpose .disallowCosts = true) : c.mayImpose .disallowInterest = false := by
  simp only [mayImpose, Bool.and_eq_true] at h
  exact c.application_excludes_interest_sanction h.1

/-- **r 47.8(2) / r 47.14(3)**: if the receiving party takes the step within
the time fixed by the unless direction, the costs cannot be disallowed. -/
theorem DelayCase.complied_no_disallowance (c : DelayCase) (t u : Date)
    (ht : c.stepTaken = some t) (hu : c.unlessDeadline = some u) (hle : t.num ≤ u.num) :
    c.mayImpose .disallowCosts = false := by
  simp only [mayImpose, hu, Option.any_some, notTakenBy, ht, Option.all_some,
    Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right; omega

/-- The r 47.8 delay case for commencement, from a timetable.

Modelling choice: r 47.8(1) lets the paying party apply where the receiving
party fails to commence within the period specified "(a) in rule 47.7; or (b)
by any direction of the court". r 47.8(3)(b) allows the interest sanction
where the receiving party commences "later than the period specified in rule
47.7" and does not mention a direction [QA r47-8-3-b]. r 47.14(4)(b), the
matching provision for hearing requests, reads "later than the period
specified in paragraph (1)", and r 47.14(1) covers both periods. The model
measures lateness for both sanctions against `commencementDeadline`, which is
the directed period where there is one.
`Timetable.commencedLaterThanRule47_7` gives r 47.8(3)(b) as written. -/
def Timetable.commencementDelay (t : Timetable) (commenced application unlessBy : Option Date) :
    DelayCase :=
  ⟨t.commencementDeadline, commenced, application, unlessBy⟩

/-- r 47.8(3)(b) as written: the receiving party commenced "later than the
period specified in rule 47.7", whatever period the court directed. -/
def Timetable.commencedLaterThanRule47_7 (t : Timetable) (commenced : Date) : Bool :=
  decide (t.source.periodEnd.num < commenced.num)

/-- **r 47.8(3)(b)**: where the court has given no direction about the
period, the model's test of lateness is the test in the rule as written. -/
theorem Timetable.takenLate_eq_of_no_direction (t : Timetable) (h : t.directedEnd = none)
    (commenced : Date) (application unlessBy : Option Date) :
    (t.commencementDelay (some commenced) application unlessBy).takenLate
      = t.commencedLaterThanRule47_7 commenced := by
  simp [commencementDelay, DelayCase.takenLate, commencementDeadline, h,
    commencedLaterThanRule47_7]

/-- The timetable after a judgment on Monday 15 January 2024. -/
def jan2024 : Timetable := ⟨.judgment (Date.ofYMD 2024 1 15) none, none⟩

/-- Dated example (r 47.8(3)). Judgment on 15 January 2024; no application by
the paying party; notice of commencement served on 1 August 2024. Only the
interest sanction is available. -/
example : (jan2024.commencementDelay
      (some (Date.ofYMD 2024 8 1)) none none).mayImpose .disallowInterest = true := by decide
example : (jan2024.commencementDelay
      (some (Date.ofYMD 2024 8 1)) none none).mayImpose .disallowCosts = false := by decide

/-- Dated example (r 47.8(1)–(2)). Same judgment; the paying party applies on
3 June 2024, the court orders commencement by 1 July 2024 on pain of
disallowance, and the receiving party has still not commenced. -/
example : (jan2024.commencementDelay
      none (some (Date.ofYMD 2024 6 3)) (some (Date.ofYMD 2024 7 1))).mayImpose .disallowCosts = true := by decide

/-- Dated example (r 47.8(3)(a)). Same judgment; the receiving party commences
late, on 1 August 2024, and the paying party issues an application on
5 August 2024. The receiving party had by then commenced, so the application
is not one "in accordance with paragraph (1)" and the interest sanction
remains available. The costs sanction is not available. -/
example : (jan2024.commencementDelay
      (some (Date.ofYMD 2024 8 1)) (some (Date.ofYMD 2024 8 5)) none).applicationMade = false := by
  decide
example : (jan2024.commencementDelay
      (some (Date.ofYMD 2024 8 1)) (some (Date.ofYMD 2024 8 5)) none).mayImpose .disallowInterest
    = true := by decide
example : (jan2024.commencementDelay
      (some (Date.ofYMD 2024 8 1)) (some (Date.ofYMD 2024 8 5)) none).mayImpose .disallowCosts
    = false := by decide

/-- Dated example (r 47.8(1)–(3)). Same judgment; the paying party applies on
3 June 2024, the court orders commencement by 1 July 2024, and the receiving
party commences on 24 June 2024. The application was made in accordance with
paragraph (1), so the interest sanction is not available, and the costs
sanction is not available because the order was complied with. -/
example : (jan2024.commencementDelay (some (Date.ofYMD 2024 6 24)) (some (Date.ofYMD 2024 6 3))
      (some (Date.ofYMD 2024 7 1))).mayImpose .disallowInterest = false := by decide
example : (jan2024.commencementDelay (some (Date.ofYMD 2024 6 24)) (some (Date.ofYMD 2024 6 3))
      (some (Date.ofYMD 2024 7 1))).mayImpose .disallowCosts = false := by decide

/-- The timetable after a judgment on Monday 15 January 2024 where the court
directed commencement by Friday 15 March 2024. The r 47.7 period ends on
15 April 2024. -/
def jan2024Shortened : Timetable :=
  ⟨.judgment (Date.ofYMD 2024 1 15) none, some (Date.ofYMD 2024 3 15)⟩

/-- Dated example (r 47.8(3)(b), [QA r47-8-3-b]). The receiving party
commences on 2 April 2024, after the directed period and within the r 47.7
period; the paying party has not applied. The model, which measures lateness
against the directed period, allows the interest sanction. Under r 47.8(3)(b)
as written the receiving party did not commence "later than the period
specified in rule 47.7", so the interest sanction is not available. -/
example : (jan2024Shortened.commencementDelay
      (some (Date.ofYMD 2024 4 2)) none none).mayImpose .disallowInterest = true := by decide
example : jan2024Shortened.commencedLaterThanRule47_7 (Date.ofYMD 2024 4 2) = false := by decide

/-- The same judgment where the court directed commencement by Monday
15 July 2024. -/
def jan2024Extended : Timetable :=
  ⟨.judgment (Date.ofYMD 2024 1 15) none, some (Date.ofYMD 2024 7 15)⟩

/-- Dated example (r 47.8(3)(b), [QA r47-8-3-b]). The receiving party
commences on 1 July 2024, within the directed period. In the model no
sanction is available. Under r 47.8(3)(b) as written the receiving party
commenced "later than the period specified in rule 47.7", which ended on
15 April 2024. -/
example : (jan2024Extended.commencementDelay
      (some (Date.ofYMD 2024 7 1)) none none).mayImpose .disallowInterest = false := by decide
example : jan2024Extended.commencedLaterThanRule47_7 (Date.ofYMD 2024 7 1) = true := by decide

/-- r 47.8(4)–(5): where the costs are payable out of the Community Legal
Service Fund or by the Lord Chancellor under LASPO Part 1, r 47.8 applies with
the solicitor as receiving party and the Commission or the Lord Chancellor as
paying party.

[QA r47-8-4] r 47.8(4) reads "this rule applies as if the receiving party
were the solicitor to whom the costs are payable and the paying party were
the Legal Services Commission". The Commission was abolished on 1 April 2013
(LASPO s 38), and any such costs are now met by the Lord Chancellor; S.I.
2013/534 added paragraph (5) for costs payable by the Lord Chancellor but
left paragraph (4) unchanged. The model keeps both paragraphs as printed
(`legalAidDelayParties`). -/
inductive LegalAidPayer
  | legalServicesCommission
  | lordChancellor
  deriving DecidableEq, Repr

/-- The parties r 47.8 reads in, under r 47.8(4)–(5). -/
structure DelayParties where
  receiving : String
  paying : String
  deriving DecidableEq, Repr

/-- r 47.8(4)–(5): the substituted parties. -/
def legalAidDelayParties : LegalAidPayer → DelayParties
  | .legalServicesCommission => ⟨"the solicitor to whom the costs are payable", "the Legal Services Commission"⟩
  | .lordChancellor => ⟨"the solicitor to whom the costs are payable", "the Lord Chancellor"⟩

/-- **r 47.8(4)** as printed: for Community Legal Service Fund costs the
paying party is still the abolished Legal Services Commission [QA r47-8-4]. -/
example : (legalAidDelayParties .legalServicesCommission).paying = "the Legal Services Commission" :=
  rfl

/-! ### r 47.9: points of dispute; default costs certificate entitlement -/

/-- r 47.9(2): the last day for serving points of dispute, 21 days after
service of the notice of commencement. (`noticeServed` is the date of
service, deemed under Part 6 where relevant.) -/
def pointsLastDay (noticeServed : Date) : Date := noticeServed + 21

/-- r 47.9(2): serving points of dispute on day `d` is in time. -/
abbrev pointsInTime (cal : Calendar) (noticeServed d : Date) : Prop :=
  withinDaysAfter cal 21 noticeServed d

/-- **r 47.9(2)** with r 2.8: points of dispute are in time on any day from
service of the notice up to and including the 21st day after it. -/
theorem pointsInTime_iff (cal : Calendar) (noticeServed d : Date) :
    pointsInTime cal noticeServed d ↔
      noticeServed.num ≤ d.num ∧ d.num ≤ (pointsLastDay noticeServed).num := by
  rw [pointsInTime, withinDaysAfter_long cal (by decide)]
  rfl

/-- The facts that decide whether a default costs certificate may be
requested or issued. -/
structure DefaultFacts where
  /-- Detailed assessment proceedings were validly commenced (r 47.6). -/
  commencementValid : Bool
  /-- The date on which the notice of commencement was served. -/
  noticeServed : Date
  /-- The dates on which any party served points of dispute on the receiving
  party (in time or not). -/
  pointsServed : List Date
  deriving DecidableEq, Repr

/-- r 47.9(4)(a): the period for serving points of dispute has expired by day
`t` (it expires at the end of its last day). -/
abbrev DefaultFacts.periodExpired (f : DefaultFacts) (t : Date) : Prop :=
  (pointsLastDay f.noticeServed).num < t.num

/-- No points of dispute had been served on the receiving party by day `t`.

Modelling choice: dates only, no times. Points of dispute served on the same
day as a request or an issue count as served before it (r 47.9(4)(b),
r 47.9(5)). -/
def DefaultFacts.noPointsBy (f : DefaultFacts) (t : Date) : Bool :=
  f.pointsServed.all (fun p => decide (t.num < p.num))

/-- r 47.9(4): the receiving party may file a request for a default costs
certificate on day `t`. -/
abbrev DefaultFacts.mayRequestDCC (f : DefaultFacts) (t : Date) : Prop :=
  f.periodExpired t ∧ f.noPointsBy t = true

/-- r 47.9(4)–(5): a default costs certificate requested on day `request` may
be issued on day `issue`: the request was permitted, and no party has served
points of dispute before issue — even late ones (r 47.9(5)). -/
abbrev DefaultFacts.mayIssueDCC (f : DefaultFacts) (request issue : Date) : Prop :=
  f.mayRequestDCC request ∧ request.num ≤ issue.num ∧ f.noPointsBy issue = true

/-- **r 47.9(4)(a)**: a default costs certificate cannot be requested on or
before the last day for points of dispute. -/
theorem DefaultFacts.no_request_within_period (f : DefaultFacts) (t : Date)
    (h : t.num ≤ (pointsLastDay f.noticeServed).num) : ¬ f.mayRequestDCC t := by
  intro ⟨hexp, _⟩
  simp only [DefaultFacts.periodExpired] at hexp
  omega

/-- **r 47.9(4)(a)**: the earliest day for a request is the 22nd day after
service of the notice of commencement. -/
theorem DefaultFacts.request_earliest (f : DefaultFacts) (t : Date) (h : f.mayRequestDCC t) :
    f.noticeServed.num + 22 ≤ t.num := by
  have := h.1
  simp only [DefaultFacts.periodExpired, pointsLastDay] at this
  show f.noticeServed.num + 22 ≤ t.num
  have : (f.noticeServed + 21).num = f.noticeServed.num + 21 := rfl
  omega

/-- **r 47.9(5)**: once any party has served points of dispute — even out of
time — the court may not issue a default costs certificate. -/
theorem DefaultFacts.points_block_issue (f : DefaultFacts) (request issue p : Date)
    (hp : p ∈ f.pointsServed) (hle : p.num ≤ issue.num) : ¬ f.mayIssueDCC request issue := by
  intro ⟨_, _, h⟩
  simp only [DefaultFacts.noPointsBy, List.all_eq_true, decide_eq_true_eq] at h
  have := h p hp
  omega

/-- r 47.9(3): a party who serves points of dispute late may not be heard
further in the assessment unless the court gives permission. -/
abbrev latePointsServerMayBeHeard (cal : Calendar) (noticeServed served : Date)
    (permission : Bool) : Prop :=
  pointsInTime cal noticeServed served ∨ permission = true

/-- **r 47.9(3)**: a party who serves points on the 22nd day, without
permission, may not be heard further. -/
theorem late_points_not_heard (cal : Calendar) (n : Date) :
    ¬ latePointsServerMayBeHeard cal n (n + 22) false := by
  rw [latePointsServerMayBeHeard, pointsInTime_iff]
  simp only [pointsLastDay]
  intro h
  rcases h with ⟨_, h⟩ | h
  · exact absurd h (by show ¬ n.num + 22 ≤ n.num + 21; omega)
  · exact Bool.false_ne_true h

/-! ### r 47.10: procedure where costs are agreed -/

/-- An application for a certificate in an agreed amount. -/
structure AgreedCostsApplication where
  /-- The paying and receiving parties have agreed the amount. -/
  amountAgreed : Bool
  /-- The application is made to the court that would be the r 47.4 venue. -/
  madeToR47_4Venue : Bool
  deriving DecidableEq, Repr

/-- The certificate sought. -/
inductive CertificateKind
  | interim
  | final
  deriving DecidableEq, Repr

/-- r 47.10: either party may apply for an interim or final costs
certificate in the agreed amount, at the r 47.4 venue. -/
abbrev AgreedCostsApplication.proper (a : AgreedCostsApplication) : Prop :=
  a.amountAgreed = true ∧ a.madeToR47_4Venue = true

/-! ## Section III: default provisions -/

/-! ### r 47.11: default costs certificate -/

/-- r 47.11(1)–(2): a default costs certificate, obtained by filing a request
in the relevant practice form (N254) where r 47.9 permits. -/
structure DefaultCostsCertificate where
  facts : DefaultFacts
  /-- The day the request was filed. -/
  requested : Date
  /-- The day the certificate was issued. -/
  issued : Date
  /-- The request was in the relevant practice form. -/
  requestInPracticeForm : Bool
  /-- The assessment is of a pro bono sum under s 194(3) Legal Services Act
  2007 (r 47.11(4), r 47.12(3)). -/
  proBono : Bool
  deriving DecidableEq, Repr

/-- r 47.11(2): a default costs certificate always includes an order to pay
the costs to which it relates. -/
def DefaultCostsCertificate.includesOrderToPay (_ : DefaultCostsCertificate) : Bool := true

/-- r 47.11(3) and PD 47 para 10.7: the fixed costs of commencing that go into
a default costs certificate are £80 plus the court fee on issue of the
certificate (in pence). PD 47 para 10.7 disapplies this where PD 45 para 1.2
(small claims fixed costs) applies or the court orders otherwise; both are
inputs.

PD 45 on justice.gov.uk is "Practice Direction 45 – Tables of Fixed Costs
(2024)" and has no numbered paragraphs, so the "paragraph 1.2 of Practice
Direction 45 (Fixed Costs in Small Claims)" that PD 47 para 10.7 refers to
does not exist [QA pd47-para10-7]. PD 47 is modelled in `CPR/PD/PD47/`, where
`PD47.includedFixedCosts` gives para 10.7. -/
def dccFixedCosts (courtFee : Nat) (pd45SmallClaims courtOrdersOtherwise : Bool) : Option Nat :=
  if pd45SmallClaims || courtOrdersOtherwise then none else some (8000 + courtFee)

/-- r 47.11(4), r 47.12(3): in pro bono assessments the receiving party must
send the prescribed charity a copy of the certificate (or the order setting
it aside or varying it). -/
def DefaultCostsCertificate.copyToCharityRequired (c : DefaultCostsCertificate) : Bool :=
  c.proBono

/-! ### r 47.12: setting aside a default costs certificate -/

/-- Whether the receiving party was entitled to the certificate: proceedings
validly commenced, a proper request permitted by r 47.9(4), and no points
of dispute served before issue (r 47.9(5)). -/
abbrev DefaultCostsCertificate.entitled (c : DefaultCostsCertificate) : Prop :=
  c.facts.commencementValid = true ∧ c.requestInPracticeForm = true ∧
    c.facts.mayIssueDCC c.requested c.issued

/-- r 47.12(1): the court **will** set aside a certificate to which the
receiving party was not entitled. -/
abbrev DefaultCostsCertificate.mustSetAside (c : DefaultCostsCertificate) : Prop :=
  ¬ c.entitled

/-- r 47.12(2): in any other case the court **may** set aside or vary the
certificate if there is some good reason why the assessment should continue
(PD 47 para 11 lists matters to consider; that is an input here). -/
abbrev DefaultCostsCertificate.maySetAsideOrVary (c : DefaultCostsCertificate)
    (goodReason : Bool) : Prop :=
  c.mustSetAside ∨ goodReason = true

/-- **r 47.12(1) with r 47.9(4)(a)**: a certificate requested before the
21-day period for points of dispute has expired must be set aside, whatever
happened afterwards. -/
theorem DefaultCostsCertificate.premature_must_be_set_aside (c : DefaultCostsCertificate)
    (h : c.requested.num ≤ (pointsLastDay c.facts.noticeServed).num) : c.mustSetAside := by
  intro ⟨_, _, hreq, _⟩
  exact c.facts.no_request_within_period c.requested h hreq

/-- **r 47.12(1) with r 47.9(5)**: a certificate issued after any party had
served points of dispute (even late) must be set aside. -/
theorem DefaultCostsCertificate.after_points_must_be_set_aside (c : DefaultCostsCertificate)
    (p : Date) (hp : p ∈ c.facts.pointsServed) (hle : p.num ≤ c.issued.num) : c.mustSetAside := by
  intro ⟨_, _, hiss⟩
  exact c.facts.points_block_issue c.requested c.issued p hp hle hiss

/-- **r 47.12**: the mandatory ground is a special case of the power, so a
certificate that must be set aside may always be set aside. -/
theorem DefaultCostsCertificate.must_implies_may (c : DefaultCostsCertificate) (g : Bool)
    (h : c.mustSetAside) : c.maySetAsideOrVary g := Or.inl h

/-! #### A dated timeline for Sections II–III

Judgment on 15 January 2024. The receiving party serves notice of
commencement, deemed served on Wednesday 10 April 2024 (in time: the
deadline is 15 April). Points of dispute are due by Wednesday 1 May 2024.
-/

/-- The facts of the timeline, with no points of dispute served. -/
def exampleFacts : DefaultFacts := ⟨true, Date.ofYMD 2024 4 10, []⟩

example : (Timetable.mk (.judgment (Date.ofYMD 2024 1 15) none) none).commencedInTime
    (Date.ofYMD 2024 4 10) := by decide
example : pointsLastDay (Date.ofYMD 2024 4 10) = Date.ofYMD 2024 5 1 := by decide
example : pointsInTime Calendar.englandWales (Date.ofYMD 2024 4 10) (Date.ofYMD 2024 5 1) := by
  decide

/-- A request for a default costs certificate on 1 May 2024 is too early;
on 2 May 2024 it is permitted. -/
example : ¬ exampleFacts.mayRequestDCC (Date.ofYMD 2024 5 1) := by decide
example : exampleFacts.mayRequestDCC (Date.ofYMD 2024 5 2) := by decide

/-- A certificate requested on 1 May and issued on 7 May 2024 must be set
aside (r 47.12(1)). -/
example : (DefaultCostsCertificate.mk exampleFacts (Date.ofYMD 2024 5 1) (Date.ofYMD 2024 5 7)
    true false).mustSetAside := by decide

/-- A certificate requested on 2 May and issued on 7 May, with no points
served, is one to which the receiving party was entitled, so it may be set
aside only for a good reason (r 47.12(2)). -/
example : ¬ (DefaultCostsCertificate.mk exampleFacts (Date.ofYMD 2024 5 2) (Date.ofYMD 2024 5 7)
    true false).mustSetAside := by decide

/-- The paying party serves (late) points of dispute on 3 May 2024, after the
request on 2 May but before issue on 7 May: the court may not issue
(r 47.9(5)), and a certificate issued anyway must be set aside. -/
example : ¬ (DefaultFacts.mk true (Date.ofYMD 2024 4 10) [Date.ofYMD 2024 5 3]).mayIssueDCC
    (Date.ofYMD 2024 5 2) (Date.ofYMD 2024 5 7) := by decide
example : (DefaultCostsCertificate.mk (DefaultFacts.mk true (Date.ofYMD 2024 4 10)
    [Date.ofYMD 2024 5 3]) (Date.ofYMD 2024 5 2) (Date.ofYMD 2024 5 7) true false).mustSetAside := by
  decide

/-- With an illustrative court fee of £66, the fixed costs in that certificate
are £146. -/
example : dccFixedCosts 6600 false false = some 14600 := by decide

/-! ## Section IV: procedure where points of dispute are served -/

/-! ### r 47.13: optional reply -/

/-- r 47.13(2): a reply served on day `d` is in time if within 21 days after
the receiving party was served with the points of dispute. -/
abbrev replyInTime (cal : Calendar) (pointsServedOnReceiving d : Date) : Prop :=
  withinDaysAfter cal 21 pointsServedOnReceiving d

/-- **r 47.13(2)**: the reply is due by the 21st day after service of the
points of dispute. -/
theorem replyInTime_iff (cal : Calendar) (p d : Date) :
    replyInTime cal p d ↔ p.num ≤ d.num ∧ d.num ≤ p.num + 21 :=
  withinDaysAfter_long cal (by decide) p d

/-- Dated example: points of dispute served on 1 May 2024, reply by
22 May 2024. -/
example : replyInTime Calendar.englandWales (Date.ofYMD 2024 5 1) (Date.ofYMD 2024 5 22) := by
  decide
example : ¬ replyInTime Calendar.englandWales (Date.ofYMD 2024 5 1) (Date.ofYMD 2024 5 23) := by
  decide

/-! ### r 47.14: detailed assessment hearing -/

/-- The r 47.14(2)–(4) delay case for the hearing request, from a timetable.
r 47.14(1) applies only "where points of dispute are served in accordance
with this Part". -/
def Timetable.hearingRequestDelay (t : Timetable) (requested application unlessBy : Option Date) :
    DelayCase :=
  ⟨t.hearingRequestDeadline, requested, application, unlessBy⟩

/-- Dated example (r 47.14(4)). Judgment on 15 January 2024; hearing request
filed on 16 July 2024 with no application by the paying party: only interest
may be disallowed. -/
example : (jan2024.hearingRequestDelay
      (some (Date.ofYMD 2024 7 16)) none none).mayImpose .disallowInterest = true := by decide
example : (jan2024.hearingRequestDelay
      (some (Date.ofYMD 2024 7 15)) none none).mayImpose .disallowInterest = false := by decide

/-- A person who wants to be heard at the detailed assessment hearing. -/
structure HearingParticipant where
  /-- The person's role. -/
  role : Participant
  /-- Points of dispute served under r 47.9: `none` if none; `some true` if in
  time, `some false` if late. -/
  points : Option Bool
  deriving DecidableEq, Repr

/-- r 47.14(5) with r 47.9(3): who may be heard. Without permission, only the
receiving party, the paying party and any party who served points of dispute;
and a party who served points late may not be heard further.

Modelling choice: the r 47.9(3) bar on a late points-server (which applies to
"a party", so including the paying party) is read as overriding the
r 47.14(5) list. -/
def HearingParticipant.mayBeHeard (p : HearingParticipant) (permission : Bool) : Bool :=
  permission ||
    ((p.role == .receivingParty || p.role == .payingParty || p.points.isSome) &&
      p.points != some false)

/-- **r 47.14(5)**: a relevant person who served no points of dispute needs
permission to be heard. -/
theorem relevantPerson_without_points_needs_permission (s : Bool) :
    (HearingParticipant.mk (.relevantPerson s) none).mayBeHeard false = false := by
  cases s <;> rfl

/-- r 47.14(6): an item may be raised at the hearing only if it is specified
in the points of dispute, unless the court gives permission. -/
abbrev mayRaiseItem (inPointsOfDispute permission : Bool) : Prop :=
  inPointsOfDispute = true ∨ permission = true

/-- r 47.14(7): where the assessment is carried out at more than one hearing,
time for appealing under r 52.12 runs from the conclusion of the final
hearing unless the court orders otherwise (the order is given as a date).

Modelling choice: hearings are listed in date order, and an assessment at a
single hearing is a special case of the same rule. -/
def appealTimeRunsFrom (hearings : List Date) (courtOrdered : Option Date) : Option Date :=
  match courtOrdered with
  | some d => some d
  | none => hearings.getLast?

example : appealTimeRunsFrom [Date.ofYMD 2024 9 2, Date.ofYMD 2024 11 18] none
    = some (Date.ofYMD 2024 11 18) := by decide

end Part47
end CPR
