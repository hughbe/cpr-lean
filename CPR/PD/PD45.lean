import CPR.Part45.Main
import CPR.Part45.Commencement
import CPR.Part45.Protocols
import CPR.Part45.Tracks
import CPR.Part45.NoiseInducedHearingLoss
import CPR.Part45.Disbursements

/-!
# Practice Direction 45: Tables of fixed costs (2024)

Supplements CPR Part 45.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part45-fixed-costs/practice-direction-45-fixed-costs>,
page "Updated: Thursday, 28 March 2024", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it supplements are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026)
through the Part 45 files.

Every figure in Part 45 is in a PD 45 table (r 45.1(3), (7)(c)), so the
tables are modelled cell by cell in `CPR/Part45/`. This file records where
each table is modelled, states one figure from each as an example, and
models what the Part 45 files do not, namely the page's own structure and
the points below.

| Para / table | Subject | Status |
|---|---|---|
| Table 1 | r 45.8: pre-action and interim applications | formalised in `Part45/Tracks.lean` (`Tracks.table1`) |
| Table 2 | r 45.17: commencement costs, money or goods | formalised in `Part45/Commencement.lean` (`Commencement.commencementCosts`) |
| Table 3 | r 45.19: judgment costs, money or goods | formalised in `Part45/Commencement.lean` (`Commencement.table3`) |
| Tables 4–5 | rr 45.20–45.21: recovery of land, demotion and prohibited conduct claims | formalised in `Part45/Commencement.lean` (`Commencement.table4`, `table5Judgment`, `table5Accelerated`) |
| Table 6 | r 45.22: miscellaneous fixed costs | formalised in `Part45/Commencement.lean` (`Commencement.table6`) |
| Table 7 | r 45.23: enforcement | formalised in `Part45/Commencement.lean` (`Commencement.table7Award` and the other `table7` functions) |
| Tables 8–9 | rr 45.25–45.26: HMRC claims | formalised in `Part45/Commencement.lean` (`Commencement.table8`, `table9`) |
| Tables 10–11 | r 45.29: RTA and EL/PL Protocol costs | formalised in `Part45/Protocols.lean` (`Protocols.table`) |
| Table 12 | rr 45.44–45.45: fast track, including the late-settlement advocacy fees and their worked examples | formalised in `Part45/Tracks.lean` (`Tracks.table12`, `table12D`, `table12LateFee`, `lateness`) |
| Table 13 | r 45.46: specialist legal advice | formalised in `Part45/Tracks.lean` (`Tracks.table13`) |
| Table 14 | r 45.50: intermediate track, S1–S16 and the worked examples | formalised in `Part45/Tracks.lean` (`Tracks.table14` and the `table14S` functions) |
| Table 15 | r 45.53: noise induced hearing loss | formalised in `Part45/NoiseInducedHearingLoss.lean` (`NIHL.table15`) |
| Table 15A | r 45.15A: restoration proceedings | formalised in `Part45/Main.lean` (`Part45.table15A`, `restorationCosts`) |
| Table 16 | r 45.59: loss of earnings or leave | formalised in `Part45/Disbursements.lean` (`Disbursements.table16`) |
| Section II | r 45.3: London weighting areas | formalised in `Part45/Main.lean` (`Part45.LondonCentre`); the page's labels here (`printedLabel`) |
| Table 17 | r 45.64: fixed costs determination | formalised in `Part45/Main.lean` (`Part45.table17`) |
| Precedent U | rr 45.63–45.64: the form | structural (a spreadsheet download; `Part45.precedentUInTime` models its timing) |

Counts (17 tables, Table 15A, Section II and Precedent U): 19 formalised,
0 partial, 1 structural, 0 omitted.

## Source check

The figures on the page match the Part 45 files (see the Source check in
`CPR/Part45/Main.lean`; one figure from each table is stated below).
The rules cited in the tables (rr 3.4(2)(a), 6.15, 12.4(1), 14.2(5),
45.3(1), 45.15A(2), 45.16(2)(d)–(f), 70.5(4), 71.2, 72.8(6)(a),
72.10(1)(b), 73.10(6A)(a), 73.10(7)(a), 73.10A(3)(a), 83.1(2)(k)–(l),
83.13, 83.15, 89.10) exist on legislation.gov.uk and say what the tables
assume. Points already recorded against the tables in the Part 45 files are
[QA pd45-table1-row-a], [QA pd45-table12], [QA pd45-tables12-14] and
[QA pd45-table15-defendants]. Further points in the text:

