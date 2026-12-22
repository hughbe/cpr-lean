import CPR.Part51.Main
import CPR.Part27.Main
import CPR.Part05.Main
import CPR.Part52.Main

/-!
# Practice Direction 51ZC: The Small Claims Paper Determination Pilot

Supplements CPR Part 51 (a pilot scheme under r 51.2), with Part 27 (the
small claims track), r 5.4C and r 52.3.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part51/practice-direction-51zc-the-small-claims-paper-determination-pilot>,
page "Updated: Saturday, 1 October 2022", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to
(rr 5.4C, 27.10, 27.11, 51.2, 52.3) are read from legislation.gov.uk (SI
1998/3132, up to date to 14 Dec 2026) through the Part 5, 27, 51 and 52
files.

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1.1     | Purpose; made under r 51.2                                  | formalised (`pilot` as a `Part51.TemporaryPD`) |
| 1.2     | Commencement Date and Pilot Period                          | formalised |
| 1.3–1.4 | The Pilot Courts; claims within the pilot                   | formalised |
| 1.5     | Claims listed during the Pilot Period continue afterwards   | formalised |
| 1.6     | Precedence over r 27.10 and other provisions                | formalised (`direction_wider_than_r27_10`) |
| 2.1–2.2 | Transfers into and out of Pilot Courts                      | formalised |
| 3.1     | Re-allocation ends the listing                              | formalised |
| 4.1     | When a paper determination can be proportionate             | structural |
| 4.2     | Amended Form N180                                           | formalised |
| 4.3     | Direction for determination without a hearing               | formalised |
| 4.4     | Claims that may be suitable                                 | formalised (the listed types; the discretion is structural) |
| 5.1     | At least 21 days' notice of the date of determination       | formalised |
| 5.2     | Written objections no less than 7 days before               | formalised |
| 5.3     | Note of reasons                                             | formalised |
| 5.4     | r 5.4C(1) read with a new (c): the note of reasons          | formalised (linked to `Part05.FileDocument.generalRule`) |
| 6.1     | No set-aside under r 27.11; appeal with permission (r 52.3) | formalised (linked to `Part27.SetAside` and `Part52.Decision`) |

Counts: 15 formalised, 0 partial, 1 structural, 0 omitted.

## Source check

r 27.10 still allows a small claim to be dealt with without a hearing only
if all parties agree; r 27.11(5) bars set-aside of a judgment given under
r 27.10; r 5.4C(1) has sub-paragraphs (a) and (b) only; r 52.3(1)(a)
requires permission to appeal a decision of a County Court judge. Points in
the text:

* [QA pd51zc-para1-2] Para 1.2 says the Pilot "will terminate on 31 October
  2025 unless extended". The 176th PD Update set that date, and no later
  PD Update amends PD 51ZC, yet the rules index lists PD 51ZC as a live
  practice direction, without the "expired" marking it gives PD 51Z
  (`Part51.Part51PD.status`). After 31 October 2025 the pilot applies only
  to claims listed for paper determination by that date (para 1.5;
  `pilot_closed_to_new_listings`).
* [QA pd51zc-para5-4] Para 5.4 calls the new r 5.4C(1)(c) a "sub-section",
  and the words it sets out read "may obtain from the court records a copy
  of— … (c) a copy of a note of reasons", with "a copy of" twice
  (`PilotDocument`).
* [QA pd51zc-para6-1] Para 6.1(2) ends "without a hearing.”.", with a
  closing quotation mark that has no opening one and a second full stop.

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)). The
periods in paras 5.1 and 5.2 (21 and 7 days) are longer than 5 days, so
every day counts and only the clear-days rule of r 2.8(3) applies.
-/

namespace CPR
namespace PD51ZC

open Date Part02 Calendar

abbrev ymd := Date.ofYMD
abbrev ew := Calendar.englandWales

/-! ## Para 1: the pilot -/

/-- Para 1.2: the Commencement Date, 1 June 2022. -/
def commencementDate : Date := ymd 2022 6 1

/-- Para 1.2: the Pilot Period, from the Commencement Date to 31 October
2025. -/
def pilotPeriod : Part51.Period := ⟨commencementDate, ymd 2025 10 31⟩

