import CPR.Part23.Main

/-!
# Practice Direction 57AD: Less Complex Claims and the Certificate of Compliance (Appendices 3, 5 and 7)

Part of the model of Practice Direction 57AD (Disclosure in the Business and
Property Division). The status table, the source and the source check are
in `CPR/PD/PD57AD/Main.lean`. This file covers Appendix 3 (Certificate of
Compliance), Appendix 5 (Less Complex Claims) and Appendix 7 (explanatory
notes and timetable for the Less Complex Claims Disclosure Review Document,
"LCCDRD").

* [QA pd57ad-app7-para10-1] Appendix 7 requires the List of Issues for
  Disclosure to be completed where a LCCDRD is "required under paragraph 10.1
  of Appendix 5"; the LCCDRD is required by Appendix 5 para 10.2
  (`lccdrdRequired`).
* [QA pd57ad-app7-step3] Step 3 of the Appendix 7 timetable runs two
  phrases together without a joining word (`Step3Response`).
* [QA pd57ad-app7-step1] Step 1 of the timetable asks about Models A, B
  and/or D; Step 2 depends on a request for Model D (`Step`).
-/

namespace CPR
namespace PD57AD

open Date Part02 Calendar

/-! ## Appendix 3: Certificate of Compliance -/

/-- Appendix 3: the matters confirmed in the Certificate of Compliance of a
represented party (signed by the legal representative). -/
structure RepresentedCertificate where
  /-- The alternative orders, including whether Extended Disclosure should
  be sought, the Issues for Disclosure and the Models. -/
  alternativeOrders : Bool
  /-- The duties under para 3. -/
  duties : Bool
  /-- The overriding objective that the burden and costs of disclosure are
  reasonable and proportionate. -/
  overridingObjective : Bool
  /-- The likely costs of the disclosure orders sought. -/
  likelyCosts : Bool
  /-- The information in the Disclosure Review Document is true and
  accurate to the best of the signatory's knowledge and belief. -/
  trueAndAccurate : Bool
  deriving DecidableEq, Repr

def RepresentedCertificate.complete (c : RepresentedCertificate) : Bool :=
  c.alternativeOrders && c.duties && c.overridingObjective && c.likelyCosts && c.trueAndAccurate

/-- Appendix 3: the matters confirmed by an unrepresented party. -/
structure UnrepresentedCertificate where
  understandsDuties : Bool
  awareOfOverridingObjective : Bool
  trueAndAccurate : Bool
  deriving DecidableEq, Repr

def UnrepresentedCertificate.complete (c : UnrepresentedCertificate) : Bool :=
  c.understandsDuties && c.awareOfOverridingObjective && c.trueAndAccurate

/-! ## Appendix 5 paras 1–9: designating a Less Complex Claim -/

/-- Appendix 5 para 4: the value, in pounds, below which a claim should be
treated as a Less Complex Claim unless the other para 3 factors indicate the
contrary. -/
def valueThreshold : Nat := 1000000

/-- Appendix 5 paras 3–4: the facts for deciding whether a claim should be
treated as a Less Complex Claim. -/
structure LCCFactors where
  /-- Para 3: a good faith estimate, in pounds, of the total financial value
  at risk with the value of any non-financial relief. -/
  value : Nat
  /-- Para 3: the nature, complexity and likely volume of Extended
  Disclosure indicate that the claim may not benefit from the full
  procedure. -/
  otherFactorsFavour : Bool
  /-- Para 4: the other factors indicate to the contrary. -/
  otherFactorsAgainst : Bool
  deriving DecidableEq, Repr

/-- Appendix 5 para 4: the claim should be treated as a Less Complex Claim.

Modelling choice: below £1,000,000 the claim should be treated as one
unless the other factors indicate the contrary; at or above it, only if the
other factors indicate that it should be. -/
def LCCFactors.shouldBeLCC (f : LCCFactors) : Bool :=
  if f.value < valueThreshold then !f.otherFactorsAgainst else f.otherFactorsFavour

theorem below_threshold (f : LCCFactors) (hv : f.value < valueThreshold)
    (h : f.otherFactorsAgainst = false) : f.shouldBeLCC = true := by
  simp [LCCFactors.shouldBeLCC, hv, h]

/-- A £2,500,000 claim can still be a Less Complex Claim (para 4, second
sentence). -/
example : LCCFactors.shouldBeLCC ⟨2500000, true, false⟩ = true := by decide
example : LCCFactors.shouldBeLCC ⟨999999, false, false⟩ = true ∧
    LCCFactors.shouldBeLCC ⟨1000000, false, false⟩ = false := by decide

