import CPR.Part53.Main
import CPR.Part23.Main
import CPR.Part30.Main

/-!
# Practice Direction 53A: Transferring proceedings to and from the Media and Communications List

Supplements CPR Part 53.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part53/pd_part53>,
page "Updated: Wednesday, 19 February 2020", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para | Subject                                                            | Status |
|------|--------------------------------------------------------------------|--------|
| 1    | Transfer into the list is to the Royal Courts of Justice; directions | formalised |
| 2    | Defendant's application to be made promptly, normally by the first CMC | formalised |
| 3    | Notice to the court or list and consent before transfer into the list | formalised (linked to r 30.5) |
| 4    | Transfer out of the list of the court's own motion: rr 3.3 and 23.8 | formalised (linked to r 23.8(1)(c)) |
| 5    | Matters the judge considers                                        | formalised |
| 6    | Subject to r 30.5                                                  | formalised (linked to r 30.5) |

Counts: 6 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The rules cited (rr 3.3, 23.8, 30.5, Parts 30 and 63) are read from
legislation.gov.uk, up to date to 14 December 2026. Points in the text:

* [QA pd53a-para2] Para 2 speaks of an application by a defendant
  "including a Part 30 defendant". Part 30 deals with transfer and has no
  defendants of its own; the term used in other practice directions for a
  defendant to an additional claim under Part 20 is "Part 20 defendant"
  (`Applicant`).
* [QA pd53a-para4] Para 4 applies "CPR rules 3.3 and 23.8(c)". Since
  1 October 2023 r 23.8 has been divided into paragraphs (S.I. 2023/788,
  r 14), and the ground that "the court does not consider that a hearing
  would be appropriate" is r 23.8(1)(c) (`ownMotionGround`).

Para 5 calls the judge a "Media and Communications List Judge"; paras 1, 3
and 4 say "Media and Communications Judge". Part 53 itself uses both terms
(r 53.2(3) and (4)(a)), so the practice direction follows the rules.
-/

namespace CPR
namespace PD53A

open Date Part02

/-! ## Para 1: the effect of an order transferring into the list -/

/-- Where a transfer order sends the proceedings. -/
inductive Destination
  | royalCourtsOfJustice
  | other
  deriving DecidableEq, Repr

/-- Para 1: an order made by a Media and Communications Judge transferring
proceedings into the list. -/
structure TransferInOrder where
  /-- (1) the court to which the proceedings are transferred. -/
  destination : Destination
  /-- (2) case management directions given with the order. -/
  directionsGiven : Bool
  deriving DecidableEq, Repr

/-- Para 1(1): the order must transfer the proceedings to the Royal Courts of
Justice. Directions under para 1(2) are optional. -/
def TransferInOrder.complies (o : TransferInOrder) : Bool :=
  o.destination == .royalCourtsOfJustice

theorem directions_optional (b : Bool) :
    TransferInOrder.complies ⟨.royalCourtsOfJustice, b⟩ = true := rfl

/-! ## Para 2: timing of a defendant's application -/

/-- Para 2: who applies.

[QA pd53a-para2] The page says "a Part 30 defendant". The model reads it as
a defendant to an additional claim under Part 20. -/
inductive Applicant
  | claimant
  | defendant
  /-- A defendant to an additional claim under Part 20, printed in para 2 as
  "a Part 30 defendant". -/
  | part20Defendant
  deriving DecidableEq, Repr

/-- Para 2 applies to defendants, including Part 20 defendants. -/
def Applicant.para2Applies : Applicant → Bool
  | .claimant => false
  | _ => true

/-- Para 2: the facts about a defendant's application. -/
structure TimingFacts where
  applicant : Applicant
  /-- The application was made promptly. -/
  prompt : Bool
  /-- The application was made no later than the first case management
  conference. -/
  byFirstCMC : Bool
  deriving DecidableEq, Repr

/-- Para 2: the defendant's application meets the expectation. "Normally"
leaves room for exceptions, so this is what is expected, not a bar.

Modelling choice: a claimant's application is outside para 2 and is treated
as meeting it. -/
def TimingFacts.meetsExpectation (t : TimingFacts) : Bool :=
  !t.applicant.para2Applies || (t.prompt && t.byFirstCMC)

