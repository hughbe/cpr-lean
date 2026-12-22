import CPR.Part57.OtherSections

/-!
# Practice Direction 57: Probate

Supplements CPR Part 57.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part57/pd_part57>,
page "Updated: Thursday, 6 April 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026), and
article 2(7B) of the High Court and County Courts Jurisdiction Order 1991
from legislation.gov.uk.

| Para      | Subject                                                       | Status |
|-----------|---------------------------------------------------------------|--------|
| 1.1–1.2   | Section I applies to contentious probate claims; Non-Contentious Probate Rules 1987 | formalised (1.1 linked to r 57.1(2)(a)); 1.2 structural |
| 2.1       | Marking of documents "(Probate)"                              | formalised |
| 2.2       | Start under PD 57AA; County Court jurisdiction (art 2(7B) of the 1991 Order) | formalised (£30,000 net estate limit) |
| 2.3       | Notice to the Leeds District Probate Registry                 | structural |
| 2.4       | No grant while a probate claim is pending                     | formalised |
| 3.1       | Testamentary documents sent to Leeds after disposal           | formalised |
| 3.2       | Form and signature of evidence about testamentary documents   | formalised (linked to r 57.5(3)) |
| 3.3       | Issue on an undertaking in urgent cases                       | formalised (linked to r 57.5(2), (4)) |
| 4         | Case management: joinder, notice, representation orders       | formalised (cross-references) |
| 5.1–5.2   | Summary judgment for a will in solemn form                    | formalised (linked to r 57.7(5)) |
| 6.1–6.2   | Settlement: written evidence trial, r 57.11, s 49 AJA 1985     | formalised |
| 7.1–7.4   | Applications under ss 122 and 123 Senior Courts Act 1981       | formalised |
| 8.1–8.5   | Administration pending determination (s 117 SCA 1981)          | formalised |
| 9         | Section II scope                                              | structural |
| 10.1–10.2 | Rectification: lodging the grant                              | formalised (14 days, r 2.8) |
| 11        | Rectification orders sent to the Principal Registry           | formalised |
| 12        | Section III scope; applications in existing proceedings       | formalised (linked to r 57.13(5)) |
| 13.1–13.2 | Documents and evidence with a substitution or removal claim   | formalised |
| 14.1–14.3 | Production of the grant; orders sent to the Principal Registry | formalised |
| 15        | Neutral personal representative's acknowledgment of service   | formalised |
| 16        | Personal representative's written evidence (r 57.16(5))       | formalised (linked to r 57.16(5)) |
| 17        | Separate representation of joint claimants                    | formalised |
| 18.1–18.3 | Production of the grant; memorandum; compromise orders        | formalised |
| Annex     | Form of evidence about testamentary documents                 | formalised (linked to r 57.5(3)) |

Counts: 22 formalised, 0 partial, 2 structural, 0 omitted (some
paragraphs within formalised rows are structural, as the table notes).

## Source check

The rules cited in the practice direction (rr 57.5, 57.7(5), 57.11,
57.16(4)–(5), Part 69) are current on legislation.gov.uk to 14 December
2026, and art 2(7B) of the High Court and County Courts Jurisdiction Order
1991 gives the County Court jurisdiction in contentious probate matters
where the net estate does not exceed £30,000. Points in the text:

* [QA pd57-para4] Para 4 refers to "rule 19.8A" (judgments binding on
  non-parties) and to representation orders "under rule 19.6 or rule 19.7".
  Since 6 April 2023 (S.I. 2023/105 r 12) those rules are r 19.13, r 19.8
  and r 19.9; r 19.6 now deals with changes of parties after the end of a
  limitation period and r 19.7 with claims for wrongful interference with
  goods, and there is no r 19.8A (`Para4Citation`).

Para 3.2 refers to the written evidence "required by this Part", which is
the evidence required by r 57.5(3). The note to para 7.2 cites "Rule 50(2)
of the Non-Contentious Probate Rules"; those are the Non-Contentious Probate
Rules 1987 named in para 1.2.

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)); the
14 days of para 10.2 are more than 5 days, so every day counts.
-/

namespace CPR
namespace PD57

open Date Part02 Part57

/-! ## Paras 1–2: scope and starting a probate claim -/

