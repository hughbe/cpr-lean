import CPR.Part01.Main
import CPR.Part02.Time

/-!
# CPR Part 77: Provisions in Support of Criminal Justice

Sources:
* <https://www.legislation.gov.uk/uksi/1998/3132/part/77> (up to date with
  changes in force on or before 14 December 2026). **This file models the
  legislation.gov.uk text.**
* <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part77>
  (page "Updated: Thursday, 6 April 2023", although it already prints the
  Section 3 inserted on 31 December 2025) [QA b3-part77].

The Part has three Sections:
1. serious crime prevention orders (SCPOs) under the Serious Crime Act 2007;
2. applications to quash an acquittal under s 54(3) of the Criminal
   Procedure and Investigations Act 1996 ("tainted acquittals");
3. referral of release decisions to the High Court under s 32ZAA of the Crime
   (Sentences) Act 1997 and s 256AZBA of the Criminal Justice Act 2003
   (inserted by S.I. 2025/1229, in force 31 December 2025), with its own
   non-disclosure procedure and special advocates.

Restraint orders and receivership (Proceeds of Crime Act 2002) are not in
Part 77 as it now stands, and nothing on either source page concerns them.

## Files

* `Main.lean` (this file): r 77.1 and Sections 1–2 (rr 77.1A–77.15).
* `ReleaseReferrals.lean`: Section 3 (rr 77.16–77.33). The two files share
  no definitions and each type-checks on its own.

## Differences between the sources

* [QA r77-1] r 77.1: legislation.gov.uk has "(b) in Section 2, … for an
  order quashing an acquittal; and (c) in Section 3, referrals of release
  decisions under section 32ZAA of the Crime (Sentences) Act 1997 and section
  256AZBA of the Criminal Justice Act 2003" (S.I. 2025/1229 r 3(2)).
  justice.gov.uk lacks (c), keeps "and" after (a) and ends (b) with a full
  stop, although the page prints Section 3 itself.
* [QA r77-6-3-d-ii] r 77.6(3)(d)(ii): justice.gov.uk says "a note of the
  evidence made by the justices’ clerk"; legislation.gov.uk "justices’ legal
  adviser" (S.I. 2020/100, from 6 April 2020).
* [QA r77-30-1] r 77.30(1): legislation.gov.uk prints "Where the clamant or
  special advocate fails to comply with a direction of the court", as in
  S.I. 2025/1229 as made; justice.gov.uk silently corrects it to "the
  claimant". The model reads "claimant" (see `ReleaseReferrals.lean`).
* Prospective, **not modelled**: S.I. 2026/97 r 7 (interim SCPOs: new
  r 77.1A(c) and r 77.2A, words in rr 77.1(a) and 77.3) comes into force only
  when s 56 of the Border Security, Asylum and Immigration Act 2025 is in
  force for all purposes; legislation.gov.uk shows s 56 as prospective and
  lists these changes as outstanding. S.I. 2026/817 r 26 only rewords the
  table-of-contents entry inserted by S.I. 2026/97.

## Rule table

| Rule | Subject | Status | File |
|---|---|---|---|
| r 77.1 | Scope of the Part | formalised (`Section`) | Main |
| r 77.1A | Interpretation (2007 Act, SCPO) | structural | Main |
| r 77.2 | Application for a SCPO: Part 8 as modified by PD 77 | formalised (`procedure`) | Main |
| r 77.3 | s 9 applications; variation/discharge of High Court SCPO: Part 23 | formalised (`procedure`) | Main |
| r 77.4 | Variation/discharge of Crown Court SCPO: Part 8 | formalised (`procedure`) | Main |
| r 77.5 | Administrative Court | formalised (`forum`) | Main |
| r 77.6 | Scope of Section 2; who may apply; definitions | formalised (`sectionTwoApplies`, `mayApply`); (3) structural | Main |
| r 77.7 | 28 days after the certificate | formalised (`applicationInTime`) | Main |
| r 77.8 | Divisional Court or single judge | structural (`Bench`) | Main |
| r 77.9 | Part 8 claim form and documents | formalised (`ClaimFiling`) | Main |
| r 77.10 | Service on the acquitted person within 7 days; notice | formalised (`serviceInTime`, `NoticeToDefendant`) | Main |
| r 77.11 | Response: 14 / 28 days; service within 7 days | formalised | Main |
| r 77.12 | Further evidence: 10-day window; 4-day service | formalised | Main |
| r 77.13 | Determination without a hearing; not before 10 days | formalised (`determinationPermitted`) | Main |
| r 77.14 | Application for a hearing | formalised | Main |
| r 77.15 | Hearing: witnesses, notice | structural | Main |
| r 77.16–77.33 | Section 3 | see `ReleaseReferrals.lean` | ReleaseReferrals |

