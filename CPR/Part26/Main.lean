import CPR.Part16.Main
import CPR.Part08.Main

/-!
# CPR Part 26: Case Management – Preliminary Stage

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/26>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part26>
(page "Updated: Saturday, 6 April 2024"). This is the Part as rewritten
from 1 October 2023: four tracks, the intermediate track, and complexity bands.

| Rule | Subject | Status |
|---|---|---|
| r 26.1 | Scope; the four tracks | formalised (`CPR.Track`, in `CPR/Basic/Track.lean`) |
| r 26.2 | Automatic transfer in the High Court | formalised ((6) Production Centre variation structural) |
| r 26.3 | Transfer of money claims within the County Court; "relevant time" | formalised ((2) court officer's discretion structural) |
| r 26.4 | Notice of proposed allocation; directions questionnaires; 14/28 days; default | formalised ((8) Production Centre structural; (10) options listed) |
| r 26.5 | Stay to allow for settlement | formalised ((3)–(4) discretions structural) |
| r 26.6 | Referral to the Small Claims Mediation Service | formalised (rule text; and, separately, r 26.6 as modified for the PD 51ZE automatic-referral pilot: see Source check) |
| r 26.7 | When the court allocates and assigns | formalised ((4)–(7) structural) |
| r 26.8 | Claims under Practice Direction 27B | formalised |
| r 26.9 | Scope of each track (small, fast, intermediate, multi) | formalised |
| r 26.10 | RTA circumstances giving the £1,000 PSLA limit | formalised |
| r 26.11 | Child / protected party whiplash claims: fast track | formalised |
| r 26.12 | Allocation – general; no small claims for harassment / unlawful eviction | formalised |
| r 26.13 | Matters relevant to allocation; assessing financial value | formalised ((1) factors structural) |
| r 26.14 | Assignment to complexity bands; agreement of the parties | formalised |
| r 26.15 | Table 1: fast track complexity bands | formalised |
| r 26.16 | Table 2: intermediate track complexity bands | formalised |
| r 26.17 | Notice of allocation and assignment | structural |
| r 26.18 | Reallocation and reassignment | formalised |
| r 26.19 | Trial with a jury: 28 days; libel and slander | formalised |

Counts: 18 formalised, 0 partial, 1 structural (r 26.17), 0 omitted.

Files: this file covers rr 26.1 and 26.9–26.13 (the tracks, their scope and
allocation); `CPR/Part26/Procedure.lean` covers rr 26.2–26.8 and 26.14–26.19.

Money is in **pence** throughout (`Part16.pounds n = n * 100`), so the
figures can be compared directly with the r 16.3 statement of value.

Note on small claims mediation (see also the source check below): the
text of r 26.6 has **not** been amended since Part 26 was substituted on
1 October 2023. Under the rule itself, referral to the Mediation Service
depends on every party agreeing (r 26.6(2)(b), (4)); that is what
`MediationFacts.referred` models. The automatic ("compulsory") referral of
small claims introduced from 22 May 2024 was made by **Practice Direction
51ZE** (Small Claims Track Automatic Referral to Mediation Pilot Scheme),
made under r 51.2, which modifies rr 26.6, 27.8, 27.14 and 45.13 for pilot
claims issued from 22 May 2024 while the pilot runs (to 6 April 2027); it is
not an amending statutory instrument and so does not appear on
legislation.gov.uk. Because the PD rewrites the rule's own text for pilot
claims, r 26.6 as so modified is modelled separately in
`CPR/Part26/Procedure.lean` (`PilotMediationFacts`), apart from the
rule-text model.

## Source check

The definitive text is
<https://www.legislation.gov.uk/uksi/1998/3132/part/26>, "up to date with
all changes known to be in force on or before 14 December 2026" (outstanding
effects listed concern only rr 77.1A(c) and 77.2A, S.I. 2026/97; r 26.6
carries no amendment annotation, and no annotation in Part 27 is later than
1 October 2023). **No differences of substance**
between that text and the justice.gov.uk text modelled here; the amendments
made since Part 26 was substituted by S.I. 2023/572 (1 October 2023) are all
modelled:

* S.I. 2023/788 r 16 (1 October 2023): drafting changes to rr 26.2, 26.3(6)(a)
  ("Civil National Business Centre"), 26.4(5), (10), 26.9(5)(b), 26.16
  Table 2 (band 1(b)(ii)), 26.17 heading.
* S.I. 2024/106 r 6 (6 April 2024): r 26.7(1)(a) "when" → "after"; r 26.9(10)(b)
  clinical negligence exception rewritten as (i)–(iii) with the Limitation
  Act proviso; a word omitted at the end of r 26.9(10)(d) and a word
  substituted in r 26.9(10)(e)(ii); r 26.9(10)(f) (public authority trespass
  to the person) inserted.
* S.I. 2024/839 r 7 (1 October 2024): r 26.15 Table 1 band 3(e) reads
  "other claims for a sum of money, whether the sum is specified or
  unspecified, except claims that fall under complexity band 1(b)".

Points in the official text (both sites):

* [QA r26-9-10-b] r 26.9(10)(b), as in force, excepts a clinical negligence
  claim from compulsory multi-track allocation only if "(i) the claim is one
  which would normally be allocated to the intermediate track" **and**
  liability is admitted in full in the letter of response with no
  Limitation Act 1980 defence. Read literally, a £5,000 clinical negligence
  claim with liability admitted must go to the multi-track, while a £50,000
  one stays on the intermediate track (see `MultiTrackGrounds.apply`,
  `clinicalNegligence_not_intermediate_multi` and the examples after it).
* [QA r26-9-10-d] r 26.9(10)(d) reads "(d) a claim is one the court could
  order to be tried by jury ...", so with the lead-in "A claim must be
  allocated to the multi-track where that claim is—" the limb repeats "a
  claim is" and does not parse. The meaning is clear
  (`MultiTrackGrounds.juryTriable`).
* [QA r26-15-table1-band2b] r 26.15 Table 1, complexity band 2(b), reads
  "personal injury claims to which the Pre-action Protocol for Resolution of
  Package Travel Claims apply": a single Protocol takes "applies". The
  error is grammatical only (`FastCategory.packageTravelPI` in `Procedure.lean`).
* [QA part26-contents-r26-14] The contents table reads "Assignment within
  the fast track and intermediate track | Rule 26.14". The heading of
  r 26.14 reads "Assignment within the fast track and the intermediate
  track".
