import CPR.Part02.Time

/-!
# CPR Part 52, Sections V–VII: the Court of Appeal, statutory appeals and
reopening final appeals (rr 52.24–52.30)

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/52>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part52>,
page "Updated: Sunday, 1 October 2023". The rule-status table for the whole
Part is in `CPR/Part52/Main.lean` (which also holds r 52.23, transfer to the
Court of Appeal). This file type-checks on its own and shares no
definitions with the other Part 52 files (names are kept distinct so the
files can be imported together).
-/

namespace CPR
namespace Part52

open Date Part02

/-! ## Section V: r 52.24, who may exercise the powers of the Court of Appeal -/

/-- r 52.24(1)(a)–(c): professional qualification of a Civil Appeals Office
court officer. -/
inductive OfficerQualification
  | barrister
  | solicitor
  /-- A Fellow of the Chartered Institute of Legal Executives or a CILEX lawyer. -/
  | cilex
  | unqualified
  deriving DecidableEq, Repr

structure CourtOfficer where
  assignedToCivilAppealsOffice : Bool
  qualification : OfficerQualification
  /-- The Master of the Rolls consents. -/
  masterOfTheRollsConsent : Bool
  deriving Repr

/-- r 52.24(1): who may exercise the Court of Appeal's jurisdiction at all. -/
abbrev CourtOfficer.qualified (o : CourtOfficer) : Prop :=
  o.assignedToCivilAppealsOffice = true ∧ o.qualification ≠ .unqualified
    ∧ o.masterOfTheRollsConsent = true

/-- r 52.24(2): the classes of matter an officer may deal with. -/
inductive OfficerMatterClass
  /-- (a) a matter incidental to proceedings in the Court of Appeal. -/
  | incidental
  /-- (b) a matter where there is no substantial dispute between the parties. -/
  | noSubstantialDispute
  /-- (c) dismissal of an appeal or application for non-compliance with an
  order, rule or practice direction. -/
  | dismissalForNonCompliance
  /-- None of these. -/
  | outside
  deriving DecidableEq, Repr

/-- r 52.24(3): the kind of application. -/
inductive CAApplicationKind
  | permissionToAppeal
  | bailPendingAppeal
  | injunction
  /-- (d) a stay of execution of the lower court's order or decision;
  `temporaryWhileCourtNotSitting` marks a temporary stay over a period when
  the Court of Appeal is not sitting or cannot conveniently be convened. -/
  | stayOfExecution (temporaryWhileCourtNotSitting : Bool)
  /-- (e) a stay of proceedings in the lower court. -/
  | stayOfLowerCourtProceedings
  | other
  deriving DecidableEq, Repr

/-- r 52.24(3): applications a court officer may not decide. -/
def CAApplicationKind.excludedFromOfficer : CAApplicationKind → Bool
  | .permissionToAppeal | .bailPendingAppeal | .injunction | .stayOfLowerCourtProceedings => true
  | .stayOfExecution temp => !temp
  | .other => false

/-- r 52.24(1)–(3): an officer may decide the application. -/
abbrev officerMayDecide (o : CourtOfficer) (c : OfficerMatterClass) (k : CAApplicationKind) :
    Prop :=
  o.qualified ∧ c ≠ .outside ∧ k.excludedFromOfficer = false

/-- **A court officer can never decide an application for permission to
appeal.** -/
theorem officer_never_decides_permission (o : CourtOfficer) (c : OfficerMatterClass) :
    ¬ officerMayDecide o c .permissionToAppeal := by
  rintro ⟨-, -, h⟩; simp [CAApplicationKind.excludedFromOfficer] at h

/-- A qualified officer may grant a temporary stay of execution over a
period when the court is not sitting, if the matter is within r 52.24(2). -/
theorem officer_may_grant_vacation_stay (o : CourtOfficer) (c : OfficerMatterClass)
    (ho : o.qualified) (hc : c ≠ .outside) : officerMayDecide o c (.stayOfExecution true) :=
  ⟨ho, hc, rfl⟩

/-- r 52.24(4): officers decide without an oral hearing unless an officer
directs otherwise. -/
def officerOralHearing (officerDirects : Bool) : Bool := officerDirects

