import CPR.Part26.Main

/-!
# CPR Part 26 (continued): procedure before and after allocation

Transfer, directions questionnaires, stays, mediation, timing of allocation,
complexity bands, reallocation and juries.

Rules 26.2–26.8 and 26.14–26.19. The rule-status table for the whole Part is
in `CPR/Part26/Main.lean`. The sources are those given there (page "Updated:
Saturday, 6 April 2024"). The `## Source check` section of `Main.lean`, which
compares the text with legislation.gov.uk as up to date to 14 December 2026,
covers this file as well. This file also models r 26.6
as modified by the PD 51ZE automatic-referral mediation pilot. The whole of
PD 51ZE is modelled in `CPR/PD/PD51ZE.lean`.
-/

namespace CPR
namespace Part26

open Date Part02
open Part16 (pounds)

/-! ## r 26.2: automatic transfer in the High Court -/

/-- r 26.2(1)–(2): facts deciding whether the High Court automatically
transfers a claim to the defendant's home court. -/
structure HighCourtTransfer where
  /-- (1)(a) a claim for a specified amount of money. -/
  specifiedAmount : Bool
  /-- (1)(b) commenced in a court which is not the defendant's home court. -/
  notDefendantsHomeCourt : Bool
  /-- (1)(c) not transferred to another defendant's home court. -/
  notTransferredElsewhere : Bool
  /-- (1)(d), (5)(b) the defendant (where several, the one whose defence is
  filed first) is an individual. -/
  defendantIndividual : Bool
  /-- (2) commenced in a specialist list. -/
  specialistList : Bool
  deriving DecidableEq, Repr

/-- r 26.2(1)–(2): the rule applies. -/
abbrev HighCourtTransfer.applies (h : HighCourtTransfer) : Prop :=
  h.specifiedAmount = true ∧ h.notDefendantsHomeCourt = true ∧ h.notTransferredElsewhere = true ∧
    h.defendantIndividual = true ∧ h.specialistList = false

/-- r 26.2(3)–(4): the date of transfer: when the defence is filed, or, where
the defence is that the money has been paid (r 15.10), when the court receives
the claimant's notice that the claim should continue (`none` until then). -/
def HighCourtTransfer.transferDate (defenceFiled : Date) (paymentDefence : Bool)
    (claimantNotice : Option Date) : Option Date :=
  if paymentDefence then claimantNotice else some defenceFiled

/-- r 26.2(4): no transfer on a defence of payment until the claimant says the
claim should continue. -/
theorem no_transfer_before_notice (d : Date) :
    HighCourtTransfer.transferDate d true none = none := rfl

/-! ## r 26.3: transfer of money claims within the County Court -/

/-- r 26.3: facts deciding where a County Court money claim is sent, with
hearing centres of any type `C`. -/
structure CCTransfer (C : Type) where
  /-- (3) the relevant defendant is an individual. -/
  defendantIndividual : Bool
  /-- (3) the claim is for a specified sum. -/
  specifiedSum : Bool
  /-- (3) the defendant's home court (where several, that of the defendant
  who first files a defence). -/
  homeCourt : C
  /-- (4) the preferred hearing centre. -/
  preferredCentre : C
  /-- (5) a different hearing centre named on the relevant party's directions
  questionnaire (the defendant under (3), the claimant under (4)). -/
  dqCentre : Option C
  /-- (6)(a) the claim was started at the Civil National Business Centre. -/
  startedAtCNBC : Bool
  /-- (6)(b) a court officer has provisionally chosen the multi-track (r 26.4). -/
  provisionallyMulti : Bool
  /-- (6)(c) hearing centres listed in PD 26 para 19. -/
  listedInPD26 : C → Bool
  /-- (6) the County Court at Central London. -/
  centralLondon : C

/-- r 26.3(3)–(6): where the claim must be sent at the relevant time.

Modelling choice: the (6)(c) test is applied to the centre that (3)–(5)
would otherwise select. -/
def CCTransfer.destination {C : Type} (t : CCTransfer C) : C :=
  let base := if t.defendantIndividual && t.specifiedSum then t.homeCourt else t.preferredCentre
  let chosen := t.dqCentre.getD base
  if t.startedAtCNBC && t.provisionallyMulti && t.listedInPD26 chosen then t.centralLondon
  else chosen

/-- r 26.3(3): a specified sum claim against an individual, no other centre
named and no r 26.3(6) case, goes to the defendant's home court. -/
theorem destination_home_court {C : Type} (t : CCTransfer C) (h1 : t.defendantIndividual = true)
    (h2 : t.specifiedSum = true) (h3 : t.dqCentre = none) (h4 : t.startedAtCNBC = false) :
    t.destination = t.homeCourt := by
  simp [CCTransfer.destination, h1, h2, h3, h4]