/-- Para 1.3: the six Pilot Courts, all in the County Court. -/
inductive PilotCourt
  | bedford | luton | guildford | staines | cardiff | manchester
  deriving DecidableEq, Repr

/-- A County Court hearing centre: a Pilot Court or any other. -/
inductive Court
  | pilot (c : PilotCourt)
  | other
  deriving DecidableEq, Repr

def Court.isPilot : Court → Bool
  | .pilot _ => true
  | .other => false

/-- The provisions of the Rules the pilot affects. -/
inductive Provision
  /-- r 27.10: disposal without a hearing only by agreement (para 1.1, 1.6). -/
  | r27_10
  /-- r 27.11: setting judgment aside (para 6.1(1)). -/
  | r27_11
  /-- r 5.4C(1): supply of documents to non-parties (para 5.4). -/
  | r5_4C
  | other
  deriving DecidableEq, Repr

/-- Paras 1.1–1.3 and 1.6: the pilot as a practice direction under r 51.2.
The date it was made is a parameter. -/
def pilot (made : Date) : Part51.TemporaryPD Court Provision where
  ground := .pilot
  purpose := ⟨true, false⟩
  made := made
  periods := [pilotPeriod]
  courts := Court.isPilot
  provides := fun
    | .other => .unchanged
    | _ => .modified

/-- The pilot has no effect in a court that is not a Pilot Court. -/
theorem no_effect_elsewhere (made d : Date) (r : Provision) :
    (pilot made).effectOn d .other r = .unchanged :=
  Part51.TemporaryPD.effectOn_other_court _ _ _ _ rfl

/-- Paras 1.3–1.4: the facts that decide whether a small claim is in the
pilot. -/
structure Claim where
  /-- The claim is a small claim (allocated to the small claims track). -/
  smallClaim : Bool
  /-- The court in which the claim is proceeding. -/
  court : Court
  /-- The date of issue. -/
  issued : Date
  /-- 1.4(a): the parties followed the RTA small claims Protocol and the claim
  was started under PD 27B. -/
  pd27B : Bool
  /-- 1.4(b): a claim for housing disrepair. -/
  housingDisrepair : Bool
  deriving DecidableEq, Repr

/-- Para 1.4: the excluded claims. -/
def Claim.excluded (c : Claim) : Bool := c.pd27B || c.housingDisrepair

/-- Para 1.3: a small claim in a Pilot Court, issued after the Commencement
Date, and not excluded by para 1.4.

Modelling choice: para 1.3 says "issued after the Commencement Date", and
para 1.2 says the pilot "will commence on 01 June 2022". The words are read
as they stand, so a claim issued on 1 June 2022 itself is outside the pilot. -/
abbrev Claim.inPilot (c : Claim) : Prop :=
  c.smallClaim = true ∧ c.court.isPilot = true ∧ commencementDate < c.issued ∧
    c.excluded = false

/-- Para 1.4(b): a housing disrepair claim is never in the pilot. -/
theorem housing_disrepair_excluded (c : Claim) (h : c.housingDisrepair = true) :
    ¬ c.inPilot := by
  intro ⟨_, _, _, hx⟩
  simp [Claim.excluded, h] at hx

/-- Para 1.5: the pilot continues to apply after the Pilot Period to a claim
listed for determination without a hearing during the Pilot Period. Before
the end of the period it applies to every claim in the pilot. -/
abbrev pilotApplies (c : Claim) (listedOn : Option Date) (today : Date) : Prop :=
  c.inPilot ∧
    (today ≤ pilotPeriod.finish ∨ ∃ l, listedOn = some l ∧ pilotPeriod.contains l)

/-- [QA pd51zc-para1-2] After 31 October 2025, a claim not listed for paper
determination by then is outside the pilot, whatever its court and date of
issue. -/
theorem pilot_closed_to_new_listings (c : Claim) (today : Date)
    (ht : pilotPeriod.finish < today) : ¬ pilotApplies c none today := by
  intro ⟨_, h⟩
  rcases h with h | ⟨_, h, _⟩
  · rw [Date.le_iff] at h; rw [Date.lt_iff] at ht; omega
  · cases h

