import CPR.Part07.ClaimForm

/-!
# CPR Part 16: Statements of Case

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/16>
(the definitive text, up to date to 10 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part16>
(page "Updated: Sunday, 1 October 2023").

| Rule | Subject | Status |
|---|---|---|
| r 16.1 | Part does not apply to Part 8 claims | formalised |
| r 16.2 | Contents of the claim form (incl. Crown claims, "to be assessed", particulars to follow, representative capacity) | formalised (r 16.2(1)(e) PD matters as one input; r 16.2(5) structural) |
| r 16.3 | Statement of value: value bands, PSLA thresholds, housing disrepair, High Court issue, matters disregarded | formalised |
| r 16.4 | Contents of the particulars of claim, incl. interest details | formalised (r 16.4(1)(e) PD matters as one input) |
| r 16.5 | Contents of defence; effect of failing to deal with an allegation | formalised |
| r 16.6 | Defence of set-off | structural |
| r 16.7 | Reply: matters in the defence the defendant must prove | formalised |
| r 16.8 | Court's power to dispense with statements of case | formalised (r 7.2 issue as an input; r 7.5 via `Part07.stepInTime`) |

Counts: 7 formalised, 0 partial, 1 structural (r 16.6), 0 omitted
(r 16.2 and r 16.4 have a "matters in a practice direction" limb taken as a
single `Bool`). Money is in pence.

## Source check

The definitive text is
<https://www.legislation.gov.uk/uksi/1998/3132/part/16>, which states that
Part 16 is up to date with all changes in force on or before
**10 December 2026** (the latest amendment shown is S.I. 2023/572 /
S.I. 2023/788, 1 October 2023). The only outstanding changes listed are the
insertion of rr 77.1A(c) and 77.2A by S.I. 2026/97, which do not touch
Part 16. **No differences of substance** from the justice.gov.uk text.

Points in the official text and on the two sites:

* [QA b3-part16] Verbal differences on justice.gov.uk: r 16.3(3) reads
  "Subject to paragraph (3A) and (3AA)" where legislation.gov.uk reads
  "paragraphs" (the model applies both, `PIClaim.pslaThreshold`); r 16.3(3A)
  reads "the claimant expects" where legislation.gov.uk reads "they expect";
  r 16.2(1A1) is printed after r 16.2(1A), where legislation.gov.uk prints
  it before; the r 16.5 heading and contents entry read "Content of defence"
  where legislation.gov.uk reads "Contents of defence".
* [QA r16-3-4-a] r 16.3(4)(a) on both sites reads "whether the estimated
  costs of those repairs or other work is—": the subject is plural and the
  verb singular. Wording only (`repairStatements`).
* [QA r16-3-6-d] r 16.3(6)(d) on both sites reads "(under section 6 of the
  Social Security (Recovery of Benefits Act 1997)": the bracket after
  "Benefits" is missing. See `Estimate.recoveryOfBenefits`. Separately,
  r 16.3(3A) reads "pain suffering and loss of amenity", with no comma after
  "pain", where r 16.3(3) and (3AA) have "pain, suffering and loss of
  amenity". Wording only.
* [QA r16-2-annotation-f1] legislation.gov.uk annotation F1 to r 16.2 reads
  "Rule 16.2(1)(c)-(e) substituted for rule 16(1)(c)-(d)", omitting ".2"
  from the second reference. No effect on the rule.
-/

namespace CPR
namespace Part16

open Date Part02 Part07

/-- r 16.1: Part 16 applies unless the claimant uses the Part 8 procedure. -/
abbrev applies (part8Procedure : Bool) : Prop := part8Procedure = false

/-! ## r 16.3: statement of value -/

/-- `n` pounds, in pence. -/
def pounds (n : Nat) : Nat := n * 100

/-- r 16.3(2)(b): the bands for the amount the claimant expects to recover. -/
inductive ValueBand
  | upTo10k          -- (i) not more than £10,000
  | upTo25k          -- (ii) more than £10,000 but not more than £25,000
  | upTo100k         -- (iii) more than £25,000 but not more than £100,000
  | over100k         -- (iv) more than £100,000
  deriving DecidableEq, Repr

/-- r 16.3(2)(b): the band for an expected recovery of `v` pence. -/
def ValueBand.of (v : Nat) : ValueBand :=
  if v ≤ pounds 10000 then .upTo10k
  else if v ≤ pounds 25000 then .upTo25k
  else if v ≤ pounds 100000 then .upTo100k
  else .over100k

/-- r 16.3(2): what the claim form states about value. -/
inductive ValueStatement
  /-- (a) the amount of money claimed (pence). -/
  | amount (pence : Nat)
  /-- (b) the band the claimant expects to recover within. -/
  | band (b : ValueBand)
  /-- (c) the claimant cannot say how much is likely to be recovered. -/
  | cannotSay
  deriving DecidableEq, Repr

/-- r 16.3(6): the components of a claimant's estimate. Only `damages` is used;
the rest must be disregarded. -/
structure Estimate where
  /-- The sum the claimant expects to recover on the claim itself (pence). -/
  damages : Nat
  /-- (6)(a)(i) interest. -/
  interest : Nat
  /-- (6)(a)(ii) costs. -/
  costs : Nat
  /-- (6)(b) a possible reduction for contributory negligence. -/
  contributoryNegligence : Nat
  /-- (6)(c) a possible counterclaim or set-off. -/
  counterclaimOrSetOff : Nat
  /-- (6)(d) sums the defendant may pay to the Secretary of State under s 6 of
  the Social Security (Recovery of Benefits) Act 1997.

  [QA r16-3-6-d] The rule prints "Social Security (Recovery of Benefits Act
  1997)", with the closing bracket after "1997" instead of after "Benefits".
  Wording only. -/
  recoveryOfBenefits : Nat
  deriving DecidableEq, Repr

