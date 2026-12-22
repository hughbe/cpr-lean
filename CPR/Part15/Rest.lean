import CPR.Part15.Defence
import CPR.Part12.DefaultJudgment

/-!
# CPR Part 15: Defence and Reply (rr 15.1–15.3, 15.6–15.11)

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/15>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part15>
(page "Updated: Saturday, 6 April 2024").

rr 15.4–15.5 are in `CPR/Part15/Defence.lean`; this file covers the rest of
the Part and reuses `Part15.deadline` and `Part12.Claim`.

| Rule | Subject | Status |
|---|---|---|
| r 15.1 | Part does not apply to Part 8 claims | formalised |
| r 15.2 | Defendant who wishes to defend must file a defence | structural |
| r 15.3 | Failure to file a defence: default judgment if Part 12 allows | formalised (via `Part12.Claim.mayObtainDefaultJudgment`) |
| r 15.4 | Period for filing a defence | formalised in `Defence.lean` |
| r 15.5 | Agreed extension | formalised in `Defence.lean` |
| r 15.6 | Copy of defence served on every other party | formalised |
| r 15.7 | Counterclaim: Part 20; one document with the defence unless good reason | formalised (Part 20 is modelled in `CPR/Part20/Main.lean`) |
| r 15.8 | Reply: filed with the directions questionnaire, served when filed; one document with defence to counterclaim | formalised |
| r 15.9 | No statement of case after a reply without permission | formalised |
| r 15.10 | Defence that the money has been paid: court notice, 28-day response, stay, lifting | formalised (Part 23 / Part 26 procedure not modelled) |
| r 15.11 | Automatic stay 6 months after the defence period | formalised |

Counts: 8 formalised (+2 in `Defence.lean`), 0 partial, 1 structural (r 15.2), 0 omitted.

## Source check

The definitive text is
<https://www.legislation.gov.uk/uksi/1998/3132/part/15> ("up to date with all
changes known to be in force on or before 14 December 2026"; Part 15 as
substituted by S.I. 2022/783, with r 15.7 amended by S.I. 2023/105 and the
r 15.4(2) cross-reference to r 24.4(4) substituted by S.I. 2024/106). The
page's "outstanding changes" box lists only the insertion of rr 77.1A(c) and
77.2A by S.I. 2026/97, which do not touch Part 15. No differences of
substance from the justice.gov.uk text (for this file and `Defence.lean`,
rr 15.4–15.5).
-/

namespace CPR
namespace Part15

open Date Part02 Part07

/-! ## r 15.1–15.3 -/

/-- r 15.1: Part 15 applies unless the claimant uses the Part 8 procedure. -/
abbrev applies (part8Procedure : Bool) : Prop := part8Procedure = false

/-- r 15.2: a defendant who wishes to defend all or part of the claim must
file a defence (Part 14 governs admissions). -/
abbrev mustFileDefence (wishesToDefendAllOrPart : Bool) : Prop :=
  wishesToDefendAllOrPart = true

/-- r 15.3: if the defendant fails to file a defence, the claimant may obtain
default judgment if Part 12 allows it. -/
abbrev defaultJudgmentAvailable (c : Part12.Claim) (t : Date) : Prop :=
  c.mayObtainDefaultJudgment t

/-- r 15.3 read with Part 12: a defence filed (even late) before the day
judgment would be entered rules out default judgment. -/
theorem defence_filed_no_default (c : Part12.Claim) (t : Date)
    (h : c.defenceBy t = true) : ¬ defaultJudgmentAvailable c t :=
  Part12.Claim.no_default_once_defence_filed c t h

/-! ## r 15.6–15.7: service of the defence; counterclaims -/

/-- r 15.6: a copy of the defence must be served on every other party.
`others` lists the other parties; `servedOn` those served. -/
abbrev defenceServedOnAll (others servedOn : List String) : Prop :=
  ∀ p ∈ others, p ∈ servedOn

/-- r 15.7: a defendant serving a counterclaim (governed by Part 20). -/
structure Counterclaim where
  /-- Defence and counterclaim form one document. -/
  oneDocument : Bool
  /-- The counterclaim follows the defence in that document. -/
  counterclaimFollowsDefence : Bool
  /-- There is good reason for departing from the one-document rule. -/
  goodReason : Bool
  deriving DecidableEq, Repr

