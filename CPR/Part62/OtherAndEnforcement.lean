import CPR.Part02.Time
import CPR.Part74.Main

/-!
# CPR Part 62: Arbitration Claims, Sections II and III

Section II (rr 62.11–62.16: claims under the "old law", the 1950, 1975 and
1979 Acts) and Section III (rr 62.17–62.21: enforcement). The module
docstring of `CPR.Part62.Main` holds the source, the comparison with
justice.gov.uk and the rule-status table for the whole Part. This file
type-checks on its own (it does not import `CPR.Part62.Main`).
-/

namespace CPR
namespace Part62

open Date Part02

/-! ## Section II: other arbitration claims -/

/-- r 62.11(2)(b): an "arbitration claim" under the old law, distinguished by
the provision relied on (rr 62.12–62.15). -/
inductive OldLawClaim
  /-- r 62.12(a), r 62.15(3): appeal (or permission to appeal) under s 1(2)
  of the 1979 Act. -/
  | appeal1979s1_2
  /-- r 62.12(b), r 62.15(1)(c): direction to state reasons under s 1(5) of
  the 1979 Act. -/
  | reasons1979s1_5
  /-- r 62.12(c): under s 5 of the 1979 Act. -/
  | interlocutory1979s5
  /-- r 62.15(2): determination of a question of law under s 2(1) of the 1979
  Act. -/
  | question1979s2_1
  /-- r 62.15(1)(a): remission under s 22 of the 1950 Act. -/
  | remit1950s22
  /-- r 62.15(1)(b): setting aside under s 23(2) of the 1950 Act or
  otherwise. -/
  | setAside1950s23
  /-- r 62.14: a witness summons under s 12(4) of the 1950 Act. -/
  | witnessSummons1950s12_4
  /-- Any other application under the old law. -/
  | other
  deriving DecidableEq, Repr

/-- r 62.12: claims that must be made in the High Court and are heard by a
Commercial Court judge unless such a judge directs otherwise. The rule is
headed "Applications to Judge"; the contents table on legislation.gov.uk
lists it as "Application to Judge" [QA part62-contents-r62-12]. -/
def OldLawClaim.commercialJudge : OldLawClaim → Bool
  | .appeal1979s1_2 | .reasons1979s1_5 | .interlocutory1979s5 => true
  | _ => false

/-- r 62.13(3): in a s 1(5) claim the claim form must be served on the
arbitrator or umpire and every other party to the reference. -/
abbrev s1_5ServiceComplete (onArbitrator onAllOtherParties : Bool) : Prop :=
  onArbitrator = true ∧ onAllOtherParties = true

/-- r 62.14: a s 12(4) witness summons claim may be started in a District
Registry if the witness's attendance is required within its district. -/
abbrev mayStartInDistrictRegistry (k : OldLawClaim) (attendanceInDistrict : Bool) : Prop :=
  k = .witnessSummons1950s12_4 ∧ attendanceInDistrict = true

/-- r 62.15(1)–(4): the facts fixing a Section II time limit. -/
structure OldLawTiming where
  kind : OldLawClaim
  /-- The award was made and published to the parties. -/
  awardPublished : Date
  /-- r 62.15(4): when reasons material to a s 1(2) appeal were given, if
  later than publication. -/
  reasonsGiven : Option Date
  /-- r 62.15(2): when the arbitrator or umpire, or the other parties,
  consented in writing to a s 2(1) claim. -/
  consentGiven : Date
  deriving Repr

/-- r 62.15: the last day by which the claim must be made (or the appeal
filed) and the claim form served; `none` where r 62.15 sets no limit. -/
def OldLawTiming.lastDay (t : OldLawTiming) : Option Date :=
  match t.kind with
  | .remit1950s22 | .setAside1950s23 | .reasons1979s1_5 => some (t.awardPublished + 21)
  | .question1979s2_1 => some (t.consentGiven + 14)
  | .appeal1979s1_2 =>
    let start := match t.reasonsGiven with
      | some r => if t.awardPublished.num < r.num then r else t.awardPublished
      | none => t.awardPublished
    some (start + 21)
  | _ => none

