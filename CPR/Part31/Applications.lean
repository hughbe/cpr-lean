import CPR.Part02.Time

/-!
# CPR Part 31: Disclosure and Inspection of Documents (rr 31.16–31.23)

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/31>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part31>
(page "Updated: Saturday, 6 April 2024").

This file covers pre-action and non-party disclosure (rr 31.16–31.18),
withholding (r 31.19), inadvertent inspection of privileged documents
(r 31.20), the consequence of failing to disclose (r 31.21), collateral use
(r 31.22) and false disclosure statements (r 31.23). The status table for
the whole Part is in `CPR/Part31/Main.lean`; this file stands alone (it does
not import Main) so that it type-checks on its own.

| Rule | Status |
|---|---|
| r 31.16 | formalised: (2) evidence, (3) all four conditions, (4) order contents; (5) structural |
| r 31.17 | formalised: (2), (3), (4); (5) structural |
| r 31.18 | formalised (as a separate route) |
| r 31.19 | formalised: (1)–(5), (7); (6), (8) structural |
| r 31.20 | formalised |
| r 31.21 | formalised |
| r 31.22 | formalised: (1)(a)–(c), (2), (3), (4) |
| r 31.23 | formalised: (1); (2) omitted (S.I. 2012/2208), the permission requirement now in r 81.3(5)(b) |

## Source check

The `## Source check` section of `CPR/Part31/Main.lean` covers the whole
Part. In the rules of this file, justice.gov.uk still prints r 31.23(2),
omitted since 1.10.2012 ([QA r31-23-2]), and lacks the S.I. 2026/817 wording
in r 31.17(5)(a) and r 31.19(3) ([QA r31-17-5-a-r31-19-3]).
-/

namespace CPR
namespace Part31

/-! ## r 31.16, r 31.17, r 31.18: pre-action and non-party disclosure -/

/-- The route by which disclosure is sought against a prospective party or
a non-party. -/
inductive Route where
  /-- Under an Act (s 33 / s 34 Senior Courts Act 1981, s 52 / s 53 County
  Courts Act 1984): governed by r 31.16 or r 31.17. -/
  | statutory
  /-- Under another power of the court (e.g. *Norwich Pharmacal*),
  preserved by r 31.18. -/
  | otherPower
  deriving DecidableEq, Repr

/-- r 31.16: an application for disclosure before proceedings start. -/
structure PreActionApplication where
  /-- r 31.16(2): supported by evidence. -/
  supportedByEvidence : Bool
  /-- (3)(a) the respondent is likely to be a party to subsequent
  proceedings. -/
  respondentLikelyParty : Bool
  /-- (3)(b) the applicant is also likely to be a party. -/
  applicantLikelyParty : Bool
  /-- (3)(c) if proceedings had started, the respondent's duty by way of
  standard disclosure would extend to the documents sought. -/
  withinStandardDisclosure : Bool
  /-- (3)(d)(i) disclosure before proceedings is desirable to dispose
  fairly of the anticipated proceedings; -/
  desirableFairDisposal : Bool
  /-- (3)(d)(ii) or to assist the dispute to be resolved without
  proceedings; -/
  desirableAvoidProceedings : Bool
  /-- (3)(d)(iii) or to save costs. -/
  desirableSaveCosts : Bool
  deriving DecidableEq, Repr

namespace PreActionApplication

/-- r 31.16(3)(d): one of the three purposes. -/
abbrev desirable (a : PreActionApplication) : Prop :=
  a.desirableFairDisposal = true ∨ a.desirableAvoidProceedings = true
    ∨ a.desirableSaveCosts = true

/-- r 31.16(2)–(3): the court may make an order only where the application
is supported by evidence and all four conditions (a)–(d) are met. -/
abbrev courtMayOrder (a : PreActionApplication) : Prop :=
  a.supportedByEvidence = true ∧ a.respondentLikelyParty = true
    ∧ a.applicantLikelyParty = true ∧ a.withinStandardDisclosure = true ∧ a.desirable