Counts for this file (16 rules): formalised 13, structural 3 (rr 77.1A,
77.8, 77.15), partial 0, omitted 0.
-/

namespace CPR
namespace Part77

open Date Part02

/-! ## r 77.1: scope -/

/-- r 77.1(a)–(c): the three Sections. -/
inductive Section
  /-- SCPOs (Serious Crime Act 2007 ss 8, 9, 17, 18). -/
  | seriousCrimePreventionOrders
  /-- Quashing an acquittal (CPIA 1996 s 54(3)). -/
  | quashAcquittal
  /-- Referral of release decisions (C(S)A 1997 s 32ZAA; CJA 2003 s 256AZBA). -/
  | releaseReferrals
  deriving DecidableEq, Repr

/-- Part 77 does not modify the overriding objective. r 1.2(b) is "subject
to rules 76.2, 79.2, 80.2, 82.2 and 88.2" and names no rule of Part 77,
so its rules (the Section 3 non-disclosure procedure included) are read
under the ordinary objective. -/
theorem standard_objective :
    Part01.governingObjective (.interpretingRule 77) = .standard := by decide

/-! ## Section 1: serious crime prevention orders (rr 77.1A–77.5) -/

/-- The applications in Section 1. -/
inductive SCPOApplication
  /-- r 77.2: application under s 8 for a SCPO. -/
  | forOrder
  /-- r 77.3(a): application under s 9 (third party representations). -/
  | thirdPartyRepresentations
  /-- r 77.3(b): s 17 or 18 variation or discharge of a SCPO made by the
  High Court. -/
  | varyDischargeHighCourtOrder
  /-- r 77.4: s 17 or 18 variation or discharge of a SCPO made by the Crown
  Court. -/
  | varyDischargeCrownCourtOrder
  deriving DecidableEq, Repr

inductive Procedure
  | part8
  | part23
  deriving DecidableEq, Repr

/-- rr 77.2–77.4: the procedure for each application. -/
def procedure : SCPOApplication → Procedure
  | .forOrder => .part8
  | .thirdPartyRepresentations => .part23
  | .varyDischargeHighCourtOrder => .part23
  | .varyDischargeCrownCourtOrder => .part8

/-- rr 77.2–77.3 apply Part 8 / Part 23 "as modified by Practice Direction
77"; r 77.4 says only "in accordance with Part 8". -/
def modifiedByPD77 : SCPOApplication → Bool
  | .varyDischargeCrownCourtOrder => false
  | _ => true

/-- The route for varying or discharging a SCPO depends on which court made
it: Part 23 (an application in existing High Court proceedings) for a High
Court order, a fresh Part 8 claim for a Crown Court order. -/
theorem variation_route_depends_on_court :
    procedure .varyDischargeHighCourtOrder = .part23 ∧
      procedure .varyDischargeCrownCourtOrder = .part8 := ⟨rfl, rfl⟩

inductive Court
  | administrativeCourt
  deriving DecidableEq, Repr

/-- r 77.5: applications under this Part are made to the Administrative
Court (in accordance with PD 77); r 77.8(2) says the same for Section 2.

