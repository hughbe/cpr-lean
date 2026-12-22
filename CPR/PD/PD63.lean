import CPR.Part63.Main
import CPR.Part63.IPEC
import CPR.Part23.Main

/-!
# Practice Direction 63: Intellectual Property Claims

Supplements CPR Part 63.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part63/pd_part63>,
page "Updated: Thursday, 1 October 2020", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para        | Subject                                                     | Status |
|-------------|-------------------------------------------------------------|--------|
| 1.1         | The five Sections                                           | structural |
| 2.1         | Scope of Section I                                          | formalised (linked to `Part63.Right.sectionI`) |
| 3.1         | Marking of the claim form; patent or design number          | formalised |
| 4.1–4.6     | Particulars of infringement and Grounds of Invalidity       | formalised (linked to `Part63.Particulars63_6`; 4.5 structural) |
| 5.1         | Which paragraphs of PD 29 apply                             | formalised |
| 5.2         | Case management by a judge or a Master; the Master's matters | formalised |
| 5.3–5.7     | Applying for a case management conference                   | formalised |
| 5.8–5.9     | Application notices and CMC bundle 4 days before            | formalised |
| 5.10        | Scientific adviser; technology primer                       | structural |
| 5.11        | Certificate for a trial date                                | formalised |
| 5.12        | Updating the CMC bundle 7 days before a later hearing       | formalised |
| 6.1–6.3     | Disclosure: product or process description; priority window; commercial success | formalised |
| 7.1–7.3     | Experiments: notices, 21 days                               | formalised |
| 8.1         | Models and apparatus                                        | structural |
| 9.1–9.3     | Time estimates, trial bundle, reading guide, timetable      | formalised |
| 10.1–10.2   | Applications to amend a patent (r 63.10)                    | formalised |
| 11.1–11.4   | Requests to limit a European patent (UK)                    | formalised |
| 12.1        | Employees' compensation: directions at the CMC              | structural |
| 13.1–13.2   | Communication of information to the European Patent Office  | formalised |
| 14.1–14.2   | Orders affecting the register: service on the Comptroller   | formalised |
| 15.1–15.5   | Omitted                                                     | omitted (no text) |
| 16.1        | The other intellectual property rights of r 63.13           | formalised (linked to `Part63.Right`) |
| 17.1–17.2   | Marking of Section II claim forms                           | formalised |
| 18.1–18.4   | References by the registrar or the Comptroller: 14 days     | formalised (linked to `Part63.Reference`) |
| 19.1        | Applications under s 19 of the 1994 Act                     | formalised |
| 20.1        | Orders affecting the register of trade marks                | formalised |
| 21.1–21.5   | Omitted                                                     | omitted (no text) |
| 22.1        | Additional damages                                          | formalised |
| 23.1        | Delivery up or forfeiture under the 1988 Act                | formalised |
| 24.1–24.2   | Association rights                                          | formalised |
| 25.1–25.4   | References by an appointed person: 14 days                  | formalised (linked to `Part63.Reference`) |
| 26.1–26.2   | Costs of delivery up; publication of judgments              | formalised |
| 27.1–27.2   | IPEC: which paragraphs apply                                | formalised |
| 28.1        | IPEC: Grounds of Invalidity in the statement of case        | formalised |
| 29.1–29.2   | IPEC: orders at the CMC                                     | formalised |
| 30.1        | IPEC: hearings of applications                              | formalised |
| 31.1–31.2   | IPEC: determination; 2-day trial                            | formalised (31.1 structural) |
| 32.1–32.3   | IPEC small claims: which paragraphs apply                   | formalised |

Counts: 32 formalised, 0 partial, 4 structural, 2 omitted.

## Source check

