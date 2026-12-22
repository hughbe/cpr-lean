import CPR.Part54.Main
import CPR.Part54.Procedure
import CPR.Part19.Main

/-!
# Practice Direction 54A: Judicial Review

Supplements CPR Part 54.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part54/pd_part54a>,
page "Updated: Saturday, 6 April 2024", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                       | Status |
|-----------|---------------------------------------------------------------|--------|
| 1.1       | Other sources to which attention is drawn                     | structural |
| 2.1       | The Administrative Court; Upper Tribunal classes; venue        | structural |
| 3.1       | When grounds arise for a quashing order (r 54.5(1)(b))         | formalised (linked to r 54.5) |
| 4.1       | Material facts and inquiries; exclusions and alternative remedies | formalised (as duties) |
| 4.2–4.3   | Statement of Facts and Grounds; 40 pages; applications in the claim form | formalised |
| 4.4       | Documents accompanying the claim form                         | formalised |
| 4.5       | The claim bundle                                              | formalised |
| 4.6       | Interested parties                                            | formalised (linked to r 54.1(2)(f)) |
| 4.7–4.8   | Human rights and devolution issues                            | formalised |
| 5.1–5.2   | Service by the parties; addresses for service                 | formalised |
| 6.1–6.2   | Acknowledgment of service; Summary Grounds, 30 pages          | formalised (linked to r 54.8(4)) |
| 7.1–7.2   | Reply: only if necessary, 5 pages                             | formalised (linked to r 54.8A) |
| 8.1–8.2   | Directions on permission; the Crown in Human Rights Act claims | structural |
| 8.3–8.5   | Permission decisions and hearings                             | formalised |
| 8.6–8.7   | Renewed applications; 30 minutes; agreed estimate within 7 days | formalised (linked to r 54.12) |
| 9.1       | Reasons for refusal or limited permission                     | formalised |
| 10.1–10.2 | Detailed Grounds: 40 pages; bundle                            | formalised |
| 11.1–11.3 | Candour, disclosure, oral evidence                            | formalised |
| 12.1–12.4 | Additional grounds                                            | formalised (linked to r 54.15) |
| 13.1–13.7 | Interveners                                                   | formalised (linked to rr 54.17, 54.18) |
| 14.1      | Transfer (r 30.5)                                             | structural |
| 15.1–15.7 | Skeleton arguments: contents, 25 pages, 21, 14 and 7 days      | formalised |
| 16.1–16.5 | Hearing bundle, core bundle, authorities bundle               | formalised |
| 17.1–17.4 | Agreed final orders                                           | formalised |
| 18.1–18.4 | Immigration cases challenging removal                         | formalised |
| 19.1      | Judicial review of Upper Tribunal permission refusals          | formalised (linked to r 54.7A) |

Counts: 22 formalised, 0 partial, 4 structural, 0 omitted.

## Source check

The rules cited (rr 6.10, 7.1A, 8.3(2), 8.5, 8.6(2), 10.5, 17.1, 17.2,
30.5, 54.1–54.20, Part 23) are read from legislation.gov.uk, up to date to
14 December 2026. Points in the text:

* [QA pd54a-contents] From r 54.10 onwards the contents table gives each
  heading the paragraph number of the heading before it in the body
  (r 54.10 as para 7.1, where the body has para 8.1, through to Section III
  as para 18.1, where the body has para 19.1). The table has no entry for
  the heading "Rule 54.8A – Reply to acknowledgment of service" (para 7),
  whose insertion moved the later paragraphs on by one (`contentsNumber`,
  `bodyNumber`).
* [QA pd54a-para4-6] Para 4.6(1) opens a bracket before "see rule 54.7(b)"
  and does not close it.
* [QA pd54a-para8-2] Para 8.2 refers to "rule 19.4A (parties to Human Rights
  Act claims) and paragraph 6 of Practice Direction 19A (giving notice to the
  Crown of claims for declarations of incompatibility)". Part 19 has no
  r 19.4A; notice to the Crown and joinder of the Crown are in r 19.5.
  Practice Direction 19A now deals only with derivative claims and has four
  paragraphs (`crownNoticeRule`).
* [QA pd54a-para15-7] Para 15.7(c) reads "an agreed a list of essential
  documents".
* [QA pd54a-para18-2] The note to para 18.2 says the address of the
  Government Legal Department "may be found in the Annex to Part 66 of these
  Rules". Part 66 has no annex; the list of solicitors published under s 17
  Crown Proceedings Act 1947 is annexed to Practice Direction 66, as
  para 5.2(b) of this practice direction says.

* [QA pd54a-slips] Paras 1.1 and 4.1(2) end without a full stop. Para 2.1(2)
  names the "Tribunals Courts and Enforcement Act 2007", without the comma
  in the Act's short title. Para 4.4(1)(a) ends with a full stop, where
  items (b) to (f) end with semicolons. Para 6.2(3) reads "the legal basis
  of defendant's response" (`Candour`, `ClaimDocuments`, `SummaryGrounds`).