/-- The earlier of two optional dates. -/
def minDate : Option Date → Option Date → Option Date
  | none, b => b
  | a, none => a
  | some a, some b => some (if a.num ≤ b.num then a else b)

/-- r 26.3(7): the relevant time is whichever first occurs of: all parties
have filed directions questionnaires; any stay or mediation period has
expired; and, for PD 49D claims, the defence is filed or enforcement (other
than by warrant of control) of a default judgment is requested.

Modelling choice: on legislation.gov.uk the closing words "whichever occurs
first" are set at the level of sub-paragraph (c), after (c)(i)–(ii), so on
the layout they govern only the two PD 49D events; the rule joins (a), (b)
and (c) with "or" and does not say which prevails when more than one has
occurred. The earliest of all the events that apply is taken as the relevant
time. -/
def relevantTime (allDQsFiled stayExpired : Option Date) (pd49D : Bool)
    (defenceFiled enforcementRequested : Option Date) : Option Date :=
  let base := minDate allDQsFiled stayExpired
  if pd49D then minDate base (minDate defenceFiled enforcementRequested) else base

example : relevantTime (some (ofYMD 2024 3 4)) none true (some (ofYMD 2024 2 1)) none
    = some (ofYMD 2024 2 1) := by decide

/-! ## r 26.4: notice of proposed allocation and directions questionnaires -/

/-- r 26.4(6)(b): minimum days between deemed service of the notice and the
date for compliance: 14 for the small claims track, 28 otherwise. -/
def dqMinDays : Track → Nat
  | .smallClaims => 14
  | _ => 28

/-- r 26.4(6)(b): the date specified is "at least" 14 or 28 days after the
notice is deemed served (clear days, r 2.8). -/
abbrev dqDateValid (cal : Calendar) (t : Track) (deemedServed specified : Date) : Prop :=
  atLeastDaysAfter cal (dqMinDays t) deemedServed specified

theorem dqDateValid_iff (cal : Calendar) (t : Track) (s d : Date) :
    dqDateValid cal t s d ↔ s.num + dqMinDays t + 1 ≤ d.num :=
  atLeastDaysAfter_long cal (by cases t <;> decide) s d

/-- Where the notice is deemed served on Monday 8 January 2024, the earliest
permissible date is 23 January for the small claims track and 6 February for
the fast track. -/
example : dqDateValid Calendar.englandWales .smallClaims (ofYMD 2024 1 8) (ofYMD 2024 1 23) := by
  decide
example : ¬ dqDateValid Calendar.englandWales .smallClaims (ofYMD 2024 1 8) (ofYMD 2024 1 22) := by
  decide
example : dqDateValid Calendar.englandWales .fast (ofYMD 2024 1 8) (ofYMD 2024 2 6) := by decide

/-- r 26.4(1)(b): contents of a notice of proposed allocation. -/
structure AllocationNotice where
  /-- (i) matters to be complied with by the date specified. -/
  mattersAndDate : Bool
  /-- (ii) requirement to file and serve a directions questionnaire. -/
  requiresDQ : Bool
  /-- (iii) the address for returning it. -/
  returnAddress : Bool
  /-- (iv) how to obtain the questionnaire. -/
  howToObtain : Bool
  /-- (v) for fast, intermediate or multi-track, a requirement to file proposed directions. -/
  requiresProposedDirections : Bool
  deriving DecidableEq, Repr

abbrev AllocationNotice.complete (n : AllocationNotice) (proposed : Track) : Prop :=
  n.mattersAndDate = true ∧ n.requiresDQ = true ∧ n.returnAddress = true ∧
    n.howToObtain = true ∧ (proposed ≠ .smallClaims → n.requiresProposedDirections = true)

/-- r 26.4(3): with several defendants, the notice is served when all have
filed defences or when the period for the last defence has expired (the day
after its last day), whichever is sooner. -/
def noticeDate (allDefencesFiled : Option Date) (lastDefenceDeadline : Date) : Date :=
  match allDefencesFiled with
  | some d => if d.num ≤ lastDefenceDeadline.succ.num then d else lastDefenceDeadline.succ
  | none => lastDefenceDeadline.succ

/-- r 26.4(5): where r 15.10 applies, no notice until the claimant files a
notice requiring the proceedings to continue. -/
abbrev mayServeAllocationNotice (r15_10Applies claimantNoticeFiled : Bool) : Prop :=
  r15_10Applies = true → claimantNoticeFiled = true

