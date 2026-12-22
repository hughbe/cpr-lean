import CPR.Part26.Main

/-!
# CPR Part 27: The Small Claims Track

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/27>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part27>
(page "Updated: Sunday, 1 October 2023").

| Rule | Subject | Status |
|---|---|---|
| r 27.1 | Scope; "small claim" | formalised (linked to the Part 26 normal track) |
| r 27.2 | Parts and rules that do not apply to small claims | formalised ((2A) structural) |
| r 27.3 | Any final remedy available on other tracks | structural |
| r 27.4 | Directions after allocation; 21 days' notice; documents 14 days before | formalised |
| r 27.5 | Experts only with permission | formalised |
| r 27.6 | Preliminary hearing: grounds, 14 days' notice, treated as final | formalised |
| r 27.7 | Power to add to, vary or revoke directions | structural |
| r 27.8 | Conduct of the hearing; reasons | structural |
| r 27.9 | Non-attendance at the final hearing; 7-day notice | formalised |
| r 27.10 | Disposal without a hearing by agreement | formalised |
| r 27.11 | Setting judgment aside; 14 days; conditions | formalised |
| r 27.12 | — | revoked (S.I. 2000/2092, 2 October 2000) |
| r 27.13 | — | revoked (S.I. 2000/2092, 2 October 2000) |
| r 27.14 | Costs on the small claims track | formalised ((1) without the "unless paragraph (5)" words omitted in 2013; PD 51ZE pilot (2A) modelled separately) |
| r 27.15 | Costs after reallocation to or from the small claims track | formalised |

Counts: 10 formalised, 0 partial, 3 structural (rr 27.3, 27.7, 27.8),
2 revoked (rr 27.12, 27.13).

Money is in **pence** (`Part16.pounds n = n * 100`).

The sums r 27.14(2) refers to are not on the rule page: they are in
Practice Direction 27A para 7.2–7.3 (page "Updated: Thursday, 6 April 2023":
£260 for legal advice on an injunction or specific performance claim; £95
per day per person for loss of earnings or leave; £750 per expert) and in
Table 2 of Practice Direction 45 (page "Updated: Thursday, 28 March 2024")
for the fixed issue costs. They are kept as separate, named data
(`pd27A`, `table2Band`) so they can be updated without changing the rule
definitions. PD 27A is modelled in `CPR/PD/PD27A.lean`, which uses `pd27A`
for paras 7.2–7.3 (`PD27A.limits`).

## Source check

The legislation.gov.uk text,
<https://www.legislation.gov.uk/uksi/1998/3132/part/27>, is "up to date with
all changes known to be in force on or before 14 December 2026" (outstanding
effects listed concern only rr 77.1A(c) and 77.2A, S.I. 2026/97). No
amendment to Part 27 since S.I. 2023/788 r 17 (1 October 2023). Differences
from the justice.gov.uk page:

* **r 27.14(1)** [QA r27-14-1]: justice.gov.uk reads "... allocated to the
  small claims track unless paragraph (5) applies". On legislation.gov.uk the
  words after "small claims track" are omitted, as are r 27.14(5)–(6), by
  S.I. 2013/262 r 9(c) (1 April 2013) (annotation F19). The rule applies to
  any case allocated to the small claims track (`r27_14Applies`). The
  reference to paragraph "(5)" appears only on the justice.gov.uk page, not in
  the rule.
* **Note after r 27.14** [QA r27-14-note]: legislation.gov.uk prints "(Rule
  26.7(3) allows the parties to consent to a claim being allocated to a track
  where the financial value of the claim exceeds the limit for that track)".
  The cross-reference is out of date. Since S.I. 2023/572 (1 October 2023)
  r 26.7(3) concerns allocation after mediation, and Part 26 has no consent
  rule; the parties' views are only a factor (r 26.13(1)(h)). justice.gov.uk does not
  print the note. The note is not modelled as law (see
  `Part26.Claim.mayAllocate`).
* **Note to r 27.1(2)** [QA r27-1-2-note]: the third bullet reads "the
  financial value of any claim for damages in respect of those repairs or
  other work is not more than £1,000);". The operative test is
  r 26.9(1)(b)(iii) ("the value of any other claim for damages"), which the
  fourth bullet also uses and `Part26.Claim.repairWithinSmall` models. The
  fourth bullet, added by S.I. 2023/105 r 19(b) (6 April 2023), names "the
  Renting Home (Wales) Act 2016" (the Renting Homes (Wales) Act 2016, spelt
  correctly earlier in the same note; the slip is in the S.I. as made), and
  the third bullet keeps its closing ")" although the fourth now closes the
  parenthesis. justice.gov.uk reads "the financial value of any other claim
  for damages is not more than £1,000);" in the third bullet. The note as
  made in 1998 and the note in force both read "any claim for damages in
  respect of those repairs or other work", and legislation.gov.uk records no
  amendment of those words.
* **Note to r 27.5** [QA r27-5]: justice.gov.uk prints "( Rule 27.14(3)(d)
  provides for the payment of an expert’s fees)". legislation.gov.uk shows the
  words omitted by S.I. 2012/2208 r 4(a) (1 October 2012; annotation F15). In
  any case the cross-reference is out of date, because experts' fees are now
  in r 27.14(2)(f). The note is not modelled.
