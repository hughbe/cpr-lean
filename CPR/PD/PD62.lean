import CPR.Part62.Main
import CPR.Part62.OtherAndEnforcement
import CPR.Part08.Main
import CPR.Part23.Main

/-!
# Practice Direction 62: Arbitration

Supplements CPR Part 62.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part62/pd_part62>,
page "Updated: Tuesday, 28 November 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                      | Status |
|-----------|--------------------------------------------------------------|--------|
| 1.1–1.2   | Scope of Section I; "the 1996 Act"                           | structural |
| 1.3       | Ways of sending documents                                    | formalised |
| 2.1–2.2   | Starting a claim under the 1996 Act; the claim form          | formalised (linked to `Part62.SectionIClaim.startMethod`) |
| 2.3       | Courts of issue and lists; landlord and tenant and partnership disputes | formalised |
| 2.3A      | Appeals from a judge-arbitrator                              | formalised |
| 3.1–3.2   | Service at a solicitor's address; certificate within 7 days  | formalised (3.1 structural) |
| 4.1–4.3   | Arbitrator or ACAS: applying to be a defendant, representations | formalised |
| 5.1       | Inspection of the claim form only with permission            | formalised |
| 6.1–6.7   | Automatic directions: evidence, bundles, estimates, chronology, skeletons | formalised (6.4 structural) |
| 7.1–7.3   | Witness summonses under s 43 of the 1996 Act                 | formalised |
| 8.1       | Interim remedies under s 44 in an arbitration claim form     | formalised |
| 9.1       | Omitted                                                      | omitted (no text) |
| 10.1–10.2 | Decisions without a hearing; evidence after an extension under s 70(3) | formalised (10.1 structural; linked to `Part62.effectiveServiceDate`) |
| 11.1      | Form of an application under r 62.9(1)                       | formalised (linked to `Part62.Challenge`) |
| 12.1–12.15 | Applications for permission to appeal under s 69            | formalised (12.11–12.14 structural) |
| 13.1–14.1 | Section II: claims started in the Commercial Court           | formalised (linked to `Part62.OldLawClaim.commercialJudge`) |
| 15.1–16.1 | Section III: register of awards under the 1966 Act           | structural |

Counts: 14 formalised, 0 partial, 2 structural, 1 omitted.

## Source check

The rules cited in the practice direction (rr 6.15, 6.17, 62.4(1), 62.6(2),
62.9(1), Part 34) and the sections of the Arbitration Act 1996 it cites
(ss 9, 43, 44, 69, 70(3)) are current on legislation.gov.uk to 14 December
2026. Points in the text:

* [QA pd62-para2-3-list] Para 2.3(2) requires an arbitration claim form about
  a landlord and tenant or partnership dispute to be issued in "a Trusts and
  Probate List of the Business and Property Division". The list is the
  Property, Trusts and Probate List (r 64.1(3); PD 57AA).
* [QA pd62-para4-2] Para 4.2 refers to "an application under paragraph
  4.1(2)(a)". Para 4.1(2) is ACAS; the application to be made a defendant is
  in para 4.1(a), and is open to an arbitrator (4.1(1)) as well as ACAS.
* [QA pd62-para4-1-acas] Para 4.1(2) refers to the 1996 Act "as applied
  with modifications by the ACAS Arbitration Scheme (England and Wales)
  Order 2001", as r 62.1(2)(e) does. Article 3 of the ACAS Arbitration
  Scheme (Great Britain) Order 2004 (S.I. 2004/753) revoked the 2001 Order
  with effect from 6 April 2004 (`Recipient`).
* [QA pd62-para10-2] Para 10.2 gives a defendant 21 days from service of an
  order extending the s 70(3) time limit to file evidence. Under r 62.9(3)(c)
  the defendant's time for serving evidence runs as if the claim form had
  been served on the day the order is served, which with para 6.2(1) gives
  21 days after the last day for acknowledging service (`readings_differ`).
* [QA pd62-para12-6] Para 12.6(2) reads "for reasons not expressed (nor not
  fully expressed) in the award".