/-- Appendix 5 paras 5–9: how a claim becomes a Less Complex Claim. -/
inductive Designation
  /-- Para 5: agreement between all the parties. -/
  | agreement
  /-- Paras 5 and 9: order of the court. -/
  | order
  /-- Neither. -/
  | none
  deriving DecidableEq, Repr

/-- Appendix 5 para 9: without agreement, the appendix applies only if the
court orders it. -/
def appendixApplies : Designation → Bool
  | .none => false
  | _ => true

/-- Appendix 5 para 6: an agreement made before issue takes effect on
service of the claim on the parties to the agreement. -/
def agreementEffective (madeBeforeIssue : Bool) (madeOn : Date) (claimServed : Option Date) :
    Option Date :=
  if madeBeforeIssue then claimServed else some madeOn

/-- Appendix 5 para 6: an agreement may not vary the appendix's provisions
for Extended Disclosure unless approved by court order. -/
abbrev agreedVariationEffective (courtApproved : Bool) : Prop := courtApproved = true

/-- Appendix 5 paras 7–8: a notification that a party wishes the claim to be
treated as a Less Complex Claim. -/
structure Notification where
  /-- Para 7: given by the claimant (by letter or in the particulars of
  claim), or by a defendant (by letter or in its defence). -/
  byClaimant : Bool
  /-- Para 7: the claimant has given a notification. -/
  claimantNotified : Bool
  /-- Para 8: brief reasons for believing the para 3 criteria are met. -/
  briefReasons : Bool
  deriving DecidableEq, Repr

/-- Para 7: a defendant notifies only if the claimant has not; para 8: the
notification gives brief reasons. -/
def Notification.valid (n : Notification) : Bool :=
  (n.byClaimant || !n.claimantNotified) && n.briefReasons

/-- Appendix 5 para 9: an application for an order that the appendix
applies. -/
structure DesignationApplication where
  /-- By application notice. -/
  applicationNotice : Bool
  /-- A fair summary of the parties' competing contentions on the para 3
  criteria. -/
  fairSummary : Bool
  /-- Copies of any relevant correspondence. -/
  correspondence : Bool
  deriving DecidableEq, Repr

def DesignationApplication.complete (a : DesignationApplication) : Bool :=
  a.applicationNotice && a.fairSummary && a.correspondence

/-! ## Appendix 5 paras 10–11: simplified procedure -/

/-- Appendix 5 para 10.1: the Models available in a Less Complex Claim:
A, B and D only. -/
inductive LCCModel
  | A
  | B
  | D
  deriving DecidableEq, Repr

/-- The letter of each Model, for comparison with the main body. -/
def LCCModel.letter : LCCModel → Char
  | .A => 'A'
  | .B => 'B'
  | .D => 'D'

/-- Appendix 5 para 10.1: the letter names an available Model. -/
def lccAvailable (c : Char) : Bool := c == 'A' || c == 'B' || c == 'D'

theorem C_and_E_unavailable : lccAvailable 'C' = false ∧ lccAvailable 'E' = false := by decide

theorem every_lcc_model_available (m : LCCModel) : lccAvailable m.letter = true := by
  cases m <;> decide

/-- Appendix 5 para 10.3: the appendix's requirements (Issues for
Disclosure and the LCCDRD) apply only if a party seeks search-based Extended
Disclosure, which in a Less Complex Claim is Model D. -/
def lccdrdRequired (models : List LCCModel) : Bool := models.contains .D

/-- [QA pd57ad-app7-para10-1] Appendix 7 says the List of Issues for
Disclosure must be completed "in all cases where a LCCDRD is required under
paragraph 10.1 of Appendix 5". The requirement is in Appendix 5 para 10.2
and is limited by para 10.3, as `lccdrdRequired` states. -/
theorem no_lccdrd_for_A_and_B : lccdrdRequired [.A, .B] = false := rfl

/-- Appendix 5 para 10.4: the guidance that only rarely should there be more
than five Issues for Disclosure. -/
def issuesWithinGuidance (n : Nat) : Bool := n ≤ 5

/-! ## Appendix 7: the LCCDRD timetable -/

/-- Appendix 7: the steps of the timetable.

[QA pd57ad-app7-step1] Step 1 asks about "Extended Disclosure Models A, B
and/or D". Para 7.1 of the practice direction, Appendix 5 para 10.3 and
Step 2 depend on a request for search-based Extended Disclosure, which in a
Less Complex Claim is Model D. -/
inductive Step
  /-- Step 1: state whether Models A, B and/or D are likely to be
  requested. -/
  | one
  /-- Step 2: the claimant serves the draft List of Issues for Disclosure
  with the proposed Models. -/
  | two
  /-- Step 3: a party served responds in section 1 of the LCCDRD. -/
  | three
  /-- Step 4: drafts of the LCCDRD are exchanged. -/
  | four
  /-- Step 5: disputes are resolved before the first case management
  conference. -/
  | five
  /-- Step 6: the claimant files the agreed LCCDRD. -/
  | six
  /-- Step 7: each party files a signed Certificate of Compliance. -/
  | seven
  deriving DecidableEq, Repr

