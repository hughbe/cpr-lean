import CPR.Part03.Main

/-!
# CPR Part 29: The Multi-track

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/29>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part29>
(page "Updated: Sunday, 1 October 2023").

Tracks: this file uses `CPR.Track` and does not import Part 26 or
Part 28. The r 29.5 variation model below parallels (and is proved
independently of) the r 28.3 model in `CPR/Part28/Main.lean`.

| Rule | Subject | Status |
|---|---|---|
| r 29.1 | Scope; model and standard directions | formalised (scope); (2) structural |
| r 29.2 | Case management on allocation | formalised: (1) directions and timetable, or CMC / PTR; (1A) ADR must be considered; (2)–(3) trial date and check list date |
| r 29.3 | CMC and pre-trial review | formalised: (1) any time after allocation; (2) attendance of a legal representative who is familiar with the case and has authority |
| r 29.4 | Steps taken by the parties | formalised (7 days before CMC; vacation) |
| r 29.5 | Variation of case management timetable | formalised: protected dates (1)(a)–(e), agreed variations barred where they would require varying a protected date (2); linked to r 2.11 and r 3.8(4) |
| r 29.6 | Pre-trial check list | formalised: (1) when sent, (2) duty to file, (3) unless order and 7-day strike out, (4) directions |
| r 29.7 | Pre-trial review | formalised (7 days' notice of holding or cancelling) |
| r 29.8 | Setting a trial timetable; confirming the trial date or week | formalised (triggers (a)–(c), duties (i)–(iii)) |
| r 29.9 | Conduct of trial | structural |

Counts (9 rules): formalised 8, partial 0, structural 1 (r 29.9),
omitted/revoked 0.

## Source check

The legislation.gov.uk text,
<https://www.legislation.gov.uk/uksi/1998/3132/part/29>, is up to date with all
changes in force on or before 14 December 2026 (the "outstanding changes"
box lists only r 77.1A(c) and r 77.2A, S.I. 2026/97, outside Part 29).
The two sites do not differ in substance in the rules themselves. r 29.1 "or
intermediate track" (S.I. 2023/572) and r 29.2(1A) (ADR, S.I. 2024/839,
1.10.2024) are on both pages and are modelled. The contents tables differ
[QA part29-contents].

## Points in the official text

The same on both sites unless stated:

* [QA part29-contents] On legislation.gov.uk the contents table lists
  r 29.6 as "Listing questionnaire" and r 29.8 as "Setting a trial timetable
  and fixing or confirming the trial date or week". The body headings are
  "Pre-trial check list (listing questionnaire)" (r 29.6 as substituted by
  S.I. 2002/2058 r 10, 2 December 2002) and "Setting a trial timetable and
  ... confirming the trial date or week" ("fixing or" omitted by
  S.I. 2013/1974 r 12, 1 October 2013). No amendment to the table is
  recorded. The r 29.9 entry reads "Conduct of the trial" against the body
  heading "Conduct of trial". The contents table on justice.gov.uk gives the
  three body headings.
* [QA r29-3-note] The note to r 29.3 reads "(Rule 3.1(2)(c) provides that
  the court may require a party to attend the court)". Since S.I. 2024/839
  r 5(1)(a) re-lettered r 3.1(2) on 1 October 2024, r 3.1(2)(c) is the power
  to "require that any proceedings in the High Court be heard by a
  Divisional Court of the High Court", and the power to "require a party or
  a party's legal representative to attend the court" is r 3.1(2)(d). See
  `attendanceOk`.
* [QA r29-8-b] r 29.8(b) refers to "a listing hearing under rule 29.6(3)".
  Since S.I. 2005/2292 r 33(a) (1 October 2005) r 29.6(3) is the "unless"
  order made where no party files a check list, and it provides for no
  hearing. The power to give directions where one party files and another
  does not, or where the court considers a hearing necessary, is r 29.6(4).
  See `ChecklistPara`, `literal_limb_b_unavailable` and
  `ListingEvents.listingHearingHeld`.