* [QA pd62-para12-2-justice] On the justice.gov.uk page, para 12.2(1) reads
  "with 1� line spacing": the page carries the Unicode replacement character
  (U+FFFD) where a figure (most likely "½") should be.

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)). The 7,
21 and 28 days of paras 3.2, 6.2, 6.3, 10.2, 11.1, 12.7 and 12.9 are
periods of more than 5 days, so every day counts. The "5 days" of para 6.5
and the "2 days" of para 6.6 are periods of 5 days or less, so Saturdays,
Sundays, bank holidays, Christmas Day and Good Friday do not count
(r 2.8(4)), and the days are clear days (r 2.8(3)).
-/

namespace CPR
namespace PD62

open Date Part02 Calendar

/-! ## Para 1.3: sending documents -/

/-- Para 1.3: where a rule provides for a document to be sent, it may be
sent by any of these means. -/
inductive SendMethod
  /-- (1) first class post. -/
  | firstClassPost
  /-- (2) a document exchange. -/
  | documentExchange
  /-- (3) fax, electronic mail or other electronic communication. -/
  | electronic
  /-- Any other means. -/
  | other
  deriving DecidableEq, Repr

def SendMethod.permitted : SendMethod → Bool
  | .other => false
  | _ => true

/-! ## Para 2: starting the claim -/

/-- Para 2.1 with r 62.3(1)–(2): an arbitration claim under the 1996 Act is
started by an arbitration claim form, except an application under s 9, which
is made by application notice. -/
theorem s9_by_notice : (Part62.SectionIClaim.application 9).startMethod = .applicationNotice := rfl

theorem s67_by_claim_form :
    (Part62.SectionIClaim.application 67).startMethod = .arbitrationClaimFormPart8 := rfl

/-- Para 2.3(1): the courts of issue in the table. -/
inductive IssueCourt
  /-- Admiralty and Commercial Registry at the Rolls Building, London. -/
  | admiraltyCommercialRegistry
  /-- Technology and Construction Court Registry, Rolls Building, London. -/
  | tccRegistry
  /-- A BPD DR where a Circuit Commercial Court is established. -/
  | bpdDRCircuitCommercial
  /-- A BPD DR, the claim form marked "Technology and Construction Court" in
  the top right-hand corner. -/
  | bpdDRMarkedTCC
  deriving DecidableEq, Repr

/-- The lists of para 2.3. -/
inductive ArbList
  | commercial
  | tcc
  | circuitCommercial
  /-- Para 2.3(2): the Property, Trusts and Probate List of the Business and
  Property Division ([QA pd62-para2-3-list]). -/
  | propertyTrustsProbate
  deriving DecidableEq, Repr

/-- Para 2.3(1): the list in which a claim issued at each court is entered. -/
def IssueCourt.list : IssueCourt → ArbList
  | .admiraltyCommercialRegistry => .commercial
  | .tccRegistry => .tcc
  | .bpdDRCircuitCommercial => .circuitCommercial
  | .bpdDRMarkedTCC => .tcc

/-- The specialist court whose Part applies with Part 62 (r 62.1(3)). -/
def ArbList.court : ArbList → Part62.Court
  | .commercial => .commercialCourt
  | .tcc => .technologyAndConstructionCourt
  | .circuitCommercial => .circuitCommercialCourt
  | .propertyTrustsProbate => .other

/-- A claim issued at the TCC registry is governed by Part 60 as well as
Part 62 (r 62.1(3)). -/
theorem tcc_registry_part60 : IssueCourt.tccRegistry.list.court.specialistPart = some 60 := rfl

/-- Para 2.3: where a claim form is issued, and so the list it enters.
Para 2.3(2) overrides the table for landlord and tenant and partnership
disputes. -/
def listFor (landlordTenantOrPartnership : Bool) (c : IssueCourt) : ArbList :=
  if landlordTenantOrPartnership then .propertyTrustsProbate else c.list

theorem lt_partnership_ptp (c : IssueCourt) : listFor true c = .propertyTrustsProbate := rfl

/-- Para 2.3A: an appeal, or application for permission to appeal, from a
judge-arbitrator is issued in the Civil Division of the Court of Appeal. -/
inductive Tribunal
  | judgeArbitrator
  | other
  deriving DecidableEq, Repr

inductive AppealVenue
  | courtOfAppealCivil
  | highCourt
  deriving DecidableEq, Repr

def appealVenue : Tribunal → AppealVenue
  | .judgeArbitrator => .courtOfAppealCivil
  | .other => .highCourt

/-! ## Para 3.2: certificate of service -/