* [QA pd54a-westlaw-links] On the page, 29 references to rules and Acts
  (from "Part 54" in para 1.1 to "Rule 54.7A" in para 19.1) are links to
  addresses at uk.westlaw.com, and not to the rule on justice.gov.uk or the
  Act on legislation.gov.uk. The page for Practice Direction 54C has eight
  such links.
* [QA pd54a-contents] The contents table also prints the heading "Rule
  54.10—Permission Given" and its sub-heading "Directions" as one title,
  and gives Sections II and III titles that differ from the headings in the
  body.

r 2.8 applies to periods in a practice direction (r 2.8(1)(b)). The periods
in paras 8.7, 15.5–15.7, 16.3 and 16.5 are all of 7 days or more, so every
day counts and "not less than n days before" leaves n clear days
(r 2.8(3)).
-/

namespace CPR
namespace PD54A

open Date Part02 Calendar

/-! ## Para 3.1: when the grounds arise for a quashing order -/

/-- Para 3.1: for a claim for a quashing order in respect of a judgment,
order or conviction, the grounds first arise on the date of that judgment,
order or conviction. Otherwise the date is a finding of fact, given here as
`otherwise`. -/
def groundsArose (quashingJudgment : Option Date) (otherwise : Date) : Date :=
  quashingJudgment.getD otherwise

/-- Para 3.1 with r 54.5(1)(b): in an ordinary claim to quash a judgment,
the claim form must be filed within 3 months of the judgment's date. -/
theorem quashing_deadline (c : Part54.Claim) (j : Date) (h : c.ordinary)
    (hk : c.kind = .general) (hg : c.groundsArose = groundsArose (some j) c.groundsArose) :
    c.deadline = (groundsArose (some j) c.groundsArose).addMonths 3 := by
  rw [Part54.Claim.deadline_general c h hk, ← hg]

/-! ## Page limits (paras 4.2(3), 6.2(4), 7.1(2), 10.1(2), 15.3) -/

/-- The documents to which the practice direction sets a page limit. -/
inductive LimitedDocument
  /-- 4.2(3): the Statement of Facts and Statement of Grounds together. -/
  | factsAndGrounds
  /-- 6.2(4): Summary Grounds with the acknowledgment of service. -/
  | summaryGrounds
  /-- 7.1(2): a Reply. -/
  | reply
  /-- 10.1(2): Detailed Grounds. -/
  | detailedGrounds
  /-- 15.3: a skeleton argument. -/
  | skeleton
  deriving DecidableEq, Repr

/-- The page limit for each document. -/
def pageLimit : LimitedDocument → Nat
  | .factsAndGrounds => 40
  | .summaryGrounds => 30
  | .reply => 5
  | .detailedGrounds => 40
  | .skeleton => 25

/-- A document is within its limit, or the court has given permission to
exceed it. -/
def withinPageLimit (d : LimitedDocument) (pages : Nat) (permission : Bool) : Bool :=
  decide (pages ≤ pageLimit d) || permission

/-- The defence's Summary Grounds have a lower limit than the claimant's
Statement of Facts and Grounds or the Detailed Grounds. -/
theorem summary_shorter :
    pageLimit .summaryGrounds < pageLimit .factsAndGrounds
      ∧ pageLimit .summaryGrounds < pageLimit .detailedGrounds := by decide

/-- A 41-page Statement of Facts and Grounds needs permission. -/
theorem forty_one_pages_need_permission : withinPageLimit .factsAndGrounds 41 false = false := rfl

/-! ## Paras 4.1–4.4: the claim form -/

/-- Para 4.1: duties on a claimant seeking permission, urgent consideration or
interim relief. -/
structure Candour where
  /-- 4.1(1): all material facts are set out. -/
  materialFacts : Bool
  /-- 4.1(1): proper and necessary inquiries were made. -/
  inquiriesMade : Bool
  /-- 4.1(2): any statutory exclusion of jurisdiction is referred to. -/
  exclusionsReferred : Bool
  /-- 4.1(2): any alternative appeal mechanism is referred to. -/
  alternativesReferred : Bool
  deriving DecidableEq, Repr

/-- Para 4.1(1) uses "must"; para 4.1(2) uses "should". -/
def Candour.mandatoryMet (c : Candour) : Bool := c.materialFacts && c.inquiriesMade

def Candour.fullyMet (c : Candour) : Bool :=
  c.mandatoryMet && c.exclusionsReferred && c.alternativesReferred

