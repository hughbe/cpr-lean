import CPR.Part31.Main
import CPR.Part31.Applications

/-!
# Practice Direction 57AD: compliance, production and Section II (paras 12–23)

Part of the model of Practice Direction 57AD (Disclosure in the Business and
Property Division). The status table, the source and the source check are
in `CPR/PD/PD57AD/Main.lean`. This file covers paras 12–23 (complying with
an order for Extended Disclosure, production, withholding, confidentiality,
redaction, further orders, inadvertent production, sanctions, documents
referred to, costs, false certificates) and Section II, which sets out the
text of rr 31.16, 31.17, 31.18, 31.19(1), (2) and (8), and 31.22.

The rule texts are compared with rr 31.16, 31.17, 31.19 and 31.22 on
legislation.gov.uk (up to date to 14 December 2026), modelled in
`CPR/Part31/Applications.lean`:

* [QA pd57ad-r31-17-3-b] r 31.17(3)(b) is printed with "the proceedings"
  for "the claim" (`NonPartyCondition`).
* [QA pd57ad-section2-wording] rr 31.16(4)(b), 31.16(5)(a), 31.17(4)(b) and
  31.17(5)(a) are printed without the S.I. 2026/817 substitutions
  (`section2Wording`).
* [QA pd57ad-r31-22-4] r 31.22(4) is cut off after "pursuant"
  (`drdTreatedAsDisclosed`).
* [QA pd57ad-para22-2] Para 22.2 calls the costs budget "Form H"
  (`BudgetForm`).
-/

namespace CPR
namespace PD57AD

open Date Part02 Calendar

/-! ## Para 12: complying with an order for Extended Disclosure -/

/-- Para 12.1: the steps by which an order for Extended Disclosure is
complied with. -/
structure ComplianceSteps where
  /-- (1) a Disclosure Certificate (Appendix 4), signed by the party, has
  been served. -/
  certificateServed : Bool
  /-- (1) the certificate includes a statement, verified by a statement of
  truth, that all known adverse documents have been disclosed. -/
  knownAdverseStatement : Bool
  /-- (2) the Extended Disclosure List of Documents has been dispensed with,
  by agreement or order. -/
  listDispensed : Bool
  /-- (2) an Extended Disclosure List of Documents has been served. -/
  listServed : Bool
  /-- (3) the disclosed documents not withheld have been produced, or
  para 12.3 has been complied with for any that cannot be produced. -/
  produced : Bool
  deriving DecidableEq, Repr

/-- Para 12.2: the order is complied with only when every step has taken
place. -/
def ComplianceSteps.complied (s : ComplianceSteps) : Bool :=
  s.certificateServed && s.knownAdverseStatement && (s.listDispensed || s.listServed) && s.produced

/-- Para 12.2: without a certificate there is no compliance, whatever else
has been done. -/
theorem no_certificate_no_compliance (s : ComplianceSteps) (h : s.certificateServed = false) :
    s.complied = false := by
  simp [ComplianceSteps.complied, h]

/-- Para 12.3: what the disclosing party states about a document it cannot
produce. -/
structure Unproducible where
  /-- Each document is described with reasonable precision (or, if
  individual documents cannot be identified, the class). -/
  described : Bool
  /-- The circumstances in which, and the date when, it ceased to exist or
  left the party's possession, or the other reason for non-production. -/
  circumstancesAndDate : Bool
  deriving DecidableEq, Repr

def Unproducible.complies (u : Unproducible) : Bool := u.described && u.circumstancesAndDate

/-- Para 12.4: a certificate for an organisation, or signed for other
parties, identifies the signatory and explains why that person is
appropriate. -/
def orgCertificateComplies (isOrganisationOrForOthers identifiesSigner explainsWhy : Bool) : Bool :=
  !isOrganisationOrForOthers || (identifiesSigner && explainsWhy)

/-- Para 12.6: a legal representative may sign the Disclosure Certificate
if the representative has explained its significance to the client and has
written authority to sign. The party is then bound by it. -/
abbrev representativeMaySign (explainedSignificance writtenAuthority : Bool) : Prop :=
  explainedSignificance = true ∧ writtenAuthority = true