/-- Para 3.2: where the claimant serves the arbitration claim form, the
certificate of service is filed within 7 days of service. -/
abbrev certificateInTime (cal : Calendar) (served filed : Date) : Prop :=
  withinDaysAfter cal 7 served filed

theorem certificateInTime_iff (cal : Calendar) (s f : Date) :
    certificateInTime cal s f ↔ s.num ≤ f.num ∧ f.num ≤ s.num + 7 :=
  withinDaysAfter_long cal (by decide) s f

/-! ## Para 4: arbitrators and ACAS -/

/-- Para 4.1: who may respond to an arbitration claim form sent to them. -/
inductive Recipient
  /-- (1) an arbitrator. -/
  | arbitrator
  /-- (2) ACAS, in a claim under the 1996 Act as applied by the ACAS
  Arbitration Scheme (England and Wales) Order 2001
  ([QA pd62-para4-1-acas]). -/
  | acas
  deriving DecidableEq, Repr

/-- Para 4.1(a)–(b): what the recipient may do. -/
inductive Response
  /-- (a) apply to be made a defendant. -/
  | applyToBeDefendant
  /-- (b) make representations under para 4.3. -/
  | representations
  deriving DecidableEq, Repr

/-- Para 4.1: an arbitrator or ACAS that has been sent a copy of the claim
form (including under r 62.6(2)) may make either response. -/
abbrev mayRespond (sentCopy : Bool) (_r : Recipient) (_x : Response) : Prop := sentCopy = true

/-- Para 4.2: service of an application to be made a defendant. It must be
served on the claimant and need not be served on anyone else.

[QA pd62-para4-2] Para 4.2 refers to "paragraph 4.1(2)(a)", which would
confine it to applications by ACAS. It is read as referring to para 4.1(a),
and so as applying to arbitrators too. -/
def applicationServiceComplies (_r : Recipient) (servedOnClaimant : Bool) : Bool := servedOnClaimant

theorem arbitrator_serves_claimant :
    applicationServiceComplies .arbitrator true = true := rfl

/-- Para 4.3: representations are made by filing written evidence or in
writing to the court. -/
inductive RepresentationForm
  | writtenEvidence
  | inWriting
  deriving DecidableEq, Repr

/-- Para 5.1: an arbitration claim form may be inspected only with the
court's permission. -/
abbrev mayInspect (permission : Bool) : Prop := permission = true

/-! ## Para 6: automatic directions (r 62.7(4)) -/

/-- Para 6.2: the last day for the defendant's written evidence: 21 days
after the date by which the defendant had to acknowledge service (6.2(1)),
or, where no acknowledgment is required, 21 days after service of the claim
form (6.2(2)). The acknowledgment period is that of r 8.3(1)(a) (14 days
after service of the claim form), which r 58.6(2) repeats for the Commercial
Court.

Modelling choice: the defendant is served within the jurisdiction, so the
14-day acknowledgment period of r 8.3(1)(a) applies. -/
def defendantEvidenceLastDay (claimFormServed : Date) (aosRequired : Bool) : Date :=
  if aosRequired then Part08.aosDeadline claimFormServed + 21 else claimFormServed + 21

/-- Where an acknowledgment is required, the defendant has 35 days from
service of the claim form. -/
theorem defendant_35_days (d : Date) : (defendantEvidenceLastDay d true).num = d.num + 35 := by
  simp [defendantEvidenceLastDay, Part08.aosDeadline]

/-- Para 6.3: the claimant's evidence in reply is due within 7 days after
service of the defendant's evidence. -/
def replyEvidenceLastDay (defendantEvidenceServed : Date) : Date := defendantEvidenceServed + 7

/-- Paras 6.5–6.6: the last day for a step required "not later than" `n`
days before the hearing (5 days for estimates and documents, 2 days for the
chronology, list of persons and skeleton). -/
def lastDayBeforeHearing (cal : Calendar) (n : Nat) (hearing : Date) : Option Date :=
  lastDayBefore cal n hearing

/-- Para 6.7: the defendant's skeleton is due not later than the day before
the hearing date. -/
def defendantSkeletonLastDay (hearing : Date) : Date := hearing.pred

/-- Paras 6.6(3) and 6.7: the contents of a skeleton argument. -/
structure SkeletonContents where
  /-- (a)/(1) the issues for decision. -/
  issues : Bool
  /-- (b)/(2) the grounds of relief (or opposing relief). -/
  grounds : Bool
  /-- (c)/(3) the submissions of fact with references to the evidence. -/
  facts : Bool
  /-- (d)/(4) the submissions of law with references to the authorities. -/
  law : Bool
  deriving DecidableEq, Repr

