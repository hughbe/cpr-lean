import CPR.Part64.Main
import CPR.Part08.Main
import CPR.Part39.Main

/-!
# Practice Direction 64B: Applications to the Court for Directions by Trustees in Relation to the Administration of the Trust

Supplements Section I of CPR Part 64.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part64/pd_part64b>,
page "Updated: Thursday, 30 November 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1         | Scope                                                       | structural |
| 2         | Remedy stated in general terms where confidentiality matters | formalised |
| 3         | Listing in private; inspection of documents; orders on paper | formalised (linked to `Part39.PrivacyGrounds`) |
| 4.1–4.4   | Joining beneficiaries; issue without naming defendants; charities | formalised (4.2–4.3 linked to `Part08.UnnamedDefendantIssue`) |
| 5.1       | Referral to the master or district judge for directions     | formalised |
| 6.1–6.3   | Disposal without a hearing                                  | formalised |
| 7.1–7.6   | Evidence, including on applications about litigation       | formalised |
| 7.7       | Consultation with beneficiaries                             | formalised |
| 7.8–7.9   | Directions up to a stage; urgent cases                      | structural |
| 7.10      | Advice where a child is a defendant                         | formalised |
| 7.11      | Who may give the directions                                 | formalised |
| 7.12      | The advising lawyer appears at a hearing                    | structural |

Counts: 9 formalised, 0 partial, 3 structural, 0 omitted.

## Source check

The rules cited in the practice direction (rr 8.2(b), 8.2A, 39.2(3)(f),
64.4(1)(c)) are current on legislation.gov.uk to 14 December 2026; PD 2B
para 7B.2(c) is as cited. Points in the text:

* [QA pd64b-paras2-3-r5-4] Para 2 refers to access to the claim form "under
  CPR rule 5.4", and para 3 says documents are not open to inspection
  without permission under "rule 5.4(2)". Rule 5.4 is about registers of
  claims, and r 5.4(2) lets a person search a register. Supply of documents
  to a non-party is governed by r 5.4C: r 5.4C(1) for statements of case and
  orders made in public, and r 5.4C(2) for other documents with permission.
* [QA pd64b-para3-pd39a] Para 3 cites "paragraph 1.5 of Practice Direction
  39A". justice.gov.uk publishes no Practice Direction 39A: the Part 39 page
  links to none, and the address
  <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part39/pd_part39a>
  returned 404 on 18 December 2026. The rule cited alongside it,
  r 39.2(3)(f), covers the point (uncontentious matters in the
  administration of trusts).
* [QA pd64b-para4-3] Para 4.3 refers to giving notice "under rule 19.8A".
  Rule 19.8A was renumbered rule 19.13 from 6 April 2023 by S.I. 2023/105,
  r 12(14).
* [QA pd64b-para7-7] Para 7.7(3) refers to "the Charity Commissioners whose
  consent to the application will have been needed under section 33 of the
  Charities Act 1993". The Commissioners were replaced by the Charity
  Commission, and s 33 of the 1993 Act by s 115 of the Charities Act 2011.
* [QA pd64b-para4-1] Para 4.1 reads "in the case of pension trust", without
  an article.
* [QA pd64b-para7-4] Para 7.4 has no space between two sentences: "why the
  court’s directions are needed.In the case of a pension trust".
-/

namespace CPR
namespace PD64B

open Date Part02 Calendar

/-! ## Para 2: the claim form -/

/-- Para 2: how the remedy is stated for r 8.2(b). -/
structure RemedyStatement where
  /-- Confidentiality of the directions sought is important. -/
  confidentialityImportant : Bool
  /-- The claim form states the remedy only in general terms. -/
  generalTerms : Bool
  /-- The evidence states specifically what the trustees seek to be allowed
  to do. -/
  specificInEvidence : Bool
  deriving DecidableEq, Repr

/-- Para 2: general terms are allowed only where confidentiality is
important, and then the evidence must be specific. -/
def RemedyStatement.complies (r : RemedyStatement) : Bool :=
  !r.generalTerms || (r.confidentialityImportant && r.specificInEvidence)

/-! ## Para 3: proceedings in private -/

/-- Para 3: the application is listed in private in the first instance, on
the ground in r 39.2(3)(f) (uncontentious matters in the administration of
trusts). -/
def privacyGround : Part39.PrivacyGrounds :=
  { Part39.PrivacyGrounds.none with uncontentiousTrustsOrEstates := true }

/-- The ground of r 39.2(3)(f) is one on which r 39.2(3) allows a private
hearing. -/
theorem para3_ground_available : privacyGround.any = true := rfl

/-- The documents on the court file, for para 3. -/
inductive CourtDocument
  | servedClaimForm
  | order
  | other
  deriving DecidableEq, Repr

/-- Para 3: a third party may inspect a document only with the court's
permission, apart from a claim form that has been served.

