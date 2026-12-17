import CPR.Part23.Main

/-!
# CPR Part 54, Section I continued: rr 54.8–54.20

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/54>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part54>
(page "Updated: Saturday, 6 April 2024"). The rule-status table for the
whole Part is in `CPR/Part54/Main.lean`. This file type-checks on its own
(it does not import `CPR.Part54.Main`); it shares the namespace `CPR.Part54`
with distinct names.

Contents: acknowledgment of service (r 54.8) and reply (r 54.8A), failure
to acknowledge (r 54.9), permission directions and service (rr 54.10–54.11),
permission hearings (r 54.11A), paper decisions and renewal (r 54.12), no
set-aside (r 54.13), detailed grounds (r 54.14), additional grounds
(r 54.15), evidence (r 54.16), third parties (r 54.17), decision without a
hearing (r 54.18), quashing orders (r 54.19), transfer (r 54.20).
-/

namespace CPR
namespace Part54

open Date Calendar Part02

/-- An optional act done "within `n` days after `start`" (r 2.8): false if
the act was never done. -/
def actWithin (cal : Calendar) (n : Nat) (start : Date) : Option Date → Prop
  | none => False
  | some d => withinDaysAfter cal n start d

instance (cal : Calendar) (n : Nat) (start : Date) (o : Option Date) :
    Decidable (actWithin cal n start o) := by
  cases o <;> unfold actWithin <;> infer_instance

/-- `o` happened on or before `d`. -/
def doneBy (o : Option Date) (d : Date) : Bool := o.any (·.num ≤ d.num)

/-! ## r 54.8: acknowledgment of service -/

/-- r 54.8(3): the time limits of r 54.8 "may not be extended by agreement
between the parties" — a rule providing otherwise for r 2.11. -/
def limit54_8 : TimeLimit :=
  { source := .rule "54.8", rulesProvideOtherwise := true, courtOrderedOtherwise := false }

theorem limit54_8_not_variable : limit54_8.variableByAgreement = false := rfl

/-- r 54.8(1): a person served with the claim form must file an
acknowledgment only if they wish to take part in the judicial review. -/
abbrev mustFileAcknowledgment (wishesToTakePart : Bool) : Prop := wishesToTakePart = true

/-- An acknowledgment of service in a judicial review claim. -/
structure Acknowledgment where
  /-- Date of service of the claim form on the person acknowledging. -/
  claimFormServed : Date
  filedOn : Date
  /-- A day to which the parties have agreed to extend time for filing
  (ineffective: r 54.8(3)). -/
  agreedFilingDay : Option Date
  /-- (2)(b)(i) service on the claimant. -/
  servedOnClaimant : Option Date
  /-- (2)(b)(ii) service on each other person named in the claim form (as
  affected by any r 54.7(b) direction). -/
  servedOnOthers : List (Option Date)
  /-- (2)(b) served "as soon as practicable" (a judgment, so a fact). -/
  servedAsSoonAsPracticable : Bool
  /-- (4)(a)(i) the person intends to contest the claim ... -/
  intendsToContest : Bool
  /-- ... and sets out a summary of the grounds. -/
  contestSummary : Bool
  /-- (4)(a)(ii) the person intends to contest permission on the basis that
  it is highly likely that the outcome would not have been substantially
  different (s 31(3C) Senior Courts Act 1981) ... -/
  contestsOnNoDifference : Bool
  /-- ... and sets out a summary of the grounds. -/
  noDifferenceSummary : Bool
  /-- (4)(a)(iii) name and address of any person considered an interested
  party. -/
  interestedPartiesStated : Bool

namespace Acknowledgment

