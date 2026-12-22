import CPR.Part54.Procedure
import CPR.Part54.PlanningAndEnvironmental
import CPR.Part08.Main

/-!
# Practice Direction 54D: Planning Court claims and appeals to the Planning Court

Supplements CPR Part 54 (Section II, rr 54.21–54.24, and r 54.24 in
particular, which leaves further provision to this practice direction).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part54/practice-direction-54e-planning-court-claims>,
page "Updated: Saturday, 6 April 2024", as served on 18 December 2026. The
page's heading and title number the practice direction 54D; its URL says
"54e". The number in the heading is used here [QA pd54d-url]. Practice
directions are not published on legislation.gov.uk, so the justice.gov.uk
page is the only published text. The rules it refers to are read from
legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

The practice direction is split into two files, each type-checking on its
own: `CPR/PD/PD54D/Main.lean` (this file: Sections I–IV) and
`CPR/PD/PD54D/QuashAndAppeals.lean` (Sections V–VI, and `AppealRoute`
for the appeals in para 1.3).

| Para      | Subject                                                        | Status |
|-----------|----------------------------------------------------------------|--------|
| 1.1–1.4   | Scope; "planning statutory review", "appeal to the Planning Court", NSIP challenge | formalised |
| 2.1–2.2   | Issue in the Administrative Court Office; marking the form     | formalised |
| 3.1–3.3   | Categorisation as "significant"; representations               | formalised (3.1 as a discretion) |
| 3.4       | Target timescales for significant claims                       | formalised |
| 3.5–3.6   | Case management; expedition                                    | structural |
| 3.7–3.9   | NSIP challenges: oral permission hearing, 3-day service, 28 days for detailed grounds | formalised |
| 4.1–4.2   | Part 8 procedure; filing within the statutory time             | formalised |
| 4.3–4.7   | Claim form contents, documents, bundle                         | formalised |
| 4.8–4.11  | Service of the claim form                                      | formalised |
| 4.12–4.18 | Acknowledgment of service                                      | formalised |
| 4.19–4.20 | Reply                                                          | formalised |
| 4.21–4.22 | Failure to acknowledge service                                 | formalised |
| 4.23–4.30 | Permission decided without a hearing; reconsideration          | formalised (linked to r 54.12) |
| 4.31–4.32 | Permission hearing: attendance and costs                       | structural |
| 4.33–4.36 | Directions, service of the order, no set-aside                 | formalised |
| 4.37–4.39 | Detailed grounds within 35 days                                | formalised (linked to r 54.14) |
| 4.40–4.41 | Additional grounds: 7 clear days' notice; permission           | formalised |
| 4.42–4.44 | Evidence; disclosure                                           | formalised |
| 4.45–4.49 | Skeleton arguments (21 and 14 working days); hearing bundle    | formalised |
| 4.50–4.54 | Decision without a hearing; agreed final order                 | formalised |
| 5.1–5.10  | Applications to quash certain orders and schemes               | formalised |
| 6.1–6.11  | Appeals to the Planning Court: permission, service, hearing    | formalised |
| 6.12–6.15 | Divisional Court; remittal; stop notices                       | structural |
| 6.16      | Appeals treated as statutory review for Aarhus costs           | formalised (linked to r 46.24(3)) |

Counts: 21 formalised, 0 partial, 3 structural, 0 omitted.

## Source check

The rules the practice direction cites (rr 8.2–8.6, 10.3(2), 10.5, 23.12,
54.8A, 54.12, 54.14, Part 15, Part 25) are read from the Part files and
legislation.gov.uk to 14 December 2026. Points in the text:

* [QA pd54d-para1-4] Para 1.4 names "the Pl.anning Act 2008", with a stray
  full stop inside "Planning", and has no full stop at its end.
* [QA pd54d-para3-7b] Para 3.7B says the target "is three weeks of the
  expiry"; para 3.4(a), on the same subject, says "within three weeks of the
  expiry". `nsipPermissionTarget` reads it as "within".
* [QA pd54d-para4-3] Para 4.3(a) requires the name and address of any person
  the claimant considers "must be served in accordance with paragraph 4.1".
  Para 4.1 applies Part 8; service is in para 4.8, which para 4.16(a)(ii)
  cites for the same purpose (`ClaimFormExtras`).
* [QA pd54d-para4-9] Para 4.9 defines "the appropriate Minister or
  government department" as "the Minister of the Crown of the government
  department"; para 5.4, defining the same phrase, says "or".
* [QA pd54d-para4-19] Paras 4.19–4.20 sit in Section IV (planning statutory
  review) under the heading "Rule 54.8A—Reply to Acknowledgement of
  Service", and speak of "the court's decision to grant permission to apply
  for judicial review". r 54.8A is in Section I of Part 54 and applies to
  claims for judicial review; a planning statutory review is a Part 8 claim
  (para 4.1) in which para 4.39(b) disapplies r 8.5(5)–(6), on further
  written evidence in reply (`Reply`).