/-- r 15.7: the defence and counterclaim must, other than for good reason, form
one document with the counterclaim following the defence. -/
abbrev Counterclaim.formCompliant (c : Counterclaim) : Prop :=
  c.goodReason = true ∨ (c.oneDocument = true ∧ c.counterclaimFollowsDefence = true)

/-! ## r 15.8: reply to defence and defence to counterclaim -/

/-- A reply filed by the claimant. -/
structure Reply where
  filedOn : Date
  /-- The date the claimant's directions questionnaire was filed. -/
  dqFiledOn : Date
  /-- Each other party, with the date (if any) the reply was served on it. -/
  service : List (String × Option Date)
  /-- Is there a defence to counterclaim? If so, the dates on which the reply
  and the defence to counterclaim are due. -/
  defenceToCounterclaim : Option (Date × Date)
  /-- Reply and defence to counterclaim form one document, reply first. -/
  oneDocumentReplyFirst : Bool
  deriving Repr

/-- r 15.8(a): the reply is filed with the directions questionnaire and served
on every other party at the same time as it is filed.

Modelling choice: "with" a directions questionnaire and "at the same time"
are read as "on the same day". -/
abbrev Reply.mandatoryStepsMet (r : Reply) : Prop :=
  r.filedOn = r.dqFiledOn ∧ ∀ s ∈ r.service, s.2 = some r.filedOn

/-- r 15.8(b): the reply "should" form one document with any defence to
counterclaim, reply first, unless the dates on which they are due differ.
The pair holds the reply's due date and the defence to counterclaim's. -/
abbrev Reply.formExpected (r : Reply) : Prop :=
  match r.defenceToCounterclaim with
  | none => True
  | some (replyDue, dtcDue) => replyDue ≠ dtcDue ∨ r.oneDocumentReplyFirst = true

/-- r 15.8(a): a compliant reply is never filed before or after the
directions questionnaire, so its timing is fixed by the questionnaire's
(the date for which is set under Part 26, not modelled here). If the
questionnaire is filed by day `dqDue`, so is the reply. -/
theorem reply_timing (r : Reply) (h : r.mandatoryStepsMet) (dqDue : Date)
    (hdq : r.dqFiledOn.num ≤ dqDue.num) : r.filedOn.num ≤ dqDue.num := by
  rw [h.1]; exact hdq

/-- r 15.8(a)(ii): under a compliant reply every party listed is served on the
filing day, so no party is ever served late or left unserved. -/
theorem reply_served_on_filing_day (r : Reply) (h : r.mandatoryStepsMet)
    (p : String) (o : Option Date) (hp : (p, o) ∈ r.service) : o = some r.filedOn :=
  h.2 _ hp

/-! ## r 15.9 -/

/-- r 15.9: may a party file or serve a statement of case (e.g. a rejoinder)
after a reply? Only with the court's permission. -/
abbrev mayFileAfterReply (replyFiled courtPermission : Bool) : Prop :=
  replyFiled = false ∨ courtPermission = true

theorem no_rejoinder_without_permission :
    ¬ mayFileAfterReply true false := by decide

/-! ## r 15.10: defence that the money claimed has been paid -/

/-- The facts relevant to r 15.10. -/
structure PaidDefence where
  /-- r 15.10(1)(a): apart from costs and interest, the only claim is for a
  specified amount of money. -/
  onlySpecifiedSum : Bool
  /-- r 15.10(1)(b): the defence states the defendant has paid the amount claimed. -/
  defenceStatesPaid : Bool
  /-- The date of service of the court's notice on the claimant. -/
  noticeServed : Date
  /-- When (if ever) the claimant filed its response. -/
  responseFiledOn : Option Date
  /-- Does the response say the claimant wishes the proceedings to continue? -/
  wishesToContinue : Bool
  deriving Repr

/-- r 15.10(1): the court must send notice to the claimant. -/
abbrev PaidDefence.noticeRequired (p : PaidDefence) : Prop :=
  p.onlySpecifiedSum = true ∧ p.defenceStatesPaid = true

/-- r 15.10(3): the last day for the claimant's response, 28 days after service
of the court's notice. -/
def PaidDefence.responseDeadline (p : PaidDefence) : Date := p.noticeServed + 28

