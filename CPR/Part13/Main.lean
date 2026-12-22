import CPR.Part12.DefaultJudgment
import CPR.Part12.Rest

/-!
# CPR Part 13: setting aside or varying default judgment

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/13>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part13>
(page "Updated: Wednesday, 14 April 2021").

| Rule | Subject | Status |
|---|---|---|
| r 13.1 | Scope | structural |
| r 13.2 | Cases where the court must set aside | formalised (over `Part12.Claim`) |
| r 13.3 | Cases where the court may set aside or vary | formalised (when the power exists; promptness as a mandatory consideration) |
| r 13.4 | Procedure: transfer to home court, preferred hearing centre, evidence | formalised ((1C) correspondence is structural) |
| r 13.5 | (Claimant's duty to apply to set aside judgment) | revoked (S.I. 2004/1306, r 21(a), from 30 June 2004) |
| r 13.6 | Abandoned claim restored | formalised |

r 13.6 uses the r 12.4 model of the remedies sought (`Part12.Sought`,
`CPR/Part12/Rest.lean`).

## Source check

The definitive text is
<https://www.legislation.gov.uk/uksi/1998/3132/part/13> ("up to date with all
changes known to be in force on or before 14 December 2026"). The page's
"outstanding changes" box lists only the insertion of rr 77.1A(c) and 77.2A
by S.I. 2026/97, which do not touch Part 13. Differences from the
justice.gov.uk text ("Updated: Wednesday, 14 April 2021"):

* r 13.4(1B)(b) [QA r13-4-1b-b-justice]: the claim must have been started
  in the "Civil National Business Centre" (substituted for "County Court
  Money Claims Centre" by S.I. 2023/788, r 6, from 14 August 2023).
  justice.gov.uk still prints "County Court Money Claims Centre". The field
  is `Venue.startedInCNBC`.
* r 13.4(1)(c) [QA r13-4-1-c-justice]: legislation.gov.uk reads "the claim
  has not been transferred or, in the County Court, sent to another
  defendant's home court ...; and". justice.gov.uk still prints after "home
  court" the words "under rule 14.12 (admission – determination of rate of
  payment by judge) or rule 26.2 (automatic transfer)", omitted by
  S.I. 2011/3103, r 6(a), from 19 March 2012. Any earlier transfer or sending
  to another defendant's home court counts (`Venue.notAlreadyTransferred`).
* r 13.1 [QA r13-1-note-justice]: justice.gov.uk still prints the note
  "(CCR Order 22 r.10 sets out the procedure for varying the rate at which a
  judgment debt must be paid)", omitted by S.I. 2014/407, r 9(a), from
  22 April 2014; legislation.gov.uk shows the omission. No effect on the
  model (`scope`).
* r 13.4(1C) [QA b3-part13]: justice.gov.uk prints it after r 13.4(3);
  legislation.gov.uk prints it after r 13.4(1B). No effect.
* r 13.5 [QA part13-contents]: revoked by S.I. 2004/1306, r 21(a), from
  30 June 2004, and shown as revoked in the body of the Part. The
  legislation.gov.uk contents table still lists "Claimant’s duty to apply to
  set aside judgment | Rule 13.5".
* r 13.6(b) [QA r13-6-b]: both sites cite "rule 12.4(3)". Since Part 12 was
  substituted by S.I. 2022/101 (6 April 2022) the abandonment provision is
  r 12.4(4), and r 12.4(3) requires an application under Part 23. See
  `restored` and `restoredLiteral_never`.
-/

namespace CPR
namespace Part13

open Date Part02 Part07 Part12

/-! ## r 13.2: mandatory setting aside -/

/-- r 12.1: which default the judgment was entered for. -/
inductive Kind
  | inDefaultOfAcknowledgment
  | inDefaultOfDefence
  deriving DecidableEq, Repr

/-- A judgment entered under Part 12. -/
structure EnteredJudgment where
  claim : Claim
  enteredOn : Date
  kind : Kind
  /-- r 13.2(c): the whole of the claim was satisfied before judgment was
  entered. -/
  satisfiedBeforeJudgment : Bool

namespace EnteredJudgment

/-- The r 12.3 conditions relevant to the kind of judgment entered: r 12.3(1)
or (2)(a), together with r 12.3(3).

Modelling choice: r 12.3(3) speaks of "the time the court is considering the
issue"; that time is taken to be the date judgment was entered. -/
abbrev rule12_3Satisfied (j : EnteredJudgment) : Prop :=
  (match j.kind with
    | .inDefaultOfAcknowledgment => j.claim.defaultOfAcknowledgment j.enteredOn
    | .inDefaultOfDefence => j.claim.defaultOfDefence j.enteredOn)
  ∧ j.claim.bars.any j.claim.moneyClaim = false

instance (j : EnteredJudgment) : Decidable j.rule12_3Satisfied := by
  unfold rule12_3Satisfied; split <;> infer_instance

/-- r 13.2: the court must set the judgment aside.

Modelling choice: r 13.2 is confined to the r 12.3 conditions and prior
satisfaction. A judgment entered in breach of r 12.2 (excluded claims) or
r 6.17(2)(b) (no certificate of service) is not within r 13.2 on its words
and is left to r 13.3 ("some other good reason"). -/
abbrev mustSetAside (j : EnteredJudgment) : Prop :=
  ¬ j.rule12_3Satisfied ∨ j.satisfiedBeforeJudgment = true

/-- r 12.3 read as a whole (either kind of default, and no r 12.3(3) bar). -/
abbrev rule12_3Holds (c : Claim) (t : Date) : Prop :=
  (c.defaultOfAcknowledgment t ∨ c.defaultOfDefence t) ∧ c.bars.any c.moneyClaim = false

/-- **r 13.2**: a default judgment entered on a day when the r 12.3
conditions were not met must be set aside, whichever kind of default
judgment it purports to be. -/
theorem wrongly_entered_must_set_aside (j : EnteredJudgment)
    (h : ¬ rule12_3Holds j.claim j.enteredOn) : j.mustSetAside := by
  left
  rintro ⟨hk, hb⟩
  apply h
  cases hj : j.kind <;> simp only [hj] at hk
  · exact ⟨.inl hk, hb⟩
  · exact ⟨.inr hk, hb⟩

/-- **r 13.2** stated against `Part12.Claim.mayObtainDefaultJudgment`: if on
the day judgment was entered the claimant could not obtain default judgment,
and the reason was not r 12.2 or r 6.17 (those conditions held), the court
must set it aside. -/
theorem must_set_aside_when_not_obtainable (j : EnteredJudgment)
    (hex : j.claim.exclusions.any = false)
    (hcert : j.claim.claimantServed = true → j.claim.certificateOfServiceFiled = true)
    (hno : ¬ j.claim.mayObtainDefaultJudgment j.enteredOn) : j.mustSetAside := by
  apply wrongly_entered_must_set_aside
  rintro ⟨hd, hb⟩
  exact hno ⟨hex, hcert, hd, hb⟩

/-- r 13.2(a): a judgment in default of acknowledgment entered after the
defendant had acknowledged service must be set aside, even if a judgment in
default of defence could properly have been entered that day. -/
theorem ack_judgment_after_aos_set_aside (j : EnteredJudgment)
    (hk : j.kind = .inDefaultOfAcknowledgment) (ha : j.claim.aosBy j.enteredOn = true) :
    j.mustSetAside := by
  left
  rintro ⟨hc, -⟩
  simp only [hk] at hc
  simp_all

/-- r 13.2: a defence filed before judgment, even out of time, makes the
judgment one that must be set aside. -/
theorem defence_before_judgment_set_aside (j : EnteredJudgment)
    (hd : j.claim.defenceBy j.enteredOn = true) : j.mustSetAside := by
  apply wrongly_entered_must_set_aside
  rintro ⟨(⟨-, h, -⟩ | ⟨-, h, -⟩), -⟩ <;> simp_all

/-- r 13.2: a judgment entered before the acknowledgment period expired
(r 12.3(1)(b)) must be set aside. -/
theorem premature_judgment_set_aside (j : EnteredJudgment)
    (ht : j.enteredOn.num ≤ j.claim.aosDeadline.num) : j.mustSetAside := by
  apply wrongly_entered_must_set_aside
  have := Part15.aosDeadline_le j.claim.claimFormServed j.claim.particulars true
    j.claim.defenceExtension
  rintro ⟨(⟨-, -, h⟩ | ⟨-, -, h⟩), -⟩
  · omega
  · simp only [Claim.defenceDeadline, Claim.aosDeadline] at *; omega

/-- r 13.2(a)–(c): a judgment for a claim the defendant had paid in full must
be set aside. If the whole claim, including costs, was satisfied when judgment
was entered, the r 12.3(3)(b) condition was not met (r 13.2(a) or (b),
according to the kind of judgment). If the whole of the claim was satisfied
before judgment was entered, r 13.2(c) applies. -/
theorem satisfied_claim_set_aside (j : EnteredJudgment)
    (h : j.claim.bars.claimSatisfied = true ∨ j.satisfiedBeforeJudgment = true) :
    j.mustSetAside := by
  rcases h with h | h
  · left; rintro ⟨-, hb⟩; simp [Bars.any, h] at hb
  · exact .inr h

/-- A properly entered judgment, of the right kind, with the claim
unsatisfied, is not within r 13.2. -/
theorem proper_judgment_not_mandatory (j : EnteredJudgment) (h : j.rule12_3Satisfied)
    (hs : j.satisfiedBeforeJudgment = false) : ¬ j.mustSetAside := by
  rintro (h' | h') <;> simp_all

end EnteredJudgment

/-! ## r 13.3: discretionary setting aside or variation -/

/-- An application to set aside or vary a default judgment. -/
structure Application where
  judgment : EnteredJudgment
  /-- r 13.3(1)(a): the defendant has a real prospect of successfully
  defending the claim. -/
  realProspect : Bool
  /-- r 13.3(1)(b): some other good reason why (i) the judgment should be set
  aside or varied, or (ii) the defendant should be allowed to defend. -/
  otherGoodReason : Bool
  /-- r 13.4(3): an application under r 13.3 must be supported by evidence. -/
  supportedByEvidence : Bool
  /-- r 13.3(2): whether the application was made promptly. A matter the
  court must have regard to, not a condition of the power. -/
  madePromptly : Bool

namespace Application

/-- r 13.3(1): the court *may* set aside or vary "in any other case", i.e.
where r 13.2 does not compel it, if there is a real prospect of defending or
some other good reason, on an application supported by evidence (r 13.4(3)). -/
abbrev discretionAvailable (a : Application) : Prop :=
  ¬ a.judgment.mustSetAside
    ∧ (a.realProspect = true ∨ a.otherGoodReason = true)
    ∧ a.supportedByEvidence = true

/-- The court has power to set the judgment aside: it must (r 13.2) or it
may (r 13.3). -/
abbrev courtMaySetAside (a : Application) : Prop :=
  a.judgment.mustSetAside ∨ a.discretionAvailable

/-- r 13.3(1): with no real prospect and no other good reason, a properly
entered judgment cannot be set aside. -/
theorem no_ground_no_power (a : Application) (hp : a.realProspect = false)
    (hr : a.otherGoodReason = false) (hm : ¬ a.judgment.mustSetAside) :
    ¬ a.courtMaySetAside := by
  rintro (h | ⟨-, h, -⟩)
  · exact hm h
  · simp_all

/-- A wrongly entered judgment can be set aside whatever the merits, the
evidence or the delay: r 13.2 needs no real prospect and does not look at
promptness. -/
theorem wrongly_entered_regardless_of_delay (a : Application)
    (h : ¬ EnteredJudgment.rule12_3Holds a.judgment.claim a.judgment.enteredOn) :
    a.courtMaySetAside :=
  .inl (EnteredJudgment.wrongly_entered_must_set_aside _ h)

/-- Delay alone does not remove the r 13.3 power: promptness is a factor to
which the court must have regard (r 13.3(2)), not a precondition. -/
theorem delay_not_a_bar (a : Application) (hp : a.realProspect = true)
    (he : a.supportedByEvidence = true) (hm : ¬ a.judgment.mustSetAside) :
    { a with madePromptly := false }.courtMaySetAside :=
  .inr ⟨hm, .inl hp, he⟩

end Application

/-- r 13.3(2): a discretionary decision is properly made only if the court
had regard to whether the application was made promptly. (The list of matters
is introduced by "include", so it is not exhaustive.) -/
structure Decision where
  hadRegardToPromptness : Bool
  hadRegardToOtherMatters : Bool
  /-- r 3.1(3): conditions may be attached to the order. -/
  conditionsAttached : Bool
  deriving Repr

def Decision.properlyMade (d : Decision) : Bool := d.hadRegardToPromptness

/-! ## r 13.4: procedure -/

/-- The facts relevant to where the application is heard. -/
structure Venue where
  /-- (1)(a), (1B)(a): the claim is for a specified amount of money. -/
  specifiedAmount : Bool
  /-- (1)(b): judgment obtained in a court other than the defendant's home
  court. -/
  notDefendantsHomeCourt : Bool
  /-- (1)(c): the claim has not been transferred or, in the County Court,
  sent to another defendant's home court.

  [QA r13-4-1-c-justice] legislation.gov.uk has no words after "home court"
  (the words "under rule 14.12 (admission – determination of rate of payment
  by judge) or rule 26.2 (automatic transfer)" were omitted by
  S.I. 2011/3103, r 6(a), from 19 March 2012); justice.gov.uk still prints
  them. Any transfer or sending to another defendant's home court counts. -/
  notAlreadyTransferred : Bool
  /-- (1)(d), (1B)(d): the defendant is an individual. -/
  defendantIndividual : Bool
  /-- (2): commenced in a specialist list. -/
  specialistList : Bool
  /-- (1B)(b): the claim has been started in the Civil National Business
  Centre.

  [QA r13-4-1b-b-justice] S.I. 2023/788, r 6 (from 14 August 2023)
  substituted "Civil National Business Centre" for "County Court Money Claims
  Centre". justice.gov.uk still prints "(b) the claim has been started in the
  County Court Money Claims Centre;". -/
  startedInCNBC : Bool
  /-- (1B)(c): not yet sent to a County Court hearing centre. -/
  notSentToHearingCentre : Bool
  deriving Repr