/-- The dates from which the timetable runs. -/
structure TimetableDates where
  /-- The close of statements of case. -/
  closeOfStatements : Date
  /-- Service of the draft List of Issues for Disclosure. -/
  draftListServed : Date
  /-- The first case management conference. -/
  cmc : Date
  deriving DecidableEq, Repr

/-- Appendix 7: whether doing step `s` on day `d` is in time. Steps 1–3 run
forward (28, 42 and 21 days); Steps 4, 6 and 7 run back from the conference
(14 days, 5 days, two days); Step 5 is done before the conference. -/
abbrev Step.inTime (cal : Calendar) (t : TimetableDates) (d : Date) : Step → Prop
  | .one => withinDaysAfter cal 28 t.closeOfStatements d
  | .two => withinDaysAfter cal 42 t.closeOfStatements d
  | .three => withinDaysAfter cal 21 t.draftListServed d
  | .four => atLeastDaysBefore cal 14 t.cmc d
  | .five => d.num < t.cmc.num
  | .six => atLeastDaysBefore cal 5 t.cmc d
  | .seven => atLeastDaysBefore cal 2 t.cmc d

/-- Step 6 needs 5 clear days before the conference, and r 2.8(4) can only
add days to them, so the filing is at least 6 calendar days before the
conference. -/
theorem step6_counts_business_days (cal : Calendar) (t : TimetableDates) (d : Date)
    (h : Step.six.inTime cal t d) : d.num + 5 < t.cmc.num := by
  obtain ⟨h1, h2⟩ := h
  have := clearDays_le cal 5 d t.cmc
  omega

/-- Step 3: the response in section 1 of the LCCDRD.

[QA pd57ad-app7-step3] Step 3 asks the party to set out in section 6 "the
reasons why it disagrees with the Issues for Disclosure or Models proposals
of the other party the reasons for the alternative proposals it is
proposing". It is read as asking for both sets of reasons. -/
structure Step3Response where
  /-- The "Issue Agreed" and "Model Agreed" columns of section 1 are
  completed. -/
  columnsCompleted : Bool
  /-- The party disagrees or proposes alternatives. -/
  disagrees : Bool
  /-- Alternative or additional proposals in section 1. -/
  alternativesInSection1 : Bool
  /-- Section 6: the reasons for disagreeing. -/
  reasonsForDisagreement : Bool
  /-- Section 6: the reasons for the alternative proposals. -/
  reasonsForAlternatives : Bool
  deriving DecidableEq, Repr

def Step3Response.complete (r : Step3Response) : Bool :=
  r.columnsCompleted &&
    (!r.disagrees || (r.alternativesInSection1 && r.reasonsForDisagreement && r.reasonsForAlternatives))

/-- Appendix 7: unless agreed or ordered otherwise, the claimant is
responsible for the LCCDRD. If only a defendant seeks Model D, the parties
may agree that a defendant is responsible. -/
inductive Responsible
  | claimant
  | defendant
  deriving DecidableEq, Repr

def responsibleParty (agreedDefendant onlyDefendantSeeksD : Bool) : Responsible :=
  if agreedDefendant && onlyDefendantSeeksD then .defendant else .claimant

/-! ## Dated examples -/

namespace LessComplexExamples

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Statements of case close on Monday 11 January 2027, the draft List is
served on Monday 22 February and the conference is on Thursday 22 April
2027. -/
def t : TimetableDates := ⟨ymd 2027 1 11, ymd 2027 2 22, ymd 2027 4 22⟩

example : Step.one.inTime ew t (ymd 2027 2 8) ∧ ¬ Step.one.inTime ew t (ymd 2027 2 9) := by decide
example : Step.two.inTime ew t (ymd 2027 2 22) ∧ Step.three.inTime ew t (ymd 2027 3 15) := by decide

/-- Step 4 is due by Wednesday 7 April, Step 6 by Wednesday 14 April and
Step 7 by Monday 19 April 2027. -/
example : Step.four.inTime ew t (ymd 2027 4 7) ∧ ¬ Step.four.inTime ew t (ymd 2027 4 8) ∧
    Step.six.inTime ew t (ymd 2027 4 14) ∧ ¬ Step.six.inTime ew t (ymd 2027 4 15) ∧
    Step.seven.inTime ew t (ymd 2027 4 19) ∧ ¬ Step.seven.inTime ew t (ymd 2027 4 20) := by
  decide

end LessComplexExamples

end PD57AD
end CPR
