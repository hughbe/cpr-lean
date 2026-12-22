import CPR.Part30.Main
import CPR.Part23.Main
import CPR.Part02.Time

/-!
# Practice Direction – Competition Law

Claims relating to the application of Chapters I and II of Part I of the
Competition Act 1998 and claims made under section 101 of the Digital
Markets, Competition and Consumers Act 2024. The practice direction has no
number and supplements no single CPR Part. Para 2.3 restates r 30.8, the
rule on transferring these claims to the Rolls Building.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/competitionlaw_pd>,
page "Updated: Thursday, 8 June 2023", as served on 18 December 2026. The
page's own heading gives the title above; the page's HTML `<title>` still
names "Articles 81 and 82 of the EC Treaty" [QA pdcompetitionlaw-title-justice].
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026), and
the Acts from legislation.gov.uk.

| Para      | Subject                                                       | Status |
|-----------|---------------------------------------------------------------|--------|
| 1.1       | Claims to which the practice direction applies                | formalised |
| 1.2       | Definitions                                                   | formalised (competition authority; CMA breach decision as an input) |
| 2.1       | Commencement at the Rolls Building; assignment to a list      | formalised (linked to r 30.8(1)) |
| 2.2       | Statement of the issue; application to transfer              | formalised |
| 2.3       | Restatement of r 30.8                                         | formalised (proved equal to `Part30.CompetitionCase.destinations`) |
| 2.4       | Transfer out of the Rolls Building                            | formalised (linked to r 30.8(2) and r 30.3) |
| 3.1       | Service on the CMA                                            | formalised |
| 3.2       | CMA's notice within 28 days                                   | formalised |
| 3A.1      | CMA's application for a stay or for directions within 7 days  | formalised (3A.1(3) linked to r 23.8) |
| 3A.2      | Respondents; request about a hearing; objection within 7 days | formalised |
| 3A.3      | Matters to which the court must have regard on a stay         | formalised (as a checklist) |
| 3A.4–3A.5 | Stay of no more than 12 months; evidence for an extension     | formalised |
| 3A.6      | Notice of a binding CMA breach decision within 7 days         | formalised |
| 4.1       | Omitted                                                       | omitted |
| 4.1A–4.7  | Observations by a competition authority                       | formalised |
| 4.8       | Pre-trial review                                              | formalised |

Counts: 15 formalised, 0 partial, 0 structural, 1 omitted (para 4.1, printed
as "Omitted").

## Source check

The rules cited (rr 23.8, 30.3, 30.5(3), 30.8, 58.1(2), 58.4(2)) are current
on legislation.gov.uk to 14 December 2026. r 30.8(1) was amended from
31 December 2020 by S.I. 2019/521, reg 9(2), which replaced its sub-paragraphs
(a) (the Treaty articles) and (b) with the words "of Chapter I or II of
Part I of the Competition Act 1998", and the text of the practice direction
has no reference to EU law. Sections 101 and 102 of the Digital Markets, Competition and
Consumers Act 2024 have been in force since 1 January 2025 (S.I. 2024/1226);
s 102(5) defines "CMA breach decision" as para 1.2(d) says. Section 54(1) of
the Competition Act 1998 defines "regulator". PD 57AD para 5 deals with
Initial Disclosure, as para 3.1(b) says. Points in the text:

* [QA pd57aa-para2-5-2] Para 2.1(a) requires every claim to be commenced in
  the Business and Property Division at the Rolls Building. PD 57AA para 1.1
  lists a Competition List at each BPD DR and para 2.5(2) allows these claims
  to be issued there (`commencedCorrectly`, `dr_competition_list_not_allowed`).
* [QA pdcompetitionlaw-para4-3] Para 4.3 reads "must be made by letter to at
  the earliest reasonable opportunity". The addressee is missing.
* [QA pdcompetitionlaw-slips] Para 2.3 prints "rule 58.1 (2)" with a space;
  para 2.4(a) has a comma before "has been resolved" and para 2.4(c) has no
  full stop; para 4.1A speaks of "oral observations" and para 4.3 of "oral
  representations".