* [QA r29-1] r 29.1 has an unnumbered first paragraph followed by "(2)":
  S.I. 2013/262 r 10(a) inserted paragraph (2) "after the parentheses that
  follow rule 29.1" without numbering the existing text. See `partApplies`.
* r 29.2(1) reads "the court will— (a) give directions ...; or may (b) fix—"
  ("may" inserted "at the end of rule 29.2(1)(a), after 'or'" by
  S.I. 2013/262 r 10(b)). The words mean that the court will do (a) or may
  do (b); the model reads them so [QA r29-2-1].
-/

namespace CPR
namespace Part29

open Date Part02 Part03

/-! ## r 29.1: scope -/

/-- r 29.1 (first, unnumbered, paragraph): Part 29 governs cases allocated to
the multi-track only.

[QA r29-1] The rule has a paragraph "(2)" but its first paragraph is not
numbered "(1)". The defect is in the numbering only; the model calls it the
first paragraph. -/
abbrev partApplies (t : Track) : Prop := t = .multi

theorem not_fast_or_intermediate : ¬ partApplies .fast ∧ ¬ partApplies .intermediate := by
  decide

/-- r 29.1(2): the parties and the court should start from the published
model and standard directions and adapt them to the case (structural). -/
structure DirectionsDrafting where
  startedFromModelDirections : Bool
  adaptedToCase : Bool

/-! ## r 29.2: case management on allocation -/

/-- r 29.2(1): what the court does on allocation. -/
inductive AllocationStep
  /-- (a) give directions and set a timetable. -/
  | directionsAndTimetable
  /-- (b) fix a CMC, a PTR, or both, and give such other directions as it
  considers appropriate. -/
  | fixConference (cmc ptr : Bool)
  deriving DecidableEq, Repr

/-- r 29.2(1): a step on allocation is of a permitted kind (for (b), at
least one of a CMC or PTR must be fixed). -/
def AllocationStep.permitted : AllocationStep → Bool
  | .directionsAndTimetable => true
  | .fixConference cmc ptr => cmc || ptr

/-- r 29.2(1), (1A): the allocation is properly handled if the step is a
permitted one and, where directions are given, ADR has been considered. -/
abbrev allocationOk (s : AllocationStep) (directionsGiven adrConsidered : Bool) : Prop :=
  s.permitted = true ∧ (directionsGiven = true → adrConsidered = true)

/-- Under r 29.2(1)(a) directions are always given, so (1A) requires ADR to
be considered. -/
theorem directions_route_needs_adr (adr : Bool)
    (h : allocationOk .directionsAndTimetable true adr) : adr = true := h.2 rfl

/-- r 29.2(2)–(3): on fixing the trial date or period the court notifies the
parties and specifies the check list filing date. -/
structure TrialFixed where
  /-- First day of the trial date or period. -/
  trialStart : Date
  partiesNotified : Bool
  /-- (3)(b): the date for filing the pre-trial check list. -/
  checklistDate : Option Date

abbrev TrialFixed.compliant (t : TrialFixed) : Prop :=
  t.partiesNotified = true ∧ t.checklistDate.isSome = true

/-! ## r 29.3: CMC and pre-trial review -/

/-- r 29.3(1): a CMC or PTR may be fixed at any time after allocation. -/
abbrev mayFixConference (allocatedOn fixedOn : Date) : Prop := allocatedOn.num ≤ fixedOn.num

/-- A person attending a CMC or PTR for a party. -/
structure Attendee where
  isLegalRepresentative : Bool
  /-- (2)(a) familiar with the case. -/
  familiar : Bool
  /-- (2)(b) sufficient authority to deal with issues likely to arise. -/
  authority : Bool

/-- r 29.3(2): where a party has a legal representative, a representative
who is familiar with the case and has sufficient authority must attend.

Modelling choice: "a legal representative ... must attend" is satisfied by
any one attending representative meeting (a) and (b). A party without a
legal representative is not under this duty. The court may require the
party itself to attend under r 3.1(2)(d).