[QA pd64b-paras2-3-r5-4] The permission is that of r 5.4C(2); r 5.4(2), which
para 3 cites, concerns searching a register of claims. -/
def inspectionNeedsPermission : CourtDocument → Bool
  | .servedClaimForm => false
  | _ => true

/-- Para 3: an order made without a hearing is expressed to have been made in
private. -/
def expressedInPrivate (disposedWithoutHearing : Bool) : Bool := disposedWithoutHearing

/-! ## Para 4: defendants and notice -/

/-- Paras 4.2–4.3: issue without naming defendants. Unlike PD 64A para 1A.2,
the trustees must apply for permission before issue (r 8.2A(2)), with a copy
of the proposed claim form (r 8.2A(3)(b)). -/
def para4Issue (copyAttached permissionGiven : Bool) : Part08.UnnamedDefendantIssue :=
  ⟨true, true, copyAttached, permissionGiven⟩

/-- Without the copy claim form or the permission, the claim form may not be
issued without naming defendants. -/
theorem needs_copy_and_permission (c p : Bool) :
    (para4Issue c p).mayIssue ↔ c = true ∧ p = true := by
  cases c <;> cases p <;> simp [para4Issue, Part08.UnnamedDefendantIssue.mayIssue]

/-- Para 4.4: in the case of a charitable trust, the Attorney-General is
always the appropriate defendant. -/
def attorneyGeneralDefendant (charitableTrust : Bool) : Bool := charitableTrust

/-! ## Para 5.1: referral for directions -/

/-- Para 5.1: the event on which the claim is referred to the master or
district judge for directions. -/
inductive ReferralTrigger
  /-- A defendant has acknowledged service, on the given day. -/
  | acknowledged (d : Date)
  /-- No acknowledgment: the r 8.3 period has expired (claim form served on
  the given day). -/
  | noAcknowledgment (claimFormServed : Date)
  /-- No defendant is named: the claimants' evidence was filed on the given
  day. -/
  | noDefendant (evidenceFiled : Date)
  deriving DecidableEq, Repr

/-- Para 5.1: the earliest day on which the claim is referred. Where no
defendant acknowledges, the referral follows the end of the 14 days of
r 8.3(1)(a). -/
def ReferralTrigger.day : ReferralTrigger → Date
  | .acknowledged d => d
  | .noAcknowledgment s => (Part08.aosDeadline s).succ
  | .noDefendant d => d

/-! ## Para 6: disposal without a hearing -/

/-- Para 6.1(1): the court disposes of the application without a hearing if
doing so will save time or expense and a hearing is not necessary. A dispute
about directions is taken into account (6.1(2)) but does not by itself
require a hearing. -/
def withoutHearing (savesTimeOrExpense hearingNecessary : Bool) : Bool :=
  savesTimeOrExpense && !hearingNecessary

/-- Para 6.2: an order made without a hearing gives the parties an
opportunity, within a stated time, to apply to vary or discharge it at an
oral hearing. -/
structure PaperOrder where
  statesTimeToApply : Bool
  deriving DecidableEq, Repr

def PaperOrder.complies (o : PaperOrder) : Bool := o.statesTimeToApply

/-- Para 6.3: in a charity case the master or district judge may proceed on
paper on a letter setting out the Attorney-General's attitude. -/
abbrev charityPaperBasis (charity agLetter : Bool) : Prop := charity = true ∧ agLetter = true

/-! ## Para 7: evidence -/

/-- Paras 7.2–7.5: the evidence for an application for directions whether to
take, defend or pursue litigation (a Beddoe application,
`Part64.beddoe`). -/
structure LitigationEvidence where
  /-- 7.1: by witness statement, with full disclosure. -/
  witnessStatement : Bool
  fullDisclosure : Bool
  /-- 7.2(1): the advice of an appropriately qualified lawyer on the
  prospects. -/
  lawyersAdvice : Bool
  /-- 7.3: the lawyer's qualifications are stated. -/
  qualificationsStated : Bool
  /-- 7.3: the advice was given on formal instructions. This is not itself a
  requirement. It decides which of the two ways in `basisShown` applies. -/
  formalInstructions : Bool
  /-- 7.3: the instructions are in evidence, or the advice states its basis
  fully. -/
  basisShown : Bool
  /-- 7.2(2)(a)–(c): estimates of value, the trustees' costs by stage, and
  the other parties' costs. -/
  estimates : Bool
  /-- 7.2(3): known facts about the other parties' means. -/
  meansOfOthers : Bool
  /-- 7.4: the value of the trust assets, the significance of the course of
  action and why directions are needed. -/
  para7_4 : Bool
  /-- 7.5(i): whether the Practice Direction (Pre-Action Conduct) or any
  relevant protocol has been complied with, and if not why not. -/
  preActionStated : Bool
  /-- 7.5(ii): whether mediation has been proposed or undertaken, and if not
  why not. -/
  adrStated : Bool
  /-- 7.7: what consultation there has been with beneficiaries, and the
  result. -/
  consultationStated : Bool
  deriving DecidableEq, Repr

