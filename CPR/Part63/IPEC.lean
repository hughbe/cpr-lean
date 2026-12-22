import CPR.Part63.Main

/-!
# CPR Part 63, Section V: the Intellectual Property Enterprise Court (rr 63.17–63.28)

Source and comparison as in `CPR/Part63/Main.lean`, whose module docstring
holds the rule-status table for the whole Part. This file covers Section V:
the £500,000 limit (r 63.17A), transfer (r 63.18), judges (r 63.19),
statements of case and truth (rr 63.20–63.21), the defence and reply periods
(r 63.22), case management, disclosure and applications (rr 63.23–63.25),
costs (r 63.26), and the IPEC small claims track (rr 63.27–63.28).
-/

namespace CPR
namespace Part63

open Date Part02
open Part16 (pounds)

/-! ## Section V: the Intellectual Property Enterprise Court -/

/-! ### r 63.17A: the £500,000 limit -/

/-- A claim for damages or an account of profits in the IPEC (pence).
r 63.17A has no heading of its own and no entry in the contents table of
Part 63 [QA part63-contents-r63-17a]. -/
structure DamagesClaim where
  /-- The amount or value of the damages or profits claimed. -/
  principal : Nat
  /-- Interest payable under an agreement (counts, r 63.17A(2)(a)). -/
  contractualInterest : Nat
  /-- Other interest (disregarded, r 63.17A(2)(a)). -/
  otherInterest : Nat
  /-- Costs (disregarded, r 63.17A(2)(b)). -/
  costs : Nat
  /-- r 63.17A(3): the parties agree the IPEC may award more than £500,000. -/
  partiesAgreeExcess : Bool
  deriving DecidableEq, Repr

/-- r 63.17A(2): the value of the claim for the purpose of the limit. -/
def DamagesClaim.value (c : DamagesClaim) : Nat := c.principal + c.contractualInterest

/-- r 63.17A(1), (3): the claim is within the IPEC limit.

Modelling choice: "the amount or value of that claim shall not exceed
£500,000" is read as a limit on the claim's value as so computed. -/
abbrev DamagesClaim.withinLimit (c : DamagesClaim) : Prop :=
  c.partiesAgreeExcess = true ∨ c.value ≤ pounds 500000

/-- r 63.17A(2): non-contractual interest and costs never take a claim over
the limit. -/
theorem withinLimit_ignores (c : DamagesClaim) (i k : Nat) :
    ({ c with otherInterest := i, costs := k } : DamagesClaim).withinLimit ↔ c.withinLimit :=
  Iff.rfl

/-- A claim for £480,000 with £40,000 statutory interest and £60,000 costs is
within the limit; with £40,000 contractual interest it is not, unless the
parties agree. -/
example : (⟨pounds 480000, 0, pounds 40000, pounds 60000, false⟩ : DamagesClaim).withinLimit ∧
    ¬ (⟨pounds 480000, pounds 40000, 0, 0, false⟩ : DamagesClaim).withinLimit ∧
    (⟨pounds 480000, pounds 40000, 0, 0, true⟩ : DamagesClaim).withinLimit := by decide

/-! ### r 63.18: transfer to the IPEC -/

/-- Where a judge is sitting. -/
inductive Seat
  | countyCourt
  /-- The Business and Property Division (any of its lists). -/
  | bpd
  | elsewhere
  deriving DecidableEq, Repr

/-- r 63.18(1)(a): a judge sitting in the County Court or the Business and
Property Division may order transfer to the IPEC (r 30.5 otherwise applying). -/
abbrev mayOrderTransferToIPEC (s : Seat) : Prop := s = .countyCourt ∨ s = .bpd

/-- r 63.18(1)(b): an application to transfer from the County Court, or from
any list of the Business and Property Division, may be made to a judge sitting
in that court or Division respectively. legislation.gov.uk reads "from the
County Court or [any list of] the [Business and Property Division]";
justice.gov.uk omits "or" [QA r63-18-1-b]. -/
def transferApplicationTo (from_ : Seat) : Option Seat :=
  match from_ with
  | .countyCourt => some .countyCourt
  | .bpd => some .bpd
  | .elsewhere => none

/-! ### r 63.19: enterprise judges and District Judges -/

inductive Judge | enterpriseJudge | districtJudge
  deriving DecidableEq, Repr