/-- Para 12.5: reliance on a document in the party's control that was not
disclosed at the time required. -/
structure Reliance where
  /-- The document was disclosed by the time required for Extended
  Disclosure (or, with no Extended Disclosure, within 60 days after the
  first case management conference). -/
  disclosedInTime : Bool
  courtPermission : Bool
  /-- The parties agree. -/
  partiesAgree : Bool
  deriving DecidableEq, Repr

abbrev Reliance.mayRely (r : Reliance) : Prop :=
  r.disclosedInTime = true ∨ r.courtPermission = true ∨ r.partiesAgree = true

/-- The r 31.21 facts that correspond to a para 12.5 case. -/
def Reliance.toPart31 (r : Reliance) : Part31.Reliance :=
  ⟨!r.disclosedInTime, false, r.courtPermission⟩

/-- **Para 12.5 against r 31.21**: whenever r 31.21 would allow reliance,
para 12.5 allows it. -/
theorem rely_of_r31_21 (r : Reliance) (h : r.toPart31.mayRely) : r.mayRely := by
  rcases h with ⟨h1, -⟩ | h2
  · left; simpa [Reliance.toPart31] using h1
  · right; left; simpa [Reliance.toPart31] using h2

/-- Para 12.5 also allows reliance by agreement of the parties, which
r 31.21 does not. -/
example : let r : Reliance := ⟨false, false, true⟩
    r.mayRely ∧ ¬ r.toPart31.mayRely := by decide

/-- Para 12.5: the last day for disclosure where there will be no Extended
Disclosure: 60 days after the first case management conference. -/
def noExtendedLastDay (firstCMC : Date) : Date := firstCMC + 60

/-! ## Para 13: production -/

/-- Para 13.1: how a document is produced. -/
inductive Production
  /-- (1) an electronic copy in native format, preserving metadata. -/
  | nativeWithMetadata
  /-- An electronic image or other format. -/
  | otherElectronic
  /-- (2) a scanned version of a hard copy document. -/
  | scanned
  /-- (2) a photocopy. -/
  | photocopy
  deriving DecidableEq, Repr

/-- Para 13.1: the production of a document is in the required form, save
where otherwise agreed or ordered. -/
def productionInForm (electronicOriginal agreedOrOrdered : Bool) (p : Production) : Bool :=
  agreedOrOrdered ||
    (if electronicOriginal then p == .nativeWithMetadata else (p == .scanned || p == .photocopy))

/-- Para 13.3: a searchable OCR version should be provided with the
original if available, unless the document has been redacted. -/
def ocrToBeProvided (available redacted : Bool) : Bool := available && !redacted

/-- Para 13.4: an additional copy of a document is disclosed only if its
modifications, obliterations or other markings of themselves bring it within
the party's Initial or Extended Disclosure obligations. -/
def additionalCopyDisclosed (marked markingWithinObligations : Bool) : Bool :=
  marked && markingWithinObligations

/-- A clean duplicate is never disclosed a second time; the same holds for
r 31.9 (`Part31.clean_copy_not_separate`). -/
theorem clean_copy_once (b : Bool) : additionalCopyDisclosed false b = false := rfl

/-! ## Paras 14–16: withholding, confidentiality, redaction -/

/-- Para 14.1: a claim to withhold disclosure or production, other than on
the ground of public interest immunity. -/
structure WithholdingClaim where
  /-- (1) the document, part or class is described. -/
  described : Bool
  /-- (2) the grounds are explained in the Disclosure Certificate. -/
  groundsInCertificate : Bool
  /-- The claim is to privilege made for a class of documents. -/
  privilegeClass : Bool
  /-- The legal representatives have reviewed the claim under para 3.2(5). -/
  reviewedUnder3_2_5 : Bool
  deriving DecidableEq, Repr

/-- Para 14.1: the right may be exercised without an application to the
court if these conditions are met. -/
def WithholdingClaim.valid (w : WithholdingClaim) : Bool :=
  w.described && w.groundsInCertificate && (!w.privilegeClass || w.reviewedUnder3_2_5)

/-- Para 14.1 against r 31.19(3): the rule requires a statement in writing
with the grounds; the practice direction requires the grounds in the
Disclosure Certificate. A claim valid under para 14.1 states the grounds
and so meets r 31.19(3)(b). -/
theorem withholding_states_grounds (w : WithholdingClaim) (h : w.valid = true) :
    w.groundsInCertificate = true := by
  simp only [WithholdingClaim.valid, Bool.and_eq_true] at h; exact h.1.2