/-- Did the claimant respond within 28 days after service of the notice? -/
abbrev PaidDefence.respondedInTime (cal : Calendar) (p : PaidDefence) : Prop :=
  ∃ d, p.responseFiledOn = some d ∧ withinDaysAfter cal 28 p.noticeServed d

/-- r 15.10(3): is the claim stayed on day `t`?

Modelling choice: the stay takes effect automatically on the first day after
the 28-day period without a response; a response filed later does not undo
it (the parties must apply under r 15.10(4)). -/
abbrev PaidDefence.stayedOn (cal : Calendar) (p : PaidDefence) (t : Date) : Prop :=
  p.noticeRequired ∧ ¬ p.respondedInTime cal ∧ p.responseDeadline.num < t.num

/-- r 15.10(3) with r 2.8: responding "within 28 days" means filing no
earlier than service of the notice and no later than the 28th day after. -/
theorem respondedInTime_iff (cal : Calendar) (p : PaidDefence) :
    p.respondedInTime cal ↔
      ∃ d, p.responseFiledOn = some d ∧ p.noticeServed.num ≤ d.num ∧
        d.num ≤ p.responseDeadline.num := by
  simp only [PaidDefence.respondedInTime, withinDaysAfter_long cal (by decide : 5 < 28),
    PaidDefence.responseDeadline, add_num]

/-- A claimant who responds in time is never stayed under r 15.10(3). -/
theorem prompt_response_no_stay (cal : Calendar) (p : PaidDefence)
    (h : p.respondedInTime cal) (t : Date) : ¬ p.stayedOn cal t :=
  fun ⟨_, hn, _⟩ => hn h

/-- No stay under r 15.10(3) on or before the 28th day after service of the
notice. -/
theorem no_stay_within_28_days (cal : Calendar) (p : PaidDefence) (t : Date)
    (ht : t.num ≤ p.noticeServed.num + 28) : ¬ p.stayedOn cal t := by
  rintro ⟨-, -, h⟩
  simp [PaidDefence.responseDeadline] at h; omega

/-- r 15.10(2), (5): the response must be served on the defendant when filed;
a wish to continue engages the Part 26 procedure.

Modelling choice: r 15.10(5) applies "If the claimant files a notice stating
a wish that the proceedings should continue" and sets no time condition of
its own. A notice filed after the 28 days of r 15.10(3), when the claim
is already stayed, is treated here as not engaging Part 26 until the stay is
lifted under r 15.10(4). -/
abbrev PaidDefence.part26Engaged (cal : Calendar) (p : PaidDefence) : Prop :=
  p.respondedInTime cal ∧ p.wishesToContinue = true

/-- r 15.10(4), r 15.11(2): an application under Part 23 to lift a stay must
include an explanation for the delay. -/
structure LiftStayApplication where
  byAParty : Bool
  includesExplanationForDelay : Bool
  deriving DecidableEq, Repr

abbrev LiftStayApplication.wellFormed (a : LiftStayApplication) : Prop :=
  a.byAParty = true ∧ a.includesExplanationForDelay = true

/-! ## r 15.11: claim stayed if not defended or admitted -/

/-- The state of a claim on a given day, for r 15.11. -/
structure DormantClaim where
  claimFormServed : Date
  particulars : Particulars
  /-- Did the defendant file an acknowledgment of service (r 15.4(1)(b))? -/
  aosFiled : Bool
  /-- Any agreed r 15.5 extension. -/
  extension : Extension
  /-- r 15.11(1)(b): some defendant has served or filed an admission, or filed
  a defence or counterclaim. -/
  admissionDefenceOrCounterclaim : Bool
  /-- r 15.11(1)(c): some party has entered or applied for default judgment
  (Part 12) or summary judgment (Part 24). -/
  judgmentEnteredOrApplied : Bool
  /-- r 15.11(1)(d): some defendant has applied to strike out all or part of
  the claim form or particulars of claim. -/
  strikeOutApplied : Bool

/-- The end of the r 15.4 period for filing a defence.

Modelling choice: an agreed r 15.5 extension counts, since r 15.5(1) extends
"the period for filing a defence specified in rule 15.4"; and the period is the
one applicable to the (single) defendant, on whether it acknowledged service. -/
def DormantClaim.defencePeriodEnds (c : DormantClaim) : Date :=
  deadline c.claimFormServed c.particulars c.aosFiled c.extension