[QA r29-3-note] The note to r 29.3 cites r 3.1(2)(c) for that power. Since
1 October 2024 the power is r 3.1(2)(d), and r 3.1(2)(c) is the power to
have High Court proceedings heard by a Divisional Court. -/
abbrev attendanceOk (hasLegalRep : Bool) (attending : List Attendee) : Prop :=
  hasLegalRep = false ∨
    attending.any (fun a => a.isLegalRepresentative && a.familiar && a.authority) = true

/-- A representative who lacks authority does not satisfy r 29.3(2). -/
theorem no_authority_fails (a : Attendee) (h : a.authority = false) :
    ¬ attendanceOk true [a] := by
  simp [attendanceOk, h]

/-! ## r 29.4: steps taken by the parties -/

/-- r 29.4: agreed directions or proposals are filed at least 7 days before
any CMC. -/
abbrev directionsFiledInTime (cal : Calendar) (cmc filed : Date) : Prop :=
  atLeastDaysBefore cal 7 cmc filed

theorem directionsFiledInTime_iff (cal : Calendar) (cmc filed : Date) :
    directionsFiledInTime cal cmc filed ↔ filed.num + 8 ≤ cmc.num :=
  atLeastDaysBefore_long cal (by decide) cmc filed

/-- r 29.4: the CMC is vacated if the court approves the agreed directions or
issues its own. -/
def cmcVacated (approvedAgreed issuedOwn : Bool) : Bool := approvedAgreed || issuedOwn

/-! ## r 29.5: variation of the case management timetable

r 29.5(1): a party must apply to the court to vary a date the court has
fixed for (a) a CMC, (b) a PTR, (c) the return of a pre-trial check list
under r 29.6, (d) the trial, or (e) the trial period. r 29.5(2): any date set
by the court or the Rules for doing any act may not be varied by the parties
if the variation would make it necessary to vary any of those dates. The note
points to r 2.11.
-/

/-- The five protected dates of r 29.5(1). -/
inductive ProtectedEvent
  | cmc
  | pretrialReview
  | checklistReturn
  | trial
  | trialPeriod
  deriving DecidableEq, Repr

namespace ProtectedEvent

def all : List ProtectedEvent := [cmc, pretrialReview, checklistReturn, trial, trialPeriod]

theorem mem_all (e : ProtectedEvent) : e ∈ all := by cases e <;> decide

def isHearing : ProtectedEvent → Bool
  | checklistReturn => false
  | _ => true

end ProtectedEvent

/-- The dates fixed for the protected events. -/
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

/-- Another step: "any date set by the court or these Rules for doing any
act" (r 29.5(2)).

Modelling choice: as for r 28.3, "would make it necessary to vary" a
protected date is modelled as breaking an ordering constraint `(e, g)`: the
step must be done at least `g` days before protected event `e`. -/
structure Step where
  date : Date
  limit : TimeLimit
  mustPrecede : List (ProtectedEvent × Nat)

def breaches (tt : Timetable) (d : Date) (c : ProtectedEvent × Nat) : Bool :=
  match tt.get c.1 with
  | some pd => decide (pd.num < d.num + c.2)
  | none => false

def requiresProtectedChange (tt : Timetable) (s : Step) (d : Date) : Bool :=
  s.mustPrecede.any (breaches tt d)

def hearingAtRisk (tt : Timetable) (s : Step) (d : Date) : Bool :=
  s.mustPrecede.any (fun c => c.1.isHearing && breaches tt d c)

inductive Target
  | protectedDate (e : ProtectedEvent)
  | step (s : Step)

structure AgreedVariation where
  target : Target
  newDate : Date
  inWriting : Bool

/-- r 29.5 with r 2.11: when the parties may vary a date by agreement. -/
abbrev AgreedVariation.permitted (tt : Timetable) (v : AgreedVariation) : Prop :=
  match v.target with
  | .protectedDate _ => False
  | .step s =>
    v.inWriting = true ∧ s.limit.variableByAgreement = true ∧
      requiresProtectedChange tt s v.newDate = false

instance (tt : Timetable) (v : AgreedVariation) : Decidable (v.permitted tt) := by
  unfold AgreedVariation.permitted
  cases v.target <;> infer_instance

