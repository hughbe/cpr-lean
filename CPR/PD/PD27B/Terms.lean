import CPR.Part45.Disbursements

/-!
# Practice Direction 27B, Appendix A: list of terms

The definitions in Appendix A paras 3 and 4, used throughout the practice
direction. Appendix A paras 1 and 2 (the Protocol forms and the Court Pack)
only identify documents and are structural. The paragraph table, the sources
and the source check for the whole practice direction are in
`CPR/PD/PD27B/Main.lean`. This file type-checks on its own.

Points in the text of Appendix A: [QA pd27b-appa-para3-9] (the "Health Care
Professions Council"), [QA pd27b-appa-para3-16] ("this protocol") and
[QA pd27b-footnote] (a footnote marker with no footnote).

Money is in **pence**.
-/

namespace CPR
namespace PD27B
namespace Terms

open Date

/-! ## Appendix A: definitions -/

/-- Appendix A para 3(2)–(3): how far the defendant or compensator accepts
fault. -/
inductive Fault
  | full | part | none
  deriving DecidableEq, Repr

/-- Appendix A para 3(2)–(3): what the defendant or compensator accepts. -/
structure Acceptance where
  /-- (a) the accident happened. -/
  accidentHappened : Bool
  /-- (b) fault, in full or in part. -/
  fault : Fault
  /-- (c) the claimant suffered some loss including injury caused by the
  accident (not the type or amount). -/
  someLossCaused : Bool
  /-- (d) the 3 year time limit has not expired. -/
  inTime : Bool
  deriving DecidableEq, Repr

/-- Appendix A para 3(2): an admission of liability in full. -/
def Acceptance.inFull (a : Acceptance) : Bool :=
  a.accidentHappened && a.fault == .full && a.someLossCaused && a.inTime

/-- Appendix A para 3(3): an admission of liability in part. -/
def Acceptance.inPart (a : Acceptance) : Bool :=
  a.accidentHappened && a.fault == .part && a.someLossCaused && a.inTime

/-- No admission is both in full and in part. -/
theorem not_full_and_part (a : Acceptance) : ¬ (a.inFull = true ∧ a.inPart = true) := by
  obtain ⟨h, f, l, t⟩ := a
  cases f <;> simp [Acceptance.inFull, Acceptance.inPart]

/-- Accepting fault but not that the accident caused any injury is not an
admission of liability (para 7.1(2)(c) treats that case separately). -/
theorem fault_without_causation (a : Acceptance) (h : a.someLossCaused = false) :
    a.inFull = false ∧ a.inPart = false := by
  simp [Acceptance.inFull, Acceptance.inPart, h]

/-- Paras 3.1(2), 5.1(3), 6.1(2): "liability is not in dispute". -/
def liabilityNotInDispute (a : Acceptance) (partAccepted foundUnderSection2 : Bool) : Bool :=
  a.inFull || (a.inPart && partAccepted) || foundUnderSection2

/-- Appendix A para 3(5): the compensator. -/
inductive Compensator
  /-- (a) the defendant's insurer shown on Navigate (Motor Insurance Policy
  Database). -/
  | insurer
  /-- (b) the defendant, if handling the claim. -/
  | defendant
  /-- (c) if the defendant is uninsured, an RTA Insurer, the MIB or their
  agents. -/
  | uninsuredCover
  /-- (d) a legal representative of any of them. -/
  | legalRepresentative
  deriving DecidableEq, Repr

/-- Appendix A para 3(7) (and para 1.14(3)): a fixed cost medical report is
one whose author, save in exceptional circumstances, is independent of the
claimant's treatment. The test is `Part45.Disbursements.feeAllowable`. -/
def fixedCostReport (e : Part45.Disbursements.ExpertIndependence) : Bool :=
  Part45.Disbursements.feeAllowable e

/-- Appendix A para 3(9): the registrations that make a person a medical
expert.

[QA pd27b-appa-para3-9] The paragraph names the "Health Care Professions
Council" and places "or" after (b). -/
inductive Registration
  /-- (a) the General Medical Council. -/
  | gmc
  /-- (b) the General Dental Council. -/
  | gdc
  /-- (c) a Psychologist registered with the Health and Care Professions
  Council. -/
  | hcpcPsychologist
  /-- (c) a Physiotherapist registered with the Health and Care Professions
  Council. -/
  | hcpcPhysiotherapist
  /-- (d) outside England and Wales, recognised as a medical expert by the
  country of practice. -/
  | overseasRecognised
  /-- None of these. -/
  | none
  deriving DecidableEq, Repr

def Registration.medicalExpert : Registration → Bool
  | .none => false
  | _ => true

/-- Appendix A para 3(16): a road traffic accident. -/
structure Accident where
  /-- Bodily injury to any person. -/
  bodilyInjury : Bool
  /-- Caused by, or arising out of, the use of a motor vehicle. -/
  motorVehicleUse : Bool
  /-- On a road or other public place in England and Wales. -/
  roadInEW : Bool
  /-- The injury was caused wholly or in part by the defendant's breach of a
  relevant statutory provision (Health and Safety at Work etc Act 1974,
  s 53). -/
  statutoryBreach : Bool
  deriving DecidableEq, Repr

/-- Appendix A para 3(16).