/-- The matters listed in r 63.19(2). -/
inductive IPECMatter
  /-- (a) allocation to the small claims track or multi-track under r 63.27(3). -/
  | allocation63_27_3
  /-- (b) a claim allocated to the small claims track. -/
  | smallClaim
  /-- (c) enforcement of a financial element of an IPEC judgment. -/
  | enforcement
  | other
  deriving DecidableEq, Repr

/-- r 63.19(1)–(2): who deals with a matter.

Modelling choice: "unless the court otherwise orders" is modelled as the
court directing the matter to an enterprise judge. -/
def judgeFor (m : IPECMatter) (courtOrdersOtherwise : Bool) : Judge :=
  if m != .other && !courtOrdersOtherwise then .districtJudge else .enterpriseJudge

/-- r 63.19(3): an appeal from a District Judge is heard by an enterprise
judge (PD 52A treating the decision as one of a County Court District Judge). -/
def appealHeardBy : Judge → Option Judge
  | .districtJudge => some .enterpriseJudge
  | .enterpriseJudge => none

/-- Every IPEC matter not listed in r 63.19(2) is for an enterprise judge. -/
theorem other_enterprise (b : Bool) : judgeFor .other b = .enterpriseJudge := by
  cases b <;> rfl

/-! ### r 63.20: statements of case -/

/-- r 63.20: an IPEC statement of case. -/
structure IPECStatementOfCase where
  /-- (1): sets out concisely all the facts and arguments relied on. -/
  allFactsAndArguments : Bool
  concise : Bool
  isParticularsOfClaim : Bool
  /-- (2): states whether the claimant has complied with para 6 of the
  Practice Direction – Pre-Action Conduct. -/
  statesPreActionCompliance : Bool
  /-- The statement under (2) confirms compliance (relevant to r 63.22(2)). -/
  confirmsCompliance : Bool
  deriving DecidableEq, Repr

abbrev IPECStatementOfCase.compliant (s : IPECStatementOfCase) : Prop :=
  s.allFactsAndArguments = true ∧ s.concise = true ∧
    (s.isParticularsOfClaim = true → s.statesPreActionCompliance = true)

/-- r 63.22(2): the particulars contain a confirmation under r 63.20(2). -/
def IPECStatementOfCase.confirmation (s : IPECStatementOfCase) : Bool :=
  s.isParticularsOfClaim && s.statesPreActionCompliance && s.confirmsCompliance

/-! ### r 63.21: statement of truth -/

/-- r 63.21: the facts alleged (as identifiers) and, for each signatory, the
facts within that signatory's knowledge. -/
structure TruthSignature where
  facts : List Nat
  signatories : List (List Nat)
  deriving DecidableEq, Repr

/-- r 63.21: signed by a person with knowledge of the facts alleged, or, if no
one person knows them all, by persons who between them know all of them.

Modelling choice: the two limbs together require at least one signatory and
that every fact alleged is known to some signatory; a single
signatory who knows everything is the first limb. -/
abbrev TruthSignature.valid (t : TruthSignature) : Prop :=
  t.signatories ≠ [] ∧ ∀ f ∈ t.facts, ∃ s ∈ t.signatories, f ∈ s

/-- One person who knows every fact alleged may sign alone. -/
theorem single_knowledgeable_signatory (fs : List Nat) :
    ({ facts := fs, signatories := [fs] } : TruthSignature).valid := by
  refine ⟨by simp, fun f hf => ⟨fs, by simp, hf⟩⟩

/-- Two people who between them know facts 1–3 may sign; either alone may not. -/
example : ({ facts := [1, 2, 3], signatories := [[1, 2], [3]] } : TruthSignature).valid ∧
    ¬ ({ facts := [1, 2, 3], signatories := [[1, 2]] } : TruthSignature).valid := by decide

/-! ### r 63.22: IPEC defence and reply -/

/-- An extension of an IPEC period. r 63.22(6): the periods may only be
extended by order of the court and for good reason, so an agreement between
the parties (r 15.5) is ineffective. -/
structure IPECExtension where
  days : Nat
  byCourtOrder : Bool
  goodReason : Bool
  deriving DecidableEq, Repr

