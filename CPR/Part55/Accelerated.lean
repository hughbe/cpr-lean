import CPR.Part06.Service
import CPR.Part12.DefaultJudgment

/-!
# CPR Part 55, Sections II and V: accelerated possession claims

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/55> (see the
"Source check" in `CPR/Part55/Main.lean`), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part55>
(page "Updated: Sunday, 1 October 2023"). The status table for the whole of
Part 55 is in `CPR/Part55/Main.lean`; this file type-checks on its own.

* Section II (rr 55.11–55.19): accelerated possession claims of property let
  on an assured shorthold tenancy (s 21 Housing Act 1988).
* Section V (rr 55.39–55.48): Renting Homes (Wales) accelerated possession
  claims of dwellings let on a standard contract.

Both are decided on the papers: the court serves the claim form by post, the defendant
has 14 days after service to file a defence, the court refers the papers to
a judge (or, if no defence comes, the claimant requests an order), and the
judge makes a possession order without a hearing unless one of the listed
reasons for a hearing or for striking out applies.
-/

namespace CPR
namespace Part55
namespace Accelerated

open Date Part02

/-! ## r 55.11–55.12: when Section II may be used -/

/-- The tenancies under which the defendant has occupied the property
(r 55.12(e)). -/
structure OccupyingTenancy where
  /-- (e)(i) the subject of a written agreement. -/
  writtenAgreement : Bool
  /-- (e)(ii) arose by virtue of s 5 Housing Act 1988 (statutory periodic
  tenancy). -/
  aroseUnderS5 : Bool
  deriving DecidableEq, Repr

/-- The facts of a claim relevant to r 55.11 and r 55.12. -/
structure Claim where
  /-- r 55.11(1)(a): brought under s 21 Housing Act 1988. -/
  underS21 : Bool
  /-- ... to recover possession of residential property ... -/
  residential : Bool
  /-- ... let under an assured shorthold tenancy ... -/
  assuredShorthold : Bool
  /-- ... which is a demoted tenancy ... -/
  demotedTenancy : Bool
  /-- ... whose landlord is a registered social landlord or private
  registered provider of social housing (r 55.11(3)). -/
  socialLandlord : Bool
  /-- r 55.12(a): the date the tenancy was entered into ... -/
  tenancyEnteredInto : Date
  /-- ... and of any agreement for the tenancy. -/
  agreementEnteredInto : Option Date
  /-- r 55.12(b): the only purpose of the claim is to recover possession and
  no other claim (e.g. for arrears) is made. -/
  onlyPossession : Bool
  /-- r 55.12(c): the tenancy immediately followed an assured tenancy which
  was not an assured shorthold tenancy. -/
  followedNonShortholdAssured : Bool
  /-- r 55.12(d): the tenancy fulfilled the conditions of s 19A Housing Act
  1988. -/
  s19AConditions : Bool
  /-- r 55.12(e): every tenancy under which the defendant has occupied the
  property (including the current one). -/
  occupyingTenancies : List OccupyingTenancy
  deriving Repr

/-- r 55.12(a): the commencement date for the accelerated procedure. -/
def cutOff : Date := Date.ofYMD 1997 2 28

/-- r 55.11(3): a demoted assured shorthold tenancy. -/
def Claim.demotedAST (c : Claim) : Bool := c.demotedTenancy && c.socialLandlord

/-- r 55.12: the five conditions. -/
abbrev Claim.conditions (c : Claim) : Prop :=
  cutOff.num ≤ c.tenancyEnteredInto.num                                   -- (a)
  ∧ c.agreementEnteredInto.all (fun a => cutOff.num ≤ a.num) = true       -- (a)
  ∧ c.onlyPossession = true                                               -- (b)
  ∧ c.followedNonShortholdAssured = false                                 -- (c)
  ∧ c.s19AConditions = true                                               -- (d)
  ∧ c.occupyingTenancies.all (fun t => t.writtenAgreement || t.aroseUnderS5) = true  -- (e)

/-- r 55.11(1): the claimant may use the accelerated procedure.

Source check: legislation.gov.uk r 55.11(1)(b) reads "all the conditions
listed in rule 55.12 are satisfied"; justice.gov.uk reads "rule 55.12(1)".
r 55.12, as substituted by S.I. 2020/82, has no numbered paragraphs, and
"55.12" was substituted in r 55.11(1)(b) by S.I. 2020/82, r 8(1)(b)(ii),
which justice.gov.uk does not show [QA r55-11-1-b]. For
the effect of the Renters' Rights Act 2025 on the s 21 gateway see
`Claim.maySectionIIInForce`. -/
abbrev Claim.maySectionII (c : Claim) : Prop :=
  c.underS21 = true ∧ c.residential = true ∧ c.assuredShorthold = true ∧
    c.demotedAST = false ∧ c.conditions

/-- r 55.12(a): a tenancy entered into before 28 February 1997 can never be
recovered by the accelerated procedure. -/
theorem pre_1997_excluded (c : Claim) (h : c.tenancyEnteredInto.num < cutOff.num) :
    ¬ c.maySectionII := by
  rintro ⟨-, -, -, -, h', -⟩; omega

/-- r 55.12(a): nor can one whose *agreement* predates 28 February 1997,
even if the tenancy itself was granted later. -/
theorem pre_1997_agreement_excluded (c : Claim) (a : Date) (ha : c.agreementEnteredInto = some a)
    (h : a.num < cutOff.num) : ¬ c.maySectionII := by
  rintro ⟨-, -, -, -, -, h', -⟩
  simp [ha] at h'; omega