/-- r 26.4(7): the date for complying may not be varied by agreement. -/
def dqTimeLimit : TimeLimit :=
  { source := .rule "26.4", rulesProvideOtherwise := true, courtOrderedOtherwise := false }

/-- **r 26.4(7)** (with r 2.11): the parties cannot agree to extend the
directions questionnaire deadline. -/
theorem dq_not_variable_by_agreement : dqTimeLimit.variableByAgreement = false := rfl

/-- Whether a party complied (filed) on or before `deadline`. -/
def compliedBy (filed : Option Date) (deadline : Date) : Bool :=
  match filed with
  | some f => decide (f.num ≤ deadline.num)
  | none => false

/-- r 26.4(9): a party's compliance history on a claim to which r 26.3 applies. -/
structure DQDefault where
  /-- The date specified in the r 26.4(1) notice. -/
  specified : Date
  /-- When the party complied, if at all. -/
  filed : Option Date
  /-- Deemed service of the further notice under (9)(a), if any. -/
  furtherNotice : Option Date
  deriving DecidableEq, Repr

/-- r 26.4(9)(b): the statement of case stands struck out on `today`, without
further order, when the party missed the original date, was served with the
further notice, did not comply within 7 days of it, and those 7 days have
passed. A party who complied after the date specified but before the further
notice was served has not failed to comply with the further notice, so that
party is not struck out. -/
def DQDefault.struckOut (cal : Calendar) (d : DQDefault) (today : Date) : Prop :=
  match d.furtherNotice with
  | none => False
  | some e =>
    compliedBy d.filed d.specified = false ∧ e.num + 7 < today.num ∧
      ∀ f, d.filed = some f → ¬ (f.num ≤ e.num ∨ withinDaysAfter cal 7 e f)

/-- r 26.4(9)(a): without the further 7-day notice there is no automatic
strike-out. -/
theorem no_strike_out_without_further_notice (cal : Calendar) (d : DQDefault) (today : Date)
    (h : d.furtherNotice = none) : ¬ d.struckOut cal today := by
  simp [DQDefault.struckOut, h]

/-- **r 26.4(9)**: a party who complies within 7 days of the further notice is
never struck out under r 26.4(9)(b). -/
theorem comply_within_further_period (cal : Calendar) (d : DQDefault) (today e f : Date)
    (he : d.furtherNotice = some e) (hf : d.filed = some f) (hw : withinDaysAfter cal 7 e f) :
    ¬ d.struckOut cal today := by
  simp only [DQDefault.struckOut, he]
  intro ⟨_, _, h⟩
  exact h f hf (Or.inr hw)

/-- r 26.4(9): a party who complied late, but on or before the day the
further notice was served, is not struck out under r 26.4(9)(b). -/
theorem comply_before_further_notice (cal : Calendar) (d : DQDefault) (today e f : Date)
    (he : d.furtherNotice = some e) (hf : d.filed = some f) (hle : f.num ≤ e.num) :
    ¬ d.struckOut cal today := by
  simp only [DQDefault.struckOut, he]
  intro ⟨_, _, h⟩
  exact h f hf (Or.inl hle)

/-- The date specified is Monday 4 March 2024 and the further notice is
served on Monday 11 March. A party who files on Friday 8 March, or on Monday
18 March, is not struck out. A party who files on Tuesday 19 March, or not at
all, is struck out. -/
example : ¬ (DQDefault.mk (ofYMD 2024 3 4) (some (ofYMD 2024 3 8)) (some (ofYMD 2024 3 11))).struckOut
    Calendar.englandWales (ofYMD 2024 4 1) :=
  comply_before_further_notice _ _ _ _ _ rfl rfl (by decide)
example : ¬ (DQDefault.mk (ofYMD 2024 3 4) (some (ofYMD 2024 3 18)) (some (ofYMD 2024 3 11))).struckOut
    Calendar.englandWales (ofYMD 2024 4 1) :=
  comply_within_further_period _ _ _ _ _ rfl rfl (by decide)
example : (DQDefault.mk (ofYMD 2024 3 4) (some (ofYMD 2024 3 19)) (some (ofYMD 2024 3 11))).struckOut
    Calendar.englandWales (ofYMD 2024 4 1) := by
  refine ⟨by decide, by decide, ?_⟩
  intro f hf
  cases hf
  decide
example : (DQDefault.mk (ofYMD 2024 3 4) none (some (ofYMD 2024 3 11))).struckOut
    Calendar.englandWales (ofYMD 2024 4 1) := by
  refine ⟨by decide, by decide, ?_⟩
  intro f hf
  cases hf

