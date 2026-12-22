import CPR.Part25.Main

/-!
# Practice Direction 40F: Non-Disclosure Orders Information Scheme

Supplements CPR Part 40.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part40/practice-direction-40f-non-disclosure-injunctions-information-collection-scheme>,
page "Updated: Friday, 14 February 2020", as served on 18 December 2026.
The page heading is "NON-DISCLOSURE ORDERS INFORMATION SCHEME" and gives no
number; the number 40F is taken from the page address, the only place it
appears [QA pd40f-page]. Practice directions are not published on
legislation.gov.uk, so the justice.gov.uk page is the only published text.
The rules it refers to are read from legislation.gov.uk (SI 1998/3132, up to
date to 14 Dec 2026).

| Para | Subject                                                       | Status |
|------|---------------------------------------------------------------|--------|
| 1    | Purpose of the scheme                                         | structural |
| 2    | Scope: courts, applications, exclusions                       | formalised |
| 3    | Agreeing and recording the Form after the hearing             | formalised |
| 4    | Information in the Form                                       | formalised |
| 5    | Derogations from open justice                                 | formalised (linked to r 25.11) |
| 6    | Deemed permission to transmit to the Chief Statistician       | formalised |
| 7    | Direction against transmission; report to the Master of the Rolls | formalised |
| 8    | Sending the final Form                                        | formalised |

Counts: 7 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

The rules cited (rr 5.4C, 25.11, 39.2 and Part 21) say what the practice
direction says of them. r 25.11(2), in the Part 25 substituted from
6 April 2025 by S.I. 2025/106, requires an applicant to give a non-party
served with an injunction the material and a note of the hearing "unless
the court orders otherwise"; para 5(d) refers to such an order
(`derogation_d_displaces_r25_11`).
Points in the text and on the page:

* [QA pd40f-para2] Para 2 reads "private or confidential information., the
  continuation of such a non-disclosure order", with a full stop and a comma
  together in the middle of the sentence; para 7 reads "The Master of the
  Rolls is , following consultation".
* [QA pd40f-page] The page heading gives no practice direction number, and
  the Annex link shows two file sizes, "(PDF, 207 KB)" and "(PDF 0.03mb)".
-/

namespace CPR
namespace PD40F

/-! ## Para 2: scope -/

/-- The court considering the application. -/
inductive Court
  | highCourt
  | courtOfAppeal
  | other
  deriving DecidableEq, Repr

/-- Paras 2 and 4(b): the kinds of application or appeal within the
scheme. -/
inductive Hearing
  /-- 4(b)(i) an application for an interim non-disclosure order. -/
  | interim
  /-- 4(b)(ii) extension or variation of an interim order or undertaking
  (para 2: "the continuation of such a non-disclosure order"). -/
  | extensionOrVariation
  /-- 4(b)(iii) an application for a final order. -/
  | final
  /-- 4(b)(iv) an appeal against the grant or refusal of an order. -/
  | appeal
  deriving DecidableEq, Repr

/-- Para 2: the exclusions. -/
structure Exclusions where
  /-- The Family Procedure Rules 2010 apply. -/
  familyProcedureRules : Bool
  /-- The Court of Protection Rules 2017 apply. -/
  courtOfProtectionRules : Bool
  immigrationOrAsylum : Bool
  nationalSecurity : Bool
  /-- Part 21 (children and protected parties) applies. -/
  part21 : Bool
  deriving DecidableEq, Repr

def Exclusions.any (e : Exclusions) : Bool :=
  e.familyProcedureRules || e.courtOfProtectionRules || e.immigrationOrAsylum
    || e.nationalSecurity || e.part21

/-- Para 2: the scheme applies to an application to restrain publication of
private or confidential information in the High Court or Court of Appeal,
outside the excluded proceedings. -/
def schemeApplies (c : Court) (privateOrConfidential : Bool) (e : Exclusions) : Bool :=
  (c == .highCourt || c == .courtOfAppeal) && privateOrConfidential && !e.any

/-- A claim brought by a child through a litigation friend (Part 21) is
outside the scheme. -/
theorem part21_outside (c : Court) (p : Bool) (e : Exclusions) (h : e.part21 = true) :
    schemeApplies c p e = false := by
  simp [schemeApplies, Exclusions.any, h]

/-! ## Para 4: the Form -/

/-- Para 4(e), (f): the categories of defendant or notified third party. -/
inductive Publisher
  | newsMedia
  | socialMedia
  | searchEngine
  | individual
  | other (description : String)
  deriving DecidableEq, Repr

