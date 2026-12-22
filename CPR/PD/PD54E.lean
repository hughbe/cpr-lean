import CPR.Part54.PlanningAndEnvironmental
import CPR.Part08.Main

/-!
# Practice Direction 54E: Environmental review claims

Supplements CPR Part 54, Section III (rr 54.25–54.35; r 54.27(2) applies this
practice direction).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part54/practice-direction-54e-environmental-review-claims>,
page "Updated: Thursday, 29 September 2022", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026), and
Practice Direction 54A from its justice.gov.uk page (footer "Updated:
Saturday, 6 April 2024").

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1.1–1.2 | Scope; "environmental review" as in r 54.25(2)              | formalised |
| 2.1     | Statement of Facts and Statement of Grounds; 40-page limit  | formalised |
| 2.2     | Applications to extend time or for directions               | formalised (linked to r 54.28(2)) |
| 2.3     | Documents with the claim form                               | formalised |
| 3.1     | The claim bundle                                            | formalised |
| 4.1     | Devolution issues                                           | formalised |
| 5.1–5.2 | Service; service on the Crown                               | structural |
| 6.1–6.3 | Acknowledgment of service and detailed grounds              | formalised (linked to r 8.3(2) and r 54.32(1)) |
| 7.1–7.3 | Duty of candour; disclosure; oral evidence                  | formalised |
| 8.1–8.4 | Additional grounds                                          | formalised (linked to r 54.34) |
| 9.1–9.6 | Interventions under rr 54.17 and 54.35                      | formalised |
| 10.1    | Skeleton arguments and bundles: PD 54A applied              | formalised (cross-reference) |
| 11.1    | Agreed final order: PD 54A applied                          | formalised (cross-reference) |

Counts: 12 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The rules cited (rr 8.3(2), 8.5(1), 8.5(7), 8.6(2), 10.5, 17.1, 17.2, 54.17,
54.25(2), 54.32(1)(a), 54.34, 54.35, Parts 6 and 23) exist on
legislation.gov.uk to 14 December 2026 and, except r 54.25(2), say what the
practice direction attributes to them. Points in the text:

* [QA pd54e-para1-2] Para 1.2 says "the term ‘environmental review’ has the
  same meaning as in rule 54.25(2)". r 54.25(2) defines "claim for
  environmental review", "the environmental review procedure", "interested
  party" and "court"; it has no definition of "environmental review"
  (`applies`).

* [QA pd54e-para10-1-11-1] Paras 10.1 and 11.1 apply paragraphs of Practice
  Direction 54A by number: "Paragraphs 14.1 to 15.5" (skeleton arguments
  and bundles) and "Paragraphs 16.1 to 16.4" (agreed final order). PD 54A
  has since been renumbered by the insertion of its para 7 (reply, r 54.8A).
  In PD 54A as published, para 14.1 is about transfer (r 54.20), paras
  15.1–15.7 are about skeleton arguments, paras 16.1–16.5 about the hearing
  and authorities bundles, and paras 17.1–17.4 about the agreed final order.
  Para 10.1 therefore picks up the transfer paragraph and leaves out paras
  15.6–15.7 and 16.1–16.5; para 11.1 picks up the bundle paragraphs instead
  of the agreed final order (`pd54A`, `para10_1_as_printed`,
  `para11_1_as_printed`).
-/

namespace CPR
namespace PD54E

open Date Part02 Calendar

/-! ## Para 1: scope -/

/-- Para 1.1–1.2 with r 54.25(2)(a): the practice direction applies to a
claim for environmental review, a claim by the Office for Environmental
Protection under s 38 Environment Act 2021.

[QA pd54e-para1-2] Para 1.2 gives "environmental review" the meaning it has
"in rule 54.25(2)", which defines "claim for environmental review" and not
"environmental review". The model uses the r 54.25(2)(a) definition. -/
abbrev applies (claimantIsOEP underSection38 : Bool) : Prop :=
  Part54.Environmental.isClaimForEnvironmentalReview claimantIsOEP underSection38

/-! ## Paras 2–4: the claim form and the claim bundle -/

/-- A limit on the length of a document, which the court may permit a party
to exceed (paras 2.1(3) and 6.2(4)). -/
def withinPageLimit (limit pages : Nat) (permissionToExceed : Bool) : Bool :=
  decide (pages ≤ limit) || permissionToExceed

/-- Para 2.1: the Statement of Facts and Statement of Grounds. -/
structure Statements where
  /-- (1)(a) facts in numbered paragraphs. -/
  facts : Bool
  /-- (1)(b) grounds, each ground in a separate numbered paragraph, with the
  provision or principle said to be breached and the relief sought. -/
  grounds : Bool
  /-- (3) the total length, in pages, of both (or of the combined document,
  (2)). -/
  pages : Nat
  /-- (3) permission to exceed 40 pages. -/
  permissionToExceed : Bool
  deriving DecidableEq, Repr

def Statements.complies (s : Statements) : Bool :=
  s.facts && s.grounds && withinPageLimit 40 s.pages s.permissionToExceed

/-- Para 2.1(3): 41 pages without permission is too long. -/
example : (Statements.mk true true 41 false).complies = false := rfl

/-- Para 2.3(1): the documents that accompany the claim form. -/
inductive Document
  /-- (a) written evidence in support of the claim (rr 8.5(1), 8.5(7)). -/
  | evidence
  /-- (b) written evidence in support of any other application in the
  claim form. -/
  | applicationEvidence
  /-- (c) a copy of any order or decision to be quashed. -/
  | decision
  /-- (d) where a public authority's decision is challenged, an approved
  copy of its reasons and any record of the decision. -/
  | reasons
  /-- (e) copies of documents relied on. -/
  | documentsRelied
  /-- (f) copies of relevant statutory material. -/
  | statutoryMaterial
  /-- (g) a list of essential reading with page references. -/
  | essentialReading
  deriving DecidableEq, Repr

def allDocuments : List Document :=
  [.evidence, .applicationEvidence, .decision, .reasons, .documentsRelied, .statutoryMaterial,
    .essentialReading]

/-- Paras 2.3 and 3.1: the filing with the claim form. -/
structure Filing where
  filed : List Document
  /-- 2.3(2): the missing documents are identified and the reasons given. -/
  missingExplained : Bool
  /-- 3.1(1): a paginated and indexed bundle, and an electronic version. -/
  bundle : Bool
  /-- 3.1(2): lodged in electronic and hard copy form, unless otherwise
  requested. -/
  lodgedBothForms : Bool
  deriving DecidableEq, Repr

def Filing.complies (f : Filing) : Bool :=
  (allDocuments.all (f.filed.contains ·) || f.missingExplained) && f.bundle && f.lodgedBothForms

/-- Para 3.1(2): in a Divisional Court case, one set of hard copy bundles for
each judge. -/
def hardCopyBundles (judges : Nat) : Nat := judges

/-- Para 2.2: applications made in or with the claim form. -/
structure AccompanyingApplications where
  /-- (a) to extend the time limit for filing the claim form. -/
  extension : Bool
  /-- (b) for directions. -/
  directions : Bool
  deriving DecidableEq, Repr

/-- Para 2.2 with r 54.28(2): an extension of the 6-month limit is effective
only on the claimant's application; para 2.2 says where that application is
made. An extension applied for in the claim form is one on the claimant's
application. -/
def extensionFromClaimForm (e : AccompanyingApplications) (courtSatisfied : Bool) (to : Date) :
    Part54.Environmental.Extension :=
  { onClaimantsApplication := e.extension, courtSatisfiedReasonable := courtSatisfied,
    extendedTo := to }

theorem claim_form_extension_effective (to : Date) :
    (extensionFromClaimForm ⟨true, false⟩ true to).effective := ⟨rfl, rfl⟩

/-- Para 4.1(2): a claim form raising a devolution issue (Government of Wales
Act 2006, Northern Ireland Act 1998 or Scotland Act 1998). -/
structure DevolutionIssue where
  /-- (a) states that the claimant wishes to raise a devolution issue and
  identifies the relevant provisions. -/
  specified : Bool
  /-- (b) summarises the facts, circumstances and points of law. -/
  summary : Bool
  deriving DecidableEq, Repr

def DevolutionIssue.complies (raised : Bool) (d : DevolutionIssue) : Bool :=
  !raised || (d.specified && d.summary)

/-! ## Para 5: service -/

/-- Para 5.2: where the defendant or an interested party is the Crown,
service is on the solicitor for the government department named in the list
under s 17 Crown Proceedings Act 1947 (Practice Direction 66). The model
treats this paragraph as structural. -/
inductive CrownServiceTarget
  | departmentSolicitor
  deriving DecidableEq, Repr

/-! ## Para 6: acknowledgment of service and detailed grounds -/

/-- Para 6.1: the acknowledgment of service contains the information in
r 8.3(2) (`Part08.AoSContents`) and r 10.5. -/
abbrev acknowledgmentContents (a : Part08.AoSContents) (r10_5 : Bool) : Prop :=
  a.complete ∧ r10_5 = true

/-- Para 6.2: the detailed grounds required by r 54.32(1)(a). -/
structure DetailedGrounds where
  /-- 6.2(2): relevant facts identified; material factual disputes
  highlighted. -/
  facts : Bool
  /-- 6.2(3): the legal basis of the response. -/
  legalBasis : Bool
  pages : Nat
  /-- 6.2(4): permission to exceed 40 pages. -/
  permissionToExceed : Bool
  /-- 6.2(5): the party relies on evidence or documents not already filed. -/
  reliesOnNewMaterial : Bool
  /-- 6.2(5), 6.3: a paginated and indexed bundle (electronic and hard copy)
  filed and served with the detailed grounds. -/
  bundle : Bool
  deriving DecidableEq, Repr

def DetailedGrounds.complies (g : DetailedGrounds) : Bool :=
  g.facts && g.legalBasis && withinPageLimit 40 g.pages g.permissionToExceed
    && (!g.reliesOnNewMaterial || g.bundle)

/-- r 54.32(1) with para 6.2: a person who files an acknowledgment and
wishes to contest the claim files detailed grounds with it
(`Part54.Environmental.Acknowledgment.detailedGroundsWithIt`), and those
grounds meet para 6.2. -/
abbrev responseComplies (a : Part54.Environmental.Acknowledgment) (g : DetailedGrounds) : Prop :=
  a.wishesToContestOrSupport = true → a.detailedGroundsWithIt = true ∧ g.complies = true

/-! ## Para 7: evidence -/

/-- Para 7.2: disclosure is required only if the court orders it. -/
def disclosureRequired (courtOrders : Bool) : Bool := courtOrders

/-- Para 7.3: an application under r 8.6(2) to adduce oral evidence or to
cross-examine. -/
structure OralEvidenceApplication where
  /-- Made promptly. -/
  prompt : Bool
  /-- Made in accordance with Part 23. -/
  part23 : Bool
  /-- Supported by an explanation of why the evidence is necessary for the
  fair determination of the claim. -/
  explained : Bool
  deriving DecidableEq, Repr

def OralEvidenceApplication.complies (a : OralEvidenceApplication) : Bool :=
  a.prompt && a.part23 && a.explained

/-! ## Para 8: additional grounds -/

/-- Paras 8.1–8.3: an application for permission to amend the claim form to
add grounds. -/
structure AmendmentApplication where
  /-- 8.1: made under Part 23. -/
  part23 : Bool
  /-- 8.2: made promptly. -/
  prompt : Bool
  /-- 8.2: with a draft of the amended grounds. -/
  draft : Bool
  /-- 8.2: supported by evidence of the need and of any delay. -/
  evidence : Bool
  /-- 8.3: served on the defendant and every interested party named in the
  claim form or an acknowledgment. -/
  served : Bool
  deriving DecidableEq, Repr

def AmendmentApplication.complies (a : AmendmentApplication) : Bool :=
  a.part23 && a.prompt && a.draft && a.evidence && a.served

/-- r 54.34 with para 8.1: a claimant relies on a ground outside the claim
form only with the court's permission, which is sought by the para 8.1
application. -/
abbrev mayRelyOnGround (inOriginalClaim permissionGiven : Bool) : Prop :=
  Part54.Environmental.mayRelyOnGround inOriginalClaim permissionGiven

theorem new_ground_needs_permission : ¬ mayRelyOnGround false false := by decide

/-! ## Para 9: interventions -/

/-- Paras 9.1–9.4: an application under rr 54.17 and 54.35 to intervene. -/
structure InterventionApplication where
  /-- 9.1: by application under Part 23. -/
  part23 : Bool
  /-- 9.2: made promptly. -/
  prompt : Bool
  /-- 9.3: served on all parties. -/
  servedOnAll : Bool
  /-- 9.4(1): explains who the applicant is and why and how they wish to
  participate. -/
  explains : Bool
  /-- 9.4(2): the applicant asks to make representations at the hearing. -/
  seeksRepresentations : Bool
  /-- 9.4(2): with a summary of them. -/
  summary : Bool
  /-- 9.4(3): the applicant asks to file evidence. -/
  seeksEvidence : Bool
  /-- 9.4(3): with a copy of the evidence and its relevance explained. -/
  evidenceProvided : Bool
  deriving DecidableEq, Repr

def InterventionApplication.complies (a : InterventionApplication) : Bool :=
  a.part23 && a.prompt && a.servedOnAll && a.explains
    && (!a.seeksRepresentations || a.summary) && (!a.seeksEvidence || a.evidenceProvided)

/-- Para 9.6: the application may be dealt with without a hearing where all
the parties consent. -/
abbrev mayDecideWithoutHearing (partiesConsent : List Bool) : Prop :=
  partiesConsent.all id = true

/-! ## Paras 10–11: provisions of PD 54A applied -/

/-- The subjects of the paragraphs of Practice Direction 54A that paras 10.1
and 11.1 refer to, as PD 54A is now numbered. -/
inductive PD54ASubject
  /-- PD 54A para 14.1: transfer (r 54.20). -/
  | transfer
  /-- PD 54A paras 15.1–15.7: skeleton arguments. -/
  | skeletonArguments
  /-- PD 54A paras 16.1–16.5: the hearing bundle and the authorities bundle. -/
  | bundles
  /-- PD 54A paras 17.1–17.4: agreed final order. -/
  | agreedFinalOrder
  deriving DecidableEq, Repr

/-- PD 54A paras 14.1–17.4 as now numbered. Each entry pairs a paragraph
number, written as (paragraph, sub-number), with its subject. -/
def pd54A : List ((Nat × Nat) × PD54ASubject) :=
  [((14, 1), .transfer),
   ((15, 1), .skeletonArguments), ((15, 2), .skeletonArguments), ((15, 3), .skeletonArguments),
   ((15, 4), .skeletonArguments), ((15, 5), .skeletonArguments), ((15, 6), .skeletonArguments),
   ((15, 7), .skeletonArguments),
   ((16, 1), .bundles), ((16, 2), .bundles), ((16, 3), .bundles), ((16, 4), .bundles),
   ((16, 5), .bundles),
   ((17, 1), .agreedFinalOrder), ((17, 2), .agreedFinalOrder), ((17, 3), .agreedFinalOrder),
   ((17, 4), .agreedFinalOrder)]

/-- `a` comes no later than `b` in paragraph order. -/
def paraLe (a b : Nat × Nat) : Bool := a.1 < b.1 || (a.1 == b.1 && a.2 ≤ b.2)

/-- The PD 54A paragraphs from `a` to `b` inclusive. -/
def range (a b : Nat × Nat) : List ((Nat × Nat) × PD54ASubject) :=
  pd54A.filter fun p => paraLe a p.1 && paraLe p.1 b

/-- The subjects of the paragraphs in a range. -/
def subjects (a b : Nat × Nat) : List PD54ASubject := (range a b).map (·.2)

/-- [QA pd54e-para10-1-11-1] Para 10.1, as printed ("Paragraphs 14.1 to
15.5"), applies the PD 54A paragraph on transfer and omits paras 15.6–15.7
(the time for the defendant's skeleton argument, and the agreed lists) and
the bundle paragraphs 16.1–16.5. -/
theorem para10_1_as_printed :
    PD54ASubject.transfer ∈ subjects (14, 1) (15, 5) ∧
      PD54ASubject.bundles ∉ subjects (14, 1) (15, 5) ∧
      ((15, 6), PD54ASubject.skeletonArguments) ∉ range (14, 1) (15, 5) := by decide

/-- [QA pd54e-para10-1-11-1] Para 11.1, as printed ("Paragraphs 16.1 to
16.4"), applies PD 54A paragraphs on the bundles, and none on the agreed
final order. -/
theorem para11_1_as_printed :
    subjects (16, 1) (16, 4) = [.bundles, .bundles, .bundles, .bundles] ∧
      PD54ASubject.agreedFinalOrder ∉ subjects (16, 1) (16, 4) := by decide

/-- Para 10.1 read as intended under the present numbering of PD 54A
(skeleton arguments and both bundles) is paras 15.1–16.5; para 11.1 is
paras 17.1–17.4. -/
theorem intended_ranges :
    (subjects (15, 1) (16, 5)).all (fun s => s == .skeletonArguments || s == .bundles) ∧
      (subjects (17, 1) (17, 4)).all (· == .agreedFinalOrder) := by decide

/-! ## Dated examples -/

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- r 54.31 with para 6: an acknowledgment, with the para 6.2 detailed
grounds, for a claim form served on Friday 1 October 2027 is due within 35
days, by Friday 5 November 2027. -/
example : withinDaysAfter ew 35 (ymd 2027 10 1) (ymd 2027 11 5) := by decide
example : ¬ withinDaysAfter ew 35 (ymd 2027 10 1) (ymd 2027 11 6) := by decide

/-- Para 2.2 with r 54.28(1): where the response to the OEP's decision notice
was required by 31 March 2027 (s 36(3) Environment Act 2021), the 6 months
end on 30 September 2027; an application to extend made in the claim form is
the claimant's application. -/
example : Part54.Environmental.lastDay (ymd 2027 3 31) = ymd 2027 9 30 := by decide

end PD54E
end CPR