/-- Para 4.2: the Statement of Facts and Statement of Grounds. -/
structure FactsAndGrounds where
  /-- 4.2(1)(a): facts in numbered paragraphs. -/
  factsNumbered : Bool
  /-- 4.2(1)(b): each ground in a separate numbered paragraph. -/
  groundsSeparate : Bool
  /-- 4.2(1)(b): the provision or principle said to be breached. -/
  provisionIdentified : Bool
  /-- 4.2(1)(b): enough detail of the breach to identify the issues. -/
  sufficientDetail : Bool
  /-- 4.2(1)(b): the relief sought stated precisely. -/
  reliefStated : Bool
  /-- 4.2(3): the number of pages of both together. -/
  pages : Nat
  /-- 4.2(3): permission to exceed 40 pages. -/
  permissionToExceed : Bool
  deriving DecidableEq, Repr

def FactsAndGrounds.complies (s : FactsAndGrounds) : Bool :=
  s.factsNumbered && s.groundsSeparate && s.provisionIdentified && s.sufficientDetail
    && s.reliefStated && withinPageLimit .factsAndGrounds s.pages s.permissionToExceed

/-- Para 4.3: an application to extend the time limit for filing the claim
form, or for directions in the claim, should be included in the claim form or
contained in a document that accompanies it.

Modelling choice: para 4.3 reads "should be included in or contained in a
document that accompanies the Claim Form". It is read as allowing the
application to be in the Claim Form itself or in a document that accompanies
it; para 4.4(1)(b) refers to "any other application contained in the Claim
Form". On the other reading both "included in" and "contained in" govern "a
document that accompanies the Claim Form", and an application in the Claim
Form itself would not comply. -/
def applicationPlacedAsPara4_3 (inClaimForm inAccompanyingDocument : Bool) : Bool :=
  inClaimForm || inAccompanyingDocument

/-- Para 4.4(1): the documents accompanying the claim form. -/
structure ClaimDocuments where
  /-- (a) written evidence in support of the claim. -/
  evidence : Bool
  /-- (b) written evidence for any other application in the claim form. -/
  applicationEvidence : Bool
  /-- (c) a copy of any order sought to be quashed. -/
  orderCopy : Bool
  /-- Whether the claim concerns a court or tribunal decision. -/
  courtOrTribunalDecision : Bool
  /-- (d) an approved copy of the court's or tribunal's reasons. -/
  approvedReasons : Bool
  /-- (e) for another public authority, any record of the decision. -/
  decisionRecord : Bool
  /-- (f) documents relied on. -/
  documentsRelied : Bool
  /-- (g) relevant statutory material. -/
  statutoryMaterial : Bool
  /-- (h) a list of essential reading with page references. -/
  essentialReading : Bool
  deriving DecidableEq, Repr

/-- Para 4.4: the documents are complete. Item (d) applies to a decision of a
court or tribunal and item (e) to a decision of any other public authority. -/
def ClaimDocuments.complete (d : ClaimDocuments) : Bool :=
  d.evidence && d.applicationEvidence && d.orderCopy
    && (if d.courtOrTribunalDecision then d.approvedReasons else d.decisionRecord)
    && d.documentsRelied && d.statutoryMaterial && d.essentialReading

/-- Para 4.4(2): a claim form lacking some of the documents still complies
if the claimant says which are missing and why. -/
def documentsRequirementMet (d : ClaimDocuments) (missingExplained : Bool) : Bool :=
  d.complete || missingExplained

/-- Para 4.4 is the content of the r 54.6(2) requirement that the claim form
be accompanied by the documents required by Practice Direction 54A. -/
def withPD54ADocuments (c : Part54.ClaimFormContents) (d : ClaimDocuments)
    (missingExplained : Bool) : Part54.ClaimFormContents :=
  { c with pd54ADocuments := documentsRequirementMet d missingExplained }

/-- A claim form that leaves out documents and does not explain why does not
meet r 54.6. -/
theorem unexplained_gap_incomplete (c : Part54.ClaimFormContents) (d : ClaimDocuments)
    (h : d.complete = false) : ¬ (withPD54ADocuments c d false).complete := by
  rintro ⟨-, -, -, -, -, h6⟩
  simp [withPD54ADocuments, documentsRequirementMet, h] at h6

/-- Para 4.5: the claim bundle. -/
structure ClaimBundle where
  paginatedAndIndexed : Bool
  /-- Contains all the documents in paras 4.2 and 4.4. -/
  containsAll : Bool
  electronic : Bool
  /-- Lodged in hard copy (unless otherwise requested). -/
  hardCopy : Bool
  /-- For a Divisional Court, one hard copy set per judge. -/
  hardCopySets : Nat
  deriving DecidableEq, Repr

def ClaimBundle.complies (b : ClaimBundle) (divisionalJudges : Option Nat) : Bool :=
  b.paginatedAndIndexed && b.containsAll && b.electronic && b.hardCopy
    && (match divisionalJudges with
        | some n => decide (n ≤ b.hardCopySets)
        | none => true)

/-! ## Para 4.6: interested parties -/

/-- Para 4.6(2): where the claim relates to proceedings in a court or
tribunal, every other party to those proceedings is an interested party.
Elsewhere the r 54.1(2)(f) test applies.