/-- r 54.8(2)(a) with r 2.11: filed not more than 21 days after service of
the claim form, or by an agreed later day **if** the limit were variable by
agreement (it is not: r 54.8(3)). -/
abbrev filedInTime (cal : Calendar) (a : Acknowledgment) : Prop :=
  withinDaysAfter cal 21 a.claimFormServed a.filedOn ∨
    (limit54_8.variableByAgreement = true ∧ doneBy (some a.filedOn) (a.agreedFilingDay.getD a.filedOn) = true
      ∧ a.agreedFilingDay.isSome = true)

/-- **r 54.8(3)**: an agreement between the parties is of no effect; the
acknowledgment is in time if and only if filed within 21 days after service. -/
theorem filedInTime_iff (cal : Calendar) (a : Acknowledgment) :
    a.filedInTime cal ↔
      a.claimFormServed.num ≤ a.filedOn.num ∧ a.filedOn.num ≤ a.claimFormServed.num + 21 := by
  rw [← withinDaysAfter_long cal (by decide : 5 < 21)]
  simp [filedInTime, limit54_8_not_variable]

/-- r 54.8(2)(b): service on the claimant and the others named in the claim
form as soon as practicable and in any event within 7 days after filing. -/
abbrev servedInTime (cal : Calendar) (a : Acknowledgment) : Prop :=
  a.servedAsSoonAsPracticable = true ∧ actWithin cal 7 a.filedOn a.servedOnClaimant ∧
    ∀ o ∈ a.servedOnOthers, actWithin cal 7 a.filedOn o

/-- r 54.8(4)(a): the required contents. ((4)(b): it *may* include an
application for directions.) -/
abbrev contentsComplete (a : Acknowledgment) : Prop :=
  (a.intendsToContest = true → a.contestSummary = true) ∧
    (a.contestsOnNoDifference = true → a.noDifferenceSummary = true) ∧
    a.interestedPartiesStated = true

/-- r 54.8: the acknowledgment complies ("in accordance with" the rule).
r 54.8(5) disapplies r 10.3(2), so no other rule varies the 21 days. -/
abbrev complies (cal : Calendar) (a : Acknowledgment) : Prop :=
  a.filedInTime cal ∧ a.servedInTime cal ∧ a.contentsComplete

/-- An acknowledgment filed on day 22 is late, whatever the parties agreed. -/
theorem late_on_day_22 (cal : Calendar) (a : Acknowledgment)
    (h : a.filedOn.num = a.claimFormServed.num + 22) : ¬ a.filedInTime cal := by
  rw [filedInTime_iff]; omega

end Acknowledgment

/-! ## r 54.8A: reply to acknowledgment of service -/

/-- r 54.8A(3): the reply time limits cannot be extended by agreement. -/
def limit54_8A : TimeLimit :=
  { source := .rule "54.8A", rulesProvideOtherwise := true, courtOrderedOtherwise := false }

theorem limit54_8A_not_variable : limit54_8A.variableByAgreement = false := rfl

/-- r 54.8A(1): only a claimant served with an acknowledgment under
r 54.8(2)(b)(i) may file a reply. -/
abbrev mayFileReply (servedWithAcknowledgment : Bool) : Prop := servedWithAcknowledgment = true

/-- A claimant's reply. The content and length are for PD 54A (r 54.8A(4)). -/
structure Reply where
  acknowledgmentServed : Date
  filedOn : Date
  /-- (2)(b)(i) service on the defendant. -/
  servedOnDefendant : Option Date
  /-- (2)(b)(ii) service on every person served with the claim form. -/
  servedOnOthers : List (Option Date)
  servedAsSoonAsPracticable : Bool
  deriving DecidableEq, Repr

/-- r 54.8A(2): filed not more than 7 days after service of the
acknowledgment, and served as soon as practicable and within 7 days after
filing. -/
abbrev Reply.complies (cal : Calendar) (r : Reply) : Prop :=
  withinDaysAfter cal 7 r.acknowledgmentServed r.filedOn ∧ r.servedAsSoonAsPracticable = true ∧
    actWithin cal 7 r.filedOn r.servedOnDefendant ∧ ∀ o ∈ r.servedOnOthers, actWithin cal 7 r.filedOn o