/-- Para 1.1: Section I of the practice direction applies to contentious
probate claims, that is, probate claims as defined in r 57.1(2)(a). -/
abbrev sectionIApplies (c : ClaimNature) : Prop := c.isProbateClaim

/-- Para 1.2: common form business is governed by the Non-Contentious
Probate Rules 1987, and Section I never applies to it. -/
theorem commonForm_outside_sectionI (c : ClaimNature) (h : c.nonContentious = true) :
    ¬ sectionIApplies c :=
  ClaimNature.commonForm_not_probate c h

/-- Para 2.1: the claim form and every later court document in a probate
claim must be marked at the top "In the estate of [name] deceased
(Probate)". -/
structure DocumentHeading where
  /-- The heading is at the top of the document. -/
  atTop : Bool
  /-- The heading names the deceased. -/
  namesDeceased : Bool
  /-- The heading reads "In the estate of ... deceased (Probate)". -/
  inPrescribedWords : Bool
  deriving DecidableEq, Repr

def DocumentHeading.complies (h : DocumentHeading) : Bool :=
  h.atTop && h.namesDeceased && h.inPrescribedWords

/-- Note to para 2.2: art 2(7B) of the High Court and County Courts
Jurisdiction Order 1991 sets the County Court limit for contentious probate
at a net estate (art 2(7C)) of £30,000. The limit is stated in whole
pounds. -/
def countyCourtProbateLimit : Nat := 30000

/-- Note to para 2.2, art 2(7B) of the 1991 Order: the County Court has
jurisdiction in a contentious probate matter where (a) the grant or
application is made through the Principal Registry of the Family Division or
a district probate registry, and (b) the net estate at the date of death does
not exceed £30,000. -/
abbrev countyCourtHasJurisdiction (throughProbateRegistry : Bool) (netEstatePounds : Nat) :
    Prop :=
  throughProbateRegistry = true ∧ netEstatePounds ≤ countyCourtProbateLimit

/-- Para 2.2 with r 57.2(3): a probate claim may proceed in the County Court
only at a hearing centre listed in PD 57AA para 4.1(b) and only within the
art 2(7B) jurisdiction. In the High Court the r 57.2(2) test applies. -/
abbrev venueOk (v : Venue) (throughProbateRegistry : Bool) (netEstatePounds : Nat) : Prop :=
  match v with
  | .countyCourt _ listed =>
      listed = true ∧ countyCourtHasJurisdiction throughProbateRegistry netEstatePounds
  | v => v.probateOk = true

/-- An estate of £30,001 cannot be the subject of a County Court probate
claim, wherever it is started. -/
theorem over_limit_not_county (c : String) (l b : Bool) :
    ¬ venueOk (.countyCourt c l) b 30001 := by
  rintro ⟨-, -, h⟩; simp [countyCourtProbateLimit] at h

/-- An estate of exactly £30,000 is within the limit. -/
example : venueOk (.countyCourt "Leeds" true) true 30000 := by decide

/-- Para 2.4: while a probate claim is pending, no grant of probate or
letters of administration is made unless the court directs otherwise. -/
def grantMayBeMade (claimPending courtDirectsOtherwise : Bool) : Bool :=
  !claimPending || courtDirectsOtherwise

theorem no_grant_while_pending : grantMayBeMade true false = false := rfl

/-! ## Para 3: testamentary documents and evidence about them -/

/-- Para 3.1: where a testamentary document held by the court goes when the
claim has been disposed of. -/
inductive DocumentDestination
  /-- The Leeds District Probate Registry. -/
  | leedsDistrictProbateRegistry
  /-- As the court orders. -/
  | asOrdered
  deriving DecidableEq, Repr

/-- Para 3.1: unless the court orders otherwise, documents held by the court
(whether lodged by a party or previously held at a probate registry) are
sent to the Leeds District Probate Registry on disposal. -/
def destinationOnDisposal (courtOrdersOtherwise : Bool) : DocumentDestination :=
  if courtOrdersOtherwise then .asOrdered else .leedsDistrictProbateRegistry

/-- Para 3.2(2): who signs the evidence about testamentary documents. -/
inductive Signatory
  /-- The party personally. -/
  | partyPersonally
  /-- The party's litigation friend. -/
  | litigationFriend
  /-- The party's solicitor. -/
  | solicitor
  /-- Any other representative. -/
  | otherRepresentative
  deriving DecidableEq, Repr

