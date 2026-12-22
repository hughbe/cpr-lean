import CPR.Part77.Main
import CPR.Part77.ReleaseReferrals

/-!
# Practice Direction 77: Applications for and relating to Serious Crime Prevention Orders and Referral of Release Decisions

Supplements CPR Part 77.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part77/pd_part77>,
page "Updated: Tuesday, 7 February 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026),
through `CPR/Part77/Main.lean` and `CPR/Part77/ReleaseReferrals.lean`, and
the Serious Crime Act 2007 ("the 2007 Act") from its legislation.gov.uk
text.

| Para    | Subject                                                        | Status |
|---------|----------------------------------------------------------------|--------|
| 1.1     | A SCPO claim starts under Part 8                               | formalised (linked to r 77.2) |
| 1.2–1.3 | Contents of the claim form; draft order                        | formalised |
| 1.4–1.5 | Evidence of convictions, in England and Wales or abroad        | formalised |
| 2.1     | Third party representations under s 9                          | formalised |
| 3.1–3.2 | Variation or discharge                                         | formalised |
| 4.1     | Filing in the Administrative Court                             | formalised (linked to r 77.5) |
| 5.1     | Referral of release decisions: filing                          | formalised |
| 6.1     | Victim personal statements                                     | formalised |
| 7.1     | Licence conditions                                             | formalised |

Counts: 9 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The rules cited (rr 8.1(3), 77.2–77.5, 77.16–77.20) and the sections of the
2007 Act cited (ss 1(3), 2(1), 9, 17, 18) exist on legislation.gov.uk and say
what the practice direction attributes to them, except as follows. The
practice direction has no Section 2 because Part 77 Section 2 (applications
to quash an acquittal) has no supplementing provisions.

* [QA pd77-para3-1] Paras 3.1(3) and (4) require a person who is the subject
  of the order and applies to vary or discharge it to give particulars of
  being significantly adversely affected by the order and of how condition A
  or B in s 17 or s 18 is met. Under s 17(3)(b)(i) and (4) and s 18(2)(b)(i)
  and (3) of the 2007 Act, the court must be satisfied only of a change of
  circumstances before it entertains an application by the subject of the
  order. The "significantly adversely affected" test and conditions A and B
  (s 17(5)–(7), s 18(4)–(6)) apply only to "any other person"
  (s 17(3)(b)(ii), s 18(2)(b)(ii)) (`VariationParticulars`).
* [QA pd77-para7-1] Para 7.1 speaks of "the applicant" and "the
  respondent's licence". In a referral under Section 3 of Part 77 the
  Secretary of State is the claimant and the prisoner the defendant
  (r 77.18) (`licenceConditionGuidance`).
* [QA pd77-para6-1] Para 6.1(1) sets out its two lists as bullet points
  without letters, so that an item cannot be cited. The first list ends its
  second item with "or", although its three items deal with different
  things (who reads the statement, how much of it is read, and by what
  means) and more than one of them applies to any reading
  (`mayAllowReading`).
* [QA pd77-para1-1-note] The note to para 1.1 reads "(Rule 8.1(3) allows the
  court to make an order that the claim continue as if the claimant had not
  used the Part 8 procedure.)". Rule 8.1 was substituted on 1 October 2022
  (S.I. 2022/783 r 9(1)). In the substituted rule that power is r 8.1(4),
  and r 8.1(3) provides that in the County Court a Part 8 claim may be made
  at any County Court hearing centre (`Continuation`, `continuesUnder`).
-/

namespace CPR
namespace PD77

open Date Part77

/-! ## Para 1: the claim form for a SCPO -/

/-- Para 1.1 with r 8.1(4): the claim starts under Part 8, and the court may
order it to continue under Part 7.

[QA pd77-para1-1-note] The note to para 1.1 cites r 8.1(3) for the power to
order the claim to continue as if the Part 8 procedure had not been used.
That power is r 8.1(4); r 8.1(3) concerns County Court hearing centres. -/
inductive Continuation
  | part8
  | part7
  deriving DecidableEq, Repr

def continuesUnder (courtOrdersPart7 : Bool) : Continuation :=
  if courtOrdersPart7 then .part7 else .part8

/-- Para 1.1 agrees with r 77.2. -/
theorem starts_part8 : procedure .forOrder = .part8 := rfl

/-- Paras 1.2–1.3: the claim form and what goes with it. -/
structure ClaimForm where
  /-- 1.2(1) the s 2(1) provisions relied on and, under each, the allegations
  of involvement in serious crime. -/
  provisionsAndAllegations : Bool
  /-- 1.2(2) grounds for saying the terms protect the public (s 1(3)). -/
  protectionGrounds : Bool
  /-- Whether the applicant believes a third party is likely to be
  significantly adversely affected. -/
  thirdPartyAffected : Bool
  /-- 1.2(3) that third party and the nature of the effect. -/
  thirdPartyDetails : Bool
  /-- 1.3 a draft SCPO with the proposed dates, including commencement and
  expiry. -/
  draftWithDates : Bool
  deriving DecidableEq, Repr