/-- r 55.12(b): a claim that also seeks rent arrears (or anything other than
possession) must use Section I. -/
theorem arrears_claim_excluded (c : Claim) (h : c.onlyPossession = false) :
    ¬ c.maySectionII := by
  rintro ⟨-, -, -, -, -, -, h', -⟩; simp_all

/-- r 55.11(1)(a), (3): a demoted assured shorthold tenancy with a social
landlord is excluded. -/
theorem demoted_excluded (c : Claim) (h1 : c.demotedTenancy = true) (h2 : c.socialLandlord = true) :
    ¬ c.maySectionII := by
  rintro ⟨-, -, -, h, -⟩; simp_all [Claim.demotedAST]

/-- r 55.12(e): a past oral tenancy (not a s 5 statutory periodic tenancy)
of the property rules out the accelerated procedure. -/
theorem oral_tenancy_excluded (c : Claim) (t : OccupyingTenancy) (ht : t ∈ c.occupyingTenancies)
    (hw : t.writtenAgreement = false) (h5 : t.aroseUnderS5 = false) : ¬ c.maySectionII := by
  rintro ⟨-, -, -, -, -, -, -, -, -, h⟩
  have := List.all_eq_true.mp h t ht
  simp_all

/-- A written AST granted on 28 February 1997 qualifies; the same tenancy
granted the day before does not. -/
def sample (granted : Date) : Claim where
  underS21 := true
  residential := true
  assuredShorthold := true
  demotedTenancy := false
  socialLandlord := false
  tenancyEnteredInto := granted
  agreementEnteredInto := some granted
  onlyPossession := true
  followedNonShortholdAssured := false
  s19AConditions := true
  occupyingTenancies := [⟨true, false⟩, ⟨false, true⟩]

example : (sample (Date.ofYMD 1997 2 28)).maySectionII := by decide
example : ¬ (sample (Date.ofYMD 1997 2 27)).maySectionII := by decide

/-- r 55.11(2): the claim may be brought in any County Court hearing centre
and is issued there. (Contrast r 55.3(1)(c): the claim is not sent on to the local
hearing centre at issue, but only if a hearing is directed (r 55.16(1A)).) -/
def issuingCentre {α : Type} (broughtAt : α) : α := broughtAt

/-! ## r 55.13: the claim form -/

/-- r 55.13(1)–(2): the claim form. -/
structure ClaimForm where
  /-- (1)(a) in the form set out in PD 55A. -/
  prescribedForm : Bool
  /-- (1)(b)(i) contains the information the form requires. -/
  information : Bool
  /-- (1)(b)(ii) accompanied by the documents the form requires. -/
  documents : Bool
  /-- (2) all relevant sections completed. -/
  allSectionsCompleted : Bool
  deriving DecidableEq, Repr

abbrev ClaimForm.complete (f : ClaimForm) : Prop :=
  f.prescribedForm = true ∧ f.information = true ∧ f.documents = true ∧
    f.allSectionsCompleted = true

/-- r 55.13(3): the court serves the claim form by first class post (or a
next-working-day service). By r 6.14 it is deemed served on the second
business day after posting. -/
def deemedServed (cal : Calendar) (posted : Date) : Option Date :=
  Part06.deemedServiceClaimForm cal posted

/-! ## r 55.14: the defence -/

/-- r 55.14(1): a defendant who wishes to oppose the claim or to seek
postponement of possession under r 55.18 must file a defence within 14 days
after service of the claim form. -/
def defenceDeadline (served : Date) : Date := served + 14

abbrev defenceInTime (cal : Calendar) (served filed : Date) : Prop :=
  withinDaysAfter cal 14 served filed

theorem defenceInTime_iff (cal : Calendar) (s f : Date) :
    defenceInTime cal s f ↔ s.num ≤ f.num ∧ f.num ≤ (defenceDeadline s).num := by
  rw [defenceInTime, withinDaysAfter_long cal (by decide)]; simp [defenceDeadline]

/-- r 55.13(3) with r 55.14: the last day for the defence, counted from the
day the court posts the claim form. -/
def defenceDeadlineFromPosting (cal : Calendar) (posted : Date) : Option Date :=
  (deemedServed cal posted).map defenceDeadline

/-- Posted on Tuesday 23 December 2025: deemed served Monday 29 December
(Christmas, Boxing Day and the weekend are not business days), so the defence
is due by Monday 12 January 2026. Posted on Monday 2 March 2026: deemed
served Wednesday 4 March, so the defence is due by Wednesday 18 March. -/
example : defenceDeadlineFromPosting Calendar.englandWales (Date.ofYMD 2025 12 23)
      = some (Date.ofYMD 2026 1 12) ∧
    defenceDeadlineFromPosting Calendar.englandWales (Date.ofYMD 2026 3 2)
      = some (Date.ofYMD 2026 3 18) := by decide

/-- Since service is deemed no earlier than the second day after posting
(r 6.14), the defence is never due sooner than 16 days after posting. -/
theorem defence_at_least_16_days_after_posting (cal : Calendar) (p d : Date)
    (h : defenceDeadlineFromPosting cal p = some d) : p.num + 16 ≤ d.num := by
  simp only [defenceDeadlineFromPosting, deemedServed, Option.map_eq_some_iff] at h
  obtain ⟨s, hs, rfl⟩ := h
  have := Part06.findAfter_ge _ _ _ _ _ hs
  simp [defenceDeadline]; omega

/-! ## r 55.15: referral to a judge; request; stay -/

/-- The progress of an accelerated claim (Section II or V) on the papers. -/
structure Progress where
  /-- Date of service of the claim form. -/
  served : Date
  defenceFiledOn : Option Date
  requestFiledOn : Option Date
  deriving Repr