/-- Para 3.2(2): the evidence is signed by the party personally, or by the
litigation friend where the party is a child or protected party, and never
by a solicitor or other representative. -/
def signedProperly (childOrProtectedParty : Bool) (s : Signatory) : Bool :=
  if childOrProtectedParty then s == .litigationFriend else s == .partyPersonally

/-- A solicitor's signature never satisfies para 3.2(2). -/
theorem solicitor_never_signs (b : Bool) : signedProperly b .solicitor = false := by
  cases b <;> rfl

/-- The specimen form annexed to the practice direction (para 3.2(1),
r 57.5(3)). The deponent states that they know of no document within
r 57.1(2)(c) except those listed, and for each listed document not in their
control gives the holder's name and address or says they do not know it. -/
structure AnnexForm where
  /-- The listed exceptions. -/
  exceptions : List KnownDocument
  /-- Verified by a statement of truth, or sworn with a jurat. -/
  verified : Bool
  deriving DecidableEq, Repr

/-- The r 57.5(3) content of a statement in the annexed form. The form's
opening words ("I have no knowledge of any document ... except") state that
the deponent knows of no other document, so an empty list of exceptions is a
statement of no knowledge. -/
def AnnexForm.toEvidence (f : AnnexForm) : TestamentaryEvidence :=
  ⟨f.exceptions, true⟩

/-- Para 3.2(1) with the annex: a completed annexed form, in which every
listed document is described and every document outside the deponent's
control has its holder named or said to be unknown, meets r 57.5(3). -/
theorem annexForm_meets_r57_5_3 (f : AnnexForm)
    (hd : ∀ k ∈ f.exceptions, k.described = true)
    (hh : ∀ k ∈ f.exceptions,
      (k.inOwnPossessionOrControl || k.holderNameAndAddressGiven || k.statesHolderUnknown) = true) :
    f.toEvidence.complete = true := by
  obtain ⟨ex, v⟩ := f
  simp only [AnnexForm.toEvidence, TestamentaryEvidence.complete, Bool.and_eq_true]
  refine ⟨?_, List.all_eq_true.mpr hh⟩
  cases ex with
  | nil => rfl
  | cons k ks => simpa using hd

/-- Para 3.3: in an urgent case the court may let the claimant issue the
claim form on an undertaking to lodge the testamentary documents and file
the evidence within a time the court specifies. The power exists where there
is an urgent need to start the claim and it is not possible to lodge or file
in the relevant office at the same time as issue. -/
abbrev mayIssueOnUndertaking (urgentNeed cannotLodgeOrFileAtIssue undertakingGiven : Bool) :
    Prop :=
  urgentNeed = true ∧ cannotLodgeOrFileAtIssue = true ∧ undertakingGiven = true

/-- A direction under para 3.3 is a direction "otherwise" under r 57.5(2) and
(4): once given, the claimant is not late for failing to lodge and file on
issue (`Lodging.timingVaried`). -/
theorem undertaking_varies_timing (l : Lodging) (h : l.timingVaried = true) :
    l.docsInTime = true ∧ l.evidenceInTime = true := by
  simp [Lodging.docsInTime, Lodging.evidenceInTime, h]

/-! ## Para 4: case management -/

/-- Para 4: the questions the court considers in giving case management
directions in a probate claim. -/
structure CaseManagementQuestions where
  /-- (1) whether a person who may be affected, and is not a party, should be
  joined or given notice. -/
  joinderOrNotice : Bool
  /-- (2) whether to make a representation order. -/
  representationOrder : Bool
  deriving DecidableEq, Repr

def CaseManagementQuestions.considered (q : CaseManagementQuestions) : Bool :=
  q.joinderOrNotice && q.representationOrder

/-- The subjects of the Part 19 rules that para 4 refers to. -/
inductive Part19Subject
  /-- Notice of the claim to a non-party, making the judgment binding on
  them (r 19.13 since 6 April 2023). -/
  | judgmentsBindingNonParties
  /-- Representative parties with the same interest (r 19.8). -/
  | representativeParties
  /-- Representation of interested persons who cannot be ascertained
  (r 19.9). -/
  | unascertainedPersons
  /-- Change of parties after the end of a limitation period (r 19.6). -/
  | changeAfterLimitation
  /-- Claims for wrongful interference with goods (r 19.7). -/
  | wrongfulInterference
  /-- No rule has the number. -/
  | none
  deriving DecidableEq, Repr

