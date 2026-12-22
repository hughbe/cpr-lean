import CPR.Part02.Time
import CPR.Part46.Review

/-!
# Practice Direction 54D, Sections V and VI: applications to quash and appeals to the Planning Court

The module docstring of `CPR/PD/PD54D/Main.lean` has the source, the
paragraph status table and the source check for the whole practice
direction. This file type-checks on its own (it does not import `Main`) and
shares the namespace `CPR.PD54D`, using names that `Main` does not use.
-/

namespace CPR
namespace PD54D

open Date Part02 Calendar

/-- Para 1.3: the appeals that are "appeals to the Planning Court". Para 6.11
and para 6.16 distinguish the subsections of s 289. -/
inductive AppealRoute
  /-- s 289(1) TCPA 1990 (enforcement notice appeals). -/
  | tcpa289_1
  /-- s 289(2) TCPA 1990. -/
  | tcpa289_2
  /-- s 65(1) PLBCA 1990. -/
  | plbca65_1
  deriving DecidableEq, Repr

/-! ## Section V: applications to quash certain orders, schemes, etc. -/

/-- Para 5.3: the subject of the application, which decides who else is
served. -/
inductive QuashRecipient
  /-- A compulsory purchase order made by an authority other than the
  Minister, or a clearance order under the Housing Act 1985: the authority
  that made it. -/
  | compulsoryPurchase
  /-- A scheme or order made by an authority other than the Secretary of
  State "to which Section 2 of the Highways Act 1980 applies": the authority
  that made it.

  [QA pd54d-para5-3] Section 2 of the Highways Act 1980 concerns the highway
  authority for a road that ceases to be a trunk road; the provision for
  challenging schemes and orders in the High Court is Schedule 2. -/
  | highwaysScheme
  /-- A structure plan, local plan or other development plan: the local
  planning authority that prepared it. -/
  | developmentPlan
  /-- A decision, order or action to which s 21 Land Compensation Act 1961
  applies: the authority concerned, or (if that authority applies) every
  person who could apply under s 21.

  [QA pd54d-para5-3-lca1961] Section 21 of the Land Compensation Act 1961
  was repealed on 6 April 2012 by the Localism Act 2011 (ss 232(5) and
  240(2) and Sch 25 Pt 34, with the saving in s 232(8)). -/
  | landCompensation
  /-- A scheme under Sch 32 Local Government, Planning and Land Act 1980: the
  body that adopted it. -/
  | enterpriseZone
  /-- Para 5.5: an order under the Road Traffic Regulation Act 1984. -/
  | roadTraffic
  /-- Para 5.10: a public spaces protection order (s 66 Anti-social
  Behaviour, Crime and Policing Act 2014). -/
  | pspo
  deriving DecidableEq, Repr

/-- Para 5.5: who made a road traffic order. -/
inductive RTROrderMaker
  | minister
  | authorityWithMinisterConsentOrDirection
  | authorityOtherwise
  deriving DecidableEq, Repr

/-- Para 5.5: who is served with the claim form for a road traffic order
(in place of para 5.3). The first component says whether the Minister is
served, and the second whether the authority is served. -/
def rtrServe : RTROrderMaker → Bool × Bool
  | .minister => (true, false)
  | .authorityWithMinisterConsentOrDirection => (true, true)
  | .authorityOtherwise => (false, true)

/-- Para 5.3 is "subject to paragraph 5.5": for a road traffic order made by
a local authority on its own, the Minister is not served. -/
example : (rtrServe .authorityOtherwise).1 = false := rfl

/-- Paras 5.6–5.9: evidence in a Section V application is by witness
statement (5.6), and paras 5.7–5.9 set the timetable.

