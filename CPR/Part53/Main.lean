import CPR.Part24.Main
import CPR.Part18.Main

/-!
# CPR Part 53: Media and Communications Claims

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/53>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part53>
(page "Updated: Thursday, 6 April 2023").

The Part as printed has six rules only. Defamation-specific statements of
case, offers of amends, rulings on meaning and the other defamation
applications are in Practice Direction 53B, which is modelled in
`CPR/PD/PD53B.lean`.
The SLAPP strike-out ground is in r 3.4(2)(d) (modelled in `CPR.Part03.Main`),
not in this Part. Of the Defamation Act 1996, the rules mention only
summary disposal under ss 8–9 and the offer of amends under s 2 (r 53.5);
the statute itself is not modelled.

| Rule | Subject | Status |
|---|---|---|
| r 53.1 | Scope; "media and communications claim"; mandatory and optional issue in the list | formalised (`para3`, `para4`, `isMediaAndCommunicationsClaim`, `mustIssueInList`, `mayIssueInList`) |
| r 53.2 | The Media and Communications List as a specialist list; who hears what | partial: (1)–(3) structural (nominations and authorisations); (4) formalised (`mayHear`) |
| r 53.3 | CPR and PDs apply unless this Part or a PD provides otherwise | structural (`rulesApply`) |
| r 53.4 | Issue in the KBD at the RCJ, marked; District Registry claims transferred | formalised (`IssueDetails.complies`, `mustTransferFromDistrictRegistry`) |
| r 53.5 | Summary disposal under the Defamation Act 1996 | formalised: (2) applied Part 24 rules (list); (3) bar on Part 24 applications, linked to `Part24.Application.mayApply`; (4)–(5) direction to elect on an offer of amends and its required contents |
| r 53.6 | No further information about the identity of the defendant's sources | formalised, linked to `Part18.courtMayOrder` |

Counts (6 rules): formalised 4, partial 1, structural 1, omitted/revoked 0.

## Source check

As at 14 December 2026,
<https://www.legislation.gov.uk/uksi/1998/3132/part/53> states that it is
"up to date with all changes known to be in force on or before 14 December
2026"; its "outstanding changes" box lists only rr 77.1A(c) and 77.2A,
S.I. 2026/97, which are not in Part 53. There are no differences of
substance from the justice.gov.uk text:

* r 53.2(3) and (4)(a): "Business and Property Division" (words substituted
  with effect from 1 October 2026 by S.I. 2026/817, rr 1(4), 12(a)–(b));
  the justice.gov.uk page and this file use that wording.
* r 53.5(2): both sites read "rules 24.4 (procedure), 24.5 (evidence) and
  24.6 (directions)", with no amendment since Part 24 was substituted on
  1 October 2023 (S.I. 2023/788, r 1(1), Sch 2). The bracketed descriptions
  are those of the old Part 24 (current headings: 24.4 "Timing of
  applications and hearing", 24.5 "Application notice and evidence",
  24.6 "Disposal of applications") [QA r53-5-2]; see `appliedPart24Rules`.
* r 53.2(3)–(4): both sites define "A Media and Communications List Judge"
  in r 53.2(3) and then say "a Media and Communications Judge" in r 53.2(4)
  and "no Media and Communications Judge" in r 53.2(4)(a), a term the Part
  does not define [QA r53-2-4]; see `Judge.mcListJudge`.
* Layout only [QA b3-part53]: justice.gov.uk prints a stray "." on a line
  of its own after r 53.1(3)(c), and no space after "(b)" in r 53.1(3)(b),
  r 53.1(4)(a)–(b) and r 53.5(3)(b).
-/

namespace CPR
namespace Part53

open Date Part02

/-! ## r 53.1: scope -/

/-- The court in which a claim is brought. -/
inductive Court
  | highCourt
  | countyCourt
  deriving DecidableEq, Repr