/-- From service of the claim form to the end of the time for a reply is at
most 28 days plus however long the acknowledging party takes to serve its
acknowledgment (≤ 7 days): a reply can never be due more than 35 days after
service of the claim form on that party (rr 54.8(2), 54.8A(2)). -/
theorem reply_within_35_days (cal : Calendar) (a : Acknowledgment) (r : Reply) (s : Date)
    (ha : a.filedInTime cal) (hs : a.servedOnClaimant = some s) (hsi : a.servedInTime cal)
    (hr : r.acknowledgmentServed = s) (hc : r.complies cal) :
    r.filedOn.num ≤ a.claimFormServed.num + 35 := by
  rw [Acknowledgment.filedInTime_iff] at ha
  obtain ⟨-, h7, -⟩ := hsi
  rw [hs] at h7
  have h7' := (withinDaysAfter_long cal (by decide : 5 < 7) _ _).mp h7
  have hr' := (withinDaysAfter_long cal (by decide : 5 < 7) _ _).mp hc.1
  rw [hr] at hr'
  omega

/-! ## r 54.9: failure to file an acknowledgment of service -/

/-- A person served with the claim form who did not file an acknowledgment
in accordance with r 54.8. -/
structure NonAcknowledger where
  /-- r 54.9(1)(a): the court allows them to take part in the permission
  hearing. -/
  courtAllowsAtPermissionHearing : Bool
  /-- r 54.9(1)(b): they have complied with r 54.14 or any direction about
  filing and serving detailed grounds and written evidence. -/
  compliedWithResponseRules : Bool
  deriving DecidableEq, Repr

/-- r 54.9(1)(a): no part in the permission hearing without the court's leave. -/
abbrev NonAcknowledger.mayTakePartInPermissionHearing (n : NonAcknowledger) : Prop :=
  n.courtAllowsAtPermissionHearing = true

/-- r 54.9(1)(b): may take part in the hearing of the judicial review if they
comply with r 54.14 or the court's directions. -/
abbrev NonAcknowledger.mayTakePartInFinalHearing (n : NonAcknowledger) : Prop :=
  n.compliedWithResponseRules = true

/-- Failing to acknowledge service does not by itself exclude a person from
the final hearing: a person barred from the permission stage may still take
part at the substantive hearing (r 54.9(1)). -/
theorem excluded_at_permission_but_heard_at_trial :
    ∃ n : NonAcknowledger, ¬ n.mayTakePartInPermissionHearing ∧ n.mayTakePartInFinalHearing :=
  ⟨⟨false, true⟩, by decide⟩

/-- r 54.9(2): where such a person takes part, the court may take the failure
into account on costs. This is a discretion, so it is recorded as a factor. -/
structure CostsFactor where
  failedToAcknowledge : Bool
  tookPartInHearing : Bool
  deriving DecidableEq, Repr

abbrev CostsFactor.mayBeTakenIntoAccount (f : CostsFactor) : Prop :=
  f.failedToAcknowledge = true ∧ f.tookPartInHearing = true

/-! ## r 54.10: directions on giving permission -/

/-- r 54.10(2): directions that may be given with permission (the list is
inclusive, "may include"). -/
inductive PermissionDirection
  /-- (a) a stay of the proceedings to which the claim relates. -/
  | stay
  /-- (b) hearing by a Divisional Court. -/
  | divisionalCourt
  | other
  deriving DecidableEq, Repr

/-- r 54.10(1): the power to give directions exists where permission is given. -/
abbrev mayGiveDirectionsOnPermission (permissionGiven : Bool) (_d : PermissionDirection) : Prop :=
  permissionGiven = true

/-! ## r 54.11: service of the permission order -/

/-- Who may be entitled to be served. -/
inductive Person
  | claimant
  | defendant
  /-- Any other person who filed an acknowledgment of service. -/
  | acknowledger
  | other
  deriving DecidableEq, Repr