* **r 27.14 on legislation.gov.uk** [QA r27-14-3]: the live paragraph "(3) A
  party’s rejection of an offer in settlement will not of itself constitute
  unreasonable behaviour …" is followed by "F41(3) . . . .", the old (3)
  omitted by S.I. 2006/1689 r 5(b) when r 5(c) renumbered (2A) as (3)
  (2 October 2006). The record is accurate, but the page shows two
  paragraphs "(3)" in sequence. Annotation F36 reads "(S.I. 2012/2208), rues
  1, 4(b)(iii)" for "rules". Both are display points on legislation.gov.uk
  only.
* rr 27.12–27.13: revoked by S.I. 2000/2092 r 11 (2 October 2000); same
  status on both sites.

The PD 51ZE small claims mediation pilot (22 May 2024 to 6 April 2027)
adds r 27.8(7) and r 27.14(2A) for pilot claims. These are modelled
separately at the end of the r 27.8 and r 27.14 sections (`pilot…`
declarations), apart from the rule-text model. Source: PD 51ZE paras
7–8, justice.gov.uk page "Updated: Thursday, 1 October 2026". The whole of
PD 51ZE is modelled in `CPR/PD/PD51ZE.lean`.

[QA pd51ze-annex-r27-14] PD 51ZE para 4 says that the rules "as so modified
are set out in the annex", but the annex prints r 27.14 as it stood before
S.I. 2023/572 r 9(3) (1 October 2023): the note "(Rules 46.11 and 46.13 make
provision ...)", (2)(a) "fixed costs ... which– (i) are payable under Part
45; or (ii) would be payable under Part 45 if that Part applied to the
claim" and (h) "the Stage 1 and, where relevant, the Stage 2 fixed costs in
rule 45.18". Para 8 inserts only (2A), so the current text of (2)(a) and (h)
governs pilot claims: `issueFixedCosts` and `ProtocolCosts` model it, and
`Conduct.withPilotMediation` models (2A).
-/

namespace CPR
namespace Part27

open Date Part02 Part26
open Part16 (pounds)

/-! ## r 27.1: scope -/

/-- r 27.1(2): a claim being dealt with under Part 27 (allocated to the small
claims track) is a "small claim". -/
abbrev isSmallClaim (t : Track) : Prop := t = .smallClaims

/-- The note to r 27.1 restates r 26.9: a claim whose normal track is the small
claims track is never worth more than £10,000. -/
theorem normal_small_value_le (c : Claim) (h : c.normalTrack = .smallClaims) :
    c.value ≤ pounds 10000 :=
  Nat.le_of_not_lt fun hlt => not_small_of_value_gt c hlt h

/-! ## r 27.2: extent to which other Parts apply -/

/-- r 27.2(1)–(2): whether rule `rule` of Part `part` applies to a small claim
(`rule = 0` stands for the Part as a whole). `interimInjunction` says whether a
Part 25 provision is being used for an interim injunction.

* Part 25 only so far as it relates to interim injunctions;
* Parts 31, 33, 36 not at all;
* Part 32 only r 32.1;
* Part 35 only rr 35.1, 35.3, 35.7, 35.8;
* Part 18 not at all (but see r 27.2(3));
* Part 39 only rr 39.2, 39.8, 39.9;
* every other Part applies (r 27.2(2)), "except to the extent that a rule or
  a practice direction under this Part limits such application" and subject
  to (2A). Those limits are not modelled. -/
def appliesToSmallClaims (part rule : Nat) (interimInjunction : Bool := false) : Bool :=
  match part with
  | 25 => interimInjunction
  | 31 => false
  | 32 => rule == 1
  | 33 => false
  | 35 => [1, 3, 7, 8].contains rule
  | 18 => false
  | 36 => false
  | 39 => [2, 8, 9].contains rule
  | _ => true

/-- **r 27.2(1)(g)**: no rule of Part 36 (offers to settle) applies to a small
claim, so Part 36 costs consequences can never arise. -/
theorem part36_never_applies (r : Nat) (b : Bool) : appliesToSmallClaims 36 r b = false := rfl

/-- r 27.2(1)(b): Part 31 (disclosure and inspection) does not apply. -/
theorem part31_never_applies (r : Nat) (b : Bool) : appliesToSmallClaims 31 r b = false := rfl

/-- r 27.2(1)(e): of Part 35 the duty to restrict expert evidence, the
expert's overriding duty and the single joint expert rules survive; r 35.4
(permission) does not, its place being taken by r 27.5. -/
example : appliesToSmallClaims 35 1 = true ∧ appliesToSmallClaims 35 7 = true ∧
    appliesToSmallClaims 35 4 = false := by decide

/-- r 27.2(1)(h): r 39.2 (public hearing) applies; r 39.3 does not. -/
example : appliesToSmallClaims 39 2 = true ∧ appliesToSmallClaims 39 3 = false := by decide

/-- r 27.2(1)(a): interim injunctions are available; other interim remedies are not. -/
example : appliesToSmallClaims 25 1 true = true ∧ appliesToSmallClaims 25 7 false = false := by
  decide

/-- r 27.2(1)(f), (3): a party cannot use Part 18, but the court may order
further information of its own initiative. -/
abbrev mayOrderFurtherInformation (ofOwnInitiative appropriate : Bool) : Prop :=
  ofOwnInitiative = true ∧ appropriate = true

/-! ## r 27.3: final remedies (structural) -/

/-- r 27.3: the court may grant any final remedy it could grant on the fast,
intermediate or multi-track. -/
abbrev mayGrantFinalRemedy (availableOnOtherTrack : Bool) : Prop := availableOnOtherTrack = true

/-! ## r 27.4: preparation for the hearing -/