The rules cited in the practice direction (rr 35.15, 63.5, 63.6, 63.8, 63.9,
63.10(3), 63.12, 63.13, 63.23, 63.25(3)) are current on legislation.gov.uk
to 14 December 2026, as are the court names in paras 3.1 and 25.1 ("Business
and Property Division Patents Court", "a General IP List of the Business and
Property Division"; r 63.1(2)(f), r 63.16(2)). PD 29 paras 5, 5.9 and 7,
cited in para 5.1, are as described. Points in the text:

* [QA pd63-para30-1] Para 30.1 says that an IPEC application hearing is
  conducted by telephone or video conference "in accordance with paragraphs
  6.2 to 7 of Practice Direction 23A". In the current PD 23A, paras 6.1 to
  6.3 are about hearings in person or remotely, para 6.4 is about filing
  documents before a hearing, para 6.5 about case summaries and draft
  orders, and para 7 about evidence. The range cited therefore takes in
  provisions on documents and evidence, and leaves out para 6.1, which
  begins PD 23A's provisions on remote hearings.
* [QA pd63-para32-2] Para 32.2(1) applies paras "21.1 to 21.5" to a claim
  allocated to the small claims track in the IPEC. The page prints "21.1 to
  21.5 Omitted", and the contents table lists para 21.1 as "Omitted", so
  the reference has nothing to apply (`smallClaimParas`).
* [QA pd63-para4-4] Para 4.4(1) excepts the case where the date and means
  of publication are "clear from the fact of the matter". The exception
  concerns matter made available "by written description"; "face" appears to
  be meant (`PriorArt`).

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)). The 7,
14, 21 and 28 days of paras 5.3, 5.4, 5.12, 6.1(1)(a), 7.1, 7.2, 9.1, 11.2,
14.1, 18.2 and 25.2 are periods of more than 5 days, so every day counts. The "4 days"
of paras 5.8, 5.9 and 9.2 and the "two days" of para 10.2 are periods of
5 days or less, so Saturdays, Sundays, bank holidays, Christmas Day and Good
Friday do not count (r 2.8(4)), and the days are clear days (r 2.8(3)).
-/

namespace CPR
namespace PD63

open Date Part02 Calendar

/-! ## Paras 2–3: Section I claims and the claim form -/

/-- Para 2.1: Section I of this practice direction applies to the claims
within Section I of Part 63 (r 63.2). -/
abbrev sectionIApplies (r : Part63.Right) : Prop := r.sectionI = true

/-- Para 3.1(a): the court named in the marking. -/
inductive SectionICourt
  | patentsCourt
  | ipec
  deriving DecidableEq, Repr

/-- Para 3.1(a): the words marked in the top right-hand corner below the
title of the court. -/
def SectionICourt.marking : SectionICourt → String
  | .patentsCourt => "Business and Property Division Patents Court"
  | .ipec => "Business and Property Division Intellectual Property Enterprise Court"

/-- r 63.2(2): Section I claims start in the Patents Court or the IPEC, the
two courts para 3.1 provides markings for. -/
def SectionICourt.venue : SectionICourt → Part63.Venue
  | .patentsCourt => .patentsCourt
  | .ipec => .ipec

theorem marking_courts_permitted (r : Part63.Right) (h : r.sectionI = true) (c : SectionICourt) :
    Part63.mayStartIn r c.venue := by
  cases c <;> simp [SectionICourt.venue, Part63.mayStartIn, Part63.startVenues, h]

/-- Para 3.1: the claim form. -/
structure SectionIClaimForm where
  /-- (a) marked for its court. -/
  marked : Bool
  /-- (b) states the number of any patent or registered design concerned. -/
  numberStated : Bool
  deriving DecidableEq, Repr

def SectionIClaimForm.complies (f : SectionIClaimForm) : Bool := f.marked && f.numberStated

/-! ## Para 4: statements of case in infringement and validity claims -/

/-- Para 4.1: particulars in a claim for infringement of a patent. -/
structure InfringementParticulars where
  /-- (1)(a) which claims of the patent are alleged to be infringed. -/
  claimsIdentified : Bool
  /-- (1)(b) at least one example of each type of infringement alleged. -/
  examplesGiven : Bool
  /-- (2) copies (and any needed translations) of the documents referred to
  are served with the statement of case. -/
  documentsServed : Bool
  deriving DecidableEq, Repr

def InfringementParticulars.complete (p : InfringementParticulars) : Bool :=
  p.claimsIdentified && p.examplesGiven && p.documentsServed