/-- Filed on or before day `t`. -/
def filedBy (o : Option Date) (t : Date) : Bool := o.any (·.num ≤ t.num)

namespace Progress

def deadline (p : Progress) : Date := defenceDeadline p.served

/-- A defence was filed within the r 55.14 period. -/
def defenceInPeriod (p : Progress) : Bool := filedBy p.defenceFiledOn p.deadline

/-- r 55.15(2)(a): on day `t` the claimant may file a written request for a
possession order: the period has expired and no defence has been filed.

Modelling choice: a late defence filed before the request blocks a request
(r 55.15(3) then sends the claim and defence to the judge under (1)). -/
abbrev mayRequest (p : Progress) (t : Date) : Prop :=
  p.deadline.num < t.num ∧ filedBy p.defenceFiledOn t = false

/-- The request filed (if any) was one that r 55.15(2) permits. -/
def requestValid (p : Progress) : Bool :=
  p.requestFiledOn.any (fun r => decide (p.mayRequest r))

/-- r 55.15(1), (3): the claim and defence go to a judge: the defence was
filed in time, or late but before any request. -/
def defenceReferred (p : Progress) : Bool :=
  p.defenceFiledOn.any (fun d => d.num ≤ p.deadline.num ||
    p.requestFiledOn.all (fun r => d.num ≤ r.num))

/-- The last day for a request that avoids the stay: "within 3 months after
the expiry of the period" (r 55.15(4)(b)).

Modelling choice: the period expires at the end of its last day, and "within
3 months after" ends on the corresponding date three months later (r 2.10). -/
def lastRequestDay (p : Progress) : Date := p.deadline.addMonths 3

/-- r 55.15(4): the claim is stayed on day `t`.

[QA r55-15-4-r55-44-4] Paragraph (4)(a) applies where "the period set out
in rule 55.14 has expired without the defendant filing a defence". The same
words in (2) are displaced by (3) for a defence received late but before a
request; nothing displaces them in (4). Read literally, a claim whose late
defence has been referred to the judge under (3) and (1) is still stayed if
the claimant makes no (2) request within the 3 months.

Modelling choice: (4)(a) is read literally, as the period having expired
without a defence filed within it; a late defence does not prevent the stay
(`late_defence_referred_and_stayed`). -/
abbrev stayedOn (p : Progress) (t : Date) : Prop :=
  p.defenceInPeriod = false ∧ filedBy p.requestFiledOn p.lastRequestDay = false ∧
    p.lastRequestDay.num < t.num

/-- No request is possible until the 15th day after service. -/
theorem no_early_request (p : Progress) (t : Date) (h : t.num ≤ p.served.num + 14) :
    ¬ p.mayRequest t := by
  rintro ⟨h', -⟩; simp [deadline, defenceDeadline] at h'; omega

/-- A defendant who defends in time can never face a request. -/
theorem defence_in_time_blocks_request (p : Progress) (d : Date)
    (hd : p.defenceFiledOn = some d) (hin : d.num ≤ p.deadline.num) (t : Date) :
    ¬ p.mayRequest t := by
  rintro ⟨h1, h2⟩
  simp [filedBy, hd] at h2; omega

/-- ...and the claim is then never stayed under r 55.15(4). -/
theorem defence_in_time_no_stay (p : Progress) (d : Date)
    (hd : p.defenceFiledOn = some d) (hin : d.num ≤ p.deadline.num) (t : Date) :
    ¬ p.stayedOn t := by
  rintro ⟨h, -⟩
  simp [defenceInPeriod, filedBy, hd, hin] at h

/-- A request made within the three months prevents the stay. -/
theorem timely_request_no_stay (p : Progress) (r : Date) (hr : p.requestFiledOn = some r)
    (h : r.num ≤ p.lastRequestDay.num) (t : Date) : ¬ p.stayedOn t := by
  rintro ⟨-, h', -⟩
  simp [filedBy, hr, h] at h'

/-- A defence in time is always referred to the judge. -/
theorem defence_in_time_referred (p : Progress) (d : Date)
    (hd : p.defenceFiledOn = some d) (hin : d.num ≤ p.deadline.num) :
    p.defenceReferred = true := by
  simp [defenceReferred, hd, hin]

end Progress

/-- Served Monday 29 December 2025, no defence: the defence period ends
Monday 12 January 2026; the claimant may request an order from Tuesday
13 January; without a request by 12 April 2026 the claim is stayed from
13 April 2026. -/
def silent : Progress := ⟨Date.ofYMD 2025 12 29, none, none⟩

example : silent.deadline = Date.ofYMD 2026 1 12 ∧ silent.lastRequestDay = Date.ofYMD 2026 4 12 ∧
    ¬ silent.mayRequest (Date.ofYMD 2026 1 12) ∧ silent.mayRequest (Date.ofYMD 2026 1 13) ∧
    ¬ silent.stayedOn (Date.ofYMD 2026 4 12) ∧ silent.stayedOn (Date.ofYMD 2026 4 13) := by
  decide

/-- A late defence on 20 January 2026, before any request, is still referred
to the judge (r 55.15(3)) and blocks a request. -/
example : ({ silent with defenceFiledOn := some (Date.ofYMD 2026 1 20) } : Progress).defenceReferred
      = true ∧
    ¬ ({ silent with defenceFiledOn := some (Date.ofYMD 2026 1 20) } : Progress).mayRequest
      (Date.ofYMD 2026 1 21) := by decide