/-- Paras 14.2 and 16.2: a challenge to withholding or redaction is made by
application notice, supported where necessary by a witness statement. Para
14.3: the court may inspect the document or samples where necessary to
decide the claim. -/
abbrev mayInspect (necessary : Bool) : Prop := necessary = true

/-- Para 15: the court may order disclosure to a limited class of persons
where there are material concerns over confidentiality (of a party or a
third party), and may later vary or remove the limits. -/
abbrev mayLimitDisclosure (materialConfidentialityConcerns : Bool) : Prop :=
  materialConfidentialityConcerns = true

/-- Para 16.1: the grounds on which data may be redacted. -/
inductive RedactionGround
  /-- (1) irrelevant to any issue, and confidential. -/
  | irrelevantAndConfidential
  /-- (2) privileged. -/
  | privileged
  deriving DecidableEq, Repr

/-- Para 16.1: the ground available for some data, if any. -/
def redactionGround (irrelevant confidential privileged : Bool) : Option RedactionGround :=
  if privileged then some .privileged
  else if irrelevant && confidential then some .irrelevantAndConfidential
  else none

/-- Irrelevant data that is not confidential may not be redacted. -/
theorem irrelevant_alone_not_enough : redactionGround true false false = none := rfl

/-- Para 16.2: a redaction is accompanied by an explanation and, where a
legal representative has conduct, a confirmation that a representative with
control of the disclosure process has reviewed it. -/
def redactionComplies (explained representativeHasConduct reviewConfirmed : Bool) : Bool :=
  explained && (!representativeHasConduct || reviewConfirmed)

/-! ## Paras 17–18: further orders and variation -/

/-- Para 17.1: orders the court may make on a failure adequately to
comply. -/
inductive FurtherOrder
  | revisedCertificate
  | furtherSearches
  | improvedList
  | produceDocuments
  | witnessStatement
  deriving DecidableEq, Repr

/-- Paras 17.1–17.2: when the court may make a further order: there has
been, or may have been, a failure adequately to comply, and the applicant
satisfies the court that an order is reasonable and proportionate (para 6.4).
Para 17.3: the application is normally supported by a witness statement. -/
abbrev mayMakeFurtherOrder (failureOrPossibleFailure reasonableAndProportionate : Bool) : Prop :=
  failureOrPossibleFailure = true ∧ reasonableAndProportionate = true

/-- Paras 18.1–18.3: an application to vary an order for Extended
Disclosure. -/
structure VariationApplication where
  /-- 18.2: variation is necessary for the just disposal of the
  proceedings. -/
  necessary : Bool
  /-- 18.2: variation is reasonable and proportionate (para 6.4). -/
  reasonableAndProportionate : Bool
  /-- 18.3: supported by a witness statement explaining how the original
  order was made and why it should be varied. -/
  witnessStatement : Bool
  deriving DecidableEq, Repr

abbrev VariationApplication.mayVary (v : VariationApplication) : Prop :=
  v.necessary = true ∧ v.reasonableAndProportionate = true ∧ v.witnessStatement = true

/-- Para 18 sets a higher test than para 17: an application that meets
para 18.2 meets the reasonable and proportionate test of para 17.2, but not
conversely. -/
theorem variation_stricter (v : VariationApplication) (h : v.mayVary) :
    mayMakeFurtherOrder true v.reasonableAndProportionate :=
  ⟨rfl, h.2.1⟩

example : mayMakeFurtherOrder true true ∧ ¬ VariationApplication.mayVary ⟨false, true, true⟩ := by
  decide

/-! ## Para 19: privileged documents produced inadvertently -/

/-- Para 19.1: the receiving party may use an inadvertently produced
privileged document only with the court's permission, as under r 31.20. -/
abbrev mayUseInadvertent (courtPermission : Bool) : Prop := courtPermission = true

theorem para19_1_is_r31_20 (b : Bool) :
    mayUseInadvertent b ↔ Part31.mayUseInadvertentlyDisclosed b := Iff.rfl