/-- r 54.11(i)–(iii): the court serves the claimant, the defendant and any
other person who filed an acknowledgment of service. -/
abbrev mustBeServedWithPermissionOrder (p : Person) : Prop := p ≠ .other

/-- What the court serves under r 54.11. -/
structure PermissionPack where
  /-- (a) the order giving or refusing permission. -/
  order : Bool
  /-- (ai) the s 31(3F) SCA 1981 exceptional public interest certificate,
  if permission was granted on that basis and the order does not include it. -/
  certificateRequired : Bool
  certificate : Bool
  /-- (b) any directions. -/
  directionsGiven : Bool
  directions : Bool
  deriving DecidableEq, Repr

abbrev PermissionPack.complete (p : PermissionPack) : Prop :=
  p.order = true ∧ (p.certificateRequired = true → p.certificate = true) ∧
    (p.directionsGiven = true → p.directions = true)

/-! ## r 54.11A: permission hearing on the "highly likely" question -/

/-- r 54.11A(1): the rule applies where the court wishes to hear submissions
on (a) whether it is highly likely that the outcome would not have been
substantially different, and if so (b) exceptional public interest. -/
abbrev rule54_11A_applies (wishesSubmissionsOnHighlyLikely : Bool) : Prop :=
  wishesSubmissionsOnHighlyLikely = true

/-- r 54.11A(3) (and r 54.12(5)): "at least 2 days' notice of the hearing
date". Two days is a period of 5 days or less, so weekends and bank holidays
do not count (r 2.8(4)). -/
abbrev twoDaysNotice (cal : Calendar) (hearing noticeGiven : Date) : Prop :=
  atLeastDaysBefore cal 2 hearing noticeGiven

/-- A permission hearing under r 54.11A. -/
structure HighlyLikelyHearing where
  hearing : Date
  /-- Dates notice was given to each of the claimant, defendant and every
  other person who filed an acknowledgment of service. -/
  notices : List Date
  /-- r 54.11A(5): reasons given for giving or refusing permission. -/
  reasonsGiven : Bool
  deriving DecidableEq, Repr

abbrev HighlyLikelyHearing.complies (cal : Calendar) (h : HighlyLikelyHearing) : Prop :=
  (∀ n ∈ h.notices, twoDaysNotice cal h.hearing n) ∧ h.reasonsGiven = true

/-- Notice given the day before the hearing is never enough. -/
theorem day_before_not_enough (cal : Calendar) (d : Date) : ¬ twoDaysNotice cal (d + 1) d := by
  rintro ⟨-, h⟩
  have h1 := clearDays_le cal 2 d (d + 1)
  have h2 : (d + 1).num = d.num + 1 := rfl
  rw [h2] at h1
  omega

/-! ## r 54.12: permission decided without a hearing -/

/-- r 54.12(1): the paper decisions to which the rule applies. -/
inductive PaperDecision
  /-- (a) permission refused. -/
  | refused
  /-- (b)(i) permission given subject to conditions. -/
  | grantedSubjectToConditions
  /-- (b)(ii) permission given on certain grounds only. -/
  | grantedOnCertainGroundsOnly
  deriving DecidableEq, Repr

/-- A paper decision on permission. -/
structure PaperOutcome where
  decision : PaperDecision
  /-- r 54.12(7): the court recorded that the application is totally without
  merit, in accordance with r 23.12. -/
  totallyWithoutMeritRecorded : Bool
  /-- r 54.12(2): date the reasons were served (with the r 54.11 order). -/
  reasonsServed : Date
  deriving DecidableEq, Repr

namespace PaperOutcome

/-- r 54.12(3), (7): the claimant may request reconsideration at a hearing,
except where permission was refused and recorded as totally without merit. -/
abbrev mayRequestReconsideration (o : PaperOutcome) : Prop :=
  ¬ (o.decision = .refused ∧ o.totallyWithoutMeritRecorded = true)