/-- r 55.15(3)–(4) read literally [QA r55-15-4-r55-44-4]: the same late
defence of 20 January 2026 is referred to the judge and no (2) request is
open on 21 January, yet if the judge has not acted and no request is made
the claim is stayed from 13 April 2026. -/
theorem late_defence_referred_and_stayed :
    let p : Progress := { silent with defenceFiledOn := some (Date.ofYMD 2026 1 20) }
    p.defenceReferred = true ∧ ¬ p.mayRequest (Date.ofYMD 2026 1 21) ∧
      ¬ p.stayedOn (Date.ofYMD 2026 4 12) ∧ p.stayedOn (Date.ofYMD 2026 4 13) := by
  decide

/-! ## Default judgment

Modelling choice: r 55.7(4) excludes Part 12 "in a claim to which this Part
applies". Though r 55.7 sits in Section I (which r 55.2(2)(b) disapplies when
Section II is used), its words refer to the whole Part, so accelerated
claims are treated as within r 12.2(c): the r 55.15(2) request replaces default judgment. -/

theorem no_default_judgment (c : Part12.Claim) (h : c.exclusions.excludedByRuleOrPD = true) :
    ∀ t, ¬ c.mayObtainDefaultJudgment t := by
  rintro t ⟨he, -⟩
  simp [Part12.Exclusions.any, h] at he

/-! ## rr 55.16–55.17: consideration of the claim; the possession order -/

/-- What the judge has found on the papers. -/
structure Findings where
  /-- r 55.16(2)(a): satisfied that the claim form was served. -/
  satisfiedServed : Bool
  /-- r 55.16(2)(b): satisfied that the claimant is entitled to possession
  under s 21 against the defendant. -/
  satisfiedEntitled : Bool
  /-- r 55.16(1)(c): the claim form discloses no reasonable grounds. -/
  noReasonableGrounds : Bool
  deriving DecidableEq, Repr

/-- r 55.16(1): the three things the judge may do. -/
inductive Outcome
  /-- (a) a possession order under r 55.17, without a hearing. -/
  | possessionOrder
  /-- (b) direct a hearing and give case management directions. -/
  | hearing
  /-- (c) strike out. -/
  | strikeOut
  deriving DecidableEq, Repr

/-- r 55.16(1) with r 55.17: which outcomes are open on the findings.

Modelling choice: where both (b) and (c) are engaged the rule does not rank
them, so both are open. -/
abbrev Findings.permitted (f : Findings) : Outcome → Prop
  | .possessionOrder => f.satisfiedServed = true ∧ f.satisfiedEntitled = true ∧
      f.noReasonableGrounds = false
  | .hearing => f.satisfiedServed = false ∨ f.satisfiedEntitled = false
  | .strikeOut => f.noReasonableGrounds = true

/-- r 55.16(1)(a): no possession order on the papers unless the judge is
satisfied both of service and of entitlement under s 21. -/
theorem paper_order_needs_satisfaction (f : Findings) (h : f.permitted .possessionOrder) :
    f.satisfiedServed = true ∧ f.satisfiedEntitled = true := ⟨h.1, h.2.1⟩

/-- r 55.17: if neither r 55.16(1)(b) nor (c) applies, the judge must make a
possession order: it is the only permitted outcome. -/
theorem must_order_possession (f : Findings) (h1 : f.satisfiedServed = true)
    (h2 : f.satisfiedEntitled = true) (h3 : f.noReasonableGrounds = false) (o : Outcome)
    (h : f.permitted o) : o = .possessionOrder := by
  cases o <;> simp_all [Findings.permitted]

/-- On any findings, at least one outcome is open to the judge. -/
theorem some_outcome (f : Findings) : ∃ o, f.permitted o := by
  by_cases h3 : f.noReasonableGrounds = true
  · exact ⟨.strikeOut, h3⟩
  by_cases h : f.satisfiedServed = true ∧ f.satisfiedEntitled = true
  · exact ⟨.possessionOrder, h.1, h.2, by simpa using h3⟩
  · refine ⟨.hearing, ?_⟩
    simp only [Findings.permitted]
    cases hs : f.satisfiedServed <;> cases he : f.satisfiedEntitled <;> simp_all

/-- The provision under which a judge directs a hearing in a Section II
claim: r 55.16(1)(b)(i) (not satisfied of the r 55.16(2) matters) or
r 55.18(1) (exceptional hardship). -/
inductive HearingDirection
  | r55_16_1b
  | r55_18_1
  deriving DecidableEq, Repr

/-- r 55.16(1A)(a) as printed: "the judge directs that a date be fixed for
hearing in accordance either with paragraph (2) or rule 55.18(1)".

[QA r55-16-1a-a] Paragraph (2) lists the matters of which the judge must be
satisfied and confers no power to direct a hearing; that power is in
paragraph (1)(b)(i). Read literally, only a r 55.18(1) direction is one "in
accordance with" a provision that directs a hearing. -/
def triggersTransferLiteral : HearingDirection → Bool
  | .r55_16_1b => false
  | .r55_18_1 => true

/-- r 55.16(1A)(a) read with "paragraph (1)(b)" for "paragraph (2)": both
kinds of direction trigger the transfer.

Modelling choice: the model adopts this reading (`mustTransfer`). -/
def triggersTransfer : HearingDirection → Bool
  | _ => true

/-- The two readings differ on a direction under r 55.16(1)(b)(i)
[QA r55-16-1a-a]. -/
theorem transfer_readings_differ :
    triggersTransferLiteral .r55_16_1b = false ∧ triggersTransfer .r55_16_1b = true := ⟨rfl, rfl⟩

/-- r 55.16(1A): if a hearing is directed (under (1)(b) or r 55.18(1)) and the
claim was not brought at the hearing centre serving the address of the land,
it must be transferred there. -/
def mustTransfer (hearingDirected broughtAtLocalCentre : Bool) : Bool :=
  hearingDirected && !broughtAtLocalCentre