/-- The last day of the six months following the end of the defence period
(r 2.10: calendar months). -/
def DormantClaim.sixMonthsEnd (c : DormantClaim) : Date :=
  c.defencePeriodEnds.addMonths 6

/-- r 15.11(1): the claim is stayed on day `t` (facts as at day `t`).

Modelling choice: "at least 6 months have expired since the end of the period"
is satisfied from the day after the corresponding date six months after the
last day of the defence period. -/
abbrev DormantClaim.stayedOn (c : DormantClaim) (t : Date) : Prop :=
  c.sixMonthsEnd.num < t.num                         -- (a)
  ∧ c.admissionDefenceOrCounterclaim = false         -- (b)
  ∧ c.judgmentEnteredOrApplied = false               -- (c)
  ∧ c.strikeOutApplied = false                       -- (d)

/-- r 15.11(1): the exact conditions under which a claim is stayed. -/
theorem stayed_iff (c : DormantClaim) (t : Date) :
    c.stayedOn t ↔
      (c.defencePeriodEnds.addMonths 6).num < t.num ∧
      c.admissionDefenceOrCounterclaim = false ∧
      c.judgmentEnteredOrApplied = false ∧ c.strikeOutApplied = false := Iff.rfl

/-- Any step by a defendant on the merits (admission, defence or counterclaim)
prevents the r 15.11 stay, however long the claim lies dormant. -/
theorem defended_never_stayed (c : DormantClaim) (h : c.admissionDefenceOrCounterclaim = true)
    (t : Date) : ¬ c.stayedOn t := by
  simp [DormantClaim.stayedOn, h]

/-- A claimant who has applied for default or summary judgment is protected
from the r 15.11 stay. -/
theorem judgment_application_prevents_stay (c : DormantClaim)
    (h : c.judgmentEnteredOrApplied = true) (t : Date) : ¬ c.stayedOn t := by
  simp [DormantClaim.stayedOn, h]

/-- Once stayed, the claim remains stayed on every later day while the facts are
unchanged (absent an order under r 15.11(2)). -/
theorem stay_persists (c : DormantClaim) (t t' : Date) (h : c.stayedOn t)
    (ht : t.num ≤ t'.num) : c.stayedOn t' := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  exact ⟨Nat.lt_of_lt_of_le h1 ht, h2, h3, h4⟩

/-- Worked example: the particulars are served with a claim form deemed served
on Wednesday 10 January 2024, the defendant files an acknowledgment of service,
and there is no extension. The defence
period ends on 7 February 2024 (28 days); six months later is 7 August 2024.
The claim is not stayed on 7 August 2024, but is stayed from 8 August 2024. -/
example :
    let c : DormantClaim := ⟨ofYMD 2024 1 10, .withClaimForm, true, Extension.none,
      false, false, false⟩
    c.defencePeriodEnds = ofYMD 2024 2 7 ∧ ¬ c.stayedOn (ofYMD 2024 8 7) ∧
      c.stayedOn (ofYMD 2024 8 8) := by decide

/-- Worked example: the defendant files no acknowledgment of service and the
parties agree a 28-day extension. The particulars are served on 31 August 2023,
so the defence period ends 14 + 28 days later, on 12 October 2023, and the stay
arises on 13 April 2024. -/
example :
    let c : DormantClaim := ⟨ofYMD 2023 8 31, .withClaimForm, false, ⟨28, by decide, true⟩,
      false, false, false⟩
    c.defencePeriodEnds = ofYMD 2023 10 12 ∧ ¬ c.stayedOn (ofYMD 2024 4 12) ∧
      c.stayedOn (ofYMD 2024 4 13) := by decide

/-- Worked example for r 15.10(3): the court's notice is served on 1 March 2024
and the claimant does not respond. The claim is stayed from 30 March 2024 (the
28th day after service is 29 March). -/
example :
    let p : PaidDefence := ⟨true, true, ofYMD 2024 3 1, none, false⟩
    ¬ p.stayedOn Calendar.englandWales (ofYMD 2024 3 29) ∧
      p.stayedOn Calendar.englandWales (ofYMD 2024 3 30) := by
  simp only [PaidDefence.stayedOn, PaidDefence.noticeRequired, respondedInTime_iff]
  decide

end Part15
end CPR