/-- Para 4.3: the allegations in Grounds of Invalidity that call for further
particulars. -/
inductive InvalidityAllegation
  /-- (1) lack of novelty or inventive step. -/
  | noveltyOrInventiveStep
  /-- (2) insufficiency. -/
  | insufficiency
  /-- (3) a registered design not new or lacking individual character. -/
  | designNotNew
  /-- Any other ground. -/
  | other
  deriving DecidableEq, Repr

/-- Para 4.4: the way prior matter or a prior design was made available to
the public.

[QA pd63-para4-4] Para 4.4(1) reads "unless this is clear from the fact of
the matter"; it is read as "the face of the matter". -/
inductive PriorArt
  /-- (1) by written description: the date and means, unless clear from the
  matter. -/
  | written (dateAndMeansGiven clearFromMatter : Bool)
  /-- (2) by use: date(s), names of users, place, written material, apparatus,
  and all facts relied on. -/
  | use (dates names place writtenMaterial apparatus facts : Bool)
  deriving DecidableEq, Repr

def PriorArt.detailsComplete : PriorArt → Bool
  | .written d c => d || c
  | .use a b c d e f => a && b && c && d && e && f

/-- Para 4.2: the Grounds of Invalidity. -/
structure GroundsOfInvalidity where
  /-- (1)(a)–(b) the statement of case gives the remedy and the issues
  other than validity. -/
  remedyAndOtherIssues : Bool
  /-- (2) a separate document headed "Grounds of Invalidity" forming part of
  the statement of case (in the IPEC, para 28.1: in the statement of case
  itself). -/
  separateDocument : Bool
  /-- (2)(a) the grounds on which validity is challenged. -/
  groundsSpecified : Bool
  /-- (2)(b) particulars defining every issue, including any priority date
  challenge. -/
  issuesDefined : Bool
  /-- (3) copies (and translations) of the documents referred to. -/
  documentsServed : Bool
  /-- Para 4.3: the allegations made, each with its prior art (if any). -/
  allegations : List (InvalidityAllegation × Option PriorArt)
  /-- 4.3(2): the particulars state, if appropriate, which examples cannot be
  made to work. -/
  insufficiencyExamples : Bool
  deriving DecidableEq, Repr

/-- Paras 4.3–4.4: each allegation carries the particulars it needs. -/
def allegationParticularsOk (insuffExamples : Bool) :
    InvalidityAllegation × Option PriorArt → Bool
  | (.noveltyOrInventiveStep, some a) => a.detailsComplete
  | (.designNotNew, some a) => a.detailsComplete
  | (.noveltyOrInventiveStep, none) => false
  | (.designNotNew, none) => false
  | (.insufficiency, _) => insuffExamples
  | (.other, _) => true

/-- Paras 4.2–4.4 (and 28.1 in the IPEC): the Grounds of Invalidity are
complete. -/
def GroundsOfInvalidity.complete (inIPEC : Bool) (g : GroundsOfInvalidity) : Bool :=
  g.remedyAndOtherIssues && (inIPEC || g.separateDocument) && g.groundsSpecified
    && g.issuesDefined && g.documentsServed
    && g.allegations.all (allegationParticularsOk g.insufficiencyExamples)

/-- A lack-of-novelty allegation with no prior art identified is never
properly particularised (para 4.3(1)). -/
theorem novelty_needs_prior_art (ipec : Bool) (g : GroundsOfInvalidity)
    (h : (InvalidityAllegation.noveltyOrInventiveStep, none) ∈ g.allegations) :
    g.complete ipec = false := by
  have : g.allegations.all (allegationParticularsOk g.insufficiencyExamples) = false := by
    rw [List.all_eq_false]; exact ⟨_, h, by simp [allegationParticularsOk]⟩
  simp [GroundsOfInvalidity.complete, this]

/-- Para 4.6: a party relying on commercial success against an inventive
step attack states the grounds in its statement of case. -/
def commercialSuccessPleaded (relies stated : Bool) : Bool := !relies || stated