/-- The three rule numbers para 4 cites. -/
inductive Para4Citation
  | r19_8A
  | r19_6
  | r19_7
  deriving DecidableEq, Repr

/-- What para 4 refers to by each citation. -/
def Para4Citation.intended : Para4Citation → Part19Subject
  | .r19_8A => .judgmentsBindingNonParties
  | .r19_6 => .representativeParties
  | .r19_7 => .unascertainedPersons

/-- What the cited number now holds in Part 19 (S.I. 2023/105 r 12, from
6 April 2023). -/
def Para4Citation.now : Para4Citation → Part19Subject
  | .r19_8A => .none
  | .r19_6 => .changeAfterLimitation
  | .r19_7 => .wrongfulInterference

/-- The rule that now deals with the intended subject, as a number after
"19.". -/
def Para4Citation.currentRule : Para4Citation → Nat
  | .r19_8A => 13
  | .r19_6 => 8
  | .r19_7 => 9

/-- [QA pd57-para4] None of the three rule numbers in para 4 is now the
number of the rule that para 4 means. -/
theorem para4_citations_stale (c : Para4Citation) : c.now ≠ c.intended := by
  cases c <;> decide

/-! ## Para 5: summary judgment -/

/-- Para 5.1: where an order pronouncing for a will in solemn form is sought
on a summary judgment application, the evidence must include written
evidence proving due execution of the will. -/
def summaryJudgmentEvidenceOk (solemnFormSought dueExecutionProved : Bool) : Bool :=
  !solemnFormSought || dueExecutionProved

/-- Para 5.2: a defendant who has given a r 57.7(5) notice in its defence may
require the attesting witnesses to attend for cross-examination, and any
summary judgment application by the claimant is subject to that right. -/
def mayRequireAttestingWitnesses (n : SolemnFormNotice) : Bool := n.valid

/-- A defendant whose notice asserts a positive case does not have the
para 5.2 right (the r 57.7(5) notice requires that no positive case be
raised). -/
theorem positive_case_no_right (n : SolemnFormNotice) (h : n.raisesPositiveCase = true) :
    mayRequireAttestingWitnesses n = false := by
  simp [mayRequireAttestingWitnesses, SolemnFormNotice.valid, h]

/-! ## Para 6: settlement -/

/-- Para 6.1: the orders the court may make when the parties agree to settle
a probate claim. -/
inductive SettlementRoute
  /-- (1) trial of the claim on written evidence. -/
  | trialOnWrittenEvidence
  /-- (2) discontinuance or dismissal under r 57.11. -/
  | discontinueOrDismiss
  /-- (3) a pronouncement under s 49 of the Administration of Justice Act
  1985. -/
  | section49
  deriving DecidableEq, Repr

/-- The kind of grant or result each route leads to. -/
inductive Outcome
  | solemnFormGrant
  | commonFormGrant
  | pronouncementForOrAgainstWills
  deriving DecidableEq, Repr

/-- Para 6.1: (1) leads to a grant in solemn form; (2) to a grant in common
form; (3) to a pronouncement for or against the validity of one or more
wills. -/
def SettlementRoute.outcome : SettlementRoute → Outcome
  | .trialOnWrittenEvidence => .solemnFormGrant
  | .discontinueOrDismiss => .commonFormGrant
  | .section49 => .pronouncementForOrAgainstWills

/-- Para 6.1 and its notes: when each route is open. A s 49 order needs the
consent of every relevant beneficiary and is available only in the High
Court. The other two need only the parties' agreement. -/
abbrev SettlementRoute.available (r : SettlementRoute) (inHighCourt allRelevantConsent : Bool) :
    Prop :=
  match r with
  | .section49 => inHighCourt = true ∧ allRelevantConsent = true
  | _ => True

/-- Section 49 is never available in the County Court. -/
theorem section49_not_county (b : Bool) : ¬ SettlementRoute.section49.available false b := by
  rintro ⟨h, -⟩; cases h

/-- Para 6.1(2) uses the r 57.11(2) power: only the claimant or a defendant
who has acknowledged service may apply. -/
theorem discontinuance_applicants (a : Applicant) :
    a.mayApply = false ↔ a = .defendant false ∨ a = .nonParty := by
  cases a <;> simp [Applicant.mayApply]