/-- r 27.4(1): what the court does after allocation. -/
inductive AfterAllocation
  /-- (a) standard directions and a final hearing date. -/
  | standardDirections
  /-- (b) special directions and a final hearing date. -/
  | specialDirections
  /-- (c) special directions, with further directions considered within 28 days. -/
  | specialDirectionsWithReview
  /-- (d) a preliminary hearing under r 27.6. -/
  | preliminaryHearing
  /-- (e) notice of a proposal to deal with the claim without a hearing (r 27.10). -/
  | proposeNoHearing
  deriving DecidableEq, Repr

/-- r 27.4(2)(a): at least 21 days' notice of the final hearing, unless the
parties agree to accept less. -/
abbrev finalHearingNoticeOk (cal : Calendar) (noticeGiven hearing : Date)
    (agreedToLess : Bool) : Prop :=
  agreedToLess = true ∨ atLeastDaysBefore cal 21 hearing noticeGiven

theorem finalHearingNoticeOk_iff (cal : Calendar) (n h : Date) :
    finalHearingNoticeOk cal n h false ↔ n.num + 22 ≤ h.num := by
  simp only [finalHearingNoticeOk, atLeastDaysBefore_long cal (by decide : 5 < 21)]
  constructor
  · intro hh; cases hh with
    | inl h => exact absurd h (by decide)
    | inr h => omega
  · intro hh; exact Or.inr (by omega)

/-- r 27.4(3)(a)(i): standard direction: documents filed and served at least
14 days before the final hearing. -/
abbrev documentsInTime (cal : Calendar) (hearing filed : Date) : Prop :=
  atLeastDaysBefore cal 14 hearing filed

/-- r 27.4(1)(c): further directions considered no later than 28 days after
the special directions were given. -/
abbrev reviewInTime (cal : Calendar) (directionsDate reviewDate : Date) : Prop :=
  withinDaysAfter cal 28 directionsDate reviewDate

/-- Hearing on Monday 3 March 2025: notice must go out by Sunday 9 February
(21 clear days), documents by 16 February (14 clear days). -/
example : finalHearingNoticeOk Calendar.englandWales (ofYMD 2025 2 9) (ofYMD 2025 3 3) false := by
  decide
example : ¬ finalHearingNoticeOk Calendar.englandWales (ofYMD 2025 2 10) (ofYMD 2025 3 3) false := by
  decide
example : documentsInTime Calendar.englandWales (ofYMD 2025 3 3) (ofYMD 2025 2 16) := by decide
example : ¬ documentsInTime Calendar.englandWales (ofYMD 2025 3 3) (ofYMD 2025 2 17) := by decide

/-! ## r 27.5: experts -/

/-- r 27.5: no expert evidence, written or oral, at a hearing without the
court's permission. -/
abbrev expertEvidenceAdmissible (permission : Bool) : Prop := permission = true

/-! ## r 27.6: preliminary hearing -/

/-- r 27.6(1): the grounds on which a preliminary hearing may be held. -/
structure PrelimGrounds where
  /-- (a)(i) special directions are needed to ensure a fair hearing. -/
  specialDirectionsNeeded : Bool
  /-- (a)(ii) a party needs to attend to understand what they must do. -/
  attendanceNeeded : Bool
  /-- (b) to dispose of the claim because a party has no real prospect of success. -/
  noRealProspect : Bool
  /-- (c) to strike out a statement of case disclosing no reasonable grounds. -/
  noReasonableGrounds : Bool
  deriving DecidableEq, Repr