* [QA r26-9-1] r 26.9(1)(a)(ii)(cc) ends with a full stop ("£1,500 in any
  other claim for personal injuries."), although sub-paragraphs (b) and (c)
  of the same sentence follow. r 26.9(1)(c)(i) reads "the contract holder is
  seeking an order", without the hyphen that "contract-holder" has later in
  the same sub-paragraph, in the opening words of (c) and in r 26.12(3).
  Neither point affects the meaning (`PIFacts.pslaLimit`,
  `Claim.repairWithinSmall`).
* [QA r26-19-1] r 26.19(1) excepts "a claim for libel and slander" from the
  28-day limit, and r 26.19(2) provides for "A claim for libel or slander".
  See `juryApplicationInTime` in `CPR/Part26/Procedure.lean`.
* [QA b3-part26] On justice.gov.uk footnote markers run into the text (e.g.
  "County Courts Act 1984(3)" in r 26.9(10)(d)) and the tables in
  rr 26.15–26.16 are laid out differently (same words).

The text of PD 51ZE modelled here is at
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part51/practice-direction-51ze-small-claims-track-automatic-referral-to-mediation-pilot-scheme>
(page "Updated: Thursday, 1 October 2026").
-/

namespace CPR
namespace Part26

open Date Part02
open Part16 (pounds)

/-! ## r 26.1: the four tracks

The four tracks of r 26.1(2) are `CPR.Track` (`CPR/Basic/Track.lean`), with
`Track.rank` ordering them by procedural weight. -/

/-- r 8.9(c) read with r 26.1(2): a Part 8 claim is on the multi-track
whatever track Part 26 would give it. -/
theorem part8_claim_multi (s : Part08.Status) (h : s.part8Applies = true) (t : Track) :
    Part08.track s t = .multi :=
  Part08.part8_multi_track s h t

/-! ## r 26.13(2)–(3): assessing financial value -/

/-- r 26.13(2): the money side of a claim, with each item the court must
disregard when it assesses financial value. All in pence. -/
structure MoneyClaim where
  /-- The sum claimed (or the value put on an unspecified claim), excluding
  interest and costs. -/
  claimed : Nat
  /-- (2)(a) any part of `claimed` that is not in dispute. -/
  notInDispute : Nat
  /-- (2)(b) any claim for interest. -/
  interest : Nat
  /-- (2)(c) costs. -/
  costs : Nat
  /-- (2)(d) the reduction alleged for contributory negligence. -/
  contributoryNegligence : Nat
  /-- (2)(e) the amount prescribed by rr 45.45(1)(a)(ii) and 45.50(2)(b)(ii)
  for a claim including non-monetary relief. -/
  prescribedNonMonetary : Nat
  deriving DecidableEq, Repr

/-- r 26.13(2): the financial value: the sum in dispute, with interest,
costs, contributory negligence and the prescribed amount all disregarded.

Modelling choice: "disregard any contributory negligence" is read as valuing
the claim on full liability, so the alleged reduction is not deducted;
"any amount not in dispute" is deducted from the sum claimed. -/
def MoneyClaim.financialValue (m : MoneyClaim) : Nat := m.claimed - m.notInDispute

/-- A claim for a plain sum, nothing admitted, no interest or costs. -/
def MoneyClaim.ofSum (v : Nat) : MoneyClaim := ⟨v, 0, 0, 0, 0, 0⟩

/-- r 26.13(2)(b)–(e): interest, costs, contributory negligence and the
prescribed amount never affect the financial value. -/
theorem financialValue_ignores (m : MoneyClaim) (i c n p : Nat) :
    { m with interest := i, costs := c, contributoryNegligence := n,
             prescribedNonMonetary := p }.financialValue = m.financialValue := rfl

/-- r 26.13(2)(a): admitting part of a claim can only lower its value. -/
theorem financialValue_le_claimed (m : MoneyClaim) : m.financialValue ≤ m.claimed :=
  Nat.sub_le _ _

/-- r 26.13(3): where several claimants with separate claims use one claim
form, each claim is valued separately.

Modelling choice: the rule says the claims are considered separately but not
how the result feeds into a single allocation. The value used for
allocation is taken to be the largest individual claim when the claims are
separate, and the total otherwise. -/
def valueForAllocation (separate : Bool) (cs : List MoneyClaim) : Nat :=
  if separate then cs.foldl (fun acc m => max acc m.financialValue) 0
  else cs.foldl (fun acc m => acc + m.financialValue) 0

/-- Where two claimants have separate claims of £6,000 and £7,000, the value
for allocation is £7,000. If the same sums are claimed jointly, it is
£13,000. -/
example : valueForAllocation true [.ofSum (pounds 6000), .ofSum (pounds 7000)] = pounds 7000 := by
  decide
example : valueForAllocation false [.ofSum (pounds 6000), .ofSum (pounds 7000)] = pounds 13000 := by
  decide

/-! ## r 26.9(1)–(3), r 26.10, r 26.11: personal injury and road traffic accidents -/

/-- 31 May 2021, the whiplash reform date in rr 26.10(a) and 26.11(1)(a). -/
def whiplashReformDate : Date := ofYMD 2021 5 31

/-- Facts about a road traffic accident (r 26.9(3)) relevant to rr 26.10 and
26.11. -/
structure RTAFacts where
  accidentDate : Date
  /-- r 26.10(b), r 26.11(1)(b)(i): the claimant is a child or protected
  party (on the date proceedings are started). -/
  claimantChildOrProtected : Bool
  /-- r 26.11(1)(b)(ii): the claimant was a child when the claim was first
  presented under the RTA Protocol. -/
  childWhenPresented : Bool
  /-- r 26.11(1)(c): the claim consists of or includes a whiplash injury claim. -/
  whiplash : Bool
  /-- r 26.10(c): motor cyclist, pillion or sidecar passenger, wheelchair or
  mobility scooter user, cyclist, horse rider or pedestrian. -/
  vulnerableRoadUser : Bool
  /-- r 26.10(d)(i): undischarged bankrupt on the date proceedings start. -/
  claimantBankrupt : Bool
  /-- r 26.10(d)(ii): claimant or defendant acts as personal representative. -/
  personalRepresentative : Bool
  /-- r 26.10(e): defendant's vehicle registered outside the UK at the accident. -/
  foreignVehicle : Bool
  deriving DecidableEq, Repr

/-- r 26.11(1): accident on or after 31 May 2021, child or protected party
claimant (or a child when presented under the Protocol), whiplash claim. -/
def RTAFacts.r26_11 (r : RTAFacts) : Bool :=
  decide (whiplashReformDate.num ≤ r.accidentDate.num) &&
    (r.claimantChildOrProtected || r.childWhenPresented) && r.whiplash

/-- r 26.10: the circumstances in which the £1,000 PSLA limit applies.
Limbs (b), (d) and (e) apply "unless rule 26.11 applies". -/
def RTAFacts.r26_10 (r : RTAFacts) : Bool :=
  decide (r.accidentDate.num < whiplashReformDate.num) ||
    (!r.r26_11 && r.claimantChildOrProtected) ||
    r.vulnerableRoadUser ||
    (!r.r26_11 && (r.claimantBankrupt || r.personalRepresentative)) ||
    (!r.r26_11 && r.foreignVehicle)

/-- A personal injury claim (r 2.3). -/
structure PIFacts where
  /-- r 26.9(2): the value of the claim for damages for pain, suffering and
  loss of amenity (PSLA) only (pence). -/
  psla : Nat
  /-- `some` iff the injuries arise from a road traffic accident (r 26.9(3)). -/
  rta : Option RTAFacts
  deriving DecidableEq, Repr

/-- r 26.9(1)(a)(ii): the PSLA limit for the small claims track:
(aa) £5,000 for RTA claims, (bb) £1,000 for RTA claims in r 26.10
circumstances, (cc) £1,500 for any other personal injury claim. -/
def PIFacts.pslaLimit (p : PIFacts) : Nat :=
  match p.rta with
  | none => pounds 1500
  | some r => if r.r26_10 then pounds 1000 else pounds 5000

def PIFacts.r26_11 (p : PIFacts) : Bool :=
  match p.rta with
  | none => false
  | some r => r.r26_11

/-- For an adult driver's whiplash claim from an accident in June 2021, the
PSLA limit is £5,000. -/
example : (PIFacts.mk 0 (some ⟨ofYMD 2021 6 1, false, false, true, false, false, false, false⟩)).pslaLimit
    = pounds 5000 := by decide
/-- If the same accident happened on 30 May 2021, r 26.10(a) applies and the
limit is £1,000. -/
example : (PIFacts.mk 0 (some ⟨ofYMD 2021 5 30, false, false, true, false, false, false, false⟩)).pslaLimit
    = pounds 1000 := by decide
/-- For a cyclist (r 26.10(c)) injured after the reform date, the limit is
£1,000. -/
example : (PIFacts.mk 0 (some ⟨ofYMD 2023 1 9, false, false, false, true, false, false, false⟩)).pslaLimit
    = pounds 1000 := by decide
/-- For a tripping claim, which is not an RTA claim, the limit is £1,500. -/
example : (PIFacts.mk 0 none).pslaLimit = pounds 1500 := by decide

/-- The PSLA limit is always one of the three figures in r 26.9(1)(a)(ii). -/
theorem pslaLimit_cases (p : PIFacts) :
    p.pslaLimit = pounds 1000 ∨ p.pslaLimit = pounds 1500 ∨ p.pslaLimit = pounds 5000 := by
  unfold PIFacts.pslaLimit
  split
  · exact Or.inr (Or.inl rfl)
  · split
    · exact Or.inl rfl
    · exact Or.inr (Or.inr rfl)

/-- r 26.10(a): every RTA before 31 May 2021 has the £1,000 limit. -/
theorem pre_reform_rta_limit (p : PIFacts) (r : RTAFacts) (hr : p.rta = some r)
    (hd : r.accidentDate.num < whiplashReformDate.num) : p.pslaLimit = pounds 1000 := by
  have : r.r26_10 = true := by simp [RTAFacts.r26_10, hd]
  simp [PIFacts.pslaLimit, hr, this]

/-! ## r 26.9(10)–(11): claims that must go to the multi-track -/

/-- r 26.9(10)–(11): grounds on which a claim must be allocated to the
multi-track. -/
structure MultiTrackGrounds where
  /-- (a) a mesothelioma or asbestos lung disease claim. -/
  mesotheliomaOrAsbestos : Bool
  /-- (b) includes a claim for clinical negligence. -/
  clinicalNegligence : Bool
  /-- (b)(ii)–(iii) a full admission of liability in the defendant's letter of
  response under the Clinical Disputes Protocol. -/
  fullAdmissionInLetterOfResponse : Bool
  /-- (b) proviso: the defendant has raised a Limitation Act 1980 defence. -/
  limitationDefence : Bool
  /-- (c) damages for harm, abuse or neglect of or by children or vulnerable adults. -/
  abuseOrNeglect : Bool
  /-- (d) a claim the court could order to be tried by jury (s 66(3) CCA 1984,
  s 69(1) SCA 1981).

  [QA r26-9-10-d] The limb reads "(d) a claim is one the court could order
  to be tried by jury"; after the lead-in "where that claim is—" the words
  "a claim is" are repeated, where the other limbs read "(a) a mesothelioma
  claim…", "(b) one which includes…" and "(c) a claim for damages…". The
  meaning is clear and the field is unaffected. -/
  juryTriable : Bool
  /-- (e) a claim against the police for an intentional or reckless tort or
  under the Human Rights Act 1998. -/
  policeIntentionalTortOrHRA : Bool
  /-- (11) negligent police driving, employer's liability, or an accidental fall
  on police premises: (10)(e) does not apply. -/
  policeExcepted : Bool
  /-- (f) a claim against a public authority for trespass to the person. -/
  publicAuthorityTrespass : Bool
  /-- (f) the court considers multi-track allocation not in the interests of
  justice, having regard to r 26.13(1). -/
  trespassNotInInterestsOfJustice : Bool
  deriving DecidableEq, Repr

def MultiTrackGrounds.noGrounds : MultiTrackGrounds :=
  ⟨false, false, false, false, false, false, false, false, false, false⟩

/-- r 26.9(10): whether a claim must be allocated to the multi-track, given
whether it "would normally be allocated to the intermediate track"
(exception (b)(i) for clinical negligence).

[QA r26-9-10-b] Modelling choice: r 26.9(10) is applied literally to every
claim, including claims whose normal track would otherwise be the small
claims or fast track (r 26.9(5) and (7) are expressly "subject to" (10);
"must" in (10) overrides the "normal track" in (1) and (4)). Exception
(b)(i) covers only a claim that "would normally be allocated to the
intermediate track". One consequence, shown below
(`clinicalNegligence_not_intermediate_multi`), is that a small clinical
negligence claim must go to the multi-track even where liability is
admitted in full in the letter of response and no limitation defence is
raised, while one on the intermediate track need not.

r 26.9(10)(b)(i)–(iii) and (f) are as amended by S.I. 2024/106 r 6(2)
(6 April 2024) and unchanged since. -/
def MultiTrackGrounds.apply (g : MultiTrackGrounds) (normallyIntermediate : Bool) : Bool :=
  g.mesotheliomaOrAsbestos ||
    (g.clinicalNegligence &&
      !(normallyIntermediate && g.fullAdmissionInLetterOfResponse && !g.limitationDefence)) ||
    g.abuseOrNeglect || g.juryTriable ||
    (g.policeIntentionalTortOrHRA && !g.policeExcepted) ||
    (g.publicAuthorityTrespass && !g.trespassNotInInterestsOfJustice)

theorem noGrounds_apply (b : Bool) : MultiTrackGrounds.noGrounds.apply b = false := by
  cases b <;> rfl

/-! ## r 26.9: the claim and its normal track -/

/-- What the court considers likely about the trial (r 26.9(6), (7)(c)–(d)). -/
structure TrialEstimate where
  /-- Likely length of trial, in court days, if managed proportionately.
  Modelling choice: a part day counts as a whole day, and the same estimate
  serves (6)(a) ("likely to last for no longer than one day") and (7)(c)(i)
  ("will not last longer than three days"). -/
  days : Nat
  /-- (6)(b)(i): the most oral experts any one party is likely to call in one field. -/
  expertsPerPartyPerField : Nat
  /-- (6)(b)(ii): the number of expert fields with oral expert evidence. -/
  expertFields : Nat
  /-- (7)(c)(ii): the most oral experts any one party is likely to call. -/
  expertsPerParty : Nat
  /-- (7)(c)(iii): the claim may be justly and proportionately managed under
  Section IV of Part 28. -/
  manageableUnderPart28IV : Bool
  /-- (7)(c)(iv): there are no additional factors making the intermediate track
  inappropriate. -/
  noAdditionalFactors : Bool
  /-- (7)(d): number of claimants. -/
  claimants : Nat
  /-- (7)(d): number of defendants. -/
  defendants : Nat
  deriving DecidableEq, Repr

/-- A one-day, one-expert, one-against-one trial. -/
def TrialEstimate.simple : TrialEstimate := ⟨1, 1, 1, 1, true, true, 1, 1⟩

/-- r 26.9(6): fast track trial criteria. -/
def TrialEstimate.fastCriteria (t : TrialEstimate) : Bool :=
  decide (t.days ≤ 1) && decide (t.expertsPerPartyPerField ≤ 1) && decide (t.expertFields ≤ 2)

/-- r 26.9(7)(d): one claimant against one or two defendants, or two
claimants against one defendant. -/
def TrialEstimate.partiesOk (t : TrialEstimate) : Bool :=
  (t.claimants == 1 && (t.defendants == 1 || t.defendants == 2)) ||
    (t.claimants == 2 && t.defendants == 1)

/-- r 26.9(7)(c)–(d): intermediate track trial criteria. -/
def TrialEstimate.intermediateCriteria (t : TrialEstimate) : Bool :=
  decide (t.days ≤ 3) && decide (t.expertsPerParty ≤ 2) && t.manageableUnderPart28IV &&
    t.noAdditionalFactors && t.partiesOk

/-- The facts that fix a claim's normal track under r 26.9. -/
structure Claim where
  /-- The money claimed, valued under r 26.13(2). -/
  money : MoneyClaim
  /-- The claim is or includes a claim for monetary relief. -/
  monetary : Bool
  /-- The claim is or includes a claim for non-monetary relief. -/
  nonMonetary : Bool
  /-- `some` iff it is a claim for personal injuries. -/
  pi : Option PIFacts
  /-- `some cost` iff it includes a claim by a residential tenant (r 26.9(1)(b))
  or a Welsh contract-holder (r 26.9(1)(c)) for an order that the landlord
  carry out repairs or other work, with the estimated cost (pence). -/
  repairCost : Option Nat
  /-- r 26.12(2)–(3): includes a tenant's or contract-holder's claim against
  the landlord for harassment or unlawful eviction. -/
  harassmentOrEviction : Bool
  multiGrounds : MultiTrackGrounds
  trial : TrialEstimate
  /-- r 26.9(5)(b)(ii)(cc): fast track allocation of a non-monetary claim is
  in the interests of justice. -/
  interestsOfJusticeFast : Bool
  /-- r 26.9(8)–(9): intermediate track allocation is in the interests of justice. -/
  interestsOfJusticeIntermediate : Bool
  deriving DecidableEq, Repr

namespace Claim

/-- The financial value of the claim (r 26.13(2)). -/
def value (c : Claim) : Nat := c.money.financialValue

/-- r 26.9(1)(a): a PI claim is within the small claims track if its value is
not more than £10,000 and its PSLA damages are within the relevant limit. -/
def piWithinSmall (c : Claim) : Bool :=
  match c.pi with
  | none => true
  | some p => decide (c.value ≤ pounds 10000) && decide (p.psla ≤ p.pslaLimit)

/-- r 26.9(1)(b)–(c): a repair claim is within the small claims track if the
work is estimated at not more than £1,000 and any other damages claimed are
not more than £1,000.

Modelling choice: the financial value of the money side of the claim
(`value`, r 26.13(2)) is taken as "the value of any other claim for
damages" in (b)(iii) and (c)(iii). -/
def repairWithinSmall (c : Claim) : Bool :=
  match c.repairCost with
  | none => true
  | some k => decide (k ≤ pounds 1000) && decide (c.value ≤ pounds 1000)

/-- r 26.9(1) and (4): whether the claim is within the scope of the small
claims track.

Modelling choice: (4) is "subject to paragraph (1)", so a personal injury or
repair claim is tested only under (1) (and must satisfy every limb of (1)
that applies to it); and (4) ("any claim which has a value of not more than
£10,000") is read as covering claims for monetary relief only, since
otherwise every claim for purely non-monetary relief would have value nil and
r 26.9(5)(b)(ii) would never apply. -/
def smallScope (c : Claim) : Bool :=
  if c.pi.isSome || c.repairCost.isSome then c.piWithinSmall && c.repairWithinSmall
  else !c.nonMonetary && decide (c.value ≤ pounds 10000)

/-- r 26.11 applies to the claim. -/
def r26_11 (c : Claim) : Bool :=
  match c.pi with
  | none => false
  | some p => p.r26_11

/-- rr 26.11(2), 26.12(2)–(3): the claim must not go to the small claims track. -/
def smallBarred (c : Claim) : Bool := c.harassmentOrEviction || c.r26_11

/-- r 26.9(5)–(6): within the scope of the fast track. -/
def fastScope (c : Claim) : Bool :=
  decide (c.value ≤ pounds 25000) && c.trial.fastCriteria &&
    (!c.nonMonetary || c.interestsOfJusticeFast)

/-- r 26.9(7)–(8): within the scope of the intermediate track. -/
def intermediateScope (c : Claim) : Bool :=
  c.monetary && decide (c.value ≤ pounds 100000) && c.trial.intermediateCriteria &&
    (!c.nonMonetary || c.interestsOfJusticeIntermediate)

/-- The normal track before r 26.9(10) is applied.

Modelling choice (r 26.11(1)): "the fast track is the normal track" for a
child's whiplash claim is read as displacing only the small claims track:
it applies where the claim would otherwise be within the small claims track;
a larger such claim follows the ordinary rules. A claim barred from the small
claims track by r 26.12(2)–(3) is likewise treated as having no small claims
normal track and falls to be tested against the fast track and onwards. -/
def baseTrack (c : Claim) : Track :=
  if c.smallScope && !c.smallBarred then .smallClaims
  else if c.r26_11 && c.smallScope then .fast
  else if c.fastScope then .fast
  else if c.intermediateScope then .intermediate
  else .multi

/-- r 26.9(10): the claim must be allocated to the multi-track. -/
def mustBeMulti (c : Claim) : Bool :=
  c.multiGrounds.apply (c.baseTrack == .intermediate)

/-- r 26.9: the normal track for the claim. -/
def normalTrack (c : Claim) : Track :=
  if c.mustBeMulti then .multi else c.baseTrack

/-! ### The rule text, track by track

These four tests restate r 26.9 paragraph by paragraph; `normalTrack_iff`
shows they pick out exactly the track `normalTrack` computes. -/

/-- r 26.9(1), (4), with rr 26.11(2), 26.12(2)–(3) and r 26.9(10). -/
def smallIsNormal (c : Claim) : Bool :=
  c.smallScope && !c.smallBarred && !c.mustBeMulti

/-- r 26.9(5)–(6) and r 26.11(1): small claims is not the normal track and the
fast track criteria are met (or r 26.11 applies), and (10) does not apply. -/
def fastIsNormal (c : Claim) : Bool :=
  !c.smallIsNormal && !c.mustBeMulti && ((c.r26_11 && c.smallScope) || c.fastScope)

/-- r 26.9(7)–(8): suitable for neither the small claims nor the fast track,
within the intermediate criteria, and (10) does not apply. -/
def intermediateIsNormal (c : Claim) : Bool :=
  !c.smallIsNormal && !c.fastIsNormal && !c.mustBeMulti && c.intermediateScope

/-- r 26.9(10), (12): the multi-track. -/
def multiIsNormal (c : Claim) : Bool :=
  c.mustBeMulti || (!c.smallIsNormal && !c.fastIsNormal && !c.intermediateIsNormal)

def isNormal (c : Claim) : Track → Bool
  | .smallClaims => c.smallIsNormal
  | .fast => c.fastIsNormal
  | .intermediate => c.intermediateIsNormal
  | .multi => c.multiIsNormal

end Claim

/-- The paragraph-by-paragraph tests of r 26.9 agree with `normalTrack`. -/
theorem normalTrack_iff (c : Claim) (t : Track) : c.normalTrack = t ↔ c.isNormal t = true := by
  unfold Claim.normalTrack Claim.baseTrack Claim.isNormal Claim.multiIsNormal
    Claim.intermediateIsNormal Claim.fastIsNormal Claim.smallIsNormal
  cases c.smallScope <;> cases c.smallBarred <;> cases c.r26_11 <;> cases c.fastScope <;>
    cases c.intermediateScope <;> cases c.mustBeMulti <;> cases t <;> simp

/-- **Every claim has exactly one normal track** under r 26.9: of the four
paragraph-by-paragraph tests, exactly one is satisfied. -/
theorem exactly_one_normal_track (c : Claim) :
    ([Track.smallClaims, .fast, .intermediate, .multi].filter (c.isNormal ·)).length = 1 := by
  have h := fun t => normalTrack_iff c t
  have hs := h .smallClaims; have hf := h .fast; have hi := h .intermediate; have hm := h .multi
  cases hn : c.normalTrack <;> rw [hn] at hs hf hi hm <;>
    simp only [reduceCtorEq, true_iff, false_iff] at hs hf hi hm <;>
    simp [hs, hf, hi, hm]

/-- r 26.13(2): the normal track depends on the money claimed only through its
financial value. -/
theorem normalTrack_depends_on_value (c : Claim) (m : MoneyClaim)
    (h : m.financialValue = c.money.financialValue) :
    { c with money := m }.normalTrack = c.normalTrack := by
  have hv : ({ c with money := m } : Claim).value = c.value := h
  unfold Claim.normalTrack Claim.mustBeMulti Claim.baseTrack Claim.smallScope
    Claim.piWithinSmall Claim.repairWithinSmall Claim.fastScope Claim.intermediateScope
  rw [hv]
  rfl

/-- **r 26.13(2)**: interest, costs, contributory negligence and the
prescribed non-monetary amount can never move a claim to another track. -/
theorem normalTrack_ignores_interest_costs_cn (c : Claim) (i k n p : Nat) :
    { c with money := { c.money with interest := i, costs := k, contributoryNegligence := n,
                                     prescribedNonMonetary := p } }.normalTrack
      = c.normalTrack :=
  normalTrack_depends_on_value c _ rfl

/-! ### Plain money claims -/

/-- A claim for a sum of money only (e.g. in contract or debt), with no
personal injury, repair, harassment or multi-track feature. -/
def Claim.moneyOnly (v : Nat) (t : TrialEstimate := .simple) : Claim :=
  { money := .ofSum v, monetary := true, nonMonetary := false, pi := none, repairCost := none,
    harassmentOrEviction := false, multiGrounds := .noGrounds, trial := t,
    interestsOfJusticeFast := false, interestsOfJusticeIntermediate := false }

/-- **A £5,000 contract claim is normally allocated to the small claims track.** -/
example : (Claim.moneyOnly (pounds 5000)).normalTrack = .smallClaims := by decide

/-- A £9,000 debt claim with £2,000 interest and £1,500 costs is still on the
small claims track (r 26.13(2)(b)–(c)). -/
example : ({ Claim.moneyOnly (pounds 9000) with
    money := ⟨pounds 9000, 0, pounds 2000, pounds 1500, 0, 0⟩ }).normalTrack = .smallClaims := by
  decide

/-- Where £14,000 is claimed and £5,000 of it is admitted, the value is
£9,000 and the claim is on the small claims track (r 26.13(2)(a)). -/
example : ({ Claim.moneyOnly (pounds 14000) with
    money := ⟨pounds 14000, pounds 5000, 0, 0, 0, 0⟩ }).normalTrack = .smallClaims := by decide

/-- A £20,000 claim with a one-day trial is on the fast track. -/
example : (Claim.moneyOnly (pounds 20000)).normalTrack = .fast := by decide
/-- A £20,000 claim with a two-day trial is on the intermediate track. -/
example : (Claim.moneyOnly (pounds 20000) { TrialEstimate.simple with days := 2 }).normalTrack
    = .intermediate := by decide
/-- A £60,000 claim with a three-day trial is on the intermediate track. With
three defendants, a £60,000 claim is on the multi-track. -/
example : (Claim.moneyOnly (pounds 60000) { TrialEstimate.simple with days := 3 }).normalTrack
    = .intermediate := by decide
example : (Claim.moneyOnly (pounds 60000) { TrialEstimate.simple with defendants := 3 }).normalTrack
    = .multi := by decide
/-- A £150,000 claim is on the multi-track. -/
example : (Claim.moneyOnly (pounds 150000)).normalTrack = .multi := by decide
/-- At the boundaries, a claim of exactly £10,000 is on the small claims
track and a claim of £10,000.01 is not. -/
example : (Claim.moneyOnly (pounds 10000)).normalTrack = .smallClaims := by decide
example : (Claim.moneyOnly (pounds 10000 + 1)).normalTrack = .fast := by decide
example : (Claim.moneyOnly (pounds 25000)).normalTrack = .fast := by decide
example : (Claim.moneyOnly (pounds 25000 + 1)).normalTrack = .intermediate := by decide
example : (Claim.moneyOnly (pounds 100000) { TrialEstimate.simple with days := 3 }).normalTrack
    = .intermediate := by decide
example : (Claim.moneyOnly (pounds 100000 + 1)).normalTrack = .multi := by decide

/-- **r 26.9(4)**: every money-only claim with value at most £10,000 and no
special feature has the small claims track as its normal track. -/
theorem moneyOnly_small (v : Nat) (t : TrialEstimate) (h : v ≤ pounds 10000) :
    (Claim.moneyOnly v t).normalTrack = .smallClaims := by
  have h' : v ≤ 1000000 := h
  simp [Claim.normalTrack, Claim.mustBeMulti, noGrounds_apply, Claim.baseTrack, Claim.smallScope,
    Claim.smallBarred, Claim.r26_11, Claim.moneyOnly, Claim.value, MoneyClaim.financialValue,
    MoneyClaim.ofSum, Part16.pounds, h']

/-- **No claim worth more than £10,000 has the small claims track as its
normal track**, whatever its other features. -/
theorem not_small_of_value_gt (c : Claim) (h : pounds 10000 < c.value) :
    c.normalTrack ≠ .smallClaims := by
  intro hn
  have h1 := (normalTrack_iff c .smallClaims).mp hn
  simp only [Claim.isNormal, Claim.smallIsNormal, Bool.and_eq_true] at h1
  have hs := h1.1.1
  have e1 : pounds 10000 = 1000000 := rfl
  have e2 : pounds 1000 = 100000 := rfl
  unfold Claim.smallScope Claim.piWithinSmall Claim.repairWithinSmall at hs
  cases hp : c.pi <;> cases hr : c.repairCost <;> simp only [hp, hr, Option.isSome_none, Option.isSome_some, Bool.or_false, Bool.or_true, Bool.and_eq_true, decide_eq_true_eq, ite_true, ite_false, Bool.false_eq_true, Bool.not_eq_true'] at hs <;> omega

/-- **A £20,000 claim is not normally a small claim.** Allocating it to the
small claims track would be a departure from the normal track; see
`Claim.mayAllocate` and the note on consent there. -/
theorem twenty_thousand_not_small (c : Claim) (h : c.value = pounds 20000) :
    c.normalTrack ≠ .smallClaims :=
  not_small_of_value_gt c (by rw [h]; decide)

/-- For plain money claims the normal track matches the r 16.3(2)(b) value
band "not more than £10,000" exactly. -/
theorem moneyOnly_small_iff_band (v : Nat) (t : TrialEstimate) :
    (Claim.moneyOnly v t).normalTrack = .smallClaims ↔ Part16.ValueBand.of v = .upTo10k := by
  constructor
  · intro hn
    have hv : v ≤ pounds 10000 := by
      apply Nat.le_of_not_lt; intro hlt
      exact not_small_of_value_gt (Claim.moneyOnly v t)
        (by simpa [Claim.value, Claim.moneyOnly, MoneyClaim.financialValue, MoneyClaim.ofSum]
          using hlt) hn
    simp [Part16.ValueBand.of, hv]
  · intro hb
    apply moneyOnly_small
    unfold Part16.ValueBand.of at hb
    split at hb
    · assumption
    · split at hb
      · cases hb
      · split at hb <;> cases hb

/-- The normal track of a plain money claim, in closed form. -/
theorem moneyOnly_normalTrack (v : Nat) (t : TrialEstimate) :
    (Claim.moneyOnly v t).normalTrack =
      if v ≤ pounds 10000 then .smallClaims
      else if v ≤ pounds 25000 ∧ t.fastCriteria = true then .fast
      else if v ≤ pounds 100000 ∧ t.intermediateCriteria = true then .intermediate
      else .multi := by
  have e : (Claim.moneyOnly v t).value = v := Nat.sub_zero v
  simp only [Claim.normalTrack, Claim.mustBeMulti, Claim.baseTrack,
    Claim.smallScope, Claim.smallBarred, Claim.r26_11, Claim.fastScope, Claim.intermediateScope, e]
  simp only [Claim.moneyOnly, Option.isSome_none, Bool.or_false, Bool.not_false, Bool.true_and,
    Bool.false_eq_true, ite_false, Bool.and_true, Bool.false_and, Bool.or_false]
  by_cases h1 : v ≤ pounds 10000 <;> by_cases h2 : v ≤ pounds 25000 <;>
    by_cases h3 : v ≤ pounds 100000 <;> cases hf : t.fastCriteria <;>
    cases hi : t.intermediateCriteria <;> simp [h1, h2, h3, noGrounds_apply]

/-- For plain money claims, a higher value never gives a lighter track. -/
theorem moneyOnly_monotone (v w : Nat) (t : TrialEstimate) (h : v ≤ w) :
    (Claim.moneyOnly v t).normalTrack.rank ≤ (Claim.moneyOnly w t).normalTrack.rank := by
  rw [moneyOnly_normalTrack, moneyOnly_normalTrack]
  simp only [Part16.pounds]
  cases t.fastCriteria <;> cases t.intermediateCriteria <;>
    by_cases a1 : v ≤ 10000 * 100 <;> by_cases a2 : v ≤ 25000 * 100 <;>
    by_cases a3 : v ≤ 100000 * 100 <;> by_cases b1 : w ≤ 10000 * 100 <;>
    by_cases b2 : w ≤ 25000 * 100 <;> by_cases b3 : w ≤ 100000 * 100 <;>
    simp [a1, a2, a3, b1, b2, b3, Track.rank] <;> omega

/-! ### Personal injury, r 26.11, r 26.12 and r 26.9(10) -/

/-- A personal injury claim of value `v` with PSLA `psla`. -/
def Claim.personalInjury (v psla : Nat) (rta : Option RTAFacts) : Claim :=
  { Claim.moneyOnly v with pi := some ⟨psla, rta⟩ }

/-- A slipping claim worth £4,000 with PSLA of £1,400 is on the small claims
track. With PSLA of £2,000 it is on the fast track, even though the total is
under £10,000. -/
example : (Claim.personalInjury (pounds 4000) (pounds 1400) none).normalTrack = .smallClaims := by
  decide
example : (Claim.personalInjury (pounds 4000) (pounds 2000) none).normalTrack = .fast := by decide

/-- An adult driver's whiplash claim from an accident after 31 May 2021, with
PSLA of £4,500, is on the small claims track. For a child claimant, r 26.11
puts it on the fast track. -/
example : (Claim.personalInjury (pounds 6000) (pounds 4500)
    (some ⟨ofYMD 2022 3 1, false, false, true, false, false, false, false⟩)).normalTrack
      = .smallClaims := by decide
example : (Claim.personalInjury (pounds 6000) (pounds 4500)
    (some ⟨ofYMD 2022 3 1, true, false, true, false, false, false, false⟩)).normalTrack
      = .fast := by decide

/-- **r 26.11(2)**: a claim to which r 26.11 applies never has the small
claims track as its normal track. -/
theorem r26_11_not_small (c : Claim) (h : c.r26_11 = true) : c.normalTrack ≠ .smallClaims := by
  intro hn
  have h1 := (normalTrack_iff c .smallClaims).mp hn
  simp [Claim.isNormal, Claim.smallIsNormal, Claim.smallBarred, h] at h1

/-- **r 26.12(2)–(3)**: a harassment or unlawful eviction claim also never has
the small claims track as its normal track. -/
theorem harassment_not_small (c : Claim) (h : c.harassmentOrEviction = true) :
    c.normalTrack ≠ .smallClaims := by
  intro hn
  have h1 := (normalTrack_iff c .smallClaims).mp hn
  simp [Claim.isNormal, Claim.smallIsNormal, Claim.smallBarred, h] at h1

/-- **r 26.9(10)(a)**: a mesothelioma claim is always multi-track, however
small. -/
theorem mesothelioma_multi (c : Claim) (h : c.multiGrounds.mesotheliomaOrAsbestos = true) :
    c.normalTrack = .multi := by
  simp [Claim.normalTrack, Claim.mustBeMulti, MultiTrackGrounds.apply, h]

/-- r 26.9(10)(e), (11): a police claim for an intentional tort is multi-track,
but not one arising from negligent police driving. -/
example : ({ Claim.moneyOnly (pounds 3000) with
    multiGrounds := { MultiTrackGrounds.noGrounds with policeIntentionalTortOrHRA := true } }).normalTrack
      = .multi := by decide
example : ({ Claim.moneyOnly (pounds 3000) with
    multiGrounds := { MultiTrackGrounds.noGrounds with
      policeIntentionalTortOrHRA := true, policeExcepted := true } }).normalTrack
      = .smallClaims := by decide

/-- [QA r26-9-10-b] r 26.9(10)(b) read literally: any clinical negligence
claim whose normal track apart from r 26.9(10) is not the intermediate track
must be allocated to the multi-track, whatever the admission of liability. -/
theorem clinicalNegligence_not_intermediate_multi (c : Claim)
    (h : c.multiGrounds.clinicalNegligence = true) (hb : c.baseTrack ≠ .intermediate) :
    c.normalTrack = .multi := by
  have hb' : (c.baseTrack == .intermediate) = false := by simpa using hb
  simp [Claim.normalTrack, Claim.mustBeMulti, MultiTrackGrounds.apply, h, hb']

/-- [QA r26-9-10-b] r 26.9(10)(b) read literally (see the modelling choice on
`MultiTrackGrounds.apply`): a £50,000 clinical negligence claim with liability
admitted in the letter of response stays on the intermediate track, but a
£5,000 one must go to the multi-track. -/
example : ({ Claim.moneyOnly (pounds 50000) with
    multiGrounds := { MultiTrackGrounds.noGrounds with
      clinicalNegligence := true, fullAdmissionInLetterOfResponse := true } }).normalTrack
      = .intermediate := by decide
example : ({ Claim.moneyOnly (pounds 5000) with
    multiGrounds := { MultiTrackGrounds.noGrounds with
      clinicalNegligence := true, fullAdmissionInLetterOfResponse := true } }).normalTrack
      = .multi := by decide

/-- [QA r26-9-10-b] The same for a £5,000 personal injury claim with PSLA of
£1,400, which apart from r 26.9(10) is on the small claims track: with
clinical negligence and a full admission in the letter of response, it must
go to the multi-track. -/
example : (Claim.personalInjury (pounds 5000) (pounds 1400) none).normalTrack = .smallClaims
    ∧ ({ Claim.personalInjury (pounds 5000) (pounds 1400) none with
      multiGrounds := { MultiTrackGrounds.noGrounds with
        clinicalNegligence := true, fullAdmissionInLetterOfResponse := true } }).normalTrack
      = .multi := by decide

/-- A tenant's repair claim with works estimated at £800 and damages of £600
is on the small claims track. With works estimated at £1,200 it is not. -/
example : ({ Claim.moneyOnly (pounds 600) with
    nonMonetary := true
    repairCost := some (pounds 800) }).normalTrack = .smallClaims := by decide
example : ({ Claim.moneyOnly (pounds 600) with
    nonMonetary := true
    repairCost := some (pounds 1200) }).normalTrack ≠ .smallClaims := by decide

/-! ## r 26.12–26.13: allocation -/

/-- r 26.13(1): the matters to which the court must have regard when deciding
the track (also used by r 26.9(10)(f), r 26.12(1), r 26.14(5)). Each field
records that the court had regard to the matter. -/
structure AllocationFactors where
  /-- (a) the financial value, if any, of the claim. -/
  financialValue : Bool
  /-- (b) the nature of the remedy sought. -/
  natureOfRemedy : Bool
  /-- (c) the likely complexity of the facts, law or evidence. -/
  complexity : Bool
  /-- (d) the number of parties or likely parties. -/
  numberOfParties : Bool
  /-- (e) the value and complexity of any counterclaim or additional claim. -/
  counterclaims : Bool
  /-- (f) the amount of oral evidence which may be required. -/
  oralEvidence : Bool
  /-- (g) the importance of the claim to non-parties. -/
  importanceToNonParties : Bool
  /-- (h) the views expressed by the parties. -/
  partiesViews : Bool
  /-- (i) the circumstances of the parties. -/
  circumstances : Bool
  deriving DecidableEq, Repr

def AllocationFactors.allConsidered (f : AllocationFactors) : Bool :=
  f.financialValue && f.natureOfRemedy && f.complexity && f.numberOfParties && f.counterclaims &&
    f.oralEvidence && f.importanceToNonParties && f.partiesViews && f.circumstances

/-- When the court may allocate claim `c` to track `t` (rr 26.9(8)–(10),
26.11(2), 26.12, 26.13(1)).

Modelling choice: the normal track is a starting point; the rules as printed
allow allocation elsewhere, subject to the bars below, provided the
court has regard to the r 26.13(1) matters. The rules as printed contain no
requirement that the parties consent before a claim above a track's financial
limit is allocated to that track (r 26.7(3) as made contained one); the
parties' views count only as factor r 26.13(1)(h).

[QA r27-14-1] On legislation.gov.uk r 27.14(1) ends "allocated to the small
claims track". The words "unless paragraph (5) applies" and r 27.14(5)–(6)
were omitted by S.I. 2013/262 r 9(c) from 1 April 2013. As made, r 27.14(5)
applied where a claim above the small claims limit had been allocated to
that track "in accordance with rule 26.7(3)". justice.gov.uk prints
"unless paragraph (5) applies". The rule in force has no such exception.

[QA r27-14-note] legislation.gov.uk prints, after r 27.14, the note "(Rule
26.7(3) allows the parties to consent to a claim being allocated to a track
where the financial value of the claim exceeds the limit for that track)".
Since S.I. 2023/572 (1 October 2023) r 26.7(3) has concerned allocation
after mediation, and the note refers to no provision of the current rules.
It is not treated as law. -/
abbrev Claim.mayAllocate (c : Claim) (t : Track) (f : AllocationFactors) : Prop :=
  f.allConsidered = true ∧
  (c.mustBeMulti = true → t = .multi) ∧
  (t = .smallClaims → c.smallBarred = false) ∧
  (t = .intermediate → c.nonMonetary = true → c.interestsOfJusticeIntermediate = true) ∧
  (t = .intermediate → c.normalTrack = .intermediate ∨ c.interestsOfJusticeIntermediate = true)

/-- Allocation to the normal track is always open to the court (having had
regard to the r 26.13(1) matters). -/
theorem mayAllocate_normal (c : Claim) (f : AllocationFactors) (hf : f.allConsidered = true) :
    c.mayAllocate c.normalTrack f := by
  refine ⟨hf, ?_, ?_, ?_, ?_⟩
  · intro h; simp [Claim.normalTrack, h]
  · intro h
    have h1 := (normalTrack_iff c .smallClaims).mp h
    simp only [Claim.isNormal, Claim.smallIsNormal, Bool.and_eq_true, Bool.not_eq_true'] at h1
    exact h1.1.2
  · intro h hn
    have h1 := (normalTrack_iff c .intermediate).mp h
    simp only [Claim.isNormal, Claim.intermediateIsNormal, Bool.and_eq_true] at h1
    have h2 := h1.2
    unfold Claim.intermediateScope at h2
    simp [hn] at h2
    exact h2.2
  · intro h; exact Or.inl h

/-- **r 26.12(2)–(3), r 26.11(2)**: a harassment / unlawful eviction claim or a
r 26.11 claim can never be allocated to the small claims track. -/
theorem no_small_allocation_if_barred (c : Claim) (f : AllocationFactors)
    (h : c.smallBarred = true) : ¬ c.mayAllocate .smallClaims f := by
  intro ⟨_, _, hs, _⟩
  rw [hs rfl] at h; exact Bool.false_ne_true h

/-- **r 26.9(10)**: a claim within r 26.9(10) can be allocated only to the
multi-track. -/
theorem must_multi (c : Claim) (f : AllocationFactors) (t : Track) (h : c.mustBeMulti = true)
    (ha : c.mayAllocate t f) : t = .multi := ha.2.1 h

end Part26
end CPR