Modelling choice: r 77.5 sits in Section 1 but says "Applications under
this Part"; it is applied here to every Section. Section 3 contains no
separate forum rule. -/
def forum (_ : Section) : Court := .administrativeCourt

/-! ## Section 2: application to quash an acquittal (rr 77.6–77.15) -/

/-- r 77.6(1): Section 2 applies to acquittals of offences alleged to have
been committed on or after 15 April 1997. -/
abbrev sectionTwoApplies (offenceDate : Date) : Prop :=
  Date.ofYMD 1997 4 15 ≤ offenceDate

example : sectionTwoApplies (Date.ofYMD 1997 4 15) := by decide
example : ¬ sectionTwoApplies (Date.ofYMD 1997 4 14) := by decide

/-- Who might seek to apply. -/
inductive Applicant
  /-- The individual or body which acted as prosecutor in the proceedings
  that led to the acquittal. -/
  | originalProsecutor
  /-- Anyone else (another prosecuting authority, a victim, the court). -/
  | other
  deriving DecidableEq, Repr

/-- r 77.6(2): only the original prosecutor may apply. -/
def mayApply : Applicant → Bool
  | .originalProsecutor => true
  | .other => false

/-- r 77.7: the application must be made "no later than 28 days after the
issue of the certificate" under s 54(2) of the 1996 Act. -/
abbrev applicationInTime (cal : Calendar) (certificateIssued d : Date) : Prop :=
  withinDaysAfter cal 28 certificateIssued d

theorem applicationInTime_iff (cal : Calendar) (c d : Date) :
    applicationInTime cal c d ↔ c.num ≤ d.num ∧ d.num ≤ c.num + 28 :=
  withinDaysAfter_long cal (by decide) c d

/-- r 77.8: the bench. The Administrative Court directs which (r 77.8(2)). -/
inductive Bench
  | divisionalCourt
  | singleJudge
  deriving DecidableEq, Repr

/-- r 77.9: the claim form (Part 8) and what is filed with it. -/
structure ClaimFiling where
  /-- (1) a Part 8 claim form. -/
  part8ClaimForm : Bool
  /-- (2)(a) a witness statement dealing with the conditions in s 55(1),
  (2) and (4) and exhibiting relevant documents. -/
  witnessStatementOnConditions : Bool
  /-- (2)(b) a copy of the s 54(2) certification. -/
  copyOfCertification : Bool
  deriving DecidableEq, Repr

abbrev ClaimFiling.complete (c : ClaimFiling) : Prop :=
  c.part8ClaimForm = true ∧ c.witnessStatementOnConditions = true ∧
    c.copyOfCertification = true

/-- r 77.10(1): the claimant must serve the claim form and accompanying
documents on the acquitted person within 7 days of issue. -/
abbrev serviceInTime (cal : Calendar) (issued d : Date) : Prop :=
  withinDaysAfter cal 7 issued d

/-- r 77.10(2): the notice that must accompany the documents. -/
structure NoticeToDefendant where
  /-- (a) the result may be an order quashing the acquittal. -/
  warnsOfQuashing : Bool
  /-- (b)(i) an acknowledgment of service within 14 days of service. -/
  statesAoSPeriod : Bool
  /-- (b)(ii) any witness statement within 28 days of service. -/
  statesEvidencePeriod : Bool
  deriving DecidableEq, Repr

abbrev NoticeToDefendant.complete (n : NoticeToDefendant) : Prop :=
  n.warnsOfQuashing = true ∧ n.statesAoSPeriod = true ∧ n.statesEvidencePeriod = true

/-- r 77.11(1)(a): acknowledgment of service within 14 days of service of the
claim form. -/
abbrev aosInTime (cal : Calendar) (served d : Date) : Prop := withinDaysAfter cal 14 served d

/-- r 77.11(1)(b): the defendant's witness statement within 28 days of
service of the claim form. -/
abbrev defendantEvidenceInTime (cal : Calendar) (served d : Date) : Prop :=
  withinDaysAfter cal 28 served d

