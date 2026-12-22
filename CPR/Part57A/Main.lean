import CPR.Part02.Time

/-!
# CPR Part 57A: the Business and Property Division

Source (modelled): <https://www.legislation.gov.uk/uksi/1998/3132/part/57A>,
stated to be up to date to 14 December 2026. Part 57A was substituted with
effect from 1 October 2026 by the Civil Procedure (Amendment No. 2) Rules
2026 (S.I. 2026/817), rr 1(4) and 14 and Sch 1, under the heading "The
Business and Property Division".

Compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-57a-business-and-property-courts>
(page "Updated: Monday, 1 October 2018"; the address `.../rules/part57a`
returns 404). The rule text on that page matches the 2026
substitution word for word.

[QA part57a-numbering] The body numbers the rules "57.A1", "57.A2" and
"57.A3", while the contents table lists them as "Rule 57A.1", "Rule 57A.2"
and "Rule 57A.3"; justice.gov.uk has the same mismatch. Part 63A, the only
other lettered Part, numbers its rules "63A.1" to "63A.4" in the contents
table and in the body. The mismatch is in S.I. 2026/817 Sch 1 as made.
No other rule cites these rules by number. This file cites them as
r 57A.1–57A.3.

| Rule | Subject | Status |
|---|---|---|
| r 57A.1 | Interpretation: BPD at the Rolls Building, BPD DR, Business and Property Division | formalised |
| r 57A.2 | Compliance with practice directions: start under PD 57AA; parties comply with Part 57A PDs | structural (duties, modelled as predicates; PDs 57AA, 57AB, 57AC and 57AD are modelled in `CPR/PD/PD57AA.lean`, `CPR/PD/PD57AB.lean`, `CPR/PD/PD57AC.lean` and `CPR/PD/PD57AD/`) |
| r 57A.3 | Business and property work in the County Court | formalised (when the alternative exists; PD 57AA para 4.1 is an input, which `PD57AA.toIntendedClaim` in `CPR/PD/PD57AA.lean` computes) |

Counts: 2 formalised, 0 partial, 1 structural, 0 omitted.

**The lists.** The current Part 57A does not itself create or name any
list: the lists of the Division (and which proceedings belong in each) are
in Practice Direction 57AA, which is modelled in `CPR/PD/PD57AA.lean`
(`PD57AA.CourtOrList.toBPDList` maps its lists to `BPDList`). `BPDList` below names
only the lists and courts that the *rules themselves* refer to as being of
the Business and Property Division (r 57.2(2), r 57.13(2), r 57.15(1)(a),
r 57.18(1)(a), r 57.26(1)(a); r 30.2(8), r 30.8(3)), with a catch-all for
the rest.
-/

namespace CPR
namespace Part57A

/-! ## r 57A.1: interpretation -/

/-- A district registry of the High Court, identified by name. Whether it is
a "BPD DR" depends on whether Practice Direction 57AA specifies it
(r 57A.1(b)), which is an input. -/
structure DistrictRegistry where
  name : String
  /-- r 57A.1(b): the registry is specified in Practice Direction 57AA. -/
  specifiedInPD57AA : Bool
  deriving DecidableEq, Repr

/-- Where in the High Court proceedings are being conducted. -/
inductive HighCourtSeat
  /-- r 57A.1(a): the Royal Courts of Justice, Rolls Building, London
  EC4A 1NL, in the Business and Property Division. -/
  | rollsBuildingBPD
  /-- Elsewhere in the Royal Courts of Justice (e.g. the King's Bench or
  Family Division). -/
  | otherLondon
  /-- A district registry. -/
  | districtRegistry (r : DistrictRegistry)
  deriving DecidableEq, Repr

/-- r 57A.1(b): a "BPD DR" is a district registry specified in PD 57AA. -/
def HighCourtSeat.isBPDDR : HighCourtSeat → Bool
  | .districtRegistry r => r.specifiedInPD57AA
  | _ => false

/-- r 57A.1(a): the Business and Property Division at the Rolls Building. -/
def HighCourtSeat.isRollsBuildingBPD : HighCourtSeat → Bool
  | .rollsBuildingBPD => true
  | _ => false

/-- **r 57A.1(c)**: the "Business and Property Division" means (i) the
Business and Property Division at the Rolls Building and (ii) the BPD DRs. -/
def HighCourtSeat.inBPD (s : HighCourtSeat) : Bool := s.isRollsBuildingBPD || s.isBPDDR

theorem rollsBuilding_inBPD : HighCourtSeat.rollsBuildingBPD.inBPD = true := rfl

/-- A district registry is part of the Division exactly when PD 57AA
specifies it. -/
theorem districtRegistry_inBPD_iff (r : DistrictRegistry) :
    (HighCourtSeat.districtRegistry r).inBPD = true ↔ r.specifiedInPD57AA = true := by
  simp [HighCourtSeat.inBPD, HighCourtSeat.isRollsBuildingBPD, HighCourtSeat.isBPDDR]