/-! ## Paras 2 and 3: transfer and re-allocation -/

/-- Para 2.1: a small claim transferred into a Pilot Court from another court
comes within the pilot (unless para 1.4 excludes it).

Modelling choice: para 2.1 says only that "the Pilot will apply" and does not
mention the date of issue. The model keeps the condition of para 1.3 that
the claim was issued after the Commencement Date (`transfer_in_pilot`). -/
def afterTransferIn (c : Claim) (to : PilotCourt) : Claim := { c with court := .pilot to }

theorem transfer_in_pilot (c : Claim) (to : PilotCourt) (hs : c.smallClaim = true)
    (hd : commencementDate < c.issued) (hx : c.excluded = false) :
    (afterTransferIn c to).inPilot :=
  ⟨hs, rfl, hd, hx⟩

/-- Para 2.2: after transfer out of a Pilot Court, a listing for paper
determination made under the pilot remains in force unless the transferee
court makes a different order. -/
def listingAfterTransferOut (listed transfereeOrdersOtherwise : Bool) : Bool :=
  listed && !transfereeOrdersOtherwise

/-- Para 3.1: on re-allocation to another track the listing for paper
determination no longer applies, and the court gives directions to trial. -/
def listingAfterReallocation (listed : Bool) (newTrack : Track) : Bool :=
  listed && newTrack == .smallClaims

theorem reallocation_ends_listing (l : Bool) (t : Track) (h : t ≠ .smallClaims) :
    listingAfterReallocation l t = false := by
  cases t <;> simp_all [listingAfterReallocation]

/-! ## Para 4: directing a determination without a hearing -/

/-- Para 4.2(1): the section of Amended Form N180 each party completes. -/
structure N180Section where
  /-- (a) the party considers the claim suitable for determination without a
  hearing. -/
  suitable : Bool
  /-- (b) if not, why not. -/
  reasonsIfNot : Bool
  deriving DecidableEq, Repr

/-- Para 4.2(1): the section is complete: reasons are given whenever the party
says the claim is unsuitable. -/
def N180Section.complete (s : N180Section) : Bool := s.suitable || s.reasonsIfNot

/-- Para 4.3: the facts for a direction that a small claim be determined
without a hearing. -/
structure DirectionFacts where
  /-- The day on which the direction is made. -/
  on : Date
  /-- The claim is within the pilot (paras 1.3–1.4, 2.1). -/
  inPilot : Bool
  /-- 4.3(a): each party's agreement. -/
  agreements : List Bool
  /-- 4.3(b): the court has considered the completed questionnaires in
  Amended Form N180. -/
  questionnairesConsidered : Bool
  /-- 4.3(b): having done so, the court considers the claim suitable. -/
  courtConsidersSuitable : Bool
  deriving DecidableEq, Repr

/-- Para 4.3(a): all parties agree. -/
abbrev DirectionFacts.allAgree (f : DirectionFacts) : Prop :=
  f.agreements ≠ [] ∧ f.agreements.all id = true

/-- Para 4.3(b): the court's own ground. -/
abbrev DirectionFacts.courtGround (f : DirectionFacts) : Prop :=
  f.questionnairesConsidered = true ∧ f.courtConsidersSuitable = true

/-- Para 4.3: during the Pilot Period a Pilot Court may direct that a pilot
claim be determined without a hearing on either ground. -/
abbrev DirectionFacts.mayDirect (f : DirectionFacts) : Prop :=
  pilotPeriod.contains f.on ∧ f.inPilot = true ∧ (f.allAgree ∨ f.courtGround)

/-- Para 4.3(a) and r 27.10 state the same condition: all parties agree. -/
theorem allAgree_iff_r27_10 (f : DirectionFacts) :
    f.allAgree ↔ Part27.mayDisposeWithoutHearing f.agreements := Iff.rfl

/-- Paras 1.6 and 4.3: wherever r 27.10 would allow a paper disposal of a
pilot claim during the Pilot Period, the pilot allows it too. -/
theorem r27_10_within_pilot (f : DirectionFacts) (hp : pilotPeriod.contains f.on)
    (hi : f.inPilot = true) (h : Part27.mayDisposeWithoutHearing f.agreements) :
    f.mayDirect :=
  ⟨hp, hi, .inl h⟩

