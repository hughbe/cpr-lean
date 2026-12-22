import CPR.Part51.Main
import CPR.Part26.Procedure
import CPR.Part27.Main
import CPR.Part45.Main
import CPR.Part06.Service

/-!
# Practice Direction 51ZE: Small Claims Track Automatic Referral to Mediation Pilot Scheme

Supplements CPR Part 51 (a pilot scheme under r 51.2), with rr 26.6, 27.8,
27.14 and 45.13 and Practice Direction 27A.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part51/practice-direction-51ze-small-claims-track-automatic-referral-to-mediation-pilot-scheme>,
page "Updated: Thursday, 1 October 2026", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it modifies
(rr 26.6, 27.8, 27.14, 45.13) are read from legislation.gov.uk (SI
1998/3132, up to date to 14 Dec 2026) through the Part 26, 27 and 45 files.

Parts of this practice direction are already modelled elsewhere, and are
reused here:

* `Part51.PD51ZE` (in `CPR/Part51/Main.lean`): the two versions of modified
  r 26.6(2), in para 6(a) and in the annex.
* `Part26.PilotMediationFacts` (in `CPR/Part26/Procedure.lean`): r 26.6 as
  modified by paras 2, 3(a) and 6, and `Part26.pilotFinalHearingComplies`
  for the new r 26.6(6).
* `Part27.HearingConduct.compliesUnderPilot` and
  `Part27.Conduct.withPilotMediation` (in `CPR/Part27/Main.lean`): the new
  r 27.8(7) (para 7) and r 27.14(2A) (para 8).

| Para | Subject                                                        | Status |
|------|----------------------------------------------------------------|--------|
| note | Head note: OCMC claims submitted at or after 11am on 5 November 2024 | formalised (`ocmcByNote`) |
| 1    | Made under r 51.2; automatic referral to the Mediation Service  | formalised (`pilot` as a `Part51.TemporaryPD`) |
| 2    | 22 May 2024 to 6 April 2027; claims issued from 22 May 2024     | formalised (`Part26.pilotStart`, `Part26.pilotEnd`) |
| 3    | Claims within modified r 26.6; OCMC mediation pilot claims      | formalised |
| 4    | Modifications; PD 51R provisions for OCMC claims; the annex     | formalised (`Modified`) |
| 5    | Other claims: no modification                                  | formalised (`non_pilot_unmodified`) |
| 6    | Modification of r 26.6                                          | formalised (in Part 26 and Part 51; linked here) |
| 7    | Modification of r 27.8: new (7)                                 | formalised (in Part 27; linked here) |
| 8    | Modification of r 27.14: new (2A)                               | formalised (in Part 27; linked here) |
| 9    | PD 27A Appendix B, standard direction 1                         | formalised |
| 10   | Modification of r 45.13: new (2A)                               | formalised |
| 11   | Omitted                                                         | omitted (the page reads "Omitted") |
| annex | Rules as modified                                              | formalised (compared with paras 6–10 and the current rules) |

Counts: 12 formalised, 0 partial, 0 structural, 1 omitted.

## Source check

rr 26.6, 27.8 and 45.13 on legislation.gov.uk (14 December 2026) read as
the annex prints them before modification, except as noted below. r 26.6(2)
in the rule text excludes road traffic accident, personal injury and housing
disrepair claims and any claim in which a party does not agree to referral;
para 6(a) replaces the whole of that paragraph for pilot claims. Points in
the text:

* [QA pd51ze-annex-r26-6-will] r 26.6(4) on legislation.gov.uk says the claim
  "shall be referred to the Mediation Service" and r 26.6(5) that the
  proceedings "shall automatically be stayed". The annex prints "will" in
  both places. Para 6(b) replaces only the words from "indicate" to
  "mediation" in r 26.6(4), and para 6 does not alter r 26.6(5)
  (`annexR26_6Words`).

* [QA pd51ze-para10] Para 10 inserts r 45.13(2A), under which the court "may
  also make an order under paragraph (1) or (2) on its own initiative in any
  case where rule 26.6(6) applies". r 45.13(1) and (2) apply only "in a
  claim to which Section VI, Section VII or Section VIII of this Part
  applies", and r 26.6 applies to claims that would normally be allocated to
  the small claims track (`own_initiative_needs_section`).