/-- The facts about a claim relevant to r 53.1. -/
structure Claim where
  court : Court
  /-- r 53.1(3): the claim is or includes a claim for defamation. -/
  defamation : Bool
  /-- r 53.1(3)(a): ... a claim for misuse of private information. -/
  misuseOfPrivateInformation : Bool
  /-- r 53.1(3)(b): ... a claim in data protection law. -/
  dataProtection : Bool
  /-- r 53.1(3)(c): ... a claim for harassment by publication. -/
  harassmentByPublication : Bool
  /-- r 53.1(4)(a): the claim arises from the publication or threatened
  publication of information via the media, online or in speech. -/
  arisesFromPublication : Bool
  /-- r 53.1(4)(b): the claim arises from other activities of the media. -/
  arisesFromOtherMediaActivities : Bool
  /-- r 53.1(4): the claimant considers it suitable for resolution in the list. -/
  claimantConsidersSuitable : Bool
  /-- r 53.1(4): Part 63 or another applicable provision prevents issue in
  the list ("subject to Part 63 and any other applicable provisions"). -/
  otherProvisionPrevents : Bool
  /-- r 53.1(2)(b): the claim has been issued in or transferred into the
  Media and Communications List. -/
  inList : Bool
  deriving DecidableEq, Repr

namespace Claim

/-- The four kinds of claim named in r 53.1(3). -/
abbrev listedKind (c : Claim) : Prop :=
  c.defamation = true ∨ c.misuseOfPrivateInformation = true ∨ c.dataProtection = true
    ∨ c.harassmentByPublication = true

/-- r 53.1(3): a High Court claim of one of the listed kinds.

Modelling choice: a claim "falling within paragraph (3)" is read as a
*High Court* claim of a listed kind, since para (3) speaks only of High Court
claims. A County Court claim of a listed kind therefore falls to be
considered under para (4). -/
abbrev para3 (c : Claim) : Prop := c.court = .highCourt ∧ c.listedKind

/-- r 53.1(4): a claim not within para (3) that arises from publication or
other media activities, that the claimant considers suitable for the list,
and that no other provision (e.g. Part 63) keeps out of the list. -/
abbrev para4 (c : Claim) : Prop :=
  ¬ c.para3 ∧ (c.arisesFromPublication = true ∨ c.arisesFromOtherMediaActivities = true)
    ∧ c.claimantConsidersSuitable = true ∧ c.otherProvisionPrevents = false

/-- r 53.1(3): the claim **must** be issued in the Media and Communications List. -/
abbrev mustIssueInList (c : Claim) : Prop := c.para3

/-- r 53.1(4): the claim **may** be issued in the Media and Communications List. -/
abbrev mayIssueInList (c : Claim) : Prop := c.para4

/-- r 53.1(2): a "media and communications claim". -/
abbrev isMediaAndCommunicationsClaim (c : Claim) : Prop :=
  (c.para3 ∨ c.para4) ∧ c.inList = true

/-- A High Court defamation claim must be issued in the list, whatever the
claimant thinks of its suitability (r 53.1(3)). -/
theorem highCourt_defamation_must_issue (c : Claim) (hc : c.court = .highCourt)
    (hd : c.defamation = true) : c.mustIssueInList :=
  ⟨hc, Or.inl hd⟩

/-- Mandatory and optional issue never overlap (r 53.1(3)–(4)). -/
theorem must_and_may_exclusive (c : Claim) : ¬ (c.mustIssueInList ∧ c.mayIssueInList) := by
  rintro ⟨h3, h4, -⟩; exact h4 h3

/-- A claim the claimant does not consider suitable for the list can be in
the list only as a para (3) claim (r 53.1(4)). -/
theorem unsuitable_needs_para3 (c : Claim) (hs : c.claimantConsidersSuitable = false)
    (h : c.isMediaAndCommunicationsClaim) : c.para3 := by
  rcases h with ⟨h | ⟨-, -, hs', -⟩, -⟩
  · exact h
  · rw [hs] at hs'; cases hs'

/-- A claim that has not been issued in or transferred into the list is not
a media and communications claim, even if it is a High Court defamation
claim (r 53.1(2)(b)). -/
theorem not_in_list_not_mc (c : Claim) (h : c.inList = false) :
    ¬ c.isMediaAndCommunicationsClaim := by
  rintro ⟨-, h'⟩; rw [h] at h'; cases h'

end Claim

/-! ## r 53.2: the specialist list and who hears its proceedings