[QA pd54a-para4-6] Para 4.6(1) leaves a bracket unclosed after "see rule
54.7(b)". -/
abbrev isInterestedParty (isClaimant isDefendant directlyAffected otherPartyBelow : Bool) : Prop :=
  Part54.isInterestedParty isClaimant isDefendant (directlyAffected || otherPartyBelow)

/-- A prosecutor in the criminal case under challenge is always an interested
party in a defendant's claim (para 4.6(2), its example). -/
theorem prosecution_interested (d : Bool) : isInterestedParty false false d true := by
  cases d <;> exact ⟨rfl, rfl, rfl⟩

/-! ## Paras 4.7–4.8: human rights and devolution issues -/

/-- Para 4.8(1): the statutes whose devolution issues are covered. -/
inductive DevolutionStatute
  /-- Sch 9 para 1 Government of Wales Act 2006. -/
  | wales2006
  /-- Sch 10 para 1 Northern Ireland Act 1998. -/
  | northernIreland1998
  /-- Sch 6 para 1 Scotland Act 1998. -/
  | scotland1998
  deriving DecidableEq, Repr

/-- Paras 4.7–4.8: the extra contents of the claim form. -/
structure SpecialIssues where
  /-- 4.7: an issue or remedy under the Human Rights Act 1998 is raised. -/
  humanRights : Bool
  /-- 4.7: the information required by PD 16 para 14.1 is given. -/
  pd16Information : Bool
  /-- 4.8(2): a devolution issue is raised. -/
  devolution : Bool
  /-- 4.8(2)(a): the wish to raise it and the provisions are identified. -/
  devolutionProvisions : Bool
  /-- 4.8(2)(b): a summary of the facts, circumstances and law. -/
  devolutionSummary : Bool
  deriving DecidableEq, Repr

def SpecialIssues.complete (s : SpecialIssues) : Bool :=
  (!s.humanRights || s.pd16Information)
    && (!s.devolution || (s.devolutionProvisions && s.devolutionSummary))

/-! ## Para 5: service -/

/-- Para 5.1: the documents the Administrative Court serves (under r 54.11 or
r 54.12(2)); everything else is served by the parties. -/
inductive CourtServes
  /-- r 54.11: the order giving or refusing permission and any directions. -/
  | permissionOrder
  /-- r 54.12(2): the reasons for a paper decision. -/
  | paperReasons
  deriving DecidableEq, Repr

/-- Para 5.2: the defendant or interested party, for the address for
service of the claim form. -/
inductive Respondent
  /-- (a) the Immigration and Asylum Chamber of the First-tier Tribunal. -/
  | firstTierIAC
  /-- (b) the Crown. -/
  | crown
  | other
  deriving DecidableEq, Repr

/-- Para 5.2: where the claim form is served. -/
inductive ServiceAddress
  /-- (a) the Customer Investigations Team, HMCTS, by post or email. -/
  | hmctsCustomerInvestigations
  /-- (b) the solicitor for the department in the s 17 Crown Proceedings
  Act 1947 list annexed to Practice Direction 66. -/
  | departmentSolicitor
  /-- Under Part 6. -/
  | part6
  deriving DecidableEq, Repr

/-- Para 5.2: the address for service of the claim form.

[QA pd54a-para18-2] The note to para 18.2 places the list of departmental
solicitors in "the Annex to Part 66 of these Rules"; it is annexed to
Practice Direction 66, as para 5.2(b) says. -/
def serviceAddress : Respondent → ServiceAddress
  | .firstTierIAC => .hmctsCustomerInvestigations
  | .crown => .departmentSolicitor
  | .other => .part6

/-! ## Paras 6–7: acknowledgment of service, Summary Grounds and Reply -/

/-- Para 6.2: Summary Grounds. -/
structure SummaryGrounds where
  /-- 6.2(2): relevant facts identified. -/
  facts : Bool
  /-- 6.2(2): material factual disputes identified. -/
  disputes : Bool
  /-- 6.2(2): the reasoning for the measure under challenge. -/
  reasoning : Bool
  /-- 6.2(2): reasons given why permission can be decided without that
  reasoning. -/
  reasonsForOmission : Bool
  /-- 6.2(3): the legal basis of the response. -/
  legalBasis : Bool
  pages : Nat
  permissionToExceed : Bool
  deriving DecidableEq, Repr

def SummaryGrounds.complies (s : SummaryGrounds) : Bool :=
  s.facts && s.disputes && (s.reasoning || s.reasonsForOmission) && s.legalBasis
    && withinPageLimit .summaryGrounds s.pages s.permissionToExceed

/-- Para 6.2(1): the requirements apply to the summary of grounds that
r 54.8(4)(a) requires where the defendant intends to contest the claim. -/
abbrev acknowledgmentComplies (a : Part54.Acknowledgment) (s : SummaryGrounds) : Prop :=
  a.contentsComplete ∧ (a.intendsToContest = true → s.complies = true)

