import CPR.Basic.Date

/-!
# CPR Part 51: Transitional Arrangements and Pilot Schemes

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/51>
(the definitive text, up to date to 12 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part51>
(page "Updated: Tuesday, 6 April 2021"). The Part 51 practice directions are
those listed under Part 51 on the rules index
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules> (as it stood
on 14 December 2026), plus PD 51I, which the Part 51 page links but the index
does not list.

| Rule | Subject | Status |
|---|---|---|
| r 51.1 | Transitional provisions for proceedings issued before 26 April 1999 | omitted (the rule was omitted with effect from 6 April 2021 by S.I. 2021/117, rr 1(1), 12(1); the page reads "Omitted". Only the commencement date and the omission date are recorded) |
| r 51.2 | Pilot schemes: practice directions may modify or disapply any provision of the Rules for specified periods and in specified courts | formalised |
| r 51.3 | Temporary modifications for coronavirus or other public emergency: the same power, to address issues for the work of the courts | formalised |

Counts: 2 formalised, 0 partial, 0 structural, 1 omitted.

History (legislation.gov.uk annotations): r 51.2 was inserted with effect
from 15 October 2001 (S.I. 2001/2792, rr 1(a), 5(c)); r 51.3 was inserted
with effect from 6 April 2021 (S.I. 2021/117, rr 1(1), 12(2)).

## Source check

As at 14 December 2026,
<https://www.legislation.gov.uk/uksi/1998/3132/part/51> states that it is
"up to date with all changes known to be in force on or before 12 December
2026"; its "outstanding changes" box lists only rr 77.1A(c) and 77.2A,
S.I. 2026/97, which are not in Part 51. There are **no differences of
substance**. r 51.1 is omitted (S.I. 2021/117) and rr 51.2–51.3 are worded
as on the justice.gov.uk page, except that r 51.2 there reads "any provision
of these rules" where legislation.gov.uk reads "these Rules". Part 51 has not
been amended since 6 April 2021. The Part 51 practice
direction list (`Part51PD`) matches the rules index as at
14 December 2026: 12 listed as live (51R, 51Y, 51ZA–51ZH,
with 51ZG1–51ZG3), 51ZF "for use on extension to England and Wales from
25 November 2026", 51ZH in force 1 January 2026.

## Points in the official text

* Part heading [QA part51-heading]: the Part is headed "Transitional
  Arrangements and Pilot Schemes" (substituted by S.I. 2001/2792, r 5(a),
  15 October 2001), but r 51.1, the only transitional provision, was
  omitted on 6 April 2021 (S.I. 2021/117, r 12(1)). What remains is r 51.2
  (pilot schemes) and r 51.3 (coronavirus or other emergency), which the
  heading does not mention.