/-- Who made a Court of Appeal decision, for rr 52.24(5)–(6). -/
inductive CADecisionMaker
  | courtOfficer
  /-- A single judge without a hearing. `onReview`: the decision was made on
  a review under r 52.24(5). `onPermission`: it determined an application
  for permission to appeal. -/
  | singleJudgeOnPaper (onReview onPermission : Bool)
  | singleJudgeAtHearing
  | fullCourt
  deriving DecidableEq, Repr

/-- r 52.24(5)–(6): whether a party may request review (of an officer's
decision, by a single judge) or reconsideration (of a single judge's paper
decision, by the same or another judge). -/
def mayRequestReview : CADecisionMaker → Bool
  | .courtOfficer => true
  | .singleJudgeOnPaper onReview onPermission => !onReview && !onPermission
  | _ => false

/-- A single judge's paper decision on permission to appeal cannot be
reconsidered under r 52.24(6) (consistent with s 54(4) Access to Justice
Act 1999: no appeal against a decision to give or refuse permission). -/
theorem no_reconsideration_of_permission (r : Bool) :
    mayRequestReview (.singleJudgeOnPaper r true) = false := by simp [mayRequestReview]

/-- r 52.24(7): a request under (5) or (6) must be filed within 7 days after
service of notice of the decision. -/
abbrev reviewRequestInTime (cal : Calendar) (noticeServed filed : Date) : Prop :=
  withinDaysAfter cal 7 noticeServed filed

/-- r 52.24(5)(b), (6)(b): the review or reconsideration is on paper; the
judge may direct an oral hearing and must do so if it cannot fairly be
determined on paper. -/
abbrev reviewOralDirectionComplies (cannotFairlyDetermineOnPaper directedOral : Bool) : Prop :=
  cannotFairlyDetermineOnPaper = true → directedOral = true

/-- Where notice of an officer's decision is served on Thursday 19 December
2024, a request for review filed on Thursday 26 December (Boxing Day) is
within 7 days, because every day counts for a 7-day period and r 2.8(4) does
not apply. A request filed on Friday 27 December is too late. (Whether the
office is open on Boxing Day is the r 2.8(5) question, which arises only when
the *last* day is a closed day.) -/
example : reviewRequestInTime Calendar.englandWales (Date.ofYMD 2024 12 19)
    (Date.ofYMD 2024 12 26) := by decide
example : ¬ reviewRequestInTime Calendar.englandWales (Date.ofYMD 2024 12 19)
    (Date.ofYMD 2024 12 27) := by decide

/-! ## Section VI: statutory appeals (rr 52.25–52.29) -/

/-- r 52.25: in a statutory appeal any person may apply for permission to
file evidence or to make representations at the hearing; the application
must be made promptly (structural: "promptly" fixes no period). -/
structure StatutoryAppealIntervention where
  /-- (1)(a) to file evidence; otherwise (1)(b) to make representations. -/
  toFileEvidence : Bool
  madePromptly : Bool
  deriving Repr

abbrev StatutoryAppealIntervention.properlyMade (i : StatutoryAppealIntervention) : Prop :=
  i.madePromptly = true

/-- Destinations of the statutory appeals in Section VI. -/
inductive StatutoryAppealCourt
  | highCourt
  deriving DecidableEq, Repr

/-- r 52.26: an appeal lies to the High Court against a decision of the
Secretary of State under para 16 of Sch 15 to the Law of Property Act 1922. -/
def lawOfProperty1922Route : StatutoryAppealCourt := .highCourt

/-- r 52.27(1): a party to proceedings before a tribunal within s 11(1)
Tribunals and Inquiries Act 1992 who is dissatisfied in point of law with the
decision may appeal to the High Court. -/
abbrev mayAppealFromTribunal (wasParty pointOfLaw : Bool) : Prop :=
  wasParty = true ∧ pointOfLaw = true

/-- r 52.27(2): the tribunal may state a case for the High Court, on its own
initiative or at a party's request. -/
def tribunalMayStateCase (ownInitiative partyRequested : Bool) : Bool :=
  ownInitiative || partyRequested

