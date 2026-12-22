import CPR.Part02.Time

/-!
# CPR Part 33: miscellaneous rules about evidence

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/33>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part33>
(page "Updated: Monday, 30 January 2017").

| Rule | Subject | Status |
|---|---|---|
| r 33.1 | Introductory (meaning of hearsay) | formalised |
| r 33.2 | Notice of intention to rely on hearsay evidence | formalised (three routes; contents; time; copies on request) |
| r 33.3 | When notice of hearsay is not required | formalised |
| r 33.4 | Power to call witness for cross-examination on hearsay evidence | formalised (when the power exists; 14-day limit) |
| r 33.5 | Credibility | formalised (when notice is required; 14-day limit) |
| r 33.6 | Use of plans, photographs and models as evidence | formalised (scope; receivability; the four timing rules; (8) as a duty) |
| r 33.7 | Evidence of finding on question of foreign law | formalised (time and contents of notice) |
| r 33.8 | Evidence of consent of trustee to act | formalised |
| r 33.9 | Human Rights (Article 5 judicial-act claims) | formalised (scope; the court is not bound by the earlier finding) |

Counts: formalised 9, partial 0, structural 0, omitted 0. Part 33 ends at
r 33.9.

Section 2 of the Civil Evidence Act 1995 is not itself formalised. By
s 2(4) of that Act, failure to comply with the notice requirement does not
make hearsay inadmissible but may be reflected in costs and weight; the model
accordingly says only whether the r 33.2 requirements were complied with,
never that evidence is inadmissible for want of a notice.

The "latest date for serving witness statements" (used in rr 33.2(4),
33.6(4) and 33.7(3)) is fixed by the court's directions for witness
statements under r 32.4; it is an `Option Date` input (`wsDeadline`), `none`
when there are to be no witness statements.

## Source check

The legislation.gov.uk text,
<https://www.legislation.gov.uk/uksi/1998/3132/part/33>, is up to date with all
changes in force on or before 14 December 2026 (the "outstanding changes"
box lists only r 77.1A(c) and r 77.2A, S.I. 2026/97, outside Part 33).
rr 33.1–33.9, including r 33.3(aa) and r 33.9, are on both sites.
Differences on justice.gov.uk:

