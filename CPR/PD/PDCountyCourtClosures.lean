import CPR.Part03.Main

/-!
# Practice Direction – County Court Closures

The practice direction has no number and supplements no CPR Part.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/county_court_closures>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026), and
the County Courts Act 1984 from legislation.gov.uk.

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1–1.2   | Scope; "closing court" and "recipient court"                | formalised |
| 2.1       | Recipient court identified in Lord Chancellor's directions under s 2 CCA 1984 | formalised (as at 21 April 2014) |
| 2.2–2.3   | Transfer by the Schedules; other cases referred to a judge  | formalised (2.2 as `applies`; 2.3 has no declaration) |
| 2.4       | 7 days to apply to vary the recipient court                 | formalised |
| 2.5       | Remaining work transferred on closure                       | omitted (a step taken by the court on the closing date; no declaration) |
| Schedules 1–3 | Timing and action for civil, family and insolvency work | formalised |

Counts: 5 formalised, 0 partial, 0 structural, 1 omitted.

**Status.** The practice direction provides for moving work from one county
court to another when a county court closes. Since 22 April 2014 there has
been a single County Court for England and Wales (s A1 County Courts Act
1984, inserted by s 17 of the Crime and Courts Act 2013). The County Court
sits anywhere in England and Wales, at places directed by the Lord
Chancellor after consulting the Lord Chief Justice (s 3(1), (2A)). Closing a
hearing centre does not close a court, and there is no other county court to
which work could be transferred. Section 2 of the 1984 Act (county court
districts), under which para 2.1 says the recipient court is identified, was
repealed with effect from 22 April 2014. The practice direction therefore
has had no effect since 22 April 2014. The model states its rules as they
stood before that day and proves that from that day they apply to no case
(`hasEffect`, `no_effect_from_2014`).

## Source check

* [QA pdcountycourtclosures-status] Para 2.1 identifies the recipient court
  by directions "under section 2 of the County Courts Act 1984", repealed
  from 22 April 2014. The whole practice direction assumes several county
  courts; Schedule 2 deals with family proceedings, which since 22 April
  2014 are in the Family Court; and Schedule 1 item 3.1 refers to warrants
  of execution, which became warrants of control on 6 April 2014.