/-- r 63.6: the PD 63 particulars are given where infringement particulars
and Grounds of Invalidity are complete. -/
def toR63_6 (infringementOrValidity : Bool) (pdComplete : Bool) : Part63.Particulars63_6 :=
  ⟨infringementOrValidity, pdComplete⟩

theorem complete_meets_r63_6 (b : Bool) : (toR63_6 b true).compliant := fun _ => rfl

/-! ## Para 5: case management -/

/-- Para 5.1: the paragraphs of PD 29 that apply, given as (paragraph,
sub-paragraph). Only para 5 (except 5.9) and para 7 apply. -/
def pd29Applies (para : Nat) (sub : Option Nat) : Bool :=
  (para == 5 && sub != some 9) || para == 7

example : pd29Applies 5 (some 3) = true ∧ pd29Applies 5 (some 9) = false ∧
    pd29Applies 7 none = true ∧ pd29Applies 8 none = false := by decide

/-- Para 5.2(2): the matters a Master may deal with in the Patents Court
(as in PD 2B para 7B.1(b)). -/
inductive MasterMatter
  /-- (a) orders by way of settlement, except settlement of procedural
  disputes. -/
  | settlement
  /-- (b) extension of time. -/
  | extensionOfTime
  /-- (c) permission to serve out of the jurisdiction. -/
  | serviceOut
  /-- (d) security for costs. -/
  | securityForCosts
  /-- (e) other matters as directed by a judge. -/
  | directedByJudge
  /-- (f) enforcement of money judgments. -/
  | moneyEnforcement
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

def MasterMatter.masterMay : MasterMatter → Bool
  | .other => false
  | _ => true

/-- Paras 5.3–5.4: the event from which the claimant's 14 days run. -/
inductive CMCTrigger
  /-- 5.3: all defendants who intend to file and serve a defence have done
  so (the last on the given day). -/
  | defencesDone (d : Date)
  /-- 5.4: the claim was transferred on the given day; `cmcDealtWith` says
  whether the court held or gave directions for a CMC when transferring. -/
  | transferred (d : Date) (cmcDealtWith : Bool)
  deriving DecidableEq, Repr

/-- Paras 5.3–5.4: the last day for the claimant's application for a CMC, if
one is required. -/
def CMCTrigger.lastDay : CMCTrigger → Option Date
  | .defencesDone d => some (d + 14)
  | .transferred d false => some (d + 14)
  | .transferred _ true => none

/-- Para 5.6: any other party may apply if the claimant has not applied in
accordance with paras 5.3–5.4. -/
def otherPartyMayApply (t : CMCTrigger) (claimantApplied : Option Date) (today : Date) : Bool :=
  match t.lastDay with
  | some l => decide (l.num < today.num) && (claimantApplied.all fun a => decide (l.num < a.num))
  | none => false

/-- Paras 5.8–5.9 and 9.2: the last day for a step required "not less than"
or "at least" `n` days before a hearing on `hearing`. -/
def lastDayBeforeHearing (cal : Calendar) (n : Nat) (hearing : Date) : Option Date :=
  lastDayBefore cal n hearing

/-- Para 5.9: the case management bundle. -/
structure CMCBundle where
  /-- (1) the claim form. -/
  claimForm : Bool
  /-- (2) all other statements of case (or their summaries, if filed),
  excluding schedules. -/
  statementsOfCase : Bool
  /-- (3) any agreed or ordered pre-trial timetable. -/
  timetableIfAny : Bool
  /-- (4) the principal orders of the court. -/
  principalOrders : Bool
  /-- (5) any written agreement on disclosure. -/
  disclosureAgreementIfAny : Bool
  deriving DecidableEq, Repr

def CMCBundle.complete (b : CMCBundle) : Bool :=
  b.claimForm && b.statementsOfCase && b.timetableIfAny && b.principalOrders
    && b.disclosureAgreementIfAny

/-- Para 5.11: the certificate applying for a trial date. -/
structure TrialCertificate where
  /-- (1) the estimated length of the trial. -/
  lengthEstimate : Bool
  /-- (2) the judge's reading time. -/
  readingTime : Bool
  /-- (3) the area of technology. -/
  technologyArea : Bool
  /-- (4) the complexity of the technical issues, on a scale of 1 (least) to
  5 (most). -/
  complexity : Nat
  deriving DecidableEq, Repr