* Rule 51 / r 51.1 [QA part51-r51]: legislation.gov.uk prints two omitted
  entries, "51. . . ." (annotation F2, "Rule 51 renumbered as rule 51.1
  (15.10.2001)") and "51.1. . . ." (annotation F3, "Rule 51.1 omitted
  (6.4.2021)"). Both describe one provision, renumbered and later omitted;
  see `rule51_1Omitted`.
* r 51.3 [QA r51-3]: r 51.2 reads "Practice directions may modify or
  disapply any provision of these Rules—" and r 51.3 reads "Practice
  directions may modify or disapply any provision of these rules—". The lower
  case "rules" is in S.I. 2021/117, r 12(2), as made. The Rules refer to
  themselves as "these Rules", for example in r 50(1); both rules give the
  power over every provision of the CPR (`TemporaryPD`).
* PD 51ZE (made under r 51.2; see `PD51ZE`), justice.gov.uk PD 51ZE page
  footed "Updated: Thursday, 1 October 2026" (PD 51ZE is not on
  legislation.gov.uk). Paragraph 4 says the modified rules "as so modified
  are set out in the annex to this practice direction". Two places where the
  annex and the operative paragraphs differ:
  - [QA pd51ze-para6a-annex-r26-6-2] Paragraph 6(a) substitutes r 26.6(2) as
    "(2) This rule— (a) applies where the only remedy claimed is, or purports
    to be, a judgment for a specified sum of money; and (c) does not in any
    event apply to road traffic accident or personal injury claims.”"; the
    annex prints "(a) applies where the only remedy claimed is, or purports
    to be, a specified sum of money; (b) does not apply to a claim which is
    started using Online Civil Money Claims; and (c) …". For a specified-sum
    claim started on Online Civil Money Claims after 5 November 2024 the
    paragraph says modified r 26.6 applies and the annex says it does not
    (`PD51ZE.para6a_annex_differ`). r 26.6 as modified is modelled in
    Part 26, which follows the annex.
  - [QA pd51ze-annex-r27-14] Paragraph 8 modifies r 27.14 only by inserting
    paragraph (2A), but the annex prints r 27.14 as it stood before
    1 October 2023: the note "(Rules 46.11 and 46.13 make provision …)",
    (2)(a) "the fixed costs attributable to issuing the claim which– (i) are
    payable under Part 45; or …" and (h) "the Stage 1 and, where relevant,
    the Stage 2 fixed costs in rule 45.18 where–". S.I. 2023/572, r 9(3)
    replaced those words (r 46.11 was omitted on the same date). The current
    text of r 27.14, with paragraph (2A), governs pilot claims; it is
    modelled in Part 27.

The model is abstract over the type `C` of courts (a pilot may be confined
to named hearing centres, so `Part02.Court` is too coarse) and the type `R`
of provisions of the Rules. The contents of the individual practice
directions are not modelled in this file. PD 51R is modelled in
`CPR/PD/PD51R/`, and PDs 51ZB, 51ZC, 51ZD, 51ZE, 51ZF, 51ZG1, 51ZG2, 51ZG3
and 51ZH in `CPR/PD/PD51ZB.lean` to `CPR/PD/PD51ZH.lean`.
-/

namespace CPR
namespace Part51

open Date

/-! ## r 51.1 (omitted) -/

/-- The day the CPR came into force; r 51.1 (now omitted) dealt with
proceedings issued before this date. -/
def cprCommencement : Date := ofYMD 1999 4 26

/-- r 51.1 was omitted with effect from this date (S.I. 2021/117).

[QA part51-r51] legislation.gov.uk shows the provision twice, as an omitted
"51." (annotation F2: "Rule 51 renumbered as rule 51.1 (15.10.2001)") and an
omitted "51.1." (annotation F3: "Rule 51.1 omitted (6.4.2021)"). It is one
provision: rule 51 until 15 October 2001, then r 51.1 until its omission.
[QA part51-heading] With its omission the Part heading's "Transitional
Arrangements" describes nothing that remains. -/
def rule51_1Omitted : Date := ofYMD 2021 4 6

/-! ## rr 51.2 and 51.3: the power to modify or disapply the Rules -/

/-- Date from which r 51.2 has been in the Rules. -/
def rule51_2From : Date := ofYMD 2001 10 15

/-- Date from which r 51.3 has been in the Rules. -/
def rule51_3From : Date := ofYMD 2021 4 6

/-- Which rule a temporary practice direction is made under. -/
inductive Ground
  /-- r 51.2: a pilot scheme. -/
  | pilot
  /-- r 51.3: coronavirus or other public emergency. -/
  | emergency
  deriving DecidableEq, Repr

/-- The day from which each power has existed. -/
def Ground.from : Ground → Date
  | .pilot => rule51_2From
  | .emergency => rule51_3From

/-- The purpose for which a practice direction under r 51.2 or r 51.3 is
made. -/
structure Purpose where
  /-- r 51.2: it operates "during the operation of pilot schemes for
  assessing the use of new practices and procedures in connection with
  proceedings". -/
  pilotSchemeAssessingNewPractice : Bool
  /-- r 51.3: it addresses "issues for the work of the courts arising from
  the coronavirus (SARS-CoV-2) outbreak or any other public emergency". -/
  emergencyIssuesForCourts : Bool
  deriving DecidableEq, Repr

/-- Whether the purpose is the one the rule relied on requires. -/
def Ground.purposeOk : Ground → Purpose → Bool
  | .pilot, p => p.pilotSchemeAssessingNewPractice
  | .emergency, p => p.emergencyIssuesForCourts

/-- r 51.2(a), r 51.3(a): a specified period, first and last day inclusive.

Modelling choice: the rules say only "specified periods"; a period is taken
to include both its first and its last day, as pilot practice directions
usually state that they operate "from" one date "until" another. -/
structure Period where
  start : Date
  finish : Date
  deriving DecidableEq, Repr

abbrev Period.contains (p : Period) (d : Date) : Prop := p.start ≤ d ∧ d ≤ p.finish

/-- What a practice direction does to one provision of the Rules. -/
inductive Effect
  | unchanged
  | modified
  | disapplied
  deriving DecidableEq, Repr

/-- A practice direction made under r 51.2 or r 51.3. -/
structure TemporaryPD (C R : Type) where
  ground : Ground
  purpose : Purpose
  /-- The date the practice direction was made. -/
  made : Date
  /-- r 51.2(a), r 51.3(a): the specified periods. A period has a last day
  by construction, so the power is time-limited. -/
  periods : List Period
  /-- r 51.2(b), r 51.3(b): the specified courts. -/
  courts : C → Bool
  /-- What the practice direction provides for each provision of the
  Rules. -/
  provides : R → Effect

namespace TemporaryPD

variable {C R : Type}

/-- Whether the rule relied on authorises the practice direction: the rule
was in force when it was made, and the practice direction has the purpose
the rule requires. -/
abbrev authorised (pd : TemporaryPD C R) : Prop :=
  pd.ground.from ≤ pd.made ∧ pd.ground.purposeOk pd.purpose = true

/-- Whether date `d` falls within one of the specified periods. -/
abbrev inPeriod (pd : TemporaryPD C R) (d : Date) : Prop :=
  ∃ p ∈ pd.periods, p.contains d

/-- rr 51.2, 51.3: the effect of the practice direction on provision `r`
in proceedings in court `c` on date `d`. It has effect only if authorised,
only during a specified period and only in a specified court. -/
def effectOn (pd : TemporaryPD C R) (d : Date) (c : C) (r : R) : Effect :=
  if pd.authorised ∧ pd.inPeriod d ∧ pd.courts c = true then pd.provides r else .unchanged

/-- **Time limit.** Once every specified period has ended, the practice
direction's modifications and disapplications cease to apply. -/
theorem effectOn_after_periods (pd : TemporaryPD C R) (d : Date) (c : C) (r : R)
    (h : ∀ p ∈ pd.periods, p.finish < d) : pd.effectOn d c r = .unchanged := by
  have : ¬ pd.inPeriod d := by
    rintro ⟨p, hp, _, h2⟩
    have := h p hp
    rw [Date.lt_iff] at this; rw [Date.le_iff] at h2; omega
  simp [effectOn, this]

/-- Before any specified period begins, the practice direction has no
effect. -/
theorem effectOn_before_periods (pd : TemporaryPD C R) (d : Date) (c : C) (r : R)
    (h : ∀ p ∈ pd.periods, d < p.start) : pd.effectOn d c r = .unchanged := by
  have : ¬ pd.inPeriod d := by
    rintro ⟨p, hp, h1, _⟩
    have := h p hp
    rw [Date.lt_iff] at this; rw [Date.le_iff] at h1; omega
  simp [effectOn, this]

/-- Outside the specified courts the Rules apply unmodified. -/
theorem effectOn_other_court (pd : TemporaryPD C R) (d : Date) (c : C) (r : R)
    (h : pd.courts c = false) : pd.effectOn d c r = .unchanged := by
  simp [effectOn, h]

/-- An emergency practice direction made before 6 April 2021 is not
authorised by r 51.3, and so has no effect under it. -/
theorem emergency_before_r51_3 (pd : TemporaryPD C R) (hg : pd.ground = .emergency)
    (hm : pd.made < rule51_3From) (d : Date) (c : C) (r : R) :
    pd.effectOn d c r = .unchanged := by
  have : ¬ pd.authorised := by
    rintro ⟨h1, _⟩
    rw [hg] at h1
    simp only [Ground.from] at h1
    rw [Date.lt_iff] at hm; rw [Date.le_iff] at h1; omega
  simp [effectOn, this]

/-- A practice direction under r 51.2 that is not made for a pilot scheme
assessing new practices and procedures has no effect under r 51.2. -/
theorem pilot_requires_purpose (pd : TemporaryPD C R) (hg : pd.ground = .pilot)
    (hp : pd.purpose.pilotSchemeAssessingNewPractice = false) (d : Date) (c : C) (r : R) :
    pd.effectOn d c r = .unchanged := by
  have : ¬ pd.authorised := by
    rintro ⟨_, h2⟩
    rw [hg] at h2
    simp [Ground.purposeOk, hp] at h2
  simp [effectOn, this]

/-- The last day of the last specified period (the epoch if none). -/
def lastDay (pd : TemporaryPD C R) : Date :=
  ⟨(pd.periods.map (fun p => p.finish.num)).foldr max 0⟩

theorem le_foldr_max (l : List Nat) (x : Nat) (h : x ∈ l) : x ≤ l.foldr max 0 := by
  induction l with
  | nil => cases h
  | cons y ys ih =>
    simp only [List.foldr_cons]
    rcases List.mem_cons.mp h with hx | hx
    · subst hx; exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih hx) (Nat.le_max_right _ _)