/-- r 27.6(1): "but only" on these grounds. (r 27.6(2): the court must also
have regard to limiting the parties' expense of attending.) -/
abbrev PrelimGrounds.mayHold (g : PrelimGrounds) : Prop :=
  (g.specialDirectionsNeeded = true ∧ g.attendanceNeeded = true) ∨ g.noRealProspect = true ∨
    g.noReasonableGrounds = true

/-- r 27.6(1)(a): the need for special directions is not enough on its own;
attendance must also be necessary. -/
theorem special_directions_alone_insufficient (g : PrelimGrounds)
    (h1 : g.attendanceNeeded = false) (h2 : g.noRealProspect = false)
    (h3 : g.noReasonableGrounds = false) : ¬ g.mayHold := by
  simp [PrelimGrounds.mayHold, h1, h2, h3]

/-- r 27.6(3): at least 14 days' notice of a preliminary hearing. -/
abbrev prelimNoticeOk (cal : Calendar) (noticeGiven hearing : Date) : Prop :=
  atLeastDaysBefore cal 14 hearing noticeGiven

/-- r 27.6(4): the preliminary hearing may be treated as the final hearing
only if all parties agree. -/
abbrev mayTreatAsFinal (agreements : List Bool) : Prop :=
  agreements ≠ [] ∧ agreements.all id = true

/-- r 27.6(5)(a): at or after the preliminary hearing, at least 21 days' notice
of the final hearing unless the parties accept less (as r 27.4(2)). -/
abbrev finalNoticeAfterPrelimOk := finalHearingNoticeOk

/-! ## rr 27.7–27.8: directions and the hearing (structural) -/

/-- r 27.7: the court may add to, vary or revoke directions (an unconditioned power). -/
abbrev mayVaryDirections : Prop := True

/-- r 27.8: the conduct of the hearing. -/
structure HearingConduct where
  /-- (1) the method adopted is one the court considers fair. -/
  fairMethod : Bool
  /-- (6) the court gave reasons for its decision. -/
  reasonsGiven : Bool
  /-- (4) evidence taken on oath (not required). -/
  evidenceOnOath : Bool
  /-- (5) cross-examination limited (permitted). -/
  crossExaminationLimited : Bool
  deriving DecidableEq, Repr

/-- r 27.8: the hearing complies if the method is fair and reasons are given;
whether evidence was on oath and whether cross-examination was limited do not
matter ((3)–(5)). -/
abbrev HearingConduct.complies (h : HearingConduct) : Prop :=
  h.fairMethod = true ∧ h.reasonsGiven = true

/-- r 27.8(7), inserted for pilot claims by PD 51ZE para 7: the court must
also consider whether any sanction is appropriate in all the circumstances,
having regard to whether the parties attended mediation by the Mediation
Service.

This paragraph is not in the rule text on legislation.gov.uk, where r 27.8
is unamended. It is the PD 51ZE modification, which applies only to pilot claims. -/
abbrev HearingConduct.compliesUnderPilot (h : HearingConduct) (pilotClaim
    consideredMediationSanction : Bool) : Prop :=
  h.complies ∧ (pilotClaim = true → consideredMediationSanction = true)

/-- Outside the pilot, the modified test is the ordinary r 27.8 test. -/
theorem compliesUnderPilot_non_pilot (h : HearingConduct) (b : Bool) :
    h.compliesUnderPilot false b ↔ h.complies := by
  simp [HearingConduct.compliesUnderPilot]

/-! ## r 27.9: non-attendance at the final hearing -/

/-- r 27.9(1): a party's notice that it will not attend. -/
structure AbsenceNotice where
  /-- (a) date of written notice to the court and the other party. -/
  noticeGiven : Date
  /-- (b) latest date on which other documents filed were served on the other
  party (`none` if there were none). -/
  documentsServed : Option Date
  /-- (c) the notice asks the court to decide the claim in the party's absence. -/
  requestsDecision : Bool
  /-- (c) the notice confirms compliance with (a) and (b). -/
  confirmsCompliance : Bool
  deriving DecidableEq, Repr

/-- Whether the r 27.9(1)(b) documents were served at least 7 days before. -/
def docsServedInTime (cal : Calendar) (hearing : Date) : Option Date → Bool
  | none => true
  | some d => decide (atLeastDaysBefore cal 7 hearing d)

/-- r 27.9(1): a valid notice: (a) and (b) at least 7 days before the hearing,
and (c) the request and confirmation. -/
abbrev AbsenceNotice.valid (cal : Calendar) (hearing : Date) (n : AbsenceNotice) : Prop :=
  atLeastDaysBefore cal 7 hearing n.noticeGiven ∧ docsServedInTime cal hearing n.documentsServed = true ∧
    n.requestsDecision = true ∧ n.confirmsCompliance = true

/-- A party's position at the final hearing. -/
structure AtHearing where
  attended : Bool
  /-- gave a valid r 27.9(1) notice. -/
  validNotice : Bool
  deriving DecidableEq, Repr

/-- r 27.9(1): the court will take an absent party's statement of case and
documents into account. -/
abbrev mustConsiderPapers (p : AtHearing) : Prop :=
  p.attended = false ∧ p.validNotice = true

/-- r 27.9(2): the claim may be struck out if the claimant neither attends nor
gives notice. -/
abbrev mayStrikeOutClaim (c : AtHearing) : Prop :=
  c.attended = false ∧ c.validNotice = false

/-- r 27.9(3): the court may decide the claim on the claimant's evidence alone
if the defendant neither attends nor gives notice, and the claimant attends or
gives notice.

Modelling choice: r 27.9(3)(a) begins "a defendant does not" and has two
limbs, "(i) attend the hearing; or (ii) give the notice referred to in
paragraph (1)". It is read as a defendant who does neither. On the other reading, a defendant who does not
do one of the two, the paragraph would cover every defendant who attends,
since a party who attends gives no notice. -/
abbrev mayDecideOnClaimantsEvidence (c d : AtHearing) : Prop :=
  (d.attended = false ∧ d.validNotice = false) ∧ (c.attended = true ∨ c.validNotice = true)

/-- r 27.9(4): if neither party attends or gives notice, the claim and any
defence and counterclaim may be struck out. -/
abbrev mayStrikeOutEverything (c d : AtHearing) : Prop :=
  c.attended = false ∧ c.validNotice = false ∧ d.attended = false ∧ d.validNotice = false

/-- **r 27.9**: a claimant who gives a valid notice cannot have the claim struck
out for non-attendance. -/
theorem notice_protects_claimant (c d : AtHearing) (h : c.validNotice = true) :
    ¬ mayStrikeOutClaim c ∧ ¬ mayStrikeOutEverything c d := by
  simp [mayStrikeOutClaim, mayStrikeOutEverything, h]

/-- Notice for a hearing on Friday 14 March 2025 given on Thursday 6 March (7
clear days before): valid; given on 7 March: too late. -/
example : AbsenceNotice.valid Calendar.englandWales (ofYMD 2025 3 14)
    ⟨ofYMD 2025 3 6, none, true, true⟩ := by decide
example : ¬ AbsenceNotice.valid Calendar.englandWales (ofYMD 2025 3 14)
    ⟨ofYMD 2025 3 7, none, true, true⟩ := by decide

/-! ## r 27.10: disposal without a hearing -/

/-- r 27.10: the court may deal with the claim without a hearing only if all
parties agree. -/
abbrev mayDisposeWithoutHearing (agreements : List Bool) : Prop :=
  agreements ≠ [] ∧ agreements.all id = true

/-! ## r 27.11: setting judgment aside and re-hearing -/

/-- r 27.11: an application to set aside a small claims judgment. -/
structure SetAside where
  /-- (1)(a) the applicant was present or represented at the hearing. -/
  presentOrRepresented : Bool
  /-- (1)(b) the applicant gave written notice under r 27.9(1). -/
  gaveR27_9Notice : Bool
  /-- (5) the court dealt with the claim without a hearing under r 27.10. -/
  disposedWithoutHearing : Bool
  /-- (2) the day on which notice of the judgment was served on the applicant. -/
  judgmentNoticeServed : Date
  /-- (2) the day the application was made. -/
  applied : Date
  /-- (3)(a) good reason for not attending, being represented or giving notice. -/
  goodReason : Bool
  /-- (3)(b) reasonable prospect of success at the hearing. -/
  reasonableProspect : Bool
  deriving DecidableEq, Repr

/-- r 27.11(1), (5): who may apply. -/
abbrev SetAside.mayApply (a : SetAside) : Prop :=
  a.presentOrRepresented = false ∧ a.gaveR27_9Notice = false ∧ a.disposedWithoutHearing = false

/-- r 27.11(2): not more than 14 days after the day notice of judgment was served. -/
abbrev SetAside.inTime (cal : Calendar) (a : SetAside) : Prop :=
  withinDaysAfter cal 14 a.judgmentNoticeServed a.applied

/-- r 27.11(3): the court may grant the application only if all conditions hold. -/
abbrev SetAside.mayGrant (cal : Calendar) (a : SetAside) : Prop :=
  a.mayApply ∧ a.inTime cal ∧ a.goodReason = true ∧ a.reasonableProspect = true

theorem SetAside.inTime_iff (cal : Calendar) (a : SetAside) :
    a.inTime cal ↔ a.judgmentNoticeServed.num ≤ a.applied.num ∧
      a.applied.num ≤ a.judgmentNoticeServed.num + 14 :=
  withinDaysAfter_long cal (by decide) _ _

/-- **r 27.11(2)–(3)**: an application made more than 14 days after service of
notice of the judgment does not satisfy `mayGrant`, however good the reason.
The model does not include an extension of the 14 days by the court under
r 3.1(2)(a). -/
theorem late_never_granted (cal : Calendar) (a : SetAside)
    (h : a.judgmentNoticeServed.num + 14 < a.applied.num) : ¬ a.mayGrant cal := by
  intro ⟨_, ht, _⟩
  have := (SetAside.inTime_iff cal a).mp ht
  omega

/-- **r 27.11(5)**: no set-aside where the claim was decided on paper under r 27.10. -/
theorem paper_disposal_no_set_aside (cal : Calendar) (a : SetAside)
    (h : a.disposedWithoutHearing = true) : ¬ a.mayGrant cal := by
  intro ⟨⟨_, _, hd⟩, _⟩
  rw [hd] at h; exact Bool.false_ne_true h

/-- **r 27.11(1)(b)**: a party who asked to be dealt with in its absence under
r 27.9(1) cannot apply. -/
theorem notice_giver_cannot_apply (cal : Calendar) (a : SetAside)
    (h : a.gaveR27_9Notice = true) : ¬ a.mayGrant cal := by
  intro ⟨⟨_, hn, _⟩, _⟩
  rw [hn] at h; exact Bool.false_ne_true h

/-- Notice of judgment served Monday 2 December 2024: an application on
16 December is in time; on 17 December it is too late. -/
example : (SetAside.mk false false false (ofYMD 2024 12 2) (ofYMD 2024 12 16) true true).mayGrant
    Calendar.englandWales := by decide
example : ¬ (SetAside.mk false false false (ofYMD 2024 12 2) (ofYMD 2024 12 17) true true).mayGrant
    Calendar.englandWales := by decide

/-- r 27.11(4): if judgment is set aside the court must fix a new hearing,
which may follow immediately and be taken by the same judge. -/
structure AfterSetAside where
  newHearingFixed : Bool
  deriving DecidableEq, Repr

abbrev AfterSetAside.complies (s : AfterSetAside) : Prop := s.newHearingFixed = true

/-! ## r 27.14: costs on the small claims track -/

/-- r 27.14(1): the rule applies to any case allocated to the small claims
track.

[QA r27-14-1] legislation.gov.uk shows the words "unless paragraph (5)
applies" omitted, with r 27.14(5)–(6), by S.I. 2013/262 r 9(c) from 1 April
2013; justice.gov.uk still prints them. There is no exception. -/
abbrev r27_14Applies (allocated : Track) : Prop := allocated = .smallClaims

/-- r 27.14(1): every small claim is within the costs rule; nothing else is. -/
theorem r27_14Applies_iff (t : Track) : r27_14Applies t ↔ isSmallClaim t := Iff.rfl

/-- How the claim form was served, for PD 45 Table 2. -/
inductive IssueService
  /-- served by the court or by any method other than personal service by the claimant. -/
  | courtOrOther
  /-- served personally by the claimant. -/
  | personalByClaimant
  deriving DecidableEq, Repr

/-- PD 45 Table 2 (r 45.17), referred to by r 27.14(2)(a): the fixed
commencement costs for the value band of the claim, as (court / other
service, personal service by the claimant), in pence; `none` for claims of
£25 or less (no band). A claim solely for delivery of goods with no value
stated is in the £1,000–£5,000 row. -/
def table2Band (value : Nat) (goodsOnlyNoValue : Bool) : Option (Nat × Nat) :=
  if goodsOnlyNoValue then some (pounds 80, pounds 90)
  else if value ≤ pounds 25 then none
  else if value ≤ pounds 500 then some (pounds 50, pounds 60)
  else if value ≤ pounds 1000 then some (pounds 70, pounds 80)
  else if value ≤ pounds 5000 then some (pounds 80, pounds 90)
  else some (pounds 100, pounds 110)

/-- r 27.14(2)(a): the fixed issue costs, adding £15 for each additional
defendant personally served by the claimant at a separate address. -/
def issueFixedCosts (value : Nat) (goodsOnlyNoValue : Bool) (svc : IssueService)
    (extraDefendants : Nat) : Nat :=
  match table2Band value goodsOnlyNoValue, svc with
  | none, _ => 0
  | some (a, _), .courtOrOther => a
  | some (_, b), .personalByClaimant => b + pounds 15 * extraDefendants

example : issueFixedCosts (pounds 3000) false .courtOrOther 0 = pounds 80 := by decide
example : issueFixedCosts (pounds 7500) false .personalByClaimant 1 = pounds 125 := by decide
example : issueFixedCosts (pounds 20) false .courtOrOther 0 = 0 := by decide

/-- Fixed issue costs never exceed £110 plus £15 per extra defendant. -/
theorem table2Band_le (v : Nat) (g : Bool) (a b : Nat) (h : table2Band v g = some (a, b)) :
    a ≤ pounds 100 ∧ b ≤ pounds 110 := by
  unfold table2Band at h
  repeat' split at h
  all_goals (cases h <;> decide)

theorem issueFixedCosts_le (v : Nat) (g : Bool) (s : IssueService) (k : Nat) :
    issueFixedCosts v g s k ≤ pounds 110 + pounds 15 * k := by
  unfold issueFixedCosts
  cases ht : table2Band v g with
  | none => cases s <;> simp
  | some p =>
    obtain ⟨a, b⟩ := p
    have := table2Band_le v g a b ht
    have e1 : pounds 100 = 10000 := rfl
    have e2 : pounds 110 = 11000 := rfl
    cases s <;> simp only [] <;> omega

/-- The limits set by Practice Direction 27A para 7.2–7.3 (pence). PD 27A is
modelled in `CPR/PD/PD27A.lean`. -/
structure PD27ALimits where
  /-- r 27.14(2)(b): legal advice and assistance on an injunction or specific
  performance claim. -/
  injunctionAdvice : Nat
  /-- r 27.14(2)(e): loss of earnings or leave, per day for each person. -/
  lossOfEarningsPerDay : Nat
  /-- r 27.14(2)(f): fees, for each expert. -/
  expertFee : Nat
  deriving DecidableEq, Repr

/-- PD 27A para 7.2–7.3: £260, £95 per day per person, £750 per expert.
`PD27A.limits` in `CPR/PD/PD27A.lean` states these sums against the
practice direction. -/
def pd27A : PD27ALimits := ⟨pounds 260, pounds 95, pounds 750⟩

/-- r 27.14(2)(h): when unpaid RTA / EL-PL Protocol Stage 1 and 2 fixed costs
are recoverable. -/
structure ProtocolCosts where
  /-- (i) the claim was within the RTA Protocol or the EL/PL Protocol. -/
  withinProtocol : Bool
  /-- (ii) the claimant reasonably believed the claim was worth more than the
  small claims limit. -/
  reasonablyValuedAbove : Bool
  /-- (iii) the defendant admitted liability under the Protocol. -/
  admittedUnderProtocol : Bool
  /-- (iv) the defendant did not pay those fixed costs. -/
  unpaid : Bool
  /-- the applicable Stage 1 and Stage 2 sums from PD 45 Tables 10–11 (pence). -/
  amount : Nat
  deriving DecidableEq, Repr

def ProtocolCosts.recoverable (p : ProtocolCosts) : Nat :=
  if p.withinProtocol && p.reasonablyValuedAbove && p.admittedUnderProtocol && p.unpaid then
    p.amount else 0

/-- r 27.14(2)(g), (3): the paying party's conduct. -/
structure Conduct where
  /-- the party rejected an offer in settlement. -/
  rejectedOffer : Bool
  /-- there is conduct other than the bare rejection on which the court relies. -/
  otherConduct : Bool
  /-- the court finds, on the conduct as a whole (which may include the
  rejection), that the party behaved unreasonably. -/
  courtFindsUnreasonable : Bool
  deriving DecidableEq, Repr

/-- r 27.14(2)(g), (3): unreasonable behaviour.

Modelling choice: "rejection of an offer in settlement will not of itself
constitute unreasonable behaviour" is read as requiring some conduct besides
the rejection; the rejection may then be weighed in the court's finding. -/
abbrev Conduct.unreasonable (c : Conduct) : Prop :=
  c.courtFindsUnreasonable = true ∧ c.otherConduct = true

/-- **r 27.14(3)**: rejecting a settlement offer is never, of itself,
unreasonable behaviour. -/
theorem rejection_alone_not_unreasonable (b : Bool) :
    ¬ (Conduct.mk true false b).unreasonable := by
  simp [Conduct.unreasonable]

/-- r 27.14(2A), inserted for pilot claims by PD 51ZE para 8: when exercising
its discretion under r 27.14(2), including whether a party behaved
unreasonably under (2)(g), the court may also take into account a party's
failure to attend mediation provided by the Mediation Service under
r 26.6.

This paragraph is not in the rule text on legislation.gov.uk, where r 27.14
has no paragraph (2A) in force. It is the PD 51ZE modification, for pilot
claims only.

Modelling choice: a failure to attend mediation counts as conduct other than
the bare rejection of an offer, so for a pilot claim it can supply the
`otherConduct` that r 27.14(3) requires. Whether the court in fact finds the
party unreasonable stays with `courtFindsUnreasonable`. Outside the pilot it
adds nothing. -/
def Conduct.withPilotMediation (c : Conduct) (pilotClaim failedToAttendMediation : Bool) :
    Conduct :=
  { c with otherConduct := c.otherConduct || (pilotClaim && failedToAttendMediation) }

/-- Outside the pilot, failure to attend mediation changes nothing. -/
theorem withPilotMediation_non_pilot (c : Conduct) (b : Bool) :
    c.withPilotMediation false b = c := by
  cases c; simp [Conduct.withPilotMediation]

/-- **r 27.14(2A)–(3) for pilot claims**: a party who rejected an offer and
also failed to attend mediation can be found to have behaved unreasonably
(r 27.14(2)(g)). On the bare rejection alone, it cannot (r 27.14(3)). -/
theorem pilot_mediation_failure_can_ground_unreasonable :
    (Conduct.withPilotMediation ⟨true, false, true⟩ true true).unreasonable ∧
      ¬ (Conduct.withPilotMediation ⟨true, false, true⟩ false true).unreasonable := by
  decide

/-- What the receiving party has incurred, and the facts r 27.14(2) turns on.
Money in pence. -/
structure CostsClaim where
  /-- The value of the claim for PD 45 Table 2. -/
  claimValue : Nat
  goodsOnlyNoValue : Bool
  service : IssueService
  extraDefendantsPersonallyServed : Nat
  /-- (b) the proceedings included a claim for an injunction or specific performance. -/
  injunctionOrSpecificPerformance : Bool
  /-- (b) legal advice and assistance incurred on that claim. -/
  injunctionAdviceIncurred : Nat
  /-- (c) court fees paid. -/
  courtFees : Nat
  /-- (d) travel and overnight expenses reasonably incurred by parties and witnesses. -/
  travelAndStaying : Nat
  /-- (e) loss of earnings or leave: one entry per person per day. -/
  lossOfEarnings : List Nat
  /-- (f) experts' fees: one entry per expert. -/
  expertFees : List Nat
  /-- (g) costs summarily assessed against a party who behaved unreasonably. -/
  unreasonableCostsAssessed : Nat
  /-- (h) unpaid Protocol fixed costs. -/
  protocol : ProtocolCosts
  /-- (i) an appeal, with the cost of an approved transcript reasonably incurred. -/
  appeal : Bool
  transcript : Nat
  /-- Lawyers' (or, r 27.14(4), lay representatives') general charges: not
  within any head of r 27.14(2). -/
  legalFees : Nat
  deriving DecidableEq, Repr

