import CPR.Part02.Time

/-!
# CPR Part 68: Proceedings under the European Union (Withdrawal) Act 2018

References on assimilated case law to the Court of Appeal (ss 6A and 6B of
the 2018 Act) and the Court of Appeal's decisions whether to depart from
assimilated case law (s 6C).

Sources:
* <https://www.legislation.gov.uk/uksi/1998/3132/part/68> (up to date to
  14 December 2026; Part 68 inserted with effect from 1 October 2024 by
  S.I. 2024/839). **This file models the legislation.gov.uk text.**
* <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-68-proceedings-under-the-european-union-withdrawal-act-2018>
  (page "Updated: Tuesday, 1 October 2024"; the short URL `.../rules/part68`
  returns 404).

There are no differences in the rule text. justice.gov.uk adds a footnote on the
2018 Act and the Retained EU Law (Revocation and Reform) Act 2023
[QA b3-part68]. Both sites print r 68.2(3) as "(3) ) If the court is
considering …", with a second closing bracket [QA r68-2-3].

justice.gov.uk prints above the Part the notice "PLEASE NOTE PART 68 is not
effective until such time as section 6 Retained EU Law (Revocation and
Reform) Act 2023 might be brought into force."; legislation.gov.uk prints no
such notice.

## Points in the official text