/-- r 55.16(3): not less than 14 days' notice of a hearing under (1)(b)(i). -/
abbrev hearingNoticeOk (cal : Calendar) (hearing notice : Date) : Prop :=
  atLeastDaysBefore cal 14 hearing notice

/-- r 55.16(4)(b): an application to restore a struck-out claim within 28
days after service of the order. -/
abbrev restoreInTime (cal : Calendar) (orderServed applied : Date) : Prop :=
  withinDaysAfter cal 28 orderServed applied

example : hearingNoticeOk Calendar.englandWales (Date.ofYMD 2026 3 20) (Date.ofYMD 2026 3 5) ∧
    ¬ hearingNoticeOk Calendar.englandWales (Date.ofYMD 2026 3 20) (Date.ofYMD 2026 3 6) ∧
    restoreInTime Calendar.englandWales (Date.ofYMD 2026 2 2) (Date.ofYMD 2026 3 2) ∧
    ¬ restoreInTime Calendar.englandWales (Date.ofYMD 2026 2 2) (Date.ofYMD 2026 3 3) := by decide

/-! ## r 55.18: postponement of possession (exceptional hardship) -/

/-- r 55.18(1)–(2): a hearing directed on the s 89 Housing Act 1980
exceptional-hardship issue must be held before the date for giving up
possession, on notice whose length the judge directs. -/
abbrev hardshipHearingInTime (hearing possessionDate : Date) : Prop :=
  hearing.num < possessionDate.num

/-- r 55.18(3): the judge may vary the date for giving up possession only if
satisfied, at that hearing, that exceptional hardship would be caused.
(The statutory limits on postponement are in s 89 Housing Act 1980, not in
the rule.) -/
abbrev mayVaryPossessionDate (hearingHeld satisfiedExceptionalHardship : Bool) : Prop :=
  hearingHeld = true ∧ satisfiedExceptionalHardship = true

/-! ## r 55.19: setting aside or varying -/

/-- r 55.19: the court may set aside or vary a r 55.17 order on a party's
application made within 14 days of service of the order, or of its own
initiative. -/
abbrev maySetAsideOrVary (cal : Calendar) (orderServed : Date) (application : Option Date)
    (ownInitiative : Bool) : Prop :=
  ownInitiative = true ∨ application.any (fun a => decide (withinDaysAfter cal 14 orderServed a)) = true

example : maySetAsideOrVary Calendar.englandWales (Date.ofYMD 2026 2 2) (some (Date.ofYMD 2026 2 16))
      false ∧
    ¬ maySetAsideOrVary Calendar.englandWales (Date.ofYMD 2026 2 2) (some (Date.ofYMD 2026 2 17))
      false := by decide

/-! ## Statutory context: the Renters' Rights Act 2025 (England)

Source check (14 December 2026): no Civil Procedure amendment rules made in
2025 or 2026 (S.I. 2025/106, 2025/893, 2025/1229, 2026/97, 2026/817) touch
Part 55, and the legislation.gov.uk revised text of Part 55 (current to
12 December 2026) records no amendment after 1 October 2023. Rules
55.11–55.19 therefore read as before and are modelled as printed above.

What has changed is the statute behind r 55.11(1)(a). Section 2(b) of the
Renters' Rights Act 2025 omits Chapter 2 of Part 1 of the Housing Act 1988
(assured shorthold tenancies, including s 21). It came into force on
1 May 2026 "for the purposes of assured tenancies that are not social
housing assured tenancies" only (S.I. 2026/421, reg 2(a)). The transitional
rules in Sch 6 paras 3–4 to the 2025 Act are:

* a s 21 notice given before 1 May 2026, where the claim form had been
  requested before that date, stays valid until the proceedings end
  (para 3);
* a s 21 notice given before 1 May 2026, where no claim form had been
  requested: the claim must be requested by the end of the "applicable
  period". That is the six months beginning with the date of the notice
  (four months beginning with the date specified in the notice, in the
  s 21(4E) case), or, if it ends sooner, the three months beginning with
  1 May 2026, which end on 31 July 2026 (para 4(2): s 21 has effect as if
  new subsections (4D)–(4EB) were substituted for (4D) and (4E)).

So by 14 December 2026 the accelerated procedure can no longer be started
for an English private-sector tenancy. It remains available for English
social housing assured shorthold tenancies (the abolition of s 21 is not in
force for them, and no commencement regulations for them had been made by
14 December 2026) and for
claims requested in time under the transitional provisions. Later
commencement regulations (S.I. 2026/638, 2026/1231) do not affect s 21.

This block is statutory context, not CPR text. [QA part55-section2]
Section II is unchanged and does not mention the change: r 55.11(1)(a)
still opens the procedure where "the claim is brought under section 21 of
the 1988 Act to recover possession of residential property let under an
assured shorthold tenancy", although since 1 August 2026 no such claim can be
started for an English private-sector tenancy
(`S21Facts.no_private_claim_after_cutOff`, `S21Facts.no_notice_after_commencement`,
and the examples on `rraSample`). Nothing here changes `Claim.maySectionII`;
`Claim.maySectionIIInForce` combines the two. -/

/-- 1 May 2026: commencement of Chapter 1 of Part 1 of the Renters' Rights
Act 2025 for assured tenancies that are not social housing assured
tenancies (S.I. 2026/421, reg 2). -/
def rraCommencement : Date := Date.ofYMD 2026 5 1

/-- The last day of "the period of three months beginning with the
commencement date" (Sch 6 para 4(2), new s 21(4DA)(b), (4EA)(b)). -/
def rraTransitionalCutOff : Date := Date.ofYMD 2026 7 31

