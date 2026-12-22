import CPR.Part02.Time

/-!
# CPR Part 23: General Rules about Applications for Court Orders

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/23>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part23>,
page "Updated: Sunday, 1 October 2023".

| Rule  | Subject                                                  | Status |
|-------|----------------------------------------------------------|--------|
| 23.1  | Definitions (application notice, hearing, respondent)    | formalised |
| 23.2  | Where to make an application                             | formalised |
| 23.3  | Application notice to be filed                           | formalised |
| 23.4  | Notice of an application (service on each respondent)   | formalised |
| 23.5  | Time when an application is made                         | formalised |
| 23.6  | What an application notice must include                  | formalised |
| 23.7  | Service of a copy of an application notice (3 days)      | formalised (the "as soon as practicable" limb of (1)(a) is a plain input) |
| 23.8  | Applications which may be decided without a hearing; 7 days to apply to set aside, vary or stay | formalised |
| 23.9  | Service of order and application made without notice     | formalised |
| 23.10 | Application to set aside or vary a without-notice order (7 days) | formalised |
| 23.11 | Proceeding in the absence of a party; re-listing          | structural |
| 23.12 | Applications totally without merit                       | formalised |

Counts: 11 formalised, 0 partial, 1 structural, 0 omitted.

Time limits use r 2.8 from `CPR.Part02.Time`: the 3-day period of
r 23.7(1)(b) is a period of 5 days or less, so by r 2.8(4) weekends, bank
holidays, Christmas Day and Good Friday do not count; the 7-day periods of
rr 23.8(3)(b) and 23.10(2) count every day.

## Source check

The definitive text is
<https://www.legislation.gov.uk/uksi/1998/3132/part/23>, "up to date with
all changes known to be in force on or before 14 December 2026" (the only
outstanding effects listed, rr 77.1A(c) and 77.2A inserted by S.I. 2026/97,
are not in Part 23). **No differences of substance** from the justice.gov.uk
text modelled here. The model includes these amendments made since 2023:

* r 23.8(3) opening words substituted by S.I. 2025/106 r 6 (6 April 2025):
  the r 23.8(3) right arises where the court decides under (1)(c) and the
  affected parties had no opportunity to make representations on the
  substance (`PaperOrder.reconsiderationRight`).
* r 23.8(4)–(5): "under paragraph (1)" inserted by S.I. 2026/817 r 8
  (1 October 2026): it is the original application, decided on the papers,
  that the court must state to be totally without merit
  (`PaperOrder.statedTotallyWithoutMerit`, `PaperOrder.oralHearing`).
* The rest of the Part is modelled as amended by S.I. 2023/788 r 14
  (1 October 2023).

Points on the two sites (no effect on the model):

* [QA r23-8-heading] The r 23.8 heading substituted by S.I. 2023/788
  r 14(8) reads "Applications which may be decided without a hearing".
  legislation.gov.uk still prints "Applications which may be dealt with
  without a hearing" in the body heading, though it annotates the whole rule
  as substituted; its table of contents reads "decided". justice.gov.uk
  reads "decided" but prints "Applications which may be decided with
  without a hearing" in both the body heading and the contents entry
  [QA b3-part23].