/-- Para 19.2: what a party who is told, or has reason to suspect, that a
document was produced inadvertently must do. -/
structure InadvertentReceipt where
  /-- The party has not read the document. -/
  notRead : Bool
  /-- The party has promptly notified the producing party. -/
  notified : Bool
  /-- The producing party confirms the production was inadvertent. -/
  confirmed : Bool
  /-- The document has been returned or destroyed as the producing party
  directs. -/
  returnedOrDestroyed : Bool
  /-- The court has ordered otherwise on application. -/
  courtOrderedOtherwise : Bool
  deriving DecidableEq, Repr

def InadvertentReceipt.complies (r : InadvertentReceipt) : Bool :=
  r.notRead && r.notified && (!r.confirmed || r.courtOrderedOtherwise || r.returnedOrDestroyed)

/-! ## Para 20: sanctions -/

/-- Para 20.2: the failures for which the sanctions are available. -/
inductive Failure
  | proceduralStep
  | disclosureDuties
  | cooperation
  deriving DecidableEq, Repr

/-- Para 20.2: the orders available, besides the court's general case
management powers (20.1) and contempt in an appropriate case. -/
inductive Sanction
  | adjournHearing
  | adverseCosts
  | conditionalFurtherDisclosure
  deriving DecidableEq, Repr

/-- Para 20.2: every sanction is available on any of the failures. -/
def sanctionAvailable (_f : Failure) (_s : Sanction) : Bool := true

/-! ## Para 21: documents referred to in evidence -/

/-- Para 21.1: a copy may be requested of a document mentioned in a
statement of case, witness statement, witness summary, affidavit or
expert's report, if not already provided by way of disclosure. The places
are those of r 31.14 (`Part31.MentionedIn`). -/
def mayRequestCopy (_m : Part31.MentionedIn) (alreadyProvided : Bool) : Bool := !alreadyProvided

/-- Para 21.1 against r 31.14: under r 31.14(2) a party may only apply for an
order for a document mentioned in an expert's report; para 21.1 lets a
party request a copy of it. -/
example : mayRequestCopy .expertReport false = true ∧
    Part31.MentionedIn.expertReport.inspectableAsOfRight = false := by decide

/-- Para 21.2: a requested copy should be provided by agreement unless the
request is unreasonable or a right to withhold production is claimed. -/
def shouldProvide (unreasonable withholdingClaimed : Bool) : Bool :=
  !unreasonable && !withholdingClaimed

/-- Para 21.4: subject to r 35.10(4), the court may order production if
satisfied that the order is reasonable and proportionate (para 6.4).
`blockedBy35_10_4` is true where r 35.10(4) prevents the order (instructions
to an expert, without reasonable grounds to consider them inaccurate or
incomplete). -/
abbrev mayOrderProduction (reasonableAndProportionate blockedBy35_10_4 : Bool) : Prop :=
  reasonableAndProportionate = true ∧ blockedBy35_10_4 = false

/-! ## Paras 22 and 23: costs and false certificates -/

/-- The costs budget form.

[QA pd57ad-para22-2] Para 22.2 calls it "Form H"; the budget form is
Precedent H, annexed to PD 3E (PD 3E para 4(a)). -/
inductive BudgetForm
  | precedentH
  deriving DecidableEq, Repr

/-- Para 22.2: where costs budgeting applies and the disclosure section of
the budget cannot practically be completed before the disclosure order, the
parties may agree to postpone it and notify the court. They then complete it
within the period ordered after the disclosure order. -/
abbrev mayPostponeDisclosureSection (budgetingApplies impractical agreed courtNotified : Bool) :
    Prop :=
  budgetingApplies = true ∧ impractical = true ∧ agreed = true ∧ courtNotified = true

/-- Para 22.1: each party estimates the likely costs of the disclosure it
proposes and the likely volume of documents. -/
structure CostEstimate where
  /-- Estimated costs, in pounds. -/
  costs : Nat
  /-- Estimated number of documents. -/
  documents : Nat
  deriving DecidableEq, Repr

/-- Para 23.1: proceedings for contempt may be brought against a person who
signs, or causes another to sign, a false Disclosure Certificate without an
honest belief in its truth (structural). -/
abbrev contemptMayBeBrought (falseCertificate honestBelief : Bool) : Prop :=
  falseCertificate = true ∧ honestBelief = false

/-! ## Section II: the Part 31 rules that apply -/