/-- The last day of a period of `n` months *beginning with* day `d`: the day
before the corresponding date `n` months later.

Modelling choice: "the period of n months beginning with" a day includes
that day and ends on the day before the corresponding date in the n-th
month after it (the corresponding date rule used throughout the project,
via `Date.addMonths`).

This definition is `Date.lastDayOfMonthsBeginning`, which ends a period beginning on a day with
no corresponding date (e.g. 29 February) on the last day of the later month,
not the day before it. -/
def lastDayOfMonthsBeginning (d : Date) (n : Nat) : Date := Date.lastDayOfMonthsBeginning d n

/-- The three months beginning with 1 May 2026 end on 31 July 2026. -/
theorem rraTransitionalCutOff_eq :
    lastDayOfMonthsBeginning rraCommencement 3 = rraTransitionalCutOff := by decide

/-- The facts about a s 21 claim that the 2025 Act's commencement and
transitional provisions depend on. -/
structure S21Facts where
  /-- The dwelling is in England (the 2025 Act's tenancy reforms in Chapter
  1 of Part 1 apply to England). -/
  england : Bool
  /-- The tenancy is a social housing assured tenancy, for which Chapter 1
  of Part 1 has not been brought into force. -/
  socialHousing : Bool
  /-- The date the s 21 notice was given. -/
  noticeGiven : Date
  /-- For a s 21(4) notice whose specified date had to be more than two
  months after the notice (s 21(4E)): the date specified in the notice. -/
  s4ESpecifiedDate : Option Date
  /-- The date the claimant requested the court to issue the claim form. -/
  claimRequested : Date
  deriving DecidableEq, Repr

namespace S21Facts

/-- The ordinary end of the period for requesting the claim (s 21(4D),
(4E) as substituted by Sch 6 para 4(2)): six months beginning with the
notice, or four months beginning with the specified date. -/
def ordinaryLastDay (f : S21Facts) : Date :=
  match f.s4ESpecifiedDate with
  | some sd => lastDayOfMonthsBeginning sd 4
  | none => lastDayOfMonthsBeginning f.noticeGiven 6

/-- Sch 6 para 4(2), new s 21(4DA)/(4EA): the end of the "applicable
period", whichever of the ordinary period and the three months from
1 May 2026 ends first. -/
def lastRequestDay (f : S21Facts) : Date :=
  if f.ordinaryLastDay.num ≤ rraTransitionalCutOff.num then f.ordinaryLastDay
  else rraTransitionalCutOff

theorem lastRequestDay_le_cutOff (f : S21Facts) : f.lastRequestDay ≤ rraTransitionalCutOff := by
  unfold lastRequestDay
  split
  · rw [Date.le_iff]; assumption
  · rw [Date.le_iff]; exact Nat.le_refl _

/-- Whether the Renters' Rights Act 2025 still allows a s 21 claim (and so
the r 55.11(1)(a) gateway) on the facts.

Modelling choice: outside England, and for social housing assured
tenancies, the 2025 Act's abolition of s 21 is not in force, so this returns
`True`. Neither the s 21(4D) six-month limit that applied before the 2025
Act nor the Renting Homes (Wales) Act 2016's displacement of assured
shorthold tenancies in Wales is modelled here. -/
abbrev rraPermitsS21Claim (f : S21Facts) : Prop :=
  f.england = false ∨ f.socialHousing = true ∨
    (f.noticeGiven < rraCommencement ∧
      (f.claimRequested < rraCommencement ∨ f.claimRequested ≤ f.lastRequestDay))

/-- No s 21 notice can be given for an English private-sector tenancy on or
after 1 May 2026, so no claim can rest on one. -/
theorem no_notice_after_commencement (f : S21Facts) (he : f.england = true)
    (hs : f.socialHousing = false) (hn : rraCommencement ≤ f.noticeGiven) :
    ¬ f.rraPermitsS21Claim := by
  rintro (h | h | ⟨h, -⟩)
  · simp_all
  · simp_all
  · rw [Date.lt_iff] at h; rw [Date.le_iff] at hn; omega

/-- **After 31 July 2026 no new s 21 claim can be started for an English
private-sector tenancy**, whatever the date of the notice. -/
theorem no_private_claim_after_cutOff (f : S21Facts) (he : f.england = true)
    (hs : f.socialHousing = false) (hr : rraTransitionalCutOff < f.claimRequested) :
    ¬ f.rraPermitsS21Claim := by
  have hl := lastRequestDay_le_cutOff f
  rintro (h | h | ⟨-, h | h⟩)
  · simp_all
  · simp_all
  · rw [Date.lt_iff] at h hr
    have : rraCommencement.num < rraTransitionalCutOff.num := by decide
    omega
  · rw [Date.le_iff] at h hl; rw [Date.lt_iff] at hr; omega

/-- A social housing assured shorthold tenancy is untouched (Chapter 1 of
Part 1 of the 2025 Act not yet in force for it). -/
theorem social_unaffected (f : S21Facts) (hs : f.socialHousing = true) :
    f.rraPermitsS21Claim := Or.inr (Or.inl hs)

end S21Facts

/-- r 55.11(1) as it can operate on 14 December 2026: the Section II
conditions, plus a s 21 claim that the Renters' Rights Act 2025 still
permits. -/
abbrev Claim.maySectionIIInForce (c : Claim) (f : S21Facts) : Prop :=
  c.maySectionII ∧ f.rraPermitsS21Claim

theorem Claim.maySectionIIInForce_sound (c : Claim) (f : S21Facts)
    (h : c.maySectionIIInForce f) : c.maySectionII := h.1

