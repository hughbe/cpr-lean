import CPR.Part02.Time
import CPR.Part23.Main

/-!
# CPR Part 84: Enforcement by Taking Control of Goods

Sources: <https://www.legislation.gov.uk/uksi/1998/3132/part/84> (up to date to
14 December 2026) and
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-84enforcement-by-taking-control-of-goods>
(page "Updated: Monday, 14 August 2023"). The legislation.gov.uk text is modelled. The rule text is
word-for-word the same on both sites; the only differences are cosmetic:

* [QA r84-7] r 84.7: legislation.gov.uk prints "at times other than those
  permitted by regulation 22(2), (3) or (4) of those Regulations-—" (stray
  hyphen before the dash); justice.gov.uk "those Regulations—". The hyphen is
  in S.I. 2014/407 as made, so it is a slip in the official text.
* [QA b3-part84] justice.gov.uk prints footnote markers run into the text
  (e.g. "Act 20071", "Schedule 125for" in r 84.13(1)); legislation.gov.uk
  has none, and has "Schedule 12 for". The r 84.18 heading reads "section 64
  of the 2007Act" (no space) on legislation.gov.uk, as in S.I. 2014/482 as
  made; justice.gov.uk "2007 Act". justice.gov.uk also prints "(a)there"
  and "(b)a party" in r 84.16(1), and its footnote to r 84.13(1) cites
  "Schedule 19, paragraph 52(1)(b) and (2)" of the Crime and Courts Act
  2013 where its footnote to r 84.2(b) cites "Schedule 9, Part 3,
  paragraph 52(1)(b) and (2)".
* [QA part84-contents-section-iv] legislation.gov.uk's contents table ends
  at the r 84.16 entry: Section IV (rr 84.17–84.20, inserted by S.I.
  2014/482 r 4) is in the body but not the table; justice.gov.uk's table
  lists Section IV and all twenty rules. S.I. 2014/482 did not amend the
  contents table, so the gap is in the official text.
* r 84.18(2) "Civil National Business Centre" (S.I. 2023/788) and "approved
  form" (S.I. 2022/783), r 84.20(2) "approved form" (S.I. 2022/783): same
  words on both sites; legislation.gov.uk marks them as substituted.

Both sites share these slips, all in S.I. 2014/407 or S.I. 2014/482 as made:
* [QA r84-2-a-r84-18] r 84.2(a) reads "“the Act” means the Tribunals Courts
  and Enforcement Act 2007" (no comma after "Tribunals"; r 84.1 and
  r 85.2(1)(a) have it). The Section IV heading ("Proceedings in relation to
  certificates under section 64 of the 2007 Act") and r 84.18 (heading and
  paragraph (1)) speak of "the 2007 Act", which Part 84 does not define;
  r 84.2(a) defines "the Act".
* [QA r84-8-3-b-r84-11-2-a] r 84.8(3)(b) reads "it is likely that goods of
  the debtor will be moved to be disposed of" (rr 84.4(3)(b), 84.6(b),
  84.7(b): "moved or otherwise disposed of"); r 84.11(2)(a) reads "and a
  explanation of why the enforcement agent has such a belief". Neither is
  modelled beyond `evidenceOfLikelyRemoval` (r 84.8).
* [QA part84-contents-r84-9] The heading of r 84.9 reads "Application for a
  warrant to enter premises – conditions to be satisfied before a warrant may
  be issued"; its contents entry reads "Application for a warrant allowing
  reasonable force to enter premises – …". Rule 84.9(1)(a) also covers a
  warrant under para 15(1) of Schedule 12, which authorises entry with no
  reference to force, so the contents entry is too narrow.
* [QA r84-14-2-b] r 84.14(2)(b) reads "the disbursements to which the
  application relate" (see `Rest.lean`).
* [QA r84-16-3] r 84.16(3) joins its five items by "or" (see `Rest.lean`).
* [QA r84-20-3] r 84.20(3) sends the copy of the complaint to "the
  applicant", where the person answering a complaint is the certificated
  person (see `Rest.lean`).

Part 84 is applied with modifications to the Court of Protection by the
Court of Protection Rules 2017 rr 24.2(f), 24.6(1) (legislation.gov.uk
annotation C1); not modelled.

## The Taking Control of Goods Regulations 2013 (S.I. 2013/1894)

Part 84 is procedural: almost every rule is the procedure for an
application whose *substance* is in Schedule 12 to the Tribunals, Courts and
Enforcement Act 2007 or the TCG Regulations. The rules cannot be read
without the periods those provisions set, so the following are modelled
(text from legislation.gov.uk, up to date to 14 December 2026):

