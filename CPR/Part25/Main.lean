import CPR.Part06.Service
import CPR.Part03.Main

/-!
# CPR Part 25: Interim Remedies

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/25>
(the definitive text, up to date to 12 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part25>
(page "Updated: Friday, 8 December 2023"). The page carries the Part as
restructured into six Sections, so the numbering differs from older texts:
interim payments are now rr 25.20–25.25 (formerly rr 25.6–25.9) and security
for costs rr 25.26–25.29 (formerly rr 25.12–25.15).

This file covers Sections I–IV (rr 25.1–25.19). Sections V and VI (interim
payments, rr 25.20–25.25, and security for costs, rr 25.26–25.29) are in
`CPR/Part25/PaymentsAndSecurity.lean`, which type-checks on its own. The
table below covers the whole Part.

| Rule | Subject | Status | Where |
|---|---|---|---|
| r 25.1 | Court's powers: list of interim remedies | formalised (the 17 listed remedies, relevant property, which Section applies); (3)–(4) structural | Main |
| r 25.2 | Timing | formalised (pre-claim only if urgent or in the interests of justice; defendant needs AoS/defence; directions to commence) | Main |
| r 25.3 | Applications and evidence | formalised (evidence unless dispensed; without notice only for good reasons, reasons stated) | Main |
| r 25.4 | Applications in specific situations | formalised (Part 23 route; evidence about the property; who must be served) | Main |
| r 25.5 | Court's powers (who may grant injunctions) | formalised | Main |
| r 25.6 | Applications for interim injunctions | formalised (3-day service unless good reason; contents and drafts); the "as soon as possible after filing" limb of (2) and the copies required by (3) for a paper application are not modelled | Main |
| r 25.7 | Evidence | formalised (permitted forms; affidavit where required) | Main |
| r 25.8 | Applications without notice | formalised (duties by mode of hearing, secrecy, pre-issue; two hours) | Main |
| r 25.9 | Form of order | formalised (required contents, until-trial orders, "prohibitively expensive" in Aarhus claims); (4)–(5) structural | Main |
| r 25.10 | Injunction to cease on stay or automatic strike-out | formalised | Main |
| r 25.11 | Injunctions against third parties | formalised | Main |
| r 25.12 | Freezing injunctions: scope | structural | Main |
| r 25.13 | Freezing injunctions: evidence | formalised (affidavit or affirmation) | Main |
| r 25.14 | Freezing injunctions: form of order | formalised (model order, modifications); (3) structural | Main |
| r 25.15 | Search and imaging orders: scope | structural | Main |
| r 25.16 | Supervising Solicitor | formalised (definition) | Main |
| r 25.17 | Search and imaging orders: evidence | formalised (affidavit and its contents) | Main |
| r 25.18 | Search and imaging orders: form of order | formalised | Main |
| r 25.19 | Search and imaging orders: service | formalised | Main |
| r 25.20 | Interim payments: court's powers | formalised: the reasonable-proportion bound (1) with contributory negligence and set-off (2), instalments (3), accounts (4), child/protected party permission (5), reimbursement (6)–(7), interest on overpayment (8) | PaymentsAndSecurity |
| r 25.21 | Interim payments: applications | formalised (not before end of AoS period; 14/7/3 days; order on disposal) | PaymentsAndSecurity |
| r 25.22 | Interim payments: evidence | formalised (contents list) | PaymentsAndSecurity |
| r 25.23 | Interim payments: conditions | formalised (conditions (a), (b), (c), (e), (f); the page has no (d)) | PaymentsAndSecurity |
| r 25.24 | Compensation recovery payments | formalised (when a certificate is needed; net and gross amounts) | PaymentsAndSecurity |
| r 25.25 | Restriction on disclosure | formalised | PaymentsAndSecurity |
| r 25.26 | Security for costs: applications | formalised (who may apply, written evidence, contents of the order) | PaymentsAndSecurity |
| r 25.27 | Security for costs: conditions | formalised (justice plus an enactment or one of conditions (i)–(vi)) | PaymentsAndSecurity |
| r 25.28 | Security from a non-claimant | formalised | PaymentsAndSecurity |
| r 25.29 | Security for costs of an appeal | formalised | PaymentsAndSecurity |

Counts (29 rules): formalised 27, partial 0, structural 2 (rr 25.12, 25.15),
omitted/revoked 0. Sub-paragraphs that are structural inside formalised rules
are noted in the table.

Where r 25.4(1) requires an application to be made "in accordance with the
general rules about applications contained in Part 23", the model records
whether that route is required (`part23Required`).

## Source check

The definitive text is
<https://www.legislation.gov.uk/uksi/1998/3132/part/25>, which for this
Part states it is "up to date with all changes known to be in force on or
before **12** December 2026" (two days short of most other Parts; outstanding
effects listed concern only rr 77.1A(c) and 77.2A, S.I. 2026/97). The
whole Part was substituted by S.I. 2025/106 r 1(1) and Sch. with effect
from 6 April 2025, in the six-Section form modelled here; interim payments are
rr 25.20–25.25 and security for costs rr 25.26–25.29. The justice.gov.uk page
carries that text, although its footer still reads "Updated: Friday,
8 December 2023", a date before S.I. 2025/106 was made.
**No differences of substance**: rr 25.1–25.29 agree word for word apart from
punctuation and footnote markers ("(opens in a new tab)" run into the text
after Act names on justice.gov.uk [QA b3-part25]), including r 25.23 having
no condition (d) and r 25.27(b)(i) having no Hague Convention carve-out.
Nothing in Part 25 has been amended since 6 April 2025.

Points in the official text (both sites):

* [QA r25-14-1-r25-18-1] rr 25.14(1) and 25.18(1) require the model order
  "in the form approved in accordance with rule 4(1), modified as
  appropriate". Since S.I. 2025/106 r 5 renumbered r 4(1)–(6) as (2)–(7) and
  inserted a new r 4(1), r 4(1) reads only "In this Part, “forms” includes
  model orders, unless indicated otherwise."; approval of forms by the Civil
  Procedure Rule Committee is in r 4(2). See `Rule4Para`.