theorem finish_le_lastDay (pd : TemporaryPD C R) (p : Period) (hp : p ∈ pd.periods) :
    p.finish ≤ pd.lastDay := by
  rw [Date.le_iff]
  exact le_foldr_max _ _ (List.mem_map.mpr ⟨p, hp, rfl⟩)

/-- **Every r 51.2 / r 51.3 practice direction is time-limited**: after its
last day it never again affects any provision of the Rules in any court. -/
theorem eventually_unchanged (pd : TemporaryPD C R) :
    ∀ d, pd.lastDay < d → ∀ (c : C) (r : R), pd.effectOn d c r = .unchanged := by
  intro d hd c r
  apply effectOn_after_periods
  intro p hp
  have := finish_le_lastDay pd p hp
  rw [Date.le_iff] at this; rw [Date.lt_iff] at hd ⊢; omega

end TemporaryPD

/-- A provision of the Rules applies (possibly as modified) on `d` in court
`c` unless some practice direction under r 51.2 or r 51.3 disapplies it. -/
abbrev ruleApplies {C R : Type} (pds : List (TemporaryPD C R)) (d : Date) (c : C) (r : R) :
    Prop :=
  ∀ pd ∈ pds, pd.effectOn d c r ≠ .disapplied

/-- Once the specified periods of every pilot and emergency practice
direction have ended, every provision of the Rules applies again in every
court. -/
theorem ruleApplies_after_all {C R : Type} (pds : List (TemporaryPD C R)) (d : Date)
    (h : ∀ pd ∈ pds, pd.lastDay < d) (c : C) (r : R) : ruleApplies pds d c r := by
  intro pd hpd
  rw [pd.eventually_unchanged d (h pd hpd) c r]
  decide