def TrialCertificate.complete (c : TrialCertificate) : Bool :=
  c.lengthEstimate && c.readingTime && c.technologyArea && decide (1 ≤ c.complexity)
    && decide (c.complexity ≤ 5)

example : (TrialCertificate.mk true true true 6).complete = false := rfl

/-- Para 5.12: revisions to the CMC bundle are made at least 7 days before a
later hearing at which directions may be given. -/
abbrev bundleRevisedInTime (cal : Calendar) (hearing d : Date) : Prop :=
  atLeastDaysBefore cal 7 hearing d

/-! ## Para 6: disclosure -/

/-- Para 6.1(1): the defendant's product or process description route. -/
structure ProductDescription where
  /-- The date for service of a list of documents. -/
  listDate : Date
  /-- The day the defendant notified its intention to serve full
  particulars. -/
  notified : Option Date
  /-- The day the particulars and drawings were served. -/
  served : Option Date
  /-- 6.2: the particulars come with a signed statement by a person
  personally acquainted with the facts, verifying them and accepting
  possible cross-examination. -/
  signedStatement : Bool
  deriving DecidableEq, Repr

/-- Para 6.1(1): standard disclosure does not extend to documents about
infringement where the defendant gave notice at least 21 days before the
list date and served the particulars on or before it (with the para 6.2
statement). -/
abbrev ProductDescription.excludesInfringementDocs (cal : Calendar) (p : ProductDescription) :
    Prop :=
  (∃ n, p.notified = some n ∧ atLeastDaysBefore cal 21 p.listDate n) ∧
    (∃ s, p.served = some s ∧ s.num ≤ p.listDate.num) ∧ p.signedStatement = true

/-- Para 6.1(2): a document about validity is within standard disclosure only
if it came into existence in the period from two years before to two years
after the earliest claimed priority date. Two years are 24 calendar months
(r 2.10). -/
def inPriorityWindow (priority docDate : Date) : Bool :=
  decide (priority.num ≤ (docDate.addMonths 24).num) &&
    decide (docDate.num ≤ (priority.addMonths 24).num)

/-- Para 6.3: the schedule on commercial success. -/
inductive SuccessSubject
  | product
  | process
  deriving DecidableEq, Repr

/-- Para 6.3(1)(a)–(d) and (2)(a)–(d) each require four items:
identification, sales or revenue, equivalent prior sales or revenue, and
supporting expenditure. -/
structure SuccessSchedule where
  subject : SuccessSubject
  identification : Bool
  salesOrRevenue : Bool
  priorEquivalent : Bool
  expenditure : Bool
  deriving DecidableEq, Repr

def SuccessSchedule.complete (s : SuccessSchedule) : Bool :=
  s.identification && s.salesOrRevenue && s.priorEquivalent && s.expenditure

/-! ## Para 7: experiments -/

/-- Para 7.1: the notice of experiments is served at least 21 days before
service of the application notice for directions (unless the court directs
another time). -/
abbrev experimentNoticeInTime (cal : Calendar) (directionsNotice served : Date) : Prop :=
  atLeastDaysBefore cal 21 directionsNotice served

/-- Para 7.2(1): the response, stating whether each fact is admitted, is
served within 21 days after service of the notice. -/
abbrev experimentResponseInTime (cal : Calendar) (noticeServed d : Date) : Prop :=
  withinDaysAfter cal 21 noticeServed d

/-- Para 7.3: a party must apply for permission and directions where a fact
it seeks to prove by experiment is not admitted. -/
def mustApplyForPermission (allAdmitted : Bool) : Bool := !allAdmitted

/-! ## Para 9: before trial -/

/-- Para 9.1: time estimates for oral submissions, examination in chief and
cross-examination are due not less than one week (7 days) before trial. -/
abbrev estimatesInTime (cal : Calendar) (trial d : Date) : Prop :=
  atLeastDaysBefore cal 7 trial d