/-- The total of a list. -/
def total (xs : List Nat) : Nat := xs.foldr (· + ·) 0

/-- r 27.14(2): the most the court may order the paying party (whose conduct
is `c`) to pay towards the receiving party's costs, fees and expenses,
including those of an appeal. -/
def maxRecoverable (lim : PD27ALimits) (k : CostsClaim) (c : Conduct) : Nat :=
  issueFixedCosts k.claimValue k.goodsOnlyNoValue k.service k.extraDefendantsPersonallyServed
  + (if k.injunctionOrSpecificPerformance then min k.injunctionAdviceIncurred lim.injunctionAdvice
     else 0)
  + k.courtFees
  + k.travelAndStaying
  + total (k.lossOfEarnings.map (min · lim.lossOfEarningsPerDay))
  + total (k.expertFees.map (min · lim.expertFee))
  + (if c.courtFindsUnreasonable && c.otherConduct then k.unreasonableCostsAssessed else 0)
  + k.protocol.recoverable
  + (if k.appeal then k.transcript else 0)

/-- r 27.14(1)–(2): an order for `amount` is permitted. -/
abbrev orderPermitted (lim : PD27ALimits) (k : CostsClaim) (c : Conduct) (amount : Nat) : Prop :=
  amount ≤ maxRecoverable lim k c

