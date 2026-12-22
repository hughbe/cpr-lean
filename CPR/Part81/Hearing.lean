import CPR.Part81.Main

/-!
# CPR Part 81 (continued): directions, hearing, punishment, discharge

This file covers rules 81.7 to 81.10, the criminal standard of proof stated
in r 81.4(2)(o), and the statutory maximum term of committal under s 14
Contempt of Court Act 1981. The rule-status table for the whole Part, the
sources and the differences between them are in `CPR/Part81/Main.lean`.
-/

namespace CPR
namespace Part81

open Date Part02

/-! ## r 81.7: directions -/

/-- Directions the court might give in contempt proceedings. -/
inductive Direction
  /-- r 81.7(1): attendance of witnesses. -/
  | witnessAttendance
  /-- r 81.7(1): oral evidence. -/
  | oralEvidence
  /-- r 81.7(2): a bench warrant to secure the defendant's attendance at a
  directions hearing or the substantive hearing. -/
  | benchWarrant
  /-- A direction compelling the defendant to give evidence, orally
  (`true`) or in writing (`false`). -/
  | compelDefendantEvidence (oral : Bool)
  | other
  deriving DecidableEq, Repr

/-- r 81.7: which directions the court has power to give. -/
def Direction.permitted : Direction → Bool
  | .compelDefendantEvidence _ => false
  | _ => true

/-- **r 81.7(3)**: the court can never compel the defendant to give
evidence, orally or in writing. -/
theorem never_compel_defendant (oral : Bool) :
    (Direction.compelDefendantEvidence oral).permitted = false := rfl

/-! ## r 81.8: hearings and judgments -/

/-- One part of a contempt hearing. -/
structure Hearing where
  /-- The r 39.2 assessment of this part (grounds, necessity, consent,
  freedom of expression). -/
  part : Part39.HearingPart
  /-- r 81.8(2): advocates and judge robed (whether or not in public). -/
  robed : Bool
  /-- r 81.8(3): national print and broadcast media notified via the Press
  Association before deciding to sit in private. -/
  mediaNotified : Bool
  /-- r 81.8(4): submissions of the parties and media considered. -/
  submissionsConsidered : Bool
  /-- r 81.8(5): a reasoned public judgment explaining why the court will
  sit in private, given in public beforehand. -/
  publicReasonsGiven : Bool
  deriving Repr

namespace Hearing