/-- Para 6.2: the evidence in support of a s 49 application. The r 57.5
evidence about testamentary documents is still needed. -/
structure Section49Evidence where
  /-- Identifies the relevant beneficiaries. -/
  identifiesBeneficiaries : Bool
  /-- Exhibits the written consent of each of them. -/
  exhibitsEachConsent : Bool
  /-- The r 57.5 evidence of testamentary documents has been filed. -/
  r57_5EvidenceFiled : Bool
  deriving DecidableEq, Repr

def Section49Evidence.complete (e : Section49Evidence) : Bool :=
  e.identifiesBeneficiaries && e.exhibitsEachConsent && e.r57_5EvidenceFiled

/-- Paras 6.2, 7.3 and 8.3: who may hear an application. -/
inductive JudgeLevel
  | masterOrDistrictJudge
  | judge
  deriving DecidableEq, Repr

/-! ## Para 7: ss 122 and 123 Senior Courts Act 1981 -/

/-- Para 7: the two applications. -/
inductive BringInApplication
  /-- s 122: an order that a person attend for examination, answer questions
  and bring in documents. -/
  | section122
  /-- s 123: a witness summons to bring in a testamentary document. -/
  | section123
  deriving DecidableEq, Repr

/-- The steps taken on an application under para 7. -/
structure BringIn where
  kind : BringInApplication
  /-- 7.1: the application notice is served on the person against whom the
  order is sought. -/
  servedOnRespondent : Bool
  /-- 7.2(2): written evidence sets out the grounds. -/
  evidenceOfGrounds : Bool
  /-- 7.3: made to a master or district judge. -/
  level : JudgeLevel
  deriving DecidableEq, Repr

/-- Paras 7.1–7.3: a s 122 application must be served on the respondent; a
s 123 application may be made without notice (7.2(1)) but needs written
evidence of its grounds; both should go to a master or district judge. -/
def BringIn.complies (b : BringIn) : Bool :=
  (match b.kind with
   | .section122 => b.servedOnRespondent
   | .section123 => b.evidenceOfGrounds) && b.level == .masterOrDistrictJudge

/-- A s 123 application need not be served. -/
theorem s123_without_notice (e : Bool) :
    BringIn.complies ⟨.section123, false, e, .masterOrDistrictJudge⟩ = e := by
  cases e <;> rfl

/-- Para 7.4: a person served with a s 123 witness summons who denies having
the document may file written evidence to that effect. -/
def mayFileDenial (kind : BringInApplication) (deniesPossession : Bool) : Bool :=
  kind == .section123 && deniesPossession

/-! ## Para 8: administration pending determination -/

/-- Para 8.2(1): the rules of Part 69 applied to an administrator appointed
under s 117 as if the administrator were a receiver. -/
def receiverRulesApplied : List Nat := [4, 5, 6, 7]

/-- r 69.8 (accounts) is not among them. -/
theorem r69_8_not_applied : 8 ∉ receiverRulesApplied := by decide

/-- Para 8.2(2): remuneration out of the estate under s 117(3) is available
only if the court allows remuneration under r 69.7. -/
abbrev mayAssignRemunerationOutOfEstate (allowedUnder69_7 : Bool) : Prop :=
  allowedUnder69_7 = true

/-- Paras 8.1, 8.2(3): applications for a s 117 grant, and every later
application about the conduct of the administration, are made by
application notice in the probate claim. -/
def madeInProbateClaim (byApplicationNoticeInClaim : Bool) : Bool := byApplicationNoticeInClaim

/-- Para 8.4: after a s 117 order the application for the grant of letters
of administration should be made to the Principal Registry of the Family
Division. -/
inductive GrantRegistry
  | principalRegistry
  | districtProbateRegistry
  deriving DecidableEq, Repr

def grantRegistryAfter117 : GrantRegistry := .principalRegistry

/-- Para 8.5: the administrator's appointment ends automatically when a
final order is made in the probate claim, but continues while an appeal is
pending. -/
def appointmentContinues (finalOrderMade appealPending : Bool) : Bool :=
  !finalOrderMade || appealPending

theorem ends_on_final_order : appointmentContinues true false = false := rfl
theorem continues_pending_appeal : appointmentContinues true true = true := rfl