/-- r 13.4(1), (2): the application is transferred (High Court) or sent
(County Court) to the defendant's home court. -/
def Venue.toHomeCourt (v : Venue) : Bool :=
  v.specifiedAmount && v.notDefendantsHomeCourt && v.notAlreadyTransferred
    && v.defendantIndividual && !v.specialistList

/-- r 13.4(1B): the application is sent to the preferred hearing centre;
r 13.4(1C): later correspondence goes there too. -/
def Venue.toPreferredHearingCentre (v : Venue) : Bool :=
  v.specifiedAmount && v.startedInCNBC && v.notSentToHearingCentre && !v.defendantIndividual

/-- r 13.4(1) and (1B) never both apply: one needs an individual defendant,
the other a defendant who is not. -/
theorem venues_exclusive (v : Venue) :
    !(v.toHomeCourt && v.toPreferredHearingCentre) = true := by
  cases h : v.defendantIndividual <;>
    simp [Venue.toHomeCourt, Venue.toPreferredHearingCentre, h]

/-! ## r 13.6: abandoned claim restored -/

/-- r 13.6(a): the claimant claimed a remedy in addition to one specified in
r 12.4(1) (money, or goods with the alternative of paying their value). The
remedies claimed are `Part12.Sought.remedies`. -/
def additionalRemedyClaimed (s : Part12.Sought) : Bool :=
  (s.remedies.specifiedAmount || s.remedies.unspecifiedAmount
    || s.remedies.goodsWithValueAlternative) && s.remedies.otherRemedy