/-- r 52.28: the planning decisions of the Secretary of State that may be
appealed to the High Court. -/
inductive PlanningDecision
  /-- (1) on an appeal under Part VII TCPA 1990 against an enforcement notice. -/
  | enforcementNotice
  /-- (2) on an appeal under Part VIII TCPA 1990 against a s 207 notice. -/
  | section207Notice
  /-- (3) on an appeal under s 39 Planning (Listed Buildings and
  Conservation Areas) Act 1990 against a listed building enforcement notice. -/
  | listedBuildingEnforcementNotice
  deriving DecidableEq, Repr

/-- A would-be appellant to the High Court under r 52.28. -/
structure PlanningPerson where
  /-- The appellant to the Secretary of State. -/
  wasAppellant : Bool
  isLocalPlanningAuthority : Bool
  hasInterestInLand : Bool
  /-- The notice was served on this person. -/
  servedWithNotice : Bool
  deriving Repr

/-- r 52.28(1)–(3): who may appeal. -/
def PlanningPerson.eligible (p : PlanningPerson) : PlanningDecision → Bool
  | .enforcementNotice | .listedBuildingEnforcementNotice =>
      p.wasAppellant || p.isLocalPlanningAuthority || p.hasInterestInLand
  | .section207Notice =>
      p.wasAppellant || p.isLocalPlanningAuthority || (p.servedWithNotice && !p.wasAppellant)

/-- r 52.28: the appeal is on a point of law only. -/
abbrev mayAppealPlanning (p : PlanningPerson) (d : PlanningDecision) (pointOfLaw : Bool) : Prop :=
  p.eligible d = true ∧ pointOfLaw = true

/-- Under r 52.28(2) an interest in the land is not enough: a person who was
neither the appellant, the authority nor served with the notice cannot
appeal. -/
theorem s207_interest_not_enough (p : PlanningPerson) (h1 : p.wasAppellant = false)
    (h2 : p.isLocalPlanningAuthority = false) (h3 : p.servedWithNotice = false) :
    ¬ mayAppealPlanning p .section207Notice true := by
  rintro ⟨h, -⟩; simp [PlanningPerson.eligible, h1, h2, h3] at h

/-- No r 52.28 appeal lies on a question of fact. -/
theorem planning_point_of_law_only (p : PlanningPerson) (d : PlanningDecision) :
    ¬ mayAppealPlanning p d false := by
  rintro ⟨-, h⟩; exact Bool.false_ne_true h

/-- r 52.29: the pensions appeals to the High Court. -/
inductive PensionsAppeal
  /-- (a) s 151(4) Pension Schemes Act 1993, from the Pensions Ombudsman. -/
  | pensionsOmbudsman
  /-- (b) s 217(1) Pensions Act 2004, from the Pension Protection Fund
  Ombudsman. -/
  | ppfOmbudsman
  deriving DecidableEq, Repr

/-- r 52.29: the permission of the High Court is required in both cases. -/
def PensionsAppeal.highCourtPermissionRequired : PensionsAppeal → Bool
  | .pensionsOmbudsman | .ppfOmbudsman => true

/-! ## Section VII: r 52.30, reopening final appeals -/

/-- The court asked to reopen. -/
inductive ReopeningCourt
  | courtOfAppeal
  | highCourt
  | countyCourt
  deriving DecidableEq, Repr

/-- An application to reopen the final determination of an appeal (which by
r 52.30(2) includes an application for permission to appeal). -/
structure ReopeningApplication where
  court : ReopeningCourt
  /-- The determination sought to be reopened is a final determination. -/
  finalDetermination : Bool
  /-- r 52.30(1)(a): reopening is necessary to avoid real injustice. -/
  avoidsRealInjustice : Bool
  /-- r 52.30(1)(b): the circumstances are exceptional and make it
  appropriate to reopen. -/
  exceptionalCircumstances : Bool
  /-- r 52.30(1)(c): there is no alternative effective remedy. -/
  noAlternativeEffectiveRemedy : Bool
  /-- Whether permission was needed for the original appeal (irrelevant:
  r 52.30(4)). -/
  originalAppealNeededPermission : Bool
  /-- Permission to make the application has been granted (r 52.30(4)). -/
  permissionGranted : Bool
  deriving Repr