/-- Notice given 2 March 2026 for an English private-sector AST: the six
months would run to 1 September 2026, but the claim had to be requested by
31 July 2026. -/
def rraSample (requested : Date) : S21Facts :=
  ⟨true, false, Date.ofYMD 2026 3 2, none, requested⟩

example : (rraSample (Date.ofYMD 2026 3 2)).ordinaryLastDay = Date.ofYMD 2026 9 1 := by decide
example : (rraSample (Date.ofYMD 2026 7 31)).rraPermitsS21Claim := by decide
example : ¬ (rraSample (Date.ofYMD 2026 8 1)).rraPermitsS21Claim := by decide

/-- Notice given 15 January 2026: the six months end on 14 July 2026, before
the 31 July cut-off, so a request on 20 July 2026 is too late. -/
example : ¬ (⟨true, false, Date.ofYMD 2026 1 15, none, Date.ofYMD 2026 7 20⟩ :
    S21Facts).rraPermitsS21Claim := by decide
example : (⟨true, false, Date.ofYMD 2026 1 15, none, Date.ofYMD 2026 7 14⟩ :
    S21Facts).rraPermitsS21Claim := by decide

/-- A housing association starter AST in England on 14 December 2026: the
accelerated procedure is still open. -/
example : ({ sample (Date.ofYMD 2025 6 1) with socialLandlord := true }).maySectionIIInForce
    ⟨true, true, Date.ofYMD 2026 10 1, none, Date.ofYMD 2026 12 14⟩ := by decide

end Accelerated

/-! # Section V: Renting Homes (Wales) accelerated possession claims -/

namespace AcceleratedWales

open Date Part02 Accelerated

/-! r 55.39: the r 55.30 definitions apply. Structural. -/

/-- r 55.40(1)(a): the provisions of the Renting Homes (Wales) Act 2016
under which a Section V claim may be brought. -/
inductive Ground
  /-- (i) s 170: periodic standard contract, following contract-holder's
  notice. legislation.gov.uk prints "section 170(2)": the "(2)" is a
  footnote marker [QA parts55-56-footnotes]. -/
  | s170
  /-- (ii) s 178: periodic standard contract, landlord's notice. -/
  | s178
  /-- (iii) s 186: fixed term standard contract, landlord's notice at end of term. -/
  | s186
  /-- (iv) s 191: fixed term, following contract-holder's break clause. -/
  | s191
  /-- (v) s 199: fixed term, landlord's break clause. -/
  | s199
  deriving DecidableEq, Repr

/-- r 55.41(c): the section of the 2016 Act under which the prescribed
notice must have been given, for each ground.

Source check: r 55.41(c)(iv) reads "section 192 (if the claim is brought
under section 191 of that Act)"; justice.gov.uk prints "section 19", losing
the final "1" before its footnote number [QA r55-41-c-iv]. -/
def Ground.noticeSection : Ground → Nat
  | .s170 => 171
  | .s178 => 173
  | .s186 => 186
  | .s191 => 192
  | .s199 => 194

/-- A claim proposed for Section V. -/
structure Claim where
  ground : Ground
  /-- r 55.41(a): only possession is claimed. -/
  onlyPossession : Bool
  /-- r 55.41(b): the occupation contract is a standard contract. -/
  standardContract : Bool
  /-- r 55.41(c): the sections of the 2016 Act under which a prescribed
  notice was given to the contract-holder. -/
  noticesGiven : List Nat
  deriving Repr

/-- r 55.40(1)(b), r 55.41: the Section V conditions. -/
abbrev Claim.maySectionV (c : Claim) : Prop :=
  c.onlyPossession = true ∧ c.standardContract = true ∧ c.ground.noticeSection ∈ c.noticesGiven