/-- r 16.3(6): the value used for the statement of value. -/
def Estimate.forStatement (e : Estimate) : Nat := e.damages

/-- r 16.3(6): the disregarded matters can never move a claim between bands. -/
theorem band_ignores_disregards (e e' : Estimate) (h : e.damages = e'.damages) :
    ValueBand.of e.forStatement = ValueBand.of e'.forStatement := by
  simp [Estimate.forStatement, h]

/-- Facts about a personal injury claim relevant to r 16.3(3)–(3AA). -/
structure PIClaim where
  roadTrafficAccident : Bool
  accidentDate : Date
  rule26_8Applies : Bool
  rule26_10Applies : Bool
  rule26_11Applies : Bool
  deriving DecidableEq, Repr

/-- r 16.3(3)–(3AA): the threshold (pence) for the statement about general
damages for pain, suffering and loss of amenity (PSLA).

* (3AA): RTA claims to which r 26.10 applies: £1,000.
* (3A): RTA on or after 31 May 2021 to which none of rr 26.8, 26.10, 26.11
  applies: £5,000.
* (3): otherwise: £1,500. -/
def PIClaim.pslaThreshold (c : PIClaim) : Nat :=
  if c.roadTrafficAccident && c.rule26_10Applies then pounds 1000
  else if c.roadTrafficAccident && decide ((ofYMD 2021 5 31).num ≤ c.accidentDate.num)
      && !c.rule26_8Applies && !c.rule26_10Applies && !c.rule26_11Applies then pounds 5000
  else pounds 1500

/-- r 16.3(3)–(3AA): the claim form must say whether expected PSLA damages are
"not more than" the threshold (`true`) or more (`false`). -/
def PIClaim.pslaStatement (c : PIClaim) (expectedPSLA : Nat) : Bool :=
  expectedPSLA ≤ c.pslaThreshold

/-- An RTA whiplash-type claim from June 2021 outside rr 26.8/26.10/26.11 uses
the £5,000 threshold; one from 2020 uses £1,500. -/
example : (PIClaim.mk true (ofYMD 2021 6 1) false false false).pslaThreshold = 500000 := by
  decide
example : (PIClaim.mk true (ofYMD 2020 6 1) false false false).pslaThreshold = 150000 := by
  decide
