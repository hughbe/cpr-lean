import CPR.Part08.Main

/-!
# CPR Part 55, Section III: interim possession orders (rr 55.20–55.28)

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/55>
(the definitive text, up to date to 12 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part55>
(page "Updated: Sunday, 1 October 2023"). The status table for the whole of
Part 55 is in `CPR/Part55/Main.lean`; this file type-checks on its own.

An interim possession order (IPO) is a fast remedy against trespassers in
premises (s 12 Criminal Law Act 1977). The timetable:

1. claim and IPO application made within 28 days of the date the claimant
   first knew, or ought reasonably to have known, of the occupation (r 55.21);
2. hearing of the application not less than 3 days after issue (r 55.22(6));
3. claim form, application and evidence served within 24 hours of issue
   (r 55.23);
4. the IPO served within 48 hours after sealing (r 55.26), and the defendant
   must leave within 24 hours of service (r 55.25(3));
5. the claim heard not less than 7 days after the IPO is made (r 55.25(4)),
   when the IPO expires (r 55.27(2)).

r 55.20(3): limits stated in hours are not subject to r 2.8(4) (they run
continuously through weekends and holidays). Limits stated in days follow
r 2.8 as usual, so the 3-day limit in r 55.22(6) skips weekends and bank
holidays.
-/

namespace CPR
namespace Part55
namespace IPO

open Date Part02 Part06

/-! ## r 55.20: hours -/

/-- Minutes since the epoch (as `Part08.minutesOf`). -/
abbrev minutes (t : Instant) : Nat := Part08.minutesOf t

/-- "Within `n` hours of/after `start`", measured as elapsed time
(r 55.20(3): r 2.8(4) does not apply). -/
abbrev withinHoursAfter (n : Nat) (start t : Instant) : Prop :=
  minutes start ≤ minutes t ∧ minutes t ≤ minutes start + n * 60

/-- r 55.20(2): the labels used in Section III. Structural. -/
inductive Term
  /-- (a) Interim Possession Order. -/
  | ipo
  /-- (b) "premises" as in s 12 Criminal Law Act 1977. -/
  | premises
  deriving DecidableEq, Repr

/-! ## r 55.21: conditions for an IPO application -/

structure Application where
  /-- (1)(a) the only claim is a possession claim against trespassers for the
  recovery of premises. -/
  onlyTrespasserClaimForPremises : Bool
  /-- (1)(b)(i) the claimant has an immediate right to possession... -/
  immediateRight : Bool
  /-- (1)(b)(ii) ...and has had it throughout the alleged unlawful occupation. -/
  rightThroughout : Bool
  /-- The date the claimant first knew that a defendant was in occupation. -/
  firstKnew : Date
  /-- The date the claimant ought reasonably to have known. -/
  oughtToHaveKnown : Date
  /-- The date the claim is made. -/
  claimMade : Date
  /-- (2) the defendant entered or remained with the consent of a person
  who, when consent was given, had an immediate right to possession. -/
  consentOfPersonWithRight : Bool
  deriving Repr

/-- The date from which the 28 days run.

Modelling choice: "the date on which the claimant first knew, or ought
reasonably to have known" is the earlier of the two dates. -/
def Application.trigger (a : Application) : Date :=
  if a.firstKnew.num ≤ a.oughtToHaveKnown.num then a.firstKnew else a.oughtToHaveKnown

/-- r 55.21(1)(c): the claim is made within 28 days of the trigger date.

Modelling choice: "within 28 days of" is read as "within 28 days after"
(r 2.8 clear days), so the claim may be made on the trigger date itself and
up to the 28th day after it. -/
abbrev Application.inTime (cal : Calendar) (a : Application) : Prop :=
  withinDaysAfter cal 28 a.trigger a.claimMade

/-- r 55.21(1): the conditions. -/
abbrev Application.conditions (cal : Calendar) (a : Application) : Prop :=
  a.onlyTrespasserClaimForPremises = true ∧ a.immediateRight = true ∧
    a.rightThroughout = true ∧ a.inTime cal

/-- r 55.21(1)–(2): an IPO application may be made. -/
abbrev Application.mayApply (cal : Calendar) (a : Application) : Prop :=
  a.conditions cal ∧ a.consentOfPersonWithRight = false

theorem Application.inTime_iff (cal : Calendar) (a : Application) :
    a.inTime cal ↔ a.trigger.num ≤ a.claimMade.num ∧ a.claimMade.num ≤ a.trigger.num + 28 := by
  rw [Application.inTime, withinDaysAfter_long cal (by decide)]

/-- r 55.21(1)(c): a claimant who waits more than 28 days after it ought to
have known of the occupation cannot apply, whenever it actually found out. -/
theorem late_after_constructive_knowledge (cal : Calendar) (a : Application)
    (h : a.oughtToHaveKnown.num + 28 < a.claimMade.num) : ¬ a.mayApply cal := by
  rintro ⟨⟨-, -, -, hi⟩, -⟩
  rw [Application.inTime_iff] at hi
  unfold Application.trigger at hi
  split at hi <;> omega

/-- r 55.21(2): no IPO against someone let in by a person then entitled to
immediate possession (e.g. a former licensee). -/
theorem no_ipo_against_consensual_entrant (cal : Calendar) (a : Application)
    (h : a.consentOfPersonWithRight = true) : ¬ a.mayApply cal := by
  rintro ⟨-, h'⟩; simp_all

/-- r 55.21(1)(b)(ii): a claimant who acquired its right part-way through
the occupation cannot apply. -/
theorem needs_right_throughout (cal : Calendar) (a : Application)
    (h : a.rightThroughout = false) : ¬ a.mayApply cal := by
  rintro ⟨⟨-, -, h', -⟩, -⟩; simp_all

/-- Squatters discovered Monday 2 March 2026 (and not discoverable earlier):
the claim must be made by Monday 30 March 2026. -/
def squat (made : Date) : Application :=
  ⟨true, true, true, Date.ofYMD 2026 3 2, Date.ofYMD 2026 3 2, made, false⟩

example : (squat (Date.ofYMD 2026 3 30)).mayApply Calendar.englandWales ∧
    ¬ (squat (Date.ofYMD 2026 3 31)).mayApply Calendar.englandWales := by decide

/-- If the owner should have noticed on 20 February 2026 but only found out on
2 March, the deadline is 20 March 2026. -/
example : ¬ ({ squat (Date.ofYMD 2026 3 21) with oughtToHaveKnown := Date.ofYMD 2026 2 20 }
      : Application).mayApply Calendar.englandWales ∧
    ({ squat (Date.ofYMD 2026 3 20) with oughtToHaveKnown := Date.ofYMD 2026 2 20 }
      : Application).mayApply Calendar.englandWales := by decide

/-! ## r 55.22: the application -/

/-- r 55.22(1): rr 55.3(1) and (4) apply (County Court hearing centres; persons
unknown). r 55.22(2): forms in PD 55A. Structural. -/
abbrev rules55_3_1_and_4Apply : Prop := True

/-- r 55.22(3)–(4): what the claimant files with the claim form. -/
structure Filing where
  /-- (3)(a) an application notice in the PD 55A form. -/
  applicationNotice : Bool
  /-- (3)(b) written evidence. -/
  writtenEvidence : Bool
  claimantIsBodyCorporate : Bool
  /-- (4)(a) the evidence is given by the claimant personally. -/
  byClaimantPersonally : Bool
  /-- (4)(b) the evidence is given by a duly authorised officer. -/
  byAuthorisedOfficer : Bool
  deriving DecidableEq, Repr

/-- r 55.22(3)–(4). -/
abbrev Filing.complete (f : Filing) : Prop :=
  f.applicationNotice = true ∧ f.writtenEvidence = true ∧
    (if f.claimantIsBodyCorporate then f.byAuthorisedOfficer = true
     else f.byClaimantPersonally = true)

/-- r 55.22(4): an individual claimant's evidence cannot be given by an agent
(such as a solicitor) instead. -/
theorem individual_must_give_evidence (f : Filing) (h1 : f.claimantIsBodyCorporate = false)
    (h2 : f.byClaimantPersonally = false) : ¬ f.complete := by
  rintro ⟨-, -, h⟩; simp_all

/-- r 55.22(6): the hearing of the application is "as soon as practicable but
not less than 3 days after the date of issue". A period of 3 days, so r 2.8(4)
applies (r 55.20(3) only disapplies it for hours). -/
abbrev applicationHearingOk (cal : Calendar) (issued hearing : Date) : Prop :=
  atLeastDaysAfter cal 3 issued hearing

/-- Issued Thursday 5 March 2026: Friday, Monday and Tuesday count, so the
earliest hearing is Wednesday 11 March. -/
example : earliestDayAfter Calendar.englandWales 3 (Date.ofYMD 2026 3 5) = some (Date.ofYMD 2026 3 11) ∧
    applicationHearingOk Calendar.englandWales (Date.ofYMD 2026 3 5) (Date.ofYMD 2026 3 11) ∧
    ¬ applicationHearingOk Calendar.englandWales (Date.ofYMD 2026 3 5) (Date.ofYMD 2026 3 10) := by
  decide

/-- Issued Thursday 2 April 2026, before Easter: Good Friday, the weekend and
Easter Monday do not count, so the earliest hearing is Friday 10 April. -/
example : earliestDayAfter Calendar.englandWales 3 (Date.ofYMD 2026 4 2) = some (Date.ofYMD 2026 4 10) := by
  decide

/-- The hearing of the application is never earlier than the 4th day after
issue. -/
theorem applicationHearing_ge (cal : Calendar) (i h : Date) (hh : applicationHearingOk cal i h) :
    i.num + 4 ≤ h.num := by
  obtain ⟨h1, h2⟩ := hh
  have := clearDays_le cal 3 i h
  omega

/-! ## r 55.23: service within 24 hours -/

/-- r 55.23(1): the documents to be served. -/
structure ServiceBundle where
  /-- (a) the claim form. -/
  claimForm : Bool
  /-- (b) the application notice with the written evidence. -/
  applicationWithEvidence : Bool
  /-- (c) a blank form for the defendant's witness statement, attached to
  the application notice. -/
  blankWitnessForm : Bool
  deriving DecidableEq, Repr

abbrev ServiceBundle.complete (b : ServiceBundle) : Prop :=
  b.claimForm = true ∧ b.applicationWithEvidence = true ∧ b.blankWitnessForm = true

/-- r 55.23(1): served within 24 hours of the issue of the application. -/
abbrev applicationServiceInTime (issued served : Instant) : Prop :=
  withinHoursAfter 24 issued served

/-- r 55.20(3): hours run through weekends. Issued 3 p.m. on Friday
6 March 2026: service by 3 p.m. on Saturday 7 March, not on Monday. -/
example : applicationServiceInTime (.at (Date.ofYMD 2026 3 6) 15 0) (.at (Date.ofYMD 2026 3 7) 15 0) ∧
    ¬ applicationServiceInTime (.at (Date.ofYMD 2026 3 6) 15 0) (.at (Date.ofYMD 2026 3 9) 9 0) := by
  decide

/-- r 55.23(2)–(3): service by the r 55.6(a) method; a certificate of service
filed at or before the hearing (r 6.17(2)(a) does not apply). -/
abbrev certificateInTime (filed hearing : Instant) : Prop := minutes filed ≤ minutes hearing

/-! ## r 55.24: the defendant's response -/

/-- r 55.24(1): the defendant may file a witness statement at any time before
the hearing. -/
abbrev defendantStatementInTime (filed hearing : Instant) : Prop := minutes filed < minutes hearing

/-! ## r 55.25: hearing of the application -/

/-- r 55.25(1): the undertakings to which the court will have regard.
Structural. -/
structure Undertakings where
  /-- (a)(i) to reinstate the defendant if so ordered... -/
  reinstate : Bool
  /-- (a)(ii) ...and to pay such damages as the court may order, if the
  claimant turns out not to have been entitled to the IPO. -/
  damages : Bool
  /-- (b)(i) until the claim is decided, not to damage the premises; -/
  notDamagePremises : Bool
  /-- (b)(ii) not to grant a right of occupation to anyone else; -/
  notGrantOccupation : Bool
  /-- (b)(iii) not to damage or dispose of the defendant's property. -/
  notDisposeProperty : Bool
  deriving DecidableEq, Repr

/-- The court's view at the hearing of the application. -/
structure HearingFacts where
  /-- (2)(a)(i) a certificate of service of the r 55.23(1) documents has been
  filed... -/
  certificateFiled : Bool
  /-- (2)(a)(ii) ...or service has been proved to the court's satisfaction. -/
  serviceProved : Bool
  /-- (2)(b)(i) the court considers the r 55.21(1) conditions satisfied. -/
  conditionsSatisfied : Bool
  /-- (2)(b)(ii) the court considers any undertakings required as a condition
  of the order adequate. -/
  undertakingsAdequate : Bool
  deriving DecidableEq, Repr

/-- r 55.25(2): "the court will make an IPO if" these hold.

Modelling choice: this is read as the exact test, so the court makes an IPO
if and only if these hold (if they do not, (5) applies). -/
abbrev HearingFacts.ipoMade (h : HearingFacts) : Prop :=
  (h.certificateFiled = true ∨ h.serviceProved = true) ∧ h.conditionsSatisfied = true ∧
    h.undertakingsAdequate = true

/-- No IPO without proof of service of the application. -/
theorem no_ipo_without_service (h : HearingFacts) (h1 : h.certificateFiled = false)
    (h2 : h.serviceProved = false) : ¬ h.ipoMade := by
  rintro ⟨h | h, -⟩ <;> simp_all

/-- r 55.25(3): the IPO requires the defendant to vacate within 24 hours of
service of the order. Returns the deadline in minutes. -/
def vacateBy (ipoServed : Instant) : Nat := minutes ipoServed + 24 * 60

/-- r 55.25(4): the claim is heard not less than 7 days after the IPO is made. -/
abbrev claimHearingOk (cal : Calendar) (ipoMade claimHearing : Date) : Prop :=
  atLeastDaysAfter cal 7 ipoMade claimHearing

theorem claimHearingOk_iff (cal : Calendar) (m h : Date) :
    claimHearingOk cal m h ↔ m.num + 8 ≤ h.num := by
  rw [claimHearingOk, atLeastDaysAfter_long cal (by decide)]

/-- r 55.25(5): if no IPO is made, the claim proceeds under Section I
(subject to directions). -/
inductive NextStage
  | ipoThenClaimHearing
  | sectionI
  deriving DecidableEq, Repr

def nextStage (made : Bool) : NextStage := if made then .ipoThenClaimHearing else .sectionI

/-! ## r 55.26: service and enforcement of the IPO -/

/-- r 55.26(1): the IPO must be served within 48 hours after it is sealed. -/
abbrev ipoServiceInTime (sealed served : Instant) : Prop := withinHoursAfter 48 sealed served

/-- r 55.25(3) with r 55.26(1): an IPO served in time obliges the defendant to
leave within 72 hours of sealing. -/
theorem out_within_72_hours (sealed served : Instant) (h : ipoServiceInTime sealed served) :
    vacateBy served ≤ minutes sealed + 72 * 60 := by
  obtain ⟨-, h⟩ := h
  simp only [vacateBy]; omega

/-- r 55.26(2): served with the claim form and written evidence, by the
r 55.6(a) method. r 55.26(3): rr 83.2, 83.3 and 83.26(1)–(9) do not apply to
enforcement (structural). -/
structure IPOService where
  claimForm : Bool
  writtenEvidence : Bool
  rule55_6aMethod : Bool
  deriving DecidableEq, Repr

abbrev IPOService.complete (s : IPOService) : Prop :=
  s.claimForm = true ∧ s.writtenEvidence = true ∧ s.rule55_6aMethod = true

/-- r 55.26(4): if the IPO is not served in time, the claimant may apply for
directions for the claim to continue under Section I. -/
abbrev mayApplyToContinueUnderSectionI (sealed : Instant) (served : Option Instant) : Prop :=
  ¬ (served.any (fun s => decide (ipoServiceInTime sealed s)) = true)

/-! ## r 55.27: after the IPO is made -/

/-- r 55.27(1): a certificate of service of the r 55.26(2) documents filed
before the date of the claim hearing. -/
abbrev certificateBeforeClaimHearing (filed claimHearing : Date) : Prop :=
  filed.num < claimHearing.num

/-- r 55.27(2): the IPO expires on the date of the hearing of the claim.

Modelling choice: it is in force from the day it is made up to, but not
including, the hearing date. -/
abbrev inForceOn (made claimHearing d : Date) : Prop :=
  made.num ≤ d.num ∧ d.num < claimHearing.num

/-- With the claim heard as r 55.25(4) requires, every IPO is in force for at
least the 8 days from the day it is made. -/
theorem in_force_at_least_8_days (cal : Calendar) (m h : Date) (hh : claimHearingOk cal m h)
    (k : Nat) (hk : k < 8) : inForceOn m h (m + k) := by
  rw [claimHearingOk_iff] at hh
  simp only [inForceOn, add_num]; omega

/-- r 55.27(3): what the court may do at the claim hearing (the list is not
exhaustive: "may make any order it considers appropriate"). -/
inductive ClaimHearingOrder
  | finalPossession
  | dismiss
  | continueUnderSectionI
  | enforceUndertakings
  | other
  deriving DecidableEq, Repr

/-! r 55.27(4): orders and directions served by the r 55.6(a) method unless
the court directs otherwise; (5) r 83.26(10)–(12) applies to enforcement of a
final order. Structural. -/

/-! ## r 55.28: application to set aside the IPO -/

structure SetAsideApplication where
  /-- (1) the defendant has left the premises. -/
  defendantLeft : Bool
  /-- (1) the application is made on grounds of urgency. -/
  urgency : Bool
  madeOn : Date
  /-- (2) supported by a witness statement. -/
  witnessStatement : Bool
  /-- (4) the application is made under r 39.3 (setting aside a judgment
  given in a party's absence). -/
  underR39_3 : Bool
  deriving DecidableEq, Repr

/-- r 55.28(1)–(2), (4): the application is properly made before the claim
hearing. -/
abbrev SetAsideApplication.proper (a : SetAsideApplication) (claimHearing : Date) : Prop :=
  a.defendantLeft = true ∧ a.urgency = true ∧ a.madeOn.num < claimHearing.num ∧
    a.witnessStatement = true ∧ a.underR39_3 = false

/-- r 55.28(1): a defendant still in occupation cannot apply to set aside the
IPO (they must comply with it first). -/
theorem must_leave_first (a : SetAsideApplication) (h : Date) (hl : a.defendantLeft = false) :
    ¬ a.proper h := by
  rintro ⟨h', -⟩; simp_all

/-- r 55.28(5): the matters at the set-aside hearing. -/
inductive Matter
  | setAside
  | enforceReinstatementUndertaking
  | other
  deriving DecidableEq, Repr

/-- r 55.28(5), (7): where the court required no notice to the claimant, only
whether to set aside and whether to enforce the reinstatement undertaking are
decided, the rest being left to the claim hearing; where notice was required,
the court may treat the application hearing as the claim hearing, so any
matter may be dealt with. -/
def mayDeal (noticeRequired : Bool) : Matter → Bool
  | .setAside => true
  | .enforceReinstatementUndertaking => true
  | .other => noticeRequired

/-! r 55.28(3), (6): directions on the hearing date and notice; the court
serves its order (and, without notice, the application). Structural. -/

/-! ## A complete timeline -/

/-- The dates and times of an IPO case. -/
structure Timeline where
  application : Application
  issued : Instant
  applicationServed : Instant
  applicationHearing : Date
  sealed : Instant
  ipoServed : Instant
  claimHearing : Date

/-- The timetable of rr 55.21–55.26 taken together.

Modelling choice: the IPO is taken to be made and sealed on the day of the
application hearing, so the 7 days of r 55.25(4) ("after the date on which
the IPO is made") are counted from the date of sealing. The rules do not
say that the order is sealed on the day it is made. -/
abbrev Timeline.compliant (cal : Calendar) (t : Timeline) : Prop :=
  t.application.mayApply cal ∧ t.application.claimMade = t.issued.date ∧
    applicationServiceInTime t.issued t.applicationServed ∧
    applicationHearingOk cal t.issued.date t.applicationHearing ∧
    t.sealed.date = t.applicationHearing ∧
    ipoServiceInTime t.sealed t.ipoServed ∧
    claimHearingOk cal t.sealed.date t.claimHearing

/-- Squatters found Monday 2 March 2026; claim issued 10 a.m. Thursday
5 March; papers served 9 a.m. Friday 6 March; application heard and IPO
sealed 2 p.m. Wednesday 11 March; IPO served 11 a.m. Thursday 12 March (so
the occupiers must leave by 11 a.m. Friday 13 March); claim heard Thursday
19 March, the first permissible day. -/
def example2026 (claimHearing : Date) : Timeline where
  application := squat (Date.ofYMD 2026 3 5)
  issued := .at (Date.ofYMD 2026 3 5) 10 0
  applicationServed := .at (Date.ofYMD 2026 3 6) 9 0
  applicationHearing := Date.ofYMD 2026 3 11
  sealed := .at (Date.ofYMD 2026 3 11) 14 0
  ipoServed := .at (Date.ofYMD 2026 3 12) 11 0
  claimHearing := claimHearing

example : (example2026 (Date.ofYMD 2026 3 19)).compliant Calendar.englandWales ∧
    ¬ (example2026 (Date.ofYMD 2026 3 18)).compliant Calendar.englandWales ∧
    vacateBy (.at (Date.ofYMD 2026 3 12) 11 0) = minutes (.at (Date.ofYMD 2026 3 13) 11 0) := by
  decide

/-- In any compliant case the claim is heard at least 12 days after the claim
is issued (4 days to the application hearing, 8 more to the claim hearing). -/
theorem claim_heard_at_least_12_days_after_issue (cal : Calendar) (t : Timeline)
    (h : t.compliant cal) : t.issued.date.num + 12 ≤ t.claimHearing.num := by
  obtain ⟨-, -, -, ha, hs, -, hc⟩ := h
  have := applicationHearing_ge cal _ _ ha
  rw [claimHearingOk_iff, hs] at hc
  omega

end IPO
end Part55
end CPR