def ClaimForm.complete (c : ClaimForm) : Bool :=
  c.provisionsAndAllegations && c.protectionGrounds && (!c.thirdPartyAffected || c.thirdPartyDetails)
    && c.draftWithDates

/-- Paras 1.4–1.5: where a conviction is alleged, the evidence of it. -/
inductive ConvictionEvidence
  /-- 1.4: a certificate of conviction (required where one can be obtained). -/
  | certificate
  /-- 1.4: other evidence of conviction, where no certificate can be
  obtained. -/
  | otherEvidence
  /-- 1.5(a): a certificate of conviction from the public authority of
  another jurisdiction. -/
  | foreignCertificate (inEnglish : Bool) (translation : Option Bool)
  deriving DecidableEq, Repr

/-- Paras 1.4–1.5: whether the evidence suffices. For a foreign document not
in English, the translation must be certified by a notary public or other
qualified person, or accompanied by written evidence that it is accurate
(1.5(b)); `translation` records whether such a translation is supplied. -/
def ConvictionEvidence.sufficient (foreign certificateObtainable : Bool) : ConvictionEvidence → Bool
  | .certificate => !foreign
  | .otherEvidence => !foreign && !certificateObtainable
  | .foreignCertificate e t => foreign && (e || t == some true)

/-- A foreign certificate in another language, with no translation that meets
para 1.5(b), is not enough. -/
theorem untranslated_insufficient (c : Bool) :
    (ConvictionEvidence.foreignCertificate false none).sufficient true c = false := by
  cases c <;> rfl

/-! ## Para 2: third party representations -/

/-- Para 2.1: the evidence for a s 9 application must say why the third party
believes the order would be likely to have a significant adverse effect on
it. -/
def representationsEvidenceOk (reasonsForAdverseEffect : Bool) : Bool := reasonsForAdverseEffect

/-! ## Para 3: variation and discharge -/

/-- The persons who may apply to vary or discharge a SCPO (s 17(3), s 18(2)). -/
inductive VariationApplicant
  /-- The relevant applicant authority (the applicant for the SCPO). -/
  | authority
  /-- The person who is the subject of the order. -/
  | subject
  /-- Any other person (a third party). -/
  | thirdParty
  deriving DecidableEq, Repr

/-- Para 3.1: the particulars required, by applicant and by whether the
application is to vary.

[QA pd77-para3-1] Paras 3.1(3) and (4) require the subject of the order to
give the particulars of adverse effect and condition A or B; s 17 and s 18
of the 2007 Act require them only from "any other person". -/
structure VariationParticulars where
  /-- 3.1(1) the change of circumstances. -/
  changeOfCircumstances : Bool
  /-- 3.1(2) why the varied terms would protect the public (s 17(1)). -/
  protectionGrounds : Bool
  /-- 3.1(2A) third parties likely to be affected by the variation, and the
  nature of the effect. -/
  thirdPartyEffect : Bool
  /-- 3.1(3)(a), (4)(a) why the applicant is significantly adversely
  affected. -/
  adverselyAffected : Bool
  /-- 3.1(3)(b), (4)(b) how condition A or B in s 17 or s 18 is met. -/
  conditionAOrB : Bool
  /-- 3.1(3)(c) that the purpose is not to make the order more onerous. -/
  notMoreOnerous : Bool
  deriving DecidableEq, Repr

/-- Para 3.1 as written: the particulars required. -/
def required (a : VariationApplicant) (vary : Bool) : VariationParticulars :=
  { changeOfCircumstances := a == .subject
    protectionGrounds := vary
    thirdPartyEffect := vary && a == .authority
    adverselyAffected := a != .authority
    conditionAOrB := a != .authority
    notMoreOnerous := vary && a != .authority }

/-- s 17(3)–(7) and s 18(2)–(6) of the 2007 Act: the matters the court must
be satisfied of before entertaining the application, by applicant. -/
def statutoryMatters (a : VariationApplicant) (vary : Bool) : VariationParticulars :=
  { changeOfCircumstances := a == .subject
    protectionGrounds := vary
    thirdPartyEffect := false
    adverselyAffected := a == .thirdParty
    conditionAOrB := a == .thirdParty
    notMoreOnerous := vary && a == .thirdParty }

/-- The subject of the order is asked for more than the Act requires. -/
theorem subject_asked_for_more (vary : Bool) :
    (required .subject vary).adverselyAffected = true ∧
      (statutoryMatters .subject vary).adverselyAffected = false := ⟨rfl, rfl⟩