/-- An accident on 31 May 2021 itself is within r 16.3(3A) ("on or after"). -/
example : (PIClaim.mk true (ofYMD 2021 5 31) false false false).pslaThreshold = 500000 := by
  decide

/-- r 16.3(3AA) takes priority whatever the accident date. -/
theorem rule26_10_threshold (c : PIClaim) (h1 : c.roadTrafficAccident = true)
    (h2 : c.rule26_10Applies = true) : c.pslaThreshold = pounds 1000 := by
  simp [PIClaim.pslaThreshold, h1, h2]

/-- r 16.3(4): a residential tenant's (or Welsh contract-holder's) repair
claim must state whether the estimated cost of the work, and the value of any
other damages claim, are each not more than £1,000.

[QA r16-3-4-a] r 16.3(4)(a) on both sites reads "whether the estimated costs
of those repairs or other work is—", a plural subject with a singular verb.
Wording only. -/
def repairStatements (repairCost otherDamages : Nat) : Bool × Bool :=
  (repairCost ≤ pounds 1000, otherDamages ≤ pounds 1000)

/-- r 16.3(5): what a claim form to be issued in the High Court states. -/
structure HighCourtStatement where
  /-- (a) the claimant expects to recover more than £100,000. -/
  expectsOver100k : Bool
  /-- (b) an enactment permits or requires the claim to be brought in the High
  Court, and the enactment is specified. -/
  enactmentSpecified : Bool
  /-- (c) for a personal injury claim, the claimant expects to recover £50,000 or more. -/
  piExpects50kOrMore : Bool
  /-- (d) the claim is to proceed in a named specialist High Court list. -/
  specialistList : Bool
  deriving DecidableEq, Repr

/-- r 16.3(5): one of the four statements must be made. Statements (a) and (c)
must be true of the claimant's expectation `expected` (pence); (c) is only
available in a personal injury claim.

Modelling choice: r 16.3(5) requires only that the claim form "state" one of
the four matters. The model also requires statements (a) and (c) to agree
with what the claimant expects to recover. On the other reading the claim
form may be issued in the High Court whenever one of the four statements
appears on it, whether or not the statement is accurate. -/
abbrev HighCourtStatement.permitsIssue (s : HighCourtStatement) (isPI : Bool)
    (expected : Nat) : Prop :=
  (s.expectsOver100k = true ∧ pounds 100000 < expected)
  ∨ s.enactmentSpecified = true
  ∨ (isPI = true ∧ s.piExpects50kOrMore = true ∧ pounds 50000 ≤ expected)
  ∨ s.specialistList = true

/-- r 16.3(5): an £80,000 non-personal-injury claim with no enactment and no
specialist list cannot be issued in the High Court ... -/
example : ∀ s : HighCourtStatement, s.enactmentSpecified = false → s.specialistList = false →
    ¬ s.permitsIssue false (pounds 80000) := by
  intro s h1 h2
  simp [HighCourtStatement.permitsIssue, h1, h2, pounds]

/-- ... but an £80,000 personal injury claim can. -/
example : HighCourtStatement.permitsIssue ⟨false, false, true, false⟩ true (pounds 80000) := by
  decide

/-! ## r 16.2: contents of the claim form -/

/-- The contents of a claim form, and the facts that decide what it must
contain. -/
structure ClaimForm where
  -- Facts
  moneyClaim : Bool
  /-- The only claim is for a specified sum. -/
  onlySpecifiedSum : Bool
  /-- Civil proceedings against the Crown (r 66.1(2)). -/
  againstCrown : Bool
  /-- Part 45 (fixed costs) applies to the claim. -/
  part45Applies : Bool
  particularsWithClaimForm : Bool
  claimantRepresentative : Bool
  defendantRepresentative : Bool
  -- Contents
  /-- r 16.2(1)(a). -/
  conciseStatementOfNature : Bool
  /-- r 16.2(1)(b). -/
  remedySpecified : Bool
  /-- r 16.2(1)(c), r 16.3. -/
  statementOfValue : Option ValueStatement
  /-- r 16.2(1)(d). -/
  interestAccruedStated : Bool
  /-- r 16.2(1)(e): the matters required by a practice direction. -/
  pdMatters : Bool
  /-- r 16.2(1A)(a). -/
  crownDepartmentsNamed : Bool
  /-- r 16.2(1A)(b). -/
  crownCircumstancesGiven : Bool
  /-- r 16.2(1A1): an amount entered for the legal representative's charges. -/
  legalChargesAmountEntered : Bool
  /-- r 16.2(1A1): the words "to be assessed" inserted. -/
  toBeAssessedInserted : Bool
  /-- r 16.2(2). -/
  statesParticularsToFollow : Bool
  /-- r 16.2(3). -/
  claimantCapacityStated : Bool
  /-- r 16.2(4). -/
  defendantCapacityStated : Bool
  deriving DecidableEq, Repr