* [QA r23-2-annotation-f17] legislation.gov.uk annotation F17 to r 23.2
  begins "Rrule 23.2(5) renumbered as rule 23.2(6)", a typing error for
  "Rule". The model follows the renumbered text (`mayApplyAt`, (6)).
  Annotation F4 to the table of contents ends "(S.I. 2023/788), rules, 1(1)
  14(1)(d": the comma is misplaced and the closing bracket is missing. The
  provision cited is S.I. 2023/788 r 14(1)(d), which substituted the
  contents entry for r 23.12.
-/

namespace CPR
namespace Part23

open Date Part02 Calendar

/-! ## Counting lemmas for r 2.8

`lastDayBefore` (Part 2) computes the last day for "at least `n` days
before"; the lemmas below show that it is sound, and that any earlier day is
also in time. -/

/-- The number of `i < m` for which `p` holds of the day `x + i`. -/
def countFrom (p : Date → Bool) (x : Date) (m : Nat) : Nat :=
  ((List.range m).filter (fun i => p (x + i))).length

theorem countFrom_succ (p : Date → Bool) (x : Date) (m : Nat) :
    countFrom p x (m + 1) = countFrom p x m + (if p (x + m) then 1 else 0) := by
  simp only [countFrom, List.range_succ, List.filter_append, List.length_append]
  split <;> simp [*]

theorem countFrom_mono (p : Date → Bool) (x : Date) {m m' : Nat} (h : m ≤ m') :
    countFrom p x m ≤ countFrom p x m' := by
  induction h with
  | refl => exact Nat.le_refl _
  | step _ ih => rw [countFrom_succ]; omega

theorem countFrom_add (p : Date → Bool) (x : Date) (k m : Nat) :
    countFrom p x (k + m) = countFrom p x k + countFrom p (x + k) m := by
  induction m with
  | zero => simp [countFrom]
  | succ m ih =>
    rw [← Nat.add_assoc, countFrom_succ, countFrom_succ, ih]
    have : x + (k + m) = x + k + m := congrArg Date.mk (Nat.add_assoc _ _ _).symm
    rw [this]; omega

theorem pred_num (d : Date) : d.pred.num = d.num - 1 := rfl

/-- `clearDays` counts the days from the day after `a` up to the day
before `b`. -/
theorem clearDays_eq (cal : Calendar) (n : Nat) (a b : Date) :
    clearDays cal n a b = countFrom (counts cal n) a.succ (b.num - a.num - 1) := by
  unfold clearDays countFrom
  congr 2
  funext i
  exact congrArg (counts cal n) (congrArg Date.mk (by simp; omega))

/-- What `findBefore` finds: a day strictly before `d`, with at least `k+1`
days satisfying `p` from it up to the day before `d`. -/
theorem findBefore_spec (p : Date → Bool) : ∀ (fuel k : Nat) (d x : Date),
    findBefore p d k fuel = some x → 1 ≤ x.num →
    x.num < d.num ∧ k + 1 ≤ countFrom p x (d.num - x.num) := by
  intro fuel
  induction fuel with
  | zero => intro k d x h; simp [findBefore] at h
  | succ fuel ih =>
    intro k d x h hx
    have hpn := pred_num d
    simp only [findBefore] at h
    by_cases hp : p d.pred = true
    · rw [ite_eq_left hp] at h
      cases k with
      | zero =>
        simp only [Option.some.injEq] at h
        subst h
        refine ⟨by omega, ?_⟩
        have e : d.num - d.pred.num = 0 + 1 := by omega
        rw [e, countFrom_succ]
        have : d.pred + 0 = d.pred := rfl
        simp [this, hp]
      | succ k =>
        obtain ⟨h1, h2⟩ := ih k d.pred x h hx
        refine ⟨by omega, ?_⟩
        have e : d.num - x.num = (d.pred.num - x.num) + 1 := by omega
        rw [e, countFrom_succ]
        have : x + (d.pred.num - x.num) = d.pred := by
          show (⟨x.num + (d.pred.num - x.num)⟩ : Date) = ⟨d.num - 1⟩
          exact congrArg Date.mk (by omega)
        rw [this, ite_eq_left hp]; omega
    · rw [ite_eq_right hp] at h
      obtain ⟨h1, h2⟩ := ih k d.pred x h hx
      exact ⟨by omega, Nat.le_trans h2 (countFrom_mono _ _ (by omega))⟩

/-- Soundness of `Part02.lastDayBefore`: the day it returns is "at least `n`
days before" `e` under r 2.8. (`0 < d.num` merely excludes the epoch, which
is never a real date in these rules.) -/
theorem lastDayBefore_sound (cal : Calendar) {n : Nat} (hn : 1 ≤ n) (e d : Date)
    (h : lastDayBefore cal n e = some d) (hd : 0 < d.num) :
    atLeastDaysBefore cal n e d := by
  unfold lastDayBefore at h
  cases hx : findBefore (counts cal n) e (n - 1) defaultFuel with
  | none => rw [hx] at h; simp at h
  | some x =>
    rw [hx] at h
    simp only [Option.map_some, Option.some.injEq] at h
    subst h
    have hpn := pred_num x
    obtain ⟨h1, h2⟩ := findBefore_spec _ _ _ _ _ hx (by omega)
    refine ⟨by omega, ?_⟩
    rw [clearDays_eq]
    have hs : x.pred.succ = x := by
      show (⟨x.num - 1 + 1⟩ : Date) = x
      cases x; simp at *; omega
    have hm : e.num - x.pred.num - 1 = e.num - x.num := by omega
    rw [hs, hm]; omega