/-- Paras 1.6 and 4.3(b): the pilot allows a paper determination that
r 27.10 forbids, where one party refuses and the court considers the claim
suitable. -/
theorem direction_wider_than_r27_10 :
    let f : DirectionFacts := ⟨ymd 2023 3 1, true, [true, false], true, true⟩
    f.mayDirect ∧ ¬ Part27.mayDisposeWithoutHearing f.agreements := by
  decide

/-- Para 4.4: the types of claim that may be suitable. Whether a claim is
suitable remains a matter for the judge (para 4.4, first sentence). -/
inductive SuitableType
  /-- (a) compensation for flight delay or denial of boarding under
  Regulation 261/2004 (as it forms part of domestic law). -/
  | flightDelay
  /-- (b) a claim arising from a parking ticket on private land. -/
  | privateParking
  /-- (c) any other claim of £1,000 or less with no significant factual
  dispute needing oral evidence and no issue needing oral advocacy. -/
  | lowValueSimple
  deriving DecidableEq, Repr

/-- Para 4.4(c): the facts for the residual type, value in pence. -/
def lowValueSimple (value : Nat) (significantFactualDispute complexIssues : Bool) : Bool :=
  decide (value ≤ Part16.pounds 1000) && !significantFactualDispute && !complexIssues

example : lowValueSimple (Part16.pounds 1000) false false = true := by decide
example : lowValueSimple (Part16.pounds 1000 + 1) false false = false := by decide

/-! ## Para 5: the determination -/

/-- Para 5.1: notice of the date of determination given on `notice` is long
enough for a determination on `det`: at least 21 clear days between. -/
abbrev noticeOk (cal : Calendar) (notice det : Date) : Prop :=
  atLeastDaysAfter cal 21 notice det

theorem noticeOk_iff (cal : Calendar) (n d : Date) :
    noticeOk cal n d ↔ n.num + 22 ≤ d.num := by
  rw [noticeOk, atLeastDaysAfter_long cal (by decide)]

/-- Para 5.2: an objection to a direction under para 4.3(b), filed on
`filed`, is in time for a determination on `det`: no less than 7 clear days
before it. -/
abbrev objectionInTime (cal : Calendar) (det filed : Date) : Prop :=
  atLeastDaysBefore cal 7 det filed

/-- Para 5.2: what may follow an objection. The judge considers suitability
afresh. -/
inductive AfterObjection
  | continuePaper
  | listForHearing
  deriving DecidableEq, Repr

/-- Para 5.2: only a direction on the court's own ground (para 4.3(b)) can be
objected to. -/
def mayObject (directionOnCourtGround : Bool) : Bool := directionOnCourtGround

/-- Para 5.3: the note of reasons. -/
structure NoteOfReasons where
  /-- The judge's reasons for the determination. -/
  reasons : Bool
  /-- Reasons for finding the claim suitable for paper determination. -/
  suitabilityReasons : Bool
  /-- A copy was sent to each party. -/
  sentToEachParty : Bool
  deriving DecidableEq, Repr

/-- Para 5.3: the note complies. Suitability reasons are needed only where a
party objected under para 5.2. -/
def NoteOfReasons.complies (n : NoteOfReasons) (objected : Bool) : Bool :=
  n.reasons && (!objected || n.suitabilityReasons) && n.sentToEachParty

/-- Para 5.4: the documents of r 5.4C(1) with the pilot's new (c).

[QA pd51zc-para5-4] Para 5.4 calls (c) a "sub-section" of r 5.4C(1), and the
words it sets out give "a copy of— … (c) a copy of a note of reasons". The
model reads (c) as the note of reasons. -/
inductive PilotDocument
  /-- A document of the kinds Part 5 deals with. -/
  | rule (d : Part05.FileDocument)
  /-- 5.4C(1)(c) as read for the pilot: a note of reasons under PD 51ZC. -/
  | noteOfReasons
  deriving DecidableEq, Repr

/-- Para 5.4: r 5.4C(1), read for the pilot, with the note of reasons
added. -/
def PilotDocument.generalRule : PilotDocument → Bool
  | .rule d => d.generalRule
  | .noteOfReasons => true