/-- r 54.12(4): the request must be filed within 7 days after service of the
reasons. -/
abbrev requestInTime (cal : Calendar) (o : PaperOutcome) (filed : Date) : Prop :=
  withinDaysAfter cal 7 o.reasonsServed filed

/-- A valid request for reconsideration (renewal). -/
abbrev validRenewal (cal : Calendar) (o : PaperOutcome) (filed : Date) : Prop :=
  o.mayRequestReconsideration ∧ o.requestInTime cal filed

/-- r 54.12(3): "Subject to paragraph (7), the claimant may not appeal".

Modelling choice: "subject to paragraph (7)" is read as lifting the bar on
appealing where para (7) removes the right to a reconsideration hearing
(the appeal then lies to the Court of Appeal under r 52.8, outside this
Part). Otherwise the claimant's route is reconsideration, not appeal. -/
abbrev appealBarredByPart54 (o : PaperOutcome) : Prop := o.mayRequestReconsideration

/-- **r 54.12(7)**: a refusal recorded as totally without merit can never be
renewed, however soon the request is filed. -/
theorem twm_no_renewal (cal : Calendar) (o : PaperOutcome) (hd : o.decision = .refused)
    (ht : o.totallyWithoutMeritRecorded = true) (filed : Date) : ¬ o.validRenewal cal filed :=
  fun ⟨h, _⟩ => h ⟨hd, ht⟩

/-- **r 54.12(4)**: a renewal request is in time if and only if filed within
7 calendar days after service of the reasons (7 > 5, so every day counts). -/
theorem requestInTime_iff (cal : Calendar) (o : PaperOutcome) (filed : Date) :
    o.requestInTime cal filed ↔
      o.reasonsServed.num ≤ filed.num ∧ filed.num ≤ o.reasonsServed.num + 7 :=
  withinDaysAfter_long cal (by decide) _ _

/-- A grant on limited grounds or subject to conditions can always be
renewed in time, TWM or not (r 54.12(7) speaks only of refusals). -/
theorem partial_grant_renewable (cal : Calendar) (o : PaperOutcome)
    (hd : o.decision ≠ .refused) (filed : Date) (h : o.requestInTime cal filed) :
    o.validRenewal cal filed :=
  ⟨fun ⟨h', _⟩ => hd h', h⟩

/-- The paper outcome of a Part 23 order dismissing a permission
application (r 23.12 applies to applications for permission to apply for
judicial review). -/
def ofRefusal (o : Part23.ApplicationOrder) (reasonsServed : Date) : PaperOutcome :=
  { decision := .refused, totallyWithoutMeritRecorded := o.recordsTWM,
    reasonsServed := reasonsServed }

/-- Linking r 23.12 and r 54.12(7): where the court dismisses the
permission application as totally without merit and (as r 23.12 requires)
records that fact, there is no renewal. -/
theorem twm_dismissal_no_renewal (cal : Calendar) (o : Part23.ApplicationOrder)
    (hd : o.dismissed = true) (ht : o.courtConsidersTotallyWithoutMerit = true)
    (hc : o.complies = true) (s filed : Date) : ¬ (ofRefusal o s).validRenewal cal filed := by
  have := (Part23.twm_duties o hd ht hc).1
  exact twm_no_renewal cal _ rfl (by simp [ofRefusal, this]) filed

end PaperOutcome

/-! ## r 54.13: no application to set aside permission -/

/-- r 54.13: neither the defendant nor any other person served with the
claim form may apply to set aside an order giving permission. -/
abbrev maySetAsidePermission (isDefendant servedWithClaimForm : Bool) : Prop :=
  isDefendant = false ∧ servedWithClaimForm = false

theorem defendant_cannot_set_aside (s : Bool) : ¬ maySetAsidePermission true s := by
  rintro ⟨h, -⟩; cases h