/-! ## Paras 9–11: rectification of wills -/

/-- Para 10: lodging the grant in a claim for rectification. -/
structure RectificationLodging where
  /-- 10.1: the claimant is the person to whom the grant was made. -/
  claimantIsGrantee : Bool
  /-- 10.1: lodged with the court when the claim form was issued. -/
  claimantLodgedAtIssue : Bool
  /-- 10.2: a defendant has the grant in their possession or control. -/
  defendantHolds : Bool
  /-- 10.2: the day the claim form was served on that defendant. -/
  servedOn : Date
  /-- 10.2: the day that defendant lodged the grant, if they did. -/
  defendantLodgedOn : Option Date
  /-- The court ordered otherwise. -/
  courtOrderedOtherwise : Bool
  deriving DecidableEq, Repr

/-- Para 10.2: a defendant lodges within 14 days after service of the claim
form. -/
abbrev defendantLodgedInTime (cal : Calendar) (l : RectificationLodging) : Prop :=
  match l.defendantLodgedOn with
  | some d => withinDaysAfter cal 14 l.servedOn d
  | none => False

/-- Paras 10.1–10.2: the duties to lodge the grant are met. -/
abbrev RectificationLodging.complies (cal : Calendar) (l : RectificationLodging) : Prop :=
  l.courtOrderedOtherwise = true ∨
    ((l.claimantIsGrantee = true → l.claimantLodgedAtIssue = true) ∧
      (l.defendantHolds = true → defendantLodgedInTime cal l))

/-- Para 10.2 in calendar days: the grant is lodged on or before the 14th day
after service. -/
theorem defendantLodgedInTime_iff (cal : Calendar) (l : RectificationLodging) (d : Date)
    (h : l.defendantLodgedOn = some d) :
    defendantLodgedInTime cal l ↔ l.servedOn.num ≤ d.num ∧ d.num ≤ l.servedOn.num + 14 := by
  simp only [defendantLodgedInTime, h]
  exact withinDaysAfter_long cal (by decide) _ _

/-- Para 11: after an order for rectification, a copy is sent to the
Principal Registry for filing and a memorandum is endorsed on or annexed to
the grant. -/
structure RectificationOrderSteps where
  copyToPrincipalRegistry : Bool
  memorandumOnGrant : Bool
  deriving DecidableEq, Repr

def RectificationOrderSteps.done (s : RectificationOrderSteps) : Bool :=
  s.copyToPrincipalRegistry && s.memorandumOnGrant

/-! ## Paras 12–14: substitution and removal of personal representatives -/

/-- Para 12: the words of Section III, read for an application in existing
proceedings (as r 57.13(5) does for the rule). -/
inductive Term
  | claim
  | claimForm
  | claimant
  | application
  | applicationNotice
  | applicant
  deriving DecidableEq, Repr

/-- Para 12: "claim", "claim form" and "claimant" are read as "application",
"application notice" and "applicant" where substitution or removal is sought
by application. -/
def Term.readFor (m : PRMode) (t : Term) : Term :=
  match m, t with
  | .applicationInExistingProceedings, .claim => .application
  | .applicationInExistingProceedings, .claimForm => .applicationNotice
  | .applicationInExistingProceedings, .claimant => .applicant
  | _, t => t

/-- Para 13.1(1): what accompanies the claim form. -/
inductive GrantDocument
  /-- (a) a sealed or certified copy of the grant. -/
  | grantCopy
  /-- (b) the original will. -/
  | originalWill
  /-- (b) a copy of the will, where the original is not available. -/
  | willCopy
  | none
  deriving DecidableEq, Repr

/-- Para 13.1(2)(a)–(e): the information in the written evidence, so far as
known to the claimant. Items (a)–(d) are those r 57.16(3A)(c)(i)–(iv)
requires in a 1975 Act claim made before a grant. -/
structure EstateInformation where
  /-- (a) the property, with an estimate of its capital value and income. -/
  property : Bool
  /-- (b) the liabilities. -/
  liabilities : Bool
  /-- (c) who holds the documents relating to the estate. -/
  documentHolders : Bool
  /-- (d) the beneficiaries and their interests. -/
  beneficiaries : Bool
  /-- (e) the name, address and occupation of any proposed substitute. -/
  proposedSubstitute : Bool
  deriving DecidableEq, Repr