/-- Para 5.4 adds a document and takes none away. -/
theorem generalRule_extends (d : Part05.FileDocument) :
    (PilotDocument.rule d).generalRule = d.generalRule := rfl

theorem note_available : PilotDocument.noteOfReasons.generalRule = true := rfl

/-! ## Para 6: appeals -/

/-- Para 6.1(1): the set-aside route of r 27.11 is closed after a pilot paper
determination; in any other case it is as r 27.11 provides. -/
abbrev setAsideAvailable (cal : Calendar) (pilotPaperDetermination : Bool)
    (a : Part27.SetAside) : Prop :=
  pilotPaperDetermination = false ∧ a.mayGrant cal

theorem no_set_aside_after_pilot_determination (cal : Calendar) (a : Part27.SetAside) :
    ¬ setAsideAvailable cal true a := by
  intro ⟨h, _⟩; cases h

/-- Para 6.1(1) puts a pilot paper determination where r 27.11(5) already puts
a r 27.10 paper disposal: neither can be set aside. -/
theorem same_as_r27_11_5 (cal : Calendar) (a : Part27.SetAside)
    (h : a.disposedWithoutHearing = true) (b : Bool) :
    ¬ setAsideAvailable cal b a :=
  fun ⟨_, hg⟩ => Part27.paper_disposal_no_set_aside cal a h hg

/-- Para 6.1(1) with r 52.3(1)(a): an appeal from a County Court judge's
paper determination needs permission. -/
def paperDeterminationAppeal : Part52.Decision where
  lower := .countyCourt
  to := .countyCourt
  subject := .other
  divisionalCourt := false
  madeOnAppeal := false
  contempt := false
  upperTribunalRefusedPermission := false
  pdRequiresPermission := false
  enactmentRequiresPermission := false

theorem appeal_needs_permission : paperDeterminationAppeal.permissionRequired = true := by
  decide

/-- Para 6.1(2): the appeal court takes into account that the note of reasons
is a summary. This is a matter for the appeal court and has no further
content. -/
def appealCourtNotesSummaryNature : Bool := true

/-! ## Dated examples -/

/-- [QA pd51zc-para6-1] Para 6.1(2) ends "without a hearing.”." with no
opening quotation mark; nothing in para 6.1 is quoted. The model gives the
paragraph its plain meaning. -/
example : appealCourtNotesSummaryNature = true := rfl

/-- A claim issued at the County Court at Luton on 1 June 2022, the
Commencement Date, is outside the pilot; one issued on 2 June 2022 is
within it. -/
example : ¬ (Claim.mk true (.pilot .luton) (ymd 2022 6 1) false false).inPilot := by decide
example : (Claim.mk true (.pilot .luton) (ymd 2022 6 2) false false).inPilot := by decide

/-- For a determination on Friday 15 July 2022, notice must be given by
Thursday 23 June 2022 (21 clear days, 24 June to 14 July). -/
example : noticeOk ew (ymd 2022 6 23) (ymd 2022 7 15) := by decide
example : ¬ noticeOk ew (ymd 2022 6 24) (ymd 2022 7 15) := by decide

/-- For the same determination, an objection under para 5.2 must be filed by
Thursday 7 July 2022 (7 clear days, 8 to 14 July). -/
example : lastDayBefore ew 7 (ymd 2022 7 15) = some (ymd 2022 7 7) := by decide
example : objectionInTime ew (ymd 2022 7 15) (ymd 2022 7 7) := by decide
example : ¬ objectionInTime ew (ymd 2022 7 15) (ymd 2022 7 8) := by decide

/-- A claim listed on 30 October 2025 for paper determination in December
2025 is still governed by the pilot (para 1.5). -/
example : pilotApplies (Claim.mk true (.pilot .cardiff) (ymd 2025 3 3) false false)
    (some (ymd 2025 10 30)) (ymd 2025 12 1) := by decide

/-- The weekdays named in the examples above. -/
example : (ymd 2022 6 23).weekday = .thursday ∧ (ymd 2022 7 15).weekday = .friday ∧
    (ymd 2022 7 7).weekday = .thursday := by decide

end PD51ZC
end CPR