namespace ReopeningApplication

/-- r 52.30(1): the three cumulative conditions. -/
abbrev conditionsMet (a : ReopeningApplication) : Prop :=
  a.avoidsRealInjustice = true ∧ a.exceptionalCircumstances = true
    ∧ a.noAlternativeEffectiveRemedy = true

/-- r 52.30(1), (3), (4): when the Court of Appeal or High Court may reopen. -/
abbrev mayReopen (a : ReopeningApplication) : Prop :=
  a.court ≠ .countyCourt ∧ a.finalDetermination = true ∧ a.permissionGranted = true
    ∧ a.conditionsMet

/-- **Reopening requires all three r 52.30(1) conditions.** -/
theorem reopen_requires_all_three (a : ReopeningApplication) (h : a.mayReopen) :
    a.avoidsRealInjustice = true ∧ a.exceptionalCircumstances = true
      ∧ a.noAlternativeEffectiveRemedy = true := h.2.2.2

/-- If any one condition is not met, the court may not reopen, however strong
the others are. -/
theorem no_reopen_if_any_fails (a : ReopeningApplication)
    (h : a.avoidsRealInjustice = false ∨ a.exceptionalCircumstances = false
      ∨ a.noAlternativeEffectiveRemedy = false) : ¬ a.mayReopen := by
  rintro ⟨-, -, -, h1, h2, h3⟩
  rcases h with h | h | h <;> simp_all

/-- An alternative effective remedy alone defeats the application, even
where reopening is needed to avoid real injustice in exceptional
circumstances. -/
theorem alternative_remedy_defeats (a : ReopeningApplication)
    (h : a.noAlternativeEffectiveRemedy = false) : ¬ a.mayReopen :=
  no_reopen_if_any_fails a (Or.inr (Or.inr h))

/-- r 52.30(3): the rule does not apply to appeals to the County Court. -/
theorem county_court_never (a : ReopeningApplication) (h : a.court = .countyCourt) :
    ¬ a.mayReopen := fun hr => hr.1 h

/-- r 52.30(4): permission is needed even where the original appeal needed
none. -/
theorem permission_always_needed (a : ReopeningApplication) (h : a.mayReopen) :
    a.permissionGranted = true := h.2.2.1

theorem permission_needed_even_if_original_did_not (a : ReopeningApplication)
    (_h0 : a.originalAppealNeededPermission = false) (hp : a.permissionGranted = false) :
    ¬ a.mayReopen := fun h => by simp_all [permission_always_needed a h]

end ReopeningApplication

/-- r 52.30(5)–(6): how the permission application is handled. -/
structure ReopeningPermissionHandling where
  /-- (5) the judge exceptionally directed an oral hearing. -/
  oralHearingDirected : Bool
  /-- (6) the judge directed the application to be served on the other party
  to the original appeal. -/
  directedServiceOnOtherParty : Bool
  /-- (6) that party was given an opportunity to make representations. -/
  opportunityForRepresentations : Bool
  deriving Repr

/-- r 52.30(5): there is an oral hearing only if the judge directs one. -/
def ReopeningPermissionHandling.oralHearing (h : ReopeningPermissionHandling) : Bool :=
  h.oralHearingDirected

/-- r 52.30(6): the judge must not grant permission without directing service
on the other party and giving it the opportunity to make representations. -/
abbrev ReopeningPermissionHandling.mayGrant (h : ReopeningPermissionHandling) : Prop :=
  h.directedServiceOnOtherParty = true ∧ h.opportunityForRepresentations = true

/-- r 52.30(7): there is no appeal or review from the decision on the
permission application, which is final. -/
def reopeningPermissionDecisionAppealable : Bool := false

/-- Permission cannot be granted unless the judge has directed the
application to be served on the other party. -/
theorem no_grant_without_notice (h : ReopeningPermissionHandling)
    (hs : h.directedServiceOnOtherParty = false) : ¬ h.mayGrant := by
  rintro ⟨h1, -⟩; simp_all

end Part52
end CPR
