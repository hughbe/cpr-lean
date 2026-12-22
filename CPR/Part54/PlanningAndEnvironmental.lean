import CPR.Part02.Time

/-!
# CPR Part 54, Sections II and III: the Planning Court and environmental review

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/54>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part54>
(page "Updated: Saturday, 6 April 2024"). The rule-status table for the
whole Part is in `CPR/Part54/Main.lean`. This file type-checks on its own (it
does not import the other Part 54 files) and uses the sub-namespaces
`CPR.Part54.Planning` and `CPR.Part54.Environmental`.

* Section II (rr 54.21–54.24): which claims are Planning Court claims; the
  rest is structural (the list, its judges, PD 54D).
* Section III (rr 54.25–54.35): claims by the Office for Environmental
  Protection under s 38 Environment Act 2021. The differences from judicial
  review are: no permission stage, a 6-month limit with **no
  promptness requirement** but extendable on the claimant's application,
  35 days to acknowledge service, and detailed grounds with the
  acknowledgment.

## Points in the official text

* Section III heading [QA part54-section-iii-heading]: both sites head the
  Section "SECTION III" and list it as "III" in the contents table.
  S.I. 2022/783, r 21 as made tells the reader to "omit the entries for
  Section IV" in the contents table, to insert the new entries "after the
  entries for Section VI", and by r 21(2) "After Section VI insert—
  “SECTION VII – ENVIRONMENTAL REVIEW UNDER THE ENVIRONMENT ACT 2021".
  Part 54 then had Sections I and II only. The contents entry that r 21(1)(b)
  inserts is numbered "III". legislation.gov.uk records the insertion "by
  virtue of" r 21(2). The namespace `Environmental` follows the websites and
  calls it Section III.
* r 54.33(1) [QA r54-33-1] [QA r54-33-1-rule-54-31]: see
  `mayTakePartAfterFailure`.
* r 54.35(b) [QA r54-35-b]: see `appliedSectionIRules`.
-/

namespace CPR
namespace Part54

open Date Calendar Part02

/-! ## Section II: the Planning Court -/

namespace Planning

/-- r 54.21(2)(a)(i)–(ix): the matters that make a claim a Planning Court
claim. -/
inductive Matter
  /-- (i) planning permission, other development consents, enforcement of
  planning control and of other statutory schemes. -/
  | planningAndConsents
  /-- (ii) applications under the Transport and Works Act 1992. -/
  | transportAndWorks
  /-- (iii) wayleaves. -/
  | wayleaves
  /-- (iv) highways and other rights of way. -/
  | highways
  /-- (v) compulsory purchase orders. -/
  | compulsoryPurchase
  /-- (vi) village greens. -/
  | villageGreens
  /-- (vii) EU environmental legislation and domestic transpositions. -/
  | environmental
  /-- (viii) planning policy documents, statutory or otherwise. -/
  | planningPolicy
  /-- (ix) any other matter the judge appointed under r 54.22(2) (the
  Planning Liaison Judge) considers appropriate.

  [QA r54-21-2-a-ix] legislation.gov.uk prints "(ix)any other matter the
  judge appointed under rule 54.22(2) [considers appropriate] considers
  appropriate; and": S.I. 2014/2044, r 9 inserted "considers appropriate",
  which the printed S.I. 2014/610 had left out but legislation.gov.uk's "as
  made" HTML of S.I. 2014/610 already contains. The law has the words once,
  as justice.gov.uk prints them, and the model reads them once. -/
  | liaisonJudgeConsidersAppropriate
  deriving DecidableEq, Repr

/-- The type of proceedings in r 54.21(2). -/
inductive Proceedings
  | judicialReview
  | statutoryChallenge
  deriving DecidableEq, Repr

/-- The facts for r 54.21. -/
structure Claim where
  proceedings : Proceedings
  /-- The listed matters the claim involves (possibly none). -/
  matters : List Matter
  /-- r 54.21(2)(b): issued or transferred to the Planning Court. -/
  inPlanningCourt : Bool
  deriving DecidableEq, Repr

/-- r 54.21(2): a "Planning Court claim": a judicial review or statutory
challenge involving a listed matter and issued in or transferred to the
Planning Court. -/
abbrev Claim.isPlanningCourtClaim (c : Claim) : Prop :=
  c.matters ≠ [] ∧ c.inPlanningCourt = true

/-- A claim involving no listed matter is not a Planning Court claim, even if
issued there. -/
theorem no_matter_not_planning (c : Claim) (h : c.matters = []) : ¬ c.isPlanningCourtClaim :=
  fun ⟨h', _⟩ => h' h