/-- r 29.5(1): protected dates (CMC, PTR, check list, trial, trial period)
can only be varied on application. -/
theorem protected_needs_application (tt : Timetable) (e : ProtectedEvent) (d : Date) (w : Bool) :
    ¬ (AgreedVariation.mk (.protectedDate e) d w).permitted tt := by
  simp [AgreedVariation.permitted]

theorem step_permitted_iff (tt : Timetable) (s : Step) (d : Date) (w : Bool) :
    (AgreedVariation.mk (.step s) d w).permitted tt ↔
      w = true ∧ s.limit.variableByAgreement = true ∧
        ∀ c ∈ s.mustPrecede, breaches tt d c = false := by
  simp only [AgreedVariation.permitted, requiresProtectedChange, List.any_eq_false,
    Bool.not_eq_true]

/-- r 29.5(2): the parties cannot by agreement vary any date where that would
make it necessary to vary *any* protected date (here stated for each one). -/
theorem cannot_agree_if_protected_must_move (tt : Timetable) (s : Step) (d pd : Date)
    (e : ProtectedEvent) (g : Nat) (w : Bool) (hc : (e, g) ∈ s.mustPrecede)
    (ht : tt.get e = some pd) (hb : pd.num < d.num + g) :
    ¬ (AgreedVariation.mk (.step s) d w).permitted tt := by
  rw [step_permitted_iff]
  rintro ⟨-, -, hall⟩
  have := hall _ hc
  simp [breaches, ht, hb] at this

/-- In particular, the parties cannot agree to move a step that must be done
by the check list return date to a later day. -/
theorem cannot_agree_past_checklist (tt : Timetable) (s : Step) (d cl : Date) (w : Bool)
    (hc : (ProtectedEvent.checklistReturn, 0) ∈ s.mustPrecede) (ht : tt.checklistReturn = some cl)
    (hb : cl.num < d.num) :
    ¬ (AgreedVariation.mk (.step s) d w).permitted tt :=
  cannot_agree_if_protected_must_move tt s d cl _ 0 w hc ht (by omega)

/-- r 29.5 is named in the explanatory note to r 2.11 (Part 2 model). -/
theorem r295_listed_in_r211_note :
    (TimeLimit.mk (.rule "29.5") false false).variableByAgreement = false := by decide

/-- Viewing the agreed variation as an r 3.8(4) agreed extension.

Modelling choice: r 3.8(4)'s "put at risk any hearing date" is identified
with making it necessary to vary a protected hearing date. -/
def asAgreedExtension (tt : Timetable) (s : Step) (d agreedOn : Date) (w : Bool) :
    Part03.AgreedExtension :=
  ⟨s.date, d, agreedOn, w, hearingAtRisk tt s d, false⟩

/-- When a hearing date would have to move, both r 3.8(4) and r 29.5(2) bar
the agreed extension. -/
theorem r38_and_r295_agree (tt : Timetable) (s : Step) (d agreedOn : Date) (w : Bool)
    (h : hearingAtRisk tt s d = true) :
    ¬ (asAgreedExtension tt s d agreedOn w).effective ∧
      ¬ (AgreedVariation.mk (.step s) d w).permitted tt := by
  refine ⟨AgreedExtension.hearing_risk_bars _ h, ?_⟩
  rw [step_permitted_iff]
  rintro ⟨-, -, hall⟩
  unfold hearingAtRisk at h
  rw [List.any_eq_true] at h
  obtain ⟨c, hc, hb⟩ := h
  have := hall c hc
  simp_all

/-- A step whose date the Rules say cannot be varied by agreement (r 2.11)
cannot be moved by agreement even if no protected date is affected. -/
theorem rules_otherwise_bars (tt : Timetable) (s : Step) (d : Date) (w : Bool)
    (h : s.limit.rulesProvideOtherwise = true) :
    ¬ (AgreedVariation.mk (.step s) d w).permitted tt := by
  rw [step_permitted_iff]
  rintro ⟨-, h2, -⟩
  simp [TimeLimit.variableByAgreement, h] at h2