/-- r 63.22(6): the days by which the period is actually extended. -/
def IPECExtension.effectiveDays (e : IPECExtension) : Nat :=
  if e.byCourtOrder && e.goodReason then e.days else 0

/-- An agreement of the parties (no court order). -/
def IPECExtension.agreed (n : Nat) : IPECExtension := ⟨n, false, true⟩

/-- r 63.22(2)–(3): the IPEC defence period in days.

* acknowledgment filed, particulars confirm pre-action compliance: 42 days,
  or a longer r 15.4(2) period;
* acknowledgment filed, no confirmation: 70 days;
* no acknowledgment: Part 15 unmodified (14 days or the r 15.4(2) period).

Modelling choice: r 63.22(3) has no "unless r 15.4(2) provides for a longer
period" proviso, so 70 days is taken literally; and the no-acknowledgment case
is left to r 15.4 because (2) and (3) only modify the acknowledgment case. -/
def ipecDefencePeriod (aosFiled confirmation : Bool) (r15_4_2 : Option Nat) : Nat :=
  if aosFiled then
    if confirmation then
      match r15_4_2 with
      | some n => if 42 < n then n else 42
      | none => 42
    else 70
  else
    match r15_4_2 with
    | some n => n
    | none => Part15.period false

/-- The last day for an IPEC defence. -/
def ipecDefenceDeadline (particularsServed : Date) (aosFiled confirmation : Bool)
    (r15_4_2 : Option Nat) (ext : IPECExtension) : Date :=
  particularsServed + (ipecDefencePeriod aosFiled confirmation r15_4_2 + ext.effectiveDays)

/-- **r 63.22(6): the parties cannot agree an extension of time for the IPEC
defence**, and an agreed extension leaves the deadline unchanged. -/
theorem agreed_extension_ineffective (ps : Date) (aos conf : Bool) (o : Option Nat) (n : Nat) :
    ipecDefenceDeadline ps aos conf o (.agreed n) = ipecDefenceDeadline ps aos conf o ⟨0, false, false⟩ := by
  simp [ipecDefenceDeadline, IPECExtension.agreed, IPECExtension.effectiveDays]

/-- **A claimant who does not confirm pre-action compliance gives the
defendant 28 extra days** (70 rather than 42, r 63.22(2)–(3)). -/
theorem no_confirmation_adds_28 (ps : Date) (ext : IPECExtension) :
    (ipecDefenceDeadline ps true false none ext).num
      = (ipecDefenceDeadline ps true true none ext).num + 28 := by
  simp [ipecDefenceDeadline, ipecDefencePeriod]; omega

/-- With a confirmation, the IPEC defence period equals the Patents Court
period for an infringement claim (r 63.22(2) mirrors r 63.7(a)–(b)). -/
theorem ipec_confirmed_eq_patents (o : Option Nat) :
    ipecDefencePeriod true true o = patentsDefencePeriod true true o := by
  cases o <;> rfl

/-- r 63.22(4): a claimant's reply must be filed and served within 28 days of
service of the defence (as extended by the court). -/
abbrev ipecReplyInTime (cal : Calendar) (defenceServed : Date) (ext : IPECExtension) (d : Date) : Prop :=
  withinDaysAfter cal (28 + ext.effectiveDays) defenceServed d

/-- r 63.22(5): a defendant's reply to a defence to counterclaim must be filed
and served within 14 days of service of that defence. -/
abbrev ipecCounterclaimReplyInTime (cal : Calendar) (served : Date) (ext : IPECExtension) (d : Date) :
    Prop :=
  withinDaysAfter cal (14 + ext.effectiveDays) served d

/-- A reply in time for the Patents Court (21 days) is in time in the IPEC (28 days). -/
theorem patents_reply_ipec_in_time (cal : Calendar) (e d : Date) (ext : IPECExtension)
    (h : patentsReplyInTime cal e d) : ipecReplyInTime cal e ext d := by
  unfold patentsReplyInTime at h
  unfold ipecReplyInTime
  rw [withinDaysAfter_long cal (by decide)] at h
  rw [withinDaysAfter_long cal (by omega)]
  omega

