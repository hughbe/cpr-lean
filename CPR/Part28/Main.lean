import CPR.Part03.Main
import CPR.Part26.Main

/-!
# CPR Part 28: The Fast Track and the Intermediate Track

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/28>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part28>
(page "Updated: Thursday, 2 May 2024"). The 30-week standard period and the
typical fast track timetable are not in the rules; they come from Practice
Direction 28 (paras 3.11, 9.5, 10.1; page "Updated: Thursday, 28 March 2024")
and are modelled in a separate, clearly marked section because r 28.2(1) (a
"timetable for the steps to be taken") cannot be given numbers without them.

Tracks: this file uses `CPR.Track` (the four tracks of r 26.1(2)). The
r 26.9(6) fast track limits that the note to r 28.7(1) cross-refers to are
`Part26.TrialEstimate.fastCriteria` (`CPR.Part26.Main`).

| Rule | Subject | Status |
|---|---|---|
| r 28.1 | Scope; the four Sections | formalised (which Sections apply to which case) |
| r 28.2 | General provisions: directions, timetable, disclosure, trial date or ≤ 3-week period | formalised |
| r 28.3 | Variation of case management timetable | formalised: protected dates (1)(a)–(e); agreed variations barred where they would require varying a protected date (2); linked to r 2.11 and r 3.8(4) |
| r 28.4 | Pre-trial check list | formalised: (1) when sent, (2) ≤ 8 weeks before trial, (3) unless order and 7-day strike out, (4) when the court may give directions |
| r 28.5 | Fixing or confirming the trial date; directions | formalised: (1) duties, (2) ≥ 3 weeks' notice unless exceptional |
| r 28.6 | Conduct of trial | structural |
| r 28.7 | Fast track directions | formalised: (1) matters, with the r 26.9(6) limits from Part 26; (2) form is structural |
| r 28.8 | Fast track costs | formalised (Part 45 Sections VI and IX) |
| r 28.9 | NIHL directions | structural (published form) |
| r 28.10 | NIHL preliminary trial on limitation | formalised: (1) power, (2) DQ duty, (3) stay of other defendants |
| r 28.11 | NIHL costs | formalised (Part 45 Sections VIII and IX) |
| r 28.12 | Intermediate track CMC and pre-trial review | structural |
| r 28.13 | Agreement of directions (7 days before CMC; vacation) | formalised |
| r 28.14 | Intermediate track directions | formalised: (1) matters, (2) one oral expert per party (two if justified) and 3-day trial, (3)(b) 30 pages, (3)(c) 20-page expert report with excluded material; (3)(a) omitted on the page |
| r 28.15 | Intermediate track costs | formalised (Part 45 Sections VII and IX) |

Counts (15 rules): formalised 12, partial 0, structural 3 (rr 28.6, 28.9,
28.12), omitted/revoked 0. Within formalised rules, r 28.7(2) is structural
and r 28.14(3)(a) was omitted by S.I. 2024/839.

## Source check