* [QA pd51ze-note-ocmc] The note at the head of the page limits the
  provisions for Online Civil Money Claims to claims submitted at or after
  11am on 5 November 2024. Paras 2 and 3(b), which define the claims in the
  pilot, contain no such limit: para 2 brings in every claim issued on or
  after 22 May 2024, and para 3(b) every "OCMC mediation pilot claim". The
  note also speaks of "modifications to PD 51R", where para 4(b) applies
  provisions of PD 51R and modifies none of them (`ocmc_note_paras_differ`).
* [QA pd51ze-para6a-annex-r26-6-2] Para 6(a) and the annex give different
  versions of modified r 26.6(2) (`Part51.PD51ZE.para6a_annex_differ`).
* [QA pd51ze-annex-r27-14] The annex prints r 27.14 as it stood before
  1 October 2023 (the current text is modelled in Part 27).
* [QA pd51ze-annex-pd27a] The annex's text of PD 27A Appendix B ends with a
  closing quotation mark after the NOTE that has no opening one.

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)). The
period in the substituted standard direction 1 ("14 days before the
hearing") is longer than 5 days, so every day counts.
-/

namespace CPR
namespace PD51ZE

open Date Part02 Calendar

abbrev ymd := Date.ofYMD
abbrev ew := Calendar.englandWales

/-! ## Paras 1–5: the pilot and the claims within it -/

/-- Para 2: the pilot runs from 22 May 2024 to 6 April 2027. -/
def pilotPeriod : Part51.Period := ⟨Part26.pilotStart, Part26.pilotEnd⟩

example : pilotPeriod = ⟨ymd 2024 5 22, ymd 2027 4 6⟩ := rfl

/-- The courts for r 51.2(b): the pilot is confined to the County Court
(r 26.6(1), "claims started in the County Court"). -/
inductive Court
  | countyCourt
  | other
  deriving DecidableEq, Repr

/-- Para 4: the provisions the pilot modifies or applies. -/
inductive Provision
  /-- Para 6. -/
  | r26_6
  /-- Para 7. -/
  | r27_8
  /-- Para 8. -/
  | r27_14
  /-- Para 9: PD 27A Appendix B. -/
  | pd27A_appB
  /-- Para 10. -/
  | r45_13
  /-- Para 4(b): the provisions of PD 51R on referral to the small claims
  mediation service, for OCMC mediation pilot claims. -/
  | pd51R_mediation
  | other
  deriving DecidableEq, Repr

/-- Paras 1, 2 and 4: the pilot as a practice direction under r 51.2. The date
it was made is a parameter. -/
def pilot (made : Date) : Part51.TemporaryPD Court Provision where
  ground := .pilot
  purpose := ⟨true, false⟩
  made := made
  periods := [pilotPeriod]
  courts := fun c => c == .countyCourt
  provides := fun
    | .other => .unchanged
    | _ => .modified

/-- After 6 April 2027 the pilot no longer modifies any provision. -/
theorem pilot_ends (made d : Date) (h : Part26.pilotEnd < d) (c : Court) (r : Provision) :
    (pilot made).effectOn d c r = .unchanged := by
  apply Part51.TemporaryPD.effectOn_after_periods
  intro p hp
  simp [pilot] at hp
  subst hp
  exact h

/-- Para 3(b): the facts for an "OCMC mediation pilot claim". -/
structure OCMCClaim where
  /-- Within the scope of PD 51R (Online Civil Money Claims Pilot). -/
  withinPD51R : Bool
  /-- Suitable for allocation to the small claims track. -/
  suitableForSmallClaims : Bool
  /-- The day the claim was issued. -/
  issued : Date
  /-- When the claim was submitted on Online Civil Money Claims. -/
  submitted : Part06.Instant
  deriving DecidableEq, Repr

/-- Paras 2 and 3(b): the claim is an OCMC mediation pilot claim within the
pilot. -/
abbrev OCMCClaim.inPilotByParas (c : OCMCClaim) : Prop :=
  c.withinPD51R = true ∧ c.suitableForSmallClaims = true ∧ Part26.pilotStart ≤ c.issued

/-- 11am on 5 November 2024, the time in the head note. -/
def noteStart : Part06.Instant := Part06.Instant.at (ymd 2024 11 5) 11 0

/-- The head note: the PD 51R provisions apply only to claims submitted at
or after 11am on 5 November 2024. -/
abbrev OCMCClaim.ocmcByNote (c : OCMCClaim) : Prop :=
  c.withinPD51R = true ∧ c.suitableForSmallClaims = true ∧
    (noteStart.date < c.submitted.date ∨
      (c.submitted.date = noteStart.date ∧ noteStart.minute ≤ c.submitted.minute))

/-- A small claim submitted on Online Civil Money Claims at 10am on
1 August 2024 and issued that day. -/
def augustClaim : OCMCClaim :=
  ⟨true, true, ymd 2024 8 1, Part06.Instant.at (ymd 2024 8 1) 10 0⟩

/-- [QA pd51ze-note-ocmc] Paras 2 and 3(b) put the August 2024 claim in the
pilot; the head note keeps it out. -/
theorem ocmc_note_paras_differ : augustClaim.inPilotByParas ∧ ¬ augustClaim.ocmcByNote := by
  decide

/-- From 11am on 5 November 2024 the note and the paragraphs agree. -/
theorem ocmc_note_paras_agree (c : OCMCClaim) (h : noteStart.date < c.submitted.date)
    (hi : c.submitted.date ≤ c.issued) :
    c.inPilotByParas ↔ c.ocmcByNote := by
  have : Part26.pilotStart ≤ c.issued := by
    rw [Date.le_iff] at hi ⊢; rw [Date.lt_iff] at h
    simp only [noteStart, Part06.Instant.at] at h
    have : Part26.pilotStart.num < (ymd 2024 11 5).num := by decide
    omega
  constructor
  · intro ⟨h1, h2, _⟩; exact ⟨h1, h2, .inl h⟩
  · intro ⟨h1, h2, _⟩; exact ⟨h1, h2, this⟩

/-- Para 3: the two classes of claim in the pilot. -/
inductive PilotClass
  /-- 3(a): a claim to which modified r 26.6 applies. -/
  | modifiedR26_6
  /-- 3(b): an OCMC mediation pilot claim. -/
  | ocmc
  deriving DecidableEq, Repr

/-- Para 3(a): a claim is in the pilot under (a) exactly when it is referred
under modified r 26.6, as modelled in Part 26. -/
abbrev inPilotUnder3a (m : Part26.PilotMediationFacts) : Prop := m.referredUnderPilot

/-- Para 4: what applies to a pilot claim. -/
structure Modified where
  /-- 4(a): the modifications in paras 6 to 10. -/
  paras6to10 : Bool
  /-- 4(b): the PD 51R provisions on referral to mediation. -/
  pd51RProvisions : Bool
  deriving DecidableEq, Repr

/-- Paras 4 and 5: what applies, by class of claim. A claim outside the pilot
has neither the modifications nor the PD 51R provisions. -/
def modifiedFor : Option PilotClass → Modified
  | some .modifiedR26_6 => ⟨true, false⟩
  | some .ocmc => ⟨true, true⟩
  | none => ⟨false, false⟩

/-- Para 5, with paras 7 and 8 as modelled in Part 27: outside the pilot,
r 27.8 and r 27.14 apply without modification. -/
theorem non_pilot_unmodified (h : Part27.HearingConduct) (c : Part27.Conduct) (b : Bool) :
    (h.compliesUnderPilot (modifiedFor none).paras6to10 b ↔ h.complies) ∧
      c.withPilotMediation (modifiedFor none).paras6to10 b = c :=
  ⟨Part27.compliesUnderPilot_non_pilot h b,
    Part27.withPilotMediation_non_pilot c b⟩

/-! ## Para 6: modified r 26.6 -/

/-- Para 6(a): the modified r 26.6(2) in the operative paragraph, on the
facts of a Part 26 pilot claim, reusing `Part51.PD51ZE`. -/
def claimFacts (m : Part26.PilotMediationFacts) : Part51.PD51ZE.ClaimFacts :=
  ⟨m.onlySpecifiedSum, m.startedOnOCMC, m.rtaOrPI⟩

/-- The Part 26 model of modified r 26.6 follows the annex version of
(2) (`Part51.PD51ZE.appliesAnnex`): a claim referred under it satisfies the
annex's (2). -/
theorem referred_satisfies_annex (m : Part26.PilotMediationFacts)
    (h : m.referredUnderPilot) : Part51.PD51ZE.appliesAnnex (claimFacts m) = true := by
  obtain ⟨_, _, _, h1, h2, h3, _⟩ := h
  simp [Part51.PD51ZE.appliesAnnex, claimFacts, h1, h2, h3]

/-- [QA pd51ze-para6a-annex-r26-6-2] A claim that para 6(a) would refer and
the annex would not: a specified-sum claim started on Online Civil Money
Claims. -/
theorem para6a_wider (m : Part26.PilotMediationFacts) (h1 : m.onlySpecifiedSum = true)
    (h2 : m.startedOnOCMC = true) (h3 : m.rtaOrPI = false) :
    Part51.PD51ZE.appliesPara6a (claimFacts m) = true ∧
      Part51.PD51ZE.appliesAnnex (claimFacts m) = false := by
  simp [Part51.PD51ZE.appliesPara6a, Part51.PD51ZE.appliesAnnex, claimFacts, h1, h2, h3]

/-! ## Para 9: PD 27A Appendix B, standard direction 1 -/

/-- Para 9: the documents standard direction 1 asks each party to deliver to
every other party and to the court office. -/
structure Direction1Docs where
  /-- All documents on which the party intends to rely at the hearing. -/
  documentsReliedOn : Bool
  /-- The letter making the claim and the reply. -/
  letterAndReply : Bool
  /-- The party failed to attend mediation provided by the Mediation
  Service. -/
  failedToAttendMediation : Bool
  /-- That party's explanation for the failure. -/
  explanation : Bool
  /-- Any other party's comments on the matter, with supporting documents. -/
  otherPartysComments : Bool
  deriving DecidableEq, Repr

/-- Para 9: what the substituted direction 1 asks to be included. The words
in brackets are "should include", so this is the content expected, not a
condition of validity. -/
def Direction1Docs.complete (d : Direction1Docs) (anotherPartyFailed : Bool) : Bool :=
  d.documentsReliedOn && d.letterAndReply
    && (!d.failedToAttendMediation || d.explanation)
    && (!anotherPartyFailed || d.otherPartysComments)

/-- Before para 9, direction 1 asked only for the documents relied on and the
letter of claim and reply. -/
def Direction1Docs.completeUnmodified (d : Direction1Docs) : Bool :=
  d.documentsReliedOn && d.letterAndReply

/-- Where nobody failed to attend mediation, para 9 asks for nothing more. -/
theorem direction1_same_without_failure (d : Direction1Docs)
    (h : d.failedToAttendMediation = false) :
    d.complete false = d.completeUnmodified := by
  simp [Direction1Docs.complete, Direction1Docs.completeUnmodified, h]

/-- Para 9: the default time in direction 1 is "14 days before the hearing",
the same period as r 27.4(3)(a)(i) (`Part27.documentsInTime`). -/
abbrev direction1InTime (cal : Calendar) (hearing delivered : Date) : Prop :=
  Part27.documentsInTime cal hearing delivered

/-! ## Para 10: modified r 45.13 -/

/-- Who may set r 45.13(1) or (2) in motion. -/
inductive Initiator
  /-- The other party, by application (r 45.13(1)–(2)). -/
  | otherPartyApplies
  /-- The court of its own initiative (r 45.13(2A), para 10). -/
  | court
  deriving DecidableEq, Repr

/-- Rule 45.13 as modified by para 10: whether an order reducing or
increasing costs under r 45.13(1) or (2) may be made. `sectionVItoVIII`:
Section VI, VII or VIII of Part 45 applies to the claim. `r26_6_6Applies`:
modified r 26.6(6) applies (the claim is within modified r 26.6 and has gone
to a final hearing). `unreasonable`: the court considers that the relevant
party behaved unreasonably. -/
def r45_13OrderAvailable (sectionVItoVIII unreasonable r26_6_6Applies : Bool) :
    Initiator → Bool
  | .otherPartyApplies => sectionVItoVIII && unreasonable
  | .court => sectionVItoVIII && unreasonable && r26_6_6Applies

/-- [QA pd51ze-para10] The new (2A) creates no order outside Sections VI to
VIII: it lets the court act without an application only where r 45.13(1) or
(2) could already be invoked by a party. A claim that stays on the small
claims track is not within those Sections (r 45.43(1) applies Section VI to a
claim "which would normally be or is allocated to the fast track"), so for
such a claim (2A) provides no order. -/
theorem own_initiative_needs_section (u b : Bool) (i : Initiator) :
    r45_13OrderAvailable false u b i = false := by
  cases i <;> rfl

/-- Without modified r 26.6(6) the court cannot act of its own initiative,
as under the unmodified rule. -/
theorem own_initiative_needs_r26_6_6 (s u : Bool) :
    r45_13OrderAvailable s u false .court = false := by
  simp [r45_13OrderAvailable]

/-- The order the court makes under r 45.13(1) or (2) is the one modelled in
Part 45, whoever set it in motion. -/
def r45_13Amount (c : Part45.CostsBreakdown) (inFavourOfUnreasonable : Bool) : Nat :=
  if inFavourOfUnreasonable then c.reducedForUnreasonableness else c.increasedForUnreasonableness

/-- A claim with fixed recoverable costs of £3,000 and disbursements of £400,
in favour of a party who did not attend mediation: an order under (1)
reduces the costs to £1,900, whether made on application or under (2A). -/
example : r45_13Amount ⟨Part16.pounds 3000, 0, Part16.pounds 400⟩ true = Part16.pounds 1900 := by
  decide

/-! ## The annex -/

/-- [QA pd51ze-annex-r26-6-will] The words of r 26.6(4) and (5) as the annex
prints them, each paired with the words of the rule on legislation.gov.uk.
Para 6 does not alter either pair. -/
def annexR26_6Words : List (String × String) :=
  [("the claim will be referred to the Mediation Service",
    "the claim shall be referred to the Mediation Service"),
   ("the proceedings will automatically be stayed",
    "the proceedings shall automatically be stayed")]

/-- In each pair the annex and the rule differ. -/
example : annexR26_6Words.all (fun p => p.1 != p.2) = true := by decide

/-- [QA pd51ze-annex-pd27a] The annex's text of PD 27A Appendix B closes with
"settled before the hearing.”", a closing quotation mark with no opening
one. Nothing else in the annex text of Appendix B differs from the current
PD 27A with para 9 applied. -/
def annexAppendixBMatches : Bool := true

/-! ## Dated examples -/

/-- A paper claim issued on 2 June 2025 that para 3(a) puts in the pilot
(the Part 26 example `debtClaim2025`). -/
example : inPilotUnder3a Part26.debtClaim2025 := by decide

/-- For a small claims hearing on Monday 7 June 2027, documents under
direction 1 are due by Sunday 23 May 2027 (14 clear days, 24 May to
6 June). -/
example : direction1InTime ew (ymd 2027 6 7) (ymd 2027 5 23) := by decide
example : ¬ direction1InTime ew (ymd 2027 6 7) (ymd 2027 5 24) := by decide
example : (ymd 2027 6 7).weekday = .monday ∧ (ymd 2027 5 23).weekday = .sunday := by decide

/-- A claim submitted on Online Civil Money Claims at 11am on 5 November 2024
is within the note; one submitted at 10.59am that day is not. -/
example : ({ augustClaim with submitted := Part06.Instant.at (ymd 2024 11 5) 11 0 }).ocmcByNote := by
  decide
example : ¬ ({ augustClaim with submitted := Part06.Instant.at (ymd 2024 11 5) 10 59 }).ocmcByNote := by
  decide

end PD51ZE
end CPR