theorem claimant_outside_para2 (p f : Bool) :
    TimingFacts.meetsExpectation ⟨.claimant, p, f⟩ = true := rfl

theorem late_defendant_outside_expectation (a : Applicant) (h : a.para2Applies = true) :
    TimingFacts.meetsExpectation ⟨a, true, false⟩ = false := by
  simp [TimingFacts.meetsExpectation, h]

/-! ## Paras 3 and 6: transfer into the list and r 30.5 -/

/-- Para 3: the facts that must be shown before an order transferring a claim
into the list. -/
structure TransferInApplication where
  /-- Notice of the application has been given to the court or list in which
  the claim is proceeding. -/
  noticeGiven : Bool
  /-- Any consent that applies has been given. -/
  consentRequired : Bool
  consentGiven : Bool
  deriving DecidableEq, Repr

/-- Para 3: the judge may be satisfied that notice and any consent have been
given. -/
def TransferInApplication.para3Met (a : TransferInApplication) : Bool :=
  a.noticeGiven && (!a.consentRequired || a.consentGiven)

/-- Paras 3 and 6: a transfer into the list may be made only if r 30.5 is
met (para 6) and the judge is satisfied under para 3. -/
abbrev mayOrderTransferIn (t : Part30.ListTransfer) (a : TransferInApplication) : Prop :=
  t.valid ∧ a.para3Met = true

/-- Without notice to the court or list where the claim is proceeding, no
transfer into the list may be ordered, even if r 30.5 is met. -/
theorem no_transfer_without_notice (t : Part30.ListTransfer) (a : TransferInApplication)
    (h : a.noticeGiven = false) : ¬ mayOrderTransferIn t a := by
  rintro ⟨-, h'⟩; simp [TransferInApplication.para3Met, h] at h'

/-- Para 6: the practice direction is subject to r 30.5. A transfer that
r 30.5 does not allow is not saved by para 3. -/
theorem para6_r30_5_governs (t : Part30.ListTransfer) (a : TransferInApplication)
    (h : ¬ t.valid) : ¬ mayOrderTransferIn t a := fun h' => h h'.1

/-! ## Para 4: transfer out of the list of the court's own motion -/

/-- Para 4: the r 23.8 ground relied on when the court decides of its own
motion whether to transfer a claim out of the list.

[QA pd53a-para4] The page cites "rule 23.8(c)"; the ground is now
r 23.8(1)(c). -/
def ownMotionGround : Part23.PaperGround := .hearingInappropriate

/-- Para 4: the court may decide the question without a hearing on that
ground. -/
theorem own_motion_without_hearing (agreeTerms agreeNoHearing : Bool) :
    Part23.mayDealWithoutHearing agreeTerms agreeNoHearing true = true := by
  cases agreeTerms <;> cases agreeNoHearing <;> rfl

/-! ## Para 5: what the judge considers -/

/-- Para 5: the judge's findings about the claim or part of it. -/
structure Para5Findings where
  /-- (1) it falls outside the scope of the list (whether or not it also
  falls within Part 63). -/
  outsideScope : Bool
  /-- (2) it is within the scope of the list but would more conveniently be
  dealt with in another court or list. -/
  moreConvenientElsewhere : Bool
  deriving DecidableEq, Repr

/-- Para 5: a finding under (1) or (2) supports an order transferring the
claim, or the part, out of the list (or refusing to transfer it in).

Modelling choice: "outside the scope of that list" is read as outside r 53.1,
that is, neither a claim within r 53.1(3) nor one within r 53.1(4). -/
def Para5Findings.supportsTransferOut (f : Para5Findings) : Bool :=
  f.outsideScope || f.moreConvenientElsewhere

/-- A High Court defamation claim is always within the scope of the list
(r 53.1(3)), so the finding under para 5(1) cannot be made for it; only the
convenience question in para 5(2) remains. -/
theorem defamation_within_scope (c : Part53.Claim) (hc : c.court = .highCourt)
    (hd : c.defamation = true) : c.para3 ∨ c.para4 :=
  Or.inl (Part53.Claim.highCourt_defamation_must_issue c hc hd)

theorem convenience_alone_suffices :
    Para5Findings.supportsTransferOut ⟨false, true⟩ = true := rfl

end PD53A
end CPR