/-- For a third party, para 3.1 and the Act agree on adverse effect and
condition A or B. -/
theorem third_party_agrees (vary : Bool) :
    (required .thirdParty vary).adverselyAffected = (statutoryMatters .thirdParty vary).adverselyAffected ∧
      (required .thirdParty vary).conditionAOrB = (statutoryMatters .thirdParty vary).conditionAOrB :=
  ⟨rfl, rfl⟩

/-- Para 3.2: an application about a Crown Court SCPO is accompanied by a copy
of that order. -/
def crownCourtOrderCopyNeeded : SCPOApplication → Bool
  | .varyDischargeCrownCourtOrder => true
  | _ => false

/-! ## Paras 4.1 and 5.1: where to file -/

/-- Paras 4.1 and 5.1: SCPO applications and applications concerning a
referral are filed in the Administrative Court at the Royal Courts of
Justice. This agrees with r 77.5. -/
theorem administrative_court (s : Section) : forum s = .administrativeCourt := rfl

/-- Paras 4.1 and 5.1 add the place: the Royal Courts of Justice. -/
def filingCentre (_ : Section) : String := "Royal Courts of Justice"

/-! ## Para 6: victim personal statements -/

/-- Para 6.1(1): who reads the statement. -/
inductive Reader
  | maker
  | otherPerson
  deriving DecidableEq, Repr

inductive Extent
  | whole
  | part
  | summary
  deriving DecidableEq, Repr

inductive Means
  | inPerson
  | videoLink
  | recording
  | otherMeans
  deriving DecidableEq, Repr

/-- Para 6.1(1): the matters to which the court has regard. -/
structure VPSFactors where
  makerWishesConsidered : Bool
  contentsConsidered : Bool
  /-- The potential for harm to the victim or any other person. -/
  harmConsidered : Bool
  deriving DecidableEq, Repr

/-- Para 6.1(1): the court may allow the statement to be read in any
combination of reader, extent and means, having had regard to the three
matters.

[QA pd77-para6-1] Modelling choice: para 6.1(1) joins "by the maker of the
VPS or another person", "in whole or in part or in a summary" and "in person
or through a video link or recording or by some other means" with "or". The
three items are read as cumulative, because every reading has a reader, an
extent and a means. -/
abbrev mayAllowReading (f : VPSFactors) (_ : Reader) (_ : Extent) (_ : Means) : Prop :=
  f.makerWishesConsidered = true ∧ f.contentsConsidered = true ∧ f.harmConsidered = true

/-- Para 6.1(2): neither the maker nor the reader may be cross-examined on a
statement read in court. -/
def mayCrossExamineOnVPS (_ : Reader) : Bool := false

/-- The victim is not a party to the referral (r 77.18(d)), and cannot be
cross-examined on the statement. -/
theorem victim_not_party_not_cross_examined (r : Reader) :
    ReleaseReferrals.isParty .victim = false ∧ mayCrossExamineOnVPS r = false := ⟨rfl, rfl⟩

/-- Para 6.1(3): Practice Direction 1A (vulnerable parties and witnesses)
applies to every person referred to in para 6.1. -/
def pd1AApplies (_ : Reader) : Bool := true

/-! ## Para 7: licence conditions -/

/-- Para 7.1: before deciding whether to direct the licence conditions, the
court has regard to the Licence Conditions Policy Framework, where it orders
release on licence.

[QA pd77-para7-1] Para 7.1 calls the parties "the applicant" and "the
respondent"; under r 77.18 they are the claimant (the Secretary of State) and
the defendant (the prisoner). -/
def licenceConditionGuidance (releaseOrdered : Bool) : Option String :=
  if releaseOrdered then some "Licence Conditions Policy Framework" else none

/-- The order that para 7.1 describes is directed at the claimant, the
Secretary of State, and the licence is the prisoner's. -/
theorem parties_in_para7 :
    ReleaseReferrals.isParty .secretaryOfState = true ∧ ReleaseReferrals.isParty .prisoner = true :=
  ⟨rfl, rfl⟩

/-! ## Examples -/

/-- Para 1.4: for an English conviction, other evidence is enough only where
no certificate of conviction can be obtained. -/
example : ConvictionEvidence.otherEvidence.sufficient false true = false ∧
    ConvictionEvidence.otherEvidence.sufficient false false = true := ⟨rfl, rfl⟩

/-- Para 1.5: a French court's certificate with a certified English
translation is enough; the same certificate without one is not. -/
example : (ConvictionEvidence.foreignCertificate false (some true)).sufficient true true = true ∧
    (ConvictionEvidence.foreignCertificate false (some false)).sufficient true true = false :=
  ⟨rfl, rfl⟩

/-- Para 3.1 as written: a third party applying to discharge gives the
particulars of adverse effect and condition A or B, and no change of
circumstances. -/
example : required .thirdParty false =
    { changeOfCircumstances := false, protectionGrounds := false, thirdPartyEffect := false,
      adverselyAffected := true, conditionAOrB := true, notMoreOnerous := false } := rfl

end PD77
end CPR