/-- r 16.2: the claim form contains everything it must. -/
abbrev ClaimForm.complete (c : ClaimForm) : Prop :=
  c.conciseStatementOfNature = true ∧ c.remedySpecified = true ∧ c.pdMatters = true
  ∧ (c.moneyClaim = true → c.statementOfValue.isSome = true)
  ∧ (c.onlySpecifiedSum = true → c.interestAccruedStated = true)
  ∧ (c.againstCrown = true → c.crownDepartmentsNamed = true ∧ c.crownCircumstancesGiven = true)
  ∧ (c.part45Applies = false →
      c.legalChargesAmountEntered = false ∧ c.toBeAssessedInserted = true)
  ∧ (c.particularsWithClaimForm = false → c.statesParticularsToFollow = true)
  ∧ (c.claimantRepresentative = true → c.claimantCapacityStated = true)
  ∧ (c.defendantRepresentative = true → c.defendantCapacityStated = true)

/-- r 16.2(5): the remedies the court may grant are those to which the
claimant is entitled, whether or not specified in the claim form. -/
abbrev mayGrantRemedy (entitled _specifiedInClaimForm : Bool) : Prop := entitled = true

theorem remedy_need_not_be_specified : mayGrantRemedy true false := rfl

/-! ## r 16.4: particulars of claim -/

/-- r 16.4(2)(a): the basis on which interest is claimed. -/
inductive InterestBasis
  | contract
  | enactment (name : String)
  | other (basis : String)
  deriving DecidableEq, Repr

/-- r 16.4(2)(b): details for interest on a specified sum. Rates are in basis
points; sums in pence. -/
structure SpecifiedInterest where
  ratePercentBp : Nat
  fromDate : Date
  calculatedTo : Date
  totalToCalculation : Nat
  dailyRate : Nat
  deriving DecidableEq, Repr

structure ParticularsOfClaim where
  /-- r 16.4(1)(a). -/
  conciseFacts : Bool
  /-- r 16.4(1)(b), (2): interest claimed, with its basis and (for a specified
  sum) the r 16.4(2)(b) details. -/
  interest : Option (InterestBasis × Option SpecifiedInterest)
  seeksAggravatedOrExemplary : Bool
  /-- r 16.4(1)(c): statement and grounds for aggravated/exemplary damages. -/
  aggravatedOrExemplaryGrounds : Bool
  seeksProvisionalDamages : Bool
  /-- r 16.4(1)(d). -/
  provisionalDamagesGrounds : Bool
  /-- r 16.4(1)(e). -/
  pdMatters : Bool
  deriving DecidableEq, Repr

/-- r 16.4: the particulars are complete, for a claim issued on `issued`,
where `specifiedSum` says whether the claim is for a specified amount. -/
abbrev ParticularsOfClaim.complete (p : ParticularsOfClaim) (specifiedSum : Bool)
    (issued : Date) : Prop :=
  p.conciseFacts = true ∧ p.pdMatters = true
  ∧ (p.seeksAggravatedOrExemplary = true → p.aggravatedOrExemplaryGrounds = true)
  ∧ (p.seeksProvisionalDamages = true → p.provisionalDamagesGrounds = true)
  ∧ (match p.interest with
     | none => True
     | some (_, details) =>
        specifiedSum = true →
          ∃ d, details = some d ∧ d.calculatedTo.num ≤ issued.num)   -- (2)(b)(iii)