/-- r 54.22: the Planning Court claims form a specialist list, with a
Planning Liaison Judge nominated by the President of the KBD, who also
nominates specialist planning judges for "significant" claims (PD 54D).
The judicial roles are structural. -/
inductive JudicialRole
  | planningLiaisonJudge
  | specialistPlanningJudge
  | otherNominatedJudge
  deriving DecidableEq, Repr

/-- r 54.23: the general rules and PDs apply unless Section II or a PD
provides otherwise. -/
abbrev rulesApply (sectionOrPDProvidesOtherwise : Bool) : Prop :=
  sectionOrPDProvidesOtherwise = false

/-- r 54.24: further provision (timescales) is in PD 54D, which is modelled
in `CPR/PD/PD54D/`. -/
def furtherProvision : String := "Practice Direction 54D"

end Planning

/-! ## Section III: environmental review under the Environment Act 2021 -/

namespace Environmental

/-- r 54.25(2)(a): a claim for environmental review is a claim by the OEP
under s 38 Environment Act 2021. -/
abbrev isClaimForEnvironmentalReview (claimantIsOEP underSection38 : Bool) : Prop :=
  claimantIsOEP = true ∧ underSection38 = true

/-- r 54.25(2)(c): "interested party" (as in r 54.1(2)(f)). -/
abbrev isInterestedParty (isClaimant isDefendant directlyAffected : Bool) : Prop :=
  isClaimant = false ∧ isDefendant = false ∧ directlyAffected = true

/-- r 54.26(1): r 54.1A applies "excluding paragraph (3)(a)", i.e. the bar on
court officers deciding permission is not applied (there is no permission
stage in Section III). The excluded applications remaining are (3)(b)
injunctions and (3)(c) stays. -/
def officerExcludedApplications : List String := ["injunction", "stay"]

/-- r 54.26(2): a claim for environmental review is assigned to the
Planning Court. -/
def assignedCourt : String := "Planning Court"

/-- r 54.27(1): the environmental review procedure must be used for a claim
for environmental review (PD 54E applies: (2)). -/
abbrev mustUseProcedure (isEnvReviewClaim : Bool) : Prop := isEnvReviewClaim = true

/-! ### r 54.28: time limit -/

/-- r 54.28(2): an extension of the 6-month limit. -/
structure Extension where
  /-- Made on the claimant's application. -/
  onClaimantsApplication : Bool
  /-- The court is satisfied that it is reasonable to extend. -/
  courtSatisfiedReasonable : Bool
  /-- The new last day. -/
  extendedTo : Date
  deriving DecidableEq, Repr

/-- r 54.28(2): an extension is effective only on the claimant's application
and where the court is satisfied it is reasonable. -/
abbrev Extension.effective (e : Extension) : Prop :=
  e.onClaimantsApplication = true ∧ e.courtSatisfiedReasonable = true