/-- **r 81.8(1), (3)–(5)**: the court may sit in private only where r 39.2
requires it (irrespective of the parties' consent) and it has first notified
the media, considered submissions and given a reasoned public judgment. -/
abbrev maySitInPrivate (hr : Hearing) : Prop :=
  hr.part.privacyProperlyOrdered ∧ hr.mediaNotified = true ∧ hr.submissionsConsidered = true
    ∧ hr.publicReasonsGiven = true

/-- r 81.8(1): the consent of the parties does not allow the court to hear a
contempt application in private. -/
theorem consent_irrelevant (hr : Hearing) (b : Bool) :
    ({ hr with part := { hr.part with partiesConsent := b } }).maySitInPrivate
      ↔ hr.maySitInPrivate := Iff.rfl

/-- Without notice to the media, the court may not sit in private
(r 81.8(3)). -/
theorem private_needs_media_notice (hr : Hearing) (h : hr.mediaNotified = false) :
    ¬ hr.maySitInPrivate := by
  rintro ⟨-, h', -⟩; simp_all

/-- With none of the r 39.2(3) grounds, a contempt hearing is in public. -/
theorem no_ground_public (hr : Hearing) (h : hr.part.grounds = Part39.PrivacyGrounds.none) :
    ¬ hr.maySitInPrivate := by
  rintro ⟨⟨hp, -⟩, -⟩
  exact Part39.HearingPart.no_ground_public hr.part h hp

end Hearing

/-- r 81.8(6)–(8): the court's duties at the end of the hearing. -/
structure Conclusion where
  /-- (6) a reasoned public judgment of findings and punishment, given in
  public whether or not the hearing was private. -/
  publicJudgment : Bool
  /-- (7) defendant told of the right to appeal without permission. -/
  toldRightToAppeal : Bool
  /-- (7) defendant told the time limit for appealing. -/
  toldTimeLimit : Bool
  /-- (7) defendant told the court to which an appeal lies. -/
  toldAppealCourt : Bool
  /-- (8) judgment transcribed and published on the judiciary website. -/
  publishedOnWebsite : Bool
  deriving Repr

/-- r 81.8(8): publication on the judiciary website is required where a
sentence of imprisonment, immediate or suspended, is passed. -/
def mustPublishOnWebsite (p : Punishment) : Bool := p.isCommittal

/-- r 81.8(6)–(8): the conclusion of the hearing complies. -/
abbrev Conclusion.complies (cn : Conclusion) (p : Punishment) : Prop :=
  cn.publicJudgment = true ∧ cn.toldRightToAppeal = true ∧ cn.toldTimeLimit = true
    ∧ cn.toldAppealCourt = true ∧ (mustPublishOnWebsite p = true → cn.publishedOnWebsite = true)

/-- A suspended committal must be published just as an immediate one. -/
theorem suspended_published (m : Nat) (cn : Conclusion)
    (h : cn.complies (.imprisonment m true)) : cn.publishedOnWebsite = true :=
  h.2.2.2.2 rfl

/-- A fine alone does not require publication under r 81.8(8). -/
example : mustPublishOnWebsite (.fine 5000) = false := rfl

/-! ## Standard of proof (r 81.4(2)(o)) -/

/-- How far the court is satisfied of a matter. -/
inductive Satisfaction
  | notSatisfied
  | balanceOfProbabilities
  | beyondReasonableDoubt
  deriving DecidableEq, Repr

/-- The court's state of satisfaction at the end of the hearing. -/
structure Finding where
  /-- As to the facts alleged. -/
  facts : Satisfaction
  /-- As to whether those facts constitute contempt. -/
  constitutesContempt : Satisfaction
  /-- Whether the defendant attended. -/
  defendantAttended : Bool
  deriving Repr

/-- The criminal standard: the court may find contempt only if satisfied
beyond reasonable doubt both of the facts and that they constitute contempt,
whether or not the defendant attends.

Modelling choice: Part 81 states the standard only in the statement that
r 81.4(2)(o) requires the application to contain; the model takes that
statement as an accurate description of the law the court applies. -/
abbrev Finding.mayFindContempt (fd : Finding) : Prop :=
  fd.facts = .beyondReasonableDoubt ∧ fd.constitutesContempt = .beyondReasonableDoubt

/-- Proof on the balance of probabilities is never enough. -/
theorem balance_insufficient (fd : Finding) (h : fd.facts = .balanceOfProbabilities) :
    ¬ fd.mayFindContempt := by
  rintro ⟨h', -⟩; simp_all

/-- Attendance does not lower (or raise) the standard. -/
theorem attendance_irrelevant (fd : Finding) (b : Bool) :
    ({ fd with defendantAttended := b }).mayFindContempt ↔ fd.mayFindContempt := Iff.rfl

/-! ## r 81.9: powers of the court; s 14 Contempt of Court Act 1981 -/

/-- The committing court, for s 14 Contempt of Court Act 1981. -/
inductive CourtLevel
  /-- A superior court (High Court, Court of Appeal). -/
  | superior
  /-- The county court: treated as a superior court by s 14(4A). -/
  | countyCourt
  /-- An inferior court. -/
  | inferior
  deriving DecidableEq, Repr

/-- s 14(4A) CCA 1981. -/
def CourtLevel.treatedAsSuperior : CourtLevel → Bool
  | .superior | .countyCourt => true
  | .inferior => false

/-- s 14(1) CCA 1981: the maximum fixed term of committal on any occasion,
in months: two years for a superior court, one month for an inferior
court. (Not a CPR rule: r 81.1(3) makes Part 81 subject to it.) -/
def maxTermMonths (c : CourtLevel) : Nat := if c.treatedAsSuperior then 24 else 1

/-- s 14(2) CCA 1981: an inferior court's fine is capped at £2,500; no
statutory cap applies to a superior court (`none`). -/
def maxFinePounds (c : CourtLevel) : Option Nat := if c.treatedAsSuperior then none else some 2500

/-- The terms of imprisonment imposed on one occasion (for example for
several breaches), in months, and whether they are within s 14(1).

Modelling choice: terms are measured in whole calendar months, and "on any
occasion" is read as capping the aggregate of all terms (concurrent terms
being entered at the length of the longest) imposed on that occasion. -/
abbrev withinStatutoryMaximum (c : CourtLevel) (terms : List Nat) : Prop :=
  terms.sum ≤ maxTermMonths c

/-- The maximum committal on any occasion is two years, in any court. -/
theorem maxTerm_le_two_years (c : CourtLevel) : maxTermMonths c ≤ 24 := by
  cases c <;> decide

/-- Hence any lawful aggregate committal is at most 24 months. -/
theorem committal_at_most_two_years (c : CourtLevel) (terms : List Nat)
    (h : withinStatutoryMaximum c terms) : terms.sum ≤ 24 :=
  Nat.le_trans h (maxTerm_le_two_years c)

/-- Each individual term is also at most 24 months. -/
theorem each_term_at_most_two_years (c : CourtLevel) (terms : List Nat)
    (h : withinStatutoryMaximum c terms) (t : Nat) (ht : t ∈ terms) : t ≤ 24 := by
  have hle : ∀ (l : List Nat), t ∈ l → t ≤ l.sum := by
    intro l hl
    induction l with
    | nil => cases hl
    | cons x xs ih =>
      rw [List.sum_cons]
      rcases List.mem_cons.mp hl with rfl | hx
      · omega
      · have := ih hx; omega
  exact Nat.le_trans (hle terms ht) (committal_at_most_two_years c terms h)

/-- The county court has the same two-year maximum as the High Court. -/
example : maxTermMonths .countyCourt = 24 ∧ maxTermMonths .inferior = 1 := by decide

/-- Three consecutive terms of 9 months on one occasion (27 months) exceed
the maximum; three of 8 months (24 months) do not. -/
example : ¬ withinStatutoryMaximum .superior [9, 9, 9] ∧
    withinStatutoryMaximum .superior [8, 8, 8] := by decide