[QA pd27b-appa-para3-16] The definition ends by applying to "accident" where
used "in this protocol". [QA pd27b-footnote] Its footnote marker links to a
footnote that is not on the page. -/
def Accident.isRTA (a : Accident) : Bool :=
  a.bodilyInjury && a.motorVehicleUse && a.roadInEW && !a.statutoryBreach

/-- Appendix A para 3(21): a whiplash injury lasts (or is likely to last) no
more than two years, disregarding any extra caused by the claimant's failure
to mitigate. The duration is measured from `onset` to `recovery` on the
corresponding-date rule.

Modelling choice: "does not exceed two years" is read as a recovery date no
later than the same date two years on. -/
def withinTwoYears (onset recovery : Date) : Bool :=
  decide (recovery.num ≤ (onset.addMonths 24).num)

example : withinTwoYears (Date.ofYMD 2025 2 10) (Date.ofYMD 2027 2 10) = true := by decide
example : withinTwoYears (Date.ofYMD 2025 2 10) (Date.ofYMD 2027 2 11) = false := by decide

/-- Appendix A para 3(6) and (12)–(15): the heads of damages (pence). -/
structure Damages where
  /-- (6) damages for injury: pain, suffering and loss of amenity. -/
  injury : Nat
  /-- (13) other damages – injury related. -/
  injuryRelated : Nat
  /-- (14) other damages – property, including protocol vehicle costs. -/
  property : Nat
  /-- Para 4(3): non-protocol vehicle costs. -/
  npvc : Nat
  deriving DecidableEq, Repr

/-- Appendix A para 3(12): other protocol damages, which exclude damages for
injury and non-protocol vehicle costs. -/
def Damages.otherProtocol (d : Damages) : Nat := d.injuryRelated + d.property

theorem otherProtocol_ignores (d : Damages) (i n : Nat) :
    ({ d with injury := i, npvc := n } : Damages).otherProtocol = d.otherProtocol := rfl

/-! ## Appendix A para 4: vehicle costs -/

/-- Appendix A para 4(1): the heads of vehicle costs. -/
inductive VehicleHead
  /-- (a) the pre-accident value of the vehicle. -/
  | preAccidentValue
  /-- (b) the cost of repairs. -/
  | repair
  /-- (c) the insurance excess. -/
  | excess
  /-- (d) the cost of hiring a vehicle. -/
  | hire
  /-- (e) recovery and storage charges. -/
  | recoveryStorage
  deriving DecidableEq, Repr

/-- Appendix A para 4(2)–(3): the facts about one item of vehicle costs. -/
structure VehicleCost where
  head : VehicleHead
  /-- (2)(a) paid, when the claim is made, by the claimant personally or by
  an individual on the claimant's behalf. -/
  paidPersonally : Bool
  /-- (2)(b) the pre-accident value is claimed by the claimant personally and
  is not payable by the claimant to the claimant's insurers. -/
  claimedPersonally : Bool
  /-- (2)(c) repair costs are the subject of an estimate the claimant (or an
  individual for them) intends to pay personally. -/
  personalEstimate : Bool
  /-- (3)(b) payable by the claimant to third party organisations or
  businesses out of any damages recovered. -/
  payableToThirdParty : Bool
  deriving DecidableEq, Repr

/-- Appendix A para 4(2): protocol vehicle costs. -/
def VehicleCost.isProtocol (v : VehicleCost) : Bool :=
  match v.head with
  | .preAccidentValue => v.claimedPersonally
  | .repair => v.paidPersonally || v.personalEstimate
  | _ => v.paidPersonally

/-- Appendix A para 4(3): non-protocol vehicle costs. -/
def VehicleCost.isNonProtocol (v : VehicleCost) : Bool :=
  !v.isProtocol && v.payableToThirdParty

/-- No item of vehicle costs is both protocol and non-protocol. -/
theorem not_both (v : VehicleCost) : ¬ (v.isProtocol = true ∧ v.isNonProtocol = true) := by
  intro ⟨h1, h2⟩
  simp [VehicleCost.isNonProtocol, h1] at h2

/-- Credit hire charges the claimant has not paid and owes the hire company
out of the damages are non-protocol vehicle costs, which take a valuation
claim into Section 5 (or Section 4). -/
example : (VehicleCost.mk .hire false false false true).isNonProtocol = true := by decide
/-- An excess the claimant has paid is a protocol vehicle cost. -/
example : (VehicleCost.mk .excess true false false false).isProtocol = true := by decide
/-- An unpaid excess not owed to a third party is neither. -/
example : (VehicleCost.mk .excess false false false false).isProtocol = false ∧
    (VehicleCost.mk .excess false false false false).isNonProtocol = false := by decide

/-! ## Examples -/

/-- A Section 2 finding of liability against the defendant makes liability "not
in dispute" for Sections 3, 5 and 6, whatever the Protocol admissions were. -/
example (a : Acceptance) (p : Bool) : liabilityNotInDispute a p true = true := by
  simp [liabilityNotInDispute]

/-- A part admission the claimant has not accepted leaves liability in
dispute (Section 4). -/
example : liabilityNotInDispute ⟨true, .part, true, true⟩ false false = false := by decide

end Terms
end PD27B
end CPR