theorem total_min_le (xs : List Nat) (cap : Nat) :
    total (xs.map (min · cap)) ≤ cap * xs.length := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    simp only [total, List.map_cons, List.foldr_cons, List.length_cons] at ih ⊢
    have : min x cap ≤ cap := Nat.min_le_right x cap
    rw [Nat.mul_succ]; omega

/-- **r 27.14(2)**: without unreasonable behaviour, the recoverable costs are
bounded by the listed sums: fixed issue costs, £260 (injunction advice, if
any), court fees, travel and staying expenses, £95 per person-day of lost
earnings, £750 per expert, unpaid Protocol costs and (on appeal) the
transcript. -/
theorem bounded_without_unreasonable (k : CostsClaim) (c : Conduct) (h : ¬ c.unreasonable) :
    maxRecoverable pd27A k c ≤
      pounds 110 + pounds 15 * k.extraDefendantsPersonallyServed + pounds 260 + k.courtFees +
        k.travelAndStaying + pounds 95 * k.lossOfEarnings.length +
        pounds 750 * k.expertFees.length + k.protocol.amount + k.transcript := by
  have hu : (c.courtFindsUnreasonable && c.otherConduct) = false := by
    cases h1 : c.courtFindsUnreasonable <;> cases h2 : c.otherConduct <;> simp_all
  have h1 := issueFixedCosts_le k.claimValue k.goodsOnlyNoValue k.service
    k.extraDefendantsPersonallyServed
  have h2 := total_min_le k.lossOfEarnings (pounds 95)
  have h3 := total_min_le k.expertFees (pounds 750)
  have h4 : (if k.injunctionOrSpecificPerformance then min k.injunctionAdviceIncurred (pounds 260)
      else 0) ≤ pounds 260 := by
    split
    · exact Nat.min_le_right _ _
    · exact Nat.zero_le _
  have h5 : k.protocol.recoverable ≤ k.protocol.amount := by
    unfold ProtocolCosts.recoverable; split <;> omega
  have h6 : (if k.appeal then k.transcript else 0) ≤ k.transcript := by split <;> omega
  simp only [maxRecoverable, pd27A, hu, Bool.false_eq_true, ite_false]
  omega