/-! ## The Part 51 practice directions -/

/-- The Part 51 practice directions listed on the rules index, plus PD 51I
(linked from the Part 51 page). -/
inductive Part51PD
  | pd51A | pd51I | pd51M | pd51O | pd51P | pd51R | pd51S | pd51U | pd51V | pd51W | pd51X
  | pd51Y | pd51Z | pd51ZA | pd51ZB | pd51ZC | pd51ZD | pd51ZE | pd51ZF
  | pd51ZG1 | pd51ZG2 | pd51ZG3 | pd51ZH
  deriving DecidableEq, Repr

/-- How the rules index describes the practice direction. -/
inductive IndexStatus
  /-- Listed with a title (not marked omitted, revoked or expired). -/
  | listed
  | omitted
  | revoked
  | expired
  /-- Not on the index; linked only from the Part 51 page. -/
  | notOnIndex
  deriving DecidableEq, Repr

namespace Part51PD

def all : List Part51PD :=
  [pd51A, pd51I, pd51M, pd51O, pd51P, pd51R, pd51S, pd51U, pd51V, pd51W, pd51X, pd51Y, pd51Z,
    pd51ZA, pd51ZB, pd51ZC, pd51ZD, pd51ZE, pd51ZF, pd51ZG1, pd51ZG2, pd51ZG3, pd51ZH]