* [QA r25-23] r 25.23 letters its conditions (a), (b), (c), (e), (f), with
  no (d). The former r 25.7(1), in force until 5 April 2025, lettered the
  same five conditions (a) to (e). See `Conditions` in
  `CPR/Part25/PaymentsAndSecurity.lean`.

Point on justice.gov.uk only:

* [QA part25-heading] legislation.gov.uk heads the Part "PART 25 INTERIM
  REMEDIES", the heading in the Schedule to S.I. 2025/106. justice.gov.uk
  heads its page "PART 25 – INTERIM REMEDIES AND SECURITY FOR COSTS", the
  heading the Part had until 5 April 2025 (substituted by S.I. 2000/221
  r 13(1), 2 May 2000). The Part as substituted contains the rules on
  security for costs, as Section VI (rr 25.26–25.29; `Remedy.Section`).
-/

namespace CPR
namespace Part25

open Date Part02

/-- The roles of a party; reused from Part 3 (rr 20.2–20.3 treat a party
bringing an additional claim as a claimant). -/
abbrev Role := Part03.Role

/-! ## Section I: interim remedies in general

### r 25.1: the court's powers -/

/-- r 25.1(1)(c)(i)–(vi): orders about relevant property. -/
inductive PropertyOrder
  | detentionCustodyPreservation  -- (i)
  | inspection                    -- (ii)
  | takingSample                  -- (iii)
  | experiment                    -- (iv)
  | sale                          -- (v) perishable, or sale otherwise urgent
  | paymentOfIncome               -- (vi) until the claim is decided
  deriving DecidableEq, Repr

/-- r 25.1(1)(a)–(q): the listed interim remedies, plus `unlisted` for a
remedy the court has power to grant though not listed (r 25.1(3)). -/
inductive Remedy
  | interimInjunction                -- (a)
  | interimDeclaration               -- (b)
  | property (o : PropertyOrder)     -- (c)
  | entryToLand                      -- (d) to carry out an order under (c)
  | deliveryUpGoods                  -- (e) s 4 Torts (Interference with Goods) Act 1977
  | freezingInjunction               -- (f)
  | assetInformation                 -- (g)
  | searchOrder                      -- (h) s 7 Civil Procedure Act 1997
  | imagingOrder                     -- (i)
  | preActionDisclosure              -- (j) s 33 SCA 1981 / s 52 CCA 1984
  | nonPartyDisclosure               -- (k) s 34 SCA 1981 / s 53 CCA 1984
  | interimPayment                   -- (l)
  | fundIntoCourt                    -- (m)
  | paymentInForPersonalProperty     -- (n)
  | accountsFiled                    -- (o)
  | accountOrInquiry                 -- (p)
  | securityForCosts                 -- (q)
  | unlisted                         -- r 25.1(3)
  deriving DecidableEq, Repr

namespace Remedy

/-- The remedies listed in r 25.1(1), one per lettered sub-paragraph (with
(c) represented by its first limb). -/
def listedLetters : List Remedy :=
  [interimInjunction, interimDeclaration, property .detentionCustodyPreservation,
   entryToLand, deliveryUpGoods, freezingInjunction, assetInformation, searchOrder,
   imagingOrder, preActionDisclosure, nonPartyDisclosure, interimPayment, fundIntoCourt,
   paymentInForPersonalProperty, accountsFiled, accountOrInquiry, securityForCosts]

/-- r 25.1(1) has seventeen lettered sub-paragraphs, (a) to (q). -/
theorem listedLetters_length : listedLetters.length = 17 := rfl

/-- Whether a remedy is one listed in r 25.1(1). -/
def listed : Remedy → Bool
  | unlisted => false
  | _ => true

/-- r 25.1(2): the remedies defined by reference to "relevant property"
(property which is the subject of a claim or as to which a question may
arise on a claim): sub-paragraphs (c) and (g). -/
def concernsRelevantProperty : Remedy → Bool
  | property _ => true
  | assetInformation => true
  | _ => false

/-- The Sections of Part 25. -/
inductive Section
  | I | II | III | IV | V | VI
  deriving DecidableEq, Repr

/-- r 25.1(5)–(6): the Sections containing additional provisions for each
remedy (besides Section I, which applies to all).

Modelling choice: a freezing injunction is an interim injunction, so both
Section II (which itself mentions freezing injunctions in rr 25.5(4) and
25.10(1)) and Section III apply to it. Search and imaging orders are made
under statute or Section IV and are governed by Section IV only. -/
def sections : Remedy → List Section
  | interimInjunction => [.II]
  | freezingInjunction => [.II, .III]
  | searchOrder => [.IV]
  | imagingOrder => [.IV]
  | interimPayment => [.V]
  | securityForCosts => [.VI]
  | _ => []

end Remedy

/-! ### r 25.2: timing -/

/-- r 25.2(1): when the order is sought. -/
inductive Stage
  | beforeClaim
  | duringProceedings
  | afterJudgment
  deriving DecidableEq, Repr

/-- The facts relevant to r 25.2. -/
structure TimingFacts where
  stage : Stage
  /-- r 25.2(1): a rule, practice direction or enactment provides otherwise. -/
  otherProvision : Bool
  /-- r 25.2(2): the matter is urgent. -/
  urgent : Bool
  /-- r 25.2(2): it is otherwise desirable to grant the remedy in the
  interests of justice. -/
  interestsOfJustice : Bool
  deriving DecidableEq, Repr

/-- r 25.2(1)–(2): the power to grant an interim remedy at this stage. -/
abbrev TimingFacts.mayGrant (t : TimingFacts) : Prop :=
  t.otherProvision = false
    ∧ (t.stage = .beforeClaim → t.urgent = true ∨ t.interestsOfJustice = true)