/-- r 54.28 as a time limit for r 2.11: para (2) ("only upon application to
the court by the claimant") excludes variation by agreement. -/
def limit54_28 : TimeLimit :=
  { source := .rule "54.28", rulesProvideOtherwise := true, courtOrderedOtherwise := false }

theorem limit54_28_not_variable : limit54_28.variableByAgreement = false := rfl

/-- The facts for r 54.28. -/
structure Claim where
  /-- The date by which a response to the decision notice was required under
  s 36(3) Environment Act 2021. -/
  responseDue : Date
  filedOn : Date
  extension : Option Extension
  /-- A purported agreed extension (ineffective). -/
  agreedLastDay : Option Date
  /-- r 2.8(5): whether the court office is open on a given day. -/
  officeOpen : Date → Bool

/-- r 54.28(1): the last day is 6 months from the response date.

Modelling choice: "not later than 6 months from" is on or before the
corresponding date six months later (`Date.addMonths`). -/
def lastDay (responseDue : Date) : Date := responseDue.addMonths 6

/-- The effective last day: the extended day if an effective extension was
granted (and it is later); otherwise the r 54.28(1) day. Agreements never
count.

Modelling choice: an "extension" to an earlier date is ignored. -/
def Claim.deadline (c : Claim) : Date :=
  match c.extension with
  | some e =>
    if e.onClaimantsApplication && e.courtSatisfiedReasonable
        && decide ((lastDay c.responseDue).num < e.extendedTo.num) then e.extendedTo
    else lastDay c.responseDue
  | none => lastDay c.responseDue

/-- r 54.28 (with r 2.8(5)): the claim form was filed in time. There is no
promptness requirement in Section III. -/
abbrev Claim.inTime (c : Claim) : Prop :=
  inTimeAtCourtOffice c.officeOpen c.deadline c.filedOn

/-- An agreement of the parties never affects whether an environmental
review claim is in time. -/
theorem inTime_independent_of_agreement (c : Claim) (a : Option Date) :
    c.inTime ↔ ({ c with agreedLastDay := a } : Claim).inTime := Iff.rfl

/-- An extension granted otherwise than on the claimant's application is of
no effect (r 54.28(2)). -/
theorem extension_needs_claimants_application (c : Claim) (e : Extension)
    (he : c.extension = some e) (ha : e.onClaimantsApplication = false) :
    c.deadline = lastDay c.responseDue := by
  simp [Claim.deadline, he, ha]

/-- Without an effective extension, filing on or before the 6-month date is
always in time, whatever the delay before it (no promptness requirement). -/
theorem within_six_months_in_time (c : Claim) (h : c.filedOn.num ≤ (lastDay c.responseDue).num) :
    c.inTime := by
  left
  unfold Claim.deadline
  split
  · split
    · rename_i e _ hc
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
      omega
    · exact h
  · exact h

/-! ### rr 54.29–54.30: claim form and service -/

/-- r 54.29(1): what the claim form must state beyond r 8.2; (2): the PD 54E
documents. -/
structure ClaimFormContents where
  part8Contents : Bool
  /-- (a) the name of the public authority defendant. -/
  defendantAuthority : Bool
  /-- (b) name and address of any interested party. -/
  interestedParties : Bool
  /-- (c) any remedy (including interim remedy) sought. -/
  remedies : Bool
  pd54EDocuments : Bool
  deriving DecidableEq, Repr

abbrev ClaimFormContents.complete (c : ClaimFormContents) : Prop :=
  c.part8Contents = true ∧ c.defendantAuthority = true ∧ c.interestedParties = true ∧
    c.remedies = true ∧ c.pd54EDocuments = true

/-- An optional act done within `n` days after `start` (r 2.8). -/
def within (cal : Calendar) (n : Nat) (start : Date) : Option Date → Prop
  | none => False
  | some d => withinDaysAfter cal n start d

instance (cal : Calendar) (n : Nat) (start : Date) (o : Option Date) :
    Decidable (within cal n start o) := by
  cases o <;> unfold within <;> infer_instance

/-- r 54.30: service on the defendant and (unless the court otherwise
directs) interested parties within 7 days after issue. -/
structure ClaimService where
  issued : Date
  onDefendant : Option Date
  onInterestedParties : List (Option Date)
  courtDirectedOtherwise : Bool
  deriving DecidableEq, Repr

abbrev ClaimService.complies (cal : Calendar) (s : ClaimService) : Prop :=
  within cal 7 s.issued s.onDefendant ∧
    (s.courtDirectedOtherwise = false → ∀ ip ∈ s.onInterestedParties, within cal 7 s.issued ip)

/-! ### rr 54.31–54.33: acknowledgment, detailed grounds, failure -/

/-- r 54.31(3): the acknowledgment time limits cannot be extended by
agreement. -/
def limit54_31 : TimeLimit :=
  { source := .rule "54.31", rulesProvideOtherwise := true, courtOrderedOtherwise := false }

theorem limit54_31_not_variable : limit54_31.variableByAgreement = false := rfl

/-- An acknowledgment of service in an environmental review. -/
structure Acknowledgment where
  claimFormServed : Date
  filedOn : Date
  servedOnClaimant : Option Date
  servedOnOthers : List (Option Date)
  servedAsSoonAsPracticable : Bool
  /-- r 54.31(4)(a): interested parties named. -/
  interestedPartiesStated : Bool
  /-- r 54.32: the person wishes to contest the claim or support it on
  additional grounds. -/
  wishesToContestOrSupport : Bool
  /-- r 54.32: detailed grounds and written evidence filed and served with
  the acknowledgment. -/
  detailedGroundsWithIt : Bool
  deriving DecidableEq, Repr

/-- rr 54.31–54.32: the acknowledgment complies: filed within 35 days after
service of the claim form, served within 7 days after filing, names
interested parties, and (if contesting) comes with detailed grounds and
evidence. -/
abbrev Acknowledgment.complies (cal : Calendar) (a : Acknowledgment) : Prop :=
  withinDaysAfter cal 35 a.claimFormServed a.filedOn ∧ a.servedAsSoonAsPracticable = true ∧
    within cal 7 a.filedOn a.servedOnClaimant ∧ (∀ o ∈ a.servedOnOthers, within cal 7 a.filedOn o) ∧
    a.interestedPartiesStated = true ∧
    (a.wishesToContestOrSupport = true → a.detailedGroundsWithIt = true)

theorem Acknowledgment.filed_iff (cal : Calendar) (a : Acknowledgment) :
    withinDaysAfter cal 35 a.claimFormServed a.filedOn ↔
      a.claimFormServed.num ≤ a.filedOn.num ∧ a.filedOn.num ≤ a.claimFormServed.num + 35 :=
  withinDaysAfter_long cal (by decide) _ _

/-- r 54.33(1): a person who failed to acknowledge (or to comply with
r 54.32; the official text omits "rule" before "54.32" [QA r54-33-1]) may
take part in the hearing only if **both** the court allows it and they
comply with r 54.31 or the court's directions on grounds and
evidence.

Modelling choice: the printed text "and they comply" is read as a second,
cumulative condition (contrast r 54.9(1)(b) in judicial review, where
compliance alone admits a non-acknowledger to the final hearing).

[QA r54-33-1-rule-54-31] The second condition reads "they comply with rule
54.31 or any other direction of the court regarding the filing and service
of— (a) detailed grounds …; and (b) any written evidence". r 54.31 is the
rule on the acknowledgment of service; detailed grounds and written evidence
are required by r 54.32. In the judicial review rule the same words refer to
the rule on detailed grounds and evidence (r 54.9(1)(b): "complies with rule
54.14 or any other direction of the court regarding the filing and service
of" grounds and evidence). The words are in S.I. 2022/783, r 21(2) as made.
The model takes compliance as one input and does not depend on which rule is
meant. -/
abbrev mayTakePartAfterFailure (courtAllows compliedWithDirections : Bool) : Prop :=
  courtAllows = true ∧ compliedWithDirections = true

/-- Compliance alone does not admit a defaulting party to an environmental
review hearing. -/
theorem compliance_not_enough : ¬ mayTakePartAfterFailure false true := by decide

/-- r 54.34: permission is required to rely on grounds other than those in
the original claim. -/
abbrev mayRelyOnGround (inOriginalClaim courtPermission : Bool) : Prop :=
  inOriginalClaim = true ∨ courtPermission = true

/-- r 54.35: the Section I rules applied to environmental review, with
(a) references to "permission to proceed" disregarded and (b) "the decision
to which the claim relates" in r 54.19 read as "the matter to which the
claim relates".

[QA r54-35-b] S.I. 2022/783, r 21(2) as made ends "shall be read as
referring to “the matter to which the claim relates.”." The inserted text has
two opening quotation marks still open at that point (one before "SECTION
VII" and one before "the matter") and one closing mark. legislation.gov.uk
takes the closing mark as the end of the inserted text, so its r 54.35(b)
ends "“the matter to which the claim relates." with no closing mark.
justice.gov.uk prints "“the matter to which the claim relates.”." and then a
stray "(1)". -/
def appliedSectionIRules : List String := ["54.10", "54.16", "54.17", "54.18", "54.19", "54.20"]

/-- r 54.35 does not apply the Section I permission rules (rr 54.4, 54.11,
54.11A, 54.12, 54.13) or the r 54.14 response rule. -/
theorem no_permission_rules :
    ∀ r ∈ ["54.4", "54.11", "54.11A", "54.12", "54.13", "54.14"], r ∉ appliedSectionIRules := by
  decide

/-! ### Dated examples -/

section Examples

private abbrev ew : Calendar := Calendar.englandWales
private abbrev ymd := Date.ofYMD

private def envClaim (due filed : Date) : Claim :=
  { responseDue := due, filedOn := filed, extension := none, agreedLastDay := none,
    officeOpen := ew.isBusinessDay }

/-- Where a response was due on 31 August 2026, the 6 months end on Sunday
28 February 2027 (corresponding date rule; as for a response due on
30 August). The office is closed that day, so filing on Monday 1 March 2027
is in time (r 2.8(5)). -/
example : lastDay (ymd 2026 8 31) = ymd 2027 2 28 := by decide
example : lastDay (ymd 2026 8 30) = ymd 2027 2 28 := by decide
example : (envClaim (ymd 2026 8 31) (ymd 2027 3 1)).inTime := by decide
example : ¬ (envClaim (ymd 2026 8 31) (ymd 2027 3 2)).inTime := by decide

/-- An extension to 31 March 2027 on the claimant's application, found
reasonable, makes a filing on 30 March 2027 in time; the same extension
sought by the defendant does not. -/
example : ({ envClaim (ymd 2026 8 31) (ymd 2027 3 30) with
    extension := some ⟨true, true, ymd 2027 3 31⟩ } : Claim).inTime := by decide
example : ¬ ({ envClaim (ymd 2026 8 31) (ymd 2027 3 30) with
    extension := some ⟨false, true, ymd 2027 3 31⟩ } : Claim).inTime := by decide

/-- r 54.31: where the claim form is served on Monday 2 November 2026, the
acknowledgment is due by Monday 7 December 2026. -/
example : withinDaysAfter ew 35 (ymd 2026 11 2) (ymd 2026 12 7) := by decide
example : ¬ withinDaysAfter ew 35 (ymd 2026 11 2) (ymd 2026 12 8) := by decide

end Examples

end Environmental

end Part54
end CPR