/-- r 26.4(10): orders open to the court on default in a r 26.2 claim. -/
inductive DefaultOrder
  | directions
  | strikeOutClaim
  | strikeOutDefenceAndJudgment
  | listForCMC
  | other
  deriving DecidableEq, Repr

/-- r 26.4(11): after a strike-out under (9)(b) or an order under (10), the
defaulting party must be ordered to pay the costs the default caused, unless
the court thinks it unjust. -/
abbrev mustOrderDefaultCosts (unjust : Bool) : Prop := unjust = false

/-! ## r 26.5: stay to allow for settlement -/

/-- r 26.5(1)–(2): each party's written request for a stay, made when filing
its directions questionnaire. If every party requests one, the stay is
mandatory. -/
abbrev stayMandatory (requests : List Bool) : Prop := requests ≠ [] ∧ requests.all id = true

/-- r 26.5(2): the mandatory stay lasts one month.

Modelling choice: the month runs from the date the stay takes effect, by the
corresponding date rule (`Date.addMonths`). -/
def mandatoryStayEnd (start : Date) : Date := start.addMonths 1

example : mandatoryStayEnd (ofYMD 2024 1 31) = ofYMD 2024 2 29 := by decide

/-- r 26.5(2): if any party does not request a stay, it is not mandatory
(though the court may still order one under r 26.5(3)). -/
theorem stay_not_mandatory_if_one_refuses (rs : List Bool) (h : false ∈ rs) :
    ¬ stayMandatory rs := by
  intro ⟨_, hall⟩
  have := List.all_eq_true.mp hall false h
  exact Bool.false_ne_true this

/-- r 26.5(5)–(6): at the end of the stay, if the claimant has not told the
court of a settlement, the court gives case management directions. -/
abbrev courtGivesDirectionsAfterStay (settlementNotified : Bool) : Prop :=
  settlementNotified = false

/-! ## r 26.6: referral to the Small Claims Mediation Service -/

/-- r 26.6: facts for a referral to the Small Claims Mediation Service. -/
structure MediationFacts where
  /-- (1) started in the County Court. -/
  countyCourt : Bool
  /-- (1) would normally be allocated to the small claims track (r 26.9). -/
  normallySmall : Bool
  /-- (2)(a) a road traffic accident, personal injury or housing disrepair claim. -/
  rtaPIOrHousingDisrepair : Bool
  /-- (2)(b), (4): each party's indication on its directions questionnaire. -/
  agreements : List Bool
  deriving DecidableEq, Repr

/-- r 26.6(1)–(2), (4): the claim is referred to the Mediation Service. -/
abbrev MediationFacts.referred (m : MediationFacts) : Prop :=
  m.countyCourt = true ∧ m.normallySmall = true ∧ m.rtaPIOrHousingDisrepair = false ∧
    m.agreements ≠ [] ∧ m.agreements.all id = true

/-- The r 26.6 facts for a claim on Part 26's own facts.

Modelling choice: a claim that includes a tenant's or contract-holder's claim
for repairs (`repairCost`) is treated as a housing disrepair claim within
r 26.6(2)(a). -/
def MediationFacts.ofClaim (c : Claim) (countyCourt rtaNonPI housingDisrepair : Bool)
    (agreements : List Bool) : MediationFacts :=
  { countyCourt, normallySmall := c.normalTrack == .smallClaims,
    rtaPIOrHousingDisrepair := c.pi.isSome || rtaNonPI || housingDisrepair || c.repairCost.isSome,
    agreements }

/-- **r 26.6(2)(a)**: personal injury claims are never referred. -/
theorem pi_never_referred (c : Claim) (cc r h : Bool) (as : List Bool) (hp : c.pi.isSome = true) :
    ¬ (MediationFacts.ofClaim c cc r h as).referred := by
  simp [MediationFacts.ofClaim, MediationFacts.referred, hp]

/-- **r 26.6(2)(b)**: one party's refusal prevents referral. -/
theorem refusal_prevents_referral (m : MediationFacts) (h : false ∈ m.agreements) :
    ¬ m.referred := by
  intro ⟨_, _, _, _, hall⟩
  exact Bool.false_ne_true (List.all_eq_true.mp hall false h)

/-- A £3,000 County Court contract claim is referred where both parties
agree. -/
example : (MediationFacts.ofClaim (Claim.moneyOnly (pounds 3000)) true false false
    [true, true]).referred := by decide