/-- r 25.2(2): before a claim is started, no interim remedy can be granted
unless the matter is urgent or it is otherwise desirable in the interests of
justice. -/
theorem no_preclaim_remedy_unless_urgent (t : TimingFacts) (hs : t.stage = .beforeClaim)
    (hu : t.urgent = false) (hj : t.interestsOfJustice = false) : ¬ t.mayGrant := by
  rintro ⟨-, h⟩
  rcases h hs with h | h
  · rw [hu] at h; cases h
  · rw [hj] at h; cases h

/-- r 25.2(1): absent contrary provision, an interim remedy may be granted
after judgment, with no urgency requirement. -/
theorem may_grant_after_judgment (t : TimingFacts) (hs : t.stage = .afterJudgment)
    (ho : t.otherProvision = false) : t.mayGrant :=
  ⟨ho, fun h => by rw [hs] at h; cases h⟩

/-- r 25.2(3): a defendant may not apply for an interim remedy before filing
an acknowledgment of service or a defence, unless the court directs
otherwise. -/
abbrev defendantMayApply (aosOrDefenceFiled courtDirects : Bool) : Prop :=
  aosOrDefenceFiled = true ∨ courtDirects = true

/-- r 25.2(4): where a remedy is granted before a claim is started, the
court must give directions requiring a claim to be commenced unless the
application is under s 33 SCA 1981 / s 52 CCA 1984, or the court considers it
inappropriate. -/
def mustDirectCommencement (stage : Stage) (preActionDisclosureApp inappropriate : Bool) :
    Bool :=
  stage == .beforeClaim && !preActionDisclosureApp && !inappropriate

/-! ### r 25.3: applications and evidence -/

/-- An application for an interim remedy: the facts r 25.3 turns on
(evidence, and notice to the respondent). -/
structure InterimApplication where
  /-- r 25.3(1): supported by evidence. -/
  evidenceFiled : Bool
  /-- r 25.3(1): the court has directed that no evidence is needed. -/
  evidenceDispensed : Bool
  /-- Made without notice to the respondent. -/
  withoutNotice : Bool
  /-- r 25.3(2): it appears to the court that there are good reasons for not
  giving notice. -/
  goodReasonsForNoNotice : Bool
  /-- r 25.3(3): the evidence states why notice has not been given. -/
  evidenceStatesReasons : Bool
  deriving DecidableEq, Repr

/-- r 25.3: the procedural conditions for granting the application.

Modelling choice: where the court has dispensed with evidence altogether,
r 25.3(3) (which governs "evidence in support") has nothing to apply to, so
the stated-reasons requirement applies only where evidence is filed. -/
abbrev InterimApplication.procedurallyOk (a : InterimApplication) : Prop :=
  (a.evidenceFiled = true ∨ a.evidenceDispensed = true)
    ∧ (a.withoutNotice = true →
        a.goodReasonsForNoNotice = true
          ∧ (a.evidenceFiled = true → a.evidenceStatesReasons = true))

/-- r 25.3(2): no remedy without notice unless there are good reasons for not
giving it. -/
theorem without_notice_needs_good_reasons (a : InterimApplication)
    (hw : a.withoutNotice = true) (hg : a.goodReasonsForNoNotice = false) :
    ¬ a.procedurallyOk := by
  rintro ⟨-, h⟩
  have := (h hw).1
  rw [hg] at this; cases this

/-! ### r 25.4: applications in specific situations -/

/-- r 25.4(1): the application must follow Part 23 where it relates to
proceedings outside the jurisdiction, or is a pre-commencement application
under s 33 SCA 1981 / s 52 CCA 1984 made before a claim is commenced. -/
def part23Required (foreignProceedings preCommencementDisclosure : Bool) : Bool :=
  foreignProceedings || preCommencementDisclosure

/-- r 25.4(2): the two statutory property applications. -/
inductive PropertyApplicationKind
  /-- s 33(1) SCA 1981 / s 52(1) CCA 1984: inspection etc. before commencement. -/
  | beforeCommencement
  /-- s 34(3) SCA 1981 / s 53(3) CCA 1984: inspection etc. against a non-party. -/
  | againstNonParty
  deriving DecidableEq, Repr

/-- The facts of an application within r 25.4(2). -/
structure PropertyApplication where
  kind : PropertyApplicationKind
  /-- r 25.4(3)(a): the evidence shows the property is or may become the
  subject matter of the proceedings. -/
  showsSubjectMatter : Bool
  /-- r 25.4(3)(b): the evidence shows the property is relevant to the
  issues. -/
  showsRelevance : Bool
  deriving DecidableEq, Repr

/-- r 25.4(3). -/
abbrev PropertyApplication.evidenceOk (a : PropertyApplication) : Prop :=
  a.showsSubjectMatter = true ∨ a.showsRelevance = true

/-- r 25.4(4): who must be served with the application notice and evidence. -/
inductive Recipient
  | personAgainstWhomOrderSought
  | everyOtherParty
  deriving DecidableEq, Repr

def PropertyApplication.recipients (a : PropertyApplication) : List Recipient :=
  match a.kind with
  | .beforeCommencement => [.personAgainstWhomOrderSought]
  | .againstNonParty => [.personAgainstWhomOrderSought, .everyOtherParty]

/-! ## Section II: interim injunctions

### r 25.5: who may grant -/

/-- The kinds of judge relevant to r 25.5. -/
inductive Judge
  /-- A Master or District Judge. -/
  | masterOrDistrictJudge
  /-- A High Court Judge. -/
  | highCourtJudge
  /-- Any other judge duly authorised (r 25.5(4)). -/
  | authorisedJudge
  /-- Any other judge. -/
  | otherJudge
  deriving DecidableEq, Repr