/-- r 62.15(4): reasons given after publication can only extend the time for
a s 1(2) appeal, never shorten it. -/
theorem late_reasons_extend (t : OldLawTiming) (h : t.kind = .appeal1979s1_2) :
    ∃ d, t.lastDay = some d ∧ t.awardPublished.num + 21 ≤ d.num := by
  unfold OldLawTiming.lastDay
  rw [h]
  cases hr : t.reasonsGiven with
  | none => exact ⟨_, rfl, by simp⟩
  | some r =>
    by_cases hlt : t.awardPublished.num < r.num
    · refine ⟨r + 21, by simp [hlt], ?_⟩; simp; omega
    · exact ⟨t.awardPublished + 21, by simp [hlt], by simp⟩

/-- r 62.15(5)–(6): contents and enclosures of a Section II claim form. -/
structure OldLawClaimForm where
  /-- (5)(a). -/
  groundsStated : Bool
  /-- (5)(b): based on written evidence. -/
  basedOnEvidence : Bool
  evidenceServed : Bool
  /-- (5)(c): made with consent. -/
  madeWithConsent : Bool
  consentsServed : Bool
  /-- (6)(a): in a s 1(2) appeal, a statement of grounds specifying the
  relevant parts of the award and reasons. -/
  appealGroundsStatement : Bool
  /-- (6)(b): where permission is required, evidence that the question
  concerns a term or event that is not "one-off". -/
  permissionRequired : Bool
  notOneOffEvidence : Bool
  deriving Repr

def OldLawClaimForm.complete (isS1_2Appeal : Bool) (f : OldLawClaimForm) : Bool :=
  f.groundsStated && (!f.basedOnEvidence || f.evidenceServed)
    && (!f.madeWithConsent || f.consentsServed)
    && (!isS1_2Appeal || (f.appealGroundsStatement && (!f.permissionRequired || f.notOneOffEvidence)))

/-- r 62.15(7)–(8): evidence in reply, or a respondent's notice of
additional grounds for upholding the award, must be filed and served "not
less than 2 days before the hearing". This is a period of 5 days or less, so
r 2.8(4) excludes
weekends, bank holidays, Christmas Day and Good Friday. -/
abbrev twoDaysBeforeHearing (cal : Calendar) (hearing served : Date) : Prop :=
  atLeastDaysBefore cal 2 hearing served

/-- Award made and published Thursday 1 July 2027: remission or setting aside
must be sought by 22 July. If reasons material to a s 1(2) appeal are given
on 15 July, the time for the appeal runs to 5 August. -/
example : (OldLawTiming.mk .setAside1950s23 (ofYMD 2027 7 1) none (ofYMD 2027 7 1)).lastDay
    = some (ofYMD 2027 7 22) := by decide
example : (OldLawTiming.mk .appeal1979s1_2 (ofYMD 2027 7 1) (some (ofYMD 2027 7 15))
    (ofYMD 2027 7 1)).lastDay = some (ofYMD 2027 8 5) := by decide

/-- Hearing Tuesday 4 May 2027, the day after the Early May bank holiday:
evidence in reply is due by Wednesday 28 April 2027 (Thursday 29 and Friday
30 April are the two clear days). -/
example : lastDayBefore Calendar.englandWales 2 (ofYMD 2027 5 4) = some (ofYMD 2027 4 28) := by
  decide
example : twoDaysBeforeHearing Calendar.englandWales (ofYMD 2027 5 4) (ofYMD 2027 4 28) := by decide
example : ¬ twoDaysBeforeHearing Calendar.englandWales (ofYMD 2027 5 4) (ofYMD 2027 4 29) := by
  decide

/-- r 62.16: service out of the jurisdiction in Section II. Paragraph (4)
applies rr 6.40 to 6.46 to service under paragraph (1); justice.gov.uk prints
that sentence unnumbered and adds "(4) Omitted" [QA r62-16-4]. Paragraph (5)
reads "out of the jursidiction" on legislation.gov.uk, a spelling slip in
S.I. 2001/4015 as made; the sense is "jurisdiction" [QA r62-16-5]. -/
structure OldLawServiceOut where
  /-- (1)(i). -/
  governedByEnglishLaw : Bool
  /-- (1)(ii): held, being held or to be held within the jurisdiction. -/
  heldWithin : Bool
  /-- (2): a claim form seeking permission to enforce an award. -/
  enforcement : Bool
  /-- (3): written evidence of grounds and whereabouts. -/
  evidence : Bool
  permission : Bool
  deriving Repr