* reg 6 (notice of enforcement): **as amended from 1 May 2026** by the
  Taking Control of Goods (Miscellaneous Amendments) Regulations 2026
  (S.I. 2026/366), the minimum period is **14 clear days** (formerly 7),
  extended to **28 clear days** if a debt advice provider asks on the
  debtor's behalf before the notice period expires (reg 6(1A)), except for
  non-eligible business debt (reg 6(1B)). Sundays, bank holidays, Good
  Friday and Christmas Day do not count (reg 6(2)); **Saturdays do**.
  The court may order a shorter period (reg 6(3)) only if satisfied that
  goods are likely to be moved or disposed of (reg 6(4)). S.I. 2026/366
  reg 1(3): nothing in it affects enforcement action taken before 1 May 2026.
* reg 9 (12 months to take control; one 12-month extension);
* reg 13 (no taking control before 6 a.m. or after 9 p.m.);
* reg 22 (entry only after 6 a.m. and before 9 p.m.);
* reg 25 (2 clear days' notice of re-entry, same day-count as reg 6(2));
* reg 47(5) (application after 28 days' failure to collect abandoned goods).

Modelling choice: a notice of enforcement given before 1 May 2026 is
"enforcement action taken prior to the coming into force" of S.I. 2026/366,
so the former 7-clear-day minimum (and no reg 6(1A) extension) applies to
it; a notice given on or after 1 May 2026 gets the amended periods.

## Rule status

| Rule | Subject | Status |
|---|---|---|
| 84.1 | Scope: Schedule 12 procedure | structural |
| 84.2 | Interpretation | structural (definitions by reference to the Act and regulations) |
| 84.3 | Where and how to make applications (Part 23; County Court; r 23.2) | formalised |
| 84.4 | Shorter notice of enforcement (reg 6(3)): without notice, evidence of likely removal | formalised (with reg 6 periods) |
| 84.5 | Extending the 12-month period (reg 9(4)): witness statement, grounds, start of extension, service, endorsement | formalised (with reg 9(1)–(4); reg 9(5)–(6) coronavirus provisions omitted) |
| 84.6 | Taking control during prohibited hours (reg 13(2)(a)) | formalised (with reg 13 hours) |
| 84.7 | Entry outside permitted hours (reg 22(5)) | formalised (with reg 22(2) hours) |
| 84.8 | Shorter notice of re-entry (reg 25(3)) | formalised (with reg 25 period) |
| 84.9 | Warrants to enter premises (Sch 12 paras 15(1), 20(2), 21(2)) | structural (the conditions are in Sch 12 para 15(2) and reg 28(2), not modelled) |
| 84.10 | Warrant for reasonable force re goods on the highway (Sch 12 para 31(1)) | structural (conditions in reg 29(2)) |
| 84.11 | Sale otherwise than by public auction: other creditors, 4 days' notice | formalised |
| 84.12 | Disposal of abandoned goods (reg 47(5)) | formalised (with reg 47(5) 28 days) |
| 84.13 | Debtor's remedy under Sch 12 para 66 | formalised |
| 84.14 | Exceptional disbursements (Fees Regulations reg 10) | formalised |
| 84.15 | Co-owner's share of proceeds (Fees Regulations reg 15); Table 1 | formalised |
| 84.16 | Assessment of fees and disbursements (Fees Regulations reg 16) | formalised |
| 84.17 | Interpretation for Section IV | structural |
| 84.18 | Application for a certificate under s 64 of the 2007 Act | formalised (PD 84 document lists modelled in `CPR/PD/PD84.lean`) |
| 84.19 | Replacement and surrender of certificates: issuing hearing centre | formalised |
| 84.20 | Complaints as to fitness: 14 days, costs | formalised |

Counts: 15 formalised (84.3–84.8, 84.11–84.16, 84.18–84.20), 0 partial,
5 structural (84.1, 84.2, 84.9, 84.10, 84.17), 0 omitted.

Files: this file covers rr 84.1–84.8; rr 84.9–84.20 are in
`CPR/Part84/Rest.lean`, which imports it.

Time: periods in the CPR themselves (r 84.11(2)(b) "not less than 4 days",
r 84.18(5) "at least 7 days", r 84.20(3) "at least 14 days") are counted by
r 2.8 using `CPR.Part02.Time`. Periods in the TCG Regulations are counted
by those Regulations (Sundays, bank holidays, Good Friday and Christmas Day
excluded; Saturdays counted), using `tcgClearDays` below.
-/

namespace CPR
namespace Part84

open Date Part02 Calendar

/-! ## r 84.1–84.2: scope and interpretation -/

/-- The persons Part 84 defines by reference to Schedule 12 (r 84.2(c)–(f)). -/
inductive Person
  /-- r 84.2(c): Sch 12 para 1(6). -/
  | creditor
  /-- r 84.2(e): Sch 12 para 1(5). -/
  | debtor
  /-- r 84.2(d): Sch 12 para 3(1). -/
  | coOwner
  /-- r 84.2(f): Sch 12 para 2(1). -/
  | enforcementAgent
  deriving DecidableEq, Repr

/-- The instruments through which the Schedule 12 procedure may be used
(r 84.2(i); s 62(4) of the Act). -/
inductive Instrument
  | writOfControl
  | warrantOfControl
  /-- Any other writ or warrant conferring power to use the Schedule 12
  procedure (r 84.5(3)(b)). -/
  | otherWritOrWarrant
  /-- A power conferred directly by an enactment. -/
  | enactment
  deriving DecidableEq, Repr

/-- r 84.5(3)(b): the court endorses a note of an extension on the
instrument only where there is a writ or warrant to endorse. -/
def Instrument.endorsable : Instrument → Bool
  | .enactment => false
  | _ => true

/-! ## r 84.3: where and how to make applications

(2): by Part 23, as modified by Part 84. (3): with no pre-existing
proceedings, to the County Court. (4): with pre-existing proceedings, to the
High Court or the County Court in accordance with r 23.2. -/

/-- r 84.3(3)–(4): may an application under Part 84 be made to court `c`?

Modelling choice: "pre-existing proceedings" is `Part23.Venue.claimStarted`,
and "the County Court" is satisfied by any County Court hearing centre. -/
def mayApplyAt (v : Part23.Venue) (c : Part23.Court) : Bool :=
  if v.claimStarted then Part23.mayApplyAt v c else c.isCountyCourtHearingCentre

/-- r 84.3(3): with no pre-existing proceedings, an application can never
be made to a court other than the County Court. -/
theorem no_proceedings_county_court_only (v : Part23.Venue) (c : Part23.Court)
    (hs : v.claimStarted = false) (hc : c.isCountyCourtHearingCentre = false) :
    mayApplyAt v c = false := by
  simp [mayApplyAt, hs, hc]

/-- r 84.3(4): with pre-existing proceedings the court is chosen exactly as
under r 23.2. -/
theorem existing_proceedings_rule_23_2 (v : Part23.Venue) (c : Part23.Court)
    (hs : v.claimStarted = true) : mayApplyAt v c = Part23.mayApplyAt v c := by
  simp [mayApplyAt, hs]

/-- r 84.3(4) with r 23.2(6): once enforcement proceedings have begun in a
court (and nothing provides otherwise), the application goes there. -/
theorem existing_proceedings_enforcement_court (v : Part23.Venue) (e c : Part23.Court)
    (hs : v.claimStarted = true) (he : v.enforcementAt = some e)
    (ho : v.enactmentRuleOrPDOtherwise = false) :
    mayApplyAt v c = true ↔ c = e := by
  simp [mayApplyAt, Part23.mayApplyAt, hs, he, ho]

/-! ## Counting clear days under the TCG Regulations

Regs 6(2) and 25(2): where the period includes a Sunday, bank holiday,
Good Friday or Christmas Day, that day does not count. Unlike r 2.8(4),
Saturdays count, and the exclusion applies whatever the length of the
period. -/

/-- Whether day `d` counts towards a TCG Regulations notice period: not a
Sunday, bank holiday, Good Friday or Christmas Day. -/
def tcgCounts (cal : Calendar) (d : Date) : Bool :=
  !(d.weekday == .sunday || cal.isBankHoliday d || isGoodFriday d || isChristmasDay d)

/-- The counting days strictly between `a` and `b` (clear days). -/
def tcgClearDays (cal : Calendar) (a b : Date) : Nat :=
  Part23.countFrom (tcgCounts cal) a.succ (b.num - a.num - 1)

/-- Notice given on day `noticeDay` is "not less than `n` clear days before" an
act done on day `act` (regs 6(1), 25(1)). -/
abbrev clearDaysBefore (cal : Calendar) (n : Nat) (noticeDay act : Date) : Prop :=
  noticeDay.num < act.num ∧ n ≤ tcgClearDays cal noticeDay act

/-- The earliest day on which the act may be done after notice given on
`noticeDay` (`n ≥ 1`): the day after the `n`-th counting day. -/
def earliestActDay (cal : Calendar) (n : Nat) (noticeDay : Date) : Option Date :=
  (findAfter (tcgCounts cal) noticeDay (n - 1) defaultFuel).map Date.succ

theorem countFrom_le (p : Date → Bool) (x : Date) (m : Nat) :
    Part23.countFrom p x m ≤ m := by
  unfold Part23.countFrom
  exact Nat.le_trans (List.length_filter_le _ _) (by simp)

/-- However the days fall, `n` clear days need at least `n` whole days
between notice and act. -/
theorem clearDaysBefore_gap (cal : Calendar) (n : Nat) (g a : Date)
    (h : clearDaysBefore cal n g a) : g.num + n + 1 ≤ a.num := by
  obtain ⟨h1, h2⟩ := h
  have := countFrom_le (tcgCounts cal) g.succ (a.num - g.num - 1)
  unfold tcgClearDays at h2
  omega

/-- Notice given earlier than a notice that is in time is also in time. -/
theorem clearDaysBefore_of_earlier (cal : Calendar) (n : Nat) (g g' a : Date)
    (h : clearDaysBefore cal n g a) (hle : g'.num ≤ g.num) :
    clearDaysBefore cal n g' a := by
  obtain ⟨h1, h2⟩ := h
  refine ⟨by omega, ?_⟩
  unfold tcgClearDays at h2 ⊢
  have hk : a.num - g'.num - 1 = (g.num - g'.num) + (a.num - g.num - 1) := by omega
  have hs : g'.succ + (g.num - g'.num) = g.succ := by
    show (⟨g'.num + 1 + (g.num - g'.num)⟩ : Date) = ⟨g.num + 1⟩
    exact congrArg Date.mk (by omega)
  rw [hk, Part23.countFrom_add, hs]
  omega

/-- A longer period of notice implies any shorter one. -/
theorem clearDaysBefore_mono (cal : Calendar) {m n : Nat} (hmn : m ≤ n) (g a : Date)
    (h : clearDaysBefore cal n g a) : clearDaysBefore cal m g a :=
  ⟨h.1, Nat.le_trans hmn h.2⟩

/-! ## r 84.4 with reg 6: notice of enforcement -/

/-- The day S.I. 2026/366 came into force (14 clear days; reg 6(1A)). -/
def tcgAmendment2026 : Date := Date.ofYMD 2026 5 1

/-- A notice of enforcement and the facts its minimum period turns on. -/
structure NoticeOfEnforcement where
  givenOn : Date
  /-- reg 6(1A): a debt advice provider asked, on the debtor's behalf and
  before the notice period indicated in the notice expired, for the period
  to be extended. -/
  debtAdviceRequest : Bool
  /-- reg 6(1B): the debt is non-eligible business debt. -/
  nonEligibleBusinessDebt : Bool
  /-- reg 6(3): a shorter period the court has ordered on a r 84.4
  application. -/
  shorterPeriodOrdered : Option Nat
  deriving Repr

/-- reg 6(1)–(1B): the minimum number of clear days of notice, absent a
court order. -/
def NoticeOfEnforcement.standardMinimum (n : NoticeOfEnforcement) : Nat :=
  if n.givenOn.num < tcgAmendment2026.num then 7
  else if n.debtAdviceRequest && !n.nonEligibleBusinessDebt then 28
  else 14

/-- reg 6(3): the minimum period actually applying. -/
def NoticeOfEnforcement.minimum (n : NoticeOfEnforcement) : Nat :=
  n.shorterPeriodOrdered.getD n.standardMinimum

/-- reg 6(3): an order may only specify a *shorter* period. -/
def NoticeOfEnforcement.orderValid (n : NoticeOfEnforcement) : Bool :=
  match n.shorterPeriodOrdered with
  | none => true
  | some k => decide (k < n.standardMinimum)

/-- reg 6(1): goods may be taken into control on day `d` as far as the
notice period goes. -/
abbrev NoticeOfEnforcement.periodElapsed (cal : Calendar) (n : NoticeOfEnforcement)
    (d : Date) : Prop :=
  clearDaysBefore cal n.minimum n.givenOn d

/-- A notice given on or after 1 May 2026, with no shortening order, means
no taking control until at least 15 days after the notice. -/
theorem post2026_at_least_15_days (cal : Calendar) (n : NoticeOfEnforcement) (d : Date)
    (hdate : tcgAmendment2026.num ≤ n.givenOn.num) (hno : n.shorterPeriodOrdered = none)
    (h : n.periodElapsed cal d) : n.givenOn.num + 15 ≤ d.num := by
  have hg := clearDaysBefore_gap cal _ _ _ h
  have : 14 ≤ n.minimum := by
    simp only [NoticeOfEnforcement.minimum, hno, Option.getD_none,
      NoticeOfEnforcement.standardMinimum, Nat.not_lt.mpr hdate, ite_false]
    split <;> omega
  omega

/-- reg 6(1A): with a debt advice request (and not business debt), at least
29 days must pass. -/
theorem debt_advice_at_least_29_days (cal : Calendar) (n : NoticeOfEnforcement) (d : Date)
    (hdate : tcgAmendment2026.num ≤ n.givenOn.num) (hno : n.shorterPeriodOrdered = none)
    (ha : n.debtAdviceRequest = true) (hb : n.nonEligibleBusinessDebt = false)
    (h : n.periodElapsed cal d) : n.givenOn.num + 29 ≤ d.num := by
  have hg := clearDaysBefore_gap cal _ _ _ h
  have : n.minimum = 28 := by
    simp [NoticeOfEnforcement.minimum, hno, NoticeOfEnforcement.standardMinimum,
      Nat.not_lt.mpr hdate, ha, hb]
  omega

/-- A valid shortening order never lengthens the period: anything in time
without the order is in time with it. -/
theorem shortening_order_only_helps (cal : Calendar) (n : NoticeOfEnforcement) (d : Date)
    (hv : n.orderValid = true)
    (h : clearDaysBefore cal n.standardMinimum n.givenOn d) : n.periodElapsed cal d := by
  apply clearDaysBefore_mono cal _ _ _ h
  unfold NoticeOfEnforcement.minimum
  unfold NoticeOfEnforcement.orderValid at hv
  cases hk : n.shorterPeriodOrdered with
  | none => simp
  | some k => rw [hk] at hv; simp at hv; simp; omega

/-! ## rr 84.4, 84.6, 84.7, 84.8: urgent applications

Each may be made without notice and must be accompanied by evidence that,
without the order, the debtor's goods are likely to be "moved or otherwise
disposed of, in order to avoid the enforcement agent taking control of the
goods" (rr 84.4(3)(b), 84.6(b), 84.7(b)). r 84.8(3)(b) has different words:
"moved to be disposed of, in order to avoid the enforcement agent inspecting
or removing the goods".

[QA r84-8-3-b-r84-11-2-a] Modelling choice: one field,
`evidenceOfLikelyRemoval`, stands for the
evidence each rule requires; the narrower wording of r 84.8(3)(b) ("moved to
be disposed of", against reg 25(4)'s "moved to premises other than relevant
premises, or otherwise disposed of") is not modelled separately. -/

/-- The four orders sought by an urgent application. -/
inductive UrgentKind
  /-- r 84.4, reg 6(3): shorter notice of enforcement. -/
  | shorterNotice
  /-- r 84.6, reg 13(2)(a): taking control during prohibited hours. -/
  | prohibitedHours
  /-- r 84.7, reg 22(5): entering, re-entering or remaining outside
  permitted hours. -/
  | outOfHoursEntry
  /-- r 84.8, reg 25(3): shorter notice of intention to re-enter. -/
  | shorterReentryNotice
  deriving DecidableEq, Repr

/-- rr 84.6 and 84.7 (and regs 13(2)(a), 22(5)) are applications "by the
enforcement agent"; rr 84.4(2) and 84.8(2) let "the person" seeking the
order apply. -/
def UrgentKind.agentOnly : UrgentKind → Bool
  | .prohibitedHours | .outOfHoursEntry => true
  | _ => false

/-- regs 6(4) and 25(4): the court may only shorten notice if satisfied that
goods are likely to be moved or disposed of. -/
def UrgentKind.courtMustBeSatisfied : UrgentKind → Bool
  | .shorterNotice | .shorterReentryNotice => true
  | _ => false

structure UrgentApplication where
  kind : UrgentKind
  applicantIsEnforcementAgent : Bool
  /-- Whether notice was given to the debtor (irrelevant: rr 84.4(3)(a),
  84.6(a), 84.7(a), 84.8(3)(a) allow without notice). -/
  onNotice : Bool
  /-- Evidence of likely removal or disposal accompanies the application. -/
  evidenceOfLikelyRemoval : Bool
  deriving Repr

/-- The application is properly made. -/
abbrev UrgentApplication.properlyMade (a : UrgentApplication) : Prop :=
  a.evidenceOfLikelyRemoval = true ∧ (a.kind.agentOnly = true → a.applicantIsEnforcementAgent = true)

/-- The court has power to make the order sought. -/
abbrev UrgentApplication.courtMayOrder (a : UrgentApplication) (satisfiedLikelyRemoval : Bool) :
    Prop :=
  a.properlyMade ∧ (a.kind.courtMustBeSatisfied = true → satisfiedLikelyRemoval = true)

/-- An urgent application without the evidence of likely removal can never
succeed. -/
theorem no_evidence_no_order (a : UrgentApplication) (s : Bool)
    (h : a.evidenceOfLikelyRemoval = false) : ¬ a.courtMayOrder s := by
  rintro ⟨⟨he, _⟩, _⟩; simp_all

/-- Giving notice or not makes no difference to whether the application is
properly made. -/
theorem without_notice_permitted (a : UrgentApplication) :
    a.properlyMade ↔ ({ a with onNotice := false } : UrgentApplication).properlyMade :=
  Iff.rfl

/-- A creditor cannot obtain an order for out-of-hours entry (r 84.7, reg 22(5)). -/
theorem out_of_hours_agent_only (a : UrgentApplication) (s : Bool)
    (hk : a.kind = .outOfHoursEntry) (ha : a.applicantIsEnforcementAgent = false) :
    ¬ a.courtMayOrder s := by
  rintro ⟨⟨_, h⟩, _⟩; simp_all [UrgentKind.agentOnly]

/-! ### regs 13 and 22: hours

Times are minutes after midnight. -/

/-- reg 13(1): taking control is prohibited before 6 a.m. or after 9 p.m.

Modelling choice: times are to the minute, so 6.00 a.m. and 9.00 p.m.
themselves are not prohibited. -/
def prohibitedForControl (minute : Nat) : Bool := minute < 6 * 60 || 21 * 60 < minute

/-- reg 13(2): when the prohibition does not apply. -/
structure HoursExceptions where
  /-- (a) the court has ordered otherwise on a r 84.6 application. -/
  courtOrder : Bool
  /-- (b) business premises open for business at the time. -/
  businessOpen : Bool
  /-- (c) continuing a taking of control begun in permitted hours,
  reasonably necessarily and for a reasonable time. -/
  continuing : Bool

/-- regs 13(1)–(2): may control be taken at `minute`? -/
def mayTakeControlAt (minute : Nat) (x : HoursExceptions) : Bool :=
  !prohibitedForControl minute || x.courtOrder || x.businessOpen || x.continuing

/-- reg 22(2): entry only *after* 6 a.m. and *before* 9 p.m. -/
def permittedForEntry (minute : Nat) : Bool := 6 * 60 < minute && minute < 21 * 60

/-- When a r 84.6 order is needed: control at a prohibited time with no
other exception. -/
theorem order_needed_for_night_control (m : Nat) (x : HoursExceptions)
    (hp : prohibitedForControl m = true) (hb : x.businessOpen = false)
    (hc : x.continuing = false) :
    mayTakeControlAt m x = x.courtOrder := by
  simp [mayTakeControlAt, hp, hb, hc]

/-- The two regulations differ at the boundary: at exactly 9.00 p.m. taking
control is not prohibited by reg 13(1), but entry is not permitted by
reg 22(2). -/
example : prohibitedForControl (21 * 60) = false ∧ permittedForEntry (21 * 60) = false := by
  decide

/-! ## r 84.5 with reg 9: the 12-month period and its extension -/

/-- The last day of a period of `n` months *beginning with* `start`: the day
before the corresponding date `n` months later.

Modelling choice: where there is no corresponding date (a period beginning
29 February), the period ends on the last day of the later month
(*Dodds v Walker* [1981] 1 WLR 1027), i.e. on `start.addMonths n` itself. -/
def lastDayOfMonthsBeginning (start : Date) (n : Nat) : Date :=
  let c := start.addMonths n
  if c.day == start.day then c.pred else c

/-- The reg 9 window for taking control. -/
structure ControlWindow where
  /-- reg 9(1): the date of notice of enforcement. -/
  noticeDate : Date
  /-- reg 9(2): the date the debtor breached a repayment arrangement made
  after notice, if any; the 12 months then begin with that date. -/
  arrangementBreach : Option Date
  deriving Repr

def ControlWindow.start (w : ControlWindow) : Date := w.arrangementBreach.getD w.noticeDate

/-- reg 9(1): the last day of the 12-month period. -/
def ControlWindow.expiry (w : ControlWindow) : Date := lastDayOfMonthsBeginning w.start 12

/-- Who may apply under reg 9(4)(a). -/
inductive ExtensionApplicant
  | enforcementAgent | creditor | other
  deriving DecidableEq, Repr

/-- An application under reg 9(4) and r 84.5. -/
structure ExtensionApplication where
  applicant : ExtensionApplicant
  madeOn : Date
  /-- Number of earlier reg 9(4) applications to extend the same period. -/
  previousApplications : Nat
  /-- r 84.5(1)(a): witness statement that no previous application has
  been made. -/
  witnessStatement : Bool
  /-- r 84.5(1)(b): the applicant's grounds for not taking control within
  the reg 9(1) period. -/
  groundsGiven : Bool
  /-- reg 9(4)(c): the court is satisfied the applicant has reasonable
  grounds for not having taken control. -/
  courtSatisfied : Bool
  deriving Repr

/-- r 84.5(1): the application is properly made.

Modelling choice: the r 84.5(1)(a) witness statement can only truthfully
be made if there has been no previous application, so a statement made
despite a previous application does not count. -/
abbrev ExtensionApplication.properlyMade (a : ExtensionApplication) : Prop :=
  a.witnessStatement = true ∧ a.previousApplications = 0 ∧ a.groundsGiven = true

/-- reg 9(4) with r 84.5(1): the court may extend the period. -/
abbrev ExtensionApplication.courtMayExtend (a : ExtensionApplication) : Prop :=
  a.applicant ≠ .other ∧ a.properlyMade ∧ a.courtSatisfied = true

/-- reg 9(4)(b): the period can be extended on one occasion only; a second
application can never succeed. -/
theorem second_extension_impossible (a : ExtensionApplication)
    (h : 0 < a.previousApplications) : ¬ a.courtMayExtend := by
  rintro ⟨_, ⟨_, h0, _⟩, _⟩; omega

/-- The court's extension order: "such later day" for the start, if any. -/
structure ExtensionOrder where
  laterStart : Option Date
  deriving Repr

/-- r 84.5(2): the first day of the extension.

If the application was made before the reg 9(1) period expired, the
extension starts on the day after expiry or on any later day the court
orders. Modelling choice: (i) "before the expiry" includes the last day of
the period; (ii) a "later day" that is not in fact later is ignored;
(iii) for an application made after expiry r 84.5(2) is silent, so the
extension starts only on a day the court specifies (`none` if it
specifies none). -/
def extensionStart (w : ControlWindow) (a : ExtensionApplication) (o : ExtensionOrder) :
    Option Date :=
  if a.madeOn.num ≤ w.expiry.num then
    match o.laterStart with
    | some d => if w.expiry.succ.num ≤ d.num then some d else some w.expiry.succ
    | none => some w.expiry.succ
  else o.laterStart

/-- reg 9(3): the extension is by 12 months. -/
def extensionEnd (s : Date) : Date := lastDayOfMonthsBeginning s 12

/-- Is day `d` within the extension starting on `s` (if any)? -/
def inExtension : Option Date → Date → Bool
  | none, _ => false
  | some s, d => decide (s.num ≤ d.num ∧ d.num ≤ (extensionEnd s).num)

/-- regs 9(1), 9(3) and r 84.5(2): may the agent take control on day `d`
as far as the 12-month limit goes? `ext` is the start of any extension.
reg 9(1) bars taking control only "after the expiry" of the period, so the
window is every day from the date of notice of enforcement to the expiry
(where reg 9(2) applies, the expiry is measured from the breach, but days
between the notice and the breach are not excluded by reg 9). -/
abbrev mayTakeControlOn (w : ControlWindow) (ext : Option Date) (d : Date) : Prop :=
  (w.noticeDate.num ≤ d.num ∧ d.num ≤ w.expiry.num) ∨ inExtension ext d = true

/-- r 84.5(2): an extension sought in time, with no later start ordered,
leaves no gap: every day from the date of notice of enforcement to the end
of the extension is a day on which control may be taken. -/
theorem in_time_extension_no_gap (w : ControlWindow) (a : ExtensionApplication)
    (o : ExtensionOrder) (d : Date)
    (hin : a.madeOn.num ≤ w.expiry.num) (hno : o.laterStart = none)
    (h1 : w.noticeDate.num ≤ d.num) (h2 : d.num ≤ (extensionEnd w.expiry.succ).num) :
    mayTakeControlOn w (extensionStart w a o) d := by
  have hs : extensionStart w a o = some w.expiry.succ := by
    simp [extensionStart, hin, hno]
  rw [hs]
  by_cases hd : d.num ≤ w.expiry.num
  · exact Or.inl ⟨h1, hd⟩
  · right
    have he : w.expiry.succ.num = w.expiry.num + 1 := rfl
    have hlo : w.expiry.succ.num ≤ d.num := by omega
    simp only [inExtension, decide_eq_true_eq]
    exact ⟨hlo, h2⟩

/-- r 84.5(2): the extension never begins before the original period has
expired. -/
theorem extension_starts_after_expiry (w : ControlWindow) (a : ExtensionApplication)
    (o : ExtensionOrder) (s : Date) (hin : a.madeOn.num ≤ w.expiry.num)
    (h : extensionStart w a o = some s) : w.expiry.num < s.num := by
  have : w.expiry.succ.num = w.expiry.num + 1 := rfl
  simp only [extensionStart, hin, ite_true] at h
  cases hl : o.laterStart with
  | none => rw [hl] at h; simp at h; subst h; omega
  | some d =>
    rw [hl] at h
    simp only at h
    split at h <;> simp at h <;> subst h <;> omega

/-- r 84.5(3): what must follow an extension order. -/
structure ExtensionFollowUp where
  /-- (a) copy served on the debtor. -/
  servedOnDebtor : Bool
  /-- (a) copy served on the creditor, enforcement agent or enforcement
  officer, as appropriate. -/
  servedOnOthers : Bool
  /-- (b) the court's note of the extension on the writ or warrant. -/
  endorsed : Bool

def ExtensionFollowUp.complete (i : Instrument) (f : ExtensionFollowUp) : Bool :=
  f.servedOnDebtor && f.servedOnOthers && (!i.endorsable || f.endorsed)

/-- Where the power comes directly from an enactment there is nothing to
endorse. -/
theorem enactment_no_endorsement (f : ExtensionFollowUp) :
    ExtensionFollowUp.complete .enactment f = (f.servedOnDebtor && f.servedOnOthers) := by
  simp [ExtensionFollowUp.complete, Instrument.endorsable]

/-! ## r 84.8 with reg 25: notice of re-entry -/

/-- reg 25(1): the minimum notice of intention to re-enter, in clear days. -/
def reentryNoticeDays : Nat := 2

/-- regs 25(1)–(3): may premises be re-entered on day `d`, notice having
been given on `noticeDay`, with `shorter` the period the court ordered on a
r 84.8 application, if any? -/
abbrev mayReenterOn (cal : Calendar) (noticeDay : Date) (shorter : Option Nat) (d : Date) : Prop :=
  clearDaysBefore cal (shorter.getD reentryNoticeDays) noticeDay d

/-! ## Dated examples -/

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- Notice of enforcement given Monday 7 December 2026 (after the 2026
amendment): 14 clear days, Sundays 13 and 20 December not counting, run
8–23 December; control may first be taken on Thursday 24 December. -/
def dec2026 : NoticeOfEnforcement := ⟨ymd 2026 12 7, false, false, none⟩

example : dec2026.minimum = 14 := by decide
example : earliestActDay ew 14 (ymd 2026 12 7) = some (ymd 2026 12 24) := by decide
example : dec2026.periodElapsed ew (ymd 2026 12 24) := by decide
example : ¬ dec2026.periodElapsed ew (ymd 2026 12 23) := by decide

/-- The same notice with a debt adviser's reg 6(1A) request: 28 clear days.
Sundays 13, 20 and 27 December and 3 and 10 January, Christmas Day, the
bank holiday on Monday 28 December and New Year's Day do not count.
Saturday 26 December 2026 counts: Monday 28 December was appointed "in place
of" it under s 1(2) of the Banking and Financial Dealings Act 1971
(proclamation of 9 July 2025). The 28th counting day is Tuesday 12 January
and control may first be taken on Wednesday 13 January 2027. -/
def dec2026Advice : NoticeOfEnforcement := ⟨ymd 2026 12 7, true, false, none⟩

example : dec2026Advice.minimum = 28 := by decide
example : earliestActDay ew 28 (ymd 2026 12 7) = some (ymd 2027 1 13) := by decide
example : dec2026Advice.periodElapsed ew (ymd 2027 1 13) := by decide
example : ¬ dec2026Advice.periodElapsed ew (ymd 2027 1 12) := by decide

/-- Non-eligible business debt: no extension (reg 6(1B)). -/
example : ({ dec2026Advice with nonEligibleBusinessDebt := true } : NoticeOfEnforcement).minimum
    = 14 := by decide

/-- Notice given Thursday 2 April 2026, before the amendment: 7 clear days.
Good Friday, Easter Sunday, Easter Monday and Sunday 12 April do not count,
but both Saturdays do, so control may first be taken on Tuesday 14 April. -/
def easter2026 : NoticeOfEnforcement := ⟨ymd 2026 4 2, true, false, none⟩

example : easter2026.minimum = 7 := by decide
example : easter2026.periodElapsed ew (ymd 2026 4 14) := by decide
example : ¬ easter2026.periodElapsed ew (ymd 2026 4 13) := by decide

/-- A r 84.4 order shortening notice to 2 clear days. -/
example : ({ dec2026 with shorterPeriodOrdered := some 2 } : NoticeOfEnforcement).orderValid
    = true := by decide
example : ({ dec2026 with shorterPeriodOrdered := some 2 } : NoticeOfEnforcement).periodElapsed
    ew (ymd 2026 12 10) := by decide

/-- reg 25: notice of re-entry given Friday 18 December 2026; Saturday 19
counts, Sunday 20 does not, so re-entry may be on Tuesday 22 December. -/
example : mayReenterOn ew (ymd 2026 12 18) none (ymd 2026 12 22) := by decide
example : ¬ mayReenterOn ew (ymd 2026 12 18) none (ymd 2026 12 21) := by decide

/-- reg 9: notice of enforcement Tuesday 15 December 2026; the 12 months
run to 14 December 2027. An application made on 1 December 2027 and granted
gives an extension from 15 December 2027 to 14 December 2028. -/
def window2026 : ControlWindow := ⟨ymd 2026 12 15, none⟩
def extApp : ExtensionApplication := ⟨.creditor, ymd 2027 12 1, 0, true, true, true⟩

example : window2026.expiry = ymd 2027 12 14 := by decide
example : extApp.courtMayExtend := by decide
example : extensionStart window2026 extApp ⟨none⟩ = some (ymd 2027 12 15) := by decide
example : extensionEnd (ymd 2027 12 15) = ymd 2028 12 14 := by decide
example : mayTakeControlOn window2026 (some (ymd 2027 12 15)) (ymd 2028 6 1) := by decide
example : ¬ mayTakeControlOn window2026 (some (ymd 2027 12 15)) (ymd 2028 12 15) := by decide

/-- A repayment arrangement breached on 3 March 2027 restarts the 12 months
(reg 9(2)): they run to 2 March 2028. -/
example : ({ window2026 with arrangementBreach := some (ymd 2027 3 3) } : ControlWindow).expiry
    = ymd 2028 3 2 := by decide

/-- A period beginning 29 February 2028 ends on 28 February 2029 (no
corresponding date). -/
example : lastDayOfMonthsBeginning (ymd 2028 2 29) 12 = ymd 2029 2 28 := by decide

/-- A second application (the creditor having applied before) fails. -/
example : ¬ ({ extApp with previousApplications := 1 } : ExtensionApplication).courtMayExtend := by
  decide

end Part84
end CPR