/-- **r 31.16(3)**: pre-action disclosure under r 31.16 is available only
if every one of the r 31.16(3) conditions is met. -/
theorem requires_all_conditions (a : PreActionApplication) (h : a.courtMayOrder) :
    a.respondentLikelyParty = true ∧ a.applicantLikelyParty = true
      ∧ a.withinStandardDisclosure = true ∧ a.desirable :=
  h.2

/-- r 31.16(3)(c): pre-action disclosure can never be wider than standard
disclosure would be. -/
theorem no_wider_than_standard (a : PreActionApplication)
    (h : a.withinStandardDisclosure = false) : ¬ a.courtMayOrder := by
  rintro ⟨-, -, -, h', -⟩; simp_all

/-- When all the conditions are met, the power exists. -/
theorem conditions_suffice (a : PreActionApplication) (he : a.supportedByEvidence = true)
    (h1 : a.respondentLikelyParty = true) (h2 : a.applicantLikelyParty = true)
    (h3 : a.withinStandardDisclosure = true) (h4 : a.desirable) : a.courtMayOrder :=
  ⟨he, h1, h2, h3, h4⟩

end PreActionApplication

/-- r 31.16(4) / r 31.17(4): what the order must contain. -/
structure DisclosureOrderContents where
  /-- (4)(a) specifies the documents or classes of documents. -/
  specifiesDocuments : Bool
  /-- (4)(b)(i) requires the respondent to specify documents no longer in
  their control. r 31.17(5)(a) also reads "no longer in their control"
  (S.I. 2026/817); justice.gov.uk keeps "his" there [QA r31-17-5-a-r31-19-3]. -/
  requiresNoLongerInControl : Bool
  /-- (4)(b)(ii) requires the respondent to specify documents for which he
  claims a right or duty to withhold inspection. -/
  requiresWithheld : Bool
  /-- (5) optional terms (what has happened to lost documents; time and
  place for disclosure and inspection): structural. -/
  optionalTerms : Bool
  deriving DecidableEq, Repr

abbrev DisclosureOrderContents.complies (o : DisclosureOrderContents) : Prop :=
  o.specifiesDocuments = true ∧ o.requiresNoLongerInControl = true ∧ o.requiresWithheld = true

/-- r 31.17: an application for disclosure by a person who is not a party. -/
structure NonPartyApplication where
  /-- r 31.17(2): supported by evidence. -/
  supportedByEvidence : Bool
  /-- (3)(a) the documents are likely to support the applicant's case or
  adversely affect the case of one of the other parties. -/
  likelySupportOrAdverse : Bool
  /-- (3)(b) disclosure is necessary to dispose fairly of the claim or to
  save costs. -/
  necessary : Bool
  deriving DecidableEq, Repr

/-- r 31.17(2)–(3): when the court may order non-party disclosure. -/
abbrev NonPartyApplication.courtMayOrder (a : NonPartyApplication) : Prop :=
  a.supportedByEvidence = true ∧ a.likelySupportOrAdverse = true ∧ a.necessary = true

/-- r 31.17(3)(b): it is not enough that disclosure is desirable; it must
be necessary. -/
theorem nonparty_needs_necessity (a : NonPartyApplication) (h : a.necessary = false) :
    ¬ a.courtMayOrder := by
  rintro ⟨-, -, h'⟩; simp_all

/-- r 31.16 together with r 31.18: by the statutory route the conditions
are mandatory; by another route (r 31.18) Part 31 imposes none. -/
abbrev preActionAvailable (r : Route) (a : PreActionApplication) (otherPowerAvailable : Bool) :
    Prop :=
  match r with
  | .statutory => a.courtMayOrder
  | .otherPower => otherPowerAvailable = true