* [QA r33-2-1-justice] r 33.2(1) ends "that party complies with section
  2(1)(a) of the Civil Evidence Act 1995 by serving a witness statement on
  the other parties in accordance with the court's order". justice.gov.uk
  omits "by" ("... Civil Evidence Act 1995 serving a witness statement
  ..."). r 33.2(3) has "by serving a notice" on both sites. The model
  follows legislation.gov.uk (`complies`).
* [QA b3-part33] justice.gov.uk prints its footnote numbers against the
  years of the Acts ("19951", "19723").

## Points in the official text

* [QA part33-contents] The contents table ends at r 33.8 ("Evidence of
  consent of trustee to act") and has never listed r 33.9, "Human Rights",
  which S.I. 2000/2092 r 15 inserted (2 October 2000) without amending the
  table; legislation.gov.uk reproduces the text accurately. justice.gov.uk
  lists r 33.9.
-/

namespace CPR
namespace Part33

open Date Part02

/-- Done on or before day `t` (`none`: not done at all). -/
def doneBy (o : Option Date) (t : Date) : Bool := o.any (·.num ≤ t.num)

/-! ## r 33.1: hearsay -/

/-- A statement tendered in evidence. -/
structure Statement where
  /-- It was made by a person while giving oral evidence in proceedings. -/
  madeWhileGivingOralEvidence : Bool
  /-- It is tendered as evidence of the matters stated. -/
  tenderedForTruth : Bool
  /-- Degree of hearsay: 1 for first-hand, 2 for hearsay of hearsay, ... -/
  degree : Nat
  deriving DecidableEq, Repr

/-- r 33.1(a): hearsay is "a statement, made otherwise than by a person
while giving oral evidence in proceedings, which is tendered as evidence of
the matters stated". -/
abbrev Statement.isHearsay (s : Statement) : Prop :=
  s.madeWhileGivingOralEvidence = false ∧ s.tenderedForTruth = true

/-- r 33.1(b): hearsay of any degree is hearsay. -/
theorem degree_irrelevant (s : Statement) (k : Nat) :
    { s with degree := k }.isHearsay ↔ s.isHearsay := Iff.rfl

/-- A statement tendered only to show it was made (not for its truth) is not
hearsay. -/
theorem not_for_truth (s : Statement) (h : s.tenderedForTruth = false) : ¬ s.isHearsay := by
  rintro ⟨-, h'⟩; simp_all

/-! ## r 33.3: when the s 2(1) CEA 1995 duty does not apply -/

/-- The facts relevant to r 33.3. -/
structure NoticeExemptions where
  /-- The evidence is for the trial (r 33.3(a) exempts other hearings). -/
  atTrial : Bool
  /-- r 33.3(aa): an affidavit or witness statement for use at trial which
  contains no hearsay. -/
  documentWithoutHearsay : Bool
  /-- r 33.3(b): in a probate action, a statement alleged to have been made by
  the person whose estate is the subject of the proceedings. -/
  probateDeceasedStatement : Bool
  /-- r 33.3(c): a practice direction excludes the requirement. -/
  excludedByPD : Bool
  deriving DecidableEq, Repr

/-- r 33.3: the duty to give notice under s 2(1) CEA 1995 applies. -/
abbrev noticeDutyApplies (e : NoticeExemptions) : Prop :=
  e.atTrial = true ∧ e.documentWithoutHearsay = false ∧
    e.probateDeceasedStatement = false ∧ e.excludedByPD = false

/-- r 33.3(a): no hearsay notice is ever needed for an interim hearing. -/
theorem no_notice_for_interim (e : NoticeExemptions) (h : e.atTrial = false) :
    ¬ noticeDutyApplies e := by
  rintro ⟨h', -⟩; simp_all

/-! ## r 33.2: how the s 2(1)(a) duty is complied with -/

/-- r 33.2: the three situations. -/
inductive Route where
  /-- r 33.2(1)(a): the hearsay is to be given by a witness giving oral
  evidence. -/
  | oralWitness
  /-- r 33.2(1)(b): the hearsay is in the witness statement of a person who
  is not being called. -/
  | uncalledWitnessStatement
  /-- r 33.2(3): all other cases. -/
  | other
  deriving DecidableEq, Repr

/-- What the party relying on hearsay has done. -/
structure HearsayCompliance where
  /-- r 33.2(1): the witness statement was served in accordance with the
  court's order. -/
  wsServedPerOrder : Bool
  /-- r 33.2(2)(a): the other parties were told, on service, that the witness
  is not being called. -/
  informedNotCalled : Bool
  /-- r 33.2(2)(b) / (3)(c): the reason the witness will not be called was
  given. -/
  reasonGiven : Bool
  /-- r 33.2(3)(a): the notice identifies the hearsay evidence. -/
  noticeIdentifies : Bool
  /-- r 33.2(3)(b): the notice states the party proposes to rely on it at
  trial. -/
  noticeStatesReliance : Bool
  /-- When the r 33.2(3) notice was served, if at all. -/
  noticeServedOn : Option Date
  /-- r 33.2(4)(b): the hearsay is in a document and some party asked for a
  copy. -/
  copyRequested : Bool
  /-- r 33.2(4)(b): a copy was supplied. -/
  copySupplied : Bool
  deriving Repr

/-- r 33.2: the duty under s 2(1)(a) CEA 1995 is complied with.
`wsDeadline` is the latest date for serving witness statements.

[QA r33-2-1-justice] justice.gov.uk prints r 33.2(1) without the word "by"
before "serving a witness statement". The model follows legislation.gov.uk.

Modelling choice: r 33.2(4)(a) speaks of "the notice", so it is read as
applying only to the r 33.2(3) notice; under r 33.2(1) the timing is that of
the court's order for witness statements. r 33.2(4)(b) (a copy of a
document on request) is applied in the same cases. Where there are no witness
statements (`wsDeadline = none`), r 33.2(4)(a) cannot be met by date and the
model treats the time requirement as not satisfied: the court must fix one. -/
abbrev complies (r : Route) (c : HearsayCompliance) (wsDeadline : Option Date) : Prop :=
  match r with
  | .oralWitness => c.wsServedPerOrder = true
  | .uncalledWitnessStatement =>
      c.wsServedPerOrder = true ∧ c.informedNotCalled = true ∧ c.reasonGiven = true
  | .other =>
      c.noticeIdentifies = true ∧ c.noticeStatesReliance = true ∧ c.reasonGiven = true ∧
      wsDeadline.any (doneBy c.noticeServedOn) = true ∧
      (c.copyRequested = false ∨ c.copySupplied = true)

/-- r 33.2(2): serving the statement of an uncalled witness is not enough;
the reason must be given. -/
theorem uncalled_needs_reason (c : HearsayCompliance) (w : Option Date)
    (h : c.reasonGiven = false) : ¬ complies .uncalledWitnessStatement c w := by
  rintro ⟨-, -, h'⟩; simp_all

/-- r 33.2(4)(a): a hearsay notice served after the witness statement date
does not comply. -/
theorem late_hearsay_notice (c : HearsayCompliance) (w d : Date)
    (hs : c.noticeServedOn = some d) (hl : w.num < d.num) : ¬ complies .other c (some w) := by
  rintro ⟨-, -, -, h, -⟩
  simp [hs, doneBy] at h; omega

/-! ## r 33.4: calling the maker for cross-examination -/

/-- The facts on an application under r 33.4. -/
structure CrossExamApplication where
  /-- r 33.4(1)(a): the other party proposes to rely on hearsay. -/
  hearsayRelied : Bool
  /-- r 33.4(1)(b): it does not propose to call the maker. -/
  makerNotCalled : Bool
  /-- The day the hearsay notice was served on the applicant. -/
  noticeServedOn : Date
  /-- The day the application was made. -/
  madeOn : Date
  deriving Repr

/-- r 33.4: the court has power to permit the applicant to call the maker
for cross-examination.

Modelling choice: "not more than 14 days after the day on which a notice ...
was served" is read as `withinDaysAfter 14` from the day of service: the day
of service is excluded and the 14 following days count (r 2.8(3)). Where
hearsay is relied on by serving a witness statement (r 33.2(1)), that
service is the "notice". -/
abbrev CrossExamApplication.courtMayPermit (cal : Calendar) (a : CrossExamApplication) : Prop :=
  a.hearsayRelied = true ∧ a.makerNotCalled = true ∧
    withinDaysAfter cal 14 a.noticeServedOn a.madeOn

/-- r 33.4(2) in arithmetic form. -/
theorem crossExam_iff (cal : Calendar) (a : CrossExamApplication) :
    a.courtMayPermit cal ↔ a.hearsayRelied = true ∧ a.makerNotCalled = true ∧
      a.noticeServedOn.num ≤ a.madeOn.num ∧ a.madeOn.num ≤ a.noticeServedOn.num + 14 := by
  rw [CrossExamApplication.courtMayPermit, withinDaysAfter_long cal (by decide)]

/-- An application made more than 14 days after the notice can never
succeed. -/
theorem late_application_fails (cal : Calendar) (a : CrossExamApplication)
    (h : a.noticeServedOn.num + 14 < a.madeOn.num) : ¬ a.courtMayPermit cal := by
  rw [crossExam_iff]; omega

/-- If the maker is to be called anyway, there is nothing to apply for. -/
theorem maker_called_no_power (cal : Calendar) (a : CrossExamApplication)
    (h : a.makerNotCalled = false) : ¬ a.courtMayPermit cal := by
  rintro ⟨-, h', -⟩; simp_all

/-! ## r 33.5: attacking credibility -/

/-- r 33.5(1): notice of intention to attack the maker's credibility is
required. -/
abbrev credibilityNoticeRequired (hearsayRelied makerNotCalled wishesToAttack : Bool) : Prop :=
  hearsayRelied = true ∧ makerNotCalled = true ∧ wishesToAttack = true

/-- r 33.5(2): the credibility notice given on `d` is in time. -/
abbrev credibilityNoticeInTime (cal : Calendar) (hearsayNoticeServed d : Date) : Prop :=
  withinDaysAfter cal 14 hearsayNoticeServed d

/-- The r 33.4 and r 33.5 time limits are the same. -/
theorem credibility_same_as_crossExam (cal : Calendar) (s d : Date) :
    credibilityNoticeInTime cal s d ↔
      CrossExamApplication.courtMayPermit cal ⟨true, true, s, d⟩ := by
  simp [credibilityNoticeInTime, CrossExamApplication.courtMayPermit]

/-- Where the maker is called, r 33.5 requires no notice. -/
theorem no_credibility_notice_if_called (h w : Bool) :
    ¬ credibilityNoticeRequired h false w := by
  rintro ⟨-, h', -⟩; cases h'

/-! ## r 33.6: plans, photographs and models -/

/-- r 33.6(4)–(7): why the evidence is being produced. -/
inductive Purpose where
  /-- As evidence of a fact (r 33.6(4)–(5)). -/
  | fact
  /-- As part of expert evidence (r 33.6(6)). -/
  | expert
  /-- For any other reason (r 33.6(7)). -/
  | other
  deriving DecidableEq, Repr

/-- An item such as a plan, photograph or model. -/
structure PlanEvidence where
  /-- r 33.6(1)(a): contained in a witness statement, affidavit or expert's
  report. -/
  inStatementAffidavitOrReport : Bool
  /-- r 33.6(1)(b): to be given orally at trial. -/
  oralAtTrial : Bool
  /-- r 33.6(1)(c): evidence requiring notice under r 33.2. -/
  hearsayNoticeEvidence : Bool
  purpose : Purpose
  /-- r 33.6(5)(b): put in solely to disprove an allegation in a witness
  statement. -/
  solelyToDisprove : Bool
  deriving DecidableEq, Repr

/-- r 33.6(1)–(2): the rule applies (business records within s 9 CEA 1995
are included, r 33.6(2), so they need no separate flag). -/
abbrev PlanEvidence.inScope (p : PlanEvidence) : Prop :=
  p.inStatementAffidavitOrReport = false ∧ p.oralAtTrial = false ∧
    p.hearsayNoticeEvidence = false

/-- The time for notice under r 33.6. -/
inductive NoticeTime where
  /-- By a fixed date (r 33.6(4): the latest date for witness statements). -/
  | byDate (d : Date)
  /-- At least 21 days before the hearing (r 33.6(5), (7)). -/
  | atLeast21Before (hearing : Date)
  /-- When the expert's report is served (r 33.6(6)). -/
  | withExpertReport (served : Date)
  deriving DecidableEq, Repr

/-- The dates relevant to r 33.6. -/
structure PlanDates where
  /-- The latest date for serving witness statements; `none` if there are to
  be none. -/
  wsDeadline : Option Date
  /-- The hearing at which the evidence is to be put in. -/
  hearing : Date
  /-- When the expert's report is served (needed only under r 33.6(6)). -/
  expertReportServed : Date
  deriving Repr

/-- r 33.6(4)–(7): which time limit applies.

Modelling choice: r 33.6(5) is read as displacing r 33.6(4) whenever its
conditions hold, although (4) excepts only (6): with no witness statements
(5)(a) there is no date for (4) to use, and (5)(b) is specific to rebuttal
evidence. -/
def noticeTime (p : PlanEvidence) (ds : PlanDates) : NoticeTime :=
  match p.purpose with
  | .expert => .withExpertReport ds.expertReportServed
  | .other => .atLeast21Before ds.hearing
  | .fact =>
    match ds.wsDeadline with
    | some w => if p.solelyToDisprove then .atLeast21Before ds.hearing else .byDate w
    | none => .atLeast21Before ds.hearing

/-- Notice given on `d` meets the time limit.

Modelling choice: "when the expert's report is served" (r 33.6(6)) is read
as no later than the day the report is served. -/
abbrev NoticeTime.met (cal : Calendar) : NoticeTime → Date → Prop
  | .byDate w, d => d.num ≤ w.num
  | .atLeast21Before h, d => atLeastDaysBefore cal 21 h d
  | .withExpertReport s, d => d.num ≤ s.num

instance (cal : Calendar) (t : NoticeTime) (d : Date) : Decidable (t.met cal d) := by
  cases t <;> unfold NoticeTime.met <;> infer_instance

/-- r 33.6(3): the evidence is receivable at trial. `noticeOn` is when notice
was given (if at all). -/
abbrev receivable (cal : Calendar) (p : PlanEvidence) (ds : PlanDates)
    (noticeOn : Option Date) (courtOrdersOtherwise : Bool) : Prop :=
  ¬ p.inScope ∨ courtOrdersOtherwise = true ∨
    ∃ d, noticeOn = some d ∧ (noticeTime p ds).met cal d

/-- r 33.6(3): an in-scope plan of which no notice was given is not
receivable unless the court orders otherwise. -/
theorem no_notice_not_receivable (cal : Calendar) (p : PlanEvidence) (ds : PlanDates)
    (h : p.inScope) : ¬ receivable cal p ds none false := by
  rintro (h' | h' | ⟨d, hd, -⟩)
  · exact h' h
  · cases h'
  · cases hd

/-- r 33.6(4): with witness statements, a photograph relied on as evidence of
fact (not rebuttal) is in time if notice is given by the witness statement
date. -/
theorem fact_by_ws_date (cal : Calendar) (p : PlanEvidence) (ds : PlanDates) (w d : Date)
    (hp : p.purpose = .fact) (hr : p.solelyToDisprove = false) (hw : ds.wsDeadline = some w)
    (hd : d.num ≤ w.num) : (noticeTime p ds).met cal d := by
  simp [noticeTime, hp, hw, hr, NoticeTime.met, hd]

/-- r 33.6(5) and (7) in arithmetic form: the last day is 22 days before the
hearing. -/
theorem atLeast21_iff (cal : Calendar) (h d : Date) :
    (NoticeTime.atLeast21Before h).met cal d ↔ d.num + 22 ≤ h.num := by
  rw [NoticeTime.met, atLeastDaysBefore_long cal (by decide)]

/-- Evidence produced for a non-evidential purpose (r 33.6(7)) is always subject
to the 21-day rule, whether or not there are witness statements. -/
theorem other_purpose_21 (p : PlanEvidence) (ds : PlanDates) (hp : p.purpose = .other) :
    noticeTime p ds = .atLeast21Before ds.hearing := by
  simp [noticeTime, hp]

/-- r 33.6(8): having given notice, the party must offer inspection and the
chance to agree admission without further proof. -/
structure InspectionOffer where
  inspectionOffered : Bool
  agreementInvited : Bool
  deriving DecidableEq, Repr

def InspectionOffer.complies (o : InspectionOffer) : Bool :=
  o.inspectionOffered && o.agreementInvited

/-! ## r 33.7: findings on foreign law -/

/-- A notice under r 33.7 of intention to rely on a finding on foreign law
under s 4(2) Civil Evidence Act 1972. -/
structure ForeignLawNotice where
  /-- r 33.7(4)(a): specifies the question on which the finding was made. -/
  specifiesQuestion : Bool
  /-- r 33.7(4)(b): encloses a copy of a document reporting or recording it. -/
  enclosesReport : Bool
  /-- The day the notice was given. -/
  givenOn : Date
  deriving Repr

/-- r 33.7(3): the notice is in time. -/
abbrev ForeignLawNotice.inTime (cal : Calendar) (n : ForeignLawNotice)
    (wsDeadline : Option Date) (hearing : Date) : Prop :=
  match wsDeadline with
  | some w => n.givenOn.num ≤ w.num
  | none => atLeastDaysBefore cal 21 hearing n.givenOn

/-- r 33.7(2)–(4): the procedure has been followed. -/
abbrev ForeignLawNotice.complies (cal : Calendar) (n : ForeignLawNotice)
    (wsDeadline : Option Date) (hearing : Date) : Prop :=
  n.specifiesQuestion = true ∧ n.enclosesReport = true ∧ n.inTime cal wsDeadline hearing

/-- Without witness statements, the r 33.7 and r 33.6(5)(a) time limits
coincide. -/
theorem foreignLaw_like_plans (cal : Calendar) (n : ForeignLawNotice) (h : Date)
    (p : PlanEvidence) (e : Date) (hp : p.purpose = .fact) :
    n.inTime cal none h ↔ (noticeTime p ⟨none, h, e⟩).met cal n.givenOn := by
  simp [ForeignLawNotice.inTime, noticeTime, hp, NoticeTime.met]

/-! ## r 33.8: consent of trustee -/

/-- r 33.8: a document purporting to contain a person's written consent to
act as trustee, bearing their signature verified by another person, is
evidence of the consent. -/
def trusteeConsentEvidence (purportsWrittenConsent signed verifiedByAnother : Bool) : Bool :=
  purportsWrittenConsent && signed && verifiedByAnother

/-! ## r 33.9: Human Rights Act claims about judicial acts -/

/-- The claim, for r 33.9(1). -/
structure HRAClaim where
  /-- (a) a remedy under s 7 HRA 1998 for a judicial act said to have
  infringed the claimant's Article 5 rights. -/
  s7JudicialActArticle5 : Bool
  /-- (b) based on a finding by a court or tribunal that the claimant's
  Convention rights were infringed. -/
  basedOnFinding : Bool
  deriving DecidableEq, Repr

abbrev HRAClaim.ruleApplies (c : HRAClaim) : Prop :=
  c.s7JudicialActArticle5 = true ∧ c.basedOnFinding = true

/-- r 33.9(2): the court's options. -/
inductive HRAApproach where
  /-- (a) proceed on the basis of the other court's finding. -/
  | adoptFinding
  /-- (b) reach its own conclusion in light of the finding and the evidence
  heard by the other court. -/
  | ownConclusion
  deriving DecidableEq, Repr

/-- r 33.9(2): when the rule applies, either approach is open. -/
abbrev mayTake (c : HRAClaim) (_a : HRAApproach) : Prop := c.ruleApplies

/-- r 33.9(2)(a) "is not required to do so": the court is never bound to the
earlier finding when it may adopt it. -/
theorem not_bound (c : HRAClaim) (h : mayTake c .adoptFinding) : mayTake c .ownConclusion := h

/-! ## Examples -/

section Examples

local notation "ew" => Calendar.englandWales
local notation "ymd" => Date.ofYMD

/-- r 33.4(2): hearsay notice served Monday 5 January 2026; the last day to
apply to cross-examine the maker is Monday 19 January 2026. -/
example : lastDayWithin ew 14 (ymd 2026 1 5) = some (ymd 2026 1 19) := by decide
example : CrossExamApplication.courtMayPermit ew ⟨true, true, ymd 2026 1 5, ymd 2026 1 19⟩ := by
  decide
example : ¬ CrossExamApplication.courtMayPermit ew ⟨true, true, ymd 2026 1 5, ymd 2026 1 20⟩ := by
  decide

/-- Over Christmas the count does not stop: notice served on Monday
22 December 2025, a credibility notice on 5 January 2026 is in time, and on
6 January it is late. -/
example : credibilityNoticeInTime ew (ymd 2025 12 22) (ymd 2026 1 5) := by decide
example : ¬ credibilityNoticeInTime ew (ymd 2025 12 22) (ymd 2026 1 6) := by decide

/-- r 33.6: a photograph of the accident scene for a hearing on Monday
2 March 2026. -/
def photo : PlanEvidence := ⟨false, false, false, .fact, false⟩
def datesWithWS : PlanDates := ⟨some (ymd 2026 1 30), ymd 2026 3 2, ymd 2026 2 13⟩

/-- With witness statements due 30 January 2026, notice is due by then
(r 33.6(4)): 2 February is too late, even though more than 21 days before
the hearing. -/
example : ¬ receivable ew photo datesWithWS (some (ymd 2026 2 2)) false := by
  rintro (h | h | ⟨d, hd, hm⟩)
  · exact h ⟨rfl, rfl, rfl⟩
  · cases h
  · cases hd; revert hm; decide

/-- But a rebuttal photograph (r 33.6(5)(b)) may be noticed up to
8 February 2026. -/
example : (noticeTime { photo with solelyToDisprove := true } datesWithWS).met ew
    (ymd 2026 2 8) := by decide
example : ¬ (noticeTime { photo with solelyToDisprove := true } datesWithWS).met ew
    (ymd 2026 2 9) := by decide

/-- r 33.7: no witness statements, hearing 2 March 2026: notice of a foreign
law finding by 8 February 2026. -/
example : ForeignLawNotice.complies ew ⟨true, true, ymd 2026 2 8⟩ none (ymd 2026 3 2) := by decide
example : ¬ ForeignLawNotice.complies ew ⟨true, false, ymd 2026 2 1⟩ none (ymd 2026 3 2) := by
  decide

example : noticeDutyApplies ⟨true, false, false, false⟩ := by decide
example : ¬ noticeDutyApplies ⟨true, false, true, false⟩ := by decide

end Examples

end Part33
end CPR