/-- r 13.6: the abandoned claim is restored when the default judgment is set
aside, where (a) the claimant claimed a remedy in addition to one in
r 12.4(1) and (b) abandoned that claim in the request for judgment
(`Part12.Sought.otherRemedyAbandoned`).

[QA r13-6-b] r 13.6(b) on both sites reads "abandoned his claim for that
remedy in order to obtain default judgment on request in accordance with
rule 12.4(3)". Since Part 12 was substituted by S.I. 2022/101 (6 April
2022), r 12.4(3) requires "an application in accordance with Part 23", and
the abandonment provision ("abandons that claim in their request for
judgment") is r 12.4(4). Modelling choice: the cross-reference is read as
r 12.4(4), so the condition is that the other remedy was abandoned
(`Part12.Sought.otherRemedyAbandoned`). `restoredLiteral_never` shows the
literal reading. -/
def restored (s : Part12.Sought) (setAside : Bool) : Bool :=
  additionalRemedyClaimed s && s.otherRemedyAbandoned && setAside

/-- [QA r13-6-b] r 13.6(b) read literally: the other remedy was abandoned
to obtain default judgment "on request in accordance with rule 12.4(3)".
r 12.4(3) is the application route (`Part12.Procedure.application`), so the
judgment must be one obtained both on request and by application. -/
def restoredLiteral (s : Part12.Sought) (setAside : Bool) : Bool :=
  additionalRemedyClaimed s && s.otherRemedyAbandoned
    && (s.procedure == .request && s.procedure == .application) && setAside

/-- [QA r13-6-b] Read literally, r 13.6 never restores an abandoned claim:
no judgment is obtained on request under the paragraph that requires an
application. -/
theorem restoredLiteral_never (s : Part12.Sought) (b : Bool) :
    restoredLiteral s b = false := by
  cases h : s.procedure <;> simp [restoredLiteral, h]

theorem restored_iff (s : Part12.Sought) (h1 : additionalRemedyClaimed s = true)
    (h2 : s.otherRemedyAbandoned = true) (b : Bool) : restored s b = b := by
  simp [restored, h1, h2]

/-- r 13.6 with r 12.4(4): a claimant who abandoned the other remedy could
use the request procedure (if nothing else required an application), and
gets that remedy back if the judgment is set aside. -/
theorem abandoned_request_restored (s : Part12.Sought) (h1 : additionalRemedyClaimed s = true)
    (h2 : s.otherRemedyAbandoned = true) (hcost : s.costsOnly ≠ .other)
    (hc : s.cases.required s.kind = false) :
    s.procedure = .request ∧ restored s true = true :=
  ⟨Part12.abandoning_other_remedy s h2 hcost hc, by simp [restored, h1, h2]⟩

/-! ## r 13.1: scope -/

/-- r 13.1: Part 13 applies to judgments entered under Part 12. Structural:
`EnteredJudgment` is that judgment.

[QA r13-1-note-justice] The note to r 13.1 on CCR Order 22 r 10 was
omitted by S.I. 2014/407, r 9(a), from 22 April 2014; justice.gov.uk still
prints it. -/
def scope : String := "judgments entered under Part 12"

/-! ## Examples

The claim form, with particulars, is deemed served on Thursday 6 March 2025;
the last day for acknowledging service is 20 March (r 10.3). -/

def baseClaim : Claim where
  cal := Calendar.englandWales
  issued := ofYMD 2025 3 3
  claimFormServed := ofYMD 2025 3 6
  particulars := .withClaimForm
  aosFiledOn := none
  defenceFiledOn := none
  defenceExtension := .none
  moneyClaim := true
  exclusions := ⟨false, false, false⟩
  bars := ⟨false, false, false, false⟩
  claimantServed := true
  certificateOfServiceFiled := true

/-- Judgment entered on 20 March, the last day for acknowledging service, is
premature, so it must be set aside. -/
example : (EnteredJudgment.mk baseClaim (ofYMD 2025 3 20) .inDefaultOfAcknowledgment false).mustSetAside := by
  decide

/-- Judgment entered on 21 March is regular, and r 13.2 does not apply. -/
example : ¬ (EnteredJudgment.mk baseClaim (ofYMD 2025 3 21) .inDefaultOfAcknowledgment false).mustSetAside := by
  decide

/-- The defendant acknowledged on 19 March; judgment "in default of
acknowledgment" entered on 21 March must be set aside. -/
example : (EnteredJudgment.mk { baseClaim with aosFiledOn := some (ofYMD 2025 3 19) }
    (ofYMD 2025 3 21) .inDefaultOfAcknowledgment false).mustSetAside := by
  decide

/-- A defence filed late, on 25 March, but before judgment was entered on
26 March means that the judgment must be set aside. -/
example : (EnteredJudgment.mk { baseClaim with defenceFiledOn := some (ofYMD 2025 3 25) }
    (ofYMD 2025 3 26) .inDefaultOfAcknowledgment false).mustSetAside := by
  decide

/-- The judgment is regular and the defendant, who has a real prospect of
defending, did not apply promptly. The r 13.3 power still exists. -/
example : (Application.mk (EnteredJudgment.mk baseClaim (ofYMD 2025 3 21)
    .inDefaultOfAcknowledgment false) true false true false).courtMaySetAside := by
  decide

/-- [QA r13-6-b] A claim for £5,000 and an injunction; the claimant abandons
the injunction in a request for judgment in default of defence (r 12.4(4)),
and the judgment is set aside. Read as r 12.4(4), the injunction claim is
restored; read literally, it is not. -/
example :
    let s : Part12.Sought := ⟨.inDefaultOfDefence, ⟨true, false, false, true⟩, true,
      .notCostsOnly, ⟨false, false, false, false, false, false, false⟩⟩
    s.procedure = .request ∧ restored s true = true ∧ restoredLiteral s true = false := by
  decide

end Part13
end CPR
