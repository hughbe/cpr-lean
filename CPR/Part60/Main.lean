import CPR.Part15.Rest
import CPR.Part29.Main
import CPR.Part40.Main

/-!
# CPR Part 60: Technology and Construction Court Claims

Sources: <https://www.legislation.gov.uk/uksi/1998/3132/part/60> (stated to be
up to date with all changes in force on or before 14 December 2026; this is
the text modelled) compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part60>
(page "Updated: Monday, 30 January 2017", although it already contains the
r 60.8 inserted from 1 October 2026 by S.I. 2026/817).

Differences between the two texts (none of substance):
* r 60.1(5): justice.gov.uk "will be dealt with:" and "(i) ... otherwise,
  or"; legislation.gov.uk "will be dealt with—" and "otherwise; or"
  [QA b3-part60].
* r 60.5(b): justice.gov.uk ends "parties;", legislation.gov.uk "parties,"
  [QA b3-part60].
* r 60.8: justice.gov.uk ends with a stray closing quotation mark (".”.")
  and prints no heading in the body; legislation.gov.uk has the heading
  "Enforcement" [QA b3-part60].
* r 60.1(4): both texts read "TCC claims include all official referees'
  business referred to in section 68(1)(a) of the Supreme Court Act 1981"
  (renamed the Senior Courts Act 1981 by the Constitutional Reform Act 2005,
  Sch 11); justice.gov.uk attaches footnote "1981 c.54". CRA 2005 Sch 11
  para 1(2) substitutes "Senior Courts Act 1981" for those words "wherever
  they occur in any enactment", and s 140(1)(c) makes "enactment" include
  subordinate legislation; the words were in the CPR on 1 October 2009, so
  the law already reads "Senior Courts Act 1981" and legislation.gov.uk has
  not applied the change [QA r60-1-4].

Practice Direction 60 lists the County Court hearing centres of r 60.4(c),
examples of TCC claims, and the variations of Part 29 referred to in
r 60.6(2). In this file those are inputs. PD 60 is modelled in
`CPR/PD/PD60.lean`.

| Rule | Subject | Status |
|---|---|---|
| r 60.1 | Scope; "TCC claim", "Technology and Construction Court", "TCC judge"; when a claim may be brought as a TCC claim; official referees' business; who deals with TCC claims | formalised |
| r 60.2 | TCC claims form a specialist list; judge in charge | structural |
| r 60.3 | CPR apply unless Part 60 or a PD provides otherwise | structural |
| r 60.4 | Where a TCC claim must be issued | formalised (PD 60 list of hearing centres taken as input; `PD60.venuePermitted` in `CPR/PD/PD60.lean` supplies it) |
| r 60.5 | Reply within 21 days after service of the defence | formalised |
| r 60.6 | Multi-track; Part 26 disapplied; Part 29 and PD 29 apply save as varied by PD 60 | formalised (PD 60 variations are an input here; `PD60.part29Applies` in `CPR/PD/PD60.lean` supplies them) |
| r 60.7 | Judgments and orders drawn up by the parties; consent order drafts; r 40.6 disapplied | formalised |
| r 60.8 | Enforcement of money judgments of the TCC in London by a KBD Master | formalised |

Counts (8 rules): formalised 6, partial 0, structural 2 (rr 60.2, 60.3),
omitted/revoked 0.

Part 60 leaves the acknowledgment (r 10.3) and defence (rr 15.4–15.5)
periods untouched; it changes only the reply (r 15.8). The theorems below
show that the TCC defence deadline *is* the Part 15 deadline, that the TCC reply time is
independent of the directions questionnaire to which r 15.8(a) ties it, and
that, unlike in the Commercial Court (r 58.13(2)(b)), r 29.5 applies in full,
so the pre-trial check-list date remains protected.
-/

namespace CPR
namespace Part60

open Date Part02

/-! ## r 60.1: TCC claims -/

/-- The facts relevant to r 60.1. -/
structure ClaimFacts where
  /-- r 60.1(3)(a): the claim involves issues or questions which are
  technically complex. -/
  technicallyComplex : Bool
  /-- r 60.1(3)(b): a trial by a TCC judge is desirable. -/
  tccJudgeTrialDesirable : Bool
  /-- r 60.1(4): the claim is official referees' business within s 68(1)(a)
  Supreme Court (now Senior Courts) Act 1981. -/
  officialReferees : Bool
  /-- r 60.1(2)(a)(ii): issued in, or transferred into, the TCC list. -/
  inTCCList : Bool
  deriving Repr

/-- r 60.1(3): a claim may be brought as a TCC claim. -/
abbrev ClaimFacts.mayBeBroughtAsTCC (c : ClaimFacts) : Prop :=
  c.technicallyComplex = true ∨ c.tccJudgeTrialDesirable = true