theorem statutory_preaction_requires_all (a : PreActionApplication) (o : Bool)
    (h : preActionAvailable .statutory a o) :
    a.respondentLikelyParty = true ∧ a.applicantLikelyParty = true
      ∧ a.withinStandardDisclosure = true ∧ a.desirable :=
  PreActionApplication.requires_all_conditions a h

/-! ## r 31.19: withholding disclosure or inspection -/

/-- r 31.19(1)–(2), (7): an application without notice for an order
permitting the applicant to withhold disclosure of a document on the ground
that disclosure would damage the public interest.

[QA r31-19-1] r 31.19(1) reads "an order permitting him to withhold
disclosure". S.I. 2026/817 r 10 replaced the masculine pronouns in the rest
of Part 31, including r 31.19(3), and left this one. This affects the
wording only. -/
structure PublicInterestApplication where
  /-- r 31.19(7): supported by evidence. -/
  supportedByEvidence : Bool
  /-- r 31.19(2): the court has ordered that its order may be served or
  inspected. -/
  courtOrderedDisclosureOfOrder : Bool
  deriving DecidableEq, Repr

/-- r 31.19(2): unless the court orders otherwise, an order under (1) must
not be served on any other person or open to inspection. -/
abbrev PublicInterestApplication.orderMayBeServed (a : PublicInterestApplication) : Prop :=
  a.courtOrderedDisclosureOfOrder = true

/-- r 31.19(3)–(4): a claim to a right or duty to withhold inspection. -/
structure WithholdingClaim where
  /-- (3)(a) states in writing "that they have such a right or duty"
  (S.I. 2026/817 r 10(12); justice.gov.uk keeps "he has"
  [QA r31-17-5-a-r31-19-3]). -/
  statedInWriting : Bool
  /-- (3)(b) states the grounds. -/
  groundsStated : Bool
  /-- Whether a list of documents is being served. -/
  listServed : Bool
  /-- (4)(a) the statement is in the list. -/
  inList : Bool
  /-- (4)(b) if no list, the statement is made to the person wishing to
  inspect. -/
  toPersonWishingToInspect : Bool
  deriving DecidableEq, Repr

/-- r 31.19(3)–(4): a properly made claim to withhold inspection. -/
abbrev WithholdingClaim.valid (w : WithholdingClaim) : Prop :=
  w.statedInWriting = true ∧ w.groundsStated = true
    ∧ (if w.listServed then w.inList = true else w.toPersonWishingToInspect = true)

/-- r 31.19(3)(b): a bare assertion of privilege without grounds is not a
valid claim. -/
theorem withholding_needs_grounds (w : WithholdingClaim) (h : w.groundsStated = false) :
    ¬ w.valid := by
  rintro ⟨-, h', -⟩; simp_all

/-- r 31.19(5), (7): a party may apply to the court to decide whether a
claim made under r 31.19(3) (a claim to withhold inspection) should be
upheld; the application must be supported by evidence. (r 31.19(6): the court may
require production and invite representations; r 31.19(8): other rules of
law on public interest withholding are preserved; both structural.) -/
abbrev mayApplyToChallenge (claimMade supportedByEvidence : Bool) : Prop :=
  claimMade = true ∧ supportedByEvidence = true

/-! ## r 31.20 and r 31.21: privileged documents inspected by mistake;
failure to disclose -/

/-- r 31.20: where a party inadvertently allows a privileged document to be
inspected, the party who inspected it may use it or its contents only with
the permission of the court. -/
abbrev mayUseInadvertentlyDisclosed (courtPermission : Bool) : Prop := courtPermission = true

theorem inadvertent_needs_permission : ¬ mayUseInadvertentlyDisclosed false := by decide

/-- r 31.21: the facts about a document a party wishes to rely on. -/
structure Reliance where
  /-- The party failed to disclose the document (when required to). -/
  failedToDisclose : Bool
  /-- The party failed to permit inspection of it (when required to). -/
  failedToPermitInspection : Bool
  /-- The court has given permission to rely on it. -/
  courtPermission : Bool
  deriving DecidableEq, Repr