/-- r 77.11(2): the defendant serves the documents within 7 days of filing. -/
abbrev defendantServiceInTime (cal : Calendar) (filed d : Date) : Prop :=
  withinDaysAfter cal 7 filed d

/-- The day on which "the period allowed in rule 77.11(1)" expires.

Modelling choice: r 77.11(1) sets two periods (14 days for the
acknowledgment, 28 days for the witness statement). rr 77.12(1), 77.13(2)(a)
and 77.14(1)(a)(i) refer to "the period allowed" in the singular
[QA r77-11-1-period]. The model takes the 28-day period, at the end of which
the defendant's response is complete; on the 14-day reading the r 77.12
further-evidence window would close before the defendant's evidence is
due. -/
def responseExpiry (served : Date) : Date := served + 28

/-- r 77.12(1): the claimant may apply, without notice, for permission to
file further evidence "not later than 10 days after the expiry" of the
response period. -/
abbrev furtherEvidenceApplicationInTime (cal : Calendar) (expiry d : Date) : Prop :=
  withinDaysAfter cal 10 expiry d

/-- r 77.12(3): further evidence is served on the defendant within 4 days of
filing it. The period is 4 days, so r 2.8(4) excludes weekends and bank
holidays. -/
abbrev furtherEvidenceServiceInTime (cal : Calendar) (filed d : Date) : Prop :=
  withinDaysAfter cal 4 filed d

/-- r 77.13(2): the application is not determined, and no hearing takes
place, "before the expiry of" 10 days after the expiry of the r 77.11(1)
period or of a period fixed by an order under r 77.12(2). `expiry` is the
relevant expiry date; `d` the date of determination. -/
abbrev determinationPermitted (cal : Calendar) (expiry d : Date) : Prop :=
  expiry.num ≤ d.num ∧ ¬ withinDaysAfter cal 10 expiry d

theorem determinationPermitted_iff (cal : Calendar) (expiry d : Date) :
    determinationPermitted cal expiry d ↔ expiry.num + 10 < d.num := by
  simp only [determinationPermitted, withinDaysAfter_long cal (by decide : 5 < 10)]
  omega

/-- On any day on which the claimant may still apply to file further evidence
under r 77.12(1), the application to quash cannot be determined
(r 77.13(2)). -/
theorem no_determination_while_further_evidence_possible (cal : Calendar) (expiry d : Date)
    (h : furtherEvidenceApplicationInTime cal expiry d) : ¬ determinationPermitted cal expiry d :=
  fun ⟨_, h'⟩ => h' h

/-- r 77.14(1)(a): an application for a hearing must be made no later than
7 days after the expiry of the r 77.11(1) or r 77.12(2) period. -/
abbrev hearingApplicationInTime (cal : Calendar) (expiry d : Date) : Prop :=
  withinDaysAfter cal 7 expiry d

/-- An in-time application for a hearing is always made at least 4 days
before the earliest possible determination (r 77.14(1)(a) against
r 77.13(2)). -/
theorem hearing_application_precedes_determination (cal : Calendar) (expiry a d : Date)
    (ha : hearingApplicationInTime cal expiry a) (hd : determinationPermitted cal expiry d) :
    a.num + 4 ≤ d.num := by
  rw [determinationPermitted_iff] at hd
  have := (withinDaysAfter_long cal (by decide : 5 < 7) expiry a).mp ha
  omega

/-- r 77.14(1)(b): contents of the application for a hearing. -/
structure HearingApplication where
  /-- Whether a hearing is requested so that a witness for the other party
  attends for cross-examination. -/
  forCrossExamination : Bool
  /-- The reasons for wishing the witness to attend. -/
  reasonsGiven : Bool
  /-- (2)(b): certificate of service filed. -/
  certificateOfServiceFiled : Bool
  /-- (3): representations filed by the other party. -/
  representationsFiled : Bool
  /-- (3): whether the 5-day period for representations has expired. -/
  representationPeriodExpired : Bool
  deriving DecidableEq, Repr