The legislation.gov.uk text,
<https://www.legislation.gov.uk/uksi/1998/3132/part/28>, is up to date with all
changes in force on or before 14 December 2026 (the "outstanding changes"
box lists only r 77.1A(c) and r 77.2A, S.I. 2026/97, outside Part 28).
The two sites do not differ in substance. The Part as substituted from 1.10.2023 by
S.I. 2023/572 (fast track and intermediate track), with the S.I. 2024/106
changes (r 28.2(2)–(4) renumbering, "may" in r 28.12, r 28.14(3)(c)) and the
S.I. 2024/839 changes (ADR in rr 28.7(1)(d) and 28.14(1)(f); r 28.14(3)(a)
omitted) is on both pages and is modelled. The note to r 28.7(1)
("Rule 26.9(6) deals with limitations in relation to expert evidence and the
likely length of trial in fast track cases") is unchanged; r 26.9(6) itself
(one-day trial; one expert per party per field; two fields) is modelled in
Part 26.

* [QA b3-part28] justice.gov.uk prints the number of r 28.2(2) as "2)" and
  r 28.14(3)(a) as "(a)Omitted"; legislation.gov.uk prints "(2)" and shows
  r 28.14(3)(a) as a dotted line.
-/

namespace CPR
namespace Part28

open Date Part02 Part03

/-! ## r 28.1: scope -/

/-- The four Sections of Part 28 (r 28.1). -/
inductive Section
  /-- Section I: general provisions for both tracks. -/
  | general
  /-- Section II: fast track other than noise induced hearing loss. -/
  | fastTrack
  /-- Section III: fast track noise induced hearing loss (NIHL) claims. -/
  | nihl
  /-- Section IV: intermediate track. -/
  | intermediate
  deriving DecidableEq, Repr

/-- r 28.1: the Sections of Part 28 that govern a case on track `t`
(`isNIHL` marks a noise induced hearing loss claim). Small claims and
multi-track cases are outside Part 28 (Parts 27 and 29). -/
def sectionsFor (t : Track) (isNIHL : Bool) : List Section :=
  match t with
  | .fast => if isNIHL then [.general, .nihl] else [.general, .fastTrack]
  | .intermediate => [.general, .intermediate]
  | _ => []

/-- Part 28 governs a case iff it is on the fast or intermediate track. -/
abbrev partApplies (t : Track) : Prop := t = .fast ∨ t = .intermediate

theorem sectionsFor_ne_nil_iff (t : Track) (b : Bool) :
    sectionsFor t b ≠ [] ↔ partApplies t := by
  cases t <;> cases b <;> simp [sectionsFor, partApplies]

/-- Whenever Part 28 applies, Section I applies. -/
theorem general_always (t : Track) (b : Bool) (h : partApplies t) :
    Section.general ∈ sectionsFor t b := by
  rcases h with rfl | rfl <;> cases b <;> simp [sectionsFor]

/-- Sections II and III never apply together. -/
theorem fast_and_nihl_exclusive (t : Track) (b : Bool) :
    ¬ (Section.fastTrack ∈ sectionsFor t b ∧ Section.nihl ∈ sectionsFor t b) := by
  cases t <;> cases b <;> simp [sectionsFor]

/-! ## r 28.2: directions and the trial date or period -/

/-- What the court does on allocation (r 28.2(2)–(3)). -/
inductive AllocationStep
  | giveDirections
  | fixCMC
  deriving DecidableEq, Repr

/-- r 28.2(2)–(3): the permitted steps on allocation. On the fast track the
court *must* give directions unless it considers a CMC necessary; on the
intermediate track it may do either (r 28.12 for the CMC). -/
abbrev allocationStepPermitted (t : Track) (cmcNecessary : Bool) (s : AllocationStep) : Prop :=
  match t with
  | .fast => s = .giveDirections ∨ (cmcNecessary = true ∧ s = .fixCMC)
  | .intermediate => True
  | _ => False

/-- On the fast track a CMC can be fixed instead of directions only if it is
considered necessary. -/
theorem fast_cmc_needs_necessity (s : AllocationStep) (h : s = .fixCMC)
    (hp : allocationStepPermitted .fast false s) : False := by
  subst h; simp [allocationStepPermitted] at hp

/-- r 28.2(4)(b): the trial is fixed either for a date or for a period. -/
inductive TrialFixing
  | date (d : Date)
  /-- A period from `start` to `finish` inclusive. -/
  | period (start finish : Date)
  deriving DecidableEq, Repr

namespace TrialFixing

/-- First day on which the trial may take place. -/
def start : TrialFixing → Date
  | date d => d
  | period s _ => s

/-- Last day on which the trial may begin. -/
def finish : TrialFixing → Date
  | date d => d
  | period _ f => f

/-- r 28.2(4)(b)(ii): a trial period must not exceed 3 weeks.

Modelling choice: "a period, not exceeding 3 weeks" is read as a window of
at most 21 calendar days counting both ends, so `finish ≤ start + 20`. -/
abbrev valid (t : TrialFixing) : Prop :=
  t.start.num ≤ t.finish.num ∧ t.finish.num ≤ t.start.num + 20

/-- The trial takes place within the fixing. -/
abbrev contains (t : TrialFixing) (d : Date) : Prop :=
  t.start.num ≤ d.num ∧ d.num ≤ t.finish.num

theorem date_valid (d : Date) : (date d).valid := by
  simp [valid, start, finish]

end TrialFixing

/-- r 28.2(1), (4): directions given by the court. -/
structure Directions where
  /-- r 28.2(1): a timetable for the steps between directions and trial. -/
  timetableSet : Bool
  /-- r 28.2(4)(a): an order for disclosure. -/
  disclosureOrder : Bool
  /-- r 28.2(4)(b): the trial date or period. -/
  trial : TrialFixing

/-- r 28.2(1), (4): directions comply with Section I. -/
abbrev Directions.compliant (d : Directions) : Prop :=
  d.timetableSet = true ∧ d.disclosureOrder = true ∧ d.trial.valid

/-! ## r 28.3: variation of the case management timetable

r 28.3(1): a party must apply to the court to vary any date the court has
fixed for (a) a CMC, (b) a pre-trial review, (c) filing the pre-trial check
list, (d) the trial or (e) the trial period. r 28.3(2): any date set by
the court or the Rules for doing any act may not be varied by the parties if
the variation would make it necessary to vary any of those dates. The note
to r 28.3 points to r 2.11, which otherwise allows variation by written
agreement.
-/

/-- The five protected dates of r 28.3(1). -/
inductive ProtectedEvent
  | cmc               -- (a)
  | pretrialReview    -- (b)
  | checklistReturn   -- (c)
  | trial             -- (d)
  | trialPeriod       -- (e) (its first day)
  deriving DecidableEq, Repr

namespace ProtectedEvent

def all : List ProtectedEvent := [cmc, pretrialReview, checklistReturn, trial, trialPeriod]

theorem mem_all (e : ProtectedEvent) : e ∈ all := by cases e <;> decide

/-- The protected events that are hearings (used to link with r 3.8(4)). -/
def isHearing : ProtectedEvent → Bool
  | checklistReturn => false
  | _ => true

end ProtectedEvent

/-- The dates the court has fixed for the protected events (`none` if not
fixed in this case). -/
structure Timetable where
  cmc : Option Date
  pretrialReview : Option Date
  checklistReturn : Option Date
  trial : Option Date
  trialPeriod : Option Date

def Timetable.get (tt : Timetable) : ProtectedEvent → Option Date
  | .cmc => tt.cmc
  | .pretrialReview => tt.pretrialReview
  | .checklistReturn => tt.checklistReturn
  | .trial => tt.trial
  | .trialPeriod => tt.trialPeriod

/-- Any other step in the timetable: a date "set by the court or these Rules
for doing any act" (r 28.3(2)). -/
structure Step where
  /-- The date currently fixed for the step. -/
  date : Date
  /-- Its status under r 2.11 (source, and whether the Rules or the court
  have provided otherwise). -/
  limit : TimeLimit
  /-- Ordering constraints from the timetable: `(e, g)` means the step must be
  done at least `g` days before protected event `e` (so `g = 1` means
  "before", `g = 0` "on or before").

  Modelling choice: "would make it necessary to vary" a protected date is
  modelled as breaking one of these ordering constraints. The constraints
  themselves are facts of the particular timetable (e.g. a direction that
  expert reports be exchanged 4 weeks before the check list date). -/
  mustPrecede : List (ProtectedEvent × Nat)

/-- Moving the step to `d` breaks constraint `c` (only if the protected
event has a date). -/
def breaches (tt : Timetable) (d : Date) (c : ProtectedEvent × Nat) : Bool :=
  match tt.get c.1 with
  | some pd => decide (pd.num < d.num + c.2)
  | none => false

/-- r 28.3(2): moving step `s` to `d` would make it necessary to vary a
protected date. -/
def requiresProtectedChange (tt : Timetable) (s : Step) (d : Date) : Bool :=
  s.mustPrecede.any (breaches tt d)

/-- Moving step `s` to `d` would make it necessary to vary a protected
*hearing* date (CMC, pre-trial review, trial, trial period). -/
def hearingAtRisk (tt : Timetable) (s : Step) (d : Date) : Bool :=
  s.mustPrecede.any (fun c => c.1.isHearing && breaches tt d c)

/-- What the parties propose to vary. -/
inductive Target
  | protectedDate (e : ProtectedEvent)
  | step (s : Step)

/-- A variation agreed between the parties. -/
structure AgreedVariation where
  target : Target
  newDate : Date
  inWriting : Bool

/-- r 28.3 with r 2.11: when an agreed variation is effective without an
application to the court. A protected date can never be varied by agreement
(r 28.3(1)); another date can, if r 2.11 allows it (written agreement, the
limit is variable) and the variation does not make it necessary to vary a
protected date (r 28.3(2)). -/
abbrev AgreedVariation.permitted (tt : Timetable) (v : AgreedVariation) : Prop :=
  match v.target with
  | .protectedDate _ => False
  | .step s =>
    v.inWriting = true ∧ s.limit.variableByAgreement = true ∧
      requiresProtectedChange tt s v.newDate = false

instance (tt : Timetable) (v : AgreedVariation) : Decidable (v.permitted tt) := by
  unfold AgreedVariation.permitted
  cases v.target <;> infer_instance

/-- r 28.3(1): the parties can never vary a protected date by agreement. -/
theorem protected_needs_application (tt : Timetable) (e : ProtectedEvent) (d : Date) (w : Bool) :
    ¬ (AgreedVariation.mk (.protectedDate e) d w).permitted tt := by
  simp [AgreedVariation.permitted]

/-- The main consequence of r 28.3(2): the parties cannot by agreement
vary a date if that would make it necessary to vary the trial date. -/
theorem cannot_agree_if_trial_must_move (tt : Timetable) (s : Step) (d td : Date) (g : Nat)
    (w : Bool) (hc : (ProtectedEvent.trial, g) ∈ s.mustPrecede) (ht : tt.trial = some td)
    (hb : td.num < d.num + g) :
    ¬ (AgreedVariation.mk (.step s) d w).permitted tt := by
  simp only [AgreedVariation.permitted]
  rintro ⟨-, -, h⟩
  have : requiresProtectedChange tt s d = true := by
    unfold requiresProtectedChange
    rw [List.any_eq_true]
    exact ⟨_, hc, by simp [breaches, Timetable.get, ht, hb]⟩
  rw [h] at this; cases this

/-- Characterisation: an agreed variation of a non-protected step is
effective iff it is in writing, r 2.11 permits it, and it breaks no ordering
constraint against a protected date. -/
theorem step_permitted_iff (tt : Timetable) (s : Step) (d : Date) (w : Bool) :
    (AgreedVariation.mk (.step s) d w).permitted tt ↔
      w = true ∧ s.limit.variableByAgreement = true ∧
        ∀ c ∈ s.mustPrecede, breaches tt d c = false := by
  simp only [AgreedVariation.permitted, requiresProtectedChange, List.any_eq_false,
    Bool.not_eq_true]

theorem breaches_mono (tt : Timetable) (c : ProtectedEvent × Nat) {d d' : Date}
    (hle : d.num ≤ d'.num) (h : breaches tt d c = true) : breaches tt d' c = true := by
  unfold breaches at *
  cases hg : tt.get c.1 with
  | none => rw [hg] at h; cases h
  | some pd =>
    rw [hg] at h
    simp only [decide_eq_true_eq] at *
    omega

/-- Bringing a step forward never makes it necessary to vary a protected
date, if the current date did not. -/
theorem earlier_never_requires (tt : Timetable) (s : Step) {d : Date}
    (h0 : requiresProtectedChange tt s s.date = false) (hle : d.num ≤ s.date.num) :
    requiresProtectedChange tt s d = false := by
  unfold requiresProtectedChange at *
  rw [List.any_eq_false] at *
  intro c hc hb
  exact h0 c hc (breaches_mono tt c hle (by simpa using hb))

/-- r 28.3 is narrower than r 2.11 alone: a written agreement to vary a
court-ordered step that r 2.11 would allow is still ineffective if it pushes
the step past the trial date. -/
theorem r283_narrower_than_r211 :
    ∃ (tt : Timetable) (s : Step) (d : Date),
      s.limit.variableByAgreement = true ∧
        ¬ (AgreedVariation.mk (.step s) d true).permitted tt :=
  ⟨⟨none, none, none, some (Date.ofYMD 2026 6 1), none⟩,
   ⟨Date.ofYMD 2026 4 1, ⟨.courtOrder, false, false⟩, [(.trial, 1)]⟩,
   Date.ofYMD 2026 6 1, by decide, by decide⟩

/-- The explanatory note to r 2.11 (Part 2) names r 28.3 among the rules
that provide otherwise; the Part 2 model records this. -/
theorem r283_listed_in_r211_note :
    (TimeLimit.mk (.rule "28.3") false false).variableByAgreement = false := by decide

theorem hearingAtRisk_requires (tt : Timetable) (s : Step) (d : Date)
    (h : hearingAtRisk tt s d = true) : requiresProtectedChange tt s d = true := by
  unfold hearingAtRisk requiresProtectedChange at *
  rw [List.any_eq_true] at *
  obtain ⟨c, hc, hb⟩ := h
  exact ⟨c, hc, by simp at hb; exact hb.2⟩

/-- The same agreed variation viewed as an r 3.8(4) agreed extension (for
a step backed by a sanction). It puts a hearing at risk exactly when it
would require a protected hearing date to move.

Modelling choice: r 3.8(4)'s "put at risk any hearing date" is identified
with making it necessary to vary a protected hearing date under r 28.3. -/
def asAgreedExtension (tt : Timetable) (s : Step) (d agreedOn : Date) (w : Bool) :
    Part03.AgreedExtension :=
  ⟨s.date, d, agreedOn, w, hearingAtRisk tt s d, false⟩

/-- Where a step carries a sanction, r 3.8(4) bars the same agreements that
r 28.3(2) bars on the ground of a hearing date: both routes fail. -/
theorem r38_and_r283_agree (tt : Timetable) (s : Step) (d agreedOn : Date) (w : Bool)
    (h : hearingAtRisk tt s d = true) :
    ¬ (asAgreedExtension tt s d agreedOn w).effective ∧
      ¬ (AgreedVariation.mk (.step s) d w).permitted tt := by
  refine ⟨AgreedExtension.hearing_risk_bars _ h, ?_⟩
  rw [step_permitted_iff]
  rintro ⟨-, -, hall⟩
  have := hearingAtRisk_requires tt s d h
  unfold requiresProtectedChange at this
  rw [List.any_eq_true] at this
  obtain ⟨c, hc, hb⟩ := this
  rw [hall c hc] at hb; cases hb

/-- Example: trial fixed for Monday 1 June 2026; witness statements due
Wednesday 1 April 2026 must be exchanged at least 28 days before trial. A
written agreement moving them to Friday 1 May is effective; one moving them to
Friday 8 May is not (only 24 days before trial). -/
example :
    let tt : Timetable := ⟨none, none, none, some (Date.ofYMD 2026 6 1), none⟩
    let s : Step := ⟨Date.ofYMD 2026 4 1, ⟨.courtOrder, false, false⟩, [(.trial, 28)]⟩
    (AgreedVariation.mk (.step s) (Date.ofYMD 2026 5 1) true).permitted tt ∧
      ¬ (AgreedVariation.mk (.step s) (Date.ofYMD 2026 5 8) true).permitted tt := by
  decide

/-! ## r 28.4: pre-trial check list -/

/-- r 28.4(1): the court sends a check list unless it considers the claim can
proceed to trial without one. -/
def mustSendChecklist (canProceedWithout : Bool) : Bool := !canProceedWithout

/-- r 28.4(2): the date for filing the check list is not more than 8 weeks
before the trial date or the start of the trial period.

Modelling choice: weeks are not "a number of days" within r 2.8(2), so
8 weeks is read as 56 calendar days by plain subtraction. -/
abbrev checklistDateOk (filing : Date) (trial : TrialFixing) : Prop :=
  trial.start.num ≤ filing.num + 56

/-- r 28.4(2) with r 28.2(4)(b)(ii): the trial never begins more than
8 weeks and 20 days after the check list filing date. -/
theorem trial_within_76_days_of_checklist (filing d : Date) (t : TrialFixing)
    (h : checklistDateOk filing t) (hv : t.valid) (hd : t.contains d) :
    d.num ≤ filing.num + 76 := by
  simp only [checklistDateOk, TrialFixing.valid, TrialFixing.contains] at *; omega

/-- r 28.4(3)–(4): the state of the check lists after the filing date. -/
structure ChecklistState where
  /-- For each party, whether it filed a completed check list by the date. -/
  filed : List Bool
  /-- r 28.4(4)(b): a party has not given all the information requested. -/
  informationMissing : Bool
  /-- r 28.4(4)(c): the court considers a hearing necessary to decide what
  directions to give. -/
  hearingNecessary : Bool

/-- r 28.4(3): no party has filed, so the court must make an "unless" order. -/
abbrev ChecklistState.noneFiled (c : ChecklistState) : Prop := c.filed.any id = false

/-- r 28.4(4): when the court may give such directions as it thinks
appropriate. -/
abbrev ChecklistState.mayGiveDirections (c : ChecklistState) : Prop :=
  (c.filed.any id = true ∧ c.filed.any (!·) = true) ∨
    c.informationMissing = true ∨ c.hearingNecessary = true

/-- Where every party filed a complete check list and no hearing is needed,
the r 28.4(4) power is not engaged (r 28.5 applies instead). -/
theorem all_filed_no_r284_4 (c : ChecklistState) (hall : ∀ b ∈ c.filed, b = true)
    (hi : c.informationMissing = false) (hh : c.hearingNecessary = false) :
    ¬ c.mayGiveDirections := by
  rintro (⟨-, h⟩ | h | h)
  · rw [List.any_eq_true] at h
    obtain ⟨b, hb, hb'⟩ := h
    rw [hall b hb] at hb'; cases hb'
  · rw [hi] at h; cases h
  · rw [hh] at h; cases h

/-- r 28.4(3): the unless order and its consequence. -/
structure UnlessOrder where
  /-- Date of service of the order. -/
  servedOn : Date
  /-- When (if at all) a completed check list was then filed. -/
  filedOn : Option Date

/-- r 28.4(3): claim, defence and any counterclaim stand struck out without
further order unless a completed check list is filed within 7 days of
service of the order. -/
abbrev UnlessOrder.struckOut (cal : Calendar) (u : UnlessOrder) : Prop :=
  ¬ doneWithin cal 7 u.servedOn u.filedOn

/-- Filing on or before the 7th day after service always saves the claim. -/
theorem filed_in_seven_days_saves (cal : Calendar) (s d : Date)
    (h1 : s.num ≤ d.num) (h2 : d.num ≤ s.num + 7) :
    ¬ (UnlessOrder.mk s (some d)).struckOut cal := by
  simp only [UnlessOrder.struckOut, doneWithin, Classical.not_not]
  exact (withinDaysAfter_long cal (by decide) s d).2 ⟨h1, h2⟩

/-- Never filing means the statements of case are struck out. -/
theorem never_filed_struck_out (cal : Calendar) (s : Date) :
    (UnlessOrder.mk s none).struckOut cal := by
  simp [UnlessOrder.struckOut, doneWithin]

/-- Order served Friday 3 July 2026: filing Friday 10 July is in time;
Monday 13 July is too late. -/
example : ¬ (UnlessOrder.mk (Date.ofYMD 2026 7 3) (some (Date.ofYMD 2026 7 10))).struckOut
    Calendar.englandWales ∧
    (UnlessOrder.mk (Date.ofYMD 2026 7 3) (some (Date.ofYMD 2026 7 13))).struckOut
    Calendar.englandWales := by
  decide

/-! ## r 28.5: fixing or confirming the trial date -/

/-- r 28.5(1)(a)–(c): what the court must do as soon as practicable after the
check list filing date. -/
structure TrialListing where
  /-- (a) fix the trial date (unless already fixed). -/
  trialDateFixed : Bool
  /-- (b) give any trial directions considered appropriate, including a trial
  timetable (judgement-dependent; recorded as done). -/
  trialDirectionsConsidered : Bool
  /-- (c) specify any further steps to be taken before trial. -/
  furtherStepsSpecified : Bool

abbrev TrialListing.complete (t : TrialListing) : Prop :=
  t.trialDateFixed = true ∧ t.trialDirectionsConsidered = true ∧ t.furtherStepsSpecified = true

/-- r 28.5(2): parties get at least 3 weeks' notice of the trial date unless,
in exceptional circumstances, the court directs shorter notice.

Modelling choice: "3 weeks' notice" is read as notice given on a day at
least 21 calendar days before the trial (same weekday three weeks earlier or
before). Reading it as 21 clear days under r 2.8 would be one day stricter;
`clear_days_notice_suffices` shows that the clear-days reading implies the
modelled one. -/
abbrev noticeOk (notice trial : Date) (exceptionalShorterNotice : Bool) : Prop :=
  exceptionalShorterNotice = true ∨ notice.num + 21 ≤ trial.num

theorem clear_days_notice_suffices (cal : Calendar) (notice trial : Date)
    (h : atLeastDaysBefore cal 21 trial notice) : noticeOk notice trial false := by
  rw [atLeastDaysBefore_long cal (by decide)] at h
  right; omega

/-- Notice on Monday 15 June 2026 is enough for a trial on Monday 6 July but
not for Friday 3 July. -/
example : noticeOk (Date.ofYMD 2026 6 15) (Date.ofYMD 2026 7 6) false ∧
    ¬ noticeOk (Date.ofYMD 2026 6 15) (Date.ofYMD 2026 7 3) false := by decide

/-! ## r 28.6: conduct of the trial (structural) -/

/-- r 28.6: the trial is conducted in accordance with any previous order
unless the trial judge directs otherwise. -/
def previousOrdersGovern (trialJudgeDirectsOtherwise : Bool) : Bool := !trialJudgeDirectsOtherwise

/-! ## Section II: the fast track (rr 28.7–28.8) -/

/-- r 28.7(1)(a)–(d): matters fast track directions include. -/
structure FastTrackDirections where
  disclosure : Bool
  witnessStatements : Bool
  expertEvidence : Bool
  /-- (d) whether to order or encourage ADR. -/
  adrConsidered : Bool

abbrev FastTrackDirections.complete (d : FastTrackDirections) : Prop :=
  d.disclosure = true ∧ d.witnessStatements = true ∧ d.expertEvidence = true ∧
    d.adrConsidered = true

/-- The note to r 28.7(1) cross-refers to r 26.9(6) for the limits on
expert evidence and the likely length of trial in fast track cases
(`Part26.TrialEstimate.fastCriteria`): the trial is likely to last no more
than one day, and oral expert evidence is limited to one expert per party in
any field and to two fields. -/
theorem fastCriteria_iff (t : Part26.TrialEstimate) :
    t.fastCriteria = true ↔ t.days ≤ 1 ∧ t.expertsPerPartyPerField ≤ 1 ∧ t.expertFields ≤ 2 := by
  simp [Part26.TrialEstimate.fastCriteria, and_assoc]

/-- Sections of Part 45 limiting the costs power (rr 28.8, 28.11, 28.15),
by Roman numeral as a number. -/
def costsSections : Section → List Nat
  | .fastTrack => [6, 9]      -- r 28.8: Sections VI and IX
  | .nihl => [8, 9]           -- r 28.11: Sections VIII and IX
  | .intermediate => [7, 9]   -- r 28.15: Sections VII and IX
  | .general => []

/-- Part 45 Section IX limits costs on every Part 28 track. -/
theorem section_IX_everywhere (s : Section) (h : s ≠ .general) : 9 ∈ costsSections s := by
  cases s <;> simp_all [costsSections]

/-! ## Section III: noise induced hearing loss (rr 28.9–28.11) -/

/-- r 28.10: a preliminary trial on limitation. -/
structure LimitationPreliminary (D : Type) where
  /-- r 28.10(1): the court considers it necessary in the interests of justice. -/
  necessaryInInterestsOfJustice : Bool
  /-- r 28.10(2): the party seeking it identified it in its directions
  questionnaire. -/
  identifiedInDQ : Bool
  defendants : List D
  /-- The defendants against whom the preliminary trial is ordered. -/
  orderedAgainst : List D

/-- r 28.10(1): when the power exists.

Modelling choice: r 28.10(2) is a duty on the party seeking the order; it is
not read as removing the court's power where the court acts of its own
initiative, so the power depends only on the interests of justice. -/
abbrev LimitationPreliminary.mayOrder {D : Type} (p : LimitationPreliminary D) : Prop :=
  p.necessaryInInterestsOfJustice = true

/-- r 28.10(2): a party's request is properly made only if identified in its
directions questionnaire. -/
abbrev LimitationPreliminary.requestProper {D : Type} (p : LimitationPreliminary D) : Prop :=
  p.identifiedInDQ = true

/-- r 28.10(3): the defendants whose claims are stayed pending the
preliminary issue (only where the trial is ordered against some but not
all). -/
def LimitationPreliminary.stayed {D : Type} [DecidableEq D] (p : LimitationPreliminary D) : List D :=
  if p.orderedAgainst = [] then [] else p.defendants.filter (fun d => d ∉ p.orderedAgainst)

/-- A defendant facing the preliminary trial is never stayed. -/
theorem ordered_not_stayed {D : Type} [DecidableEq D] (p : LimitationPreliminary D) (d : D)
    (h : d ∈ p.orderedAgainst) : d ∉ p.stayed := by
  unfold LimitationPreliminary.stayed
  split
  · simp
  · simp [h]

/-- If the preliminary trial is ordered against every defendant, nobody is
stayed. -/
theorem all_ordered_none_stayed {D : Type} [DecidableEq D] (p : LimitationPreliminary D)
    (h : ∀ d ∈ p.defendants, d ∈ p.orderedAgainst) : p.stayed = [] := by
  unfold LimitationPreliminary.stayed
  split
  · rfl
  · rw [List.filter_eq_nil_iff]; intro d hd; simp [h d hd]

/-! ## Section IV: the intermediate track (rr 28.12–28.15) -/

/-- r 28.13: agreed or proposed directions must be filed at least 7 days
before any CMC. -/
abbrev directionsFiledInTime (cal : Calendar) (cmc filed : Date) : Prop :=
  atLeastDaysBefore cal 7 cmc filed

theorem directionsFiledInTime_iff (cal : Calendar) (cmc filed : Date) :
    directionsFiledInTime cal cmc filed ↔ filed.num + 8 ≤ cmc.num :=
  atLeastDaysBefore_long cal (by decide) cmc filed

/-- CMC on Tuesday 10 March 2026: filing on Monday 2 March is in time;
Tuesday 3 March is not (only 6 clear days). -/
example : directionsFiledInTime Calendar.englandWales (Date.ofYMD 2026 3 10) (Date.ofYMD 2026 3 2) ∧
    ¬ directionsFiledInTime Calendar.englandWales (Date.ofYMD 2026 3 10) (Date.ofYMD 2026 3 3) := by
  decide

/-- r 28.13: the CMC is vacated if the court approves the agreed directions
or issues its own. -/
def cmcVacated (approvedAgreed issuedOwn : Bool) : Bool := approvedAgreed || issuedOwn

/-- r 28.14(1)(a)–(f): matters intermediate track directions include. -/
structure IntermediateDirections where
  disclosure : Bool
  witnessStatements : Bool
  expertEvidence : Bool
  /-- (d) whether to fix a pre-trial review. -/
  pretrialReviewConsidered : Bool
  /-- (e) listing for trial. -/
  listing : Bool
  /-- (f) whether to order or encourage ADR. -/
  adrConsidered : Bool

abbrev IntermediateDirections.complete (d : IntermediateDirections) : Prop :=
  d.disclosure = true ∧ d.witnessStatements = true ∧ d.expertEvidence = true ∧
    d.pretrialReviewConsidered = true ∧ d.listing = true ∧ d.adrConsidered = true

/-- r 28.14(2)(a): oral expert evidence is limited to one expert per party
unless a second is reasonably required and proportionate.

Modelling choice: "a second expert" caps the exception at two (consistent
with the r 26.9 "two experts per party" scope criterion). -/
abbrev oralExpertsOk (perParty : Nat) (secondReasonablyRequiredAndProportionate : Bool) : Prop :=
  perParty ≤ 1 ∨ (secondReasonablyRequiredAndProportionate = true ∧ perParty ≤ 2)

/-- r 28.14(2)(b): the trial time estimate must not exceed 3 days. -/
abbrev trialEstimateOk (days : Nat) : Prop := days ≤ 3

/-- A trial within the fast track one-day limit also meets the intermediate
track limit. -/
theorem fast_trial_fits_intermediate (t : Part26.TrialEstimate) (h : t.fastCriteria = true) :
    trialEstimateOk t.days := by
  have := ((fastCriteria_iff t).1 h).1
  simp only [trialEstimateOk]; omega

/-- r 28.14(3)(b): a party's witness statements and summaries total at most
30 pages, unless the court orders otherwise. -/
abbrev witnessPagesOk (pagesPerStatement : List Nat) (courtOrderedOtherwise : Bool) : Prop :=
  courtOrderedOtherwise = true ∨ pagesPerStatement.foldl (· + ·) 0 ≤ 30

/-- r 28.14(3)(c): page counts in an expert report. -/
structure ExpertReport where
  /-- (i) counted: the issues instructed on, conclusions and reasons. -/
  issuesConclusionsReasons : Nat
  /-- (ii) not counted: the expert's CV. -/
  cv : Nat
  /-- (ii) not counted: supporting material referred to in the reasons. -/
  supportingMaterial : Nat
  /-- (ii) not counted: necessary photographs, plans and academic articles. -/
  photosPlansArticles : Nat

def ExpertReport.countedPages (r : ExpertReport) : Nat := r.issuesConclusionsReasons

/-- r 28.14(3)(c): a report must not exceed 20 counted pages unless the court
orders otherwise. -/
abbrev ExpertReport.ok (r : ExpertReport) (courtOrderedOtherwise : Bool) : Prop :=
  courtOrderedOtherwise = true ∨ r.countedPages ≤ 20

/-- Attachments excluded by r 28.14(3)(c)(ii) can never make a report breach
the limit. -/
theorem attachments_irrelevant (r : ExpertReport) (cv s p : Nat) (b : Bool) :
    (ExpertReport.mk r.issuesConclusionsReasons cv s p).ok b ↔ r.ok b := Iff.rfl

/-- A 15-page opinion with a 12-page CV and 40 pages of plans complies. -/
example : (ExpertReport.mk 15 12 0 40).ok false := by decide

/-! ## Practice Direction 28: the standard period and typical timetable

Not rule text. PD 28 para 3.11: the standard period between directions and
trial is not more than 30 weeks; para 10.1: on the fast track the latest
proposed trial date or end of the trial period is no more than 30 weeks from
the directions order; para 9.5: the typical fast track timetable, in weeks
from allocation. PD 28 gives no timetable for the intermediate track.
PD 28 as a whole is modelled in `CPR/PD/PD28.lean`, which uses the
definitions in this section. -/

/-- PD 28 para 10.1: the trial (end of the trial period) within 30 weeks of
the directions order. -/
abbrev withinStandardPeriod (directionsOrder : Date) (trial : TrialFixing) : Prop :=
  trial.finish.num ≤ directionsOrder.num + 30 * 7

/-- PD 28 para 9.5: typical fast track timetable (weeks from allocation). -/
structure TypicalTimetable where
  disclosure : Nat := 4
  witnessStatements : Nat := 10
  expertReports : Nat := 14
  checklistsSent : Nat := 20
  checklistsFiled : Nat := 22
  hearing : Nat := 30

def typical : TypicalTimetable := {}

/-- The date `weeks` weeks after `allocation`. -/
def weeksAfter (allocation : Date) (weeks : Nat) : Date := allocation + weeks * 7

/-- The PD 28 typical timetable fits the rules exactly: the check list filing
date (22 weeks) is precisely the r 28.4(2) maximum of 8 weeks before the
hearing (30 weeks), and the hearing falls within the 30-week standard. -/
theorem typical_timetable_complies (a : Date) :
    checklistDateOk (weeksAfter a typical.checklistsFiled) (.date (weeksAfter a typical.hearing)) ∧
      withinStandardPeriod a (.date (weeksAfter a typical.hearing)) := by
  simp [checklistDateOk, withinStandardPeriod, weeksAfter, typical,
    TrialFixing.start, TrialFixing.finish]

/-- A check list filing date one day earlier than the typical date would be
more than 8 weeks before the hearing, in breach of r 28.4(2). -/
theorem typical_checklist_tight (a : Date) :
    ¬ checklistDateOk (weeksAfter a typical.checklistsFiled - 1)
      (.date (weeksAfter a typical.hearing)) := by
  simp [checklistDateOk, weeksAfter, typical, TrialFixing.start]

/-- Allocation Monday 5 January 2026: check lists filed Monday 8 June,
hearing Monday 3 August 2026. -/
example : weeksAfter (Date.ofYMD 2026 1 5) typical.checklistsFiled = Date.ofYMD 2026 6 8 ∧
    weeksAfter (Date.ofYMD 2026 1 5) typical.hearing = Date.ofYMD 2026 8 3 ∧
    (weeksAfter (Date.ofYMD 2026 1 5) typical.hearing).weekday = .monday := by
  decide

end Part28
end CPR