/-- Para 9.2: what the claimant files at least four days before trial. -/
structure TrialFilings where
  /-- (1) the trial bundle. -/
  bundle : Bool
  /-- (2) a reading guide for the judge (9.3: short, setting out issues and
  reading, identifying authorities, with no argument). -/
  readingGuide : Bool
  /-- (3) a detailed trial timetable. -/
  timetable : Bool
  deriving DecidableEq, Repr

/-- Para 9.2, with para 27.2 disapplying 9.2(3) in the IPEC. -/
def TrialFilings.complete (inIPEC : Bool) (f : TrialFilings) : Bool :=
  f.bundle && f.readingGuide && (inIPEC || f.timetable)

/-! ## Paras 10–11: amendment and limitation of patents -/

/-- Para 10.2: who files and serves a statement of the directions sought not
later than two days before the first hearing. -/
inductive Para10Party
  | applicant
  | comptroller (wishesToBeHeard : Bool)
  | party
  | opponent
  deriving DecidableEq, Repr

def Para10Party.mustFile : Para10Party → Bool
  | .comptroller w => w
  | _ => true

/-- Para 11.2: the proprietor serves a copy of the intended request under
art 105a EPC at least 28 days before filing it with the European Patent
Office. -/
abbrev limitationNoticeInTime (cal : Calendar) (filedAtEPO served : Date) : Prop :=
  atLeastDaysBefore cal 28 filedAtEPO served

theorem limitationNoticeInTime_iff (cal : Calendar) (f s : Date) :
    limitationNoticeInTime cal f s ↔ s.num + 29 ≤ f.num :=
  atLeastDaysBefore_long cal (by decide) f s

/-- Para 13.2: before authorising communication of information to the EPO or
a competent authority, the court lets any party who may be affected make
representations. -/
abbrev mayAuthoriseCommunication (affectedPartiesHeard : Bool) : Prop :=
  affectedPartiesHeard = true

/-- Paras 14.1–14.2 (and 20.1 for trade marks): the party in whose favour an
order affecting the validity of a register entry is made serves it on the
Comptroller within 14 days; where several parties benefit, the court
directs which of them does so.

Modelling choice: para 14.1 says "within 14 days" without naming the event
from which the days run. The period is taken to run from the day the order
is made. -/
abbrev orderServedInTime (cal : Calendar) (made served : Date) : Prop :=
  withinDaysAfter cal 14 made served

/-! ## Para 16: the other rights of r 63.13 -/

/-- Para 16.1: the other intellectual property rights referred to in
r 63.13. -/
inductive OtherRight
  /-- (1) -/ | copyright
  /-- (2) -/ | performances
  /-- (3) rights under Part VII of the 1988 Act. -/ | cdpaPartVII
  /-- (4) design right under Part III of the 1988 Act. -/ | designRight
  /-- (5) -/ | unregisteredCommunityDesign
  /-- (5A) -/ | supplementaryUnregisteredDesign
  /-- (6) association rights, including the Birmingham Commonwealth Games
  right. -/ | association
  /-- (7) -/ | moral
  /-- (8) -/ | database
  /-- (9) -/ | unauthorisedDecryption
  /-- (10) -/ | hallmarks
  /-- (11) technical trade secrets. -/ | technicalTradeSecrets
  /-- (12) -/ | passingOff
  /-- (13) designations of origin, geographical indications, traditional
  speciality guarantees. -/ | designations
  /-- (14) -/ | registeredTradeMarks
  deriving DecidableEq, Repr

/-- The classification in `Part63.Right`. -/
def OtherRight.toRight : OtherRight → Part63.Right
  | .copyright => .copyright
  | .designRight => .designRight
  | .passingOff => .passingOff
  | .registeredTradeMarks => .registeredTradeMark
  | _ => .otherPD63

/-- Every right in para 16.1 is a Section II right, so a claim about it must
start in a General IP List, the IPEC or the County Court, never the Patents
Court (r 63.13). -/
theorem para16_sectionII (r : OtherRight) : r.toRight.sectionII = true := by
  cases r <;> rfl

theorem para16_not_patents_court (r : OtherRight) :
    ¬ Part63.mayStartIn r.toRight .patentsCourt := by
  cases r <;> decide