abbrev HearingApplication.contentsOk (h : HearingApplication) : Prop :=
  h.forCrossExamination = true → h.reasonsGiven = true

/-- r 77.14(2)(a): service of the application notice within 4 days of
filing it. -/
abbrev hearingApplicationServiceInTime (cal : Calendar) (filed d : Date) : Prop :=
  withinDaysAfter cal 4 filed d

/-- r 77.14(3): representations within 5 days of service of the
application notice. -/
abbrev representationsInTime (cal : Calendar) (served d : Date) : Prop :=
  withinDaysAfter cal 5 served d

/-- r 77.14(4): subject to (5), the court will not determine the application
for a hearing unless a certificate of service has been filed and either
representations have been filed or the time for them has expired. -/
abbrev HearingApplication.mayDetermine (h : HearingApplication) : Prop :=
  h.certificateOfServiceFiled = true ∧
    (h.representationsFiled = true ∨ h.representationPeriodExpired = true)

/-- r 77.14(5): where no certificate of service has been filed and no
representations have been received more than 7 days after filing, the court
may dismiss the application for a hearing. -/
abbrev mayDismissHearingApplication (cal : Calendar) (h : HearingApplication)
    (filed today : Date) : Prop :=
  h.certificateOfServiceFiled = false ∧ h.representationsFiled = false ∧
    ¬ withinDaysAfter cal 7 filed today ∧ filed.num ≤ today.num

/-- An applicant who never files a certificate of service cannot get the
application for a hearing determined under r 77.14(4). The only provision
that then applies is r 77.14(5), under which the court may dismiss the
application. -/
theorem no_certificate_no_determination (h : HearingApplication)
    (hc : h.certificateOfServiceFiled = false) : ¬ h.mayDetermine := by
  rintro ⟨h', -⟩
  rw [hc] at h'
  cases h'

/-- r 77.15: at a hearing the court may order a witness to attend for
cross-examination, of its own initiative or on a without notice application,
and will serve notice of the date, time, place and witnesses. -/
structure HearingNotice where
  dateTimePlace : Bool
  witnessDetails : Bool
  deriving DecidableEq, Repr

/-! ## A Section 2 timeline -/

section Examples

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- A certificate under s 54(2) is issued on 1 June 2026, so the application
must be made by 29 June 2026. -/
example : applicationInTime ew (ymd 2026 6 1) (ymd 2026 6 29) := by decide
example : ¬ applicationInTime ew (ymd 2026 6 1) (ymd 2026 6 30) := by decide

/-- The claim form is served on the acquitted person on Monday 6 July 2026. The
response period expires on 3 August; further evidence may be sought until
13 August; a hearing may be sought until 10 August; the earliest
determination is 14 August. -/
example : responseExpiry (ymd 2026 7 6) = ymd 2026 8 3 := by decide
example : furtherEvidenceApplicationInTime ew (ymd 2026 8 3) (ymd 2026 8 13) := by decide
example : ¬ furtherEvidenceApplicationInTime ew (ymd 2026 8 3) (ymd 2026 8 14) := by decide
example : hearingApplicationInTime ew (ymd 2026 8 3) (ymd 2026 8 10) := by decide
example : ¬ determinationPermitted ew (ymd 2026 8 3) (ymd 2026 8 13) := by decide
example : determinationPermitted ew (ymd 2026 8 3) (ymd 2026 8 14) := by decide

/-- r 77.12(3): further evidence filed on Thursday 20 August 2026 must be
served within 4 days; the weekend does not count, so Wednesday 26 August is
the last day. -/
example : furtherEvidenceServiceInTime ew (ymd 2026 8 20) (ymd 2026 8 26) := by decide
example : ¬ furtherEvidenceServiceInTime ew (ymd 2026 8 20) (ymd 2026 8 27) := by decide

end Examples

end Part77
end CPR