/-- r 16.4(2)(b)(iii): in a specified-sum claim, interest may not be calculated
to a date after issue. -/
theorem interest_calculated_to_issue_at_latest (p : ParticularsOfClaim) (issued : Date)
    (b : InterestBasis) (d : SpecifiedInterest)
    (hi : p.interest = some (b, some d)) (hc : p.complete true issued) :
    d.calculatedTo.num ≤ issued.num := by
  obtain ⟨-, -, -, -, h⟩ := hc
  rw [hi] at h
  obtain ⟨d', hd', hle⟩ := h rfl
  cases hd'; exact hle

/-! ## r 16.5: content of the defence -/

/-- How the defence responds to one allegation in the particulars of claim. -/
inductive Response
  /-- r 16.5(1)(a), (2): denied, with or without reasons, and (if the defendant
  intends to put forward a different version) with or without that version. -/
  | denied (reasonsStated differentVersionIntended ownVersionStated : Bool)
  /-- r 16.5(1)(b): unable to admit or deny; claimant required to prove it. -/
  | requiresProof
  /-- r 16.5(1)(c): admitted. -/
  | admitted
  /-- The defence fails to deal with the allegation. -/
  | notDealtWith
  deriving DecidableEq, Repr

/-- One allegation in the particulars and the defence's treatment of it. -/
structure Pleaded where
  response : Response
  /-- r 16.5(3)(b): the defence sets out the nature of the defendant's case on
  the issue to which the allegation is relevant. -/
  caseOnIssueSetOut : Bool
  /-- r 16.5(4): the allegation relates to the amount of money claimed. -/
  relatesToAmountClaimed : Bool
  deriving DecidableEq, Repr

/-- The status of an allegation after the defence. -/
inductive Status
  /-- Expressly admitted (r 16.5(1)(c)). -/
  | admitted
  /-- Taken to be admitted (r 16.5(5)). -/
  | takenAsAdmitted
  /-- Denied (r 16.5(1)(a)): in issue. -/
  | denied
  /-- The claimant is required to prove it (r 16.5(1)(b), (3), (4)). -/
  | claimantToProve
  deriving DecidableEq, Repr

/-- r 16.5(1), (3)–(5): the status of an allegation, where `moneyClaim` says
whether the claim includes a money claim.

* an express admission admits (r 16.5(1)(c));
* r 16.5(4): an allegation about the amount in a money claim must be proved
  unless expressly admitted (so a denial of it leaves it to be proved);
* r 16.5(3): if the defence fails to deal with the allegation but sets out
  the defendant's case on the issue, the claimant must prove it;
* r 16.5(5): otherwise an allegation the defence fails to deal with is taken
  as admitted.

Modelling choice: a denial that breaches r 16.5(2) (no reasons, or no
alternative version) is still a denial: r 16.5 attaches no deemed admission
to it, and it is not a "failure to deal" with the allegation. -/
def Pleaded.status (moneyClaim : Bool) (a : Pleaded) : Status :=
  match a.response with
  | .admitted => .admitted
  | .denied .. => if moneyClaim && a.relatesToAmountClaimed then .claimantToProve else .denied
  | .requiresProof => .claimantToProve
  | .notDealtWith =>
      if a.caseOnIssueSetOut then .claimantToProve                            -- (3)
      else if moneyClaim && a.relatesToAmountClaimed then .claimantToProve     -- (4)
      else .takenAsAdmitted                                                  -- (5)

/-- **r 16.5(5)**, exactly: an allegation is taken as admitted if and only if
the defendant fails to deal with it, does not set out the nature of its case
on the issue to which it is relevant (r 16.5(3)), and it is not an allegation
about the amount of money claimed in a claim including a money claim
(r 16.5(4)). -/
theorem takenAsAdmitted_iff (m : Bool) (a : Pleaded) :
    a.status m = .takenAsAdmitted ↔
      a.response = .notDealtWith ∧ a.caseOnIssueSetOut = false ∧
        (m = false ∨ a.relatesToAmountClaimed = false) := by
  rcases a with ⟨r, c, amt⟩
  cases r <;> cases c <;> cases m <;> cases amt <;> simp [Pleaded.status]