/-- If day `d` is at least `n` days before `e`, so is any earlier day. -/
theorem atLeastDaysBefore_of_le (cal : Calendar) (n : Nat) (e d d' : Date)
    (h : atLeastDaysBefore cal n e d) (hle : d'.num ≤ d.num) :
    atLeastDaysBefore cal n e d' := by
  obtain ⟨h1, h2⟩ := h
  refine ⟨by omega, ?_⟩
  rw [clearDays_eq] at h2 ⊢
  have hk : e.num - d'.num - 1 = (d.num - d'.num) + (e.num - d.num - 1) := by omega
  have hs : d'.succ + (d.num - d'.num) = d.succ := by
    show (⟨d'.num + 1 + (d.num - d'.num)⟩ : Date) = ⟨d.num + 1⟩
    exact congrArg Date.mk (by omega)
  rw [hk, countFrom_add, hs]
  omega

/-! ## r 23.1: definitions -/

/-- Ways in which a person may be heard. -/
inductive Mode
  | inPerson
  | telephone
  | video
  /-- Any other means permitting simultaneous communication. -/
  | otherSimultaneous
  /-- Written submissions only, or any non-simultaneous means. -/
  | nonSimultaneous
  deriving DecidableEq, Repr

def Mode.simultaneous : Mode → Bool
  | .nonSimultaneous => false
  | _ => true

/-- r 23.1 "hearing": an occasion on which an interim or final decision is or
may be made by a judge, at which a person is or has a right to be heard by a
means permitting simultaneous communication. -/
def isHearing (decisionMayBeMade rightToBeHeard : Bool) (m : Mode) : Bool :=
  decisionMayBeMade && rightToBeHeard && m.simultaneous

/-- A decision on the papers is not a hearing. -/
theorem paper_decision_not_hearing (a b : Bool) : isHearing a b .nonSimultaneous = false := by
  simp [isHearing, Mode.simultaneous]

/-- r 23.1 "respondent": the person against whom the order is sought, and
anyone else the court directs. -/
def isRespondent (orderSoughtAgainst courtDirected : Bool) : Bool :=
  orderSoughtAgainst || courtDirected

/-! ## r 23.2: where to make an application -/

/-- A court, or a County Court hearing centre. -/
structure Court where
  id : Nat
  isCountyCourtHearingCentre : Bool
  deriving DecidableEq, Repr

/-- The facts that r 23.2 turns on. -/
structure Venue where
  claimStarted : Bool
  /-- (1) where the claim was started. -/
  startedAt : Court
  /-- (2) where the claim has since been transferred or sent. -/
  transferredTo : Option Court
  /-- (3) where the trial is to take place, if the parties have been
  notified of a fixed trial date. -/
  trialFixedAt : Option Court
  /-- (6) the court dealing with enforcement, if enforcement proceedings
  have begun. -/
  enforcementAt : Option Court
  /-- (6), (5): an enactment, rule or practice direction states otherwise. -/
  enactmentRuleOrPDOtherwise : Bool
  /-- (4) before a claim: the court where it is most likely to be started. -/
  mostLikelyCourt : Court
  /-- (2), (4): good reason to apply to a different court. -/
  goodReason : Bool

/-- r 23.2: may the application be made to court `c`?

Modelling choice: where several paragraphs could apply, (6) enforcement
takes precedence over (3) fixed trial date, which takes precedence over (2)
transfer, which takes precedence over the general rule (1); "good reason"
is an exception only where the text gives it ((2) and (4)). -/
def mayApplyAt (v : Venue) (c : Court) : Bool :=
  if !v.claimStarted then
    -- (5) County Court, before a claim: any hearing centre
    (c.isCountyCourtHearingCentre && !v.enactmentRuleOrPDOtherwise)
      -- (4) otherwise the likely court, unless good reason
      || c == v.mostLikelyCourt || v.goodReason
  else
    match v.enforcementAt, v.enactmentRuleOrPDOtherwise with
    | some e, false => c == e                             -- (6)
    | _, _ =>
      match v.trialFixedAt with
      | some t => c == t                                  -- (3)
      | none =>
        match v.transferredTo with
        | some t => c == t || v.goodReason                -- (2)
        | none => c == v.startedAt                        -- (1)