/-- The circumstances of a proposed interim injunction, for r 25.5. -/
structure InjunctionContext where
  inHighCourt : Bool
  /-- r 25.5(1): by consent. -/
  byConsent : Bool
  /-- r 25.5(1): in connection with charging orders or appointment of
  receivers. -/
  chargingOrderOrReceiver : Bool
  /-- r 25.5(1): in support of execution of judgments. -/
  supportOfExecution : Bool
  /-- r 25.5(2): the judge has jurisdiction to conduct the trial. -/
  judgeHasTrialJurisdiction : Bool
  deriving DecidableEq, Repr

/-- r 25.5(1)–(2): may this judge grant an ordinary interim injunction?

Modelling choice: "in any other case" in r 25.5(2) is read as a general
grant to any judge with trial jurisdiction; r 25.5(1) adds a power for High
Court Masters and District Judges in the listed situations. -/
abbrev mayGrantInjunction (j : Judge) (c : InjunctionContext) : Prop :=
  (j = .masterOrDistrictJudge ∧ c.inHighCourt = true
      ∧ (c.byConsent = true ∨ c.chargingOrderOrReceiver = true ∨ c.supportOfExecution = true))
    ∨ c.judgeHasTrialJurisdiction = true

/-- r 25.5(4): who may grant search orders and freezing injunctions.

Modelling choice: r 25.5(4) is read as reserving these orders to High Court
Judges and other duly authorised judges. -/
abbrev mayGrantSearchOrFreezing (j : Judge) : Prop :=
  j = .highCourtJudge ∨ j = .authorisedJudge

/-- r 25.5: may judge `j` grant remedy `r` (an injunction-type remedy)? -/
abbrev mayGrant (j : Judge) (c : InjunctionContext) (r : Remedy) : Prop :=
  if r = .freezingInjunction ∨ r = .searchOrder then mayGrantSearchOrFreezing j
  else mayGrantInjunction j c

/-- r 25.5(4): a Master or District Judge cannot grant a freezing injunction
or search order, even by consent and even if they would try the action. -/
theorem master_no_freezing (c : InjunctionContext) (r : Remedy)
    (hr : r = .freezingInjunction ∨ r = .searchOrder) :
    ¬ mayGrant .masterOrDistrictJudge c r := by
  intro h
  unfold mayGrant at h
  split at h
  · rcases h with h | h <;> cases h
  · exact absurd hr ‹_›

/-- r 25.5(3): Masters and District Judges may vary or discharge an interim
injunction granted by any judge if all the parties consent. -/
def masterMayVaryOrDischarge (allPartiesConsent : Bool) : Bool := allPartiesConsent

/-! ### r 25.6: applications -/

/-- An application for an interim injunction. -/
structure InjunctionApplication where
  cal : Calendar
  hearing : Date
  /-- Day on which the notice, evidence, draft order and hearing details were
  served (r 25.6(2)). -/
  served : Date
  /-- r 25.6(2): the applicant reasonably believes there is good reason for
  not giving notice. -/
  goodReasonForNoNotice : Bool
  /-- r 25.6(1): the notice states the order sought. -/
  statesOrderSought : Bool

/-- r 25.6(1)–(2): the application notice states the order sought, and,
unless there is good reason not to give notice, everything is served "not
less than 3 days before the hearing date" (a period of 5 days or less, so
weekends and bank holidays do not count, r 2.8(4)). The other limb of
r 25.6(2), service "as soon as possible after filing", is not modelled. -/
abbrev InjunctionApplication.serviceOk (a : InjunctionApplication) : Prop :=
  a.statesOrderSought = true
    ∧ (a.goodReasonForNoNotice = true ∨ atLeastDaysBefore a.cal 3 a.hearing a.served)

/-- r 25.6(4): drafts to be provided "whenever possible". -/
structure DraftOrderDuties where
  /-- (a) a draft order filed with the application notice. -/
  draftFiled : Bool
  /-- (b) an amendable electronic version provided to the court. -/
  electronicDraft : Bool
  deriving DecidableEq, Repr

/-! ### r 25.7: evidence -/

/-- The forms of evidence relevant to r 25.7. -/
inductive EvidenceForm
  | witnessStatement
  | statementOfCase
  | applicationItself
  | affidavitOrAffirmation
  deriving DecidableEq, Repr

/-- r 25.7(1): the evidence is in an acceptable form. Where the court, a
rule, a practice direction or an enactment requires an affidavit or
affirmation, only that form is acceptable (rr 25.13 and 25.17 require one for freezing
injunctions and search/imaging orders).

Modelling choice: an affidavit is always an acceptable form even where not
required (r 25.7 only lists the minimum forms; r 32.15 permits affidavits,
with costs consequences not modelled here). -/
def EvidenceForm.acceptable (affidavitRequired : Bool) : EvidenceForm → Bool
  | .affidavitOrAffirmation => true
  | _ => !affidavitRequired

/-- rr 25.13 and 25.17(1): affidavit or affirmation required for these
remedies (other requirements by the court, a rule, a PD or an enactment are
supplied separately). -/
def affidavitRequiredFor : Remedy → Bool
  | .freezingInjunction => true
  | .searchOrder => true
  | .imagingOrder => true
  | _ => false

/-- A freezing injunction cannot be supported by a witness statement alone
(rr 25.7(1) and 25.13). -/
theorem freezing_needs_affidavit :
    EvidenceForm.acceptable (affidavitRequiredFor .freezingInjunction) .witnessStatement
      = false := rfl

/-! ### r 25.8: applications without notice -/

/-- How a without-notice application is to be dealt with (r 25.8(1), (3)). -/
inductive Mode
  | courtHearing
  | remote
  deriving DecidableEq, Repr