def SkeletonContents.complete (s : SkeletonContents) : Bool :=
  s.issues && s.grounds && s.facts && s.law

/-- Para 6.6: what the claimant files and serves 2 days before the hearing. -/
structure ClaimantHearingPapers where
  /-- (1) a chronology cross-referenced to the bundle. -/
  chronology : Bool
  /-- Whether a list of persons involved is necessary. -/
  personsListNeeded : Bool
  /-- (2) the list of persons involved. -/
  personsList : Bool
  /-- (3) the skeleton argument. -/
  skeleton : SkeletonContents
  deriving DecidableEq, Repr

def ClaimantHearingPapers.complete (p : ClaimantHearingPapers) : Bool :=
  p.chronology && (!p.personsListNeeded || p.personsList) && p.skeleton.complete

/-! ## Para 7: witness summonses under s 43 -/

/-- Paras 7.1–7.3: an application for a witness summons in support of
arbitral proceedings in England or Wales. -/
structure WitnessSummons where
  /-- 7.1: applied for in accordance with Part 34. -/
  underPart34 : Bool
  /-- 7.3(1): the tribunal has given permission. -/
  tribunalPermission : Bool
  /-- 7.3(2): the other parties agree. -/
  partiesAgree : Bool
  /-- 7.3: written evidence filed showing the permission or agreement. -/
  evidenceFiled : Bool
  deriving DecidableEq, Repr

/-- Para 7.3: the summons may be issued. -/
def WitnessSummons.mayIssue (w : WitnessSummons) : Bool :=
  w.underPart34 && (w.tribunalPermission || w.partiesAgree) && w.evidenceFiled

/-- Without the tribunal's permission or the parties' agreement, no summons
is issued (s 43(2) of the 1996 Act and para 7.3). -/
theorem needs_permission_or_agreement (w : WitnessSummons) (h1 : w.tribunalPermission = false)
    (h2 : w.partiesAgree = false) : w.mayIssue = false := by
  simp [WitnessSummons.mayIssue, h1, h2]

/-- Para 7.2: the application may be made at a district registry where the
witness's attendance is required within its district (as r 62.14 allows for
the old law). -/
abbrev mayApplyAtRegistry (attendanceInDistrict : Bool) : Prop := attendanceInDistrict = true

/-- Para 8.1: an application for an interim remedy under s 44 is made in an
arbitration claim form. -/
theorem s44_by_claim_form :
    (Part62.SectionIClaim.application 44).startMethod = .arbitrationClaimFormPart8 := rfl

/-! ## Para 10.2: evidence after the court extends the s 70(3) time limit -/

/-- Para 10.2 read on its own terms: 21 days from service of the order. -/
def para10_2LastDay (orderServed : Date) : Date := orderServed + 21

/-- r 62.9(3)(c) with para 6.2(1): the defendant's time for acknowledging
service and serving evidence runs as if the claim form had been served on
the day the order is served (`Part62.effectiveServiceDate`). -/
def r62_9LastDay (claimFormServed orderServed : Date) : Date :=
  defendantEvidenceLastDay (Part62.effectiveServiceDate claimFormServed (some orderServed)) true

/-- [QA pd62-para10-2] The two readings always differ by the 14 days of the
acknowledgment period. -/
theorem readings_differ (cf o : Date) :
    (r62_9LastDay cf o).num = (para10_2LastDay o).num + 14 := by
  simp [r62_9LastDay, para10_2LastDay, Part62.effectiveServiceDate, defendantEvidenceLastDay,
    Part08.aosDeadline]

/-- Modelling choice: para 10.2 is read as a direction of the kind para 6.1
allows ("unless the court orders otherwise") only where the order itself
says so. Otherwise r 62.9(3)(c) governs, and the defendant's evidence is due
on the later date. -/
def evidenceLastDay (cf o : Date) (orderSets21Days : Bool) : Date :=
  if orderSets21Days then para10_2LastDay o else r62_9LastDay cf o

/-! ## Para 11.1: applications to vary the 28 days -/

/-- Para 11.1: the form of an application under r 62.9(1). -/
inductive ExtensionForm
  /-- (1) a Part 23 application notice. -/
  | part23Notice
  /-- (2) a separately identified part of the arbitration claim form. -/
  | claimFormPart
  deriving DecidableEq, Repr