theorem mem_all (p : Part51PD) : p ∈ all := by cases p <;> decide

/-- The status the rules index gives each practice direction.

The rules index lists PD 51ZC as live, but PD 51ZC para 1.2 ends the Pilot
Period on 31 October 2025 and the page records no extension
[QA pd51zc-para1-2]. `status` follows the index. PD 51ZC is modelled in
`CPR/PD/PD51ZC.lean`. -/
def status : Part51PD → IndexStatus
  | pd51A | pd51O | pd51P | pd51S | pd51U | pd51V | pd51W | pd51X => .omitted
  | pd51M => .revoked
  | pd51Z => .expired
  | pd51I => .notOnIndex
  | _ => .listed

/-- Titles of the listed practice directions, as on the index (or the
Part 51 page for PD 51I); empty where the index gives none. -/
def title : Part51PD → String
  | pd51I => "The second mediation service pilot scheme"
  | pd51R => "Online Civil Money Claims Pilot"
  | pd51Y => "Video or audio hearings during Coronavirus pandemic"
  | pd51ZA => "Extension of time limits and clarification of practice direction 51Y – Coronavirus"
  | pd51ZB => "The Damages Claims Pilot"
  | pd51ZC => "The small claims paper determination pilot"
  | pd51ZD => "Pilot scheme for capping costs in patent cases in the shorter trial scheme"
  | pd51ZE => "Small claims track automatic referral to mediation pilot scheme"
  | pd51ZF => "Part 3 of the Domestic Abuse Act 2021: provision during piloted commencement"
  | pd51ZG1 => "Pilot scheme for cost budgeting in business and property claims"
  | pd51ZG2 => "Pilot scheme for costs budgeting in certain claims with a value of less than £1 million"
  | pd51ZG3 => "Pilot scheme for certain High Court qualified one-way costs shifting (QOCS) cases"
  | pd51ZH => "Access to public domain documents"
  | _ => ""