[QA pd54d-para5-6] Para 5.6 speaks of "an application under this paragraph".
Para 5.6 provides for no application; the applications are those to which
Section V applies (para 5.1(1), "This section applies"). -/
structure QuashTimetable where
  claimFormServed : Date
  applicantStatementFiled : Date
  /-- 5.7(b), 5.8: service of the applicant's statement on the respondent
  (at the time of filing). -/
  applicantStatementServed : Date
  respondentStatementFiled : Option Date
  hearing : Date
  /-- 5.9: the court has ordered otherwise. -/
  courtOrderedOtherwise : Bool
  deriving DecidableEq, Repr

/-- Para 5.8(a): the last day for the respondent's witness statement. -/
def QuashTimetable.respondentDeadline (t : QuashTimetable) : Date :=
  t.applicantStatementServed + 21

/-- Paras 5.7–5.9: (5.7) the applicant's statement is filed within 14 days
after service of the claim form and served when filed; (5.8) the
respondent's is filed within 21 days after service of the applicant's;
(5.9) unless the court otherwise orders, the hearing is not earlier than 14
days after the respondent's time has expired.

Modelling choice: "not earlier than 14 days after" the respondent's time
has expired is read as 14 clear days after the last day for the respondent's
statement (r 2.8(3)). -/
abbrev QuashTimetable.complies (cal : Calendar) (t : QuashTimetable) : Prop :=
  withinDaysAfter cal 14 t.claimFormServed t.applicantStatementFiled ∧
    t.applicantStatementServed = t.applicantStatementFiled ∧
    (∀ r, t.respondentStatementFiled = some r → withinDaysAfter cal 21 t.applicantStatementServed r) ∧
    (t.courtOrderedOtherwise = false → atLeastDaysAfter cal 14 t.respondentDeadline t.hearing)

/-- Para 5.9: without an order, the hearing is at least 36 days after service
of the applicant's witness statement (21 days for the respondent, then 14
clear days). -/
theorem quash_hearing_not_before (cal : Calendar) (t : QuashTimetable)
    (h : t.complies cal) (ho : t.courtOrderedOtherwise = false) :
    t.applicantStatementServed.num + 36 ≤ t.hearing.num := by
  have h4 := h.2.2.2 ho
  rw [atLeastDaysAfter_long cal (by decide)] at h4
  simp only [QuashTimetable.respondentDeadline] at h4
  have : (t.applicantStatementServed + 21).num = t.applicantStatementServed.num + 21 := rfl
  omega

/-! ## Section VI: appeals to the Planning Court -/

/-- Paras 6.1–6.2: an application for permission to appeal under s 289 TCPA
1990 or s 65 PLBCA 1990. -/
structure PermissionApplication where
  noticeOfDecision : Date
  madeOn : Date
  /-- 6.2(a): in writing with reasons. -/
  writtenWithReasons : Bool
  /-- 6.2(b): includes an application to extend time, with reasons for the
  delay. -/
  extensionApplication : Bool
  /-- 6.3: served on the para 6.11 persons, with the draft appellant's
  notice and the evidence, before filing. -/
  servedBeforeFiling : Bool
  /-- 6.4(a)–(d): decision, draft appellant's notice, evidence verifying
  facts, evidence of service. -/
  documentsFiled : Bool
  deriving DecidableEq, Repr

/-- Para 6.1: made within 28 days after notice of the decision was given. -/
abbrev PermissionApplication.inTime (cal : Calendar) (a : PermissionApplication) : Prop :=
  withinDaysAfter cal 28 a.noticeOfDecision a.madeOn

/-- Paras 6.1–6.4: the application complies. A late application needs an
application to extend time (para 6.2(b)). -/
abbrev PermissionApplication.complies (cal : Calendar) (a : PermissionApplication) : Prop :=
  a.writtenWithReasons = true ∧ a.servedBeforeFiling = true ∧ a.documentsFiled = true ∧
    (¬ a.inTime cal → a.extensionApplication = true)

/-- Para 6.5(b): unless the court otherwise orders, the hearing is not less
than 21 days after filing (21 clear days, r 2.8(3)). -/
abbrev permissionHearingOk (cal : Calendar) (filed hearing : Date) : Prop :=
  atLeastDaysAfter cal 21 filed hearing

