import CPR.Part03.Main
import CPR.Part06.Service

/-!
# Practice Direction 27B, Appendix B: standard directions

The standard directions for claims under Sections 2, 4, 5 and 6 (paras
2.12(3), 4.12(3)–(4), 5.13(3)–(4), 6.13(3)–(4)). Section 3 has none. The
paragraph table, the sources and the source check for the whole practice
direction are in `CPR/PD/PD27B/Main.lean`. This file type-checks on its own.

The directions are order templates with blanks for dates. They are modelled
as the list of directions in each set, the paragraphs they cite, the contents
they require (witness statements on credit hire, impecuniosity documents,
hire rate surveys), and their time limits.

Points in the text of Appendix B: [QA pd27b-appb-section4] (the Section 4
directions cite para 2.14 for para 4.14), [QA pd27b-appb-forms] (the forms
are named "RTAAS L" and "RTAAS D") and [QA pd27b-appb-punctuation] (stray
punctuation).
-/

namespace CPR
namespace PD27B
namespace Directions

open Date Part02 Calendar Part06

/-- The four sets of standard directions. -/
inductive DirSet
  | s2 | s4 | s5 | s6
  deriving DecidableEq, Repr

/-- The kinds of direction. -/
inductive Direction
  /-- Orders about another claim arising out of the same accident. -/
  | otherClaims
  /-- The RTA Insurer, having acknowledged service, may defend and exercise
  all the First Defendant's rights. -/
  | rtaInsurerRights
  /-- The parties may rely on the Court Pack evidence (with any exceptions). -/
  | packEvidence
  /-- Permission to file and serve further evidence by 4pm on a date. -/
  | furtherEvidence
  /-- A witness statement on the non-protocol vehicle costs issues. -/
  | npvcWitness
  /-- Documents on impecuniosity. -/
  | impecuniosity
  /-- Documents for repairs, write-off value, recovery and storage. -/
  | additionalDocuments
  /-- Agreeing hire rates; hire rate evidence. -/
  | hireRates
  /-- Equipment for dashcam or other video clips. -/
  | dashcam
  /-- An oral hearing which the parties must attend; no decision on paper. -/
  | oralHearing
  /-- The right to apply to set aside, vary or stay the order within 7 days of
  service. -/
  | setAside
  deriving DecidableEq, Repr

/-- The numbered directions of each set, in order. -/
def directions : DirSet → List Direction
  | .s2 => [.otherClaims, .rtaInsurerRights, .packEvidence, .furtherEvidence, .dashcam,
            .oralHearing, .setAside]
  | .s4 => [.otherClaims, .rtaInsurerRights, .packEvidence, .furtherEvidence, .npvcWitness,
            .impecuniosity, .additionalDocuments, .hireRates, .dashcam, .oralHearing, .setAside]
  | .s5 => [.packEvidence, .furtherEvidence, .npvcWitness, .impecuniosity, .additionalDocuments,
            .hireRates, .dashcam, .oralHearing, .setAside]
  | .s6 => [.packEvidence, .furtherEvidence, .oralHearing, .setAside]

/-- Every set provides for an oral hearing and ends with the right to apply to
set the order aside. -/
theorem every_set_oral_and_set_aside (d : DirSet) :
    (directions d).contains .oralHearing = true ∧ (directions d).getLast? = some .setAside := by
  cases d <;> decide

/-- Only the liability sets (Sections 2 and 4) deal with other claims and the
RTA Insurer; only the vehicle costs sets (Sections 4 and 5) deal with credit
hire. -/
theorem set_contents (d : DirSet) :
    ((directions d).contains .otherClaims = (d == .s2 || d == .s4)) ∧
      ((directions d).contains .hireRates = (d == .s4 || d == .s5)) := by
  cases d <;> decide

/-- The paragraph the "Evidence" direction cites: PD27B 2.13, 4.13, 5.14,
6.14. -/
def packEvidencePara : DirSet → Nat × Nat
  | .s2 => (2, 13) | .s4 => (4, 13) | .s5 => (5, 14) | .s6 => (6, 14)

/-- The paragraph the "Other claims" directions cite, as printed.