/-- r 62.16(1)–(3). -/
abbrev OldLawServiceOut.mayServe (s : OldLawServiceOut) : Prop :=
  s.permission = true ∧ s.evidence = true
    ∧ (s.governedByEnglishLaw = true ∨ s.heldWithin = true ∨ s.enforcement = true)

/-- Section II service out always needs permission (contrast r 62.5(2A)). -/
theorem oldLaw_needs_permission (s : OldLawServiceOut) (h : s.permission = false) :
    ¬ s.mayServe := by
  rintro ⟨h', -⟩; simp_all

/-! ## Section III: enforcement -/

/-- r 62.18(1): the provisions under which permission to enforce an award as
a judgment may be sought. -/
inductive EnforcementRoute
  | s66Act1996
  | s101Act1996
  | s26Act1950
  | s3_1aAct1975
  deriving DecidableEq, Repr

/-- r 62.18(6): the written evidence in support. -/
structure EnforcementEvidence where
  /-- (a)(i): arbitration agreement and original award (or copies). -/
  agreementAndAward : Bool
  /-- (a)(ii): documents required by s 102 of the 1996 Act. -/
  s102Documents : Bool
  /-- (a)(iii): documents required by s 4 of the 1975 Act. -/
  s4Documents1975 : Bool
  /-- (b): names and usual or last known residence or business of both
  parties (registered or principal address for a body corporate, (11)). -/
  namesAndAddresses : Bool
  /-- (c): that the award has not been complied with, or the extent of
  non-compliance. -/
  nonCompliance : Bool
  deriving Repr

/-- r 62.18(6): the evidence is complete for the route used. -/
def EnforcementEvidence.complete (r : EnforcementRoute) (e : EnforcementEvidence) : Bool :=
  (match r with
    | .s66Act1996 | .s26Act1950 => e.agreementAndAward
    | .s101Act1996 => e.s102Documents
    | .s3_1aAct1975 => e.s4Documents1975)
  && e.namesAndAddresses && e.nonCompliance

/-- r 62.18(1), (5), (6): an application for permission is properly made:
it may be made without notice in an arbitration claim form, with complete
evidence, and (for an agreed award within s 51(2)) stating that it is one. -/
abbrev applicationProper (r : EnforcementRoute) (e : EnforcementEvidence)
    (agreedAward statesAgreed : Bool) : Prop :=
  e.complete r = true ∧ (agreedAward = true → statesAgreed = true)

/-- r 62.18(7)(b): methods of serving the order. -/
inductive OrderService
  | personal
  /-- Sending a copy to the usual or last known place of residence or
  business (registered or principal address of a body corporate, (11)). -/
  | toResidenceOrBusiness
  | other
  deriving DecidableEq, Repr

/-- An order giving permission to enforce, and what followed. -/
structure EnforcementOrder where
  /-- (7)(a): drawn up by the claimant. -/
  drawnUpByClaimant : Bool
  serviceMethod : OrderService
  servedOn : Date
  /-- (8), (9): served out of the jurisdiction. -/
  outOfJurisdiction : Bool
  /-- (9): the last day of the period the court set for service out. -/
  courtSetPeriodEnd : Option Date
  /-- (10)(a)–(b): the order states the right to apply to set aside and the
  restriction on enforcement. -/
  statesRights : Bool
  /-- When the defendant applied to set the order aside, if at all. -/
  setAsideAppliedOn : Option Date
  /-- When that application was finally disposed of, if it has been. -/
  setAsideDisposedOn : Option Date
  /-- Whether that application succeeded. -/
  setAsideGranted : Bool
  deriving Repr

namespace EnforcementOrder

/-- r 62.18(7), (10): the order is properly drawn up and served. -/
abbrev compliant (o : EnforcementOrder) : Prop :=
  o.drawnUpByClaimant = true ∧ o.serviceMethod ≠ .other ∧ o.statesRights = true

/-- r 62.18(9): the last day of the period to apply to set aside: 14 days
after service or, if served out of the jurisdiction, the period the court
sets. Modelling choice: if the court sets no period for service out, 14 days
applies. -/
def periodEnd (o : EnforcementOrder) : Date :=
  if o.outOfJurisdiction then o.courtSetPeriodEnd.getD (o.servedOn + 14)
  else o.servedOn + 14