/-! ## r 54.14: detailed grounds and evidence -/

/-- The response of a defendant or other person served with the claim form. -/
structure Response where
  /-- Date of service of the order giving permission. -/
  permissionOrderServed : Date
  /-- The person wishes to contest the claim or support it on additional
  grounds. -/
  wishesToContestOrSupport : Bool
  /-- Date detailed grounds and any written evidence were filed and served. -/
  filedAndServed : Option Date
  deriving DecidableEq, Repr

/-- r 54.14(1): within 35 days after service of the order giving permission.
r 54.14(2) disapplies rr 8.5(3)–(6). -/
abbrev Response.inTime (cal : Calendar) (r : Response) : Prop :=
  r.wishesToContestOrSupport = true → actWithin cal 35 r.permissionOrderServed r.filedAndServed

/-- Unlike rr 54.5, 54.8 and 54.8A, r 54.14 does not exclude agreement:
under r 2.11 the parties may vary the 35 days by written agreement.

Modelling choice: only the Rules are considered. r 2.11 applies "unless these
Rules or a practice direction provide otherwise or the court orders
otherwise"; whether Practice Direction 54A or an order in the particular
claim excludes agreement is not modelled. -/
def limit54_14 : TimeLimit :=
  { source := .rule "54.14", rulesProvideOtherwise := false, courtOrderedOtherwise := false }

theorem limit54_14_variable : limit54_14.variableByAgreement = true := rfl

theorem Response.inTime_iff (cal : Calendar) (r : Response) (d : Date)
    (hw : r.wishesToContestOrSupport = true) (hd : r.filedAndServed = some d) :
    r.inTime cal ↔ r.permissionOrderServed.num ≤ d.num ∧ d.num ≤ r.permissionOrderServed.num + 35 := by
  simp only [Response.inTime, hw, hd, actWithin, forall_const]
  exact withinDaysAfter_long cal (by decide) _ _

/-! ## rr 54.15–54.16: additional grounds and evidence -/

/-- r 54.15: a claimant may rely on a ground only if permission was given on
it, or the court gives permission to rely on it. -/
abbrev mayRelyOnGround (permittedGround courtPermission : Bool) : Prop :=
  permittedGround = true ∨ courtPermission = true

/-- r 54.16(2): written evidence may be relied on only if served in
accordance with a Section I rule or a direction, or with the court's
permission. (r 54.16(1) disapplies r 8.6(1).) -/
abbrev mayRelyOnEvidence (servedUnderRule servedUnderDirection courtPermission : Bool) : Prop :=
  servedUnderRule = true ∨ servedUnderDirection = true ∨ courtPermission = true

/-! ## r 54.17: third parties -/

/-- r 54.17: what any person may apply for permission to do. -/
inductive ThirdPartyRequest
  /-- (1)(a) file evidence. -/
  | fileEvidence
  /-- (1)(b) make representations at the hearing. -/
  | makeRepresentations
  deriving DecidableEq, Repr

/-- r 54.17: an application by any person. "Should be made promptly"
(para (2)) is a factor, not a bar. -/
structure ThirdPartyApplication where
  request : ThirdPartyRequest
  /-- (2) the application was made promptly. -/
  madePromptly : Bool
  deriving DecidableEq, Repr

/-- r 54.17(1): any person may apply (no standing requirement). -/
abbrev ThirdPartyApplication.mayApply (_a : ThirdPartyApplication) : Prop := True

/-! ## r 54.18: decision without a hearing -/

/-- r 54.18: the court may decide the claim without a hearing where all the
parties agree. -/
abbrev mayDecideWithoutHearing (partiesAgree : List Bool) : Prop :=
  partiesAgree.all id = true