/-- r 23.2(3): once the parties are notified of a fixed trial date (and
before any enforcement), the application must be made to the trial court. -/
theorem must_apply_to_trial_court (v : Venue) (t c : Court) (hs : v.claimStarted = true)
    (he : v.enforcementAt = none) (ht : v.trialFixedAt = some t) (hc : c ≠ t) :
    mayApplyAt v c = false := by
  simp [mayApplyAt, hs, he, ht, hc]

/-- r 23.2(1): with no transfer, trial date or enforcement, the application
may be made only to the court where the claim started. -/
theorem general_rule (v : Venue) (c : Court) (hs : v.claimStarted = true)
    (he : v.enforcementAt = none) (ht : v.trialFixedAt = none) (htr : v.transferredTo = none) :
    mayApplyAt v c = true ↔ c = v.startedAt := by
  simp [mayApplyAt, hs, he, ht, htr]

/-- r 23.2(5): before a claim is started, a County Court application may be
made at any hearing centre, unless something states otherwise. -/
theorem preclaim_any_county_court (v : Venue) (c : Court) (hs : v.claimStarted = false)
    (hc : c.isCountyCourtHearingCentre = true) (ho : v.enactmentRuleOrPDOtherwise = false) :
    mayApplyAt v c = true := by
  simp [mayApplyAt, hs, hc, ho]

/-! ## rr 23.3–23.6: filing, service, timing and contents -/

/-- r 23.3: an application notice must be filed unless a rule or practice
direction states otherwise or the court dispenses with it. -/
def mustFileNotice (ruleOrPDOtherwise courtDispenses : Bool) : Bool :=
  !ruleOrPDOtherwise && !courtDispenses

/-- r 23.4: a copy must be served on each respondent unless a rule, practice
direction or court order permits otherwise. -/
def mustServeEachRespondent (permittedOtherwise : Bool) : Bool := !permittedOtherwise

/-- The dates in the life of an application. -/
structure ApplicationDates where
  /-- The day the court receives the application notice. -/
  receivedOn : Date
  /-- The day the court issues or seals it. -/
  issuedOn : Date
  /-- The day it is heard. -/
  heardOn : Date

/-- r 23.5: an application that must be made within a specified time is made
in time if the notice is *received* by the court within that time. -/
def madeInTime (deadline : Date) (a : ApplicationDates) : Bool :=
  decide (a.receivedOn.num ≤ deadline.num)

/-- r 23.5: court delay in issuing or listing never makes an application
late. -/
theorem madeInTime_ignores_issue_and_hearing (deadline : Date) (a : ApplicationDates)
    (i h : Date) : madeInTime deadline { a with issuedOn := i, heardOn := h }
      = madeInTime deadline a := rfl

/-- r 23.6: the application notice must state what order is sought and,
briefly, why. -/
structure NoticeContents where
  orderSought : Bool
  briefReasons : Bool

def NoticeContents.complete (c : NoticeContents) : Bool := c.orderSought && c.briefReasons

/-! ## r 23.7: service of the application notice -/

/-- r 23.7(1)(b): the notice period in days: 3, unless a rule, practice
direction or court order states a different time limit. -/
def noticeDays (different : Option Nat) : Nat := different.getD 3

/-- r 23.7(1)(b): service on day `served` is in time for the court to deal
with the application on day `hearing`.

Modelling choice: `served` is the day on which the notice is deemed served
(r 6.26), and the period is counted under r 2.8 as "at least n days before"
the day the court deals with the application. -/
abbrev servedInTime (cal : Calendar) (different : Option Nat) (hearing served : Date) : Prop :=
  atLeastDaysBefore cal (noticeDays different) hearing served

/-- r 23.7(1)–(4): whether the court may hear the application on the notice
given: either it was given in time, or a notice was served and the court
directs under r 23.7(4) that sufficient notice was given. -/
abbrev mayHearOnNotice (cal : Calendar) (different : Option Nat) (hearing : Date)
    (served : Option Date) (courtDirectsSufficient : Bool) : Prop :=
  ∃ d, served = some d ∧ (servedInTime cal different hearing d ∨ courtDirectsSufficient = true)