* [QA pd45-table3] In Table 3, the fourth row reads "(judgment on admission of
  whole or part of a claim for a specified sum and court decides the date or
  time of payment". The bracket is never closed; the row above closes it
  after "specified sum" (`table3AdmissionRows`).
* [QA pd45-footnotes] Table 3 prints a footnote marker "1" after "Consumer
  Credit Act 1974" and Table 7 a marker "2" after "Civil Jurisdiction and
  Judgments Act 1982". The page has no footnotes. The markers link to
  anchors on the Part 45 page ("#f0001", "#footnote2") that the Part 45
  page does not have (`footnoteMarkers`).
* [QA pd45-table7-notice] In Table 7, row (b) under permission to enforce a
  possession order reads "where notice of the proceedings is to be to more
  than one person"; a word such as "given" is missing after "to be"
  (`table7PossessionRow`).
* [QA pd45-table12-6] Table 12 row D(6) ends "75% of the applicable trial
  advocacy fee”.", with a closing quotation mark that has no opening mark
  (`table12Row6Percent`).
* [QA pd45-table14] In Table 14, stage S3 runs to "the order giving
  directions under 28.2", without "rule"; and S16(a) numbers its first limb
  "(i)" but gives the second limb ("not more than 1 day before the date
  listed for trial") no number (`s16Limbs`).
* [QA pd45-section2] Section II lists Bromley, Croydon and Uxbridge among the
  hearing centres "(outside London)". All three are in Greater London
  (London Government Act 1963 s 2(1) and Sch 1 Pt I; the London Boroughs of
  Bromley, Croydon and Hillingdon). Only Dartford is outside London. The label has no effect
  on r 45.3(1), which treats every listed area alike (`label_mismatch`).
  The section also names "Mayors and City of London" for the Mayor's and
  City of London Court.
* [QA pd45-contents] The contents table lists Table 17 and Precedent U before
  Section II, as part of Section I. In the body, Table 17 and Precedent U
  follow the Section II heading and its London weighting paragraph
  (`bodyOrder`, `contentsOrder`).
-/

namespace CPR
namespace PD45

open Date Part02 Calendar

/-! ## One figure from each table -/

section Figures
open Part45.Commencement in
/-- Table 2: the commencement costs for a claim of £3,000 served by the court
are £80. -/
example : commencementCosts (some (pounds 3000)) false 0 = pounds 80 := by decide
open Part45.Commencement in
/-- Table 3: the costs on judgment for £6,000 in default of a defence are
£35. -/
example : table3 .defaultOfDefence (pounds 6000) = pounds 35 := by decide
open Part45.Commencement in
/-- Table 4 with Table 5(1): £69.50 + £57.25 = £126.75. -/
example : table5Judgment (table4 false 0) = pence 126 75 := by decide
open Part45.Commencement in
/-- Table 6: the fixed costs of alternative service under r 6.15 are £53.25. -/
example : table6 .alternativeService = pence 53 25 := by decide
open Part45.Commencement in
/-- Table 7: the fixed costs of a writ of control are £51.75. -/
example : table7Fixed .writOfControl = pence 51 75 := by decide
open Part45.Commencement in
/-- Tables 8 and 9: on an HMRC claim for £20,000 the fixed costs are £100 on
commencement and £20 on judgment. -/
example : table8 (pounds 20000) = pounds 100 ∧ table9 (pounds 20000) = pounds 20 := by decide
open Part45.Protocols in
/-- Table 11: the fixed costs of Stage 2 of an EL/PL claim over £10,000 are
£1,300. -/
example : table .elpl true .stage2 = pounds 1300 := by decide
open Part45.Tracks in
/-- Table 12: for a band 3 claim for £8,000 that settles after allocation
(B(2)), the costs are £4,129 + 25% of £8,000 = £6,129. -/
example : table12 .B2 .three (pounds 8000) 0 = pounds 6129 := by decide
open Part45.Tracks in
/-- Table 13: the fee for drafting a statement of case is £500. -/
example : table13 .drafting = pounds 500 := by decide
open Part45.Tracks in
/-- Table 14: for band 2, stage S4 and damages of £50,000, the costs are
£9,704 + 14% = £16,704. -/
example : table14 .S4 .two (pounds 50000) true = pounds 16704 := by decide
open Part45.NIHL in
/-- Table 15: the printed maximum for two defendants is £12,800. -/
example : table15PrintedMax 2 = some (pounds 12800) := by decide
/-- Table 15A: £1,280. -/
example : Part45.table15A = Part45.pounds 1280 := rfl
open Part45.Disbursements in
/-- Table 16: £135 per day where the claim is for more than £10,000. -/
example : table16 (pounds 10000 + 1) = pounds 135 := by decide
/-- Table 17: £500. -/
example : Part45.table17 = Part45.pounds 500 := rfl
/-- Section II lists fourteen hearing centres. -/
example : Part45.LondonCentre.all.length = 14 := rfl
end Figures

/-! ## Table 3 -/

/-- [QA pd45-table3] The two Table 3 rows for judgment on admission under
r 14.2(5): the claimant accepts the defendant's proposal as to payment, or
the court decides the date or time of payment. The second row's bracket is
not closed on the page. -/
def table3AdmissionRows : List Part45.Commencement.JudgmentKind :=
  [.admissionProposalAccepted, .admissionCourtDecides]

/-- Where the court decides the time of payment the fixed costs are £15 more
than where the claimant accepts the defendant's proposal, in either value
band. -/
theorem admission_rows_differ_by_15 (j : Nat) :
    Part45.Commencement.table3 .admissionCourtDecides j =
      Part45.Commencement.table3 .admissionProposalAccepted j + Part45.Commencement.pounds 15 := by
  simp only [Part45.Commencement.table3, Part45.Commencement.pounds]
  split <;> simp_all

/-- [QA pd45-footnotes] The footnote markers printed in the tables, with the
table and the words each follows. The page gives no footnote for either
marker, and the anchors they link to are not on the Part 45 page. -/
def footnoteMarkers : List (Nat × String × String) :=
  [(1, "Table 3", "Consumer Credit Act 1974"),
   (2, "Table 7", "Civil Jurisdiction and Judgments Act 1982")]

/-! ## Table 7 -/

/-- Table 7, where permission is given under r 83.13 to enforce a judgment
or order for possession of land: (a) £42.50 basic costs and (b) £2.75 for
each additional person to whom notice of the proceedings is given.

[QA pd45-table7-notice] Row (b) reads "where notice of the proceedings is to
be to more than one person"; a word such as "given" is missing after "to
be". -/
def table7PossessionRow (additionalPersons : Nat) : Nat :=
  Part45.Commencement.table7PossessionPermission additionalPersons

/-- With notice to three persons (two additional), the amount is
£42.50 + 2 × £2.75 = £48.00. -/
example : table7PossessionRow 2 = Part45.Commencement.pence 48 0 := by decide

/-! ## Table 12 rows D(5)–(6) and Table 14 S16 -/

/-- [QA pd45-table12-6] The percentage in Table 12 row D(6), printed
"75% of the applicable trial advocacy fee”." with a stray closing quotation
mark. -/
def table12Row6Percent : Nat := 75

/-- The figure is the one `Part45.Tracks` applies. -/
example : Part45.Tracks.Lateness.percent .withinSecondLimit = table12Row6Percent := rfl

/-- [QA pd45-table14] The two limbs of Table 14 S16(a) as printed: the first
is numbered "(i)", the second has no number. -/
def s16Limbs : List (Option String × String) :=
  [(some "(i)", "on the day of trial"),
   (none, "not more than 1 day before the date listed for trial")]

/-- S16(a) has a "(i)" with no "(ii)". -/
example : (s16Limbs.filterMap Prod.fst) = ["(i)"] := rfl

/-- Table 12 D(5)–(6) and S16 with a bank holiday. For a trial on Tuesday
4 May 2027, settlement on Friday 30 April is "not more than 1 day before":
the weekend and the early May bank holiday (Monday 3 May) do not count, in
the same way as the weekend in the PD's own examples. -/
example : Part45.Tracks.lateness englandWales 2 (Date.ofYMD 2027 4 30) (Date.ofYMD 2027 5 4) =
    .withinOneDay := by decide
/-- ... and on Thursday 29 April it is "more than 1 day, but not more than 2
days" (75% under Table 12). -/
example : Part45.Tracks.lateness englandWales 2 (Date.ofYMD 2027 4 29) (Date.ofYMD 2027 5 4) =
    .withinSecondLimit := by decide
/-- Under Table 14 S16, settlement on Thursday 22 April 2027 is 7 counting
days before a trial on Tuesday 4 May 2027 (the weekends and the bank holiday
on 3 May do not count), so no advocacy fee is payable; settlement on Tuesday
27 April is 4 counting days before, so 75% is payable. -/
example : Part45.Tracks.lateness englandWales 5 (Date.ofYMD 2027 4 22) (Date.ofYMD 2027 5 4) =
    .earlier := by decide
example : Part45.Tracks.lateness englandWales 5 (Date.ofYMD 2027 4 27) (Date.ofYMD 2027 5 4) =
    .withinSecondLimit := by decide

/-- The band 4 fast track trial advocacy fee for a £12,000 claim is £2,168.
On settlement two counting days before a trial on Tuesday 4 May 2027, 75% of
it is payable, which is £1,626. -/
example : Part45.Tracks.table12LateFee englandWales .four (Part45.Tracks.pounds 12000)
    (Date.ofYMD 2027 4 29) (Date.ofYMD 2027 5 4) = Part45.Tracks.pounds 1626 := by decide

/-! ## Section II: London weighting -/

/-- The two labels Section II gives its hearing centres. -/
inductive Label
  | withinLondon
  | outsideLondon
  deriving DecidableEq, Repr

/-- [QA pd45-section2] The label Section II prints against each hearing
centre. -/
def printedLabel : Part45.LondonCentre → Label
  | .bromley | .croydon | .dartford | .uxbridge => .outsideLondon
  | _ => .withinLondon

/-- Whether the hearing centre's town is in Greater London (London
Government Act 1963 s 1). Dartford is in Kent. -/
def inGreaterLondon : Part45.LondonCentre → Bool
  | .dartford => false
  | _ => true