/-- A claim under Section III. -/
structure SubstitutionClaim where
  /-- The claim is to substitute or remove an executor and is made before a
  grant of probate. -/
  executorBeforeGrant : Bool
  /-- 13.1(1): the document that accompanies the claim form. -/
  accompanying : GrantDocument
  /-- 13.1(b): the original will is available. -/
  originalAvailable : Bool
  /-- 13.1(2): written evidence of the grounds. -/
  grounds : Bool
  info : EstateInformation
  /-- 13.2: the claim seeks the appointment of a substitute. -/
  seeksSubstitute : Bool
  /-- 13.2(1): a signed consent to act, or a sealed one for the Public
  Trustee or a corporation. -/
  consentToAct : Bool
  /-- 13.2(2): the proposed substitute is an individual. -/
  substituteIsIndividual : Bool
  /-- 13.2(2): evidence of fitness to act. -/
  fitnessEvidence : Bool
  deriving DecidableEq, Repr

/-- Para 13.1(1): the right document accompanies the claim form. Before a
grant of probate in an executor claim it is the will (the original, or a
copy if the original is not available); otherwise a copy of the grant. -/
def SubstitutionClaim.documentOk (c : SubstitutionClaim) : Bool :=
  if c.executorBeforeGrant then
    c.accompanying == .originalWill || (!c.originalAvailable && c.accompanying == .willCopy)
  else c.accompanying == .grantCopy

/-- Paras 13.1–13.2 are met. -/
def SubstitutionClaim.complete (c : SubstitutionClaim) : Bool :=
  c.documentOk && c.grounds && c.info.property && c.info.liabilities &&
    c.info.documentHolders && c.info.beneficiaries &&
    (!c.seeksSubstitute ||
      (c.info.proposedSubstitute && c.consentToAct && (!c.substituteIsIndividual || c.fitnessEvidence)))

/-- A copy of the will is not enough where the original is available. -/
theorem copy_not_enough_if_original (c : SubstitutionClaim) (he : c.executorBeforeGrant = true)
    (ho : c.originalAvailable = true) (hc : c.accompanying = .willCopy) :
    c.documentOk = false := by
  simp [SubstitutionClaim.documentOk, he, ho, hc]

/-- A corporation proposed as substitute needs no fitness evidence. -/
theorem corporation_no_fitness (c : SubstitutionClaim) (h : c.substituteIsIndividual = false) :
    c.complete = (c.documentOk && c.grounds && c.info.property && c.info.liabilities &&
      c.info.documentHolders && c.info.beneficiaries &&
      (!c.seeksSubstitute || (c.info.proposedSubstitute && c.consentToAct))) := by
  simp [SubstitutionClaim.complete, h]

/-- Para 14: what happens to the grant and the order. -/
inductive OrderRecord
  /-- 14.1–14.2: the grant is produced at the hearing and, after an order,
  sent with a sealed copy of the order to the Principal Registry until a
  memorandum is endorsed or annexed. -/
  | grantToPrincipalRegistry
  /-- 14.3: before a grant, a sealed copy of the order is sent to the
  Principal Registry, with a note of the deceased's full name and date of
  death if the order does not show them, and is kept pending any
  application for a grant. -/
  | orderRecordedPendingGrant
  deriving DecidableEq, Repr

/-- Paras 14.1–14.3: paras 14.1 and 14.2 do not apply to an executor claim
made before a grant; para 14.3 applies instead. -/
def orderRecord (executorBeforeGrant : Bool) : OrderRecord :=
  if executorBeforeGrant then .orderRecordedPendingGrant else .grantToPrincipalRegistry

/-- Para 14.3: the note of the deceased's name and date of death is needed
only where the order does not show them. -/
def noteNeeded (apparentOnOrder : Bool) : Bool := !apparentOnOrder

/-! ## Paras 15–18: Inheritance (Provision for Family and Dependants) Act 1975 -/

/-- Para 15: a personal representative who wishes to remain neutral and
agrees to abide by the court's decision should say so in Section A of the
acknowledgment of service form. -/
def neutralityStatementExpected (isPR wishesNeutral agreesToAbide : Bool) : Bool :=
  isPR && wishesNeutral && agreesToAbide