/-- The Division has exactly two kinds of seat: the Rolls Building and the
BPD DRs; the rest of the Royal Courts of Justice is outside it. -/
theorem inBPD_iff (s : HighCourtSeat) :
    s.inBPD = true ↔ s = .rollsBuildingBPD ∨ ∃ r, s = .districtRegistry r ∧ r.specifiedInPD57AA = true := by
  cases s with
  | rollsBuildingBPD => simp [HighCourtSeat.inBPD, HighCourtSeat.isRollsBuildingBPD]
  | otherLondon => simp [HighCourtSeat.inBPD, HighCourtSeat.isRollsBuildingBPD, HighCourtSeat.isBPDDR]
  | districtRegistry r =>
    simp [HighCourtSeat.inBPD, HighCourtSeat.isRollsBuildingBPD, HighCourtSeat.isBPDDR]

/-- The lists and courts of the Division that the rules themselves name.
The full set of lists is in PD 57AA, which is modelled in
`CPR/PD/PD57AA.lean`; everything else is `other`. -/
inductive BPDList
  /-- A Property, Trusts and Probate List (r 57.2(2), r 57.13(2),
  r 57.15(1)(a), r 57.18(1)(a), r 57.26(1)(a), r 30.2(8)). -/
  | propertyTrustsProbate
  /-- The Competition List at the Rolls Building (r 30.8(3)). -/
  | competition
  /-- The Commercial Court at the Rolls Building (r 30.8(3)). -/
  | commercialCourt
  /-- The Admiralty Court at the Rolls Building (r 30.8(3)). -/
  | admiraltyCourt
  /-- Any other list specified in PD 57AA. -/
  | other (name : String)
  deriving DecidableEq, Repr

/-- A place in the Division: a seat that is in the Division, and a list. -/
structure Place where
  seat : HighCourtSeat
  list : BPDList
  /-- r 57A.1(c): the seat is within the Division. -/
  seat_inBPD : seat.inBPD = true

/-! ## r 57A.2: compliance with practice directions -/

/-- Facts relevant to r 57A.2. -/
structure Proceedings where
  /-- The proceedings are (to be) started in the Division. -/
  inBPD : Bool
  /-- r 57A.2(1): they were started in accordance with PD 57AA. -/
  startedPerPD57AA : Bool
  /-- r 57A.2(2): the parties have complied with the practice directions
  under Part 57A (PDs 57AA, 57AB, 57AC, 57AD among others). These four are
  modelled in `CPR/PD/PD57AA.lean`, `CPR/PD/PD57AB.lean`,
  `CPR/PD/PD57AC.lean` and `CPR/PD/PD57AD/`. -/
  partiesCompliedWithPart57APDs : Bool
  deriving DecidableEq, Repr

/-- **r 57A.2(1)–(2)**: the duties are met. Both apply only to proceedings in
the Division. Structural: the content of the practice directions is out of
scope, and the consequences of breach are left to the general powers
(r 3.10, Part 3). -/
abbrev Proceedings.compliant (p : Proceedings) : Prop :=
  p.inBPD = true → p.startedPerPD57AA = true ∧ p.partiesCompliedWithPart57APDs = true

/-- r 57A.2 imposes nothing on proceedings outside the Division. -/
theorem Proceedings.compliant_outside (p : Proceedings) (h : p.inBPD = false) : p.compliant := by
  intro h'; simp_all

/-! ## r 57A.3: business and property work in the County Court -/

/-- An intended claim, for r 57A.3. -/
structure IntendedClaim where
  /-- The proceedings may be started in the Business and Property Division. -/
  mayStartInBPD : Bool
  /-- Starting them in the County Court would be in accordance with
  paragraph 4.1 of PD 57AA (e.g. at a hearing centre that paragraph lists).
  This is an input here. `PD57AA.toIntendedClaim` in `CPR/PD/PD57AA.lean`
  computes it from the para 4.1 hearing centres. -/
  inAccordanceWithPD57AA_4_1 : Bool
  deriving DecidableEq, Repr

/-- **r 57A.3**: proceedings which may be started in the Division may
instead be started in, and heard by, the County Court, in accordance with
PD 57AA para 4.1.

Modelling choice: r 57A.3 is read as a permission, conferring the County
Court alternative only on proceedings that could be started in the
Division; it does not restrict proceedings that the County Court may
otherwise hear under other rules or enactments. -/
abbrev IntendedClaim.mayStartInCountyCourtUnder57A3 (c : IntendedClaim) : Prop :=
  c.mayStartInBPD = true ∧ c.inAccordanceWithPD57AA_4_1 = true

/-- r 57A.3 offers no County Court route for proceedings that could not have
been started in the Division in the first place. -/
theorem IntendedClaim.no_route_without_BPD (c : IntendedClaim) (h : c.mayStartInBPD = false) :
    ¬ c.mayStartInCountyCourtUnder57A3 := by
  rintro ⟨h', -⟩; simp_all

/-- ... nor where the PD 57AA para 4.1 requirements are not met. -/
theorem IntendedClaim.needs_pd (c : IntendedClaim) (h : c.inAccordanceWithPD57AA_4_1 = false) :
    ¬ c.mayStartInCountyCourtUnder57A3 := by
  rintro ⟨-, h'⟩; simp_all

/-- Examples: the Leeds district registry, if specified in PD 57AA, is a BPD
DR; the Family Division in London is outside the Division. -/
example : (HighCourtSeat.districtRegistry ⟨"Leeds", true⟩).inBPD = true := by decide
example : HighCourtSeat.otherLondon.inBPD = false := by decide

end Part57A
end CPR