/-- Para 7.1: a Reply should be filed only if necessary for the permission
decision, and is limited to 5 pages. -/
structure ReplyFacts where
  /-- 7.1(1): the Reply is needed for the permission decision (for example
  on an issue first raised in the acknowledgment of service). -/
  necessary : Bool
  pages : Nat
  permissionToExceed : Bool
  deriving DecidableEq, Repr

/-- Para 7.1 with r 54.8A(2): a Reply filed and served in time, necessary,
and within 5 pages. -/
abbrev replyProper (cal : Calendar) (r : Part54.Reply) (f : ReplyFacts) : Prop :=
  r.complies cal ∧ f.necessary = true ∧ withinPageLimit .reply f.pages f.permissionToExceed = true

/-- Para 7.2: an unnecessary Reply exposes the party to any order the court
considers appropriate, as to costs or otherwise. -/
def mayMakeOrderForUnnecessaryReply (f : ReplyFacts) : Bool := !f.necessary

/-! ## Para 8: directions and permission -/

/-- Para 8.2: the rule on notice to and joinder of the Crown in a Human
Rights Act claim.

[QA pd54a-para8-2] The page cites "rule 19.4A" and "paragraph 6 of
Practice Direction 19A". The provision is r 19.5, modelled in Part 19 as
`Part19.mayDeclareIncompatibility` (21 days' notice) and
`Part19.crownJoinedOnConsent`. -/
def crownNoticeRule : String := "19.5"

/-- r 19.5(1) allows a declaration of incompatibility only after 21 days'
notice to the Crown, or such other period of notice as the court directs.
Where the period is 21 days, notice given to the Crown on day `n` under a
para 8.2 direction allows a declaration on day `d` exactly when `d` is at
least 22 days after `n`. -/
theorem crown_notice_before_declaration (cal : Calendar) (n d : Date) :
    Part19.mayDeclareIncompatibility cal 21 (some n) d ↔ n.num + 22 ≤ d.num :=
  Part19.declaration_21_days cal n d

/-- Paras 8.4–8.5: a defendant or interested party need not attend a
permission hearing unless directed, and a claimant will not generally pay
the costs of one who attends. -/
def mustAttendPermissionHearing (courtDirects : Bool) : Bool := courtDirects

/-- Para 8.6: the request to reconsider (r 54.12(3)). -/
structure RenewalRequest where
  succinct : Bool
  /-- The grounds relied on are identified. -/
  groundsIdentified : Bool
  /-- The paper judge's reasons are addressed. -/
  reasonsAddressed : Bool
  /-- Para 8.7: a longer listing than 30 minutes is asked for in the
  application. -/
  longerListingSought : Bool
  deriving DecidableEq, Repr

def RenewalRequest.complies (r : RenewalRequest) : Bool :=
  r.succinct && r.groundsIdentified && r.reasonsAddressed

/-- Para 8.7: the standard time estimate, in minutes, including judgment. -/
def standardRenewalEstimate : Nat := 30

/-- Para 8.7: the listing sought: 30 minutes unless the application asks for
more. -/
def renewalListing (r : RenewalRequest) (requested : Nat) : Nat :=
  if r.longerListingSought then requested else standardRenewalEstimate

/-- Para 8.7: the parties tell the court the agreed estimate within 7 days
after the renewal application was filed. -/
abbrev estimateInTime (cal : Calendar) (filed told : Date) : Prop :=
  withinDaysAfter cal 7 filed told

/-- A valid renewal under r 54.12 together with the para 8.7 estimate. -/
abbrev renewalComplies (cal : Calendar) (o : Part54.PaperOutcome) (filed told : Date)
    (r : RenewalRequest) : Prop :=
  o.validRenewal cal filed ∧ r.complies = true ∧ estimateInTime cal filed told

/-- From service of the paper reasons to the agreed time estimate is at most
14 days (7 days to renew under r 54.12(4), then 7 days under para 8.7). -/
theorem estimate_within_14_days (cal : Calendar) (o : Part54.PaperOutcome) (filed told : Date)
    (r : RenewalRequest) (h : renewalComplies cal o filed told r) :
    told.num ≤ o.reasonsServed.num + 14 := by
  obtain ⟨⟨-, h1⟩, -, h2⟩ := h
  have h1' := (withinDaysAfter_long cal (by decide : 5 < 7) _ _).mp h1
  have h2' := (withinDaysAfter_long cal (by decide : 5 < 7) _ _).mp h2
  omega

/-- Para 9.1: an order refusing permission, or giving it on conditions or on
some grounds only, sets out or is accompanied by reasons. -/
def reasonsRequired (d : Option Part54.PaperDecision) : Bool := d.isSome

/-! ## Para 10: Detailed Grounds -/

/-- Para 10.1: the Detailed Grounds of a party who already filed Summary
Grounds. -/
structure DetailedGrounds where
  /-- 10.1(1): the party tells the court and other parties that the Summary
  Grounds stand as the Detailed Grounds. -/
  summaryStands : Bool
  pages : Nat
  permissionToExceed : Bool
  /-- 10.1(3): the party relies on evidence or documents not yet filed. -/
  newMaterial : Bool
  /-- 10.1(3), 10.2: a paginated and indexed bundle, electronic and hard copy,
  filed and served with the grounds. -/
  bundle : Bool
  deriving DecidableEq, Repr

def DetailedGrounds.complies (d : DetailedGrounds) : Bool :=
  (d.summaryStands || withinPageLimit .detailedGrounds d.pages d.permissionToExceed)
    && (!d.newMaterial || d.bundle)

/-! ## Paras 11–13: evidence, additional grounds and interveners -/

/-- Para 11.1: in accordance with the duty of candour, the defendant should
identify, in its Detailed Grounds or evidence, any relevant facts and the
reasoning underlying the measure for which permission has been granted. -/
structure DefendantCandour where
  /-- The relevant facts are identified. -/
  factsIdentified : Bool
  /-- The reasoning underlying the measure is identified. -/
  reasoningIdentified : Bool
  deriving DecidableEq, Repr

def DefendantCandour.met (c : DefendantCandour) : Bool :=
  c.factsIdentified && c.reasoningIdentified

/-- Para 11.3: an application to adduce oral evidence or cross-examine. -/
structure OralEvidenceApplication where
  prompt : Bool
  underPart23 : Bool
  /-- Explains why the evidence is necessary for the fair determination of
  the claim. -/
  necessityExplained : Bool
  deriving DecidableEq, Repr

def OralEvidenceApplication.complies (a : OralEvidenceApplication) : Bool :=
  a.prompt && a.underPart23 && a.necessityExplained

/-- Para 11.2: disclosure is not required unless the court orders it. -/
def disclosureRequired (courtOrders : Bool) : Bool := courtOrders

/-- Paras 12.1–12.3: an application to rely on additional grounds. -/
structure AdditionalGroundsApplication where
  underPart23 : Bool
  prompt : Bool
  /-- 12.2: a draft of the amended grounds. -/
  draft : Bool
  /-- 12.2: evidence explaining the need and any delay. -/
  evidence : Bool
  /-- 12.3: served on the defendant and every interested party named. -/
  served : Bool
  deriving DecidableEq, Repr

def AdditionalGroundsApplication.complies (a : AdditionalGroundsApplication) : Bool :=
  a.underPart23 && a.prompt && a.draft && a.evidence && a.served

/-- Para 12.1 with r 54.15: a claimant may rely on a ground without the
court's permission only if permission to proceed was given on it. -/
theorem new_ground_needs_permission (permittedGround : Bool)
    (h : Part54.mayRelyOnGround permittedGround false) : permittedGround = true := by
  rcases h with h | h
  · exact h
  · cases h

/-- A ground on which permission to proceed was not given, and for which the
court has not given permission under r 54.15, may not be relied on. -/
theorem additional_ground_without_permission : ¬ Part54.mayRelyOnGround false false := by
  decide

/-- Para 13: an application to intervene under r 54.17. -/
structure InterventionApplication where
  request : Part54.ThirdPartyRequest
  underPart23 : Bool
  prompt : Bool
  /-- 13.3: served on all parties. -/
  servedOnAll : Bool
  /-- 13.4(1): who the applicant is, and why and how it wants to take part. -/
  explainsInterest : Bool
  /-- 13.4(2): for representations, a summary of them. -/
  summaryOfRepresentations : Bool
  /-- 13.4(3): for evidence, a copy and its relevance. -/
  evidenceWithRelevance : Bool
  /-- 13.5: a costs order departing from s 87 Criminal Justice and Courts
  Act 2015 is sought. -/
  seeksCostsDeparture : Bool
  /-- 13.5: the order sought and its grounds. -/
  costsOrderAndGrounds : Bool
  deriving DecidableEq, Repr

def InterventionApplication.complies (a : InterventionApplication) : Bool :=
  a.underPart23 && a.prompt && a.servedOnAll && a.explainsInterest
    && (match a.request with
        | .makeRepresentations => a.summaryOfRepresentations
        | .fileEvidence => a.evidenceWithRelevance)
    && (!a.seeksCostsDeparture || a.costsOrderAndGrounds)

/-- Para 13.7: the court may decide an intervention application without a
hearing where all the parties consent, the same test as r 54.18. -/
abbrev interventionWithoutHearing (partiesConsent : List Bool) : Prop :=
  Part54.mayDecideWithoutHearing partiesConsent

/-! ## Para 15: skeleton arguments -/

/-- Para 15.2: the form of a skeleton argument. -/
structure Skeleton where
  concise : Bool
  numberedParagraphs : Bool
  crossReferenced : Bool
  selfContained : Bool
  noExtensiveQuotation : Bool
  /-- 15.2(2): for each authority, the proposition and the passages. -/
  authoritiesExplained : Bool
  pages : Nat
  permissionToExceed : Bool
  deriving DecidableEq, Repr

/-- Para 15.4: a skeleton that does not comply may be returned and not
re-filed until it does. -/
def Skeleton.complies (s : Skeleton) : Bool :=
  s.concise && s.numberedParagraphs && s.crossReferenced && s.selfContained
    && s.noExtensiveQuotation && s.authoritiesExplained
    && withinPageLimit .skeleton s.pages s.permissionToExceed

/-- The steps before the hearing, with their periods in days.

[QA pd54a-para15-7] Para 15.7(c) reads "an agreed a list of essential
documents". -/
inductive PreHearingStep
  /-- 15.5: the claimant's skeleton argument. -/
  | claimantSkeleton
  /-- 15.6: the skeletons of the defendant and others making
  representations. -/
  | otherSkeletons
  /-- 15.7: agreed list of issues, chronology and essential reading list. -/
  | agreedDocuments
  /-- 16.3: the hearing bundle and any core bundle. -/
  | hearingBundle
  /-- 16.5: the authorities bundle. -/
  | authoritiesBundle
  deriving DecidableEq, Repr

/-- Paras 15.5–15.7, 16.3 and 16.5: "not less than n days before the date of
the hearing (or the warned date)". -/
def daysBefore : PreHearingStep → Nat
  | .claimantSkeleton => 21
  | .otherSkeletons => 14
  | .agreedDocuments => 7
  | .hearingBundle => 21
  | .authoritiesBundle => 7

/-- A step taken on `d` is in time for a hearing (or warned date) on `h`. -/
abbrev stepInTime (cal : Calendar) (s : PreHearingStep) (h d : Date) : Prop :=
  atLeastDaysBefore cal (daysBefore s) h d

/-- The last day for a step. -/
def stepLastDay (cal : Calendar) (s : PreHearingStep) (h : Date) : Option Date :=
  lastDayBefore cal (daysBefore s) h

/-- Every period here is more than 5 days, so a step is in time exactly when
taken at least n + 1 calendar days before the hearing. -/
theorem stepInTime_iff (cal : Calendar) (s : PreHearingStep) (h d : Date) :
    stepInTime cal s h d ↔ d.num + daysBefore s + 1 ≤ h.num := by
  have : 5 < daysBefore s := by cases s <;> decide
  exact atLeastDaysBefore_long cal this h d

/-- The claimant's skeleton is always due at least a week before the other
skeletons. -/
theorem claimant_skeleton_first (cal : Calendar) (h d : Date)
    (hd : stepInTime cal .claimantSkeleton h d) : stepInTime cal .otherSkeletons h (d + 7) := by
  rw [stepInTime_iff] at hd ⊢
  show d.num + 7 + 14 + 1 ≤ h.num
  simp [daysBefore] at hd; omega

/-! ## Para 16: bundles -/

/-- Para 16.1: a core bundle is required where the hearing bundle exceeds 400
pages. -/
def coreBundleRequired (hearingBundlePages : Nat) : Bool := decide (400 < hearingBundlePages)

theorem four_hundred_no_core : coreBundleRequired 400 = false := rfl
theorem four_hundred_one_core : coreBundleRequired 401 = true := rfl

/-- Para 16.1: the core bundle's minimum contents. -/
structure CoreBundle where
  paginatedAndIndexed : Bool
  pleadings : Bool
  /-- A copy of the decision or measure under challenge. -/
  decision : Bool
  deriving DecidableEq, Repr

def CoreBundle.complete (b : CoreBundle) : Bool := b.paginatedAndIndexed && b.pleadings && b.decision

/-! ## Para 17: agreed final orders -/

/-- Para 17.1 and 17.4: what is filed when the parties agree a final order. -/
structure AgreedOrderFiling where
  /-- Whether the agreement is as to costs only (17.4). -/
  costsOnly : Bool
  /-- Number of copies of the proposed order filed (17.1: 3). -/
  copies : Nat
  /-- 17.1: the agreed statement of the matters relied on. -/
  statement : Bool
  /-- 17.1: copies of authorities or statutory provisions relied on. -/
  authorities : Bool
  /-- Signed by all parties (17.1 order and statement; 17.4 document). -/
  signedByAll : Bool
  deriving DecidableEq, Repr

def AgreedOrderFiling.complies (f : AgreedOrderFiling) : Bool :=
  if f.costsOnly then f.signedByAll
  else decide (3 ≤ f.copies) && f.statement && f.authorities && f.signedByAll

/-- Paras 17.2–17.3: the outcome: the order if the court is satisfied,
otherwise a hearing date. -/
inductive AgreedOrderOutcome
  | orderMade
  | hearingFixed
  deriving DecidableEq, Repr

def agreedOrderOutcome (satisfied : Bool) : AgreedOrderOutcome :=
  if satisfied then .orderMade else .hearingFixed

/-! ## Section II: removal cases (para 18) -/

/-- Para 18.1: Section II applies where a person served with removal
directions and told that the section applies applies for permission before
removal takes effect. -/
def section2Applies (servedAndNotified appliedBeforeRemoval : Bool) : Bool :=
  servedAndNotified && appliedBeforeRemoval

/-- Para 18.2(1): the claim form in a removal case. -/
structure RemovalClaimForm where
  /-- (a) indicates on its face that Section II applies. -/
  indicatesSection : Bool
  /-- (b)(i)–(ii) removal directions, decision and documents served with them. -/
  removalDocuments : Bool
  /-- (c) the grounds. -/
  grounds : Bool
  /-- (d) the Home Office reference number. -/
  homeOfficeReference : Bool
  /-- Reasons for not complying with (b), (c) or (d). -/
  reasonsForGaps : Bool
  deriving DecidableEq, Repr

def RemovalClaimForm.complies (f : RemovalClaimForm) : Bool :=
  f.indicatesSection && ((f.removalDocuments && f.grounds && f.homeOfficeReference) || f.reasonsForGaps)

/-- Para 18.3: a claim form issued with reasons for missing items is referred
to a judge as soon as practicable, and the parties are told. -/
def referredToJudge (f : RemovalClaimForm) (issued : Bool) : Bool :=
  issued && !(f.removalDocuments && f.grounds && f.homeOfficeReference) && f.reasonsForGaps

/-- Para 18.2(2): immediately upon issue the claimant must send copies of the
issued claim form and accompanying documents to the address specified by
UKVI. No copies fall to be sent before the claim is issued. -/
def copiesDutyMet (issued copiesSentToUKVI : Bool) : Bool := !issued || copiesSentToUKVI

/-- Para 18.4: where the court refuses permission and decides that the
application is clearly without merit, the order refusing permission includes
that decision. -/
def orderIncludesClearlyWithoutMerit (permissionRefused clearlyWithoutMerit : Bool) : Bool :=
  permissionRefused && clearlyWithoutMerit

/-! ## Section III: Upper Tribunal refusals (para 19) -/

/-- Para 19.1: the claim form states that it is made under r 54.7A, which of
the r 54.7A(1)(a)–(c) categories applies, and the grounds. -/
structure CartClaimForm where
  statesRule54_7A : Bool
  category : Part54.CartQuestion
  grounds : Bool
  deriving DecidableEq, Repr

/-- Para 19.1: a claim form complies only if it names one of the three
categories in r 54.7A(1). -/
def CartClaimForm.complies (f : CartClaimForm) : Bool :=
  f.statesRule54_7A && f.category != .other && f.grounds

/-- A claim form that complies with para 19.1 describes an application that
r 54.7A(1) allows. -/
theorem cart_form_allowed (f : CartClaimForm) (a : Part54.CartApplication)
    (hq : a.question = f.category) (h : f.complies = true) : a.mayBeMade := by
  right
  intro h'
  simp [CartClaimForm.complies, ← hq, h'] at h

/-! ## The contents table -/

/-- [QA pd54a-contents] The paragraph number the contents table gives to
each heading from r 54.10 onwards, in order. -/
def contentsNumber : List Nat := [7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18]

/-- The paragraph number of the same headings in the body. -/
def bodyNumber : List Nat := [8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19]

theorem contents_off_by_one :
    bodyNumber = contentsNumber.map (· + 1) := by decide

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Paras 15.5–16.5 for a hearing on Tuesday 4 May 2027: the claimant's
skeleton and the hearing bundle by Monday 12 April, other skeletons by Monday
19 April, and the agreed documents and authorities bundle by Monday 26 April
2027. -/
example : stepLastDay ew .claimantSkeleton (ymd 2027 5 4) = some (ymd 2027 4 12) := by decide
example : stepLastDay ew .otherSkeletons (ymd 2027 5 4) = some (ymd 2027 4 19) := by decide
example : stepLastDay ew .authoritiesBundle (ymd 2027 5 4) = some (ymd 2027 4 26) := by decide
example : stepInTime ew .hearingBundle (ymd 2027 5 4) (ymd 2027 4 12) := by decide
example : ¬ stepInTime ew .hearingBundle (ymd 2027 5 4) (ymd 2027 4 13) := by decide

/-- Para 8.7: a renewal filed on Wednesday 24 March 2027 needs the agreed
time estimate by Wednesday 31 March; Easter does not extend a 7-day
period. -/
example : estimateInTime ew (ymd 2027 3 24) (ymd 2027 3 31) := by decide
example : ¬ estimateInTime ew (ymd 2027 3 24) (ymd 2027 4 1) := by decide

/-- Para 3.1 with r 54.5(1)(b): to quash an order made on 30 November 2027,
the claim form is due by 29 February 2028, the corresponding date 3 months
later in a leap year. -/
example : (groundsArose (some (ymd 2027 11 30)) (ymd 2027 1 1)).addMonths 3 = ymd 2028 2 29 := by
  decide

end PD54A
end CPR