/-- [QA pd45-section2] Three centres labelled "outside London" are in Greater
London. -/
theorem label_mismatch :
    (Part45.LondonCentre.all.filter
        (fun c => printedLabel c == .outsideLondon && inGreaterLondon c)) =
      [.bromley, .croydon, .uxbridge] := by decide

/-- The label does not matter to r 45.3: weighting depends only on whether
the party and the representative are in some listed area. -/
theorem weighting_ignores_label (f : Part45.LondonFacts) (x : Nat) :
    Part45.londonWeighting f x =
      if f.receivingParty.isSome && f.legalRepresentative.isSome then x * 125 / 1000 else 0 :=
  rfl

/-! ## The page's structure -/

/-- The parts of the page, in order. -/
inductive PagePart
  | sectionI
  | tables1To16
  | sectionII
  | table17
  | precedentU
  deriving DecidableEq, Repr

/-- [QA pd45-contents] The order in the contents table. -/
def contentsOrder : List PagePart :=
  [.sectionI, .tables1To16, .table17, .precedentU, .sectionII]

/-- [QA pd45-contents] The order in the body. -/
def bodyOrder : List PagePart :=
  [.sectionI, .tables1To16, .sectionII, .table17, .precedentU]

example : contentsOrder ≠ bodyOrder := by decide

/-! ## Weekdays named above -/

example : (Date.ofYMD 2027 5 4).weekday = .tuesday ∧ (Date.ofYMD 2027 4 30).weekday = .friday ∧
    (Date.ofYMD 2027 4 29).weekday = .thursday ∧ (Date.ofYMD 2027 4 22).weekday = .thursday ∧
    (Date.ofYMD 2027 4 27).weekday = .tuesday ∧ (Date.ofYMD 2027 5 3).weekday = .monday ∧
    englandWales.isBankHoliday (Date.ofYMD 2027 5 3) = true := by decide

end PD45
end CPR