/-- Example: PTR fixed for Monday 7 September 2026, trial Monday 5 October.
Supplemental expert reports due Friday 3 July must precede the PTR by 14 days.
A written agreement moving them to Monday 24 August is effective (exactly 14
days before); one moving them to Tuesday 25 August is not. -/
example :
    let tt : Timetable :=
      ⟨none, some (Date.ofYMD 2026 9 7), none, some (Date.ofYMD 2026 10 5), none⟩
    let s : Step := ⟨Date.ofYMD 2026 7 3, ⟨.courtOrder, false, false⟩,
      [(.pretrialReview, 14), (.trial, 28)]⟩
    (AgreedVariation.mk (.step s) (Date.ofYMD 2026 8 24) true).permitted tt ∧
      ¬ (AgreedVariation.mk (.step s) (Date.ofYMD 2026 8 25) true).permitted tt := by
  decide

/-! ## r 29.6: pre-trial check list -/

/-- r 29.6(1): the court sends a check list unless it considers the claim can
proceed to trial without one. -/
def mustSendChecklist (canProceedWithout : Bool) : Bool := !canProceedWithout

/-- r 29.6(2): each party must file by the specified date. -/
abbrev partyFiledInTime (checklistDate : Date) (filedOn : Option Date) : Prop :=
  byDate filedOn checklistDate = true

structure ChecklistState where
  filed : List Bool
  informationMissing : Bool
  hearingNecessary : Bool

/-- r 29.6(3): nobody filed, so the "unless" order must be made. -/
abbrev ChecklistState.noneFiled (c : ChecklistState) : Prop := c.filed.any id = false

/-- r 29.6(4): when the court may give such directions as it thinks
appropriate. -/
abbrev ChecklistState.mayGiveDirections (c : ChecklistState) : Prop :=
  (c.filed.any id = true ∧ c.filed.any (!·) = true) ∨
    c.informationMissing = true ∨ c.hearingNecessary = true

/-- r 29.6(3) and r 29.6(4)(a) never both arise from the filing record. -/
theorem noneFiled_not_partial (c : ChecklistState) (h : c.noneFiled) :
    ¬ (c.filed.any id = true ∧ c.filed.any (!·) = true) := by
  rintro ⟨h1, -⟩; rw [h] at h1; cases h1

structure UnlessOrder where
  servedOn : Date
  filedOn : Option Date

/-- r 29.6(3): struck out without further order unless a completed check
list is filed within 7 days of service of the order. -/
abbrev UnlessOrder.struckOut (cal : Calendar) (u : UnlessOrder) : Prop :=
  ¬ doneWithin cal 7 u.servedOn u.filedOn

theorem struckOut_iff (cal : Calendar) (s d : Date) :
    (UnlessOrder.mk s (some d)).struckOut cal ↔ ¬ (s.num ≤ d.num ∧ d.num ≤ s.num + 7) := by
  simp only [UnlessOrder.struckOut, doneWithin]
  rw [withinDaysAfter_long cal (by decide)]

/-! ## r 29.7: pre-trial review -/

/-- r 29.7: a decision (after receiving the check lists) to hold a PTR or to
cancel one already fixed must be notified at least 7 days before the date
fixed for the hearing or the cancelled hearing. -/
abbrev ptrNoticeOk (cal : Calendar) (hearing notice : Date) : Prop :=
  atLeastDaysBefore cal 7 hearing notice

theorem ptrNoticeOk_iff (cal : Calendar) (hearing notice : Date) :
    ptrNoticeOk cal hearing notice ↔ notice.num + 8 ≤ hearing.num :=
  atLeastDaysBefore_long cal (by decide) hearing notice

/-- PTR on Wednesday 16 September 2026: notice on Tuesday 8 September is in
time; Wednesday 9 September is not. -/
example : ptrNoticeOk Calendar.englandWales (Date.ofYMD 2026 9 16) (Date.ofYMD 2026 9 8) ∧
    ¬ ptrNoticeOk Calendar.englandWales (Date.ofYMD 2026 9 16) (Date.ofYMD 2026 9 9) := by
  decide