/-- r 55.41(c): a s 173 (periodic, landlord's) notice will not support a
s 186 (end of fixed term) claim. -/
example : ¬ (Claim.mk .s186 true true [173]).maySectionV ∧ (Claim.mk .s178 true true [173]).maySectionV := by
  decide

/-- r 55.40(2)–(4): the claim may be made at any County Court hearing centre,
is issued there, and (unlike Section II) is sent on after issue to the hearing
centre serving the address of the dwelling. Returns (issuing centre, centre that handles the claim). -/
def centres {α : Type} [DecidableEq α] (madeAt servingAddress : α) : α × α :=
  (madeAt, if madeAt = servingAddress then madeAt else servingAddress)

/-- r 55.42: the claim form is as under r 55.13 (all information and documents
the form requires), and the court serves it by first class post. -/
abbrev ClaimForm := Accelerated.ClaimForm

/-- r 55.43: defence within 14 days after service, as r 55.14. -/
def defenceDeadline (served : Date) : Date := served + 14

theorem defenceDeadline_same (s : Date) : defenceDeadline s = Accelerated.defenceDeadline s := rfl

/-- r 55.44 is r 55.15 in the same words ("must" for "will"), so the same
`Progress` model applies: a request may be made once the period has expired
with no defence, and the claim is stayed if no request is made within 3
months after expiry.

[QA r55-15-4-r55-44-4] r 55.44(4)(a), "the period set out in rule 55.43 has
expired without the defendant filing a defence", has the same effect as
r 55.15(4)(a): read literally, a late defence referred to the judge under
(3) and (1) does not prevent the stay (`late_defence_referred_and_stayed`). -/
abbrev mayRequest (p : Progress) (t : Date) : Prop := p.mayRequest t
abbrev stayedOn (p : Progress) (t : Date) : Prop := p.stayedOn t

/-! ## r 55.45–55.46: consideration of the claim -/

/-- What the judge has found on the papers. -/
structure Findings where
  /-- (2) satisfied that the claim form was served. -/
  satisfiedServed : Bool
  /-- (2) satisfied that the claimant is entitled to possession. -/
  satisfiedEntitled : Bool
  /-- (1)(b) the claim form discloses no reasonable grounds. -/
  noReasonableGrounds : Bool
  /-- (3)(a) a s 36 or s 37 application (incomplete or incorrect written
  statement) has been made and not disposed of. -/
  s36or37Pending : Bool
  /-- (3)(b) retaliatory possession raised under s 217. -/
  retaliationRaised : Bool
  /-- (3)(c) a defence based on the defendant's Convention rights. -/
  conventionDefence : Bool
  deriving DecidableEq, Repr

/-- r 55.45(3): the issues that call for a hearing.
(b) applies only to claims under s 178 or s 199, and (c) to claims under any
of the five sections.

[QA r55-45] The list in (3) has no "or" between (b) and (c) (it ends
"...under section 217 of the 2016 Act;" and goes on "(c) the claim is a
claim under ..."), and the rule runs from paragraph (3) to (5), with no
paragraph (4). The model numbers the paragraphs as printed.

Modelling choice: the three cases are read as alternatives
(`para3_alternatives`). -/
def Findings.para3 (g : Ground) (f : Findings) : Bool :=
  f.s36or37Pending || (f.retaliationRaised && (g == .s178 || g == .s199)) || f.conventionDefence

/-- r 55.45(3) read conjunctively, as the missing conjunction would also
allow: a hearing only where all three cases apply. -/
def Findings.para3Conjunctive (g : Ground) (f : Findings) : Bool :=
  f.s36or37Pending && (f.retaliationRaised && (g == .s178 || g == .s199)) && f.conventionDefence

/-- The two readings of r 55.45(3) differ: a Convention-rights defence alone
engages paragraph (3) on the disjunctive reading, not on the conjunctive one
[QA r55-45]. -/
theorem para3_alternatives :
    let f : Findings := ⟨true, true, false, false, false, true⟩
    f.para3 .s170 = true ∧ f.para3Conjunctive .s170 = false := by decide

/-- r 55.45(2). -/
def Findings.para2 (f : Findings) : Bool := !(f.satisfiedServed && f.satisfiedEntitled)

/-- r 55.45(1) with r 55.46: which outcomes are open.

Modelling choice: r 55.45(1) says the judge "may" take each course, but
r 55.46 makes a paper possession order mandatory "except where" (1)(b) or (c)
applies. (1)(a) ("an order for possession under rule 55.46") is read as
available only where neither (b) nor (c) applies, i.e. paragraphs (2) and (3)
are not engaged and the claim is not liable to be struck out. -/
abbrev Findings.permitted (g : Ground) (f : Findings) : Outcome → Prop
  | .possessionOrder => f.para2 = false ∧ f.para3 g = false ∧ f.noReasonableGrounds = false
  | .hearing => f.para2 = true ∨ f.para3 g = true
  | .strikeOut => f.noReasonableGrounds = true

/-- r 55.45(3)(c): a Convention-rights defence always prevents a paper
possession order, whatever the ground. -/
theorem convention_defence_needs_hearing (g : Ground) (f : Findings)
    (h : f.conventionDefence = true) : ¬ f.permitted g .possessionOrder := by
  rintro ⟨-, h', -⟩; simp [Findings.para3, h] at h'

/-- r 55.45(3)(b): raising retaliatory possession prevents a paper order in a
s 178 claim... -/
theorem retaliation_blocks_s178 (f : Findings) (h : f.retaliationRaised = true) :
    ¬ f.permitted .s178 .possessionOrder := by
  rintro ⟨-, h', -⟩; simp [Findings.para3, h] at h'

/-- ...but not, by itself, in a claim at the end of a fixed term (s 186). -/
example : (⟨true, true, false, false, true, false⟩ : Findings).permitted .s186 .possessionOrder ∧
    ¬ (⟨true, true, false, false, true, false⟩ : Findings).permitted .s178 .possessionOrder := by
  decide

/-- r 55.46: if neither (1)(b) nor (1)(c) applies, the paper possession
order is the only outcome. -/
theorem must_order_possession (g : Ground) (f : Findings) (h2 : f.para2 = false)
    (h3 : f.para3 g = false) (hs : f.noReasonableGrounds = false) (o : Outcome)
    (h : f.permitted g o) : o = .possessionOrder := by
  cases o <;> simp_all [Findings.permitted]

/-- r 55.45(5): not less than 14 days' notice of a hearing; (6) restore within
28 days after service of the strike-out order (as r 55.16(3)–(4)). -/
abbrev hearingNoticeOk (cal : Calendar) (hearing notice : Date) : Prop :=
  Accelerated.hearingNoticeOk cal hearing notice
abbrev restoreInTime (cal : Calendar) (orderServed applied : Date) : Prop :=
  Accelerated.restoreInTime cal orderServed applied

/-- r 55.47: postponement for exceptional hardship under s 219 of the 2016
Act, as r 55.18. -/
abbrev hardshipHearingInTime (hearing possessionDate : Date) : Prop :=
  Accelerated.hardshipHearingInTime hearing possessionDate

/-- r 55.48: set aside or vary a r 55.46 order, as r 55.19. -/
abbrev maySetAsideOrVary (cal : Calendar) (orderServed : Date) (application : Option Date)
    (ownInitiative : Bool) : Prop :=
  Accelerated.maySetAsideOrVary cal orderServed application ownInitiative

end AcceleratedWales
end Part55
end CPR