/-- Para 4: the information in the Privacy Injunctions Statistics Form. -/
structure Form where
  /-- (a) application number, parties and claim title (anonymised where
  appropriate). -/
  identifiers : Bool
  /-- (b) the kind of hearing. -/
  hearing : Option Hearing
  /-- (c) whether on notice, or without notice to the defendant or to an
  affected third party. -/
  noticeStated : Bool
  /-- (d) whether the parties consented. -/
  consentStated : Bool
  /-- (e) the kinds of defendant. -/
  defendantKinds : List Publisher
  /-- (f) the kinds of third party notified by the claimant. -/
  notifiedKinds : List Publisher
  /-- (g) whether derogations were sought; if so, what they were, whether
  granted, and whether by consent. -/
  derogationsStated : Bool
  deriving DecidableEq, Repr

/-- Para 4: every item is recorded.

Modelling choice: para 4(f) may be an empty list (no third party notified);
para 4(e) needs at least one defendant category. -/
def Form.complete (f : Form) : Bool :=
  f.identifiers && f.hearing.isSome && f.noticeStated && f.consentStated
    && !f.defendantKinds.isEmpty && f.derogationsStated

/-! ## Para 5: derogations from open justice -/

/-- Para 5: the listed derogations (the list is not exhaustive). -/
inductive Derogation
  /-- (a) hearing wholly or partly in private (r 39.2). -/
  | privateHearing
  /-- (b) names of parties not disclosed. -/
  | anonymity
  /-- (c) access to the court file restricted (r 5.4C or inherent
  jurisdiction). -/
  | fileAccess
  /-- (d) provision of documents to third parties restricted (r 25.11). -/
  | thirdPartyDocuments
  /-- (e) disclosure of the existence of the proceedings or order
  prohibited. -/
  | existenceSecret
  /-- Any other derogation. -/
  | other (description : String)
  deriving DecidableEq, Repr

/-- Para 5(d): an order restricting the provision of documents to a third
party is an order "otherwise" under r 25.11(2). Where it is made, the
applicant need not give the served non-party the material or a note of the
hearing. -/
theorem derogation_d_displaces_r25_11 (r : Part25.ThirdPartyRequest)
    (h : r.courtOrdersOtherwise = true) : r.mustComply = false := by
  simp [Part25.ThirdPartyRequest.mustComply, h]

/-- Without a para 5(d) derogation, a non-party served with the order who
did not attend and asks for the material must be given it (r 25.11(2)). -/
theorem without_derogation_d (r : Part25.ThirdPartyRequest) (h1 : r.servedWithOrder = true)
    (h2 : r.attendedHearing = false) (h3 : r.requestsMaterial = true)
    (h4 : r.courtOrdersOtherwise = false) : r.mustComply = true := by
  simp [Part25.ThirdPartyRequest.mustComply, h1, h2, h3, h4]

/-! ## Paras 3, 6, 7 and 8: what happens after the hearing -/

/-- What follows the hearing. -/
inductive Outcome
  /-- Paras 3 and 8: the legal representatives agree the Form, the claimant's
  representatives send it to the judge, the judge records the final version
  and sends it to the Chief Statistician. -/
  | formToChiefStatistician
  /-- Para 7: the judge directed against transmission; the judge reports the
  fact and the nature of any derogation to the Master of the Rolls, who may
  send information to the Chief Statistician after consulting the judge. -/
  | reportToMasterOfTheRolls
  /-- The scheme does not apply. -/
  | outsideScheme
  deriving DecidableEq, Repr

/-- Paras 3, 6 and 7. Para 6 deems every order within the scheme to permit a
court officer to transmit the information, unless the order expressly
directs otherwise. -/
def outcome (inScheme directionAgainst : Bool) : Outcome :=
  if !inScheme then .outsideScheme
  else if directionAgainst then .reportToMasterOfTheRolls
  else .formToChiefStatistician

/-- Para 6: permission to transmit is deemed; no express provision in the
order is needed. -/
theorem permission_deemed : outcome true false = .formToChiefStatistician := rfl

/-- Para 7: a direction against transmission does not take the order out of
the scheme; it changes the route to the Master of the Rolls. -/
theorem direction_reroutes : outcome true true = .reportToMasterOfTheRolls := rfl

/-! ## Examples -/

/-- An interim application in the High Court by an adult claimant against a
newspaper is within the scheme; the same application for a child claimant
is not (para 2). -/
example : schemeApplies .highCourt true ⟨false, false, false, false, false⟩ = true := by decide
example : schemeApplies .highCourt true ⟨false, false, false, false, true⟩ = false := by decide

/-- A County Court application is outside the scheme. -/
example : schemeApplies .other true ⟨false, false, false, false, false⟩ = false := by decide

/-- A Form recording an interim hearing without notice, against a newspaper,
with an anonymity order sought and granted, is complete. -/
example : Form.complete ⟨true, some .interim, true, true, [.newsMedia], [], true⟩ = true := by
  decide

end PD40F
end CPR