/-- The evidence contains everything paras 7.1–7.5 and 7.7 call for. -/
def LitigationEvidence.complete (e : LitigationEvidence) : Bool :=
  e.witnessStatement && e.fullDisclosure && e.lawyersAdvice && e.qualificationsStated
    && e.basisShown && e.estimates && e.meansOfOthers && e.para7_4 && e.preActionStated
    && e.adrStated && e.consultationStated

/-- Evidence on a Beddoe application without a lawyer's advice on the
prospects of success is never complete (para 7.2(1)). -/
theorem no_advice_incomplete (e : LitigationEvidence) (h : e.lawyersAdvice = false) :
    e.complete = false := by
  simp [LitigationEvidence.complete, h]

/-- Para 7.4: additional evidence for a pension trust ([QA pd64b-para7-4]). -/
structure PensionEvidence where
  latestActuarialValuation : Bool
  membershipProfile : Bool
  /-- A deficit on winding up is likely. -/
  deficitLikely : Bool
  priorityProvisions : Bool
  deriving DecidableEq, Repr

def PensionEvidence.complete (p : PensionEvidence) : Bool :=
  p.latestActuarialValuation && p.membershipProfile && (!p.deficitLikely || p.priorityProvisions)

/-- Para 7.6: a beneficiary who is a party to the litigation with an interest
opposed to the trustees. -/
structure OpposedBeneficiary where
  /-- The beneficiary is a defendant to the trustees' application. -/
  defendant : Bool
  /-- Privileged material is exhibited but not served on them, unless the
  trustees' representatives consider disclosure harmless. -/
  privilegedWithheld : Bool
  deriving DecidableEq, Repr

def OpposedBeneficiary.complies (b : OpposedBeneficiary) : Bool := b.defendant && b.privilegedWithheld

/-! ## Para 7.7: consultation with beneficiaries -/

/-- Para 7.7: the kind of trust. -/
inductive TrustKind
  /-- (1) a private trust whose principal beneficiaries are few, mainly
  adult, identified and traceable. -/
  | smallPrivate
  /-- (2) a private trust with more beneficiaries, including unborn,
  unidentified or child beneficiaries. -/
  | largePrivate
  /-- (3) a charitable trust. -/
  | charitable
  /-- (4) a pension trust. -/
  | pension (fewMembers : Bool)
  deriving DecidableEq, Repr

/-- Para 7.7: who the trustees are expected to have consulted before applying
for directions about litigation. -/
inductive Consultee
  | allAdultBeneficiaries
  | principalAdultBeneficiaries
  | attorneyGeneral
  /-- The Charity Commissioners (now the Charity Commission,
  [QA pd64b-para7-7]). -/
  | charityCommission
  | members
  deriving DecidableEq, Repr

/-- Para 7.7(1)–(4): the persons to be consulted, by kind of trust.

Modelling choice: para 7.7(4) says that no particular steps are required for
a pension trust "unless the members are very few in number" and does not say
what is required when they are. The members are then taken to be the
persons to consult. -/
def consultees : TrustKind → List Consultee
  | .smallPrivate => [.allAdultBeneficiaries]
  | .largePrivate => [.principalAdultBeneficiaries]
  | .charitable => [.attorneyGeneral, .charityCommission]
  | .pension few => if few then [.members] else []

/-- A pension trust with many members needs no particular consultation
(para 7.7(4)). -/
theorem large_pension_none : consultees (.pension false) = [] := rfl

/-! ## Paras 7.10–7.11: children; who gives directions -/

/-- Para 7.10: where a child is a defendant, the court expects the
instructions to and advice of an appropriately qualified lawyer on the
course of action from the child's point of view. -/
def childAdviceExpected (childDefendant : Bool) : Bool := childDefendant

/-- Para 7.11: the judge dealing with the application. -/
inductive Judge
  | highCourtJudge
  | master
  | districtJudge
  deriving DecidableEq, Repr

/-- Para 7.11: a Master may give the directions (and may refer to a High
Court Judge); a District Judge may do so only with the consent of the
Supervising Judge or their nominee (PD 2B para 7B.2(c)). -/
def mayGiveDirections (supervisingJudgeConsent : Bool) : Judge → Bool
  | .districtJudge => supervisingJudgeConsent
  | _ => true

theorem dj_needs_consent : mayGiveDirections false .districtJudge = false := rfl

/-! ## Examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- A claim form served on Monday 1 March 2027 with no acknowledgment: the
14 days of r 8.3(1)(a) end on Monday 15 March, so the claim is referred on
Tuesday 16 March. -/
example : (ReferralTrigger.noAcknowledgment (ymd 2027 3 1)).day = ymd 2027 3 16 := by decide

example : withoutHearing true false = true ∧ withoutHearing true true = false := ⟨rfl, rfl⟩

end PD64B
end CPR