* [QA pdcompetitionlaw-contents] The contents table names para 3A "Stays of
  claims made under section 101 of the 2024 Act"; the body heading reads
  "Stay of claims made under section 101 of the 2024 Act".
* [QA pdcompetitionlaw-title-justice] The page's HTML title reads "Practice
  Direction – Competition Law – Claims relating to the application of
  Articles 81 and 82 of the EC Treaty and Chapters I and II of Part I of the
  Competition Act 1998". The heading on the page and the link in the rules
  index give the current title.

Periods: the 28 days of para 3.2 and the 7 days of paras 3A.1, 3A.2 and 3A.6
are periods of more than 5 days, so under r 2.8 every day counts. The 12
months of para 3A.4 are calendar months (r 2.10, `Date.addMonths`).
-/

namespace CPR
namespace PDCompetitionLaw

open Date Part02 Calendar

/-! ## Para 1: scope and interpretation -/

/-- Para 1.1: the facts that bring a claim within the practice direction. -/
structure Claim where
  /-- 1.1(a): the claim relates to the application of Chapter I or Chapter II
  of Part I of the Competition Act 1998. -/
  ca98Issue : Bool
  /-- 1.1(b): the claim is made in whole or in part under s 101 of the
  Digital Markets, Competition and Consumers Act 2024. -/
  s101Claim : Bool
  deriving DecidableEq, Repr

/-- Para 1.1: the practice direction applies. -/
def Claim.applies (c : Claim) : Bool := c.ca98Issue || c.s101Claim

/-- Para 1.2(e): a competition authority. -/
inductive CompetitionAuthority
  /-- (i) the Competition and Markets Authority. -/
  | cma
  /-- (ii) a regulator as defined in s 54 of the Competition Act 1998. -/
  | regulator
  deriving DecidableEq, Repr

/-! ## Para 2: venue -/

/-- Where a claim is commenced. -/
inductive Venue
  /-- The Business and Property Division at the Rolls Building, in the list
  or court given. -/
  | rollsBuilding (list : Part30.CompetitionVenue)
  /-- The Competition List of a BPD DR (PD 57AA para 1.1). -/
  | districtRegistryCompetitionList
  /-- Any other court or list. -/
  | elsewhere
  deriving DecidableEq, Repr

/-- Para 2.1(a): the claim is commenced in the Business and Property Division
at the Rolls Building.

[QA pd57aa-para2-5-2] PD 57AA para 2.5(2) allows the same claim to be issued
in a BPD DR; this definition follows para 2.1(a). -/
def commencedCorrectly : Venue → Bool
  | .rollsBuilding _ => true
  | _ => false

/-- [QA pd57aa-para2-5-2] Under para 2.1(a), a claim issued in the
Competition List of a BPD DR is not commenced where this practice direction
requires. -/
theorem dr_competition_list_not_allowed :
    commencedCorrectly .districtRegistryCompetitionList = false := rfl

/-- Para 2.1(b): the list to which a claim commenced at the Rolls Building is
assigned: the Commercial Court if the claim is within r 58.1(2), otherwise
the Competition List. -/
def assignedList (within58_1_2 : Bool) : Part30.CompetitionVenue :=
  if within58_1_2 then .commercialCourt else .competitionList

/-- A claim commenced and assigned under para 2.1, seen as an r 30.8 case:
it is already in the Competition List or the Commercial Court at the Rolls
Building. -/
def asPart30 (c : Claim) (within58_1_2 : Bool) : Part30.CompetitionCase where
  raisesCA98Issue := c.ca98Issue
  dmccS101Claim := c.s101Claim
  alreadyIn := some (assignedList within58_1_2)
  within58_1_2 := within58_1_2
  commercialApplication := none

/-- A claim commenced and assigned as para 2.1 requires is outside r 30.8(1),
so the court has no duty under r 30.8(3) to transfer it. -/
theorem para2_1_outside_r30_8 (c : Claim) (w : Bool) : ¬ (asPart30 c w).applies := by
  rintro ⟨-, h⟩
  simp [asPart30] at h

