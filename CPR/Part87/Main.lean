import CPR.Part23.Main
import CPR.Part52.Main

/-!
# CPR Part 87: Applications for Writ of Habeas Corpus

Sources: <https://www.legislation.gov.uk/uksi/1998/3132/part/87> (up to date to
14 December 2026) and
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-87-applications-for-writ-of-habeas-corpus>
(page "Updated: Thursday, 6 April 2023"). Part 87 was inserted from 6 April 2015 by S.I. 2014/3299,
replacing RSC Order 54. The legislation.gov.uk text is modelled. The two
texts differ in numbering the Sections: legislation.gov.uk heads them
"SECTION 1", "SECTION 2", "SECTION 3" and r 87.1(2) says "Sections 2 and 3";
justice.gov.uk heads them "I", "II", "III" without the word "Section", and
its r 87.1(2) says "Sections II and III" while its r 87.1(a) and (b) keep
"Section 2" and "Section 3". justice.gov.uk also runs footnote markers into
"Family Procedure Rules 2010" (r 87.1) and "County Courts Act 1984"
(r 87.12(4)(a)) [QA b3-part87]. [QA part87-contents] In both texts three
contents entries differ from the rule headings: r 87.2 ("the writ" in the
contents, "a writ" in the heading), r 87.3 ("by a judge", heading "by a
single judge") and r 87.12 ("or answer a charge", heading "or to answer a
charge").

[QA r87-1] In both texts r 87.1 has a paragraph "(2) In Sections 2 and 3—"
but its opening words, "87.1 This Part contains rules about applications to
the court as follows —", are not numbered "(1)". The declarations below cite
the opening words as r 87.1(1). The words after "Practice Form No. 89 /
91 / 92" in rr 87.8(1), 87.12(2)–(3) were omitted from 1 October 2022 by
S.I. 2022/783 in both versions.

| Rule | Subject | Status |
|---|---|---|
| r 87.1 | Scope; "judge" and "court" mean the High Court | formalised (`WritKind`, `Forum`; the minors note is structural) |
| r 87.2 | How to apply: Part 8 claim form + evidence, Administrative Court, without notice, urgency | formalised (`Application`, `Application.properlyMade`) |
| r 87.3 | Initial consideration: on paper, or in court, or otherwise than in court | formalised (`InitialMode`, `initialModeAllowed`) |
| r 87.4 | Paper consideration: powers (a)–(f); reconsideration request in 7 days; 2 days' notice | formalised (`PaperPower`, `requestInTime`, `hearingNoticeInTime`) |
| r 87.5 | Powers at a hearing (a)–(g) | formalised (`HearingPower`) |
| r 87.6 | Release order is sufficient authority to release | formalised (`sufficientAuthority`) |
| r 87.7 | Protected parties: initial consideration otherwise than in court | formalised (inside `initialModeAllowed`) |
| r 87.8 | Practice Form No. 89; directions as to the return | formalised (`IssuedWrit.complies`) |
| r 87.9 | Service of the writ; the court's notice to all parties | formalised (`requiredMethod`, `ServiceOnRespondent`, `CourtNotice`) |
| r 87.10 | The return: indorsed or annexed; all causes; amendment with permission | formalised (`Return`) |
| r 87.11 | Applications at the hearing of the writ | structural (`HearingApplication`) |
| r 87.12 | Writs to give evidence or answer a charge; orders to bring up a prisoner | formalised (`practiceForm`, `bringUpForum`) |

Counts: formalised 11, partial 0, structural 1, omitted 0.

Appeals are not in Part 87: by r 52.3(1)(a)(ii) no permission is needed to
appeal against a refusal to grant habeas corpus. `refusalDecision` builds the
`Part52.Decision` for a dismissal under r 87.5(f) and
`refusal_appeal_needs_no_permission` applies `Part52`'s theorem to it.

Time limits use r 2.8 (`CPR.Part02.Time`): the 2-day notice of r 87.4(4) is
a period of 5 days or less, so weekends, bank holidays, Christmas Day and
Good Friday do not count; the 7 days of r 87.4(3) count every day.
-/

namespace CPR
namespace Part87

open Date Part02

/-! ## r 87.1: scope and interpretation -/

/-- r 87.1(1) [QA r87-1] (the unnumbered opening words of r 87.1): the
writs dealt with by this Part. Section 2 covers the writ
for release; Section 3 the other two. (Applications for release of a minor
are governed by the Family Procedure Rules 2010: structural note.) -/
inductive WritKind
  | forRelease
  | toGiveEvidence
  | toAnswerACharge
  deriving DecidableEq, Repr

/-- r 87.1(1)(a)–(b): the Section of this Part that governs each writ. -/
def WritKind.section : WritKind → Nat
  | .forRelease => 2
  | .toGiveEvidence | .toAnswerACharge => 3

/-- r 87.1(2): in Sections 2 and 3 "judge" means a judge of the High Court
and "court" the High Court, unless otherwise specified (the only other court
specified is the County Court in r 87.12(4)(a)). -/
inductive Forum
  | highCourtJudge
  | divisionalCourtKB
  | countyCourtJudge
  deriving DecidableEq, Repr

/-! ## r 87.2: how to make the application for a writ for release -/

/-- r 87.2: the facts about an application for a writ of habeas corpus for
release. -/
structure Application where
  /-- r 87.2(1)(a): a Part 8 claim form was filed. -/
  claimFormFiled : Bool
  /-- r 87.2(4): the claim form was filed in the Administrative Court. -/
  filedInAdministrativeCourt : Bool
  /-- r 87.2(1)(b): a witness statement or affidavit was filed. -/
  evidenceFiled : Bool
  /-- r 87.2(2)(a): the evidence states that the application is made at the
  instance of the detained person. -/
  statesAtInstanceOfDetained : Bool
  /-- r 87.2(2)(b): the evidence sets out the nature of the detention. -/
  setsOutNatureOfDetention : Bool
  /-- r 87.2(2)(c): the evidence is made by the detained person. -/
  madeByDetainedPerson : Bool
  /-- r 87.2(3): the detained person is unable to make the evidence. -/
  detainedPersonUnable : Bool
  /-- r 87.2(3)(b): the evidence states why the detained person is unable. -/
  statesReasonForInability : Bool
  /-- r 87.2(6): the case is one of urgency. -/
  urgent : Bool
  /-- r 87.2(6)(a): the judge has dispensed with the claim form. -/
  claimFormDispensedWith : Bool
  /-- r 87.7: the application is made on behalf of a protected party. -/
  onBehalfOfProtectedParty : Bool
  deriving DecidableEq, Repr

namespace Application

/-- r 87.2(6)(a): the claim form may be dispensed with only in a case of
urgency. -/
abbrev dispensationValid (a : Application) : Prop :=
  a.claimFormDispensedWith = true → a.urgent = true

/-- r 87.2(1)(a), (4), (6)(a): the claim form requirement is met if a claim
form was filed in the Administrative Court, or the judge validly dispensed
with it. -/
abbrev claimFormRequirementMet (a : Application) : Prop :=
  (a.claimFormFiled = true ∧ a.filedInAdministrativeCourt = true) ∨
    (a.claimFormDispensedWith = true ∧ a.urgent = true)

/-- r 87.2(2)–(3): the witness statement or affidavit complies. It must be
made by the detained person unless they are unable, in which case another
person may make it but must give the reason. -/
abbrev evidenceComplies (a : Application) : Prop :=
  a.evidenceFiled = true ∧ a.statesAtInstanceOfDetained = true ∧
    a.setsOutNatureOfDetention = true ∧
    (a.madeByDetainedPerson = true ∨
      (a.detainedPersonUnable = true ∧ a.statesReasonForInability = true))

/-- r 87.2: the application is properly made. r 87.2(5) (it may be made
without notice) imposes no requirement, so notice to the respondent is not
a condition.

Modelling choice: r 87.2(6)(a) lets the judge dispense only with the claim
form; the witness statement or affidavit is always required. -/
abbrev properlyMade (a : Application) : Prop :=
  a.claimFormRequirementMet ∧ a.evidenceComplies

/-- Without urgency, an application with no claim form filed in the
Administrative Court is never properly made. -/
theorem no_claim_form_not_urgent (a : Application) (hu : a.urgent = false)
    (hc : a.claimFormFiled = false ∨ a.filedInAdministrativeCourt = false) :
    ¬ a.properlyMade := by
  rintro ⟨h | h, -⟩
  · rcases hc with hc | hc <;> simp_all
  · simp_all

/-- Evidence made by someone other than the detained person, who was able to
make it, never complies (r 87.2(2)(c), (3)). -/
theorem third_party_evidence_needs_inability (a : Application)
    (hm : a.madeByDetainedPerson = false) (hu : a.detainedPersonUnable = false) :
    ¬ a.properlyMade := by
  rintro ⟨-, -, -, -, h | h⟩ <;> simp_all

end Application

/-! ## rr 87.3 and 87.7: initial consideration -/

/-- r 87.3: how the application is first considered. -/
inductive InitialMode
  /-- r 87.3(1): on paper. -/
  | paper
  /-- r 87.3(2)(a): by a judge sitting in court. -/
  | inCourt
  /-- r 87.3(2)(b), r 87.7: by a judge otherwise than in court. -/
  | otherwiseThanInCourt
  deriving DecidableEq, Repr

/-- rr 87.3 and 87.7: whether the application may first be considered in the
given mode. `judgeSittingInCourt` says whether a judge is sitting in court.

Modelling choice: consideration on paper is a form of consideration
"otherwise than in court", so r 87.7 does not stop a judge considering a
protected party's application on paper under r 87.3(1).

Modelling choice: where no judge is sitting in court, r 87.3(2)(b) requires
consideration by a judge otherwise than in court whether or not r 87.7
applies. -/
def initialModeAllowed (a : Application) (judgeSittingInCourt : Bool) :
    InitialMode → Bool
  | .paper => true
  | .inCourt => !a.onBehalfOfProtectedParty && judgeSittingInCourt
  | .otherwiseThanInCourt => a.onBehalfOfProtectedParty || !judgeSittingInCourt

/-- r 87.7: an application on behalf of a protected party is never first
considered by a judge sitting in court. -/
theorem protected_never_in_court (a : Application) (j : Bool)
    (h : a.onBehalfOfProtectedParty = true) :
    initialModeAllowed a j .inCourt = false := by
  simp [initialModeAllowed, h]

/-- r 87.3(2)(a): an ordinary application, not considered on paper, while a
judge is sitting in court, must be heard in court. -/
theorem ordinary_not_on_paper_in_court (a : Application)
    (h : a.onBehalfOfProtectedParty = false) (m : InitialMode) (hm : m ≠ .paper)
    (ha : initialModeAllowed a true m = true) : m = .inCourt := by
  cases m <;> simp_all [initialModeAllowed]

/-- There is always a lawful way to consider the application first. -/
theorem some_mode_allowed (a : Application) (j : Bool) :
    ∃ m, initialModeAllowed a j m = true := ⟨.paper, rfl⟩

/-! ## r 87.4: initial consideration on paper -/

/-- r 87.4(1)(a)–(f): what the judge may do on paper. -/
inductive PaperPower
  | issueWrit             -- (a)
  | adjournToHearing      -- (b)
  | divisionalCourt       -- (c) direct consideration by a KB Divisional Court
  | continueAsJRPermission -- (d) continue as a judicial review permission application
  | otherDirections       -- (e)
  | dismiss               -- (f)
  deriving DecidableEq, Repr

/-- r 87.5(a)–(g): what the judge may do at a hearing. -/
inductive HearingPower
  | issueWrit             -- (a)
  | adjournToFurtherHearing -- (b)
  | divisionalCourt       -- (c)
  | continueAsJRPermission -- (d)
  | otherDirections       -- (e)
  | dismiss               -- (f)
  | orderRelease          -- (g)
  deriving DecidableEq, Repr

/-- Each paper power has a counterpart at a hearing (adjourning to a hearing
corresponds to adjourning to a further hearing). -/
def PaperPower.atHearing : PaperPower → HearingPower
  | .issueWrit => .issueWrit
  | .adjournToHearing => .adjournToFurtherHearing
  | .divisionalCourt => .divisionalCourt
  | .continueAsJRPermission => .continueAsJRPermission
  | .otherDirections => .otherDirections
  | .dismiss => .dismiss

/-- The hearing powers strictly extend the paper powers: the only power
missing on paper is to order release (r 87.5(g)). A judge on paper can never
order the detained person's release directly; at most the writ issues. -/
theorem release_only_at_hearing (h : HearingPower) :
    (∃ p : PaperPower, p.atHearing = h) ↔ h ≠ .orderRelease := by
  constructor
  · rintro ⟨p, rfl⟩; cases p <;> decide
  · intro hne
    cases h
    · exact ⟨.issueWrit, rfl⟩
    · exact ⟨.adjournToHearing, rfl⟩
    · exact ⟨.divisionalCourt, rfl⟩
    · exact ⟨.continueAsJRPermission, rfl⟩
    · exact ⟨.otherDirections, rfl⟩
    · exact ⟨.dismiss, rfl⟩
    · exact absurd rfl hne

/-- r 87.4(2)–(3): a request to reconsider a paper dismissal at a hearing
must be filed within 7 days after service of the dismissal order. -/
abbrev requestInTime (cal : Calendar) (dismissalServed filed : Date) : Prop :=
  withinDaysAfter cal 7 dismissalServed filed

/-- The 7-day period counts every day: the last day is 7 days after service. -/
theorem requestInTime_iff (cal : Calendar) (s f : Date) :
    requestInTime cal s f ↔ s.num ≤ f.num ∧ f.num ≤ (s + 7).num := by
  simp only [requestInTime, withinDaysAfter_long cal (by decide : 5 < 7), add_num]

/-- r 87.4(2): a reconsideration request exists only after a paper dismissal. -/
abbrev mayRequestReconsideration (p : PaperPower) : Prop := p = .dismiss

/-- r 87.4(4): the applicant and the respondent must each be given at least
2 days' notice of the hearing date. -/
abbrev hearingNoticeInTime (cal : Calendar) (hearing toApplicant toRespondent : Date) : Prop :=
  atLeastDaysBefore cal 2 hearing toApplicant ∧ atLeastDaysBefore cal 2 hearing toRespondent

/-- If notice to either party is given on the last permissible day computed
by r 2.8, the notice is in time; notice given on any earlier day is also in
time. -/
theorem notice_on_lastDay_in_time (cal : Calendar) (hearing d a r : Date)
    (h : lastDayBefore cal 2 hearing = some d) (hd : 0 < d.num)
    (ha : a.num ≤ d.num) (hr : r.num ≤ d.num) :
    hearingNoticeInTime cal hearing a r :=
  ⟨Part23.atLeastDaysBefore_of_le cal 2 hearing d a
      (Part23.lastDayBefore_sound cal (by decide) hearing d h hd) ha,
   Part23.atLeastDaysBefore_of_le cal 2 hearing d r
      (Part23.lastDayBefore_sound cal (by decide) hearing d h hd) hr⟩

/-! ## r 87.6: authority to release -/

/-- Those who may act on a release order (r 87.6). -/
inductive Custodian
  | prisonGovernor
  | policeOfficer
  | otherPerson
  deriving DecidableEq, Repr

/-- r 87.6: an order under r 87.5(g) is sufficient authorisation for any
custodian to release the detained person.

Modelling choice: r 87.6 names only the order under r 87.5(g), so no other
order under r 87.4 or r 87.5 is treated as authority to release. -/
def sufficientAuthority (_c : Custodian) : HearingPower → Bool
  | .orderRelease => true
  | _ => false

theorem release_order_suffices (c : Custodian) : sufficientAuthority c .orderRelease = true := rfl

/-! ## r 87.8: form of the writ and directions as to the return -/

/-- r 87.8 and r 87.12(2)–(3): the Practice Form for each writ. -/
def practiceForm : WritKind → Nat
  | .forRelease => 89
  | .toGiveEvidence => 91
  | .toAnswerACharge => 92

/-- r 87.8: facts about an issued writ for release. -/
structure IssuedWrit where
  formNo : Nat
  /-- r 87.8(2): directions given as to the court or judge before whom the
  writ is returnable. -/
  returnableBefore : Option Forum
  /-- r 87.8(2): directions given as to the return date. -/
  returnDate : Option Date
  deriving DecidableEq, Repr

/-- r 87.8: the writ is in Form 89 and both directions are given. -/
abbrev IssuedWrit.complies (w : IssuedWrit) : Prop :=
  w.formNo = practiceForm .forRelease ∧ w.returnableBefore.isSome ∧ w.returnDate.isSome

/-! ## r 87.9: service of the writ -/

/-- r 87.9(1)–(2): the two methods of serving the writ. -/
inductive ServiceMethod
  | personal
  /-- r 87.9(2): leaving it with an employee or agent of the respondent at
  the place where the detained person is held. -/
  | leaveWithEmployeeAtPlaceOfDetention
  deriving DecidableEq, Repr

/-- Facts about a respondent relevant to r 87.9. -/
structure Respondent where
  /-- r 87.9(2): the respondent is a prison governor or other public official. -/
  publicOfficial : Bool
  /-- r 87.9(2): personal service is not practicable. -/
  personalServiceImpracticable : Bool
  deriving DecidableEq, Repr

/-- r 87.9(1)–(2): the method by which the writ must be served on a
respondent. Personal service is required unless it is impracticable or the
respondent is a governor of a prison or other public official. -/
def requiredMethod (r : Respondent) : ServiceMethod :=
  if r.publicOfficial || r.personalServiceImpracticable then
    .leaveWithEmployeeAtPlaceOfDetention
  else .personal

/-- A prison governor is never served personally under r 87.9. -/
theorem governor_not_personal (r : Respondent) (h : r.publicOfficial = true) :
    requiredMethod r = .leaveWithEmployeeAtPlaceOfDetention := by
  simp [requiredMethod, h]

/-- r 87.9(3): what each respondent receives where several are named: the
original writ goes to the first-named, copies to the others. -/
inductive Document
  | originalWrit
  | copyOfWrit
  deriving DecidableEq, Repr

/-- r 87.9(3): the document to be served on the respondent at position `i`
(counting from 0) in the writ. -/
def documentFor (i : Nat) : Document := if i = 0 then .originalWrit else .copyOfWrit

/-- Exactly one respondent receives the original writ. -/
theorem original_only_first (i : Nat) : documentFor i = .originalWrit ↔ i = 0 := by
  unfold documentFor; split <;> simp_all

/-- A respondent on the list of `n` respondents, with what was done. -/
structure ServiceOnRespondent where
  respondent : Respondent
  method : ServiceMethod
  document : Document
  deriving DecidableEq, Repr

/-- r 87.9(1)–(3): the writ is properly served on each of the listed
respondents (in the order named in the writ). -/
def properlyServed (l : List ServiceOnRespondent) : Bool :=
  (l.zipIdx).all fun (s, i) =>
    s.method == requiredMethod s.respondent && s.document == documentFor i

/-- r 87.9(4): the notice the court must give to all parties. -/
structure CourtNotice where
  /-- (a) before whom and when the writ is to be returned. -/
  returnForumAndDate : Bool
  /-- (b) that committal proceedings may be taken in default of obedience. -/
  committalWarning : Bool
  deriving DecidableEq, Repr

abbrev CourtNotice.complete (n : CourtNotice) : Prop :=
  n.returnForumAndDate = true ∧ n.committalWarning = true

/-! ## r 87.10: the return -/

/-- r 87.10: facts about a return to a writ for release. -/
structure Return where
  /-- (1)(a): indorsed on or annexed to the writ. -/
  indorsedOrAnnexed : Bool
  /-- (1)(b): states all the causes of the detention. -/
  statesAllCauses : Bool
  /-- (3): filed and served on the applicant as the issuing court directed. -/
  filedAndServedAsDirected : Bool
  /-- (2): the return has been amended or substituted. -/
  amendedOrSubstituted : Bool
  /-- (2): with the permission of the court or judge before whom the writ is
  returnable. -/
  permissionForAmendment : Bool
  deriving DecidableEq, Repr

abbrev Return.valid (r : Return) : Prop :=
  r.indorsedOrAnnexed = true ∧ r.statesAllCauses = true ∧ r.filedAndServedAsDirected = true ∧
    (r.amendedOrSubstituted = true → r.permissionForAmendment = true)

/-- r 87.10(1)(b): a return omitting any cause of detention is invalid. -/
theorem return_must_state_all_causes (r : Return) (h : r.statesAllCauses = false) :
    ¬ r.valid := by
  rintro ⟨-, h', -⟩; simp_all

/-! ## r 87.11: the hearing of the writ -/

/-- r 87.11: applications that may be made at the hearing of the writ
(structural: the rule says what may be applied for, not how it is decided). -/
inductive HearingApplication
  | dischargeDetainedPerson
  | remandDetainedPerson
  | amendReturn
  | quashReturn
  deriving DecidableEq, Repr

/-! ## r 87.12: writs to give evidence or answer a charge -/

/-- r 87.12(1): an application for a Section 3 writ is made to a judge (of
the High Court) and supported by a witness statement or affidavit. -/
structure Section3Application where
  kind : WritKind
  madeTo : Forum
  supportedByEvidence : Bool
  deriving DecidableEq, Repr

abbrev Section3Application.valid (a : Section3Application) : Prop :=
  a.kind ≠ .forRelease ∧ a.madeTo = .highCourtJudge ∧ a.supportedByEvidence = true

/-- r 87.12(4)(a): an application for an order (not a writ) to bring up a
prisoner to give evidence must be made to a High Court judge, or, for an
order under s 57 County Courts Act 1984, to a judge of the County Court.
r 87.12(4)(b) requires the application to be supported by a witness
statement or affidavit; that requirement is not part of this function. -/
def bringUpForum (underSection57CCA : Bool) : Forum :=
  if underSection57CCA then .countyCourtJudge else .highCourtJudge

/-- The three writs have distinct Practice Forms. -/
theorem practiceForm_injective (a b : WritKind) (h : practiceForm a = practiceForm b) : a = b := by
  cases a <;> cases b <;> simp_all [practiceForm]

/-! ## Appeals: r 52.3(1)(a)(ii) -/

/-- The `Part52.Decision` describing a dismissal under r 87.5(f) by the High
Court, appealed to the court `to` (routes of appeal are outside the rules).

Modelling choice: a dismissal of the application at a hearing under
r 87.5(f) is a "refusal to grant habeas corpus" for r 52.3(1)(a)(ii); a
paper dismissal under r 87.4(1)(f) is followed instead by the r 87.4(2)
request for a hearing. No practice direction or enactment requiring
permission is assumed, and proceedings are not contempt proceedings.
(Statutory routes of appeal in criminal causes, e.g. the Administration of
Justice Act 1960, are outside the model.) -/
def refusalDecision (to : Part52.Court) (divisional : Bool) : Part52.Decision where
  lower := .highCourt
  to := to
  subject := .refusalOfHabeasCorpus
  divisionalCourt := divisional
  madeOnAppeal := false
  contempt := false
  upperTribunalRefusedPermission := false
  pdRequiresPermission := false
  enactmentRequiresPermission := false

/-- No permission is needed to appeal against the dismissal of an
application for a writ of habeas corpus for release at a hearing
(r 52.3(1)(a)(ii)), whichever court hears the appeal. -/
theorem refusal_appeal_needs_no_permission (to : Part52.Court) (divisional : Bool) :
    (refusalDecision to divisional).permissionRequired = false :=
  Part52.Decision.excepted_subject_no_permission _ (Or.inl rfl) (by simp [refusalDecision])
    rfl rfl rfl

/-- An appeal by the respondent against an order for release (r 87.5(g)) is
not an appeal against "a refusal to grant habeas corpus", so r 52.3(1)(a)
requires permission. -/
theorem release_appeal_needs_permission (to : Part52.Court) :
    ({ refusalDecision to false with subject := .other } : Part52.Decision).permissionRequired
      = true := by
  simp [refusalDecision, Part52.Decision.permissionRequired, Part52.Decision.withinHead1a,
    Part52.Decision.excepted1a]

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- A paper dismissal served on Tuesday 22 December 2026: the 7 days of
r 87.4(3) count every day, including Christmas, so the period ends on
Tuesday 29 December 2026. (If the court office is closed on that day,
r 2.8(5) allows filing on the next day it is open:
`Part02.inTimeAtCourtOffice`.) -/
example : requestInTime ew (ymd 2026 12 22) (ymd 2026 12 29) := by decide
example : ¬ requestInTime ew (ymd 2026 12 22) (ymd 2026 12 30) := by decide
example : lastDayWithin ew 7 (ymd 2026 12 22) = some (ymd 2026 12 29) := by decide

/-- A reconsideration hearing on Monday 21 December 2026: two clear business
days (Thursday 17 and Friday 18 December) must precede it, so notice must be
given by Wednesday 16 December 2026. -/
example : lastDayBefore ew 2 (ymd 2026 12 21) = some (ymd 2026 12 16) := by decide
example : hearingNoticeInTime ew (ymd 2026 12 21) (ymd 2026 12 16) (ymd 2026 12 15) := by decide
example : ¬ hearingNoticeInTime ew (ymd 2026 12 21) (ymd 2026 12 17) (ymd 2026 12 15) := by decide

/-- A hearing on Tuesday 29 December 2026: Christmas Day (Friday), the
weekend and the substitute Boxing Day holiday (Monday 28th) do not count;
the two clear days are Wednesday 23 and Thursday 24 December, so notice must
be given by Tuesday 22 December 2026. -/
example : lastDayBefore ew 2 (ymd 2026 12 29) = some (ymd 2026 12 22) := by decide

/-- Two respondents: a prison governor and a private individual who can
be found. The governor receives the original by leaving it at the prison;
the second respondent is served personally with a copy. -/
example : properlyServed
    [ ⟨⟨true, false⟩, .leaveWithEmployeeAtPlaceOfDetention, .originalWrit⟩,
      ⟨⟨false, false⟩, .personal, .copyOfWrit⟩ ] = true := by decide
/-- Serving the original on the second-named respondent does not comply with
r 87.9(3). -/
example : properlyServed
    [ ⟨⟨true, false⟩, .leaveWithEmployeeAtPlaceOfDetention, .copyOfWrit⟩,
      ⟨⟨false, false⟩, .personal, .originalWrit⟩ ] = false := by decide

/-- An urgent application by a friend of a detained person who cannot make a
statement, with the claim form dispensed with. -/
example : Application.properlyMade
    { claimFormFiled := false, filedInAdministrativeCourt := false, evidenceFiled := true,
      statesAtInstanceOfDetained := true, setsOutNatureOfDetention := true,
      madeByDetainedPerson := false, detainedPersonUnable := true,
      statesReasonForInability := true, urgent := true, claimFormDispensedWith := true,
      onBehalfOfProtectedParty := false } := by decide

end Part87
end CPR