/-! ## r 29.8: setting a trial timetable and confirming the trial date -/

/-- r 29.8(a)–(c): the events after which the court acts. -/
structure ListingEvents where
  /-- (a) each party has filed a completed check list. -/
  allFiled : Bool
  /-- (b) a listing hearing has been held.

  [QA r29-8-b] The rule says "the court has held a listing hearing under
  rule 29.6(3)", but r 29.6(3) provides for no hearing: it is the "unless"
  order (`literal_limb_b_unavailable`). Modelling choice: limb (b) is read
  as a hearing held in the exercise of the r 29.6(4) power
  (`limbB_r29_6_4`). -/
  listingHearingHeld : Bool
  /-- (c) a PTR has been held under r 29.7. -/
  ptrHeld : Bool

/-- The paragraphs of r 29.6 under which the court acts once the check list
date has passed. -/
inductive ChecklistPara
  /-- r 29.6(3): no party filed; the court makes an "unless" order. -/
  | p3
  /-- r 29.6(4): one party did not file, information is missing, or the court
  considers a hearing necessary; the court may give such directions as it
  thinks appropriate. -/
  | p4
  deriving DecidableEq, Repr

/-- Whether a hearing can be held under the paragraph. r 29.6(3) provides
only for an order made without a hearing; r 29.6(4)(c) contemplates one. -/
def ChecklistPara.providesHearing : ChecklistPara → Bool
  | .p3 => false
  | .p4 => true

/-- r 29.8(b) as printed: a listing hearing held "under rule 29.6(3)". -/
def limbBLiteral (heldUnder : ChecklistPara) : Bool :=
  heldUnder == .p3 && heldUnder.providesHearing

/-- r 29.8(b) read as referring to r 29.6(4). -/
def limbBRead (heldUnder : ChecklistPara) : Bool :=
  heldUnder == .p4 && heldUnder.providesHearing

/-- [QA r29-8-b] Read literally, limb (b) of r 29.8 can never be met: no
hearing is held under r 29.6(3). -/
theorem literal_limb_b_unavailable (p : ChecklistPara) : limbBLiteral p = false := by
  cases p <;> rfl

/-- A hearing held under r 29.6(4) meets limb (b) on the reading adopted, and
not on the literal one. -/
theorem limbB_r29_6_4 : limbBRead .p4 = true ∧ limbBLiteral .p4 = false := by decide

abbrev ListingEvents.triggered (e : ListingEvents) : Prop :=
  e.allFiled = true ∨ e.listingHearingHeld = true ∨ e.ptrHeld = true

/-- r 29.8(i)–(iii): what the court then does. -/
structure ListingActs where
  /-- (i) set a trial timetable (unless already fixed or inappropriate). -/
  timetableSetOrExcused : Bool
  /-- (ii) confirm the trial date or the week the trial begins. -/
  trialConfirmed : Bool
  /-- (iii) notify the parties. -/
  partiesNotified : Bool

abbrev ListingActs.complete (a : ListingActs) : Prop :=
  a.timetableSetOrExcused = true ∧ a.trialConfirmed = true ∧ a.partiesNotified = true

/-- r 29.8 duty: once triggered, all three acts are required. -/
abbrev listingDutyMet (e : ListingEvents) (a : ListingActs) : Prop :=
  e.triggered → a.complete

/-- Without any trigger, r 29.8 imposes nothing yet. -/
theorem untriggered_vacuous (a : ListingActs) :
    listingDutyMet ⟨false, false, false⟩ a := by
  intro h; simp at h

/-- Holding a PTR triggers r 29.8 even if a party failed to file. -/
theorem ptr_triggers (f l : Bool) : (ListingEvents.mk f l true).triggered := Or.inr (Or.inr rfl)

/-! ## r 29.9: conduct of trial (structural) -/

/-- r 29.9: the trial is conducted in accordance with any previous order
unless the trial judge directs otherwise. -/
def previousOrdersGovern (trialJudgeDirectsOtherwise : Bool) : Bool := !trialJudgeDirectsOtherwise

end Part29
end CPR