r 3.3(4) (orders of the court's own initiative), cited in para 2.4, is
current. Under r 3.3(5)–(6) a party affected by such an order may apply to
set it aside, vary or stay it within the period the court specifies or, if
none, not more than 7 days after service; para 2.4 gives the same 7 days
(`variation_matches_r3_3_6`).
-/

namespace CPR
namespace PDCountyCourtClosures

open Date Part02

/-- 22 April 2014: the single County Court comes into being and s 2 of the
County Courts Act 1984 is repealed. -/
def singleCountyCourtDay : Date := Date.ofYMD 2014 4 22

/-- Whether separate county courts exist on day `d`, so that one can be a
"closing court" and another a "recipient court" (para 1.2). -/
def separateCountyCourts (d : Date) : Bool := d.num < singleCountyCourtDay.num

/-- The practice direction can operate on day `d` only if there are separate
county courts to close and to receive work. -/
def hasEffect (d : Date) : Bool := separateCountyCourts d

/-- [QA pdcountycourtclosures-status] From 22 April 2014 the practice
direction has nothing to apply to. -/
theorem no_effect_from_2014 (d : Date) (h : singleCountyCourtDay.num ≤ d.num) :
    hasEffect d = false := by
  simp [hasEffect, separateCountyCourts]; omega

/-! ## The Schedules -/

/-- How far before the closure a Schedule item starts to apply. -/
inductive Lead
  | months (n : Nat)
  | weeks (n : Nat)
  deriving DecidableEq, Repr

/-- Day `d` is within the lead time before closure on day `c` (and before
the closure itself). For "months" the closure date must not be later than
the corresponding date `n` months after `d` (r 2.10). -/
def withinLead (l : Lead) (d c : Date) : Bool :=
  d.num < c.num &&
    match l with
    | .months n => decide (c.num ≤ (d.addMonths n).num)
    | .weeks n => decide (c.num ≤ d.num + 7 * n)

/-- The procedures in Schedules 1 to 3. -/
inductive Procedure
  /-- Sch 1 item 1.1: request to issue a Part 7 claim. -/
  | part7Issue
  /-- Sch 1 item 1.2: case transferred in on receipt of a defence. -/
  | defenceTransferIn
  /-- Sch 1 item 1.3: case or application to be listed after closure. -/
  | listingAfterClosure
  /-- Sch 1 item 2: request to issue a Part 8 claim (including Part 55). -/
  | part8Issue
  /-- Sch 1 items 3.1–3.4: warrants. -/
  | warrant
  /-- Sch 1 item 4: enforcement process needing a hearing. -/
  | enforcementHearing
  /-- Sch 1 item 5: consolidated orders. -/
  | consolidatedOrder
  /-- Sch 2 item 1.1: new family proceedings. -/
  | newFamily
  /-- Sch 2 item 1.2: applications in existing family proceedings. -/
  | familyApplication
  /-- Sch 3 items 1.1–1.6: insolvency work. -/
  | insolvency
  deriving DecidableEq, Repr

/-- The lead time in the Schedules. Schedule 1 item 4 and the Schedule 3
items also apply "when lists become full, whichever is the sooner"; whether
the lists are full is an input to `applies`. -/
def lead : Procedure → Lead
  | .part7Issue | .defenceTransferIn | .listingAfterClosure => .months 3
  | .part8Issue => .months 2
  | .warrant => .weeks 6
  | .enforcementHearing | .consolidatedOrder => .months 2
  | .newFamily | .familyApplication => .months 3
  | .insolvency => .months 2

/-- Whether the item allows the earlier start when lists become full. -/
def listsFullAlternative : Procedure → Bool
  | .enforcementHearing | .insolvency => true
  | _ => false

/-- Para 2.2: the Schedule item applies on day `d` to a court closing on day
`c`. -/
def applies (p : Procedure) (d c : Date) (listsFull : Bool) : Bool :=
  hasEffect d && d.num < c.num && (withinLead (lead p) d c || (listsFullAlternative p && listsFull))

/-! ## Para 2.4: applying to vary the recipient court -/

/-- Para 2.4: an application to vary the recipient court is in time if made
within 7 days of service of the transfer order. -/
abbrev variationInTime (cal : Calendar) (served applied : Date) : Prop :=
  withinDaysAfter cal 7 served applied

/-- The 7 days are a period of more than 5 days, so every day counts
(r 2.8(4)): the application is in time up to the 7th day after service. -/
theorem variation_by_day_seven (cal : Calendar) (s a : Date) :
    variationInTime cal s a ↔ s.num ≤ a.num ∧ a.num ≤ s.num + 7 := by
  unfold variationInTime
  rw [withinDaysAfter_long cal (by decide)]

/-- Para 2.4 gives the same time as r 3.3(6) gives for challenging an order
made of the court's own initiative, where the court specifies no period. -/
theorem variation_matches_r3_3_6 (cal : Calendar) (s a : Date) :
    variationInTime cal s a ↔ (⟨s, none, a⟩ : Part03.OwnInitiativeChallenge).inTime cal := by
  rw [variation_by_day_seven, Part03.ownInitiative_inTime_default cal _ rfl]

/-! ## Examples -/

abbrev ymd := Date.ofYMD

/-- For a county court closing on 30 June 2013, a Part 7 claim presented on
1 April 2013 is issued in the recipient court (3 months), but one presented
on 29 March 2013 is not; a warrant request on 20 May 2013 is within the 6
weeks, one on 18 May 2013 is not. -/
example : applies .part7Issue (ymd 2013 4 1) (ymd 2013 6 30) false = true := by decide
example : applies .part7Issue (ymd 2013 3 29) (ymd 2013 6 30) false = false := by decide
example : applies .warrant (ymd 2013 5 20) (ymd 2013 6 30) false = true := by decide
example : applies .warrant (ymd 2013 5 18) (ymd 2013 6 30) false = false := by decide

/-- A hearing centre closing on 30 June 2027 is not a closing court: nothing
in the Schedules applies. -/
example : applies .part7Issue (ymd 2027 4 1) (ymd 2027 6 30) false = false := by decide

/-- A transfer order served on 2 June 2013 could be challenged until 9 June
2013. -/
example : variationInTime Calendar.englandWales (ymd 2013 6 2) (ymd 2013 6 9) := by decide
example : ¬ variationInTime Calendar.englandWales (ymd 2013 6 2) (ymd 2013 6 10) := by decide

end PDCountyCourtClosures
end CPR