/-- Particulars served Monday 2 November 2026, acknowledgment filed, pre-action
compliance confirmed: the defence is due by Monday 14 December 2026, or
without the confirmation by Monday 11 January 2027. -/
example : ipecDefenceDeadline (Date.ofYMD 2026 11 2) true true none ⟨0, false, false⟩
      = Date.ofYMD 2026 12 14 ∧
    ipecDefenceDeadline (Date.ofYMD 2026 11 2) true false none ⟨0, false, false⟩
      = Date.ofYMD 2027 1 11 := by decide

/-! ### r 63.23: IPEC case management -/

/-- r 63.23(2): save in exceptional circumstances the court will not permit
material beyond that ordered at the first CMC under r 63.23(1). -/
abbrev mayPermitAdditionalMaterial (exceptionalCircumstances : Bool) : Prop :=
  exceptionalCircumstances = true

/-- r 63.23(3): the court may determine the claim on the papers where all
parties consent (one entry per party). -/
abbrev mayDetermineOnPapers (consents : List Bool) : Prop := ∀ c ∈ consents, c = true

/-- One party's refusal rules out a paper determination. -/
theorem one_refusal_needs_hearing (cs : List Bool) (h : false ∈ cs) : ¬ mayDetermineOnPapers cs :=
  fun hall => by cases hall false h

/-! ### r 63.24: IPEC disclosure -/

inductive DisclosureKind | standard | specific | other
  deriving DecidableEq, Repr

/-- r 63.24: in the IPEC r 63.9 does not apply and Part 31 applies without
the provisions on standard disclosure. -/
def disclosureAvailable (inIPEC : Bool) (k : DisclosureKind) : Bool :=
  !(inIPEC && k == .standard)

theorem no_standard_disclosure_in_ipec : disclosureAvailable true .standard = false := rfl

/-! ### r 63.25: IPEC applications -/

/-- r 63.25(2): except at the first CMC, a respondent must file and serve a
response within 5 days of service of the application notice. A period of
5 days, so weekends and bank holidays do not count (r 2.8(4)). -/
abbrev responseInTime (cal : Calendar) (noticeServed d : Date) : Prop :=
  withinDaysAfter cal 5 noticeServed d

/-- Notice served Friday 4 December 2026: the response is due by Friday
11 December; Monday 14 December is late. -/
example : responseInTime Calendar.englandWales (Date.ofYMD 2026 12 4) (Date.ofYMD 2026 12 11) ∧
    ¬ responseInTime Calendar.englandWales (Date.ofYMD 2026 12 4) (Date.ofYMD 2026 12 14) := by
  decide

/-- Over Christmas: notice served Wednesday 23 December 2026. Christmas Day,
the substitute Boxing Day (Monday 28th), New Year's Day and the weekends do
not count: a response on Monday 4 January 2027 is in time, on Tuesday
5 January it is late. -/
example : responseInTime Calendar.englandWales (Date.ofYMD 2026 12 23) (Date.ofYMD 2027 1 4) ∧
    ¬ responseInTime Calendar.englandWales (Date.ofYMD 2026 12 23) (Date.ofYMD 2027 1 5) := by
  decide

/-- r 63.25(3): the application is dealt with without a hearing unless the
court considers one necessary. -/
def hearingHeld (courtConsidersNecessary : Bool) : Bool := courtConsidersNecessary

inductive TransferOrStay
  /-- Transfer to the Patents Court or a General IP List of the Business and
  Property Division. -/
  | transfer
  | stay
  deriving DecidableEq, Repr

/-- r 63.25(4)–(5): an application to transfer or stay. -/
structure TransferOrStayApplication where
  kind : TransferOrStay
  made : Date
  /-- The case management conference under r 63.23(1). -/
  cmc : Date
  exceptionalCircumstances : Bool
  deriving DecidableEq, Repr

/-- r 63.25(4)–(5): the court will consider the application: made before or
at the CMC, or (for a transfer only) later in exceptional circumstances.

Modelling choice: "before or at the case management conference" is read as
on or before the day of the CMC. -/
abbrev TransferOrStayApplication.considered (a : TransferOrStayApplication) : Prop :=
  a.made.num ≤ a.cmc.num ∨ (a.kind = .transfer ∧ a.exceptionalCircumstances = true)

/-- **An application to stay IPEC proceedings made after the CMC can never be
considered**, however exceptional the circumstances (the exception for exceptional
circumstances in r 63.25(5) applies only to transfers). -/
theorem late_stay_never (a : TransferOrStayApplication) (hk : a.kind = .stay)
    (hl : a.cmc.num < a.made.num) : ¬ a.considered := by
  rintro (h | ⟨h, -⟩)
  · omega
  · rw [hk] at h; cases h