/-- r 23.7(1)(b) with r 2.8(4): a notice served on the latest day given by
`Part02.lastDayBefore` is in time. -/
theorem lastDay_satisfies_23_7 (cal : Calendar) (hearing d : Date)
    (h : lastDayBefore cal 3 hearing = some d) (hd : 0 < d.num) :
    servedInTime cal none hearing d :=
  lastDayBefore_sound cal (by decide) hearing d h hd

/-- … and so is a notice served on any earlier day. -/
theorem on_or_before_lastDay_satisfies_23_7 (cal : Calendar) (hearing d d' : Date)
    (h : lastDayBefore cal 3 hearing = some d) (hd : 0 < d.num) (hle : d'.num ≤ d.num) :
    servedInTime cal none hearing d' :=
  atLeastDaysBefore_of_le cal 3 hearing d d' (lastDay_satisfies_23_7 cal hearing d h hd) hle

/-- The same holds for any different notice period set under r 23.7(1)(b). -/
theorem lastDay_satisfies_different_period (cal : Calendar) (k : Nat) (hk : 1 ≤ k)
    (hearing d : Date) (h : lastDayBefore cal k hearing = some d) (hd : 0 < d.num) :
    servedInTime cal (some k) hearing d :=
  lastDayBefore_sound cal hk hearing d h hd

/-- Notice served on the day of the hearing is never in time under r 23.7(1)(b). -/
theorem same_day_never_in_time (cal : Calendar) (o : Option Nat) (d : Date) :
    ¬ servedInTime cal o d d := by
  intro ⟨h, _⟩; omega

/-- Without an r 23.7(4) direction, short notice means the court cannot hear
the application on that notice. -/
theorem short_notice_needs_direction (cal : Calendar) (o : Option Nat) (hearing d : Date)
    (h : ¬ servedInTime cal o hearing d) : ¬ mayHearOnNotice cal o hearing (some d) false := by
  rintro ⟨d', hd, h' | h'⟩
  · cases hd; exact h h'
  · cases h'

/-- r 23.7(2), (3), (5): documents to accompany or be filed with the notice. -/
structure ServicePack where
  /-- (2) a copy of the application notice is to be served by the court. -/
  servedByCourt : Bool
  /-- (2), (3)(a) there is supporting written evidence. Both paragraphs
  require a copy of "any" supporting written evidence, so they require
  nothing where there is none. -/
  hasSupportingEvidence : Bool
  /-- (2) supporting evidence filed with the notice, when the court serves. -/
  evidenceFiledWithNotice : Bool
  /-- (3)(a) supporting evidence served with the notice. -/
  evidenceServed : Bool
  /-- (3)(b) the applicant has attached a draft order to the application. -/
  hasDraftOrder : Bool
  /-- (3)(b) a copy of the draft order accompanies the served notice. -/
  draftOrderServed : Bool
  /-- (5)(a) the evidence has already been filed. -/
  evidenceAlreadyFiled : Bool
  /-- (5)(b) the evidence has already been served on this party. -/
  evidenceAlreadyServed : Bool

/-- r 23.7(2), (3), (5): where there is supporting written evidence, a copy is
filed with the notice if the court is to serve it (unless already filed) and
a copy accompanies the served notice (unless already served on that party);
a copy of any draft order attached to the application accompanies the served
notice. -/
def ServicePack.complies (s : ServicePack) : Bool :=
  (!s.hasSupportingEvidence ||
      ((!s.servedByCourt || s.evidenceAlreadyFiled || s.evidenceFiledWithNotice)
        && (s.evidenceAlreadyServed || s.evidenceServed)))
    && (!s.hasDraftOrder || s.draftOrderServed)

/-- r 23.7(2)–(3): an application with no supporting written evidence and no
draft order needs nothing to accompany the notice. -/
example : (ServicePack.mk false false false false false false false false).complies = true := by
  decide

/-- r 23.7(3)(a): where there is supporting written evidence that has not
been served on the party, the served notice must be accompanied by a copy. -/
example : (ServicePack.mk false true false false false false false false).complies = false := by
  decide

/-! ## r 23.8: applications dealt with without a hearing -/

/-- r 23.8(1): the ground on which the court dealt with an application
without a hearing. -/
inductive PaperGround
  /-- (a) the parties agree the terms of the order. -/
  | agreedTerms
  /-- (b) the parties agree to dispense with a hearing. -/
  | agreedNoHearing
  /-- (c) the court does not consider a hearing appropriate. -/
  | hearingInappropriate
  deriving DecidableEq, Repr

/-- r 23.8(1): the power to deal without a hearing exists if any ground is
present. -/
def mayDealWithoutHearing (agreeTerms agreeNoHearing hearingInappropriate : Bool) : Bool :=
  agreeTerms || agreeNoHearing || hearingInappropriate

/-- An order made without a hearing. -/
structure PaperOrder where
  ground : PaperGround
  /-- (3) the parties affected had no opportunity to make representations
  on the substance. -/
  noOpportunityForRepresentations : Bool
  /-- (3)(a) the end of any period the court specified. -/
  specifiedPeriodEnds : Option Date
  /-- The day the order was served on the party who wants to apply. -/
  servedOn : Date
  /-- (3)(c) -/
  statesRightToApply : Bool
  /-- (4) the court decided and stated in an order that the original
  application was totally without merit. -/
  statedTotallyWithoutMerit : Bool

namespace PaperOrder

/-- r 23.8(3): the right to apply to set aside, vary or stay arises when the
order was made under (1)(c) without an opportunity for representations.

Source check: the model follows the r 23.8(3) opening words as substituted
by S.I. 2025/106 r 6 (6 April 2025). -/
def reconsiderationRight (o : PaperOrder) : Bool :=
  o.ground == .hearingInappropriate && o.noOpportunityForRepresentations

/-- r 23.8(3)(a)–(b): the last day for that application: the period
specified, otherwise 7 days after service of the order (every day counting,
r 2.8(4) not applying to periods over 5 days). -/
def reconsiderationDeadline (o : PaperOrder) : Date :=
  o.specifiedPeriodEnds.getD (o.servedOn + 7)

/-- r 23.8(3)(c): the order must state the right. -/
def formValid (o : PaperOrder) : Bool := !o.reconsiderationRight || o.statesRightToApply

/-- r 23.8(4)–(5): the reconsideration application is heard orally unless
the court has stated that the original application was totally without
merit.

Source check: r 23.8(4)–(5) as amended by S.I. 2026/817 r 8 (words "under
paragraph (1)" inserted, 1 October 2026) refer expressly to the application
under paragraph (1), i.e. the original application; the model reads them
that way. -/
def oralHearing (o : PaperOrder) : Bool := !o.statedTotallyWithoutMerit

/-- r 23.8(2): where the parties agreed to dispense with a hearing, a party
needs the court's permission to apply to set aside, vary or stay the order. -/
def permissionNeededToChallenge (o : PaperOrder) : Bool := o.ground == .agreedNoHearing

end PaperOrder

/-- r 23.8(3)(b) read with r 2.8: the default deadline, served day + 7, is
exactly "within 7 days after" service. -/
theorem reconsideration_deadline_is_7_days (cal : Calendar) (o : PaperOrder)
    (hs : o.specifiedPeriodEnds = none) (d : Date) (hd : o.servedOn.num ≤ d.num) :
    d.num ≤ o.reconsiderationDeadline.num ↔ withinDaysAfter cal 7 o.servedOn d := by
  rw [withinDaysAfter_long cal (by decide)]
  simp [PaperOrder.reconsiderationDeadline, hs]; omega

/-- r 23.8(2)–(3): an order made by agreement to dispense with a hearing
carries no r 23.8(3) right; challenging it needs permission. -/
theorem agreed_no_hearing_no_right (o : PaperOrder) (h : o.ground = .agreedNoHearing) :
    o.reconsiderationRight = false ∧ o.permissionNeededToChallenge = true := by
  simp [PaperOrder.reconsiderationRight, PaperOrder.permissionNeededToChallenge, h]

/-! ## rr 23.9–23.10: orders made without notice -/

/-- r 23.9: an order disposing of an application the court permitted to be
made without service of the notice. -/
structure WithoutNoticeOrder where
  /-- (2) the court has made an order (granting or dismissing). -/
  orderMade : Bool
  /-- (2) the court has ordered otherwise as to service. -/
  courtOrdersOtherwise : Bool
  /-- (2) notice and evidence served with the order on each person against
  whom the order was made or sought. -/
  noticeAndEvidenceServed : Bool
  /-- (3) the order contains a statement of the right to apply to set aside
  or vary it under r 23.10. -/
  statesRightUnder23_10 : Bool

/-- r 23.9(2)–(3): both duties attach to an order. Where the court makes
one, the application notice and any supporting evidence are served with it
unless the court orders otherwise, and the order states the r 23.10 right.
The exception "unless the court orders otherwise" is in paragraph (2) only,
so it does not remove the paragraph (3) statement. -/
def WithoutNoticeOrder.complies (o : WithoutNoticeOrder) : Bool :=
  !o.orderMade ||
    ((o.courtOrdersOtherwise || o.noticeAndEvidenceServed) && o.statesRightUnder23_10)

/-- r 23.9(3): a direction dispensing with service under paragraph (2) does
not dispense with the statement of the r 23.10 right. -/
example : (WithoutNoticeOrder.mk true true false false).complies = false := by decide

/-- An application to set aside or vary under r 23.10. -/
structure SetAsideApplication where
  /-- (1) the applicant was served with the application notice before the
  order was made. -/
  servedWithNoticeBeforeOrder : Bool
  /-- (2) the day the order was served on the applicant. -/
  orderServedOn : Date
  /-- (2) a different period directed by the court, as its last day. -/
  directedDeadline : Option Date
  /-- r 23.5: the day the court receives the application notice. -/
  receivedOn : Date

namespace SetAsideApplication

/-- r 23.10(1): only a person not served with the notice before the order may
apply. -/
def hasRight (a : SetAsideApplication) : Bool := !a.servedWithNoticeBeforeOrder

/-- r 23.10(2): the last day, 7 days after service of the order unless the
court directs otherwise. -/
def deadline (a : SetAsideApplication) : Date := a.directedDeadline.getD (a.orderServedOn + 7)

/-- r 23.10(2) with r 23.5 and r 2.8(5): the application is in time if the
court receives the notice by the deadline, or on the next day the court
office is open if it is closed on the last day.

Modelling choice: an application received before the order is formally
served on the applicant is treated as in time (it is not *after* the
period). -/
abbrev inTime (isOpen : Date → Bool) (a : SetAsideApplication) : Prop :=
  a.hasRight = true ∧ inTimeAtCourtOffice isOpen a.deadline a.receivedOn

end SetAsideApplication

/-- r 23.10(1): someone served with the application notice before the order
was made can never use r 23.10. -/
theorem served_party_no_23_10 (isOpen : Date → Bool) (a : SetAsideApplication)
    (h : a.servedWithNoticeBeforeOrder = true) : ¬ a.inTime isOpen := by
  rintro ⟨h', -⟩; simp [SetAsideApplication.hasRight, h] at h'

/-- r 23.10(2): an application received within 7 days after service of the
order (absent a contrary direction) is always in time. -/
theorem within_7_days_in_time (isOpen : Date → Bool) (a : SetAsideApplication)
    (hr : a.hasRight = true) (hd : a.directedDeadline = none)
    (h : a.receivedOn.num ≤ a.orderServedOn.num + 7) : a.inTime isOpen := by
  refine ⟨hr, Or.inl ?_⟩
  simp [SetAsideApplication.deadline, hd]; exact h

/-- The default r 23.10(2) deadline is exactly r 2.8 "within 7 days after". -/
theorem set_aside_deadline_is_7_days (cal : Calendar) (a : SetAsideApplication)
    (hd : a.directedDeadline = none) (d : Date) (hle : a.orderServedOn.num ≤ d.num) :
    d.num ≤ a.deadline.num ↔ withinDaysAfter cal 7 a.orderServedOn d := by
  rw [withinDaysAfter_long cal (by decide)]
  simp [SetAsideApplication.deadline, hd]; omega

/-! ## r 23.11: absence of a party -/

/-- r 23.11(1): the court may proceed in the absence of an applicant or
respondent who fails to attend. -/
def mayProceedInAbsence (someoneFailedToAttend : Bool) : Bool := someoneFailedToAttend

/-- r 23.11(2): the court may re-list (on application or of its own
initiative) where someone failed to attend and an order was made. -/
def mayRelist (someoneFailedToAttend orderMade : Bool) : Bool :=
  someoneFailedToAttend && orderMade

/-! ## r 23.12: applications totally without merit -/

/-- An order on an application (including for permission to appeal or to
apply for judicial review). -/
structure ApplicationOrder where
  dismissed : Bool
  courtConsidersTotallyWithoutMerit : Bool
  /-- (a) the order records that fact. -/
  recordsTWM : Bool
  /-- (b) the court considered, at the same time, a civil restraint order. -/
  consideredCRO : Bool

/-- r 23.12: the duties arise only on dismissal with a TWM finding. -/
def ApplicationOrder.complies (o : ApplicationOrder) : Bool :=
  !(o.dismissed && o.courtConsidersTotallyWithoutMerit) || (o.recordsTWM && o.consideredCRO)

/-- An order dismissing an application as totally without merit must record
it and the court must consider a civil restraint order. -/
theorem twm_duties (o : ApplicationOrder) (hd : o.dismissed = true)
    (ht : o.courtConsidersTotallyWithoutMerit = true) (h : o.complies = true) :
    o.recordsTWM = true ∧ o.consideredCRO = true := by
  simpa [ApplicationOrder.complies, hd, ht] using h

/-- No r 23.12 duty arises where the application is granted. -/
theorem granted_no_twm_duty (o : ApplicationOrder) (hd : o.dismissed = false) :
    o.complies = true := by
  simp [ApplicationOrder.complies, hd]

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- r 2.8(4) gives the example of an application to be heard on Monday
20 October, for which the last date for service is Tuesday 14 October. The
rule names no year. 20 October 2014 was a Monday. -/
example : lastDayBefore ew 3 (ymd 2014 10 20) = some (ymd 2014 10 14) := by decide
example : servedInTime ew none (ymd 2014 10 20) (ymd 2014 10 14) := by decide
example : ¬ servedInTime ew none (ymd 2014 10 20) (ymd 2014 10 15) := by decide

/-- r 2.8(3) gives the example of an application listed to be heard on Friday
20 October, for which the last date for service is Monday 16 October.
20 October 2017 was a Friday. -/
example : lastDayBefore ew 3 (ymd 2017 10 20) = some (ymd 2017 10 16) := by decide

/-- For a hearing on Tuesday 22 April 2025, Good Friday (18 April), the
weekend and Easter Monday (21 April) do not count, so the last day is Monday
14 April. -/
example : lastDayBefore ew 3 (ymd 2025 4 22) = some (ymd 2025 4 14) := by decide
example : ¬ servedInTime ew none (ymd 2025 4 22) (ymd 2025 4 15) := by decide

/-- For a hearing on Tuesday 6 January 2026, the weekend and New Year's Day
do not count, so the last day is Tuesday 30 December 2025. -/
example : lastDayBefore ew 3 (ymd 2026 1 6) = some (ymd 2025 12 30) := by decide
example : ¬ servedInTime ew none (ymd 2026 1 6) (ymd 2025 12 31) := by decide

/-- Where a court order requires 7 days' notice, every day counts. For a
hearing on Monday 15 June 2026, the last day is Sunday 7 June. -/
example : lastDayBefore ew 7 (ymd 2026 6 15) = some (ymd 2026 6 7) := by decide

/-- A without-notice order is served on Friday 19 December 2025, and the
r 23.10(2) period ends on Friday 26 December (Boxing Day). Taking the court office to be
open on business days only, r 2.8(5) lets an application received on Monday
29 December count; one received on Tuesday 30 December is late. -/
def boxingDayOrder (received : Date) : SetAsideApplication :=
  ⟨false, ymd 2025 12 19, none, received⟩

example : (boxingDayOrder (ymd 2025 12 29)).deadline = ymd 2025 12 26 := by decide
example : (boxingDayOrder (ymd 2025 12 29)).inTime ew.isBusinessDay := by decide
example : ¬ (boxingDayOrder (ymd 2025 12 30)).inTime ew.isBusinessDay := by decide

end Part23
end CPR