r 53.2(1)–(3) establish the list, the Judge in Charge (nominated by the
President of the King's Bench Division) and the Media and Communications List
Judges (authorised by that President in consultation with the President of
the Business and Property Division). These are structural; para (4) says who
may hear proceedings in the list. -/

/-- The judges named in r 53.2(4). -/
inductive Judge
  /-- A Media and Communications List Judge (r 53.2(3)).

  [QA r53-2-4] r 53.2(3) defines "A Media and Communications List Judge" as
  "a judge authorised by the President of the King's Bench Division, in
  consultation with the President of the Business and Property Division, to
  hear claims in the Media and Communications List". r 53.2(4) then provides
  that proceedings "will be heard by a Media and Communications Judge", and
  r 53.2(4)(a) applies "if no Media and Communications Judge is available".
  Part 53 does not define "Media and Communications Judge".

  Modelling choice: the "Media and Communications Judge" of r 53.2(4) is read
  as the "Media and Communications List Judge" of r 53.2(3). -/
  | mcListJudge
  /-- A Master of the King's Bench Division. -/
  | kbMaster
  /-- Another judge of the King's Bench Division or the Business and
  Property Division (r 53.2(4)(a)). -/
  | otherKBorBPJudge
  /-- A District Judge (r 53.2(4)(b)). -/
  | districtJudge
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- The nature of the matter to be heard, for r 53.2(4). -/
structure Matter where
  /-- r 53.2(4)(a): an urgent application. -/
  urgentApplication : Bool
  /-- A Media and Communications Judge is available. The exception in
  r 53.2(4)(a) applies only "if no Media and Communications Judge is
  available", that is, where this field is `false`. -/
  mcJudgeAvailable : Bool
  /-- r 53.2(4)(b): an application relating to enforcement of a list order or
  judgment for the payment of money. -/
  moneyEnforcement : Bool
  /-- r 53.2(4)(b): the court has ordered otherwise. -/
  courtOrderedOtherwise : Bool
  deriving DecidableEq, Repr

/-- r 53.2(4): whether judge `j` may hear matter `m`.

Modelling choice: r 53.2(4)(b) is read as exclusive: absent a contrary order,
a money-enforcement application is dealt with *only* by a King's Bench Master
or a District Judge. Where the court orders otherwise, such an application
is governed by the general rule (a list judge or a Master). -/
abbrev mayHear (j : Judge) (m : Matter) : Prop :=
  if m.moneyEnforcement = true ∧ m.courtOrderedOtherwise = false then
    j = .kbMaster ∨ j = .districtJudge
  else
    j = .mcListJudge ∨ j = .kbMaster ∨
      (j = .otherKBorBPJudge ∧ m.urgentApplication = true ∧ m.mcJudgeAvailable = false)

/-- A King's Bench Master may hear anything in the list (r 53.2(4)). -/
theorem master_may_hear_anything (m : Matter) : mayHear .kbMaster m := by
  unfold mayHear; split <;> simp

/-- Another KBD or BPD judge may hear a matter only if it is an urgent
application and no list judge is available (r 53.2(4)(a)). -/
theorem other_judge_only_if_urgent (m : Matter) (h : mayHear .otherKBorBPJudge m) :
    m.urgentApplication = true ∧ m.mcJudgeAvailable = false := by
  unfold mayHear at h; split at h <;> simp_all

/-- A District Judge may hear only money-enforcement applications (absent a
contrary order) (r 53.2(4)(b)). -/
theorem districtJudge_only_enforcement (m : Matter) (h : mayHear .districtJudge m) :
    m.moneyEnforcement = true ∧ m.courtOrderedOtherwise = false := by
  unfold mayHear at h; split at h <;> simp_all

/-! ## r 53.3: application of the CPR -/

/-- r 53.3: a general rule or practice direction applies to claims in the
list unless this Part or a practice direction provides otherwise. -/
abbrev rulesApply (part53OrPDProvidesOtherwise : Bool) : Prop :=
  part53OrPDProvidesOtherwise = false

/-! ## r 53.4: issue in the list -/

/-- Where a High Court claim is issued. -/
inductive Office
  /-- The King's Bench Division, Royal Courts of Justice. -/
  | kbdRCJ
  /-- A District Registry of the High Court. -/
  | districtRegistry
  /-- Anywhere else in the High Court (e.g. another Division). -/
  | otherHighCourt
  deriving DecidableEq, Repr

/-- How a media and communications claim was issued in the High Court. -/
structure IssueDetails where
  office : Office
  /-- Marked in the top left corner "Media and Communications List". -/
  markedTopLeft : Bool
  deriving DecidableEq, Repr

/-- r 53.4(1): issued in the KBD at the RCJ and correctly marked. -/
abbrev IssueDetails.complies (i : IssueDetails) : Prop :=
  i.office = .kbdRCJ ∧ i.markedTopLeft = true

/-- r 53.4(2): a claim issued in a District Registry must be transferred
(to the County Court or to the RCJ, as appropriate). -/
abbrev mustTransferFromDistrictRegistry (i : IssueDetails) : Prop :=
  i.office = .districtRegistry

/-- Where a transfer under r 53.4(2) goes. -/
inductive TransferDestination
  | countyCourt
  | royalCourtsOfJustice
  deriving DecidableEq, Repr

/-- A claim that must be transferred under r 53.4(2) was not issued in
compliance with r 53.4(1). -/
theorem transfer_only_if_noncompliant (i : IssueDetails)
    (h : mustTransferFromDistrictRegistry i) : ¬ i.complies := by
  rintro ⟨h', -⟩; rw [h] at h'; cases h'

/-! ## r 53.5: summary disposal under the Defamation Act 1996 -/

/-- r 53.5(2): the Part 24 rules applied to summary disposal under ss 8–9 of
the Act.

[QA r53-5-2] r 53.5(2) reads "In proceedings for summary disposal under
sections 8 and 9 of the Act, rules 24.4 (procedure), 24.5 (evidence) and
24.6 (directions) apply." The bracketed descriptions are those of the
Part 24 in force before 1 October 2023 (S.I. 2023/788 substituted Part 24;
r 53.5(2) has not been amended since). The current headings are r 24.4
"Timing of applications and hearing", r 24.5 "Application notice and
evidence" and r 24.6 "Disposal of applications" (`descriptions_stale`). The
numbers still cover roughly the right content (r 24.4(5) notice of hearing,
r 24.5 evidence, r 24.6 directions), but they now also bring in
r 24.4(1)–(3), on who may apply and when.

Modelling choice: the list is recorded by number, as printed; which content
is meant is left open. -/
def appliedPart24Rules : List String := ["24.4", "24.5", "24.6"]

/-- r 53.5(2): the description printed in brackets after each rule number. -/
def bracketedDescription : String → String
  | "24.4" => "procedure"
  | "24.5" => "evidence"
  | "24.6" => "directions"
  | _ => ""

/-- The heading each of those rules bears in Part 24 as substituted from
1 October 2023. -/
def currentPart24Heading : String → String
  | "24.4" => "Timing of applications and hearing"
  | "24.5" => "Application notice and evidence"
  | "24.6" => "Disposal of applications"
  | _ => ""

/-- **r 53.5(2)** [QA r53-5-2]: none of the three bracketed descriptions is
the current heading of the rule it describes. -/
theorem descriptions_stale :
    ∀ r ∈ appliedPart24Rules, bracketedDescription r ≠ currentPart24Heading r := by
  decide

/-- The state of any application for summary disposal under the Act. -/
structure SummaryDisposal where
  /-- An application for summary disposal under the Act has been made. -/
  applicationMade : Bool
  /-- That application has been disposed of. -/
  applicationDisposedOf : Bool
  /-- Summary relief has been granted on such an application. -/
  summaryReliefGranted : Bool
  deriving DecidableEq, Repr

/-- r 53.5(3): when a Part 24 application may not be made. -/
abbrev SummaryDisposal.barsPart24 (s : SummaryDisposal) : Prop :=
  (s.applicationMade = true ∧ s.applicationDisposedOf = false) ∨ s.summaryReliefGranted = true

/-- Whether an application for summary judgment may be made in a defamation
claim: the ordinary Part 24 timing rules (r 24.4) plus the r 53.5(3) bar. -/
abbrev mayApplyForSummaryJudgment (a : Part24.Application) (s : SummaryDisposal) : Prop :=
  a.mayApply ∧ ¬ s.barsPart24

/-- While a summary disposal application is pending, no Part 24 application
may be made, however the Part 24 timing rules stand (r 53.5(3)(a)). Even a
defendant, who under Part 24 may always apply, is barred. -/
theorem pending_disposal_bars_part24 (a : Part24.Application) (s : SummaryDisposal)
    (hm : s.applicationMade = true) (hd : s.applicationDisposedOf = false) :
    ¬ mayApplyForSummaryJudgment a s :=
  fun ⟨_, h⟩ => h (Or.inl ⟨hm, hd⟩)

/-- Once summary relief has been granted under the Act, no Part 24
application may be made (r 53.5(3)(b)). -/
theorem relief_granted_bars_part24 (a : Part24.Application) (s : SummaryDisposal)
    (hr : s.summaryReliefGranted = true) : ¬ mayApplyForSummaryJudgment a s :=
  fun ⟨_, h⟩ => h (Or.inr hr)

/-- Where a summary disposal application has been disposed of without
summary relief (e.g. dismissed), r 53.5(3) no longer bars Part 24: only the
ordinary Part 24 rules apply. -/
theorem disposed_without_relief (a : Part24.Application) (s : SummaryDisposal)
    (hd : s.applicationDisposedOf = true) (hr : s.summaryReliefGranted = false) :
    mayApplyForSummaryJudgment a s ↔ a.mayApply := by
  simp [mayApplyForSummaryJudgment, SummaryDisposal.barsPart24, hd, hr]

/-- r 53.5(3) only ever narrows Part 24: anything it permits, Part 24 permits. -/
theorem part53_narrows_part24 (a : Part24.Application) (s : SummaryDisposal)
    (h : mayApplyForSummaryJudgment a s) : a.mayApply := h.1

/-- A defendant who is barred by r 53.5(3) cannot rely on r 24.4's freedom
for defendants: the bar is absolute while it lasts. -/
theorem defendant_barred_too (a : Part24.Application) (s : SummaryDisposal)
    (_ : a.applicant = .defendant) (h : s.barsPart24) : ¬ mayApplyForSummaryJudgment a s :=
  fun ⟨_, h'⟩ => h' h

/-- r 53.5(4)–(5): a direction that the defendant elect whether or not to make
an offer to make amends under s 2 of the Act. -/
structure ElectionDirection where
  /-- (5)(a): the time by which the election is to be made. -/
  electionBy : Option Date
  /-- (5)(a): the manner in which the election is to be made is specified. -/
  electionMannerSpecified : Bool
  /-- (5)(b): the time by which notification of the election is to be given
  to the court and the other parties. -/
  notificationBy : Option Date
  /-- (5)(b): the manner of notification is specified. -/
  notificationMannerSpecified : Bool
  deriving DecidableEq, Repr

/-- r 53.5(4): the power to direct an election exists "on any application
for summary disposal". -/
abbrev mayDirectElection (onSummaryDisposalApplication : Bool) : Prop :=
  onSummaryDisposalApplication = true

/-- r 53.5(5): a direction must specify the time and the manner both of the
election and of its notification. -/
abbrev ElectionDirection.complete (d : ElectionDirection) : Prop :=
  d.electionBy.isSome = true ∧ d.electionMannerSpecified = true ∧
    d.notificationBy.isSome = true ∧ d.notificationMannerSpecified = true

/-- A direction that fixes no date for the election does not comply with
r 53.5(5)(a). -/
theorem direction_needs_election_date (d : ElectionDirection) (h : d.electionBy = none) :
    ¬ d.complete := by
  rintro ⟨h', -⟩; rw [h] at h'; cases h'

/-- The defendant's election, and its notification, are in time if made on or
before the dates specified in the direction. -/
abbrev ElectionDirection.electionInTime (d : ElectionDirection) (electedOn notifiedOn : Date) :
    Prop :=
  (∀ t, d.electionBy = some t → electedOn.num ≤ t.num) ∧
    (∀ t, d.notificationBy = some t → notifiedOn.num ≤ t.num)

/-! ## r 53.6: sources of information -/

/-- r 53.6: a party "will not be required" to give further information about
the identity of the defendant's sources unless the court orders otherwise. -/
abbrev sourcesProtected (aboutIdentityOfSources courtOrdersOtherwise : Bool) : Prop :=
  aboutIdentityOfSources = true ∧ courtOrdersOtherwise = false

/-- The Part 18 view of a request. r 18.1(2) makes the power to order
further information "subject to any rule of law to the contrary", and the
note under r 18.1 says that Part 53 "restricts requirements for providing
further information about sources of information".

Modelling choice: r 53.6 is treated as a "rule of law to the contrary" within
r 18.1(2); the note does not use those words. -/
def toPart18Matter (inDispute otherRuleOfLaw aboutIdentityOfSources courtOrdersOtherwise : Bool) :
    Part18.Matter where
  inDispute := inDispute
  inStatementOfCase := true
  ruleOfLawToContrary := otherRuleOfLaw || (aboutIdentityOfSources && !courtOrdersOtherwise)

/-- Absent an order to the contrary, no Part 18 order can require further
information about the identity of the defendant's sources, however much the
matter is in dispute (r 53.6 with r 18.1(2)). -/
theorem no_part18_order_about_sources (inDispute otherRuleOfLaw : Bool) (r : Part18.Request) :
    ¬ Part18.courtMayOrder (toPart18Matter inDispute otherRuleOfLaw true false) r := by
  rintro ⟨-, h⟩
  simp [toPart18Matter] at h

/-- r 53.6 has no effect on requests not about the identity of sources. -/
theorem sources_rule_irrelevant_otherwise (inDispute otherRuleOfLaw c : Bool)
    (r : Part18.Request) :
    Part18.courtMayOrder (toPart18Matter inDispute otherRuleOfLaw false c) r ↔
      inDispute = true ∧ otherRuleOfLaw = false := by
  simp [Part18.courtMayOrder, toPart18Matter]

/-! ## Examples -/

section Examples

private def defamationHC : Claim :=
  { court := .highCourt, defamation := true, misuseOfPrivateInformation := false,
    dataProtection := false, harassmentByPublication := false,
    arisesFromPublication := true, arisesFromOtherMediaActivities := false,
    claimantConsidersSuitable := false, otherProvisionPrevents := false, inList := true }

/-- A High Court libel claim in the list is a media and communications claim
even though the claimant did not regard it as suitable. -/
example : defamationHC.isMediaAndCommunicationsClaim := by decide

/-- A malicious falsehood claim about a newspaper article, issued in the list
by a claimant who considers it suitable, is within r 53.1(4). -/
example : ({ defamationHC with defamation := false, claimantConsidersSuitable := true } :
    Claim).isMediaAndCommunicationsClaim := by decide

/-- ... but not if it was issued outside the list. -/
example : ¬ ({ defamationHC with
      defamation := false, claimantConsidersSuitable := true, inList := false } :
    Claim).isMediaAndCommunicationsClaim := by decide

/-- While an application for summary disposal under the Act is pending, no
Part 24 application may be made. -/
example : SummaryDisposal.barsPart24
    { applicationMade := true, applicationDisposedOf := false,
      summaryReliefGranted := false } := by decide

/-- An urgent application with no list judge available may go to a KBD judge. -/
example : mayHear .otherKBorBPJudge
    { urgentApplication := true, mcJudgeAvailable := false, moneyEnforcement := false,
      courtOrderedOtherwise := false } := by decide

/-- An election direction specifying 5 January 2027 for both steps, elected
and notified on 4 January 2027, is complied with. -/
example :
    let d : ElectionDirection :=
      { electionBy := some (Date.ofYMD 2027 1 5), electionMannerSpecified := true,
        notificationBy := some (Date.ofYMD 2027 1 5), notificationMannerSpecified := true }
    d.complete ∧ d.electionInTime (Date.ofYMD 2027 1 4) (Date.ofYMD 2027 1 4) := by
  refine ⟨by decide, ?_, ?_⟩ <;> intro t ht <;> cases ht <;> decide

end Examples

end Part53
end CPR