/-- r 16.5(3) and (5): an allegation the defendant neither admits,
denies nor requires to be proved, and on whose issue the defence sets out no
case, is taken as admitted, provided r 16.5(4) does not apply to it. -/
theorem unanswered_allegation_admitted (m : Bool) (a : Pleaded)
    (hnadm : a.response ≠ .admitted) (hnreq : a.response ≠ .requiresProof)
    (hnden : ∀ r v o, a.response ≠ .denied r v o)
    (hcase : a.caseOnIssueSetOut = false)
    (hamt : m = false ∨ a.relatesToAmountClaimed = false) :
    a.status m = .takenAsAdmitted := by
  have : a.response = .notDealtWith := by
    rcases h : a.response with ⟨r, v, o⟩ | _ | _ | _
    · exact absurd h (hnden r v o)
    · exact absurd h hnreq
    · exact absurd h hnadm
    · rfl
  exact (takenAsAdmitted_iff m a).2 ⟨this, hcase, hamt⟩

/-- r 16.5(3): where the defence sets out the defendant's case on the issue,
an allegation not dealt with is never taken as admitted: the claimant must
prove it. -/
theorem case_set_out_requires_proof (m : Bool) (a : Pleaded)
    (hr : a.response = .notDealtWith) (hc : a.caseOnIssueSetOut = true) :
    a.status m = .claimantToProve := by
  simp [Pleaded.status, hr, hc]

/-- r 16.5(4): in a claim including a money claim, an allegation about the
amount claimed is never admitted, expressly or by default, unless the defence
expressly admits it. -/
theorem amount_admitted_only_expressly (a : Pleaded) (ha : a.relatesToAmountClaimed = true) :
    (a.status true = .admitted ∨ a.status true = .takenAsAdmitted) ↔
      a.response = .admitted := by
  rcases a with ⟨r, c, amt⟩
  cases ha
  cases r <;> cases c <;> simp [Pleaded.status]

/-- r 16.5(1)(b): saying "not admitted, claimant put to proof" never results in
an admission. -/
theorem requiresProof_not_admission (m : Bool) (a : Pleaded)
    (h : a.response = .requiresProof) : a.status m = .claimantToProve := by
  simp [Pleaded.status, h]

/-- A defence (r 16.5). -/
structure Defence where
  allegations : List Pleaded
  /-- r 16.5(6): does the defendant dispute the statement of value? -/
  disputesValue : Bool
  /-- r 16.5(6)(a). -/
  reasonsForDisputingValue : Bool
  /-- r 16.5(6)(b): is the defendant able to give its own value? -/
  ableToValue : Bool
  ownValueGiven : Bool
  /-- r 16.5(7). -/
  defendsInRepresentativeCapacity : Bool
  capacityStated : Bool
  /-- r 16.5(8). -/
  aosFiled : Bool
  addressForServiceGiven : Bool
  deriving DecidableEq, Repr

/-- r 16.5(2): a denial gives reasons and, where a different version is
intended, states it. -/
def Response.compliant : Response → Bool
  | .denied r v o => r && (!v || o)
  | .notDealtWith => false
  | _ => true

/-- r 16.5(1)–(2), (6)–(8): the defence complies with r 16.5. -/
abbrev Defence.complies (d : Defence) : Prop :=
  (∀ a ∈ d.allegations, a.response.compliant = true)
  ∧ (d.disputesValue = true →
      d.reasonsForDisputingValue = true ∧ (d.ableToValue = true → d.ownValueGiven = true))
  ∧ (d.defendsInRepresentativeCapacity = true → d.capacityStated = true)
  ∧ (d.aosFiled = false → d.addressForServiceGiven = true)

/-- The allegations taken as admitted under r 16.5(5). -/
def Defence.deemedAdmissions (m : Bool) (d : Defence) : List Pleaded :=
  d.allegations.filter (fun a => a.status m == .takenAsAdmitted)