/-- Para 11.1: the required form, by whether the 28 days have expired. -/
def requiredForm (expired : Bool) : ExtensionForm :=
  if expired then .claimFormPart else .part23Notice

/-- An application in the para 11.1 form after expiry, stating its grounds,
satisfies r 62.9(3)(a) as modelled in `Part62.Challenge`. -/
theorem para11_after_expiry (c : Part62.Challenge) (d : Date)
    (happ : c.extensionAppliedOn = some d) (hgrounds : c.extensionInClaimFormWithGrounds = true) :
    c.extensionApplicationProper = true := by
  simp [Part62.Challenge.extensionApplicationProper, happ, hgrounds]

/-! ## Para 12: applications for permission to appeal -/

/-- Para 12.1: the contents of the arbitration claim form, beyond r 62.4(1). -/
structure PermissionClaimForm where
  /-- r 62.4(1) is met. -/
  r62_4 : Part62.ClaimFormContents
  /-- (1) the question of law is identified. -/
  questionIdentified : Bool
  /-- (2) the grounds (not the argument) are stated. -/
  groundsStated : Bool
  /-- (3) accompanied by a skeleton argument under para 12.2. -/
  skeleton : Bool
  /-- (4) the award is appended. -/
  awardAppended : Bool

def PermissionClaimForm.complete (f : PermissionClaimForm) : Bool :=
  f.r62_4.complete && f.questionIdentified && f.groundsStated && f.skeleton && f.awardAppended

/-- Para 12.2: the form of the skeleton argument. Line spacing is in halves
of a line, so 1½ is 3 ([QA pd62-para12-2-justice]). -/
structure PermissionSkeleton where
  fontPoints : Nat
  lineSpacingHalves : Nat
  pages : Nat
  /-- (3) an estimate of how long the court will need on the papers. -/
  timeEstimate : Bool
  /-- 12.3: the author has written to the court explaining why more than
  15 pages are needed. -/
  letterExplaining : Bool
  deriving DecidableEq, Repr

/-- Para 12.2(1), (3): the requirements expressed as "must". -/
def PermissionSkeleton.mustMet (s : PermissionSkeleton) : Bool :=
  s.fontPoints == 12 && s.lineSpacingHalves == 3 && s.timeEstimate

/-- Paras 12.2(2)–12.3: a skeleton over 15 pages is accompanied by a letter
explaining why. -/
def PermissionSkeleton.lengthMet (s : PermissionSkeleton) : Bool :=
  decide (s.pages ≤ 15) || s.letterExplaining

/-- A 15-page skeleton needs no letter; a 16-page one does. -/
example : (PermissionSkeleton.mk 12 3 15 true false).lengthMet = true := rfl
example : (PermissionSkeleton.mk 12 3 16 true false).lengthMet = false := rfl

/-- Para 12.4: the matters written evidence may go to. Evidence may be filed
only if necessary to show one of them, so far as not apparent from the
award. -/
inductive EvidenceMatter
  /-- (1) the determination will substantially affect a party's rights
  (s 69(3)(a)). -/
  | substantialEffect
  /-- (2) the tribunal was asked to determine the question (s 69(3)(b)). -/
  | tribunalAsked
  /-- (3) the question is of general public importance (s 69(3)(c)(ii)). -/
  | publicImportance
  /-- (4) it is just and proper for the court to decide (s 69(3)(d)). -/
  | justAndProper
  deriving DecidableEq, Repr

/-- Para 12.4: evidence is permitted only if necessary to show a listed
matter not apparent from the award. -/
abbrev evidencePermitted (m : Option EvidenceMatter) (apparentFromAward : Bool) : Prop :=
  m.isSome = true ∧ apparentFromAward = false

/-- Para 12.5: the arbitration documents that may go before the court. -/
inductive ArbitrationDocument
  /-- (1) the award. -/
  | award
  /-- (2) a document referred to in the award that the court needs to read
  to decide the question of law (such as the contract). -/
  | referredToAndNeeded
  /-- Any other document adduced in or produced for the arbitration. -/
  | other
  deriving DecidableEq, Repr