/-! ## Paras 17–25: Section II and Section III -/

/-- Para 17.1: the marking "Intellectual Property" is required except in the
IPEC. Para 17.2: a trade mark claim states the registration number. -/
def ipMarkingRequired (inIPEC : Bool) : Bool := !inIPEC

/-- Paras 18.2–18.4 and 25.2–25.4: a reference by the registrar, the
Comptroller or an appointed person. The person must start a claim (or file
a claim form) within 14 days of notification of the decision to refer, or
any extended period; the extension may be granted after the period has
expired. These are the terms of r 63.11(2)–(4), so `Part63.Reference` is
reused with its last day. -/
def referenceLastDay (notified : Date) (extendedTo : Option Date) : Date :=
  (Part63.Reference.mk .declinesQuestion notified none extendedTo).lastDay

/-- Without an extension the last day is the 14th day after notification. -/
theorem referenceLastDay_none (n : Date) : referenceLastDay n none = n + 14 := rfl

/-- Paras 18.3, 25.3: deemed abandonment, on the same terms as
r 63.11(3). -/
abbrev deemedAbandoned (notified : Date) (started extendedTo : Option Date) (t : Date) : Prop :=
  (Part63.Reference.mk .declinesQuestion notified started extendedTo).deemedAbandonedOn t

/-- Paras 19.1, 23.1, 24.1–24.2: on applications for delivery up,
forfeiture and similar orders, the claim form or application notice is
served on all identifiable persons with an interest in the goods. -/
abbrev interestedPersonsServed (identifiable served : List Nat) : Prop :=
  ∀ x ∈ identifiable, x ∈ served

/-- Para 22.1: a claim for additional damages under s 97(2), 191J(2) or
229(3) of the 1988 Act is pleaded with a statement to that effect and the
grounds. -/
def additionalDamagesPleaded (claimed statement grounds : Bool) : Bool :=
  !claimed || (statement && grounds)

/-- Para 26.1: the person against whom an order for delivery up or
destruction is made pays the costs of complying, unless the court orders
otherwise. -/
def complianceCostsOnInfringer (courtOrdersOtherwise : Bool) : Bool := !courtOrdersOtherwise

/-- Para 26.2: an order for publication of the judgment at the infringer's
expense needs a finding of infringement and a request by the applicant. -/
abbrev mayOrderPublication (infringed requested : Bool) : Prop :=
  infringed = true ∧ requested = true

/-! ## Section V: the Intellectual Property Enterprise Court -/

/-- Para 27.2: paragraphs of this practice direction that do not apply in
the IPEC: 5.2 and 5.10 to 9.1. Paragraphs are given as
(number × 100 + sub-number), so 5.10 is 510 and 9.1 is 901. Para 27.2 also
disapplies para 9.2(3), a sub-paragraph, which `TrialFilings.complete`
models. -/
def disappliedInIPEC (p : Nat) : Bool :=
  p == 502 || (510 ≤ p && p ≤ 901)

example : disappliedInIPEC 502 = true ∧ disappliedInIPEC 509 = false ∧
    disappliedInIPEC 601 = true ∧ disappliedInIPEC 902 = false := by decide

/-- Para 29.1: the orders the court may make at the IPEC CMC. -/
inductive IPECOrder
  | specificDisclosure
  | productOrProcessDescription
  | experiments
  | witnessStatements
  | expertsReports
  | crossExamination
  | writtenSubmissions
  deriving DecidableEq, Repr

/-- Para 29.2: an order under para 29.1 is made only for specific and
identified issues, and only if the likely value in resolving them justifies
the cost.
r 63.23(2) then excludes further material save in exceptional
circumstances. -/
abbrev mayMakeIPECOrder (specificIssues benefitJustifiesCost : Bool) (_o : IPECOrder) : Prop :=
  specificIssues = true ∧ benefitJustifiesCost = true

/-- Para 30.1: how an IPEC application hearing is conducted, where r 63.25(3)
calls for one ([QA pd63-para30-1]). -/
inductive IPECHearingMode
  | telephoneOrVideo
  | inPerson
  deriving DecidableEq, Repr