* [QA pd54d-para4-25-26] Para 4.25 says the court serves its reasons with
  the order "in accordance with paragraph 4.33"; service of the order is in
  para 4.35. Para 4.26 says "Subject to paragraph 4.28, the claimant may not
  appeal"; para 4.28 is about notice of the hearing, and the exception
  corresponding to r 54.12(3) ("Subject to paragraph (7)") is para 4.30
  (`appealBarredAsPrinted`, `appealBarred`, `readings_differ_on_twm`).
* [QA pd54d-para4-27] The page numbers the paragraph after 4.26 as
  "4.27A", and the paragraph then begins "request under paragraph 4.26":
  the "A" of "A request" has been joined to the paragraph number.
* [QA pd54d-para4-47] Para 4.47(e) has one more closing bracket than
  opening brackets.
* [QA pd54d-para5-3] The table in para 5.3 refers to a scheme or order "to
  which Section 2 of the Highways Act 1980 applies". Section 2 of that Act
  is about the highway authority for a road that ceases to be a trunk road;
  Schedule 2 ("Validity and date of operation of certain schemes and
  orders") is the provision under which such schemes and orders are
  challenged in the High Court (`QuashRecipient.highwaysScheme` in
  `QuashAndAppeals.lean`).
* [QA pd54d-para5-3-lca1961] The same table has a row for "any decision or
  order, or any action on the part of a Minister of the Crown to which
  section 21 of the Land Compensation Act 1961 applies". Section 21 was
  repealed on 6 April 2012 by the Localism Act 2011, ss 232(5) and 240(2)
  and Sch 25 Pt 34 (`QuashRecipient.landCompensation` in
  `QuashAndAppeals.lean`).
* [QA pd54d-para5-6] Para 5.6 says "Evidence at the hearing of an
  application under this paragraph is by witness statement". Para 5.6
  provides for no application. Para 5.1(1) says "This section applies", and
  para 5.10(b) applies "paragraphs 5.1(2), 5.2 and 5.6 to 5.9" as separate
  paragraphs (`QuashTimetable` in `QuashAndAppeals.lean`).
* [QA pd54d-para6-16] Para 6.16 applies "rules 45.41 to 45.44" (the Aarhus
  costs rules before 1 October 2023). Since S.I. 2023/572 those rules are
  rr 46.24–46.28, and rr 45.41–45.44 now deal with the RTA Small Claims
  Protocol and fast track fixed costs. Para 6.16 also treats an appeal
  under s 289(2) TCPA 1990 as a review under statute; r 46.24(3) does so only
  for appeals under s 289(1) TCPA 1990 and s 65(1) PLBCA 1990
  (`s289_2_outside_r46_24` in `QuashAndAppeals.lean`).
* [QA pd54d-contents] The contents table differs from the body headings:
  Section II "How to start a planning application" (body "planning court
  claim"), "Bundle of documents at permission" (body "at permission
  stage"), "Permission decision without any hearing" (body "without a
  hearing"), "Bundle of documents" for para 4.48 (body "at hearing stage")
  and Section V "Application to quash" (body "Applications"). The contents
  table also spells "Acknowledgement of service" (para 4.12) and "Failure to
  file the acknowledgement of service" (para 4.21), where the body headings
  have "Acknowledgment" and "acknowledgment".

r 2.8 applies to periods in a practice direction (r 2.8(1)(b)). The 3 days
of para 3.7A and the 2 days of paras 4.28 and 6.7 are periods of 5 days or
less, so Saturdays, Sundays, bank holidays, Christmas Day and Good Friday do
not count (r 2.8(4)). Paras 4.45–4.46 count "working days", read here as
business days (r 6.2(b)).
-/

namespace CPR
namespace PD54D

open Date Part02 Calendar

/-! ## Para 1: scope and definitions -/

/-- Para 1.2: the statutory provisions under which a claim is a "planning
statutory review". -/
inductive PSRProvision
  /-- (a) s 287 Town and Country Planning Act 1990. -/
  | tcpa287
  /-- (b) s 288 Town and Country Planning Act 1990. -/
  | tcpa288
  /-- (c) s 63 Planning (Listed Buildings and Conservation Areas) Act 1990. -/
  | plbca63
  /-- (d) s 22 Planning (Hazardous Substances) Act 1990. -/
  | phsa22
  /-- (e) s 113 Planning and Compulsory Purchase Act 2004. -/
  | pcpa113
  deriving DecidableEq, Repr

/-- Para 1.4: a "nationally significant infrastructure project challenge" is
a claim brought within s 13 or s 118 Planning Act 2008. -/
inductive NSIPSection
  | pa2008s13
  | pa2008s118
  deriving DecidableEq, Repr

/-- Para 1.1 with r 54.21: the practice direction applies to Planning Court
claims (`Part54.Planning.Claim.isPlanningCourtClaim`) and to appeals to the
Planning Court. -/
abbrev applies (c : Option Part54.Planning.Claim) (isAppeal : Bool) : Prop :=
  isAppeal = true ∨ ∃ cl, c = some cl ∧ cl.isPlanningCourtClaim

/-! ## Para 2: starting the claim -/

/-- Para 2.1–2.2: how a Planning Court claim is started. -/
structure Start where
  /-- 2.1: issued or lodged in the Administrative Court Office of the High
  Court in accordance with PD 54C. -/
  inAdministrativeCourtOffice : Bool
  /-- 2.2: the form is marked "Planning Court". -/
  markedPlanningCourt : Bool
  deriving DecidableEq, Repr

def Start.proper (s : Start) : Bool := s.inAdministrativeCourtOffice && s.markedPlanningCourt

/-! ## Para 3: categorisation and target timescales -/

/-- Para 3.2: the kinds of claim that significant claims include. The list
is not exhaustive ("include"). -/
structure Significance where
  /-- (a) developments with significant economic impact locally or beyond. -/
  economicImpact : Bool
  /-- (b) important points of law. -/
  importantLaw : Bool
  /-- (c) significant public interest. -/
  publicInterest : Bool
  /-- (d) technical material best handled by experienced judges. -/
  technicalMaterial : Bool
  /-- (e) a nationally significant infrastructure project challenge. -/
  nsip : Bool
  deriving DecidableEq, Repr

/-- Para 3.2: the claim falls within one of the listed kinds. -/
def Significance.listed (s : Significance) : Bool :=
  s.economicImpact || s.importantLaw || s.publicInterest || s.technicalMaterial || s.nsip

/-- Para 3.1: the Planning Liaison Judge may categorise a claim as
significant.

Modelling choice: since the list in para 3.2 is inclusive, the power exists
for every Planning Court claim; `Significance.listed` records whether the
claim is one of the listed kinds. -/
abbrev mayCategorise (c : Part54.Planning.Claim) : Prop := c.isPlanningCourtClaim

/-- Para 3.3: representations on categorisation are made in writing, on
issuing the claim (claimant) or on lodging the acknowledgment of service
(other parties). -/
inductive RepresentationTime
  | onIssue
  | withAcknowledgment
  deriving DecidableEq, Repr

def representationTime (isClaimant : Bool) : RepresentationTime :=
  if isClaimant then .onIssue else .withAcknowledgment

/-- Para 3.4: the steps that have target timescales in significant claims. -/
inductive Target
  /-- (a) determination of a permission application (judicial review or
  planning statutory review): within 3 weeks of the expiry of the time for
  filing the acknowledgment of service. -/
  | permissionOnPapers
  /-- (b) oral renewal: within one month of receipt of the request. -/
  | oralRenewal
  /-- (c) permission under s 289 TCPA 1990: within one month of issue. -/
  | s289Permission
  /-- (d) planning statutory review heard within six months of issue. -/
  | psrHearing
  /-- (e) judicial review heard within ten weeks of the expiry of the period
  for detailed grounds under r 54.14. -/
  | jrHearing
  deriving DecidableEq, Repr

/-- Para 3.4: the last day of the target period, counted from the event
named for each step.

Modelling choice: "within N weeks of" an event ends on the day N weeks
later, and "within N months of" on the corresponding date N months later
(`Date.addMonths`). The targets are aims to be prepared for, "subject to the
overriding objective", not time limits. -/
def targetDay : Target → Date → Date
  | .permissionOnPapers, d => d + 21
  | .oralRenewal, d => d.addMonths 1
  | .s289Permission, d => d.addMonths 1
  | .psrHearing, d => d.addMonths 6
  | .jrHearing, d => d + 70

/-- Para 3.4(e) with r 54.14(1): detailed grounds are due 35 days after
service of the order giving permission, so the target hearing date is 105
days after that service. -/
theorem jr_target_from_permission (served : Date) :
    targetDay .jrHearing (served + 35) = served + 105 := by
  simp only [targetDay]
  show Date.addDays (Date.addDays served 35) 70 = Date.addDays served 105
  simp [Date.addDays]

/-! ### Paras 3.7–3.9: nationally significant infrastructure project challenges -/

/-- Para 3.7: in an NSIP challenge "any disputed question of permission" is
considered "at an oral permission hearing only". The paragraph does not
reach a question of permission that is not disputed, or a claim that is not
an NSIP challenge; for those para 4.23 or r 54.12 allows a decision without
a hearing. -/
def permissionOnPapersAllowed (nsip disputed : Bool) : Bool := !(nsip && disputed)

/-- Para 3.7: a disputed question of permission in an NSIP challenge is
never decided without a hearing. -/
theorem nsip_disputed_permission_oral : permissionOnPapersAllowed true true = false := rfl

/-- Para 3.7A: the service steps in an NSIP challenge where permission is
sought. -/
structure NSIPService where
  issued : Date
  claimFormServed : Date
  aosFiled : Date
  aosServed : Date
  replyFiled : Option Date
  replyServed : Option Date
  deriving DecidableEq, Repr

/-- Para 3.7A: (a) the claim form is served within 3 days after issue;
(b) the acknowledgment is served not later than 3 days after it is filed;
(c) any reply is served not later than 3 days after it is filed. -/
abbrev NSIPService.complies (cal : Calendar) (s : NSIPService) : Prop :=
  withinDaysAfter cal 3 s.issued s.claimFormServed ∧
    withinDaysAfter cal 3 s.aosFiled s.aosServed ∧
    (∀ f, s.replyFiled = some f → ∃ v, s.replyServed = some v ∧ withinDaysAfter cal 3 f v)

/-- Para 3.7B: the target for hearing permission in an NSIP challenge: within
3 weeks of the expiry of the time for filing the reply.

[QA pd54d-para3-7b] The paragraph reads "is three weeks of the expiry";
the model reads "within", as in para 3.4(a). -/
def nsipPermissionTarget (replyTimeExpires : Date) : Date := replyTimeExpires + 21

/-- Para 3.9: after permission in an NSIP challenge, detailed grounds and
written evidence are filed and served within 28 days after service of the
order granting permission. -/
abbrev nsipResponseInTime (cal : Calendar) (orderServed filed : Date) : Prop :=
  withinDaysAfter cal 28 orderServed filed

/-- Para 3.9 shortens r 54.14: a response in time under para 3.9 is in time
under the 35 days of r 54.14(1) (`Part54.Response.inTime`). -/
theorem nsip_response_within_r54_14 (cal : Calendar) (r : Part54.Response) (d : Date)
    (hw : r.wishesToContestOrSupport = true) (hd : r.filedAndServed = some d)
    (h : nsipResponseInTime cal r.permissionOrderServed d) : r.inTime cal := by
  rw [Part54.Response.inTime_iff cal r d hw hd]
  rw [nsipResponseInTime, withinDaysAfter_long cal (by decide)] at h
  omega


/-! ## Section IV: planning statutory review -/

/-- Paras 4.3–4.5: what the claim form states and what accompanies it,
beyond r 8.2 (`Part08.ClaimFormContents`). -/
structure ClaimFormExtras where
  /-- 4.3(a): the name and address of any person the claimant considers must
  be served.

  [QA pd54d-para4-3] The paragraph says "in accordance with paragraph 4.1";
  service is in para 4.8. -/
  personsToServe : Bool
  /-- 4.3(b): that permission to proceed is requested. -/
  requestsPermission : Bool
  /-- 4.3(c): a detailed statement of grounds. -/
  detailedGrounds : Bool
  /-- 4.3(d): a statement of the facts relied on. -/
  facts : Bool
  /-- 4.3(e): any application for directions (if there is one, it is stated). -/
  directionsApplicationStated : Bool
  /-- 4.3(f): the remedy claimed, including any interim remedy. -/
  remedy : Bool
  deriving DecidableEq, Repr

def ClaimFormExtras.complete (x : ClaimFormExtras) : Bool :=
  x.personsToServe && x.requestsPermission && x.detailedGrounds && x.facts
    && x.directionsApplicationStated && x.remedy

/-- Para 4.4: the documents that accompany the claim form. -/
inductive Document
  /-- (a) written evidence in support. -/
  | evidence
  /-- (b) a copy of the decision, order, document or action to be quashed. -/
  | decision
  /-- (c) copies of documents relied on. -/
  | documentsRelied
  /-- (d) copies of relevant statutory material. -/
  | statutoryMaterial
  /-- (e) a list of essential reading with page references. -/
  | essentialReading
  deriving DecidableEq, Repr

def allDocuments : List Document :=
  [.evidence, .decision, .documentsRelied, .statutoryMaterial, .essentialReading]

/-- Paras 4.4–4.6: the filing at the start of the claim. -/
structure Filing where
  filed : List Document
  /-- 4.5: the documents not filed are identified, with the reasons they are
  not available. -/
  missingExplained : Bool
  /-- 4.6: one paginated and indexed bundle. -/
  bundle : Bool
  deriving DecidableEq, Repr

/-- Paras 4.4–4.6: every document is filed, or the missing ones are
explained, and the bundle is filed. -/
def Filing.complies (f : Filing) : Bool :=
  (allDocuments.all (f.filed.contains ·) || f.missingExplained) && f.bundle

/-- Paras 4.2 and 4.11: the Part 8 claim form is filed at the Administrative
Court, and served, "within the time limited by" the statutory provision in
para 1.2 under which the claim is brought. The practice direction does not
state the period, which is fixed by the statute; `lastDay` is the last day
the statute allows. -/
abbrev claimFormInTime (lastDay filed served : Date) : Prop :=
  filed.num ≤ lastDay.num ∧ served.num ≤ lastDay.num

/-- Para 4.11: a claim form served after the last day the statute allows is
out of time, whenever it was filed. -/
theorem served_after_statutory_time (lastDay filed served : Date)
    (h : lastDay.num < served.num) : ¬ claimFormInTime lastDay filed served := by
  rintro ⟨-, hs⟩; omega

/-- The claim form complies with r 8.2(1) and para 4.3. -/
abbrev claimFormComplete (r : Part08.ClaimFormContents) (x : ClaimFormExtras) : Prop :=
  r.complete ∧ x.complete = true

/-- A claim form that does not ask for permission never complies (para
4.3(b); permission is required under every provision in para 1.2). -/
theorem needs_permission_request (r : Part08.ClaimFormContents) (x : ClaimFormExtras)
    (h : x.requestsPermission = false) : ¬ claimFormComplete r x := by
  rintro ⟨-, hx⟩; simp [ClaimFormExtras.complete, h] at hx

/-! ### Paras 4.8–4.11: service of the claim form -/

/-- Para 4.8: the persons on whom the claim form must be served. -/
inductive Recipient
  /-- The appropriate Minister or government department (para 4.9).

  [QA pd54d-para4-9] Para 4.9 reads "the Minister of the Crown of the
  government department"; para 5.4 reads "or". -/
  | appropriateMinister
  /-- s 287 TCPA 1990 or s 113 PCPA 2004: the authority that prepared the
  relevant document. -/
  | preparingAuthority
  /-- s 288 TCPA 1990 or s 63 PLBCA 1990: the authority directly concerned. -/
  | authorityConcerned
  /-- Where that authority is the claimant: every person who could apply to
  the High Court under the same section if aggrieved. -/
  | personsEntitledToApply
  /-- s 22 PHSA 1990: the hazardous substances authority that decided. -/
  | hazardousSubstancesAuthority
  deriving DecidableEq, Repr

/-- Para 4.8: the recipients for each provision. -/
def recipients : PSRProvision → (authorityIsClaimant : Bool) → List Recipient
  | .tcpa287, _ => [.appropriateMinister, .preparingAuthority]
  | .pcpa113, _ => [.appropriateMinister, .preparingAuthority]
  | .tcpa288, false => [.appropriateMinister, .authorityConcerned]
  | .plbca63, false => [.appropriateMinister, .authorityConcerned]
  | .tcpa288, true => [.appropriateMinister, .personsEntitledToApply]
  | .plbca63, true => [.appropriateMinister, .personsEntitledToApply]
  | .phsa22, false => [.appropriateMinister, .hazardousSubstancesAuthority]
  | .phsa22, true => [.appropriateMinister, .personsEntitledToApply]

/-- Para 4.8: the appropriate Minister or department is always served. -/
theorem minister_always_served (p : PSRProvision) (b : Bool) :
    Recipient.appropriateMinister ∈ recipients p b := by
  cases p <;> cases b <;> simp [recipients]

/-- Para 4.10: apart from the order on permission and its reasons, the
parties serve every document. -/
def courtServes (isPermissionOrderOrReasons : Bool) : Bool := isPermissionOrderOrReasons

/-! ### Paras 4.12–4.18: acknowledgment of service -/

/-- An acknowledgment of service in a planning statutory review. -/
structure Acknowledgment where
  claimFormServed : Date
  filedOn : Date
  /-- 4.14(b)(i): service on the claimant. -/
  servedOnClaimant : Option Date
  /-- 4.14(b)(ii): service on every other person named in the claim form. -/
  servedOnOthers : List (Option Date)
  servedAsSoonAsPracticable : Bool
  /-- 4.16(a)(i): the person intends to contest the claim. -/
  contests : Bool
  /-- 4.16(a)(i): a summary of grounds for contesting. -/
  summaryOfGrounds : Bool
  /-- 4.16(a)(ii): names and addresses of persons to be served under para 4.8. -/
  personsToServe : Bool
  /-- 4.16(a)(iii): complies with r 10.5. -/
  r10_5 : Bool
  deriving DecidableEq, Repr

/-- An optional act done within `n` days after `start` (r 2.8). -/
def actWithin (cal : Calendar) (n : Nat) (start : Date) : Option Date → Prop
  | none => False
  | some d => withinDaysAfter cal n start d

instance (cal : Calendar) (n : Nat) (start : Date) (o : Option Date) :
    Decidable (actWithin cal n start o) := by
  cases o <;> unfold actWithin <;> infer_instance

/-- Paras 4.14 and 4.16: filed not more than 21 days after service of the
claim form; served on the claimant and the others named in the claim form as
soon as practicable and not later than 7 days after filing; with the
contents in para 4.16(a). Para 4.12 displaces the 14 days of r 8.3(1). -/
abbrev Acknowledgment.complies (cal : Calendar) (a : Acknowledgment) : Prop :=
  withinDaysAfter cal 21 a.claimFormServed a.filedOn ∧ a.servedAsSoonAsPracticable = true ∧
    actWithin cal 7 a.filedOn a.servedOnClaimant ∧
    (∀ o ∈ a.servedOnOthers, actWithin cal 7 a.filedOn o) ∧
    (a.contests = true → a.summaryOfGrounds = true) ∧ a.personsToServe = true ∧ a.r10_5 = true

/-- Para 4.15: the time limits of para 4.14 cannot be extended by agreement
(a practice direction providing otherwise, r 2.11). -/
def limit4_14 : TimeLimit :=
  { source := .rule "PD 54D para 4.14", rulesProvideOtherwise := true,
    courtOrderedOtherwise := false }

theorem limit4_14_not_variable : limit4_14.variableByAgreement = false := rfl

/-- The 21 days of para 4.14(a) are the 21 days of r 54.8(2)(a) in judicial
review: filing on day 21 after service is in time, and filing on day 22 is
late. -/
theorem acknowledgment_filed_iff (cal : Calendar) (s f : Date) :
    withinDaysAfter cal 21 s f ↔ s.num ≤ f.num ∧ f.num ≤ s.num + 21 :=
  withinDaysAfter_long cal (by decide) s f

/-- Paras 4.12, 4.17, 4.18, 4.21, 4.39 and 4.42: the rules that do not apply
in a planning statutory review. -/
def disappliedRules : List String :=
  ["8.3(1)", "8.3(2)", "10.3(2)", "Part 15", "8.4", "8.5(3)", "8.5(4)", "8.5(5)", "8.5(6)", "8.6(1)"]

/-! ### Paras 4.19–4.20: reply -/

/-- Paras 4.19–4.20: a reply to an acknowledgment of service.

[QA pd54d-para4-19] The paragraphs are headed "Rule 54.8A" and refer to
permission "to apply for judicial review". r 54.8A applies to claims for
judicial review, and para 4.39(b) disapplies r 8.5(5)–(6), on further
written evidence in reply, in a planning statutory review. Nothing in Section
II of Part 54 or in PD 54D applies r 54.8A, so no rule provides for the reply
that these paragraphs regulate. The model records the page limit only. -/
structure Reply where
  pages : Nat
  /-- 4.19(2): the court has given permission to exceed 5 pages. -/
  permissionToExceed : Bool
  /-- 4.19(1): the reply is necessary for the permission decision. -/
  necessary : Bool
  deriving DecidableEq, Repr

/-- Para 4.19(2): at most 5 pages unless the court permits more. -/
def Reply.withinLimit (r : Reply) : Bool := r.pages ≤ 5 || r.permissionToExceed

/-- Para 4.20: an unnecessary reply exposes the party to any order the court
considers appropriate. -/
def Reply.orderMayFollow (r : Reply) : Bool := !r.necessary

/-! ### Paras 4.21–4.22: failure to acknowledge service -/

/-- Para 4.21: a person served who has not filed an acknowledgment in
accordance with paras 4.12–4.18 is in the same position as a non-acknowledger
in judicial review under r 54.9(1): no part in the permission hearing without
the court's leave, but a part in the final hearing if they comply with paras
4.37–4.39 or the court's directions. The fields of `Part54.NonAcknowledger`
carry those facts. -/
abbrev mayTakePartInPermissionHearing (n : Part54.NonAcknowledger) : Prop :=
  n.courtAllowsAtPermissionHearing = true

abbrev mayTakePartInFinalHearing (n : Part54.NonAcknowledger) : Prop :=
  n.compliedWithResponseRules = true

theorem para4_21_matches_r54_9 (n : Part54.NonAcknowledger) :
    (mayTakePartInPermissionHearing n ↔ n.mayTakePartInPermissionHearing) ∧
      (mayTakePartInFinalHearing n ↔ n.mayTakePartInFinalHearing) := ⟨Iff.rfl, Iff.rfl⟩

/-! ### Paras 4.23–4.30: permission decided without a hearing -/

/-- Paras 4.26 and 4.30: the claimant may ask for reconsideration at a
hearing unless permission was refused and recorded as totally without merit.
Paras 4.24, 4.26, 4.27 and 4.30 restate r 54.12(1), (3), (4) and (7), so the
judicial review model `Part54.PaperOutcome` applies. -/
abbrev mayRequestReconsideration (o : Part54.PaperOutcome) : Prop :=
  o.mayRequestReconsideration

/-- Para 4.27: the request is filed within 7 days after service of the
reasons. -/
abbrev requestInTime (cal : Calendar) (o : Part54.PaperOutcome) (filed : Date) : Prop :=
  o.requestInTime cal filed

/-- Para 4.30 with r 23.12: a refusal recorded as totally without merit
cannot be renewed. -/
theorem twm_no_renewal (cal : Calendar) (o : Part54.PaperOutcome) (hd : o.decision = .refused)
    (ht : o.totallyWithoutMeritRecorded = true) (filed : Date) :
    ¬ (mayRequestReconsideration o ∧ requestInTime cal o filed) :=
  Part54.PaperOutcome.twm_no_renewal cal o hd ht filed

/-- Para 4.26 as printed: "Subject to paragraph 4.28, the claimant may not
appeal". Para 4.28 concerns notice of the hearing and qualifies nothing, so
read as printed the bar on appealing is absolute.

[QA pd54d-para4-25-26] -/
abbrev appealBarredAsPrinted (_o : Part54.PaperOutcome) : Prop := True

/-- Para 4.26 read with "paragraph 4.30" for "paragraph 4.28", as r 54.12(3)
reads "Subject to paragraph (7)": the bar lifts where a refusal is recorded
as totally without merit (`Part54.PaperOutcome.appealBarredByPart54`).

Modelling choice: the model adopts this reading. -/
abbrev appealBarred (o : Part54.PaperOutcome) : Prop := o.appealBarredByPart54

/-- The two readings of para 4.26 differ on a refusal recorded as totally
without merit. -/
theorem readings_differ_on_twm (d : Date) :
    appealBarredAsPrinted ⟨.refused, true, d⟩ ∧ ¬ appealBarred ⟨.refused, true, d⟩ :=
  ⟨trivial, fun h => h ⟨rfl, rfl⟩⟩

/-- Para 4.28: at least 2 days' notice of the reconsideration hearing to the
claimant, defendant and any other person who filed an acknowledgment. -/
abbrev hearingNoticeOk (cal : Calendar) (hearing notice : Date) : Prop :=
  Part54.twoDaysNotice cal hearing notice

/-! ### Paras 4.31–4.36: permission hearing, directions, service -/

/-- Para 4.34: directions that may be given with permission (the list is
inclusive). -/
inductive Direction
  /-- (a) a stay of the proceedings to which the claim relates. -/
  | stay
  /-- (b) hearing by a Divisional Court. -/
  | divisionalCourt
  /-- (c) service of the claim form and evidence on other persons. -/
  | serviceOnOthers
  | other
  deriving DecidableEq, Repr

/-- Para 4.33: the power to give directions exists where permission is
given. -/
abbrev mayGiveDirections (permissionGiven : Bool) (_d : Direction) : Prop :=
  permissionGiven = true

/-- Para 4.35: the court serves the order and any directions on the
claimant, the defendant and any other person who filed an acknowledgment,
as r 54.11 does (`Part54.mustBeServedWithPermissionOrder`). -/
abbrev mustBeServed (p : Part54.Person) : Prop := Part54.mustBeServedWithPermissionOrder p

/-- Para 4.36: as r 54.13, no application by the defendant or a person served
to set aside permission. -/
abbrev maySetAsidePermission (isDefendant servedWithClaimForm : Bool) : Prop :=
  Part54.maySetAsidePermission isDefendant servedWithClaimForm

/-! ### Paras 4.37–4.44: response, additional grounds, evidence -/

/-- Para 4.37: detailed grounds and written evidence within 35 days after
service of the order giving permission, the period of r 54.14(1). The
judicial review model `Part54.Response.inTime` is reused. -/
abbrev responseInTime (cal : Calendar) (r : Part54.Response) : Prop := r.inTime cal

/-- Para 4.38: a party relying on documents not already filed files a
paginated bundle of them with the detailed grounds. -/
def bundleRequired (reliesOnNewDocuments : Bool) : Bool := reliesOnNewDocuments

/-- Para 4.40: notice of an application to rely on additional grounds is
given to the court and every person served no later than 7 clear days before
the hearing. -/
abbrev additionalGroundsNoticeInTime (cal : Calendar) (hearing notice : Date) : Prop :=
  atLeastDaysBefore cal 7 hearing notice

/-- Para 4.41 (as r 54.15): a ground needs permission unless permission to
proceed was given on it. -/
abbrev mayRelyOnGround (permittedGround courtPermission : Bool) : Prop :=
  Part54.mayRelyOnGround permittedGround courtPermission

/-- Para 4.43 (as r 54.16(2)): written evidence may be relied on only if
served under the practice direction or a direction, or with permission. -/
abbrev mayRelyOnEvidence (servedUnderPD servedUnderDirection courtPermission : Bool) : Prop :=
  Part54.mayRelyOnEvidence servedUnderPD servedUnderDirection courtPermission

/-- Para 4.44: disclosure is required only if the court orders it. -/
def disclosureRequired (courtOrders : Bool) : Bool := courtOrders

/-! ### Paras 4.45–4.49: skeleton arguments and the hearing bundle -/

/-- The number of working days strictly between `a` and `b`. A day counts for
a period of 5 days or less exactly when it is a business day
(`Part02.excludedFromShortPeriod_iff`), so this is `clearDays` for such a
period. -/
def workingDaysBetween (cal : Calendar) (a b : Date) : Nat := clearDays cal 1 a b

/-- Paras 4.45–4.46: a skeleton argument served on `d` is "not less than `n`
working days before" a hearing on `hearing`.

Modelling choice: "working days" are business days (r 6.2(b)), and "not less
than" means clear days (r 2.8(3)). -/
abbrev skeletonInTime (cal : Calendar) (n : Nat) (hearing d : Date) : Prop :=
  d.num < hearing.num ∧ n ≤ workingDaysBetween cal d hearing

/-- Para 4.45: the claimant's skeleton, 21 working days. -/
abbrev claimantSkeletonInTime (cal : Calendar) (hearing d : Date) : Prop :=
  skeletonInTime cal 21 hearing d

/-- Para 4.46: the defendant's and other parties' skeletons, 14 working
days. -/
abbrev defendantSkeletonInTime (cal : Calendar) (hearing d : Date) : Prop :=
  skeletonInTime cal 14 hearing d

/-- The last day for a skeleton argument `n` working days before `hearing`:
the day before the `n`-th working day before the hearing. -/
def lastSkeletonDay (cal : Calendar) (n : Nat) (hearing : Date) : Option Date :=
  (findBefore (counts cal 1) hearing (n - 1) defaultFuel).map Date.pred

/-- A working-day period is never shorter than the same number of calendar
days, so a skeleton in time under para 4.45 is served at least 22 calendar
days before the hearing. -/
theorem claimant_skeleton_calendar_days (cal : Calendar) (h d : Date)
    (hs : claimantSkeletonInTime cal h d) : d.num + 22 ≤ h.num := by
  obtain ⟨h1, h2⟩ := hs
  have := clearDays_le cal 1 d h
  simp only [workingDaysBetween] at h2
  omega

/-- Para 4.47: the contents of a skeleton argument. -/
structure SkeletonContents where
  /-- (a) a time estimate for the whole hearing including judgment. -/
  timeEstimate : Bool
  /-- (b) a list of issues. -/
  issues : Bool
  /-- (c) the legal points, with authorities and page references. -/
  legalPoints : Bool
  /-- (d) a chronology with bundle page references. -/
  chronology : Bool
  /-- (e) a list of essential reading (if different from that filed with the
  claim form) and a reading time estimate.

  [QA pd54d-para4-47] The sub-paragraph has one more closing bracket than
  opening brackets. -/
  essentialReading : Bool
  /-- (f) a list of persons referred to. -/
  persons : Bool
  deriving DecidableEq, Repr

def SkeletonContents.complete (s : SkeletonContents) : Bool :=
  s.timeEstimate && s.issues && s.legalPoints && s.chronology && s.essentialReading && s.persons

/-- Paras 4.48–4.49: the claimant files the hearing bundle with the
claimant's skeleton, including the documents other parties require. -/
structure HearingBundle where
  filedWithSkeleton : Bool
  paginatedAndIndexed : Bool
  includesOtherPartiesDocuments : Bool
  deriving DecidableEq, Repr

def HearingBundle.complies (b : HearingBundle) : Bool :=
  b.filedWithSkeleton && b.paginatedAndIndexed && b.includesOtherPartiesDocuments

/-! ### Paras 4.50–4.54: decision without a hearing; agreed final order -/

/-- Para 4.50 (as r 54.18): the claim may be decided without a hearing where
all the parties agree. -/
abbrev mayDecideWithoutHearing (partiesAgree : List Bool) : Prop :=
  Part54.mayDecideWithoutHearing partiesAgree

/-- Para 4.51: the claimant's filing for an agreed final order. -/
structure AgreedOrderFiling where
  /-- A document setting out the terms, signed by all parties. -/
  signedTerms : Bool
  /-- Two copies of it. -/
  copies : Nat
  /-- A short statement of the matters relied on as justifying the order. -/
  statement : Bool
  /-- Copies of authorities and statutory provisions relied on. -/
  authorities : Bool
  deriving DecidableEq, Repr

/-- Paras 4.51 and 4.54: what must be filed. Where the agreement relates to
costs only, the signed terms suffice. -/
def AgreedOrderFiling.complete (costsOnly : Bool) (f : AgreedOrderFiling) : Bool :=
  if costsOnly then f.signedTerms
  else f.signedTerms && decide (2 ≤ f.copies) && f.statement && f.authorities

/-- Paras 4.52–4.53: the court makes the order if satisfied, and otherwise
sets a hearing date. -/
inductive AgreedOrderOutcome
  | orderMade
  | hearingSet
  deriving DecidableEq, Repr

def agreedOrderOutcome (satisfied : Bool) : AgreedOrderOutcome :=
  if satisfied then .orderMade else .hearingSet

/-! ## Dated examples -/

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- Para 3.7A: an NSIP claim form issued on Thursday 1 April 2027 must be
served within 3 days after issue. Good Friday (26 March 2027) has passed,
but the weekend of 3–4 April does not count (r 2.8(4)), so service on
Tuesday 6 April is in time and service on Wednesday 7 April is late. -/
example : withinDaysAfter ew 3 (ymd 2027 4 1) (ymd 2027 4 6) := by decide
example : ¬ withinDaysAfter ew 3 (ymd 2027 4 1) (ymd 2027 4 7) := by decide

/-- Para 3.7A over Christmas: for a claim form issued on Wednesday
22 December 2027, Christmas Day and Boxing Day fall on the weekend and the
substitute bank holidays are Monday 27 and Tuesday 28 December. None of
those days counts, so the 3 days are 23, 24 and 29 December and the last
day is Wednesday 29 December 2027. -/
example : withinDaysAfter ew 3 (ymd 2027 12 22) (ymd 2027 12 29) := by decide
example : ¬ withinDaysAfter ew 3 (ymd 2027 12 22) (ymd 2027 12 30) := by decide

/-- Para 3.4(d): a significant planning statutory review issued on
31 August 2027 has a target hearing date of 29 February 2028 (2028 is a leap
year). -/
example : targetDay .psrHearing (ymd 2027 8 31) = ymd 2028 2 29 := by decide

/-- Para 4.14: a claim form served on Monday 1 March 2027 is acknowledged in
time by Monday 22 March 2027. -/
example : withinDaysAfter ew 21 (ymd 2027 3 1) (ymd 2027 3 22) := by decide
example : ¬ withinDaysAfter ew 21 (ymd 2027 3 1) (ymd 2027 3 23) := by decide

/-- Para 4.45: for a hearing on Tuesday 4 May 2027 the weekends and the
May bank holiday (Monday 3 May) are not working days. The 21 working days
run from Friday 2 April to Friday 30 April, so the claimant's skeleton is
due by Thursday 1 April 2027. -/
example : lastSkeletonDay ew 21 (ymd 2027 5 4) = some (ymd 2027 4 1) := by decide
example : claimantSkeletonInTime ew (ymd 2027 5 4) (ymd 2027 4 1) := by decide
example : ¬ claimantSkeletonInTime ew (ymd 2027 5 4) (ymd 2027 4 2) := by decide

/-- Para 4.46: for the same hearing the 14 working days run from Tuesday
13 April to Friday 30 April, so the defendant's skeleton is due by Monday
12 April 2027. -/
example : lastSkeletonDay ew 14 (ymd 2027 5 4) = some (ymd 2027 4 12) := by decide

end PD54D
end CPR