/-- Para 6.7(b): a respondent's witness statement or affidavit is served on
the applicant at least 2 days before the hearing (r 2.8(4) applies), unless
the court otherwise allows. -/
abbrev respondentEvidenceInTime (cal : Calendar) (hearing served : Date) : Prop :=
  atLeastDaysBefore cal 2 hearing served

/-- Para 6.10(c): the appellant's notice is served and filed within 7 days
of the grant of permission. -/
abbrev appellantsNoticeInTime (cal : Calendar) (granted d : Date) : Prop :=
  withinDaysAfter cal 7 granted d

/-- Para 6.11: the persons to be served with the appellant's notice. -/
structure Respondents where
  /-- (a) the Secretary of State. -/
  secretaryOfState : Bool
  /-- (b) the local planning authority (or, where it appeals, the appellant
  or applicant below). -/
  authorityOrOtherSide : Bool
  /-- (c) s 289(1) or s 65(1): anyone else with an interest in the land. -/
  othersWithInterest : Bool
  /-- (d) s 289(2): anyone else served with the notice. -/
  othersServedWithNotice : Bool
  deriving DecidableEq, Repr

def Respondents.complete (route : AppealRoute) (r : Respondents) : Bool :=
  r.secretaryOfState && r.authorityOrOtherSide &&
    match route with
    | .tcpa289_1 | .plbca65_1 => r.othersWithInterest
    | .tcpa289_2 => r.othersServedWithNotice

/-- Para 6.14: where the decision was wrong in law the court remits it to the
Secretary of State; it does not set aside or vary it. -/
inductive ErrorOfLawDisposal
  | remit
  deriving DecidableEq, Repr

/-! ### Para 6.16: Aarhus costs -/

/-- Para 6.16: the appeals the practice direction treats as reviews under
statute for the Aarhus costs rules: those under s 289(1) or (2) TCPA 1990
and s 65(1) PLBCA 1990. -/
def pdTreatsAsReview : AppealRoute → Bool
  | _ => true

/-- r 46.24(3): the form of each appeal for Section IX of Part 46. -/
def ruleForm : AppealRoute → Part46.Aarhus.Form
  | .tcpa289_1 => .appealTCPA289
  | .plbca65_1 => .appealListedBuildings65
  | .tcpa289_2 => .otherAppeal

/-- [QA pd54d-para6-16] An appeal under s 289(2) TCPA 1990 is within
para 6.16 but outside r 46.24(3), which brings in only s 289(1) TCPA 1990
and s 65(1) PLBCA 1990 appeals. -/
theorem s289_2_outside_r46_24 :
    pdTreatsAsReview .tcpa289_2 = true ∧ (ruleForm .tcpa289_2).inScope = false := ⟨rfl, rfl⟩

/-- The other two appeals are within both para 6.16 and r 46.24(3). -/
theorem other_appeals_agree (r : AppealRoute) (h : r ≠ .tcpa289_2) :
    (ruleForm r).inScope = pdTreatsAsReview r := by
  cases r <;> simp_all [ruleForm, pdTreatsAsReview, Part46.Aarhus.Form.inScope]

/-- [QA pd54d-para6-16] The rules para 6.16 cites, and the rules that now
govern Aarhus costs (Part 46, Section IX). -/
def citedRules : List String := ["45.41", "45.42", "45.43", "45.44"]
def aarhusRules : List String := ["46.24", "46.25", "46.26", "46.27", "46.28"]

theorem cited_rules_not_aarhus : ∀ r ∈ citedRules, r ∉ aarhusRules := by decide

/-! ## Dated examples -/

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- Para 6.5: an application filed on Monday 7 June 2027 may be heard on
Tuesday 29 June at the earliest. -/
example : permissionHearingOk ew (ymd 2027 6 7) (ymd 2027 6 29) := by decide
example : ¬ permissionHearingOk ew (ymd 2027 6 7) (ymd 2027 6 28) := by decide

end PD54D
end CPR