def ipecHearingMode (inPersonMoreCostEffectiveOrNecessary : Bool) : IPECHearingMode :=
  if inPersonMoreCostEffectiveOrNecessary then .inPerson else .telephoneOrVideo

/-- r 63.25(3) with para 30.1: no hearing unless the court considers one
necessary; if it does, by telephone or video unless an in-person hearing is
more cost effective or otherwise necessary. -/
def ipecApplicationHearing (necessary inPersonBetter : Bool) : Option IPECHearingMode :=
  if Part63.hearingHeld necessary then some (ipecHearingMode inPersonBetter) else none

theorem no_hearing_by_default (b : Bool) : ipecApplicationHearing false b = none := rfl

/-- Para 31.2: the court endeavours to keep an IPEC trial to no more than
2 days. -/
def trialTargetDays : Nat := 2

/-- Para 32.2: the paragraphs that apply to an IPEC small claim, as
(number × 100 + sub-number). Para 32.3: no others.

[QA pd63-para32-2] Para 32.2(1) lists paras 21.1 to 21.5, which the page
prints as omitted. -/
def smallClaimParas : List Nat :=
  [1601, 1701, 1702, 1901, 2001, 2101, 2102, 2103, 2104, 2105, 2201, 2301, 2401,
   2601, 2602, 3001, 3101]

/-- No provision of para 1.1, Section I (paras 2–15) or Section III
(para 25), and none of paras 27–29, applies to an IPEC small claim. -/
theorem small_claims_sections :
    smallClaimParas.all (fun p => 1600 ≤ p && !(2500 ≤ p && p < 2600) && !(2700 ≤ p && p < 3000))
      = true := by decide

/-- Para 32.2 applies para 24.1 but not 24.2 (the Birmingham Commonwealth
Games orders) to an IPEC small claim. -/
example : 2401 ∈ smallClaimParas ∧ 2402 ∉ smallClaimParas := by decide

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- The last defence is served on Monday 1 March 2027: the claimant must
apply for a CMC by Monday 15 March. -/
example : (CMCTrigger.defencesDone (ymd 2027 3 1)).lastDay = some (ymd 2027 3 15) := by decide
example : otherPartyMayApply (.defencesDone (ymd 2027 3 1)) none (ymd 2027 3 16) = true := by decide

/-- For a CMC on Tuesday 30 March 2027, Good Friday (26 March), the weekend
and Easter Monday (29 March) do not count, so the 4 clear days of paras
5.8–5.9 are 22–25 March and the last day is Sunday 21 March. -/
example : lastDayBeforeHearing ew 4 (ymd 2027 3 30) = some (ymd 2027 3 21) := by decide

/-- Priority date 1 March 2020: a document dated 1 March 2018 or 1 March 2022
is inside the para 6.1(2) window; one dated 28 February 2018 or 2 March 2022
is not. -/
example : inPriorityWindow (ymd 2020 3 1) (ymd 2018 3 1) = true ∧
    inPriorityWindow (ymd 2020 3 1) (ymd 2022 3 1) = true ∧
    inPriorityWindow (ymd 2020 3 1) (ymd 2018 2 28) = false ∧
    inPriorityWindow (ymd 2020 3 1) (ymd 2022 3 2) = false := by decide

/-- A request to be filed at the EPO on Monday 29 March 2027 must have been
served by Sunday 28 February 2027 (28 clear days). -/
example : limitationNoticeInTime ew (ymd 2027 3 29) (ymd 2027 2 28) := by decide
example : ¬ limitationNoticeInTime ew (ymd 2027 3 29) (ymd 2027 3 1) := by decide

/-- Notification of a decision to refer received on Thursday 17 December
2026: the claim must be started by Thursday 31 December; on Friday 1 January
2027 a person who has not started one is deemed to have abandoned the
reference. -/
example : referenceLastDay (ymd 2026 12 17) none = ymd 2026 12 31 := by decide
example : deemedAbandoned (ymd 2026 12 17) none none (ymd 2027 1 1) := by decide

end PD63
end CPR