theorem one_objection_requires_hearing (ps : List Bool) (h : false ∈ ps) :
    ¬ mayDecideWithoutHearing ps := by
  intro h'
  simp only [mayDecideWithoutHearing, List.all_eq_true] at h'
  exact absurd (h' false h) (by decide)

/-! ## r 54.19: quashing orders -/

/-- r 54.19(2): the court's powers on a quashing order.

[QA r54-2-d-r54-3-r54-19] The note under r 54.19(2) reads "(Section 31 of
the Supreme Court Act 1981 enables the High Court, subject to certain
conditions, to substitute its own decision for the decision in question.)",
using the Act's old name; CRA 2005 Sch 11 para 1(2) has substituted "Senior
Courts Act 1981". -/
inductive QuashingPower
  /-- (a) remit to the decision-maker and direct it to reconsider and decide
  in accordance with the judgment. -/
  | remitAndDirect
  /-- (b) substitute its own decision, so far as any enactment permits
  (s 31(5A) Senior Courts Act 1981). -/
  | substitute
  deriving DecidableEq, Repr

/-- r 54.19: when each power exists. -/
abbrev QuashingPower.available (p : QuashingPower) (quashingOrderMade enactmentPermits : Bool) :
    Prop :=
  quashingOrderMade = true ∧ (p = .substitute → enactmentPermits = true)

theorem remit_always_available (e : Bool) : QuashingPower.remitAndDirect.available true e :=
  ⟨rfl, fun h => by cases h⟩

/-! ## r 54.20: transfer -/

/-- r 54.20: the court may order the claim to continue as if not started
under Section I and give management directions. This is a pure discretion
(transfer between courts is under Part 30). -/
structure TransferOrder where
  continueOutsideSection : Bool
  directionsGiven : Bool
  deriving DecidableEq, Repr

/-- r 54.20(b): directions may be given only where the claim is ordered to
continue outside Section I. -/
abbrev TransferOrder.valid (t : TransferOrder) : Prop :=
  t.directionsGiven = true → t.continueOutsideSection = true

/-! ## Dated examples (England and Wales calendar) -/

section Examples

private abbrev ew : Calendar := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- r 54.8: where the claim form is served on Monday 7 December 2026, the
acknowledgment must be filed by Monday 28 December 2026. That day is a bank
holiday, but r 54.8 is a period of more than 5 days, so r 2.8(4) does not
help. -/
example : withinDaysAfter ew 21 (ymd 2026 12 7) (ymd 2026 12 28) := by decide
example : ¬ withinDaysAfter ew 21 (ymd 2026 12 7) (ymd 2026 12 29) := by decide

/-- r 54.11A(3): for a hearing on Monday 14 December 2026, notice given on
Thursday 10 December is too short (only Friday counts), and notice given on
Wednesday 9 December is enough (Thursday and Friday count). -/
example : ¬ twoDaysNotice ew (ymd 2026 12 14) (ymd 2026 12 10) := by decide
example : twoDaysNotice ew (ymd 2026 12 14) (ymd 2026 12 9) := by decide

/-- r 54.12(4): where reasons are served on Friday 18 December 2026, the
renewal request must be filed by Friday 25 December 2026. That is Christmas
Day; if the office is closed, r 2.8(5) applies, which is not modelled here. -/
example : PaperOutcome.validRenewal ew
    { decision := .refused, totallyWithoutMeritRecorded := false,
      reasonsServed := ymd 2026 12 18 } (ymd 2026 12 24) := by decide
example : ¬ PaperOutcome.validRenewal ew
    { decision := .refused, totallyWithoutMeritRecorded := true,
      reasonsServed := ymd 2026 12 18 } (ymd 2026 12 19) := by decide

/-- r 54.14: where the permission order is served on 1 March 2027, detailed
grounds are due by 5 April 2027. -/
example : actWithin ew 35 (ymd 2027 3 1) (some (ymd 2027 4 5)) := by decide
example : ¬ actWithin ew 35 (ymd 2027 3 1) (some (ymd 2027 4 6)) := by decide

end Examples

end Part54
end CPR