/-! ### r 63.26: IPEC costs -/

/-- r 63.26(1)–(2): when the costs of an application are dealt with. -/
inductive CostsTiming
  /-- (1): reserved to the conclusion of the trial, then summarily assessed. -/
  | reservedToTrial
  /-- (2): an order at the conclusion of the hearing (unreasonable behaviour). -/
  | endOfHearing
  deriving DecidableEq, Repr

/-- r 63.26(2): the court may order costs at the end of the hearing only where
a party has behaved unreasonably; otherwise they are reserved. -/
abbrev mayOrderAt (unreasonable : Bool) (t : CostsTiming) : Prop :=
  t = .reservedToTrial ∨ unreasonable = true

/-- r 63.26(3), r 63.27(4), r 63.28(2): summary assessment follows Section VII
of Part 46 (the IPEC scale costs, capped by r 46.21 at £60,000 on liability
and £30,000 on an inquiry, with stage caps in PD 46) except for claims on the
IPEC small claims track. -/
def scaleCostsApply (smallClaimsTrack : Bool) : Bool := !smallClaimsTrack

/-! ### r 63.27: the IPEC small claims track -/

/-- The facts relevant to r 63.27. -/
structure SmallClaimFacts where
  right : Right
  /-- (1)(b): the value of the claim (pence). -/
  value : Nat
  /-- (1)(c): the particulars state the claimant wishes small claims allocation. -/
  claimantRequests : Bool
  /-- (1)(d), (3)(a): the defendant objects in the defence. -/
  defenceObjects : Bool
  /-- (3)(b): the defendant requests small claims allocation in the defence. -/
  defenceRequests : Bool
  deriving DecidableEq, Repr

/-- The outcome of r 63.27. -/
inductive Allocation
  /-- (1): allocated to the small claims track. -/
  | smallClaims
  /-- (3): the court allocates to the small claims track or the multi-track
  under Part 26, after directions questionnaires filed within 14 days. -/
  | courtDecides
  /-- r 63.1(3): the multi-track. -/
  | multi
  deriving DecidableEq, Repr

/-- r 63.27(1)(a): r 63.13 but not r 63.2 applies. -/
def SmallClaimFacts.condA (f : SmallClaimFacts) : Bool := f.right.sectionII && !f.right.sectionI

/-- r 63.27(1)(b): value not more than £10,000.

Modelling choice: "the value of the claim" is taken as given; the rule does
not import the r 26.13 disregards. -/
def SmallClaimFacts.condB (f : SmallClaimFacts) : Bool := decide (f.value ≤ pounds 10000)

/-- r 63.27(1), (3) and r 63.1(3): the allocation of a claim in the IPEC.

Modelling choice: allocation is assessed once the defence is in, as (1)(d)
and (3) look to what the defence says. -/
def SmallClaimFacts.allocation (f : SmallClaimFacts) : Allocation :=
  if f.condA && f.condB then
    if f.claimantRequests then
      if f.defenceObjects then .courtDecides else .smallClaims
    else if f.defenceRequests then .courtDecides else .multi
  else .multi

/-- r 63.27(1): automatic small claims allocation exactly when (a)–(d) hold. -/
theorem small_iff (f : SmallClaimFacts) :
    f.allocation = .smallClaims ↔
      f.condA = true ∧ f.condB = true ∧ f.claimantRequests = true ∧ f.defenceObjects = false := by
  unfold SmallClaimFacts.allocation
  cases f.condA <;> cases f.condB <;> cases f.claimantRequests <;> cases f.defenceObjects <;>
    cases f.defenceRequests <;> simp

/-- **A patent claim is never on the IPEC small claims track**, whatever its
value and whatever the parties want. -/
theorem sectionI_multi (f : SmallClaimFacts) (h : f.right.sectionI = true) :
    f.allocation = .multi := by
  simp [SmallClaimFacts.allocation, SmallClaimFacts.condA, Right.sectionII, h]