/-- r 60.1(2)(a), (4): the claim is a TCC claim.

Modelling choice: r 60.1(4) ("TCC claims include all official referees'
business") is read as making official referees' business in the list a TCC
claim whether or not r 60.1(3) is separately satisfied. -/
abbrev ClaimFacts.isTCCClaim (c : ClaimFacts) : Prop :=
  c.inTCCList = true ∧ (c.mayBeBroughtAsTCC ∨ c.officialReferees = true)

/-- r 60.1(1): Part 60 applies to TCC claims. -/
abbrev partApplies (c : ClaimFacts) : Prop := c.isTCCClaim

/-- A technically complex claim not (yet) in the list is not a TCC claim:
issue in or transfer into the list is part of the definition. -/
theorem list_required (c : ClaimFacts) (h : c.inTCCList = false) : ¬ c.isTCCClaim := by
  rintro ⟨h', -⟩; simp_all

theorem official_referees_tcc (c : ClaimFacts) (h1 : c.inTCCList = true)
    (h2 : c.officialReferees = true) : c.isTCCClaim := ⟨h1, .inr h2⟩

/-- r 60.1(5): how a TCC claim is dealt with. -/
structure Handling where
  /-- (5)(a): dealt with in a Technology and Construction Court (a court
  in which TCC claims are dealt with under Part 60 or PD 60, r 60.1(2)(b)). -/
  inTCC : Bool
  /-- (5)(b): by a TCC judge (a judge authorised to hear TCC claims,
  r 60.1(2)(c)). -/
  byTCCJudge : Bool
  /-- (5)(b)(i): Part 60 or PD 60 permits otherwise. -/
  permittedOtherwise : Bool
  /-- (5)(b)(ii): a TCC judge has directed otherwise. -/
  tccJudgeDirectedOtherwise : Bool
  deriving Repr

/-- r 60.1(5).

Modelling choice: the exceptions in (5)(b)(i)–(ii) qualify only (b) (the
judge), not (a) (the court), as the layout of the paragraph suggests. -/
abbrev Handling.compliant (h : Handling) : Prop :=
  h.inTCC = true ∧
    (h.byTCCJudge = true ∨ h.permittedOtherwise = true ∨ h.tccJudgeDirectedOtherwise = true)

/-- r 60.2: TCC claims form a specialist list with an appointed judge in
charge (structural). -/
structure TCCList where
  judgeInCharge : String

/-- r 60.3: a general rule or practice direction applies unless Part 60 or a
practice direction provides otherwise (structural). -/
abbrev generalRuleApplies (displacedByPart60OrPD : Bool) : Prop :=
  displacedByPart60OrPD = false

/-! ## r 60.4: issue -/

/-- Where a claim might be issued. -/
inductive IssueVenue
  /-- r 60.4(a). -/
  | highCourtLondon
  /-- r 60.4(b). -/
  | districtRegistry (name : String)
  /-- r 60.4(c), if specified in PD 60. -/
  | countyCourtHearingCentre (name : String)
  deriving DecidableEq, Repr

/-- r 60.4: a TCC claim must be issued in the High Court in London, a
district registry, or a County Court hearing centre specified in PD 60
(`pdCentres`). -/
abbrev IssueVenue.permitted (pdCentres : List String) : IssueVenue → Prop
  | .highCourtLondon => True
  | .districtRegistry _ => True
  | .countyCourtHearingCentre n => n ∈ pdCentres

instance (pd : List String) (v : IssueVenue) : Decidable (v.permitted pd) := by
  cases v <;> unfold IssueVenue.permitted <;> infer_instance

example : (IssueVenue.countyCourtHearingCentre "Bristol").permitted ["Bristol", "Leeds"] ∧
    ¬ (IssueVenue.countyCourtHearingCentre "Truro").permitted ["Bristol", "Leeds"] ∧
    (IssueVenue.districtRegistry "Truro").permitted [] := by decide

/-! ## Acknowledgment and defence: Part 10 and Part 15 unmodified -/

/-- Part 60 does not modify r 10.3: the TCC acknowledgment deadline. -/
def aosDeadline (claimFormServed : Date) (p : Part07.Particulars) : Date :=
  Part10.deadline claimFormServed p

/-- Part 60 does not modify rr 15.4–15.5: the TCC defence deadline. -/
def defenceDeadline (claimFormServed : Date) (p : Part07.Particulars) (aosFiled : Bool)
    (ext : Part15.Extension) : Date :=
  Part15.deadline claimFormServed p aosFiled ext

/-- In the TCC, as elsewhere, the defence is never due more than 56 days
after service of the particulars absent a court order. -/
theorem defence_le_56 (cf : Date) (p : Part07.Particulars) (aos : Bool) (ext : Part15.Extension) :
    (defenceDeadline cf p aos ext).num ≤ (Part15.particularsServed cf p).num + 56 :=
  Part15.deadline_le_56 cf p aos ext

/-! ## r 60.5: reply -/

/-- A TCC reply. -/
structure Reply where
  filedOn : Date
  /-- Each other party, with the date (if any) the reply was served on it. -/
  service : List (String × Option Date)
  deriving Repr

/-- r 60.5: the last day: 21 days after service of the defence. -/
def replyLastDay (defenceServed : Date) : Date := defenceServed + 21

/-- r 60.5 (modifying r 15.8): the reply is filed, and served on all other
parties, within 21 days after service of the defence.

[QA r60-5-r63-7-c] r 60.5 reads "Part 15 (Defence and Reply) applies to
TCC claims with the modification to rule 15.8 that the claimant must—".
Since Part 15 was substituted from 1 October 2022, the timing of a reply is
r 15.8(a), and r 15.8(b) adds that "the reply should form one document
with any defence to counterclaim". S.I. 2023/105 changed "15.8" to
"15.8(a)" in rr 58.10(1) and 59.9(1) but not here, so read literally the
21-day requirement displaces the whole of r 15.8, r 15.8(b) included
(`tccReplyLiteral`, `rule15_8b_readings_differ`).

Modelling choice: r 60.5 is modelled as replacing the r 15.8(a) timing
only; r 15.8(b) still applies (`tccReplyCompliant`). -/
abbrev Reply.inTime (cal : Calendar) (defenceServed : Date) (r : Reply) : Prop :=
  withinDaysAfter cal 21 defenceServed r.filedOn ∧
    ∀ s ∈ r.service, ∃ d, s.2 = some d ∧ withinDaysAfter cal 21 defenceServed d

theorem replyFiledInTime_iff (cal : Calendar) (ds d : Date) :
    withinDaysAfter cal 21 ds d ↔ ds.num ≤ d.num ∧ d.num ≤ (replyLastDay ds).num := by
  rw [withinDaysAfter_long cal (by decide)]
  simp [replyLastDay]

/-- A TCC reply on the literal reading of r 60.5: the 21-day requirement
replaces the whole of r 15.8 [QA r60-5-r63-7-c]. -/
abbrev tccReplyLiteral (cal : Calendar) (defenceServed : Date) (r : Part15.Reply) : Prop :=
  Reply.inTime cal defenceServed ⟨r.filedOn, r.service⟩

/-- A TCC reply on the reading the model adopts: the 21-day requirement
replaces r 15.8(a), and r 15.8(b) (one document with a defence to
counterclaim due the same day) still applies. -/
abbrev tccReplyCompliant (cal : Calendar) (defenceServed : Date) (r : Part15.Reply) : Prop :=
  tccReplyLiteral cal defenceServed r ∧ r.formExpected

/-- [QA r60-5-r63-7-c] The readings differ: a reply filed and served on
Monday 23 March 2026, 21 days after a defence served on Monday 2 March, as a
separate document from a defence to counterclaim due the same day, meets
r 60.5 read literally but not r 15.8(b). -/
theorem rule15_8b_readings_differ :
    let r : Part15.Reply := ⟨ofYMD 2026 3 23, ofYMD 2026 4 1, [("D", some (ofYMD 2026 3 23))],
      some (ofYMD 2026 3 23, ofYMD 2026 3 23), false⟩
    tccReplyLiteral Calendar.englandWales (ofYMD 2026 3 2) r ∧
      ¬ tccReplyCompliant Calendar.englandWales (ofYMD 2026 3 2) r := by decide

/-- A reply in time under r 60.5 is never filed more than 21 days after the
defence was served, whenever any directions questionnaire is filed. -/
theorem reply_within_21 (cal : Calendar) (ds : Date) (r : Reply) (h : r.inTime cal ds) :
    r.filedOn.num ≤ ds.num + 21 := by
  have := (replyFiledInTime_iff cal ds r.filedOn).1 h.1
  simpa [replyLastDay] using this.2

/-- r 60.5 against r 15.8(a): a reply filed with the directions
questionnaire and served the same day satisfies r 15.8(a), but if that is
30 days after service of the defence it is out of time in the TCC. In the
example, the defence is served on Monday 2 March 2026 and the reply and
questionnaire are filed and served on Wednesday 1 April 2026. -/
example :
    let r : Part15.Reply :=
      ⟨ofYMD 2026 4 1, ofYMD 2026 4 1, [("D", some (ofYMD 2026 4 1))], none, false⟩
    r.mandatoryStepsMet ∧
      ¬ Reply.inTime Calendar.englandWales (ofYMD 2026 3 2) ⟨r.filedOn, r.service⟩ := by
  decide

/-- ... and a reply filed and served on Monday 23 March 2026 is in time. -/
example : Reply.inTime Calendar.englandWales (ofYMD 2026 3 2)
    ⟨ofYMD 2026 3 23, [("D1", some (ofYMD 2026 3 23)), ("D2", some (ofYMD 2026 3 20))]⟩ := by
  decide

/-! ## r 60.6: case management -/

/-- r 60.6(1): every TCC claim is treated as allocated to the multi-track
(and Part 26 does not apply). -/
def track : Track := .multi

theorem part29_scope : Part29.partApplies track := rfl

/-- r 60.6(2): Part 29 and PD 29 apply, save where varied by or
inconsistent with PD 60 (modelled as `variedByPD60`). -/
abbrev part29ProvisionApplies (variedByPD60 : Bool) : Prop := variedByPD60 = false

/-- r 60.6(2) with r 29.5: the parties' power to vary dates by agreement is
exactly that of r 29.5 (PD 60 variations aside). -/
abbrev permitted (tt : Part29.Timetable) (v : Part29.AgreedVariation) : Prop := v.permitted tt

/-- r 29.5(1)(c) applies in the TCC (unlike the Commercial Court, r 58.13(2)(b)):
the pre-trial check-list date can never be varied by agreement. -/
theorem checklist_protected (tt : Part29.Timetable) (d : Date) (w : Bool) :
    ¬ permitted tt ⟨.protectedDate .checklistReturn, d, w⟩ :=
  Part29.protected_needs_application tt _ d w

/-! ## r 2.11 -/

/-- The reply limit of r 60.5 is variable by written agreement under r 2.11
(absent a court order); r 29.5, which applies in full, is not. -/
theorem reply_limit_variable :
    (TimeLimit.mk (.rule "60.5") false false).variableByAgreement = true ∧
      (TimeLimit.mk (.rule "29.5") false false).variableByAgreement = false := by decide

/-! ## r 60.7: judgments and orders -/

/-- r 60.7(1): who draws up a judgment or order in a TCC claim.

Modelling choice: orders made on the court's own initiative, and cases where
the court has ordered otherwise (including dispensing with drawing up under
r 40.3(1)(c)), are left to the unmodified r 40.3. -/
def drafter (x : Part40.DrawingUp) : Part40.Drafter :=
  if x.ownInitiative || x.courtOrderedOtherwise || x.dispensed then x.drafter else .party

theorem parties_draw_by_default (x : Part40.DrawingUp) (h1 : x.ownInitiative = false)
    (h2 : x.courtOrderedOtherwise = false) (h3 : x.dispensed = false) : drafter x = .party := by
  simp [drafter, h1, h2, h3]

/-- An order made on the court's own initiative follows r 40.3. -/
theorem own_initiative_general (x : Part40.DrawingUp) (h : x.ownInitiative = true) :
    drafter x = x.drafter := by
  simp [drafter, h]

/-- r 60.7(2): an application for a consent order. -/
structure ConsentApplication where
  draftIncluded : Bool
  partiesConcerned : List String
  signedOnBehalfOf : List String
  deriving Repr

abbrev ConsentApplication.compliant (a : ConsentApplication) : Prop :=
  a.draftIncluded = true ∧ ∀ p ∈ a.partiesConcerned, p ∈ a.signedOnBehalfOf

/-- r 60.7(3): r 40.6 does not apply, so a court officer can never enter a
consent judgment or order administratively. -/
abbrev officerMayEnter (_ : Part40.ConsentOrder) : Prop := False

theorem consent_needs_court (c : Part40.ConsentOrder) : ¬ officerMayEnter c := id

/-! ## r 60.8: enforcement -/

/-- Judges who might exercise enforcement jurisdiction. -/
inductive Judge
  | tccJudge
  | kbdMaster
  | other
  deriving DecidableEq, Repr

/-- r 60.8: a Master of the King's Bench Division may exercise jurisdiction
relating to the enforcement of a money judgment or order of the TCC of the
High Court in London, unless the court otherwise orders.

Modelling choice: r 60.8 adds to, and does not take away, the TCC judges'
own jurisdiction. -/
abbrev mayExerciseEnforcement (j : Judge) (forPaymentOfMoney highCourtLondon
    courtOrderedOtherwise : Bool) : Prop :=
  j = .tccJudge ∨
    (j = .kbdMaster ∧ forPaymentOfMoney = true ∧ highCourtLondon = true ∧
      courtOrderedOtherwise = false)

/-- A Master cannot enforce a judgment of the TCC sitting in a district
registry or County Court hearing centre under r 60.8. -/
theorem master_london_only (m o : Bool) : ¬ mayExerciseEnforcement .kbdMaster m false o := by
  cases m <;> cases o <;> decide

end Part60
end CPR