/-- Para 12.5: unless it is disputed whether the tribunal was asked to
determine the question, only (1) and (2) may go before the court. Para 12.10
lets a party seek more by writing to the court. -/
def documentAdmissible (tribunalAskedDisputed : Bool) : ArbitrationDocument → Bool
  | .other => tribunalAskedDisputed
  | _ => true

/-- Para 12.6: the respondent's notice. -/
structure RespondentsNotice where
  /-- (1) the grounds (not the argument) on which the respondent opposes
  permission or will resist the appeal. -/
  grounds : Bool
  /-- (2) whether the respondent contends that the award should be upheld for
  reasons not expressed, or not fully expressed, in the award
  ([QA pd62-para12-6]). -/
  statesWhetherOtherReasons : Bool
  /-- (2) if so, the reasons (not the argument). -/
  contendsOtherReasons : Bool
  reasonsGiven : Bool
  /-- 12.7: accompanied by a skeleton argument complying with para 12.2. -/
  skeleton : Bool
  deriving DecidableEq, Repr

def RespondentsNotice.complete (n : RespondentsNotice) : Bool :=
  n.grounds && n.statesWhetherOtherReasons && (!n.contendsOtherReasons || n.reasonsGiven)
    && n.skeleton

/-- Para 12.7: the respondent's notice is due 21 days after the date by which
the respondent had to acknowledge service. -/
def respondentsNoticeLastDay (claimFormServed : Date) : Date :=
  Part08.aosDeadline claimFormServed + 21

/-- Para 12.9: any reply is due within 7 days after service of the
respondent's notice. -/
def replyLastDay (noticeServed : Date) : Date := noticeServed + 7

/-- Para 12.15: the bundle for the hearing of an appeal. -/
inductive AppealBundleItem
  | claimForm
  | respondentsNotice
  | para12_5Documents
  | permissionOrder
  | skeletons
  | other
  deriving DecidableEq, Repr

/-- Para 12.15: the bundle should contain only the listed items. -/
def AppealBundleItem.permitted : AppealBundleItem → Bool
  | .other => false
  | _ => true

/-! ## Paras 13–16: Sections II and III -/

/-- Para 14.1: a Section II claim is started in the Commercial Court and, if
heard by a judge, heard by a Commercial Court judge unless that judge
directs otherwise. r 62.12 says the same for the claims it lists. -/
theorem para14_1_matches_r62_12 :
    Part62.OldLawClaim.appeal1979s1_2.commercialJudge = true := rfl

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Claim form served on Monday 1 March 2027: the defendant's evidence is due
by Monday 5 April 2027 (14 days to acknowledge, then 21 days). -/
example : defendantEvidenceLastDay (ymd 2027 3 1) true = ymd 2027 4 5 := by decide
example : defendantEvidenceLastDay (ymd 2027 3 1) false = ymd 2027 3 22 := by decide

/-- [QA pd62-para10-2] An order extending time served on Monday 1 March
2027: para 10.2 gives the defendant until Monday 22 March; r 62.9(3)(c) with
para 6.2(1) gives until Monday 5 April. -/
example : para10_2LastDay (ymd 2027 3 1) = ymd 2027 3 22 := by decide
example : r62_9LastDay (ymd 2027 1 4) (ymd 2027 3 1) = ymd 2027 4 5 := by decide

/-- For a hearing on Wednesday 31 March 2027, Good Friday (26 March), the
weekend and Easter Monday (29 March) do not count. The 5 clear days of
para 6.5 are 22–25 and 30 March, so the last day for estimates and documents
is Sunday 21 March (in practice Friday 19 March, the court office being
closed at the weekend). The 2 clear days of para 6.6 are 25 and 30 March, so
the chronology and skeleton are due on Wednesday 24 March. The defendant's
skeleton (para 6.7) is due on Tuesday 30 March. -/
example : lastDayBeforeHearing ew 5 (ymd 2027 3 31) = some (ymd 2027 3 21) := by decide
example : lastDayBeforeHearing ew 2 (ymd 2027 3 31) = some (ymd 2027 3 24) := by decide
example : defendantSkeletonLastDay (ymd 2027 3 31) = ymd 2027 3 30 := by decide

/-- A certificate of service for a claim form served on Wednesday 22
December 2027 must be filed by Wednesday 29 December. -/
example : certificateInTime ew (ymd 2027 12 22) (ymd 2027 12 29) := by decide
example : ¬ certificateInTime ew (ymd 2027 12 22) (ymd 2027 12 30) := by decide

end PD62
end CPR