/-- The duties imposed by r 25.8. -/
inductive WithoutNoticeDuty
  /-- (1)(a): file notice, evidence and draft order at least two hours before
  the hearing, wherever possible. -/
  | fileTwoHoursBefore
  /-- (1)(b): provide a draft order at the hearing. -/
  | draftOrderAtHearing
  /-- (1)(b), (3)(b): file the notice and evidence on the same or next working
  day, or as ordered. -/
  | fileSameOrNextWorkingDay
  /-- (1)(c): take steps to notify the respondent. -/
  | notifyRespondent
  /-- (1)(d): take a note of the hearing and serve it on the respondent. -/
  | noteOfHearing
  /-- (2)(a): undertake to issue a claim form immediately, or the court gives
  directions for commencement (unless the court orders otherwise). -/
  | undertakeToIssueOrDirections
  /-- (2)(b): serve the claim form with the order, where possible. -/
  | serveClaimFormWithOrder
  /-- (2)(c): title the order "the Claimant and Defendant in an Intended
  Action". -/
  | intendedActionTitle
  /-- (3)(a): be prepared to send the judge an electronic draft order. -/
  | electronicDraftOrder
  deriving DecidableEq, Repr

/-- The facts of a without-notice application (r 25.8). -/
structure WithoutNoticeFacts where
  mode : Mode
  /-- The application notice was issued before the hearing. -/
  noticeIssued : Bool
  /-- r 25.8(1)(c): the applicant reasonably believes secrecy is essential. -/
  secrecyEssential : Bool
  /-- r 25.8(2): the hearing is before the issue of a claim form. -/
  beforeClaimForm : Bool
  deriving DecidableEq, Repr

/-- r 25.8: the duties that apply.

Modelling choice: r 25.8(1)–(2) apply to applications "dealt with at a court
hearing" and r 25.8(3) to those "dealt with remotely"; these are treated as
mutually exclusive modes.

Modelling choice: r 25.8(1)(a) requires the application notice, evidence and
draft order to be filed two hours before the hearing "wherever possible", and
r 25.8(1)(b) provides for an application "made before the application notice
has been issued". The two sub-paragraphs are treated as alternatives. Where
the notice has been issued, (a) applies. Where it has not, (b) applies and
(a) does not. -/
def WithoutNoticeFacts.duties (f : WithoutNoticeFacts) : List WithoutNoticeDuty :=
  match f.mode with
  | .remote => [.electronicDraftOrder, .fileSameOrNextWorkingDay]
  | .courtHearing =>
    (if f.noticeIssued then [.fileTwoHoursBefore]
     else [.draftOrderAtHearing, .fileSameOrNextWorkingDay])
    ++ (if f.secrecyEssential then [] else [.notifyRespondent])
    ++ [.noteOfHearing]
    ++ (if f.beforeClaimForm then
          [.undertakeToIssueOrDirections, .serveClaimFormWithOrder, .intendedActionTitle]
        else [])

/-- r 25.8(1)(d): at a court hearing the applicant must always arrange a note
of the hearing for the respondent, even where secrecy is essential. -/
theorem note_always_at_hearing (f : WithoutNoticeFacts) (h : f.mode = .courtHearing) :
    WithoutNoticeDuty.noteOfHearing ∈ f.duties := by
  simp only [WithoutNoticeFacts.duties, h]
  cases f.noticeIssued <;> cases f.secrecyEssential <;> cases f.beforeClaimForm <;> decide

/-- r 25.8(1)(c): where secrecy is essential there is no duty to notify the
respondent. -/
theorem secrecy_no_notification (f : WithoutNoticeFacts) (h : f.secrecyEssential = true) :
    WithoutNoticeDuty.notifyRespondent ∉ f.duties := by
  unfold WithoutNoticeFacts.duties
  cases f.mode <;> simp only [h] <;> cases f.noticeIssued <;> cases f.beforeClaimForm <;> decide

/-- Minutes since day 0, for comparing `Part06.Instant`s. -/
def minutesOf (i : Part06.Instant) : Nat := i.date.num * 1440 + i.minute

/-- r 25.8(1)(a): filed at least two hours before the hearing. -/
abbrev filedTwoHoursBefore (filed hearing : Part06.Instant) : Prop :=
  minutesOf filed + 120 ≤ minutesOf hearing

/-! ### r 25.9: form of order -/

/-- The circumstances in which an interim injunction is made (r 25.9(3)). -/
structure OrderCircumstances where
  withoutNotice : Bool
  /-- Made before the application notice was filed. -/
  beforeApplicationNoticeFiled : Bool
  /-- Made before a claim form was issued. -/
  beforeClaimForm : Bool
  /-- r 25.9(3): the court orders otherwise. -/
  courtOrdersOtherwise : Bool
  /-- r 25.9(6): an Aarhus Convention claim to which rr 46.24 to 46.28 apply,
  in which the court is satisfied that an interim injunction is necessary to
  prevent significant environmental damage and to preserve the factual basis
  of the proceedings. -/
  aarhusPara6 : Bool
  deriving DecidableEq, Repr

/-- r 25.9(3)(a)–(e): the contents an interim injunction order must have. -/
structure RequiredContents where
  /-- (a) the applicant's undertaking in damages to the respondent. -/
  crossUndertaking : Bool
  /-- (b) undertaking to serve notice, evidence, note and order. -/
  serviceUndertaking : Bool
  /-- (c) a return date. -/
  returnDate : Bool
  /-- (d) undertaking to file the notice and pay the fee. -/
  fileAndPayUndertaking : Bool
  /-- (e) undertaking to issue a claim form and pay the fee, or directions. -/
  issueUndertakingOrDirections : Bool
  deriving DecidableEq, Repr

/-- r 25.9(3): the contents required "unless the court orders otherwise".

Modelling choice: the undertaking in damages in (3)(a) is "subject to
paragraph (6)". In a case within r 25.9(6) the court considers "whether to
require an undertaking by the applicant, and the terms of any such
undertaking". The words are read as taking the undertaking out of the
required contents in such a case, so that the order contains one only if the
court decides to require it. On the other reading (3)(a) still requires the
undertaking unless the court orders otherwise, and paragraph (6) governs
only how the court decides whether to order otherwise. The readings differ
where the court makes no order about the undertaking in a case within
r 25.9(6) (`aarhus_no_required_cross_undertaking`). -/
def OrderCircumstances.required (c : OrderCircumstances) : RequiredContents :=
  let on := !c.courtOrdersOtherwise
  { crossUndertaking := on && !c.aarhusPara6,
    serviceUndertaking := on && c.withoutNotice,
    returnDate := on && c.withoutNotice,
    fileAndPayUndertaking := on && c.beforeApplicationNoticeFiled,
    issueUndertakingOrDirections := on && c.beforeClaimForm }