/-- Whether the title describes a pilot (including PD 51ZF's "piloted
commencement").

Modelling choice: the rules index does not say which rule each practice
direction is made under; this flag records only what the title says. -/
def titleNamesPilot : Part51PD → Bool
  | pd51I | pd51R | pd51ZB | pd51ZC | pd51ZD | pd51ZE | pd51ZF | pd51ZG1 | pd51ZG2 | pd51ZG3 =>
    true
  | _ => false

/-- Whether the title refers to the coronavirus pandemic (the subject
matter of r 51.3). -/
def titleNamesCoronavirus : Part51PD → Bool
  | pd51Y | pd51ZA => true
  | _ => false

/-- Commencement information the index gives, as (year, month, day). -/
def indexCommencement : Part51PD → Option (Nat × Nat × Nat)
  -- "for use on extension to England and Wales from 25 November 2026"
  | pd51ZF => some (2026, 11, 25)
  -- "comes into force on 1 January 2026"
  | pd51ZH => some (2026, 1, 1)
  | _ => none

/-- The practice directions the index lists as live. -/
def current : List Part51PD := all.filter (fun p => p.status == .listed)

end Part51PD

/-- Twelve Part 51 practice directions are listed on the index as live:
51R, 51Y, 51ZA, 51ZB, 51ZC, 51ZD, 51ZE, 51ZF, 51ZG1, 51ZG2, 51ZG3 and
51ZH. -/
theorem current_eq : Part51PD.current =
    [.pd51R, .pd51Y, .pd51ZA, .pd51ZB, .pd51ZC, .pd51ZD, .pd51ZE, .pd51ZF, .pd51ZG1, .pd51ZG2,
      .pd51ZG3, .pd51ZH] := by decide

/-- Nine of the live practice directions are titled as pilots. -/
theorem current_pilots :
    (Part51PD.current.filter Part51PD.titleNamesPilot).length = 9 := by decide

/-! ## PD 51ZE: the modified r 26.6(2) in paragraph 6(a) and in the annex -/

namespace PD51ZE

/-- The facts of a small claim that decide whether r 26.6, as modified by
PD 51ZE, applies. -/
structure ClaimFacts where
  /-- The only remedy claimed is, or purports to be, a (judgment for a)
  specified sum of money. -/
  specifiedSumOnly : Bool
  /-- The claim was started using Online Civil Money Claims. -/
  startedOnOCMC : Bool
  /-- A road traffic accident or personal injury claim. -/
  rtaOrPersonalInjury : Bool
  deriving DecidableEq, Repr

/-- Modified r 26.6(2) as substituted by PD 51ZE paragraph 6(a): sub-paragraphs
(a) and (c) only [QA pd51ze-para6a-annex-r26-6-2]. -/
def appliesPara6a (c : ClaimFacts) : Bool :=
  c.specifiedSumOnly && !c.rtaOrPersonalInjury

/-- Modified r 26.6(2) as printed in the PD 51ZE annex, with (b) excluding
claims started using Online Civil Money Claims
[QA pd51ze-para6a-annex-r26-6-2]. -/
def appliesAnnex (c : ClaimFacts) : Bool :=
  c.specifiedSumOnly && !c.startedOnOCMC && !c.rtaOrPersonalInjury

/-- **PD 51ZE** [QA pd51ze-para6a-annex-r26-6-2]: for a specified-sum claim
started on Online Civil Money Claims, paragraph 6(a) applies modified r 26.6
and the annex does not. -/
theorem para6a_annex_differ :
    appliesPara6a ⟨true, true, false⟩ = true ∧ appliesAnnex ⟨true, true, false⟩ = false := by
  decide

/-- Outside Online Civil Money Claims the two versions agree. -/
theorem para6a_annex_agree_off_OCMC (c : ClaimFacts) (h : c.startedOnOCMC = false) :
    appliesPara6a c = appliesAnnex c := by
  simp [appliesPara6a, appliesAnnex, h]

end PD51ZE

/-! ## Examples -/

/-- An illustrative pilot under r 51.2, made on 1 December 2025, running in
calendar year 2026 at one hearing centre and disapplying "r 26.6". -/
def examplePilot : TemporaryPD String String where
  ground := .pilot
  purpose := ⟨true, false⟩
  made := ofYMD 2025 12 1
  periods := [⟨ofYMD 2026 1 1, ofYMD 2026 12 31⟩]
  courts := fun c => c == "County Court at Central London"
  provides := fun r => if r == "r 26.6" then .disapplied else .unchanged

example : examplePilot.effectOn (ofYMD 2026 12 14) "County Court at Central London" "r 26.6"
    = .disapplied := by decide
/-- The pilot has no effect at another hearing centre. -/
example : examplePilot.effectOn (ofYMD 2026 12 14) "County Court at Bristol" "r 26.6"
    = .unchanged := by decide
/-- The pilot ceases to apply after 31 December 2026. -/
example : examplePilot.effectOn (ofYMD 2027 1 1) "County Court at Central London" "r 26.6"
    = .unchanged := by decide
example : examplePilot.lastDay = ofYMD 2026 12 31 := by decide

/-- An emergency practice direction made in 2020 could not rest on r 51.3,
which did not exist until 6 April 2021. -/
def exampleEmergency2020 : TemporaryPD String String :=
  { examplePilot with ground := .emergency, purpose := ⟨false, true⟩, made := ofYMD 2020 3 25 }

example : ¬ exampleEmergency2020.authorised := by decide

example : cprCommencement < rule51_1Omitted := by decide

end Part51
end CPR