/-- **r 27.14(2), (4)**: the receiving party's legal fees (or a lay
representative's charges) make no difference to what can be recovered. -/
theorem legal_fees_irrelevant (lim : PD27ALimits) (k : CostsClaim) (c : Conduct) (f : Nat) :
    maxRecoverable lim { k with legalFees := f } c = maxRecoverable lim k c := rfl

/-- r 27.14(2)(g): a finding of unreasonable behaviour can only increase what
may be recovered. -/
theorem unreasonable_only_adds (lim : PD27ALimits) (k : CostsClaim) (c c' : Conduct) :
    maxRecoverable lim k { c with courtFindsUnreasonable := false } ≤ maxRecoverable lim k c' := by
  simp only [maxRecoverable, Bool.false_and, Bool.false_eq_true, ite_false]
  omega

/-- Outside the pilot, a failure to attend mediation leaves the recoverable
maximum unchanged, because PD 51ZE para 8 inserts r 27.14(2A) for pilot
claims only. -/
theorem pilot_no_new_head (lim : PD27ALimits) (k : CostsClaim) (c : Conduct) (b : Bool) :
    maxRecoverable lim k (c.withPilotMediation false b) = maxRecoverable lim k c := by
  rw [withPilotMediation_non_pilot]

/-- For a pilot claim, a failure to attend mediation can raise the maximum
only by the costs summarily assessed under r 27.14(2)(g). Paragraph (2A)
therefore adds no head of costs to those in r 27.14(2). -/
theorem pilot_adds_at_most_unreasonable_costs (lim : PD27ALimits) (k : CostsClaim)
    (c : Conduct) (b : Bool) :
    maxRecoverable lim k (c.withPilotMediation true b) ≤
      maxRecoverable lim k c + k.unreasonableCostsAssessed := by
  obtain ⟨r, o, f⟩ := c
  simp only [maxRecoverable, Conduct.withPilotMediation]
  cases f <;> cases o <;> cases b <;> simp <;> omega

/-- A worked example: a £4,000 claim served by the court; £205 court fee; one
day off work costing £120 (capped at £95); an expert's £900 fee (capped at
£750); £2,500 of solicitor's fees (irrecoverable): at most £1,130. -/
example : maxRecoverable pd27A
    { claimValue := pounds 4000, goodsOnlyNoValue := false, service := .courtOrOther,
      extraDefendantsPersonallyServed := 0, injunctionOrSpecificPerformance := false,
      injunctionAdviceIncurred := 0, courtFees := pounds 205, travelAndStaying := 0,
      lossOfEarnings := [pounds 120], expertFees := [pounds 900], unreasonableCostsAssessed := 0,
      protocol := ⟨false, false, false, false, 0⟩, appeal := false, transcript := 0,
      legalFees := pounds 2500 }
    ⟨true, false, false⟩ = pounds 1130 := by decide