/-- r 25.9(3)(c): a without-notice injunction must carry a return date
unless the court orders otherwise. -/
theorem without_notice_needs_return_date (c : OrderCircumstances)
    (hw : c.withoutNotice = true) (ho : c.courtOrdersOtherwise = false) :
    c.required.returnDate = true := by
  simp [OrderCircumstances.required, hw, ho]

/-- r 25.9(3)(a), (6): in a case within r 25.9(6) the order is not required
to contain the applicant's undertaking in damages. -/
theorem aarhus_no_required_cross_undertaking (c : OrderCircumstances)
    (h : c.aarhusPara6 = true) : c.required.crossUndertaking = false := by
  simp [OrderCircumstances.required, h]

/-- r 25.9(3)(a): outside r 25.9(6), the undertaking in damages is required
unless the court orders otherwise. -/
theorem cross_undertaking_required (c : OrderCircumstances)
    (ho : c.courtOrdersOtherwise = false) (ha : c.aarhusPara6 = false) :
    c.required.crossUndertaking = true := by
  simp [OrderCircumstances.required, ho, ha]

/-- r 25.9(2): an order may be stated to be effective until trial or further
order if made in the presence of all parties to be bound or at a hearing of
which they had notice. -/
def mayBeUntilTrial (allPresent allHadNotice : Bool) : Bool := allPresent || allHadNotice

/-- r 25.9(6)–(9): the cost picture in an Aarhus Convention claim (all sums
in pounds). -/
structure AarhusCosts where
  /-- Court fees payable by the applicant. -/
  courtFees : Nat
  /-- The amount of any cross-undertaking in damages. -/
  crossUndertaking : Nat
  /-- Other likely costs exposure of the applicant. -/
  otherCosts : Nat
  /-- Any Part 46 limit on the applicant's maximum costs liability. -/
  costsCap : Option Nat
  /-- The applicant's own financial resources. -/
  resources : Nat
  /-- r 25.9(9): financial support provided or likely to be provided. -/
  support : Nat
  /-- r 25.9(8): the costs are objectively unreasonable having regard to the
  r 46.27(3)(b) factors (a judgment, taken as a finding). -/
  objectivelyUnreasonable : Bool
  deriving DecidableEq, Repr

/-- r 25.9(8): likely costs, with the other costs limited by any Part 46 cap.

Modelling choice: "having regard to any limit under Part 46" is read as
capping the costs exposure (but not court fees or the cross-undertaking) at
that limit. -/
def AarhusCosts.likelyCosts (a : AarhusCosts) : Nat :=
  a.courtFees + a.crossUndertaking + (match a.costsCap with
    | none => a.otherCosts
    | some cap => min a.otherCosts cap)

/-- r 25.9(8)–(9): proceedings are "prohibitively expensive".

Modelling choice: r 25.9(9) requires the court, when it considers the
applicant's financial resources, to "have regard to" financial support that
any person has provided or is likely to provide. The model adds that support
to the applicant's own resources. -/
abbrev AarhusCosts.prohibitivelyExpensive (a : AarhusCosts) : Prop :=
  a.resources + a.support < a.likelyCosts ∨ a.objectivelyUnreasonable = true

/-- r 25.9(9): more third-party support never makes proceedings
prohibitively expensive that were not so before. -/
theorem more_support_not_prohibitive (a : AarhusCosts) (s : Nat) (hs : a.support ≤ s)
    (h : ¬ a.prohibitivelyExpensive) :
    ¬ ({ a with support := s } : AarhusCosts).prohibitivelyExpensive := by
  intro h'
  apply h
  rcases h' with h' | h'
  · left
    have e : a.resources + s < a.likelyCosts := h'
    omega
  · right; exact h'

/-! ### r 25.10: injunction ceases on stay or automatic strike-out -/

/-- r 25.10(1): whether an interim injunction survives a stay of the claim.
`courtOrder = some b` records an order of the court that the injunction is
(b = true) or is not (b = false) to continue. -/
def survivesStay (byAgreement freezing : Bool) (courtOrder : Option Bool) : Bool :=
  match courtOrder with
  | some b => b
  | none => byAgreement || freezing

/-- A freezing injunction survives a stay, absent a contrary order. -/
theorem freezing_survives_stay (byAgreement : Bool) :
    survivesStay byAgreement true none = true := by
  cases byAgreement <;> rfl

/-- An ordinary injunction ceases to have effect on a stay imposed other than
by agreement, absent an order. -/
theorem injunction_falls_with_stay : survivesStay false false none = false := rfl

/-- The facts after automatic strike-out of a claim in which the claimant
holds an interim injunction (r 25.10(2)–(3)). -/
structure StrikeOutFacts where
  cal : Calendar
  struckOut : Date
  /-- r 25.10(3): date of any application to reinstate. -/
  reinstatementAppliedOn : Option Date
  /-- Date of the hearing of that application. -/
  reinstatementHearing : Date
  /-- Any order of the court ("unless the court orders otherwise"). -/
  courtOrder : Option Bool

namespace StrikeOutFacts

/-- r 25.10(3): the reinstatement application was made within 14 days. -/
def timelyReinstatement (f : StrikeOutFacts) : Bool :=
  f.reinstatementAppliedOn.any (fun d => decide (withinDaysAfter f.cal 14 f.struckOut d))

/-- r 25.10(2)–(3): is the injunction in force on day `t` (on or after the
strike-out)?