/-- r 26.6(5): what happens when a mediated claim settles. -/
inductive SettlementOutcome
  /-- Stayed with permission to apply for judgment for the unpaid balance or
  for restoration of the full claim. -/
  | stayedWithLiberty
  /-- Discontinued or dismissed as the parties agreed. -/
  | discontinuedOrDismissed
  deriving DecidableEq, Repr

def settlementOutcome (agreedDiscontinuance : Bool) : SettlementOutcome :=
  if agreedDiscontinuance then .discontinuedOrDismissed else .stayedWithLiberty

/-! ### r 26.6 as modified by the PD 51ZE automatic-referral pilot

Source check: the rule text of r 26.6 is unamended on legislation.gov.uk
(current to 14 December 2026). The automatic referral of small claims to
mediation from 22 May 2024 was made by Practice Direction 51ZE under r 51.2,
which for pilot claims substitutes r 26.6(2), rewrites r 26.6(4) and adds
r 26.6(6) (PD 51ZE paras 2, 3, 6 and Annex). That modified rule is modelled
here alongside, not instead of, `MediationFacts.referred`. The rest of
PD 51ZE is modelled in `CPR/PD/PD51ZE.lean`. -/

/-- 22 May 2024: the pilot applies to claims issued on or after this day
(PD 51ZE para 2). -/
def pilotStart : Date := ofYMD 2024 5 22

/-- 6 April 2027: the pilot runs until this day (PD 51ZE para 2). -/
def pilotEnd : Date := ofYMD 2027 4 6