/-- A committal order and its warrant. -/
structure CommittalOrder where
  madeOn : Date
  months : Nat
  /-- r 81.9(2): a warrant of committal has been issued. -/
  warrantIssued : Bool
  /-- r 81.9(2): execution suspended by the court. -/
  suspended : Bool
  /-- r 81.9(3): the order or warrant has been personally served. -/
  personallyServed : Bool
  /-- r 81.9(3): the court directed otherwise as to service. -/
  serviceDirectedOtherwise : Bool
  /-- r 81.9(5): the court directed that it may be enforced after two years. -/
  lateEnforcementDirected : Bool
  deriving Repr

namespace CommittalOrder

/-- r 81.9(5): the last day on which the order or warrant may be enforced
without a direction: two years after the date it was made.

Modelling choice: two years is 24 calendar months, counted to the
corresponding date by `Date.addMonths` (so an order made on 29 February may
be enforced until 28 February two years later), and enforcement on the
anniversary itself is not "more than two years after" the date the order was
made. -/
def lastEnforcementDay (o : CommittalOrder) : Date := o.madeOn.addMonths 24

/-- **r 81.9(2), (3), (5)**: the order may be enforced on day `t`: a warrant
has issued, execution is not suspended, service is personal or dispensed
with, and `t` is within two years unless the court directs otherwise.

Modelling choice: r 81.9(3) is read as a precondition of enforcement. -/
abbrev mayEnforce (o : CommittalOrder) (t : Date) : Prop :=
  o.warrantIssued = true ∧ o.suspended = false
    ∧ (o.personallyServed = true ∨ o.serviceDirectedOtherwise = true)
    ∧ (t.num ≤ o.lastEnforcementDay.num ∨ o.lateEnforcementDirected = true)

/-- r 81.9(2): an order of committal alone, without a warrant, is never
executed. -/
theorem needs_warrant (o : CommittalOrder) (t : Date) (h : o.warrantIssued = false) :
    ¬ o.mayEnforce t := by
  rintro ⟨h', -⟩; simp_all

/-- r 81.9(5): after two years, no enforcement without a direction. -/
theorem stale_without_direction (o : CommittalOrder) (t : Date)
    (ht : o.lastEnforcementDay.num < t.num) (hd : o.lateEnforcementDirected = false) :
    ¬ o.mayEnforce t := by
  rintro ⟨-, -, -, h | h⟩
  · omega
  · simp_all

/-- A suspended order is not enforced while suspended. -/
theorem suspended_not_enforced (o : CommittalOrder) (t : Date) (h : o.suspended = true) :
    ¬ o.mayEnforce t := by
  rintro ⟨-, h', -⟩; simp_all

end CommittalOrder

/-- An order of 6 months made on 15 March 2025, served, with warrant: still
enforceable on 15 March 2027 but not on 16 March 2027. -/
example : (CommittalOrder.mk (ofYMD 2025 3 15) 6 true false true false false).mayEnforce
    (ofYMD 2027 3 15) := by decide

example : ¬ (CommittalOrder.mk (ofYMD 2025 3 15) 6 true false true false false).mayEnforce
    (ofYMD 2027 3 16) := by decide

/-- An order made on 29 February 2024 is enforceable until 28 February 2026. -/
example : (CommittalOrder.mk (ofYMD 2024 2 29) 6 true false true false false).lastEnforcementDay
    = ofYMD 2026 2 28 := by decide

/-- r 81.9(4): a power of arrest may be attached to a committal order only
to the extent the substantive law permits. -/
def mayAttachPowerOfArrest (substantiveLawPermits : Bool) : Bool := substantiveLawPermits

/-! ## r 81.10: applications to discharge -/

/-- An application to discharge a committal order (r 81.10(1)). -/
structure DischargeApplication where
  /-- The applicant is a defendant against whom a committal order was made. -/
  byCommittedDefendant : Bool
  /-- Made by application notice under Part 23 (r 81.10(2)). -/
  part23Notice : Bool
  /-- Made in the contempt proceedings (r 81.10(2)). -/
  inContemptProceedings : Bool
  madeOn : Date
  deriving Repr

/-- r 81.10(1)–(2): the application is properly made. -/
abbrev DischargeApplication.properlyMade (x : DischargeApplication) : Prop :=
  x.byCommittedDefendant = true ∧ x.part23Notice = true ∧ x.inContemptProceedings = true

/-- r 81.10 sets no time limit: an application properly made on one day
would be properly made on any other. (What order to make is for the court,
having considered all the circumstances, r 81.10(3).) -/
theorem discharge_no_time_limit (x : DischargeApplication) (d : Date) :
    ({ x with madeOn := d }).properlyMade ↔ x.properlyMade := Iff.rfl

/-- Only the committed defendant may apply. -/
theorem discharge_only_by_defendant (x : DischargeApplication)
    (h : x.byCommittedDefendant = false) : ¬ x.properlyMade := by
  rintro ⟨h', -⟩; simp_all

end Part81
end CPR