Modelling choice: the injunction "shall cease to have effect 14 days after
the claim is struck out" is read as remaining in force up to and including
the 14th day after strike-out, so that it is still in force on every day on
which a timely reinstatement application can be made under r 25.10(3). -/
def inForceOn (f : StrikeOutFacts) (t : Date) : Bool :=
  match f.courtOrder with
  | some b => b
  | none => decide (t.num ≤ f.struckOut.num + 14)
      || (f.timelyReinstatement && decide (t.num ≤ f.reinstatementHearing.num))

/-- Absent an order or a timely reinstatement application, the injunction has
lapsed by the 15th day after strike-out. -/
theorem lapses_after_14_days (f : StrikeOutFacts) (t : Date) (ho : f.courtOrder = none)
    (hr : f.timelyReinstatement = false) (ht : f.struckOut.num + 14 < t.num) :
    f.inForceOn t = false := by
  simp only [inForceOn, ho, hr, Bool.false_and, Bool.or_false, decide_eq_false_iff_not]
  omega

/-- r 25.10(3): a timely reinstatement application keeps the injunction in
force until the hearing, absent an order. -/
theorem kept_alive_until_hearing (f : StrikeOutFacts) (t : Date) (ho : f.courtOrder = none)
    (hr : f.timelyReinstatement = true) (ht : t.num ≤ f.reinstatementHearing.num) :
    f.inForceOn t = true := by
  simp [inForceOn, ho, hr, ht]

end StrikeOutFacts

/-! ### r 25.11: injunctions affecting third parties -/

/-- r 25.11: a non-party served with the order who did not attend the
hearing, and what they asked for. -/
structure ThirdPartyRequest where
  servedWithOrder : Bool
  attendedHearing : Bool
  /-- (2)(a) material provided to the judge (including later material). -/
  requestsMaterial : Bool
  /-- (2)(b) a note of the hearing. -/
  requestsNote : Bool
  courtOrdersOtherwise : Bool
  deriving DecidableEq, Repr

/-- r 25.11(2): the applicant must comply "forthwith". -/
def ThirdPartyRequest.mustComply (r : ThirdPartyRequest) : Bool :=
  r.servedWithOrder && !r.attendedHearing && (r.requestsMaterial || r.requestsNote)
    && !r.courtOrdersOtherwise

/-! ## Section III: freezing injunctions (rr 25.12–25.14) -/

/-- An application for a freezing injunction (r 25.12: Section III applies
to these). -/
structure FreezingApplication where
  /-- r 25.13: evidence on affidavit or affirmation. -/
  evidenceForm : EvidenceForm
  /-- r 25.14(1): uses the model order wording, modified as appropriate.
  [QA r25-14-1-r25-18-1] The rule says the model order is "approved in
  accordance with rule 4(1)"; approval is in r 4(2) (`Rule4Para`). -/
  usesModelOrder : Bool
  /-- The model order has been modified. -/
  modified : Bool
  /-- r 25.14(2): modifications drawn to the judge's attention. -/
  modificationsDrawnToAttention : Bool
  deriving DecidableEq, Repr

/-- rr 25.13–25.14(2). (r 25.14(3), undertakings from the applicant's
solicitors, is a discretion and is not modelled.) -/
abbrev FreezingApplication.compliant (a : FreezingApplication) : Prop :=
  a.evidenceForm = .affidavitOrAffirmation ∧ a.usesModelOrder = true
    ∧ (a.modified = true → a.modificationsDrawnToAttention = true)

/-- [QA r25-14-1-r25-18-1] The paragraphs of r 4 (forms), as renumbered by
S.I. 2025/106 r 5 from 6 April 2025, that the cross-reference in
rr 25.14(1) and 25.18(1) ("approved in accordance with rule 4(1)") can name. -/
inductive Rule4Para
  /-- r 4(1): "In this Part, “forms” includes model orders, unless indicated
  otherwise." -/
  | p1
  /-- r 4(2): "Forms approved by the Civil Procedure Rule Committee ... must
  be used in the cases to which they apply." -/
  | p2
  /-- r 4(3)–(7): forms not approved, variation, Royal Arms, paper copies. -/
  | other
  deriving DecidableEq, Repr

/-- Whether a paragraph of r 4 provides for forms to be approved. -/
def Rule4Para.providesForApproval : Rule4Para → Bool
  | .p2 => true
  | _ => false

/-- [QA r25-14-1-r25-18-1] The paragraph cited in rr 25.14(1) and 25.18(1)
(r 4(1)) does not provide for approval of forms; r 4(2) does. -/
theorem cited_rule4_para_not_approval :
    Rule4Para.p1.providesForApproval = false ∧ Rule4Para.p2.providesForApproval = true :=
  ⟨rfl, rfl⟩

/-! ## Section IV: search and imaging orders (rr 25.15–25.19) -/

/-- r 25.15: Section IV applies to search orders, imaging orders or both. -/
inductive SearchKind
  | search
  | imaging
  | both
  deriving DecidableEq, Repr

def SearchKind.involvesImaging : SearchKind → Bool
  | .search => false
  | _ => true

/-- A candidate Supervising Solicitor. -/
structure Solicitor where
  experiencedInSearchOrders : Bool
  /-- An employee or member of the applicant's firm of solicitors. -/
  ofApplicantsFirm : Bool
  deriving DecidableEq, Repr

/-- r 25.16: who qualifies as a Supervising Solicitor. -/
abbrev Solicitor.isSupervisingSolicitor (s : Solicitor) : Prop :=
  s.experiencedInSearchOrders = true ∧ s.ofApplicantsFirm = false

/-- r 25.16: a solicitor from the applicant's own firm can never act as
Supervising Solicitor, however experienced. -/
theorem own_firm_not_supervising (s : Solicitor) (h : s.ofApplicantsFirm = true) :
    ¬ s.isSupervisingSolicitor := by
  rintro ⟨-, h'⟩; rw [h] at h'; cases h'