* Sections 6A to 6C of the 2018 Act [QA part68-ss6a-6c-not-in-force]: the
  Part gives the procedure for references under ss 6A and 6B and for notices
  under s 6C. Those sections are to be inserted in the 2018 Act by s 6 of
  the Retained EU Law (Revocation and Reform) Act 2023. legislation.gov.uk
  marks that section "Prospective" ("S. 6 not in force at Royal Assent, see
  s. 22(3)") and has no page for s 6A of the 2018 Act. Part 68 itself is in
  force from 1 October 2024 (S.I. 2024/839, r 1(1)). The model follows the
  rules as they would operate with ss 6A to 6C in force (`Reference`).

"The Act" is the European Union (Withdrawal) Act 2018; "the law officers
listed in section 6C(2)" are not enumerated in the rules and are modelled
as an abstract set.

| Rule | Subject | Status |
|---|---|---|
| r 68.1 | Interpretation | structural |
| r 68.2 | Application to County Court / High Court to refer (s 6A) | formalised |
| r 68.3 | References to the Court of Appeal (s 6A) | formalised (contents, 14-day submissions, paper/oral decision, listing); (9) directions for the oral hearing and (10) sending the decision are not modelled |
| r 68.4 | Submissions by any person | structural (any person may submit; weight a discretion) |
| r 68.5 | Interventions after acceptance | formalised |
| r 68.6 | References by law officers (s 6B) | formalised |
| r 68.7 | Steps after acceptance | structural (duty to give directions and timetable) |
| r 68.8 | s 6C: notice, joinder, 28-day wait | formalised |
-/

namespace CPR
namespace Part68

open Date Part02

/-! ## r 68.1: interpretation -/

/-- r 68.1: the referring court or tribunal (making a s 6A reference) is
either a court below or a tribunal. It is modelled only by its duties. -/
inductive Referrer
  | countyCourt
  | highCourt
  | otherCourtOrTribunal
  deriving DecidableEq, Repr

/-! ## r 68.2: applications to the County Court or High Court -/

/-- r 68.2(2): contents of the application notice (also, mutatis mutandis,
of the reference itself under r 68.3(2)). -/
structure PointOfLaw where
  /-- (a) the point of law on assimilated case law and the question. -/
  statesPointAndQuestion : Bool
  /-- (b) reasons for considering it of general public importance. -/
  reasonsGeneralImportance : Bool
  /-- (c) its relevance to the proceedings. -/
  relevance : Bool
  deriving DecidableEq, Repr

def PointOfLaw.complete (p : PointOfLaw) : Bool :=
  p.statesPointAndQuestion && p.reasonsGeneralImportance && p.relevance

/-- r 68.2: an application by a party for a reference under s 6A(1). -/
structure Application where
  /-- (1) made under Part 23 using the approved form. -/
  part23ApprovedForm : Bool
  contents : PointOfLaw
  deriving DecidableEq, Repr

abbrev Application.ok (a : Application) : Prop :=
  a.part23ApprovedForm = true ∧ a.contents.complete = true

/-- r 68.2(3)–(4): the court's duties when considering and making a
reference. legislation.gov.uk prints paragraph (3) as "(3) ) If the court is
considering under section 6A(2)(a) of the Act …", with a stray second
closing bracket; justice.gov.uk prints the same [QA r68-2-3]. -/
structure CourtSteps where
  /-- (3) when considering under s 6A(2)(a) whether to refer, it invited the
  parties to make representations. -/
  invitedRepresentations : Bool
  /-- (4)(a) a copy of the reference sent to the parties. -/
  copyToParties : Bool
  /-- (4)(b) and to the s 6C(2) law officers. -/
  copyToLawOfficers : Bool
  deriving DecidableEq, Repr

abbrev CourtSteps.ok (considering referred : Bool) (s : CourtSteps) : Prop :=
  (considering = true → s.invitedRepresentations = true)
    ∧ (referred = true → s.copyToParties = true ∧ s.copyToLawOfficers = true)

/-! ## r 68.3: s 6A references in the Court of Appeal -/

/-- The timeline and procedure of a s 6A reference. Section 6A is not in
force [QA part68-ss6a-6c-not-in-force]; the structure records what the rule
requires of a reference once one can be made. -/
structure Reference where
  cal : Calendar
  /-- (1) the reference is made when filed with the Court of Appeal. -/
  filedOn : Date
  /-- (3) the day copies were sent to all parties and the law officers. -/
  copiesSentOn : Date
  contents : PointOfLaw
  /-- (5) a different period for submissions directed by the Court of
  Appeal, in days, if any. -/
  directedSubmissionPeriod : Option Nat

namespace Reference

/-- r 68.3(1)–(3): the reference is properly made if its contents are
complete and the copies were sent before filing.

Modelling choice: "before the reference is filed" is read as no later than
the filing day. -/
abbrev wellMade (r : Reference) : Prop :=
  r.contents.complete = true ∧ r.copiesSentOn.num ≤ r.filedOn.num

/-- r 68.3(5): the submission period: 14 days unless the court directs
otherwise. -/
def submissionPeriod (r : Reference) : Nat := r.directedSubmissionPeriod.getD 14

/-- r 68.3(5): submissions under (4) filed on `d` are in time: "within 14
days of the copy of the reference being sent". -/
abbrev submissionInTime (r : Reference) (d : Date) : Prop :=
  withinDaysAfter r.cal r.submissionPeriod r.copiesSentOn d

/-- r 68.3(5): with no direction, submissions are due by the 14th day after
the copies were sent. -/
theorem submission_deadline (r : Reference) (h : r.directedSubmissionPeriod = none) (d : Date) :
    r.submissionInTime d ↔ r.copiesSentOn.num ≤ d.num ∧ d.num ≤ r.copiesSentOn.num + 14 := by
  unfold submissionInTime submissionPeriod
  rw [h]
  exact withinDaysAfter_long r.cal (by decide) _ _

end Reference

/-- r 68.3(6)–(8): how the question whether to accept is decided. -/
structure AcceptanceDecision where
  cal : Calendar
  /-- (6) considered by a single judge. -/
  singleJudge : Bool
  /-- (7) the judge's opinion that the question cannot fairly be determined
  on paper without an oral hearing. -/
  cannotFairlyDetermineOnPaper : Bool
  /-- (7) the judge directed an oral hearing (on `directionOn`). -/
  oralHearingDirectedOn : Option Date
  /-- (8) the oral hearing date. -/
  hearingOn : Option Date
  /-- (8)(b) before the judge who gave the direction. -/
  sameJudge : Bool
  /-- (8) the court has directed otherwise as to listing. -/
  courtDirectsOtherwise : Bool

namespace AcceptanceDecision

/-- r 68.3(8)(a): listed "no later than 14 days from the date of the
direction".

Modelling choice: read as on or before the 14th day after the direction
(as "within 14 days" under r 2.8). -/
abbrev listedInTime (a : AcceptanceDecision) (dir hearing : Date) : Prop :=
  withinDaysAfter a.cal 14 dir hearing

/-- r 68.3(6)–(8): the decision procedure complies. -/
abbrev ok (a : AcceptanceDecision) : Prop :=
  a.singleJudge = true
    ∧ (a.cannotFairlyDetermineOnPaper = true → a.oralHearingDirectedOn.isSome = true)
    ∧ (∀ dir, a.oralHearingDirectedOn = some dir → a.courtDirectsOtherwise = false →
        a.sameJudge = true ∧ ∃ h, a.hearingOn = some h ∧ a.listedInTime dir h)

/-- r 68.3(7): if the judge considers that the question cannot fairly be
determined on paper, the judge must direct an oral hearing, and a decision
without one does not comply. -/
theorem must_direct_oral (a : AcceptanceDecision) (h : a.cannotFairlyDetermineOnPaper = true)
    (hn : a.oralHearingDirectedOn = none) : ¬ a.ok := by
  rintro ⟨-, h2, -⟩
  have := h2 h
  rw [hn] at this; cases this

/-- r 68.3(8)(a): absent a contrary direction, the oral hearing is no later
than 14 days after the direction. -/
theorem hearing_within_14 (a : AcceptanceDecision) (h : a.ok) (dir hd : Date)
    (hdir : a.oralHearingDirectedOn = some dir) (ho : a.courtDirectsOtherwise = false)
    (hh : a.hearingOn = some hd) : hd.num ≤ dir.num + 14 := by
  obtain ⟨-, -, h3⟩ := h
  obtain ⟨-, h', hh', hl⟩ := h3 dir hdir ho
  rw [hh] at hh'; cases hh'
  exact ((withinDaysAfter_long a.cal (by decide) _ _).1 hl).2

end AcceptanceDecision

/-! ## rr 68.4–68.5: submissions and interventions -/

/-- r 68.4(1): any person may make written submissions on acceptance and ask
the court to take them into account; (2) the court sends them to the
referring court and the r 68.3(3) persons; (3) the judge may take them into
account to such extent as the judge considers appropriate, or decline to. -/
def anyPersonMaySubmit : Bool := true

/-- r 68.5(1): those who receive a copy of the decision to accept. -/
inductive Recipient
  /-- (a) each person who made submissions under r 68.4. -/
  | r68_4Submitter
  /-- (b) the parties to the proceedings below. -/
  | partyBelow
  /-- Others (no entitlement under r 68.5). -/
  | other
  deriving DecidableEq, Repr

/-- r 68.5(2): a person listed in (1) who wishes to intervene must apply
to the Court of Appeal under Part 23.

Modelling choice: r 68.5(2) provides only for applications by the persons
listed in r 68.5(1). It does not say whether anyone else may apply to
intervene; this predicate covers only the applications the rule provides
for, so it is false for other persons. -/
abbrev mayApplyToIntervene (r : Recipient) (part23 : Bool) : Prop :=
  r ≠ .other ∧ part23 = true

/-! ## r 68.6: references by law officers under s 6B -/

/-- The law officers, so far as r 68.6(2)(d) and r 68.8(3) distinguish them. -/
inductive LawOfficer
  /-- A UK law officer. -/
  | uk
  | lordAdvocate
  | counselGeneralForWales
  | attorneyGeneralForNI
  deriving DecidableEq, Repr

/-- The devolved legislation (if any) to which the point relates. -/
inductive Devolved
  | scotland
  | wales
  | northernIreland
  deriving DecidableEq, Repr

/-- The devolved legislation matching each devolved law officer. -/
def LawOfficer.devolved : LawOfficer → Option Devolved
  | .uk => none
  | .lordAdvocate => some .scotland
  | .counselGeneralForWales => some .wales
  | .attorneyGeneralForNI => some .northernIreland

/-- r 68.6: a law officer's reference under s 6B. -/
structure LawOfficerReference where
  by_ : LawOfficer
  /-- (2)(a) the question on the point of law which arose in concluded
  proceedings below a higher court. -/
  statesQuestion : Bool
  /-- (2)(b) confirms the s 6B(1) conditions are met. -/
  confirmsConditions : Bool
  /-- (2)(c) relevance to the concluded proceedings. -/
  relevance : Bool
  /-- (2)(d) the devolved legislation the point relates to, confirmed. -/
  confirmedRelatesTo : Option Devolved
  /-- (3) a copy was served on each other law officer before filing. -/
  servedOtherLawOfficersFirst : Bool
  deriving DecidableEq, Repr

/-- r 68.6(2)–(3). -/
abbrev LawOfficerReference.ok (r : LawOfficerReference) : Prop :=
  r.statesQuestion = true ∧ r.confirmsConditions = true ∧ r.relevance = true
    ∧ (r.by_.devolved.isSome = true → r.confirmedRelatesTo = r.by_.devolved)
    ∧ r.servedOtherLawOfficersFirst = true

/-- r 68.6(2)(d): the Counsel General for Wales must confirm that the point
relates to relevant Wales legislation. -/
theorem counsel_general_confirms_wales (r : LawOfficerReference)
    (hb : r.by_ = .counselGeneralForWales) (h : r.ok) : r.confirmedRelatesTo = some .wales := by
  obtain ⟨-, -, -, h4, -⟩ := h
  rw [hb] at h4; exact h4 rfl

/-- r 68.7: on accepting a reference under s 6A or s 6B, the Court of Appeal
must give case management directions and set a timetable to the hearing
(structural). s 6B(5) requires acceptance of a s 6B reference. -/
structure AfterAcceptance where
  directionsGiven : Bool
  timetableSet : Bool
  deriving DecidableEq, Repr

abbrev AfterAcceptance.ok (a : AfterAcceptance) : Prop :=
  a.directionsGiven = true ∧ a.timetableSet = true

/-! ## r 68.8: s 6C decisions whether to depart from assimilated case law -/

/-- r 68.8(3): who is joined as a party on notifying the court that they
wish to be. -/
def mayBeJoined (o : LawOfficer) (argumentRelatesTo : Option Devolved) : Bool :=
  match o.devolved with
  | none => true
  | some d => argumentRelatesTo == some d

/-- r 68.8(3)(a): a UK law officer is joined on request, whatever the
argument concerns. -/
theorem uk_law_officer_always (a : Option Devolved) : mayBeJoined .uk a = true := rfl

/-- r 68.8(3)(b): the Lord Advocate only if the argument concerns relevant
Scotland legislation. -/
theorem lord_advocate_only_scotland (a : Option Devolved) :
    mayBeJoined .lordAdvocate a = true ↔ a = some .scotland := by
  cases a with
  | none => simp [mayBeJoined, LawOfficer.devolved]
  | some d => cases d <;> simp [mayBeJoined, LawOfficer.devolved]

/-- r 68.8(1), (2), (4), (5): the s 6C timeline. -/
structure Departure where
  cal : Calendar
  /-- (1)–(2) the day notice is given to the s 6C(2) law officers and to
  all parties. -/
  noticeGiven : Date
  noticeToAllParties : Bool
  /-- (5) a different period directed by the court, in days. -/
  directedPeriod : Option Nat
  /-- The day the Court of Appeal decides the departure question. -/
  decidedOn : Date

namespace Departure

def period (d : Departure) : Nat := d.directedPeriod.getD 28

/-- r 68.8(5): the court "may not decide the question … unless 28 days, or
such other period as the court directs, has elapsed since the giving of
notice".

Modelling choice: under r 2.8(2)–(3) the period is counted in clear days,
so the decision may be made only after `period` whole days have passed after
the day of notice: `atLeastDaysAfter`. -/
abbrev mayDecide (d : Departure) : Prop :=
  d.noticeToAllParties = true ∧ atLeastDaysAfter d.cal d.period d.noticeGiven d.decidedOn

/-- r 68.8(5): with no direction, the earliest decision day is the 29th day
after notice. -/
theorem earliest_decision (d : Departure) (h : d.directedPeriod = none) :
    d.mayDecide ↔ d.noticeToAllParties = true ∧ d.noticeGiven.num + 29 ≤ d.decidedOn.num := by
  unfold mayDecide period
  rw [h]
  simp only [Option.getD_none]
  rw [atLeastDaysAfter_long d.cal (by decide)]

/-- r 68.8(5): in no case may the question be decided within 28 days of
notice (absent a direction shortening the period). -/
theorem not_within_28 (d : Departure) (h : d.directedPeriod = none)
    (hd : d.decidedOn.num ≤ d.noticeGiven.num + 28) : ¬ d.mayDecide := by
  rw [earliest_decision d h]; omega

end Departure

/-! ## Examples -/

section Examples

private def ymd := Date.ofYMD

/-- If notice under s 6C is given on 2 November 2026, the Court of Appeal may
decide the question from 1 December 2026. -/
private def dep (decided : Date) : Departure :=
  ⟨Calendar.englandWales, ymd 2026 11 2, true, none, decided⟩

example : (dep (ymd 2026 12 1)).mayDecide := by decide
example : ¬ (dep (ymd 2026 11 30)).mayDecide := by decide

/-- If copies of a reference are sent on Tuesday 1 December 2026, submissions
are due by Tuesday 15 December 2026. (Where the last day falls when the court
office is closed, r 2.8(5) would extend a filing to the next open day; that
is not modelled here.) -/
private def ref : Reference :=
  ⟨Calendar.englandWales, ymd 2026 12 2, ymd 2026 12 1, ⟨true, true, true⟩, none⟩

example : ref.submissionInTime (ymd 2026 12 15) := by decide
example : ¬ ref.submissionInTime (ymd 2026 12 16) := by decide
example : ref.wellMade := by decide

end Examples

end Part68
end CPR