/-- Para 2.2: what a party must do whose statement of case raises a 1998 Act
issue or makes a s 101 claim. -/
structure PartyStatement where
  /-- The statement of case raises a Chapter I or II issue or makes a claim
  in whole or in part under s 101. -/
  raisesIssue : Bool
  /-- 2.2(a): the statement of case states that fact. -/
  statesFact : Bool
  /-- The proceedings are in the Competition List of the Division at the
  Rolls Building, or in the Commercial or Admiralty Court. -/
  alreadyInPlace : Bool
  /-- 2.2(b): the party has applied for transfer to the Competition List at
  the Rolls Building. -/
  appliedCompetitionList : Bool
  /-- 2.2(c): the party has applied for transfer to the Commercial Court under
  rr 58.4(2) and 30.5(3). -/
  appliedCommercialCourt : Bool
  deriving DecidableEq, Repr

/-- Para 2.2 is met.

Modelling choice: the application under (b) is needed only where the
proceedings are not already in the Competition List at the Rolls Building or
in the Commercial or Admiralty Court ("if they have not been commenced
there, or in the Commercial or Admiralty Courts"), and an application under
(c) is an alternative to one under (b). -/
def PartyStatement.complies (p : PartyStatement) : Bool :=
  !p.raisesIssue ||
    (p.statesFact && (p.alreadyInPlace || p.appliedCompetitionList || p.appliedCommercialCourt))

/-- A party who does not state the issue in its statement of case never
complies with para 2.2. -/
theorem must_state_fact (p : PartyStatement) (h : p.raisesIssue = true)
    (hs : p.statesFact = false) : p.complies = false := by
  simp [PartyStatement.complies, h, hs]

/-- Para 2.2(c) and 2.3: the destinations to which proceedings within r 30.8
may go, as para 2.3 states them: the Competition List if an application to
the Commercial Court within r 58.1(2) is refused, the Commercial Court if it
is granted, and otherwise any of the three. -/
def para2_3Destinations (within58_1_2 : Bool) (application : Option Bool) :
    List Part30.CompetitionVenue :=
  if within58_1_2 then
    match application with
    | some false => [.competitionList]
    | some true => [.commercialCourt]
    | none => [.competitionList, .admiraltyCourt, .commercialCourt]
  else [.competitionList, .admiraltyCourt, .commercialCourt]

/-- Para 2.3 restates r 30.8(3)–(4) accurately: its destinations are the
destinations of `Part30.CompetitionCase.destinations`. -/
theorem para2_3_eq_r30_8 (c : Part30.CompetitionCase) :
    para2_3Destinations c.within58_1_2 c.commercialApplication = c.destinations := by
  unfold para2_3Destinations Part30.CompetitionCase.destinations
  cases c.within58_1_2 <;> cases c.commercialApplication with
  | none => rfl
  | some b => cases b <;> rfl

/-- Para 2.4: the grounds on which the court may transfer proceedings, or a
part, out of the Business and Property Division at the Rolls Building.
[QA pdcompetitionlaw-slips] Sub-paragraph (a) is printed with a stray comma
and (c) without a full stop. -/
structure TransferOut where
  /-- (a) the Chapter I or II issue has been resolved. -/
  ca98IssueResolved : Bool
  /-- (b) the part of the claim under s 101 has been resolved. -/
  s101PartResolved : Bool
  /-- (c) the judge considers that what is to be transferred is outside the
  practice direction. -/
  outsideScope : Bool
  deriving DecidableEq, Repr

/-- Para 2.4: the power to transfer out exists. -/
def TransferOut.mayTransfer (t : TransferOut) : Bool :=
  t.ca98IssueResolved || t.s101PartResolved || t.outsideScope

/-- The note to para 2.4 says that r 30.3 sets out the matters to which the
court must have regard. r 30.8(2) disapplies r 30.3 only where r 30.8
applies, and r 30.8 does not apply to proceedings already in the Competition
List or the Commercial or Admiralty Court at the Rolls Building, so the r 30.3
criteria apply to a transfer out under para 2.4. -/
theorem transfer_out_uses_r30_3 (c : Part30.CompetitionCase) (v : Part30.CompetitionVenue)
    (h : c.alreadyIn = some v) : Part30.criteriaApplyToCompetition c = true := by
  simp [Part30.criteriaApplyToCompetition, h]

/-! ## Para 3: notices to the CMA -/

/-- Para 3.1: the documents a party serves on the CMA, at the same time as on
the other parties. -/
structure CMAService where
  /-- The claim is made in whole or in part under s 101. -/
  s101Claim : Bool
  /-- (a) a copy of the statement of case. -/
  statementOfCase : Bool
  /-- (b) the Initial Disclosure List of Documents with copies of the key
  documents provided to the other parties under PD 57AD para 5. -/
  initialDisclosure : Bool
  /-- Served on the CMA at the same time as on the other parties. -/
  sameTime : Bool
  deriving DecidableEq, Repr

/-- Para 3.1 is met. -/
def CMAService.complete (s : CMAService) : Bool :=
  s.statementOfCase && s.sameTime && (!s.s101Claim || s.initialDisclosure)

/-- A party with only a 1998 Act issue need not serve its Initial Disclosure
on the CMA. -/
theorem ca98_only_no_disclosure (s : CMAService) (h : s.s101Claim = false) :
    s.complete = (s.statementOfCase && s.sameTime) := by
  simp [CMAService.complete, h]

/-- Para 3.2: what the CMA tells the parties and the court. -/
inductive CMAPosition
  /-- (a) it has instigated, or has decided to instigate, an investigation of
  the same or similar issues. -/
  | investigating
  /-- (b) it has currently decided against such an investigation. -/
  | decidedAgainst
  /-- Neither: it has not yet decided. -/
  | undecided
  deriving DecidableEq, Repr

/-- Para 3.2: the CMA's notice given on day `d` is in time, the CMA having
been notified of a s 101 claim on day `notified`. -/
abbrev cmaNoticeInTime (cal : Calendar) (notified d : Date) : Prop :=
  withinDaysAfter cal 28 notified d

/-- Para 3.2: the last day for the CMA's notice is 28 days after notification. -/
theorem cmaNoticeInTime_iff (cal : Calendar) (notified d : Date) :
    cmaNoticeInTime cal notified d ↔ notified.num ≤ d.num ∧ d.num ≤ notified.num + 28 :=
  withinDaysAfter_long cal (by decide) notified d

/-! ## Para 3A: stays of s 101 claims -/

/-- Para 3A.1(1): the event from which the CMA's 7 days run. -/
inductive StayTrigger
  /-- (a) giving notice under para 3.2(a). -/
  | noticeUnder3_2a (d : Date)
  /-- (b) deciding at any other time before the conclusion of the proceedings
  to instigate an investigation. -/
  | laterDecision (d : Date)
  deriving DecidableEq, Repr

def StayTrigger.date : StayTrigger → Date
  | .noticeUnder3_2a d => d
  | .laterDecision d => d

/-- Para 3A.1(1)–(2): what the CMA applies for. -/
inductive CMAApplication
  /-- An application for a stay of the claim. -/
  | stay
  /-- (2) an application for directions, where the CMA considers there is a
  good reason why the proceedings should not be stayed. It must explain why
  a stay should not be ordered. -/
  | directions (explainsWhyNoStay : Bool)
  deriving DecidableEq, Repr

/-- Para 3A.1(2): an application for directions must explain why, in the
CMA's opinion, a stay should not be ordered. -/
def CMAApplication.wellFormed : CMAApplication → Bool
  | .stay => true
  | .directions e => e

/-- Para 3A.1(1): the CMA's application made on day `d` is in time. -/
abbrev cmaApplicationInTime (cal : Calendar) (t : StayTrigger) (d : Date) : Prop :=
  withinDaysAfter cal 7 t.date d

/-- Para 3A.1(3): the court may deal with the CMA's application without a
hearing in accordance with r 23.8. -/
def mayDecideOnPaper (agreeTerms agreeNoHearing hearingInappropriate : Bool) : Bool :=
  Part23.mayDealWithoutHearing agreeTerms agreeNoHearing hearingInappropriate

/-- Para 3A.2: the CMA's application notice. -/
structure CMANotice where
  /-- All parties to the claim are respondents. -/
  partiesRespondents : Bool
  /-- The notice requests a hearing (`true`) or a decision without one
  (`false`); `none` if it does neither. -/
  requestsHearing : Option Bool
  deriving DecidableEq, Repr

/-- Para 3A.2: the notice is in proper form. -/
def CMANotice.complies (n : CMANotice) : Bool :=
  n.partiesRespondents && n.requestsHearing.isSome

/-- Para 3A.2: a party who disagrees with a request for a decision without a
hearing notifies the court, the CMA and every other party, with reasons,
within 7 days of receiving the notice. -/
abbrev objectionInTime (cal : Calendar) (received d : Date) : Prop :=
  withinDaysAfter cal 7 received d

/-- Para 3A.3: the matters to which the court must have regard when deciding
whether to stay a s 101 claim because of a CMA investigation. -/
structure StayFactors where
  /-- (a) the undertaking and digital activity covered by the claim and the
  investigation. -/
  undertakingAndActivity : Bool
  /-- (b) the terms and purpose of the relevant requirement. -/
  requirement : Bool
  /-- (c) the conduct complained of. -/
  conduct : Bool
  /-- (d) how far issues decided in the investigation would be relevant. -/
  relevance : Bool
  /-- (e) the stage of the proceedings and the likely duration of the stay. -/
  stageAndDuration : Bool
  /-- (f) the CMA's explanation for a decision to investigate taken more than
  28 days after notification of the claim. -/
  lateExplanation : Bool
  deriving DecidableEq, Repr

/-- Para 3A.3(f): the CMA's decision to investigate was taken more than 28
days after notification of the claim. -/
def lateDecision (notified decided : Date) : Bool := notified.num + 28 < decided.num

/-- Para 3A.3: the court has had regard to every listed matter; (f) is needed
only where the decision was late. -/
def StayFactors.allConsidered (f : StayFactors) (late : Bool) : Bool :=
  f.undertakingAndActivity && f.requirement && f.conduct && f.relevance && f.stageAndDuration
    && (!late || f.lateExplanation)

/-- Para 3A.4: the last day on which a stay may remain in place unless
extended on the CMA's application or otherwise ordered.

Modelling choice: "a period of no more than 12 months" runs from the day the
stay is ordered and ends on the corresponding date 12 calendar months later
(r 2.10, `Date.addMonths`). -/
def stayLimit (ordered : Date) : Date := ordered.addMonths 12

/-- Para 3A.4: a stay ordered on `ordered` and ending on `ends` is within the
limit, or has been extended or otherwise ordered. -/
def stayWithinLimit (ordered ends : Date) (extendedOrOrdered : Bool) : Bool :=
  extendedOrOrdered || decide (ends.num ≤ (stayLimit ordered).num)

/-- Para 3A.5: evidence in support of the CMA's application to extend a stay. -/
structure ExtensionEvidence where
  /-- The progress of the investigation. -/
  progress : Bool
  /-- The period within which the investigation is expected to be completed. -/
  expectedCompletion : Bool
  deriving DecidableEq, Repr

def ExtensionEvidence.complete (e : ExtensionEvidence) : Bool := e.progress && e.expectedCompletion

/-- Para 3A.6: the CMA notifies the court and the parties in writing within 7
days of a CMA breach decision becoming binding on the court under s 102 of
the 2024 Act (that is, once it has become final: s 102(1)–(3)). -/
abbrev breachDecisionNoticeInTime (cal : Calendar) (binding d : Date) : Prop :=
  withinDaysAfter cal 7 binding d

/-! ## Para 4: observations by a competition authority -/

/-- Para 4.1A: the observations a competition authority may make.
[QA pdcompetitionlaw-slips] Para 4.1A calls the oral kind "oral
observations" and para 4.3 "oral representations". -/
inductive Observations
  /-- Written observations: no permission is needed (para 4.1A); notice by
  letter (para 4.2). -/
  | written
  /-- Oral observations: permission is needed (para 4.1A); application by
  letter (para 4.3). -/
  | oral
  deriving DecidableEq, Repr

/-- Para 4.1A: whether the authority needs the court's permission. -/
def Observations.needsPermission : Observations → Bool
  | .written => false
  | .oral => true

/-- Paras 4.2–4.5: the authority's letter to the court. -/
structure AuthorityLetter where
  kind : Observations
  /-- 4.2–4.3: sent by letter at the earliest reasonable opportunity.

  [QA pdcompetitionlaw-para4-3] Para 4.3 omits the addressee ("by letter to
  at the earliest reasonable opportunity"); the letter is read as one to the
  court, as in para 4.2. -/
  byLetterPromptly : Bool
  /-- 4.3: an application for oral representations identifies the claim. -/
  identifiesClaim : Bool
  /-- 4.3: and says why the authority wishes to make oral representations. -/
  givesReasons : Bool
  /-- 4.4: a copy is served on every party at the same time. -/
  servedOnParties : Bool
  /-- 4.5: the authority wants documents from the court. -/
  wantsDocuments : Bool
  /-- 4.5: the request for documents is made with the letter. -/
  documentsRequested : Bool
  deriving DecidableEq, Repr

/-- Paras 4.2–4.4 are met (para 4.5 is a "should", recorded separately). -/
def AuthorityLetter.complies (l : AuthorityLetter) : Bool :=
  l.byLetterPromptly && l.servedOnParties &&
    (l.kind != .oral || (l.identifiesClaim && l.givesReasons))

/-- Para 4.5: a request for documents should be made with the letter. -/
def AuthorityLetter.documentsRequestTimely (l : AuthorityLetter) : Bool :=
  !l.wantsDocuments || l.documentsRequested

/-- Para 4.4: a letter not served on the parties never complies. -/
theorem letter_must_be_served (l : AuthorityLetter) (h : l.servedOnParties = false) :
    l.complies = false := by
  simp [AuthorityLetter.complies, h]

/-- Para 4.6: the court may give case management directions to the authority
on receiving a notice under para 4.2. -/
def mayDirectAuthority (noticeReceived : Bool) : Bool := noticeReceived

/-- Para 4.7: the court serves on every party any directions or order made on
an application under para 4.3 or under para 4.6. -/
def courtServesOnParties (onApplication4_3 under4_6 : Bool) : Bool :=
  onApplication4_3 || under4_6

/-- Para 4.8: in every claim to which the practice direction applies, the
court directs a pre-trial review shortly before trial. -/
def pretrialReviewRequired (c : Claim) : Bool := c.applies

theorem s101_claim_needs_ptr (c : Claim) (h : c.s101Claim = true) :
    pretrialReviewRequired c = true := by
  simp [pretrialReviewRequired, Claim.applies, h]

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- The CMA is notified of a s 101 claim on Monday 4 January 2027. Its
para 3.2 notice is due by Monday 1 February 2027. -/
example : cmaNoticeInTime ew (ymd 2027 1 4) (ymd 2027 2 1) := by decide
example : ¬ cmaNoticeInTime ew (ymd 2027 1 4) (ymd 2027 2 2) := by decide

/-- The CMA gives notice under para 3.2(a) on Friday 26 March 2027 (Good
Friday). Every day counts in a 7-day period, so its application under
para 3A.1 is due by Friday 2 April 2027. -/
example : cmaApplicationInTime ew (.noticeUnder3_2a (ymd 2027 3 26)) (ymd 2027 4 2) := by decide
example : ¬ cmaApplicationInTime ew (.noticeUnder3_2a (ymd 2027 3 26)) (ymd 2027 4 3) := by decide

/-- A decision to investigate taken on 2 February 2027, 29 days after
notification on 4 January, is late, so para 3A.3(f) applies. -/
example : lateDecision (ymd 2027 1 4) (ymd 2027 2 2) = true := by decide
example : lateDecision (ymd 2027 1 4) (ymd 2027 2 1) = false := by decide

/-- A stay ordered on 29 February 2028 may last until 28 February 2029 unless
extended; one ordered on 15 March 2027 until 15 March 2028. -/
example : stayLimit (ymd 2028 2 29) = ymd 2029 2 28 := by decide
example : stayLimit (ymd 2027 3 15) = ymd 2028 3 15 := by decide
example : stayWithinLimit (ymd 2027 3 15) (ymd 2028 3 16) false = false := by decide

end PDCompetitionLaw
end CPR