/-- r 25.17(2): contents of the affidavit or affirmation. -/
structure SearchAffidavit where
  /-- (a) the address of the premises. -/
  premisesAddress : Bool
  /-- (a) whether it is a private or business address. -/
  privateOrBusiness : Bool
  /-- (b) name, firm, address and experience of the Supervising Solicitor. -/
  supervisingSolicitorDetails : Bool
  /-- (b) the same for the independent IT expert, where imaging is sought. -/
  itExpertDetails : Bool
  /-- (c) full disclosure of the reason for the order, including the
  probability that material would disappear. -/
  fullDisclosure : Bool
  deriving DecidableEq, Repr

/-- r 25.17(2). -/
abbrev SearchAffidavit.complete (a : SearchAffidavit) (k : SearchKind) : Prop :=
  a.premisesAddress = true ∧ a.privateOrBusiness = true
    ∧ a.supervisingSolicitorDetails = true
    ∧ (k.involvesImaging = true → a.itExpertDetails = true)
    ∧ a.fullDisclosure = true

/-- An application for a search or imaging order and the resulting order. -/
structure SearchApplication where
  kind : SearchKind
  /-- r 25.17(1). -/
  evidenceForm : EvidenceForm
  affidavit : SearchAffidavit
  supervisingSolicitor : Solicitor
  /-- r 25.18(1): uses the model search and imaging order wording, modified
  as appropriate. [QA r25-14-1-r25-18-1] As in r 25.14(1), the order is
  "approved in accordance with rule 4(1)"; approval is in r 4(2). -/
  usesModelOrder : Bool
  modified : Bool
  /-- r 25.18(2). -/
  modificationsDrawnToAttention : Bool
  /-- r 25.18(3) / r 25.19: the court has ordered that service by the
  Supervising Solicitor is not required. -/
  serviceBySSDispensed : Bool
  /-- r 25.18(3): the reasons for that are set out in the order. -/
  reasonsInOrder : Bool
  deriving DecidableEq, Repr

/-- rr 25.16–25.19: the requirements of Section IV. -/
abbrev SearchApplication.compliant (a : SearchApplication) : Prop :=
  a.evidenceForm = .affidavitOrAffirmation
    ∧ a.affidavit.complete a.kind
    ∧ a.supervisingSolicitor.isSupervisingSolicitor
    ∧ a.usesModelOrder = true
    ∧ (a.modified = true → a.modificationsDrawnToAttention = true)
    ∧ (a.serviceBySSDispensed = true → a.reasonsInOrder = true)

/-- r 25.19: unless the court otherwise orders, the order must be served
personally by a Supervising Solicitor. -/
def SearchApplication.mustServePersonallyBySS (a : SearchApplication) : Bool :=
  !a.serviceBySSDispensed

/-- r 25.17(2)(b): an imaging application whose affidavit omits the IT
expert's details is never compliant. -/
theorem imaging_needs_it_expert (a : SearchApplication) (hk : a.kind.involvesImaging = true)
    (hi : a.affidavit.itExpertDetails = false) : ¬ a.compliant := by
  rintro ⟨-, ⟨-, -, -, h, -⟩, -⟩
  rw [h hk] at hi; cases hi

/-! ## Worked examples -/

section Examples

private abbrev ew : Calendar := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- r 25.6(2): for an injunction hearing on Monday 4 January 2027, the
3 days exclude the weekend and the New Year bank holiday (Friday 1 January
2027); the three counting days are 29, 30 and 31 December 2026, so service
must be by Monday 28 December (itself the Boxing Day substitute holiday). -/
example : (ymd 2027 1 4).weekday = .monday := by decide
example : lastDayBefore ew 3 (ymd 2027 1 4) = some (ymd 2026 12 28) := by decide

private def injApp (served : Date) : InjunctionApplication :=
  { cal := ew, hearing := ymd 2027 1 4, served := served,
    goodReasonForNoNotice := false, statesOrderSought := true }

/-- Service on Christmas Eve is in time; on 29 December it is too late. -/
example : (injApp (ymd 2026 12 24)).serviceOk := by decide
example : ¬ (injApp (ymd 2026 12 29)).serviceOk := by decide

/-- r 25.8(1)(a): papers filed at 8.30 a.m. for a 10.30 a.m. hearing meet
the two-hour target; at 9.00 a.m. they do not. -/
example : filedTwoHoursBefore (Part06.Instant.at (ymd 2026 12 15) 8 30)
    (Part06.Instant.at (ymd 2026 12 15) 10 30) := by decide
example : ¬ filedTwoHoursBefore (Part06.Instant.at (ymd 2026 12 15) 9 0)
    (Part06.Instant.at (ymd 2026 12 15) 10 30) := by decide

/-- r 25.10: a claim automatically struck out on 1 February 2027. -/
private def struck (applied : Option Date) : StrikeOutFacts :=
  { cal := ew, struckOut := ymd 2027 2 1, reinstatementAppliedOn := applied,
    reinstatementHearing := ymd 2027 3 10, courtOrder := none }

/-- The injunction is still in force on 15 February and no longer in force on
16 February. -/
example : (struck none).inForceOn (ymd 2027 2 15) = true := by decide
example : (struck none).inForceOn (ymd 2027 2 16) = false := by decide

/-- A reinstatement application on 15 February keeps it in force until the
hearing on 10 March; one on 16 February is too late. -/
example : (struck (some (ymd 2027 2 15))).inForceOn (ymd 2027 3 10) = true := by decide
example : (struck (some (ymd 2027 2 16))).inForceOn (ymd 2027 3 10) = false := by decide

/-- r 25.9(8): court fees and a cross-undertaking totalling £5,000, plus
£60,000 of adverse costs capped at £10,000 under Part 46, give likely costs
of £15,000. For an applicant with resources of £12,000 and £5,000 of
support, the proceedings are not prohibitively expensive. -/
example : ¬ (AarhusCosts.mk 1000 4000 60000 (some 10000) 12000 5000 false).prohibitivelyExpensive :=
  by decide
example : (AarhusCosts.mk 1000 4000 60000 (some 10000) 12000 5000 false).likelyCosts = 15000 :=
  rfl

end Examples

end Part25
end CPR