/-- r 62.18(9)(a): a set-aside application was made within the period. -/
def appliedInTime (o : EnforcementOrder) : Bool :=
  o.setAsideAppliedOn.any fun d => decide (o.servedOn.num ≤ d.num ∧ d.num ≤ o.periodEnd.num)

/-- r 62.18(9)(b): the award may be enforced on day `t`: after the end of the
period and, if an application was made within it, once it has been finally
disposed of (and the order not set aside).

Modelling choice: enforcement may begin on the day of final disposal. -/
abbrev mayEnforce (o : EnforcementOrder) (t : Date) : Prop :=
  o.periodEnd.num < t.num
  ∧ (o.appliedInTime = true →
      o.setAsideGranted = false ∧ o.setAsideDisposedOn.any (fun d => decide (d.num ≤ t.num)) = true)

/-- No enforcement within 14 days after service of an order served within the
jurisdiction. -/
theorem no_enforcement_within_14_days (o : EnforcementOrder) (h : o.outOfJurisdiction = false)
    (t : Date) (ht : t.num ≤ o.servedOn.num + 14) : ¬ o.mayEnforce t := by
  rintro ⟨h1, -⟩
  simp [periodEnd, h] at h1; omega

/-- A set-aside application made in time stays enforcement until it is finally
disposed of. -/
theorem pending_application_stays (o : EnforcementOrder) (ha : o.appliedInTime = true)
    (hd : o.setAsideDisposedOn = none) (t : Date) : ¬ o.mayEnforce t := by
  rintro ⟨-, h⟩
  simp [hd] at h
  exact absurd ha (by simp_all)

/-- A successful set-aside application ends enforcement under the order. -/
theorem set_aside_ends (o : EnforcementOrder) (ha : o.appliedInTime = true)
    (hg : o.setAsideGranted = true) (t : Date) : ¬ o.mayEnforce t := by
  rintro ⟨-, h⟩
  simp_all

end EnforcementOrder

/-- Order served personally on Monday 4 January 2027: the defendant may apply
until 18 January; enforcement may start on 19 January. -/
def exOrder : EnforcementOrder :=
  ⟨true, .personal, ofYMD 2027 1 4, false, none, true, none, none, false⟩

example : exOrder.compliant := by decide
example : exOrder.periodEnd = ofYMD 2027 1 18 := by decide
example : ¬ exOrder.mayEnforce (ofYMD 2027 1 18) := by decide
example : exOrder.mayEnforce (ofYMD 2027 1 19) := by decide
/-- An application made on 15 January and dismissed on 1 March 2027:
enforcement may start on 1 March. -/
def exOrderChallenged : EnforcementOrder :=
  { exOrder with setAsideAppliedOn := some (ofYMD 2027 1 15),
                 setAsideDisposedOn := some (ofYMD 2027 3 1) }
example : ¬ exOrderChallenged.mayEnforce (ofYMD 2027 2 28) := by decide
example : exOrderChallenged.mayEnforce (ofYMD 2027 3 1) := by decide
/-- A late application (20 January) does not trigger the r 62.18(9)(b)
restriction. -/
example : { exOrder with setAsideAppliedOn := some (ofYMD 2027 1 20) }.mayEnforce
    (ofYMD 2027 1 21) := by decide

/-! ### r 62.19: interest on awards -/

/-- r 62.19(1): the statement required to enforce post-award interest. -/
structure InterestStatement where
  /-- (a). -/
  simpleOrCompound : Bool
  /-- (b). -/
  dateFrom : Bool
  /-- (c): any rests (`true` if none were provided for). -/
  rests : Bool
  /-- (d). -/
  rate : Bool
  /-- (e)(i)–(ii): total to the date of the statement and the daily sum. -/
  calculation : Bool
  deriving Repr

def InterestStatement.complete (s : InterestStatement) : Bool :=
  s.simpleOrCompound && s.dateFrom && s.rests && s.rate && s.calculation

/-- r 62.19(1)–(2): a statement must be filed when enforcing an award of
interest relating (wholly or partly) to a period after the award, whenever
interest must be quantified to obtain or enforce a s 66 judgment or order. -/
abbrev interestStatementRequired (postAwardInterest quantificationNeeded : Bool) : Prop :=
  postAwardInterest = true ∧ quantificationNeeded = true

/-! ### r 62.20–62.21: registration -/