/-- r 31.21: a party may not rely on a document he failed to disclose or
of which he failed to permit inspection, unless the court gives
permission.

Modelling choice: "fails to disclose" is taken as a given fact (the party
was under a duty to disclose the document and did not); r 31.21 does not
reach documents outside the party's disclosure obligation. -/
abbrev Reliance.mayRely (r : Reliance) : Prop :=
  (r.failedToDisclose = false ∧ r.failedToPermitInspection = false) ∨ r.courtPermission = true

/-- **r 31.21**: a party who fails to disclose a document cannot rely on it
without the court's permission. -/
theorem cannot_rely_without_permission (r : Reliance) (h : r.failedToDisclose = true)
    (hp : r.courtPermission = false) : ¬ r.mayRely := by
  rintro (⟨h', -⟩ | h'') <;> simp_all

/-- r 31.21: the same for a failure to permit inspection. -/
theorem cannot_rely_without_inspection (r : Reliance) (h : r.failedToPermitInspection = true)
    (hp : r.courtPermission = false) : ¬ r.mayRely := by
  rintro (⟨-, h'⟩ | h'') <;> simp_all

/-- r 31.21: with the court's permission, the party may rely on the document
despite the failure. -/
theorem permission_cures (r : Reliance) (hp : r.courtPermission = true) : r.mayRely := .inr hp

/-! ## r 31.22: subsequent use of disclosed documents -/

/-- r 31.22: a proposed use of a document disclosed in proceedings. -/
structure Use where
  /-- r 31.22(4): an Electronic Documents Questionnaire served under PD 31B
  is treated as a disclosed document. -/
  isEDQ : Bool
  /-- The use is for the purpose of the proceedings in which the document
  was disclosed. -/
  forTheseProceedings : Bool
  /-- (1)(a) the document has been read to or by the court, or referred
  to, at a hearing held in public. -/
  readAtPublicHearing : Bool
  /-- (1)(b) the court gives permission. -/
  courtPermission : Bool
  /-- (1)(c) the party who disclosed the document and the person to whom
  it belongs agree. -/
  disclosingPartyAndOwnerAgree : Bool
  /-- (2) the court has made an order restricting or prohibiting the use,
  even after the document was read or referred to in public. -/
  restrictionOrder : Bool
  deriving DecidableEq, Repr

namespace Use

/-- r 31.22(1): the three exceptions to the collateral-use restriction,
with (a) subject to any r 31.22(2) order.

Modelling choice: a restriction order under r 31.22(2) displaces
exceptions (a) and (c) (the order binds the parties whatever they agree);
exception (b) is the court's own permission, treated as the court's most
recent decision, so it is not displaced. The restriction is read as aimed at
collateral use, not use in the proceedings themselves. -/
abbrev exception (u : Use) : Prop :=
  (u.readAtPublicHearing = true ∧ u.restrictionOrder = false)
    ∨ u.courtPermission = true
    ∨ (u.disclosingPartyAndOwnerAgree = true ∧ u.restrictionOrder = false)

/-- r 31.22(1): a party to whom a document has been disclosed may use it
only for the purpose of the proceedings in which it is disclosed, except
under r 31.22(1)(a)–(c). -/
abbrev permitted (u : Use) : Prop := u.forTheseProceedings = true ∨ u.exception

/-- **r 31.22(1)**: a collateral use is permitted only under one of the
three exceptions. -/
theorem collateral_use_only_by_exception (u : Use) (h : u.permitted)
    (hc : u.forTheseProceedings = false) :
    u.readAtPublicHearing = true ∨ u.courtPermission = true
      ∨ u.disclosingPartyAndOwnerAgree = true := by
  rcases h with h | (⟨h, -⟩ | h | ⟨h, -⟩)
  · simp_all
  · exact .inl h
  · exact .inr (.inl h)
  · exact .inr (.inr h)

/-- r 31.22(2): once a restriction order is made, reading the document in
open court no longer permits collateral use of it; only the court's
permission does. -/
theorem restriction_overrides_public_hearing (u : Use) (hr : u.restrictionOrder = true)
    (hc : u.forTheseProceedings = false) (hp : u.courtPermission = false) :
    ¬ u.permitted := by
  rintro (h | (⟨-, h⟩ | h | ⟨-, h⟩)) <;> simp_all

/-- r 31.22(4): the rule applies to an EDQ exactly as to any other
disclosed document (the `isEDQ` flag plays no part in `permitted`). -/
theorem edq_treated_alike (u : Use) : u.permitted ↔ ({ u with isEDQ := true } : Use).permitted :=
  Iff.rfl

end Use

/-- r 31.22(3): who may apply for an order under r 31.22(2). -/
inductive RestrictionApplicant where
  | party
  | ownerOfDocument
  | other
  deriving DecidableEq, Repr

def RestrictionApplicant.mayApply : RestrictionApplicant → Bool
  | .party | .ownerOfDocument => true
  | .other => false

/-! ## r 31.23: false disclosure statements -/

/-- r 31.23: contempt proceedings for a false disclosure statement.

[QA r31-23-2] r 31.23(2) (proceedings "only (a) by the Attorney General; or
(b) with the permission of the court") was omitted on 1.10.2012 by
S.I. 2012/2208, r 5(b); the justice.gov.uk page still prints it, which
suggests that the Attorney General needs no permission. Permission is
required by r 81.3(5)(b) for any contempt application alleging a knowingly
false statement in a disclosure statement, whoever brings it, so the model
has no Attorney General field and records `courtPermission` as the Part 81
requirement. r 31.23(1) reads "if they make, or cause to be made"
(S.I. 2026/817, gender-neutral wording only). -/
structure FalseStatement where
  /-- (1) the person made, or caused to be made, a false disclosure
  statement. -/
  falseStatementMade : Bool
  /-- (1) without an honest belief in its truth. -/
  honestBelief : Bool
  /-- r 81.3(5)(b) (not r 31.23): the court has given permission to make the
  contempt application. -/
  courtPermission : Bool
  deriving DecidableEq, Repr

/-- r 31.23(1): proceedings for contempt "may be brought" against the person
(the substantive ground). -/
abbrev FalseStatement.mayBringContempt (f : FalseStatement) : Prop :=
  f.falseStatementMade = true ∧ f.honestBelief = false

/-- r 31.23(1) with r 81.3(5)(b): the contempt application may proceed to a
full hearing only with the court's permission (r 81.3(6)). -/
abbrev FalseStatement.applicationMayProceed (f : FalseStatement) : Prop :=
  f.mayBringContempt ∧ f.courtPermission = true

/-- r 31.23(1): an honest but mistaken disclosure statement is not
contempt under r 31.23. -/
theorem honest_mistake_no_contempt (f : FalseStatement) (h : f.honestBelief = true) :
    ¬ f.mayBringContempt := by
  rintro ⟨-, h'⟩; simp_all

/-- r 81.3(5)(b) (replacing the omitted r 31.23(2)): nobody, the Attorney
General included, can take a false-disclosure-statement contempt
application forward without the court's permission. -/
theorem needs_permission (f : FalseStatement) (h : f.courtPermission = false) :
    ¬ f.applicationMayProceed := by
  rintro ⟨-, h'⟩; simp_all

example : FalseStatement.applicationMayProceed ⟨true, false, true⟩ := by decide
example : ¬ FalseStatement.applicationMayProceed ⟨true, false, false⟩ := by decide


example : PreActionApplication.courtMayOrder ⟨true, true, true, true, false, false, true⟩ := by
  decide
example : ¬ PreActionApplication.courtMayOrder ⟨true, false, true, true, true, true, true⟩ := by
  decide


end Part31
end CPR