[QA pd27b-appb-section4] The Section 4 directions cite para 2.14 ("PD27B
2.14(1)(a)", "2.14(3)(a)", "2.14(3)(b)", "2.14(1)(b)"). -/
def otherClaimsParaPrinted : DirSet → Option (Nat × Nat)
  | .s2 | .s4 => some (2, 14)
  | _ => none

/-- The paragraph that confers the power in each section: para 2.14 for
Section 2 and para 4.14 for Section 4. -/
def otherClaimsParaProper : DirSet → Option (Nat × Nat)
  | .s2 => some (2, 14)
  | .s4 => some (4, 14)
  | _ => none

/-- The "Evidence" direction of each set cites its own section; the "Other
claims" directions of Section 4 do not. -/
theorem section4_cites_section2 (d : DirSet) :
    (packEvidencePara d).1 = (match d with | .s2 => 2 | .s4 => 4 | .s5 => 5 | .s6 => 6) ∧
    (otherClaimsParaPrinted d ≠ otherClaimsParaProper d ↔ d = .s4) := by
  cases d <;> decide

/-! ## Time limits in the directions -/

/-- Direction 7 (Section 2), 11 (Section 4), 9 (Section 5), 4 (Section 6): an
application to set aside, vary or stay the order must arrive within seven
days of service of the order. -/
abbrev setAsideInTime (cal : Calendar) (orderServed arrived : Date) : Prop :=
  withinDaysAfter cal 7 orderServed arrived

/-- The direction restates r 3.3(5)–(6) for an order made of the court's own
initiative without a hearing, where the court has set no other period.

Modelling choice: "to arrive within seven days" is read as the day the
application is made under r 3.3(6). -/
theorem setAside_as_r3_3 (cal : Calendar) (served arrived : Date) :
    setAsideInTime cal served arrived ↔
      (Part03.OwnInitiativeChallenge.mk served none arrived).inTime cal := Iff.rfl

/-- Other claims, direction 1(c) of the stay alternative (Sections 2 and 4):
the defendant's statement on the other claim is filed and served no more than
seven days after the date to which the claim is stayed. -/
abbrev otherClaimStatementInTime (cal : Calendar) (stayEnds filed : Date) : Prop :=
  withinDaysAfter cal 7 stayEnds filed

/-- Other claims (Section 2, direction 1(b) and (d); Section 4, the last
alternative of direction 1): where the claim is listed for a hearing at which
the court will make further directions, the parties file and serve a draft of
any directions they seek at least 7 days (the bracketed default) before that
hearing. -/
abbrev draftDirectionsInTime (cal : Calendar) (hearing filed : Date) (days : Nat := 7) : Prop :=
  atLeastDaysBefore cal days hearing filed

/-- 4pm, in minutes after midnight. -/
def fourPm : Nat := 16 * 60

/-- The directions that set a deadline of "4pm on" a date: a filing at
instant `i` is in time if it is on an earlier day, or on that day by 4pm. -/
abbrev byFourPm (deadline : Date) (i : Instant) : Prop :=
  i.date.num < deadline.num ∨ (i.date = deadline ∧ i.minute ≤ fourPm)

/-! ## Non-protocol vehicle costs (Sections 4 and 5) -/

/-- Section 4 direction 5, Section 5 direction 3: the issues the claimant's
witness statement deals with, unless the Court Pack or other evidence
already does. -/
structure NVCWitnessStatement where
  /-- (i) the need to hire a vehicle. -/
  needToHire : Bool
  /-- (ii) the need to hire that type of vehicle. -/
  needForType : Bool
  /-- (iii) why it was hired for that period. -/
  period : Bool
  /-- (iii) where the claimant relies on the time to repair or examine their
  own vehicle: the steps taken to speed up the process and monitor progress. -/
  stepsToSpeedUp : Bool
  /-- (iv) where impecuniosity and a credit hire arrangement are asserted and
  not agreed: a statement to that effect. -/
  impecuniosityStated : Bool
  deriving DecidableEq, Repr

def NVCWitnessStatement.complete (w : NVCWitnessStatement)
    (reliesOnRepairTime impecuniosityDisputed : Bool) : Bool :=
  w.needToHire && w.needForType && w.period
    && (!reliesOnRepairTime || w.stepsToSpeedUp)
    && (!impecuniosityDisputed || w.impecuniosityStated)

/-- Section 4 direction 6, Section 5 direction 4: the documents on
impecuniosity, so far as in the claimant's possession or obtainable. -/
structure ImpecuniosityDocs where
  /-- (i) wage slips or equivalent for three months before the accident and
  the period of hire. -/
  income : Bool
  /-- (ii) bank and credit card statements for the same period. -/
  statements : Bool
  /-- (iii) details of all investments at the date of the accident. -/
  investments : Bool
  deriving DecidableEq, Repr

/-- The claimant may rely on impecuniosity only if (a) the defendant does not
dispute it or (b) the documents are filed and served in time. -/
def mayRelyOnImpecuniosity (defendantDisputes : Bool) (d : ImpecuniosityDocs)
    (filedByDeadline : Bool) : Bool :=
  !defendantDisputes || (d.income && d.statements && d.investments && filedByDeadline)

/-- The period the income and statement documents must cover: three months
before the accident and the period of hire.

Modelling choice: "three months pre-accident" is counted on the
corresponding-date rule, so documents from `start` cover it if `start`
plus three months is on or before the accident. -/
abbrev coversPeriod (accident hireEnd start finish : Date) : Prop :=
  (start.addMonths 3).num ≤ accident.num ∧ hireEnd.num ≤ finish.num

/-- An undisputed claim of impecuniosity needs no documents. -/
theorem undisputed_needs_nothing (d : ImpecuniosityDocs) (f : Bool) :
    mayRelyOnImpecuniosity false d f = true := rfl

/-- Section 4 direction 7, Section 5 direction 5: the heads for which
supporting documents must be filed and served if not in the Court Pack. -/
inductive AdditionalHead
  | repairs | writeOff | recovery | storage
  deriving DecidableEq, Repr

/-- The heads for which documents are still needed. -/
def documentsNeeded (claimed inPack : List AdditionalHead) : List AdditionalHead :=
  claimed.filter (fun h => !inPack.contains h)

/-- Section 4 direction 8(iii), Section 5 direction 6(iii): what a hire rate
witness statement contains. -/
structure HireSurvey where
  /-- (a) who conducted the survey. -/
  who : Bool
  /-- (b) when and how it was conducted. -/
  whenAndHow : Bool
  /-- (c) whether comparable vehicles were available and the cost, in a table
  of daily and weekly rates, collision damage waiver or third party insurance
  and extras. -/
  availabilityAndCost : Bool
  /-- The full terms and conditions are attached. -/
  termsAttached : Bool
  deriving DecidableEq, Repr

def HireSurvey.complete (h : HireSurvey) : Bool :=
  h.who && h.whenAndHow && h.availabilityAndCost && h.termsAttached

/-- Section 4 direction 8(ii), Section 5 direction 6(ii): if hire rates are not
agreed, each party may rely on one witness statement of basic hire rates. -/
def hireRateStatementsAllowed (ratesAgreed : Bool) : Nat := if ratesAgreed then 0 else 1

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- An order served on Thursday 23 December 2027: an application to set it
aside must arrive by Thursday 30 December 2027 (7 days, every day counting,
including the Christmas bank holidays). -/
example : setAsideInTime ew (ymd 2027 12 23) (ymd 2027 12 30) := by decide
example : ¬ setAsideInTime ew (ymd 2027 12 23) (ymd 2027 12 31) := by decide

/-- A hearing on Monday 7 June 2027: a draft of directions is due by Sunday
30 May (7 clear days). -/
example : draftDirectionsInTime ew (ymd 2027 6 7) (ymd 2027 5 30) := by decide
example : ¬ draftDirectionsInTime ew (ymd 2027 6 7) (ymd 2027 5 31) := by decide

/-- A filing deadline of 4pm on 14 May 2027: 3:59pm that day is in time, 4:01pm
is not. -/
example : byFourPm (ymd 2027 5 14) (Instant.at (ymd 2027 5 14) 15 59) := by decide
example : ¬ byFourPm (ymd 2027 5 14) (Instant.at (ymd 2027 5 14) 16 1) := by decide

/-- An accident on 15 March 2027 with hire ending on 30 April 2027: statements
from 15 December 2026 to 30 April 2027 cover the period; statements starting
on 16 December 2026 do not. -/
example : coversPeriod (ymd 2027 3 15) (ymd 2027 4 30) (ymd 2026 12 15) (ymd 2027 4 30) := by decide
example : ¬ coversPeriod (ymd 2027 3 15) (ymd 2027 4 30) (ymd 2026 12 16) (ymd 2027 4 30) := by
  decide

end Directions
end PD27B
end CPR
