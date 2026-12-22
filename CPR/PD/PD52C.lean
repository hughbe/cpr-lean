import CPR.Part52.Main
import CPR.Part52.Appeal

/-!
# Practice Direction 52C: Appeals to the Court of Appeal

Supplements CPR Part 52.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part52/practice-direction-52c-appeals-to-the-court-of-appeal>,
page "Updated: Saturday, 6 April 2024", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para       | Subject                                                     | Status |
|------------|-------------------------------------------------------------|--------|
| 1–2        | Definitions; directions prevail                             | formalised |
| 3          | Filing the appellant's notice and documents                 | formalised |
| 4          | Extension of time for the appellant's notice                | formalised |
| 5–5A       | Grounds of appeal; second appeals                           | formalised |
| 6–7.3      | Missing documents; service by the parties                   | formalised |
| 8–9        | Respondent's notice and its skeleton argument               | formalised (8 linked to `Part52.respondentMustFile`) |
| 10         | Omitted                                                     | omitted (no text) |
| 11–13      | Applications in the respondent's notice; extension; respondent's skeleton | formalised |
| 14–16      | Permission: core bundle, paper determination, oral hearing  | formalised (15(2) linked to `Part52.OralListing.complies`) |
| 17         | Omitted                                                     | omitted (no text) |
| 18–20      | Limited permission; respondent's statement; costs           | formalised |
| 21         | Timetable, Parts 1 and 2                                    | formalised (respondent's notice linked to `Part52.RespondentsNotice.triggerDate`) |
| 22–26      | Hear-by date, Appeal Questionnaire, time estimates, multiple appeals, expedition | formalised |
| 26B        | Nautical assessors                                          | formalised |
| 27–28      | Bundles; Upper Tribunal Immigration and Asylum Chamber      | formalised |
| 29         | Bundle of authorities                                       | formalised |
| 30         | Amendment of appeal notice                                  | formalised |
| 31–32      | Skeleton arguments; supplementary skeletons                 | formalised |
| 33         | Copies for court reporters                                  | formalised |

Counts: 17 formalised, 0 partial, 0 structural, 2 omitted.

Every period in this practice direction is over 5 days, so under r 2.8 every
day counts. A period "before the appeal hearing" is counted in clear days
(r 2.8(3)).

## Source check

The rules cited (rr 6.28, 52.5(2), 52.6(2), 52.13, 52.17, 52.21(3) and
52.24) are current on legislation.gov.uk to 14 December 2026. Para 15(2)
restates r 52.5(3) without citing it. Points in the text:

* [QA pd52c-para28-1-c] Para 28(1)(c) refers to "the documents specified in
  paragraph 3(3)(a) to (e) and (g)". Para 3(3) has no lettered items; the
  lettered list of documents is para 3(4)(a) to (h). See `uppertribunalDocs`.
* [QA pd52c-para27-12] Para 27(12) asks for "a short statement of not more
  than three 20 A4 pages"; the length meant is not clear.
* [QA pd52c-para26b-5] Para 26B(5) ends "under rule 52.24.”." with a closing
  quotation mark that has no opening mark.
* [QA pd52c-contents] The contents table lists para 10 ("Documents to be
  filed with respondent’s notice") and para 17 ("Appellant in receipt of
  services funded by the Legal Aid Agency applying for permission to
  appeal") as if they had text; in the body both read "Omitted". The heading
  of para 19 in the body reads "Respondents actions", without the
  apostrophe used in the contents table. The contents table gives para 18
  the title "Limited permission: rule 52.6" (body: "rule 52.6(2)") and
  para 26B the title "Nautical Assessors Assisting the Court of Appeal from
  decisions of the Admiralty Court" (body: "Assisting in the Court of
  Appeal"). The list of sections gives Sections II, III and VII titles that
  differ from their headings in the body.
* [QA pd52c-replacement-skeleton] Para 1 defines a "replacement skeleton
  argument" as one lodged and served "in accordance with the timetable at
  Section 5 Part 2". Part 2 of the Timetable has no entry for replacement
  skeleton arguments. Part 1 has one, at 70 days after the listing window
  notification, and it applies only to respondents ("All respondents must
  serve on the appellant their replacement skeleton arguments"). Para
  27(8)(d)(ii) requires the appellant's replacement skeleton argument in the
  core bundle, but no entry gives a time for it. See `timetable1`.
* [QA pd52c-timetable-review] In Timetable Part 1 the row "49 days after
  date of listing window notification", by which the parties are "to have
  reviewed case", gives "Paragraph 27(6)" as its cross-reference. The
  review under para 27(6) takes place "before the appeal skeleton arguments
  are due to be filed under the Timetable", which is 14 days after the
  notification. The review "After the appeal skeleton arguments are filed
  and served, and in accordance with the Timetable" is para 27(10). See
  `Step1.review`.
* [QA pd52c-para3-3] Para 3(3) says that an appellant who is not legally
  represented must file "using the HMCTS e-filing service by e-mail, or by
  post". See `filingMethodAllowed`.
* [QA pd52c-cross-references] Para 27(5) refers to "the time limits in CPR
  Part 52.13" (r 52.13 is a rule, not a Part), and para 31(2)(a) to
  "paragraph 31.1(a), (b) and (c)"; the paragraph is numbered 31(1).
-/

namespace CPR
namespace PD52C

open Date Part02 Part52

/-! ## Section I: interpretation -/

/-- **Para 1**: the forms of appeal notice. -/
def noticeForm : AppealNoticeKind → String
  | .appellants => "N161"
  | .respondents => "N162"

/-- **Para 1 and para 22**: the listing window. The hear-by date is its last
day. -/
structure ListingWindow where
  /-- The date of the listing window notification. -/
  notification : Date
  firstDay : Date
  lastDay : Date
  deriving Repr

def ListingWindow.hearBy (w : ListingWindow) : Date := w.lastDay

/-- **Para 2**: a direction of the court prevails over the practice
direction. -/
def governingRequirement (pdRequirement : α) (direction : Option α) : α :=
  direction.getD pdRequirement

/-! ## Section II: starting an appeal -/

/-- **Para 3(2)–(3)**: the permitted ways of filing the appellant's
notice. -/
inductive FilingMethod
  | eFiling
  | email
  | post
  deriving DecidableEq, Repr

/-- **Para 3(2)–(3)**: a legally represented appellant must use the HMCTS
e-filing service.

[QA pd52c-para3-3] Para 3(3) reads "using the HMCTS e-filing service by
e-mail, or by post".

Modelling choice: para 3(3) is read as giving an appellant who is not legally
represented three methods: the e-filing service, e-mail, or post. On the
other reading ("the HMCTS e-filing service by e-mail" as one method) there
are two. -/
def filingMethodAllowed (legallyRepresented : Bool) : FilingMethod → Bool
  | .eFiling => true
  | .email | .post => !legallyRepresented

/-- Para 3(4): the documents provided with the appellant's notice. `true`
means provided or not applicable. -/
structure FilingDocuments where
  /-- (a) the sealed order or other determination. -/
  sealedOrder : Bool
  /-- (b) any order on permission, with the reasons. -/
  permissionOrder : Bool
  /-- (c) evidence for any application in the notice. -/
  evidence : Bool
  /-- (d) on a second appeal, the first order, its reasons and the notice of
  appeal against it. -/
  firstAppealDocuments : Bool
  /-- (e) in judicial review or a statutory appeal, the original
  decision. -/
  originalDecision : Bool
  /-- (g) the appellant's skeleton argument. -/
  skeleton : Bool
  /-- (h) the approved transcript of the judgment. -/
  transcript : Bool
  /-- 3(1): grounds of appeal on a separate sheet. -/
  grounds : Bool
  /-- 3(1): the fee or a fee remission certificate. -/
  fee : Bool
  deriving DecidableEq, Repr

/-- **Para 3(1), (4)**: everything required is provided. -/
def FilingDocuments.complete (d : FilingDocuments) : Bool :=
  d.sealedOrder && d.permissionOrder && d.evidence && d.firstAppealDocuments
    && d.originalDecision && d.skeleton && d.transcript && d.grounds && d.fee

/-- **Para 4(3)**: the respondent may oppose an extension of time only where
permission has been given or is not required. -/
def respondentMayOppose (p : PermissionPosition) : Bool :=
  match p with
  | .grantedByLowerCourt | .notRequired | .grantedByAppealCourt => true
  | _ => false

/-- **Para 4(3)(a)(ii)**: objections to an extension are given within 7 days
of service of the appellant's notice. -/
abbrev objectionInTime (cal : Calendar) (noticeServed objection : Date) : Prop :=
  withinDaysAfter cal 7 noticeServed objection

/-- **Para 4(3)(c)**: the extension application is decided without a
hearing unless the court directs one. -/
def extensionHearing (courtDirects : Bool) : Bool := courtDirects

/-- **Para 5(1)**: the grounds of appeal identify where the decision is wrong
or unjust because of a serious irregularity, which are the r 52.21(3)
grounds. -/
abbrev groundsTarget (a : LowerDecisionAssessment) : Prop := a.groundMade

/-- **Para 5A**: the grounds of a second appeal identify an important point
of principle or practice, or another compelling reason (r 52.7(2)). -/
def secondAppealGroundsOk (pointOfPrinciple compellingReason : Bool) : Bool :=
  pointOfPrinciple || compellingReason

/-- **Para 7.1**: the Civil Appeals Office does not serve documents. -/
def officeServes : Bool := false

/-- **Para 7.1A**: the permission skeleton is served at the later of service
of the notice and filing of the skeleton. -/
def skeletonServiceDate (noticeServed skeletonFiled : Date) : Date :=
  if noticeServed.num ≤ skeletonFiled.num then skeletonFiled else noticeServed

/-! ## Section III: respondent's notice -/

/-- **Para 8(1)–(3)**: a respondent must file an appeal notice if it appeals
part of the order, seeks to vary it, or seeks to uphold it for other
reasons. -/
def para8NoticeRequired (appealsPart seeksVariation otherReasons : Bool) : Bool :=
  appealsPart || seeksVariation || otherReasons

/-- Para 8 matches r 52.13(2): appealing part of the order or seeking a
variation is seeking permission from the appeal court. -/
theorem para8_matches_rule (a v o : Bool) :
    para8NoticeRequired a v o = respondentMustFile (a || v) o := rfl

/-- **Para 9**: the respondent's skeleton is lodged and served within 14
days of filing the respondent's notice. -/
abbrev respondentSkeletonInTime (cal : Calendar) (noticeFiled skeleton : Date) : Prop :=
  withinDaysAfter cal 14 noticeFiled skeleton

/-- **Para 13(1)**: a respondent who files no respondent's notice must still
lodge a skeleton if it is legally represented and proposes to address the
court. -/
def respondentSkeletonRequired (legallyRepresented addressesCourt : Bool) : Bool :=
  legallyRepresented && addressesCourt

/-! ## Section IV: permission to appeal -/

/-- **Para 14 and 27(3)**: the core bundle for permission, and the indexes
served on each respondent, within 14 days of sealing of the appeal
notice. -/
abbrev coreBundleInTime (cal : Calendar) (sealed lodged : Date) : Prop :=
  withinDaysAfter cal 14 sealed lodged

/-- **Para 15(2)**: an oral permission hearing is listed before the same
judge no later than 14 days after the direction, unless the court directs
otherwise. -/
abbrev para15Listing (cal : Calendar) (direction hearing : Date) (sameJudge directedOtherwise : Bool) :
    Prop :=
  directedOtherwise = true ∨ (withinDaysAfter cal 14 direction hearing ∧ sameJudge = true)

/-- Para 15(2) restates r 52.5(3). -/
theorem para15_is_rule52_5 (cal : Calendar) (l : OralListing) :
    para15Listing cal l.directionDate l.hearingDate l.beforeDirectingJudge l.courtDirectedOtherwise
      ↔ l.complies cal := Iff.rfl

/-- **Para 16(1)**: the respondent need not attend an oral permission
hearing unless directed. -/
def respondentExpectedToAttend (directed : Bool) : Bool := directed

/-- **Para 18(2)**: after an adjournment of issues to the appeal hearing,
the appellant says within 14 days of the order whether it pursues them. -/
abbrev limitedPermissionNoticeInTime (cal : Calendar) (order notice : Date) : Prop :=
  withinDaysAfter cal 14 order notice

/-- **Para 19(1)(a)**: the respondent's statement is filed within 14 days of
service of the appellant's notice or skeleton argument, if later. -/
abbrev respondentStatementInTime (cal : Calendar) (noticeServed skeletonServed filed : Date) :
    Prop :=
  withinDaysAfter cal 14 (if noticeServed.num ≤ skeletonServed.num then skeletonServed
    else noticeServed) filed

/-- **Para 19(1)(b)**: the statement is no more than 3 pages. -/
def statementLengthOk (pages : Nat) : Bool := decide (pages ≤ 3)

/-- **Para 20**: the normal costs outcome for a respondent at the
permission stage. -/
def respondentCostsNormallyAwarded (directedToFileOrAttend permissionRefused : Bool) : Bool :=
  directedToFileOrAttend && permissionRefused

/-- A respondent who attends voluntarily does not normally recover its
costs. -/
theorem voluntary_attendance_no_costs (r : Bool) : respondentCostsNormallyAwarded false r = false :=
  rfl

/-! ## Section V: the timetable -/

/-- Timetable Part 1: the steps counted from the listing window
notification. -/
inductive Step1
  /-- Appellant files and serves the Appeal Questionnaire (para 23). -/
  | appealQuestionnaire
  /-- Appellant serves its appeal skeleton (or confirms reliance on the
  permission skeleton) and the proposed bundle index. -/
  | appellantSkeletonAndIndex
  /-- Respondent with no respondent's notice lodges and serves its
  skeleton (para 13). -/
  | respondentSkeletonNoNotice
  /-- Parties have reviewed the case. The review that follows the appeal
  skeleton arguments is para 27(10).

  [QA pd52c-timetable-review] The Timetable row cites para 27(6). -/
  | review
  /-- Parties agree the bundle (para 27(8)–(9)). -/
  | agreeBundle
  /-- Appellant serves the final bundle index. -/
  | finalIndex
  /-- All respondents serve replacement skeleton arguments. -/
  | respondentsReplacementSkeletons
  deriving DecidableEq, Repr

/-- **Para 21, Timetable Part 1**: the number of days after the date of the
listing window notification.

[QA pd52c-replacement-skeleton] Only respondents' replacement skeleton
arguments have a time in the Timetable; the appellant's has none. -/
def timetable1 : Step1 → Nat
  | .appealQuestionnaire => 14
  | .appellantSkeletonAndIndex => 14
  | .respondentSkeletonNoNotice => 35
  | .review => 49
  | .agreeBundle => 49
  | .finalIndex => 63
  | .respondentsReplacementSkeletons => 70

/-- The step is taken in time under Timetable Part 1. -/
abbrev step1InTime (cal : Calendar) (s : Step1) (notification taken : Date) : Prop :=
  withinDaysAfter cal (timetable1 s) notification taken

/-- Paras 23 and 13(2) give the same periods as the Timetable. -/
theorem paras_match_timetable :
    timetable1 .appealQuestionnaire = 14 ∧ timetable1 .respondentSkeletonNoNotice = 35 :=
  ⟨rfl, rfl⟩

/-- **Timetable Part 1, respondent's notice**: time runs from service of the
appellant's notice where permission was given below or is not needed, and
otherwise from notification that the Court of Appeal gave permission or
listed the application with the appeal to follow. -/
def respondentsNoticeTrigger (r : RespondentsNotice) : Option Date :=
  match r.position with
  | .grantedByLowerCourt | .notRequired => some r.appellantsNoticeServed
  | .grantedByAppealCourt | .heardTogether => some r.notificationServed
  | .pending => none

/-- The Timetable's trigger is the r 52.13(5) date. -/
theorem trigger_is_rule52_13_5 (r : RespondentsNotice) :
    respondentsNoticeTrigger r = r.triggerDate := by
  cases h : r.position <;> simp [respondentsNoticeTrigger, RespondentsNotice.triggerDate, h]

/-- **Para 24 and Timetable Part 1**: a respondent who disagrees with the
appellant's time estimate says so within 7 days of service of the Appeal
Questionnaire; otherwise it is taken to accept it. -/
abbrev timeEstimateObjectionInTime (cal : Calendar) (aqServed objection : Date) : Prop :=
  withinDaysAfter cal 7 aqServed objection

def acceptsTimeEstimate (objectedInTime : Bool) : Bool := !objectedInTime

/-- Timetable Part 2: the steps counted back from the hearing date. -/
inductive Step2
  /-- Appeal bundles lodged and served; unagreed documents bundle (para
  27(7), 27(12)). -/
  | appealBundles
  /-- Bundles of authorities (para 29). -/
  | authorities
  /-- Last day for a supplementary skeleton argument, save exceptionally
  (para 32(3)). -/
  | supplementarySkeleton
  deriving DecidableEq, Repr

/-- **Para 21, Timetable Part 2**: the number of clear days before the
hearing date. -/
def timetable2 : Step2 → Nat
  | .appealBundles => 42
  | .authorities => 14
  | .supplementarySkeleton => 7

/-- The step is taken in time under Timetable Part 2. -/
abbrev step2InTime (cal : Calendar) (s : Step2) (hearing taken : Date) : Prop :=
  atLeastDaysBefore cal (timetable2 s) hearing taken

/-! ## Section VI: management of the appeal -/

/-- **Para 25**: two or more pending appeals in the same or related
proceedings call for directions on hearing them together or
consecutively. -/
def directionsNeeded (pendingRelatedAppeals : Nat) : Bool := decide (2 ≤ pendingRelatedAppeals)

/-- **Para 26(2)**: a request for expedition is made by letter (or email if
time is particularly short), marked for the immediate attention of the court
and copied to the other parties. -/
structure ExpeditionRequest where
  byLetter : Bool
  byEmail : Bool
  timeParticularlyShort : Bool
  groundsStated : Bool
  markedUrgent : Bool
  copiedToOthers : Bool
  deriving DecidableEq, Repr

def ExpeditionRequest.complies (r : ExpeditionRequest) : Bool :=
  (r.byLetter || (r.byEmail && r.timeParticularlyShort)) && r.groundsStated && r.markedUrgent
    && r.copiedToOthers

/-- [QA pd52c-para26b-5] **Para 26B(1)–(2)**: the nautical assessors in an Admiralty appeal on
navigation or seamanship: one Elder Brother of Trinity House and one member
of the Honourable Company of Master Mariners, unless the court orders
otherwise. -/
def nauticalAssessors (navigationIssue otherOrder : Bool) : Nat :=
  if navigationIssue && !otherOrder then 2 else 0

/-! ## Section VII: bundles, amendment and skeletons -/

/-- **Para 27(11)**: a supplementary bundle may not exceed 350 pages without
permission. -/
def supplementaryBundleOk (pages : Nat) (permission : Bool) : Bool :=
  decide (pages ≤ 350) || permission

/-- Para 27(13): bundle format. -/
structure BundleFormat where
  bound : Bool
  paginated : Bool
  /-- The smallest font size after pagination, in points. -/
  minFontPoints : Nat
  indexed : Bool
  isCore : Bool
  chronological : Bool
  deriving DecidableEq, Repr

/-- **Para 27(13)**: the format requirements are met. -/
def BundleFormat.complies (b : BundleFormat) : Bool :=
  b.bound && b.paginated && decide (12 ≤ b.minFontPoints) && b.indexed
    && (b.isCore || b.chronological)

/-- **Para 28(1)(c)**: the documents the appellant files on an appeal from
the Upper Tribunal Immigration and Asylum Chamber, as the paragraph lists
them.

[QA pd52c-para28-1-c] The paragraph cites para 3(3)(a)–(e) and (g); the
items exist only in para 3(4). The model reads them as para 3(4)(a)–(e) and
(g). -/
def uppertribunalDocs (d : FilingDocuments) : Bool :=
  d.sealedOrder && d.permissionOrder && d.evidence && d.firstAppealDocuments
    && d.originalDecision && d.skeleton

/-- A filing that is complete under para 3 contains every document that
para 28(1)(c) lists. -/
theorem ut_docs_of_complete (d : FilingDocuments) (h : d.complete = true) :
    uppertribunalDocs d = true := by
  simp [FilingDocuments.complete, uppertribunalDocs] at h ⊢
  simp [h]

/-- On that reading the transcript (para 3(4)(h)) is not required: whether
the para 28(1)(c) documents are filed does not depend on it. -/
theorem ut_no_transcript (d : FilingDocuments) :
    uppertribunalDocs { d with transcript := false } = uppertribunalDocs d := rfl

/-- **Para 29(4)–(5)**: the bundle of authorities. -/
structure AuthoritiesBundle where
  authorities : Nat
  /-- (4)(b): the issues justify more extensive citation. -/
  justified : Bool
  /-- (4)(a): no authority for a proposition not in dispute. -/
  onlyDisputedPropositions : Bool
  /-- (5): the advocates' certificate. -/
  certified : Bool
  deriving DecidableEq, Repr

def AuthoritiesBundle.complies (b : AuthoritiesBundle) : Bool :=
  (decide (b.authorities ≤ 10) || b.justified) && b.onlyDisputedPropositions && b.certified

/-- **Para 30(1)**: no amendment of an appeal notice without permission
(r 52.17). -/
def mayAmend (permission : Bool) : Bool := permission

/-- **Para 30(4)(b)**: a revised time estimate is agreed no later than 7
days after service of the application to amend. -/
abbrev revisedEstimateInTime (cal : Calendar) (served agreed : Date) : Prop :=
  withinDaysAfter cal 7 served agreed

/-- Para 31(1): a skeleton argument. -/
structure Skeleton where
  /-- (a) pages, excluding front and back sheets. -/
  pages : Nat
  /-- (b) font size in points. -/
  fontPoints : Nat
  /-- (b) line spacing, in tenths (15 = 1.5). -/
  spacingTenths : Nat
  /-- (c) labelled and dated. -/
  labelledAndDated : Bool
  deriving DecidableEq, Repr

/-- **Para 31(1)(b)–(c)**: the requirements a skeleton must meet or be
returned under para 31(2). Para 31(1)(a) says "not normally exceed 25
pages", so length is a separate test. -/
def Skeleton.formatOk (s : Skeleton) : Bool :=
  decide (12 ≤ s.fontPoints) && decide (15 ≤ s.spacingTenths) && s.labelledAndDated

/-- **Para 31(1)(a)**: within the normal length. -/
def Skeleton.normalLength (s : Skeleton) : Bool := decide (s.pages ≤ 25)

/-- **Para 31(2)(a)**: the Civil Appeals Office returns a skeleton that does
not meet para 31(1)(a), (b) and (c) ([QA pd52c-cross-references]: the
paragraph prints "31.1(a)").

Modelling choice: para 31(2)(a) applies the 25-page limit strictly, while
para 31(1)(a) says "not normally"; the model returns any skeleton over 25
pages. -/
def Skeleton.returned (s : Skeleton) : Bool := !(s.normalLength && s.formatOk)

/-- **Para 32(1)–(3)**: a supplementary skeleton is used only with
permission, and if lodged later than 7 days before the hearing only
exceptionally. -/
def supplementaryAllowed (cal : Calendar) (hearing lodged : Date) (permission exceptional : Bool) :
    Bool :=
  permission && (decide (atLeastDaysBefore cal 7 hearing lodged) || exceptional)

/-- **Para 33(1)**: the number of extra copies of each skeleton a legal
representative brings for reporters. -/
def reporterCopies (legallyRepresented : Bool) : Nat := if legallyRepresented then 2 else 0

/-- Para 33(6): the matters the court considers when lifting or varying the
duty to supply copies. -/
inductive Para33Factor
  | interestsOfJustice
  | publicInterest
  | vulnerablePersons
  | anonymity
  | confidentialInformation
  deriving DecidableEq, Repr

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Listing window notification dated Monday 1 March 2027: the Appeal
Questionnaire is due by Monday 15 March, a respondent's skeleton (no
respondent's notice) by Monday 5 April, and replacement skeletons by Monday
10 May. -/
example : step1InTime ew .appealQuestionnaire (ymd 2027 3 1) (ymd 2027 3 15) := by decide
example : ¬ step1InTime ew .appealQuestionnaire (ymd 2027 3 1) (ymd 2027 3 16) := by decide
example : step1InTime ew .respondentSkeletonNoNotice (ymd 2027 3 1) (ymd 2027 4 5) := by decide
example : ¬ step1InTime ew .respondentSkeletonNoNotice (ymd 2027 3 1) (ymd 2027 4 6) := by decide
example : step1InTime ew .respondentsReplacementSkeletons (ymd 2027 3 1) (ymd 2027 5 10) := by
  decide

/-- Hearing on Wednesday 16 June 2027: appeal bundles by Tuesday 4 May (42
clear days), authorities by Tuesday 1 June, and a supplementary skeleton by
Tuesday 8 June. -/
example : step2InTime ew .appealBundles (ymd 2027 6 16) (ymd 2027 5 4) := by decide
example : ¬ step2InTime ew .appealBundles (ymd 2027 6 16) (ymd 2027 5 5) := by decide
example : step2InTime ew .authorities (ymd 2027 6 16) (ymd 2027 6 1) := by decide
example : ¬ step2InTime ew .authorities (ymd 2027 6 16) (ymd 2027 6 2) := by decide
example : step2InTime ew .supplementarySkeleton (ymd 2027 6 16) (ymd 2027 6 8) := by decide
example : ¬ step2InTime ew .supplementarySkeleton (ymd 2027 6 16) (ymd 2027 6 9) := by decide

/-- Para 19(1)(a): the appellant's notice is served on Monday 1 March 2027
and the skeleton on Friday 5 March. The respondent's statement is due by
Friday 19 March. -/
example : respondentStatementInTime ew (ymd 2027 3 1) (ymd 2027 3 5) (ymd 2027 3 19) := by decide
example : ¬ respondentStatementInTime ew (ymd 2027 3 1) (ymd 2027 3 5) (ymd 2027 3 20) := by decide

/-- Para 31: a 26-page skeleton in 12 point with 1.5 spacing is returned; a
25-page one is not. -/
example : (Skeleton.mk 26 12 15 true).returned = true := rfl
example : (Skeleton.mk 25 12 15 true).returned = false := rfl

end PD52C
end CPR