/-- A defence that complies with r 16.5(1) deals with every allegation, so
nothing is taken as admitted by default. -/
theorem compliant_no_deemed_admissions (m : Bool) (d : Defence) (h : d.complies) :
    d.deemedAdmissions m = [] := by
  unfold Defence.deemedAdmissions
  rw [List.filter_eq_nil_iff]
  intro a ha
  have hc := h.1 a ha
  have : a.response ≠ .notDealtWith := by
    intro he; rw [he] at hc; simp [Response.compliant] at hc
  have h2 : a.status m ≠ .takenAsAdmitted := fun h' => this ((takenAsAdmitted_iff m a).1 h').1
  simpa using h2

/-! ## r 16.6: set-off -/

/-- r 16.6: a defendant who contends it is entitled to money from the claimant
and relies on this as a defence to all or part of the claim may include the
contention in the defence and set it off, whether or not it is also an
additional claim. -/
abbrev maySetOff (entitledToMoneyFromClaimant reliesOnItAsDefence : Bool) : Prop :=
  entitledToMoneyFromClaimant = true ∧ reliesOnItAsDefence = true

/-! ## r 16.7: reply -/

/-- How the claimant's reply (if any) treats a matter raised in the defence. -/
inductive ReplyResponse
  | noReply
  | notDealtWith
  | admitted
  | denied
  deriving DecidableEq, Repr

/-- r 16.7: must the defendant prove a matter raised in the defence?

Modelling choice: r 16.7 does not say what happens where the reply expressly
admits or denies a matter; an express admission is read as relieving the
defendant of proof, and a denial as leaving it to be proved. -/
def defendantMustProve : ReplyResponse → Bool
  | .noReply => true          -- r 16.7(1)
  | .notDealtWith => true     -- r 16.7(2)
  | .denied => true
  | .admitted => false

/-- r 16.7: unlike a defence (r 16.5(5)), a reply that fails to deal with a
matter never admits it by default; only an express admission does. -/
theorem reply_silence_no_admission (r : ReplyResponse) :
    defendantMustProve r = false ↔ r = .admitted := by
  cases r <;> simp [defendantMustProve]

/-- r 16.7(1): if no reply is filed, the defendant must prove every matter in
the defence. -/
theorem no_reply_must_prove : defendantMustProve .noReply = true := rfl

/-! ## r 16.8: dispensing with statements of case -/

/-- r 16.8: the court may order that the claim continue without any other
statement of case if the claim form was issued in accordance with r 7.2 and
served in accordance with r 7.5 (the r 7.5(1) step completed in time). -/
abbrev mayDispenseWithStatements (issuedPerR7_2 : Bool) (issued step : Date) : Prop :=
  issuedPerR7_2 = true ∧ stepInTime issued step

/-- r 16.8 with r 7.5(1): a claim form issued on 31 October 2025 and posted
on 28 February 2026 qualifies; one posted on 1 March 2026 does not. -/
example : mayDispenseWithStatements true (ofYMD 2025 10 31) (ofYMD 2026 2 28) := by decide
example : ¬ mayDispenseWithStatements true (ofYMD 2025 10 31) (ofYMD 2026 3 1) := by decide

/-! ## Further examples -/

example : ValueBand.of (pounds 10000) = .upTo10k := by decide
example : ValueBand.of (pounds 10000 + 1) = .upTo25k := by decide
example : ValueBand.of (pounds 100000) = .upTo100k := by decide
example : ValueBand.of (pounds 100000 + 1) = .over100k := by decide

/-- A debt claim (money claim): the defendant ignores the paragraph alleging
the invoice total. It is not taken as admitted (r 16.5(4)). An ignored
allegation that the contract was signed on a given date, with no case set out
on that issue, is taken as admitted (r 16.5(5)). -/
example : Pleaded.status true ⟨.notDealtWith, false, true⟩ = .claimantToProve := rfl
example : Pleaded.status true ⟨.notDealtWith, false, false⟩ = .takenAsAdmitted := rfl

end Part16
end CPR