/-! ## r 27.15: reallocation -/

/-- r 27.15: the track whose costs rules govern, given the track to which the
claim was first allocated and the track it ends on (`none` where r 27.15 is
silent).

* (1) from the small claims track to another: the new track's rules apply as
  if it had been allocated there from the outset;
* (2) from the multi-track to the small claims track: r 27.14 applies before
  and after reallocation, unless an order, rule or practice direction provides
  otherwise.

r 27.15 does not mention reallocation from the fast track or the intermediate
track to the small claims track. r 45.14(1) provides for the reallocation of
a claim to which Section VI, VII or VIII of Part 45 applies.

[QA r27-15-1-r45-14] r 27.15(1) ends "as if the claim been allocated to that
track at the outset": "had" is missing before "been". The sense is plain, and
the model reads the words as "as if the claim had been allocated". -/
def costsTrack (initial final : Track) (providedOtherwise : Bool) : Option Track :=
  if initial = .smallClaims ∧ final ≠ .smallClaims then some final
  else if initial = .multi ∧ final = .smallClaims ∧ providedOtherwise = false then some .smallClaims
  else none

/-- **r 27.15(1)**: a small claim reallocated to the fast track carries fast
track costs for the whole case. -/
example : costsTrack .smallClaims .fast false = some .fast := by decide

/-- **r 27.15(2)**: a multi-track claim reallocated to the small claims track
is under the small claims costs regime throughout, unless a court order, a
rule or a practice direction provides otherwise. -/
theorem multi_to_small (b : Bool) (h : b = false) : costsTrack .multi .smallClaims b = some .smallClaims := by
  subst h; decide

/-- r 27.15(1): whatever track a small claim moves to, that track's costs
regime governs. -/
theorem from_small (t : Track) (h : t ≠ .smallClaims) (b : Bool) :
    costsTrack .smallClaims t b = some t := by
  simp [costsTrack, h]

end Part27
end CPR