/-- Section II, r 31.16: the conditions for disclosure before proceedings
start are those of r 31.16(3) (`Part31.PreActionApplication.courtMayOrder`).
r 31.16(3)(c) still refers to standard disclosure under r 31.6, a
hypothetical test, though para 1.8 disapplies r 31.6 once proceedings are
on foot; para 1.9 says Part 31 as a whole is used to interpret the
Section II rules. -/
abbrev preActionMayOrder (a : Part31.PreActionApplication) : Prop := a.courtMayOrder

theorem preAction_no_wider_than_standard (a : Part31.PreActionApplication)
    (h : a.withinStandardDisclosure = false) : ¬ preActionMayOrder a :=
  Part31.PreActionApplication.no_wider_than_standard a h

/-- r 31.17(3)(b): the purposes for which non-party disclosure may be
necessary.

[QA pd57ad-r31-17-3-b] Section II prints "to dispose fairly of the
proceedings"; r 31.17(3)(b) on legislation.gov.uk reads "to dispose fairly
of the claim". -/
inductive NonPartyCondition
  /-- r 31.17(3)(b): to dispose fairly of the claim. -/
  | disposeFairlyOfClaim
  /-- r 31.17(3)(b): to save costs. -/
  | saveCosts
  deriving DecidableEq, Repr

/-- Section II, r 31.17: the conditions are those of r 31.17(3)
(`Part31.NonPartyApplication.courtMayOrder`). -/
abbrev nonPartyMayOrder (a : Part31.NonPartyApplication) : Prop := a.courtMayOrder

theorem nonParty_needs_necessity (a : Part31.NonPartyApplication) (h : a.necessary = false) :
    ¬ nonPartyMayOrder a :=
  Part31.nonparty_needs_necessity a h

/-- The provisions of Section II whose wording differs from the rules as
amended by S.I. 2026/817 (in force 1 October 2026): each entry gives the
provision, the words printed in Section II and the words of the rule.

[QA pd57ad-section2-wording] -/
def section2Wording : List (String × String × String) :=
  [("31.16(4)(b)", "require him", "require them"),
   ("31.16(4)(b)(i)", "no longer in his control", "no longer in their control"),
   ("31.16(4)(b)(ii)", "he claims", "they claim"),
   ("31.16(5)(a)", "no longer in his control", "no longer in their control"),
   ("31.17(4)(b)(i)", "no longer in his control", "no longer in their control"),
   ("31.17(4)(b)(ii)", "he claims", "they claim"),
   ("31.17(5)(a)", "no longer in his control", "no longer in their control")]

/-- Every listed wording differs from the rule. -/
theorem section2Wording_differs : section2Wording.all (fun p => p.2.1 != p.2.2) = true := by
  decide

/-- Section II, r 31.19(2): an order permitting a party to withhold
disclosure on the ground of public interest is not served or open to
inspection unless the court orders otherwise. -/
abbrev publicInterestOrderMayBeServed (a : Part31.PublicInterestApplication) : Prop :=
  a.orderMayBeServed

/-- Para 1.9 with r 31.22(4): a completed Disclosure Review Document served
by another party is treated as a disclosed document, so its collateral use
is governed by r 31.22(1)–(3) exactly as for any other disclosed document.

[QA pd57ad-r31-22-4] Section II prints r 31.22(4) only up to "served by
another party pursuant"; the rest of the paragraph, which makes the
questionnaire a disclosed document, is missing. -/
theorem drdTreatedAsDisclosed (u : Part31.Use) :
    u.permitted ↔ ({ u with isEDQ := true } : Part31.Use).permitted :=
  Part31.Use.edq_treated_alike u

/-! ## Dated examples -/

namespace ComplianceExamples

abbrev ymd := Date.ofYMD

/-- With no Extended Disclosure ordered at a first case management
conference on Thursday 22 April 2027, a party may rely without permission or
agreement only on documents disclosed by Monday 21 June 2027. -/
example : noExtendedLastDay (ymd 2027 4 22) = ymd 2027 6 21 := by decide

example : withinDaysAfter Calendar.englandWales 60 (ymd 2027 4 22) (ymd 2027 6 21) ∧
    ¬ withinDaysAfter Calendar.englandWales 60 (ymd 2027 4 22) (ymd 2027 6 22) := by decide

end ComplianceExamples

end PD57AD
end CPR