/-- r 62.20(1): an award from a territory to which Part I of the Foreign
Judgments (Reciprocal Enforcement) Act 1933 extends. -/
structure ForeignAward where
  /-- (a): made in a British overseas territory or other territory to which
  Part I of the 1933 Act extends. -/
  in1933ActTerritory : Bool
  /-- (b): Part II of the Administration of Justice Act 1920 extended there
  immediately before Part I of the 1933 Act. -/
  aja1920PreviouslyExtended : Bool
  /-- (c): enforceable there in the same manner as a local judgment. -/
  enforceableAsLocalJudgment : Bool
  deriving Repr

/-- r 62.20(1): rr 74.1–74.7 and 74.9 apply to the award as to a judgment,
with the r 62.20(2) modifications (place of the award for "State of
origin"; evidence of local enforceability). -/
abbrev ForeignAward.part74Applies (a : ForeignAward) : Prop :=
  a.in1933ActTerritory = true ∧ a.aja1920PreviouslyExtended = true
    ∧ a.enforceableAsLocalJudgment = true

/-- r 62.20(1)–(2)(b): the written evidence for registering the award is the
r 74.4 evidence (`Part74.Evidence`) together with a statement that, to the
best of the maker's information or belief, the award has become enforceable
in the place where it was made in the same manner as a local judgment.

Modelling choice: r 62.20 does not name the registration regime of r 74.3.
The award comes from a territory to which Part I of the 1933 Act extends
(r 62.20(1)(a)), so the r 74.4 requirements are those for a 1933 Act
judgment (`Part74.Regime.act1933`). -/
abbrev foreignAwardEvidenceComplete (e : Part74.Evidence) (statesEnforceable : Bool) : Prop :=
  e.complete .act1933 false ∧ statesEnforceable = true

/-- Through r 74.4(4)(a), the award must be a money award. -/
theorem foreignAward_evidence_needs_money (e : Part74.Evidence) (b : Bool)
    (h : e.moneyJudgment = false) : ¬ foreignAwardEvidenceComplete e b :=
  fun hc => Part74.act1933_needs_money e false h hc.1

/-- r 62.21(2): the provisions of Part 74 applied to ICSID awards (under the
Arbitration (International Investment Disputes) Act 1966), as they apply to
a judgment to which Part I of the 1933 Act applies
(`Part74.Regime.act1933`). -/
def icsidPart74Provisions : List String :=
  ["74.1", "74.3", "74.4(1)", "74.4(2)(a)-(d)", "74.4(4)", "74.6 except (3)(c)-(e)", "74.9(3)"]

/-- r 62.21(3): an application to register an ICSID award uses the Part 8
procedure. -/
def icsidRegistrationProcedure : Nat := 8

/-- r 62.21(4): the evidence for registration of an ICSID award. -/
structure IcsidEvidence where
  /-- (a): the award certified under the Convention (instead of a judgment). -/
  certifiedAward : Bool
  /-- (b): the r 74.4 evidence, of which (4)(b) requires the matters in
  r 74.4(2)(a)–(d) (`icsidPart74Matters`). -/
  part74 : Part74.Evidence
  /-- (b)(i): whether enforcement is stayed under the Convention. -/
  stayStated : Bool
  /-- (b)(ii): any application under the Convention that might lead to a
  stay. -/
  pendingApplicationsStated : Bool
  deriving Repr

/-- r 74.4(2)(a)–(d), as required by r 62.21(4)(b): the creditor's name and
address for service, the debtor's name and address if known, and the grounds
of the right to enforce ((a)–(c)); and, for a money award, the amount
unsatisfied ((d)). -/
def icsidPart74Matters (e : Part74.Evidence) : Bool :=
  e.partiesAndGrounds && (!e.moneyJudgment || e.amountUnsatisfied)

def IcsidEvidence.complete (e : IcsidEvidence) : Bool :=
  e.certifiedAward && icsidPart74Matters e.part74 && e.stayStated && e.pendingApplicationsStated

/-- r 62.21(5): the court may stay enforcement of a registered ICSID award
where enforcement is stayed under the Convention, or an application that
might lead to a stay has been made. -/
abbrev icsidMayStay (stayedUnderConvention applicationPending : Bool) : Prop :=
  stayedUnderConvention = true ∨ applicationPending = true

end Part62
end CPR