/-- Facts for r 26.6 as modified by PD 51ZE. -/
structure PilotMediationFacts where
  /-- The day the claim was issued. -/
  issuedOn : Date
  /-- The day on which referral falls to be decided. -/
  today : Date
  /-- (1) started in the County Court. -/
  countyCourt : Bool
  /-- (1) would normally be allocated to the small claims track (r 26.9). -/
  normallySmall : Bool
  /-- modified (2)(a): the only remedy claimed is, or purports to be, a
  specified sum of money. -/
  onlySpecifiedSum : Bool
  /-- modified (2)(b), as printed in the PD 51ZE Annex: started using Online
  Civil Money Claims (these are referred instead under PD 51R, PD 51ZE
  para 3(b), which is not modelled).

  [QA pd51ze-para6a-annex-r26-6-2] Modelling choice: PD 51ZE para 6(a), the
  operative modification, prints
  the substituted r 26.6(2) with sub-paragraphs (a) and (c) only (and "a
  judgment for a specified sum of money" in (a)); the Annex to the same PD
  prints (a), (b) and (c), with (b) excluding claims started using Online
  Civil Money Claims (and "a specified sum of money" in (a)). The Annex
  version is followed, since para 3 treats Online Civil Money Claims as a
  separate class of pilot claim dealt with under PD 51R. -/
  startedOnOCMC : Bool
  /-- modified (2)(c): a road traffic accident or personal injury claim. -/
  rtaOrPI : Bool
  /-- modified (4): all parties have filed their directions questionnaires. -/
  allDQsFiled : Bool
  /-- Each party's indication on its questionnaire whether it agrees to
  mediation. Under the modified rule this does not affect referral; the
  field lets this be stated and proved. -/
  agreements : List Bool
  deriving DecidableEq, Repr

/-- PD 51ZE para 2: the pilot covers the claim.

Modelling choice: the PD says the pilot "is to run from 22 May 2024 to
6 April 2027 and applies to claims issued on or after 22 May 2024", but not
what happens to a claim still in progress on 6 April 2027. The model requires both
that the claim was issued on or after 22 May 2024 and that referral falls to
be decided no later than 6 April 2027. -/
abbrev PilotMediationFacts.pilotApplies (m : PilotMediationFacts) : Prop :=
  pilotStart.num ≤ m.issuedOn.num ∧ m.today.num ≤ pilotEnd.num

/-- r 26.6(1), (2) and (4) as modified by PD 51ZE para 6: the claim will be
referred to the Mediation Service once all parties have filed their
directions questionnaires. No party's agreement is required, and the
modified paragraph (2) does not exclude housing disrepair claims by name. -/
abbrev PilotMediationFacts.referredUnderPilot (m : PilotMediationFacts) : Prop :=
  m.pilotApplies ∧ m.countyCourt = true ∧ m.normallySmall = true ∧
    m.onlySpecifiedSum = true ∧ m.startedOnOCMC = false ∧ m.rtaOrPI = false ∧
    m.allDQsFiled = true

/-- **PD 51ZE para 6(a)–(b)**: under the pilot a party's refusal to agree
to mediation cannot prevent referral. Contrast
`refusal_prevents_referral` for the unmodified rule. -/
theorem pilot_refusal_irrelevant (m : PilotMediationFacts) (as : List Bool) :
    ({ m with agreements := as }).referredUnderPilot ↔ m.referredUnderPilot :=
  Iff.rfl

/-- PD 51ZE para 2: a claim issued before 22 May 2024 is never referred
under the pilot. -/
theorem pilot_not_before_start (m : PilotMediationFacts)
    (h : m.issuedOn.num < pilotStart.num) : ¬ m.referredUnderPilot := by
  intro ⟨⟨h1, _⟩, _⟩; omega

/-- Modified r 26.6(2)(c): road traffic accident and personal injury claims
are never referred under the pilot. -/
theorem pilot_excludes_rta_pi (m : PilotMediationFacts) (h : m.rtaOrPI = true) :
    ¬ m.referredUnderPilot := by
  intro ⟨_, _, _, _, _, h', _⟩; rw [h] at h'; cases h'

/-- Modified r 26.6(2)(a): a claim for anything other than a specified sum
(for example one that includes an order for repairs) is not referred under
the pilot. -/
theorem pilot_specified_sum_only (m : PilotMediationFacts) (h : m.onlySpecifiedSum = false) :
    ¬ m.referredUnderPilot := by
  intro ⟨_, _, _, h', _⟩; rw [h] at h'; cases h'

/-- A £3,000 debt claim is issued on paper in the County Court on 2 June 2025.
Both questionnaires are filed by 1 August 2025, and the defendant does not
agree to mediation. Under the pilot the claim is referred. -/
def debtClaim2025 : PilotMediationFacts :=
  { issuedOn := ofYMD 2025 6 2, today := ofYMD 2025 8 1, countyCourt := true,
    normallySmall := true, onlySpecifiedSum := true, startedOnOCMC := false,
    rtaOrPI := false, allDQsFiled := true, agreements := [true, false] }

example : debtClaim2025.referredUnderPilot := by decide

/-- The same claim under the unmodified rule text is not referred, because
the defendant did not agree (r 26.6(2)(b)). -/
example : ¬ (MediationFacts.ofClaim (Claim.moneyOnly (pounds 3000)) true false false
    debtClaim2025.agreements).referred := by decide

/-- The same claim issued on 21 May 2024, the day before the pilot began, is
not referred under the pilot. -/
example : ¬ ({ debtClaim2025 with issuedOn := ofYMD 2024 5 21 }).referredUnderPilot := by
  decide

/-- Modified r 26.6(6) (PD 51ZE para 6(c)): if a claim to which the modified
rule applies goes to a final hearing, the court must consider at that hearing
whether any sanction is appropriate, having regard to whether the parties
attended mediation. The model records whether the court did so. -/
abbrev pilotFinalHearingComplies (ruleApplies consideredMediationSanction : Bool) : Prop :=
  ruleApplies = true → consideredMediationSanction = true

/-! ## r 26.7: when the court allocates -/

/-- r 26.7(1)–(2): the date on which the court is to allocate: at the end of a
r 26.5 stay if there is one; otherwise once all questionnaires are filed or on
giving directions under r 26.4(10), whichever comes first.

Source check: r 26.7(1)(a) reads "after all parties have filed" ("when"
replaced by "after", S.I. 2024/106 r 6(1), 6 April 2024). The model gives the
earliest day on which allocation may take place, which is consistent with
either word. -/
def allocationDate (stayEnds allDQsFiled r26_4_10Directions : Option Date) : Option Date :=
  match stayEnds with
  | some e => some e
  | none => minDate allDQsFiled r26_4_10Directions

/-- r 26.7(3): after a referral to the Mediation Service without notified
settlement, allocation no later than four weeks from the last questionnaire.

Modelling choice: four weeks is 28 days counted from the date of filing. -/
abbrev mediationAllocationInTime (lastDQ allocated : Date) : Prop :=
  lastDQ.num ≤ allocated.num ∧ allocated.num ≤ lastDQ.num + 28

example : mediationAllocationInTime (ofYMD 2024 2 1) (ofYMD 2024 2 29) := by decide
example : ¬ mediationAllocationInTime (ofYMD 2024 2 1) (ofYMD 2024 3 1) := by decide

/-! ## r 26.8: Practice Direction 27B claims -/

/-- r 26.8: a claim under PD 27B (RTA small claims protocol). Money in pence.
PD 27B is modelled in `CPR/PD/PD27B/`; `PD27B.para1_5_agrees_within_limits`
compares its para 1.5 with `PD27BClaim.trackOnIssue`. -/
structure PD27BClaim where
  /-- (3)(a)(i) the amount claimed on the court form. -/
  amountClaimed : Nat
  /-- (3)(a)(ii) the personal injury damages claimed. -/
  piDamages : Nat
  /-- (3)(b) r 26.10 applies. -/
  r26_10Applies : Bool
  deriving DecidableEq, Repr

/-- r 26.8(3): the court officer must refer the claim to a judge for allocation. -/
abbrev PD27BClaim.referToJudge (p : PD27BClaim) : Prop :=
  pounds 10000 < p.amountClaimed ∨ pounds 5000 < p.piDamages ∨ p.r26_10Applies = true

/-- r 26.8(2): otherwise it is treated as allocated to the small claims track
on issue (`none`: to be allocated by a judge). -/
def PD27BClaim.trackOnIssue (p : PD27BClaim) : Option Track :=
  if p.referToJudge then none else some .smallClaims

example : (PD27BClaim.mk (pounds 4000) (pounds 3000) false).trackOnIssue = some .smallClaims := by
  decide
example : (PD27BClaim.mk (pounds 7000) (pounds 5500) false).trackOnIssue = none := by decide

/-! ## r 26.14–26.16: complexity bands

The complexity bands 1–4 of r 26.14(2) are `CPR.Band`
(`CPR/Basic/Track.lean`). -/

/-- r 26.15, Table 1: the categories of fast track claim. -/
inductive FastCategory
  /-- band 1 (a) -/
  | rtaNonPI
  /-- band 1 (b) -/
  | defendedDebt
  /-- band 2 (a) started or should have been started under the RTA Protocol -/
  | rtaPIUnderProtocol
  /-- band 2 (b) PI claims under the Package Travel Claims Protocol.
  [QA r26-15-table1-band2b] Table 1 reads "personal injury claims to which
  the Pre-action Protocol for Resolution of Package Travel Claims apply"; a
  single Protocol takes "applies". The error is grammatical only. -/
  | packageTravelPI
  /-- band 3 (a) RTA PI to which the RTA Protocol does not apply -/
  | rtaPINotUnderProtocol
  /-- band 3 (b) employer's liability (accident) and public liability PI -/
  | elAccidentOrPLPI
  /-- band 3 (c) -/
  | possession
  /-- band 3 (d) -/
  | housingDisrepair
  /-- band 3 (e) other claims for a sum of money, specified or unspecified,
  except those in band 1(b). Source check: wording substituted by
  S.I. 2024/839 r 7 (1 October 2024). -/
  | otherMoney
  /-- band 4 (a) employer's liability disease (other than NIHL) -/
  | elDisease
  /-- band 4 (b) -/
  | complexPossessionOrDisrepair
  /-- band 4 (c) -/
  | propertyOrBuilding
  /-- band 4 (d) -/
  | professionalNegligence
  /-- band 4 (e) any other fast track claim which is nonetheless complex -/
  | complexOther
  deriving DecidableEq, Repr

/-- r 26.15, Table 1. -/
def FastCategory.band : FastCategory → Band
  | .rtaNonPI | .defendedDebt => .one
  | .rtaPIUnderProtocol | .packageTravelPI => .two
  | .rtaPINotUnderProtocol | .elAccidentOrPLPI | .possession | .housingDisrepair | .otherMoney =>
    .three
  | .elDisease | .complexPossessionOrDisrepair | .propertyOrBuilding | .professionalNegligence
  | .complexOther => .four

/-- r 26.14(1), r 26.15: the normal fast track band; noise induced hearing loss
claims (Section VIII of Part 45) are not assigned to a band. -/
def fastBand (nihl : Bool) (k : FastCategory) : Option Band :=
  if nihl then none else some k.band

/-- r 26.16, Table 2: the complexity of an intermediate track claim. -/
inductive IntermediateComplexity
  /-- band 2: less complex. -/
  | lessComplex
  /-- band 3: more complex (including NIHL and other EL disease claims). -/
  | moreComplex
  /-- band 4: unsuitable for bands 1–3 (including PI with serious issues of fact or law). -/
  | unsuitableFor1to3
  deriving DecidableEq, Repr

/-- r 26.16, Table 2: band 1 needs only one issue in dispute and a trial of no
more than one day.

Modelling choice: Table 2 has no band for a claim with only one issue in
dispute but a trial over a day; such a claim is "unsuitable for assignment to
complexity bands 1 to 3" and goes to band 4 unless the court classes it as
less or more complex with more than one issue. -/
def intermediateBand (issuesInDispute trialDays : Nat) (k : IntermediateComplexity) : Band :=
  if issuesInDispute ≤ 1 ∧ trialDays ≤ 1 then .one
  else if 1 < issuesInDispute then
    match k with
    | .lessComplex => .two
    | .moreComplex => .three
    | .unsuitableFor1to3 => .four
  else .four

example : intermediateBand 1 1 .moreComplex = .one := by decide
example : intermediateBand 3 3 .lessComplex = .two := by decide

/-- r 26.14(4)–(5): the band assigned: a court direction prevails; otherwise
the parties' agreed band; otherwise the normal band. -/
def assignedBand (normal : Band) (agreed courtDirected : Option Band) : Band :=
  courtDirected.getD (agreed.getD normal)

/-- r 26.14(4): absent a court direction, the parties' agreement decides. -/
theorem agreed_band_stands (n a : Band) : assignedBand n (some a) none = a := rfl

/-- r 26.14(1): only fast and intermediate track claims are assigned a band. -/
def hasBands : Track → Bool
  | .fast | .intermediate => true
  | _ => false

/-! ## r 26.17: notice of allocation (structural) -/

/-- r 26.17: on allocation the court serves notice of allocation and, where
applicable, assignment on every party. -/
abbrev noticeOfAllocationServed (served : List Bool) : Prop := served.all id = true

/-! ## r 26.18: reallocation and reassignment -/

/-- r 26.18: the state of an allocated claim. -/
structure Allocated where
  track : Track
  /-- (2)(b) directions have been given. -/
  directionsGiven : Bool
  deriving DecidableEq, Repr

/-- r 26.18(1)–(2): the court may reallocate to a different track; an
intermediate track claim in which directions have been given only for
exceptional reasons. -/
abbrev Allocated.mayReallocate (a : Allocated) (to : Track) (exceptionalReasons : Bool) : Prop :=
  to ≠ a.track ∧
    (a.track = .intermediate ∧ a.directionsGiven = true → exceptionalReasons = true)

/-- **r 26.18(2)**: without exceptional reasons, an intermediate track claim
with directions stays on the intermediate track. -/
theorem intermediate_locked (a : Allocated) (to : Track) (h1 : a.track = .intermediate)
    (h2 : a.directionsGiven = true) : ¬ a.mayReallocate to false := by
  intro ⟨_, h⟩
  exact Bool.false_ne_true (h ⟨h1, h2⟩)

/-- r 26.18(3): reassignment to a different band only after a change in
circumstances since the assignment which, in the court's view, justifies it. -/
abbrev mayReassign (current to : Band) (changeOfCircumstances justifies : Bool) : Prop :=
  to ≠ current ∧ changeOfCircumstances = true ∧ justifies = true

/-! ## r 26.19: trial with a jury -/

/-- r 26.19(1): an application for a claim to be tried with a jury, "other
than a claim for libel and slander", must be made within 28 days of service
of the defence.

[QA r26-19-1] Modelling choice: paragraph (1) says "libel and slander" and
paragraph (2) says "A claim for libel or slander". The exception in (1) is
read as covering a claim for libel or for slander, which is the class of
claim that (2) provides for.

This is the 28-day period itself. Where its last day is a day on which the
court office is closed, r 2.8(5) (`Part02.inTimeAtCourtOffice`) allows the
application to be made on the next day on which the office is open. -/
abbrev juryApplicationInTime (cal : Calendar) (defenceServed applied : Date) : Prop :=
  withinDaysAfter cal 28 defenceServed applied

theorem juryApplicationInTime_iff (cal : Calendar) (s a : Date) :
    juryApplicationInTime cal s a ↔ s.num ≤ a.num ∧ a.num ≤ s.num + 28 :=
  withinDaysAfter_long cal (by decide) s a

/-- Where the defence is served on Tuesday 5 March 2024, an application on
Tuesday 2 April is in time and one on 3 April is too late. -/
example : juryApplicationInTime Calendar.englandWales (ofYMD 2024 3 5) (ofYMD 2024 4 2) := by
  decide
example : ¬ juryApplicationInTime Calendar.englandWales (ofYMD 2024 3 5) (ofYMD 2024 4 3) := by
  decide

/-- r 26.19(2): a libel or slander claim is tried by judge alone unless, at
the first case management conference, a party applied for a jury and the
court so ordered. -/
abbrev defamationJuryTrial (appliedAtFirstCMC ordered : Bool) : Prop :=
  appliedAtFirstCMC = true ∧ ordered = true

end Part26
end CPR