/-- Para 16: the written evidence of a personal representative defendant
(r 57.16(5)), stated to the best of their ability. -/
structure PREvidence where
  /-- (1) full details of the value of the net estate (s 25(1) of the
  Act). -/
  netEstateValue : Bool
  /-- (2) the persons or classes beneficially interested. -/
  beneficialClasses : Bool
  /-- (2)(a) the names of all living beneficiaries. -/
  beneficiaryNames : Bool
  /-- (2)(a) the addresses of living beneficiaries who are not parties. -/
  nonPartyAddresses : Bool
  /-- (2)(b) the value of their interests so far as known. -/
  interestValues : Bool
  /-- (3) whether any living beneficiary is a child or lacks capacity (Mental
  Capacity Act 2005), naming them. -/
  childOrIncapacity : Bool
  /-- (4) facts that might affect the exercise of the court's powers. -/
  relevantFacts : Bool
  deriving DecidableEq, Repr

def PREvidence.complete (e : PREvidence) : Bool :=
  e.netEstateValue && e.beneficialClasses && e.beneficiaryNames && e.nonPartyAddresses &&
    e.interestValues && e.childOrIncapacity && e.relevantFacts

/-- r 57.16(5) with para 16: a personal representative defendant must file
and serve evidence, and the evidence must contain the para 16 information. -/
abbrev prDutyMet (isPR filedAndServed : Bool) (e : PREvidence) : Prop :=
  prEvidenceDuty isPR filedAndServed ∧ (isPR = true → e.complete = true)

/-- A defendant who is not a personal representative has no duty under
r 57.16(5) or para 16. -/
theorem non_pr_no_duty (f : Bool) (e : PREvidence) : prDutyMet false f e := by
  constructor <;> intro h <;> cases h

/-- Para 17: joint claimants with a conflict of interests. Any claimant may
be separately represented or appear in person; and the court may adjourn
where claimants with the same representatives ought to be separately
represented. -/
abbrev mayAdjournForSeparateRepresentation (jointClaim conflict sameRepresentatives
    courtConsidersSeparateNeeded : Bool) : Prop :=
  jointClaim = true ∧ conflict = true ∧ sameRepresentatives = true ∧
    courtConsidersSeparateNeeded = true

/-- Para 18: the steps on the grant after an order under the Act. -/
structure Act1975Order where
  /-- 18.3: the order embodies terms of compromise and is final. -/
  finalCompromise : Bool
  /-- 18.2: the original grant and a sealed copy of the order are sent to
  the Principal Registry for a memorandum (s 19(3) of the Act). -/
  grantAndOrderSent : Bool
  /-- 18.3: the order contains a direction for a memorandum and for a copy to
  go to the Principal Registry with the grant. -/
  containsDirection : Bool
  deriving DecidableEq, Repr

/-- Paras 18.2–18.3 are met. -/
def Act1975Order.complies (o : Act1975Order) : Bool :=
  o.grantAndOrderSent && (!o.finalCompromise || o.containsDirection)

/-- A final compromise order without the para 18.3 direction never complies,
with or without a hearing. -/
theorem compromise_needs_direction (o : Act1975Order) (h : o.finalCompromise = true)
    (hd : o.containsDirection = false) : o.complies = false := by
  simp [Act1975Order.complies, h, hd]

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 10.2: a defendant to a rectification claim served on Monday
1 March 2027 must lodge the grant by Monday 15 March 2027. -/
example : defendantLodgedInTime ew
    ⟨false, false, true, ymd 2027 3 1, some (ymd 2027 3 15), false⟩ := by decide
example : ¬ defendantLodgedInTime ew
    ⟨false, false, true, ymd 2027 3 1, some (ymd 2027 3 16), false⟩ := by decide

/-- Para 10.2: for service on Friday 17 December 2027, the Christmas bank
holidays count towards the 14 days, so the last day is Friday 31 December
2027. -/
example : lastDayWithin ew 14 (ymd 2027 12 17) = some (ymd 2027 12 31) := by decide

/-- The weekdays named above. -/
example : (ymd 2027 3 1).weekday = .monday ∧ (ymd 2027 3 15).weekday = .monday ∧
    (ymd 2027 12 17).weekday = .friday ∧ (ymd 2027 12 31).weekday = .friday := by decide

end PD57
end CPR