/-- **A claim worth more than £10,000 goes to the multi-track.** -/
theorem over_10k_multi (f : SmallClaimFacts) (h : pounds 10000 < f.value) :
    f.allocation = .multi := by
  have : ¬ f.value ≤ pounds 10000 := by omega
  simp [SmallClaimFacts.allocation, SmallClaimFacts.condB, this]

/-- The defendant's objection always prevents automatic small claims allocation. -/
theorem objection_blocks (f : SmallClaimFacts) (h : f.defenceObjects = true) :
    f.allocation ≠ .smallClaims := by
  rw [Ne, small_iff]; simp [h]

/-- r 63.27(3): the tracks open after each outcome. Under Part 26 the court
chooses between the small claims track and the multi-track only. -/
def Allocation.tracks : Allocation → List Track
  | .smallClaims => [.smallClaims]
  | .courtDecides => [.smallClaims, .multi]
  | .multi => [.multi]

/-- **No IPEC claim is ever on the fast or intermediate track.** -/
theorem never_fast_or_intermediate (f : SmallClaimFacts) (t : Track)
    (h : t ∈ f.allocation.tracks) : t = .smallClaims ∨ t = .multi := by
  cases ha : f.allocation <;> rw [ha] at h <;> simp [Allocation.tracks] at h <;> simp [h]

/-- r 63.27(3): directions questionnaires filed and served within 14 days.

Modelling choice: the rule does not say from when the 14 days run; they are
taken to run from the day the court sends the questionnaire (`sent`). -/
abbrev dqInTime (cal : Calendar) (sent d : Date) : Prop := withinDaysAfter cal 14 sent d

/-- r 63.27(4): Part 25 interim remedies are not available on the IPEC small
claims track (modifying r 27.2(1)(a)). -/
def interimRemediesAvailable (ipecSmallClaim : Bool) : Bool := !ipecSmallClaim

/-- An £8,000 trade mark claim in which the claimant asks for the small claims
track and the defendant does not object is allocated to the small claims
track. A claim of exactly £10,000 qualifies; one of £10,000.01 does not. -/
example : (⟨.registeredTradeMark, pounds 8000, true, false, false⟩ : SmallClaimFacts).allocation
      = .smallClaims ∧
    (⟨.copyright, pounds 10000, true, false, false⟩ : SmallClaimFacts).allocation = .smallClaims ∧
    (⟨.copyright, pounds 10000 + 1, true, false, false⟩ : SmallClaimFacts).allocation = .multi := by
  decide

/-- In a £5,000 passing-off claim where the claimant did not ask for the small
claims track but the defendant does, the court decides under Part 26. A £1,000
patent claim goes to the multi-track. -/
example : (⟨.passingOff, pounds 5000, false, false, true⟩ : SmallClaimFacts).allocation
      = .courtDecides ∧
    (⟨.patent, pounds 1000, true, false, true⟩ : SmallClaimFacts).allocation = .multi := by
  decide

/-! ### rr 63.17, 63.28: which rules of Part 63 apply in the IPEC -/

/-- r 63.28(2): the rules applying to a claim allocated to, or requested to be
allocated to, the IPEC small claims track. -/
def smallClaimRules : List String :=
  ["63.1", "63.13", "63.18", "63.20", "63.21", "63.22", "63.25", "63.26(1)", "63.26(2)", "63.27"]

/-- r 63.17 (Part 63 as modified by Section V), r 63.22(1), r 63.24(1) and
r 63.28: whether rule `r` of Part 63 applies to an IPEC claim. -/
def appliesInIPEC (r : String) (smallClaim : Bool) : Bool :=
  if smallClaim then smallClaimRules.contains r else !(["63.7", "63.9"].contains r)

/-- r 63.28(3): on the IPEC small claims track the 42-day Patents Court defence
period (r 63.7), the £500,000 limit (r 63.17A) and the Part 46 scale costs
(r 63.26(3)) do not apply. -/
example : appliesInIPEC "63.7" true = false ∧ appliesInIPEC "63.17A" true = false ∧
    appliesInIPEC "63.26(3)" true = false ∧ appliesInIPEC "63.22" true = true ∧
    appliesInIPEC "63.7" false = false ∧ appliesInIPEC "63.10" false = true := by decide

/-- r 63.22 applies to every IPEC claim, small or not. -/
theorem r63_22_always (b : Bool) : appliesInIPEC "63.22" b = true := by cases b <;> decide

end Part63
end CPR
