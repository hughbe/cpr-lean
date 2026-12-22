import CPR.Part16.Main
import CPR.Part07.Rest

/-!
# Practice Direction 7A: How to start proceedings – the claim form

Supplements CPR Part 7.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part07/pd_part07a>,
page "Updated: Monday, 14 August 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                    | Status |
|-----------|------------------------------------------------------------|--------|
| 1         | Concurrent jurisdiction                                    | structural |
| 2.1–2.3   | High Court thresholds; enactments                          | formalised (linked to r 16.3(5)) |
| 2.4       | Factors for starting in the High Court                     | structural |
| 2.5       | Any County Court hearing centre; wrong centre              | structural |
| 2.6       | (Omitted)                                                  | omitted (the page prints "Omitted") |
| 2.7       | Habeas corpus and judicial review: High Court, King's Bench Division | formalised |
| 2.8       | Other practice directions                                  | structural |
| 2.9–2.10  | Defamation, tolls and franchises; media and communications claims | formalised |
| 2.11      | Human Rights Act claims                                    | formalised (linked to r 7.11) |
| 3.1–3.2   | Form N1                                                    | formalised |
| 3.3       | Notice under r 6.34 for claims under the 1982 Act and the Judgments Regulation | formalised |
| 3.4       | High Court claim form statements                           | formalised (linked to r 16.3(5)) |
| 3.5       | Personal injury: pain, suffering and loss of amenity       | formalised (compared with r 16.3(3)) |
| 3.6       | Housing disrepair                                          | formalised (linked to r 16.3(4)) |
| 4.1–4.2   | Title of proceedings                                       | formalised |
| 5.1–5.2   | Money claims sent to the Civil National Business Centre    | formalised |
| 6.1–6.5   | Start of proceedings; date the claim is "brought"          | formalised (6.2–6.4 structural) |
| 7.1–7.3   | Partnerships                                               | formalised |
| 8.1–8.3   | Partnership membership statements                          | formalised |
| 9.1–9.2   | Persons carrying on business in another name               | formalised |
| 10.1–10.2 | Statement of truth                                         | structural |
| 11.1–11.2 | Extension of time for serving the claim form               | formalised (linked to r 7.6) |

Counts: 16 formalised, 0 partial, 5 structural, 1 omitted.

## Source check

The rules and enactments cited (rr 6.34, 7.2, 7.6, 10.5(5), 32.14;
Parts 6, 8, 23, 30, 32, 49, 54, 58–62; Sch 1 para 2(a)–(b) to the Senior
Courts Act 1981; s 4 Human Rights Act 1998) are current to 14 December 2026,
and the references to them are correct except as follows. Points in the
text:

* [QA pd07a-para5-2] Para 5.2 applies "In proceedings referred to in
  paragraph 4A.1". PD 7A has no paragraph 4A.1. The proceedings sent to the
  Civil National Business Centre on form N1 are those in para 5.1
  (`preferredCentreRequired`).
* [QA pd07a-para2-2] Para 2.2 cites "paragraph 9 of the High Court and
  County Courts Jurisdiction Order 1991 (S.I. 1991/724 as amended)" for how
  the value of a claim is determined. The provisions of the Order are
  articles. Article 9 (legislation.gov.uk, no outstanding effects) reads
  "For the purposes of Articles 4A and 5, the value of the claim shall be
  calculated in accordance with rule 16.3(6) of the Civil Procedure Rules
  1998." (`valueAllowsHighCourt`).
* [QA pd07a-para3-3] Para 3.3 applies where the court has power to deal
  with the claim under "(a) the Civil Jurisdiction and Judgments Act 1982;
  and (b) the Judgments Regulation" (Regulation (EU) No 1215/2012). Since
  31 December 2020 the Judgments Regulation is not part of the law applied
  by the courts of England and Wales on jurisdiction (S.I. 2019/521
  reg 4(16) omitted r 6.33(1) and substituted in r 6.33(2) a reference to
  sections 15A to 15E of the 1982 Act), so limb (b) can never be met. If
  (a) and (b) are two conditions, para 3.3 has no case to apply to
  (`para3_3_inert`); if they are two kinds of claim, limb (b) is spent
  (`para3_3_readings_differ`). Rule 6.34 requires the notice in any case.
* [QA pd07a-para3-5] Para 3.5 requires a County Court personal injury claim
  form to state whether the claimant expects more than £1,000 for pain,
  suffering and loss of amenity. r 16.3(3)–(3AA) requires the statement to be
  made against £1,500, £5,000 or £1,000 according to the kind of claim, the
  figures of the small claims limits in r 26.9(1)(a)(ii). See
  `para3_5_differs`.
-/

namespace CPR
namespace PD07A

open Date Part02 Part07 Part16

/-! ## Paras 1–2.11: where to start proceedings -/

/-- Para 2.3: what an enactment requires about the court. -/
inductive EnactmentRequires
  | nothing
  | highCourt
  | countyCourt
  deriving DecidableEq, Repr

/-- The facts about a claim that decide where it may be started. -/
structure Claim where
  /-- Paras 2.1–2.2: the claim is for damages or a specified sum. -/
  moneyClaim : Bool
  /-- Para 2.2: the claim includes damages for personal injuries. -/
  personalInjury : Bool
  /-- Paras 2.1–2.2: the value of the claim, in pence, determined under
  art 9 of the High Court and County Courts Jurisdiction Order 1991. -/
  value : Nat
  /-- Para 2.3. -/
  enactment : EnactmentRequires
  /-- Para 2.7: a matter within Sch 1 para 2(a) or (b) to the Senior Courts
  Act 1981 (habeas corpus; judicial review). -/
  kbdMatter : Bool
  /-- Para 2.9: a claim for damages or another remedy for libel or slander,
  or a claim in which the title to any toll, fair, market or franchise is in
  question. -/
  para2_9 : Bool
  /-- Para 2.9: the parties have agreed in writing to the County Court. -/
  writtenAgreement : Bool
  /-- Para 2.10: a claim relating to media and communications work. -/
  media : Bool
  /-- Para 2.11(2), r 7.11(1): damages under the Human Rights Act 1998 in
  respect of a judicial act. -/
  judicialAct : Bool
  deriving DecidableEq, Repr

/-- Paras 2.1–2.2: the value test for starting a money claim in the High
Court: more than £100,000, or £50,000 or more where the claim includes
personal injuries.

[QA pd07a-para2-2] Para 2.2 says that "paragraph 9" of the High Court and
County Courts Jurisdiction Order 1991 describes how the value is
determined. The provision is article 9, which applies r 16.3(6). -/
def valueAllowsHighCourt (pi : Bool) (v : Nat) : Bool :=
  if pi then decide (pounds 50000 ≤ v) else decide (pounds 100000 < v)

/-- The courts in which proceedings may be started. -/
abbrev Court := Part07.Court

/-- Paras 1–2.11: the claim may be started in court `k`.

Modelling choice: para 2.4 (factors pointing to the High Court) and para 2.5
(County Court hearing centres) are guidance and add no condition. Paras 2.1
and 2.2 apply only to money claims. Para 2.2 is read as the whole value test
for a claim that includes damages for personal injuries, and para 2.1 as the
test for any other money claim. Para 2.10(1) disapplies para 2.1 for media
and communications claims; it does not mention para 2.2, so a media claim
that includes damages for personal injuries still has to meet para 2.2. -/
def mayStartIn (c : Claim) : Court → Bool
  | .highCourt =>
      c.enactment != .countyCourt &&
        (c.enactment == .highCourt || c.kbdMatter || c.judicialAct
          || (c.media && !c.personalInjury)
          || !c.moneyClaim || valueAllowsHighCourt c.personalInjury c.value)
  | .countyCourt =>
      c.enactment != .highCourt && !c.kbdMatter && !c.judicialAct
        && (!c.para2_9 || c.writtenAgreement)

/-- An ordinary contract debt claim. -/
def debt (v : Nat) : Claim :=
  ⟨true, false, v, .nothing, false, false, false, false, false⟩

/-- Para 2.1: a debt of exactly £100,000 may not be started in the High
Court; one of £100,000.01 may. -/
example : mayStartIn (debt (pounds 100000)) .highCourt = false ∧
    mayStartIn (debt (pounds 100000 + 1)) .highCourt = true := by decide

/-- Para 2.2: a personal injury claim of exactly £50,000 may be started in
the High Court. -/
example : mayStartIn (⟨true, true, pounds 50000, .nothing, false, false, false, false, false⟩ : Claim) .highCourt = true := by
  decide

/-- Para 2.9: a libel claim may be started in the County Court only with the
parties' written agreement; para 2.10 lets it start in the High Court
whatever its value. -/
example :
    let libel : Claim := ⟨true, false, pounds 10000, .nothing, false, true, false, true, false⟩
    mayStartIn libel .countyCourt = false ∧
      mayStartIn { libel with writtenAgreement := true } .countyCourt = true ∧
      mayStartIn libel .highCourt = true := by
  decide

/-- Paras 2.2 and 2.10(1): a media and communications claim that includes
damages for personal injuries, valued at £20,000, may not be started in the
High Court, because para 2.10(1) disapplies only para 2.1. At £50,000 it
may. -/
example :
    let c : Claim := ⟨true, true, pounds 20000, .nothing, false, false, false, true, false⟩
    mayStartIn c .highCourt = false ∧
      mayStartIn { c with value := pounds 50000 } .highCourt = true := by
  decide

/-- Para 2.11(2) and r 7.11(1): a Human Rights Act damages claim for a
judicial act cannot be started in the County Court. The PD rule and
`Part07.HRAClaim.mayBringIn` agree. -/
theorem judicial_act_high_court (c : Claim) (h : c.judicialAct = true) :
    mayStartIn c .countyCourt = false ∧ ¬ (HRAClaim.mk true).mayBringIn .countyCourt := by
  refine ⟨by simp [mayStartIn, h], HRAClaim.judicial_not_county _ rfl⟩

/-- Para 2.7: habeas corpus and judicial review are never started in the
County Court. -/
theorem kbd_not_county (c : Claim) (h : c.kbdMatter = true) :
    mayStartIn c .countyCourt = false := by
  simp [mayStartIn, h]

/-- Para 2.1, against r 16.3(5): a claim whose value allows the High Court
under paras 2.1–2.2 can always carry a statement that permits issue there
under r 16.3(5)(a) or (c). -/
theorem value_test_matches_16_3_5 (pi : Bool) (v : Nat) (h : valueAllowsHighCourt pi v = true) :
    (HighCourtStatement.mk (!pi) false pi false).permitsIssue pi v := by
  cases pi <;> simp_all [valueAllowsHighCourt, HighCourtStatement.permitsIssue]

/-- Para 2.4: the factors that point to the High Court (structural). -/
structure HighCourtFactors where
  /-- (1) the financial value of the claim and the amount in dispute. -/
  financialValue : Bool
  /-- (2) the complexity of the facts, legal issues, remedies or procedures. -/
  complexity : Bool
  /-- (3) the importance of the outcome to the public in general. -/
  publicImportance : Bool
  deriving DecidableEq, Repr

/-- Para 2.4: the claim "should" be started in the High Court where, by
reason of any of the factors, the claimant believes it ought to be dealt
with by a High Court judge (subject to paras 2.1–2.2). -/
def shouldStartInHighCourt (f : HighCourtFactors) (claimantBelieves : Bool) : Bool :=
  (f.financialValue || f.complexity || f.publicImportance) && claimantBelieves

/-- Para 2.10(3): a media claim started in the High Court that should have
been started in the County Court will normally be transferred on the court's
own initiative. -/
def normallyTransferred (media startedInHC shouldHaveBeenCC : Bool) : Bool :=
  media && startedInHC && shouldHaveBeenCC

/-! ## Paras 3.1–3.6: the claim form -/

/-- Paras 3.1–3.2: the form to start a Part 7 claim: N1, unless another
practice direction requires another form. -/
def claimFormRequired (otherPDForm : Option String) : String := otherPDForm.getD "N1"

/-- Para 3.3: the claim form must be filed and served with the r 6.34 notice
where the court has power under "(a) the Civil Jurisdiction and Judgments
Act 1982; and (b) the Judgments Regulation".

Modelling choice: (a) and (b) are joined by "and", and this definition
takes them as two conditions that must both be met. The other reading, in
which they are two kinds of claim, is `para3_3AppliesEither`.

[QA pd07a-para3-3] The Judgments Regulation no longer applies in England and
Wales on jurisdiction, so `underJudgmentsRegulation` is always `false`. -/
def para3_3Applies (underCJJA underJudgmentsRegulation : Bool) : Bool :=
  underCJJA && underJudgmentsRegulation

/-- Para 3.3 on the other reading: it applies to a claim within (a) and to a
claim within (b). -/
def para3_3AppliesEither (underCJJA underJudgmentsRegulation : Bool) : Bool :=
  underCJJA || underJudgmentsRegulation

/-- On the reading that (a) and (b) must both be met, para 3.3 can no longer
apply. -/
theorem para3_3_inert (a : Bool) : para3_3Applies a false = false := by
  cases a <;> rfl

/-- The two readings differ for a claim within the 1982 Act: on the first
para 3.3 does not apply to it, on the second it does. On the second reading
limb (b) adds nothing. -/
theorem para3_3_readings_differ :
    para3_3Applies true false = false ∧ para3_3AppliesEither true false = true ∧
      ∀ a, para3_3AppliesEither a false = a := by
  refine ⟨rfl, rfl, fun a => by cases a <;> rfl⟩

/-- Para 3.4: the statements a High Court claim form for damages or an
unspecified sum must contain. -/
structure Para3_4 where
  /-- (1) the claimant expects to recover more than £100,000 (or £50,000 or
  more for personal injuries). -/
  expectsAboveThreshold : Bool
  /-- (2) an enactment provides that the claim may only be started in the
  High Court, and the enactment is specified. -/
  enactmentOnlyHighCourt : Bool
  /-- (3) the claim is to be in a specialist High Court list, which is
  specified. -/
  specialistList : Bool
  deriving DecidableEq, Repr

/-- The r 16.3(5) statement that corresponds to a para 3.4 statement. -/
def Para3_4.toRule (s : Para3_4) (pi : Bool) : HighCourtStatement :=
  ⟨s.expectsAboveThreshold && !pi, s.enactmentOnlyHighCourt, s.expectsAboveThreshold && pi,
    s.specialistList⟩

/-- Para 3.4 asks no more than r 16.3(5): where the expectation stated under
para 3.4(1) is true, the claim form also meets r 16.3(5). -/
theorem para3_4_meets_rule (s : Para3_4) (pi : Bool) (v : Nat)
    (h : s.expectsAboveThreshold = true) (hv : valueAllowsHighCourt pi v = true) :
    (s.toRule pi).permitsIssue pi v := by
  cases pi <;> simp_all [Para3_4.toRule, valueAllowsHighCourt, HighCourtStatement.permitsIssue]

/-- Para 3.5: the statement about damages for pain, suffering and loss of
amenity: `true` means "not more than £1,000".

[QA pd07a-para3-5] r 16.3(3)–(3AA) uses other figures. -/
def pslaStatementPD (expectedPSLA : Nat) : Bool := decide (expectedPSLA ≤ pounds 1000)

/-- A tripping claim (not a road traffic accident) in which the claimant
expects £1,200 for pain, suffering and loss of amenity: under para 3.5 the
claim form says "more than £1,000"; under r 16.3(3) it says "not more than
£1,500". The same expectation gives opposite statements. -/
theorem para3_5_differs :
    pslaStatementPD (pounds 1200) = false ∧
      (PIClaim.mk false (ofYMD 2027 1 4) false false false).pslaStatement (pounds 1200) = true := by
  decide

/-- The two statements agree only for road traffic accident claims to which
r 26.10 applies (threshold £1,000). -/
theorem para3_5_agrees_r26_10 (c : PIClaim) (h1 : c.roadTrafficAccident = true)
    (h2 : c.rule26_10Applies = true) (v : Nat) : c.pslaStatement v = pslaStatementPD v := by
  simp [PIClaim.pslaStatement, PIClaim.pslaThreshold, h1, h2, pslaStatementPD]

/-- Para 3.6: in a housing disrepair claim started in the County Court, the
two statements are those of r 16.3(4). -/
def repairStatementsPD (repairCost otherDamages : Nat) : Bool × Bool :=
  (decide (repairCost ≤ pounds 1000), decide (otherDamages ≤ pounds 1000))

theorem repairStatements_match (r d : Nat) :
    repairStatementsPD r d = (decide (r ≤ pounds 1000), decide (d ≤ pounds 1000)) ∧
      repairStatements r d = (decide (r ≤ pounds 1000), decide (d ≤ pounds 1000)) := by
  simp [repairStatementsPD, repairStatements]

/-- Para 3.6: if either amount is more than £1,000 the small claims track is
not the normal track. -/
def smallClaimsNormalTrack (repairCost otherDamages : Nat) : Bool :=
  (repairStatementsPD repairCost otherDamages).1 && (repairStatementsPD repairCost otherDamages).2

/-! ## Paras 4.1–4.2: title of proceedings -/

/-- Para 4.1: the title of the proceedings on every statement of case. -/
structure Title where
  /-- (1) the identifying number. -/
  number : Bool
  /-- (2) the court or Division. -/
  court : Bool
  /-- (3) the full name of each party (as PD 16 para 2.4 describes). -/
  fullNames : Bool
  /-- (4) each party's status (claimant or defendant). -/
  statuses : Bool
  deriving DecidableEq, Repr

def Title.complete (t : Title) : Bool := t.number && t.court && t.fullNames && t.statuses

/-- Para 4.2: parties of one status are listed as "1.", "2.", and so on. -/
def numbered : Nat → List String → List String
  | _, [] => []
  | n, x :: xs => (toString n ++ ". " ++ x) :: numbered (n + 1) xs

/-- Para 4.2: the title of a claim with several claimants and defendants. -/
def titleLines (claimants defendants : List String) : List String :=
  numbered 1 claimants ++ ["and"] ++ numbered 1 defendants

example : titleLines ["A Ltd", "B Ltd"] ["C"] = ["1. A Ltd", "2. B Ltd", "and", "1. C"] := by
  decide

/-! ## Paras 5.1–5.2: claims sent to the Civil National Business Centre -/

/-- Para 5.1: the address to which form N1 is sent. -/
def cnbcAddress : String :=
  "Civil National Business Centre, St Katharine's House, 21-27 St Katharine's Street, " ++
  "Northampton, NN1 2LH, DX 702885 Northampton 7"

/-- Para 5.1: the facts that decide whether form N1 goes to the Civil National
Business Centre. -/
structure CNBCClaim where
  /-- (1)(a) started in the County Court under Part 7. -/
  countyCourtPart7 : Bool
  /-- (1)(b) a claim only for money, specified or unspecified. -/
  moneyOnly : Bool
  /-- (1)(c) special procedures are provided for it in the CPR or practice
  directions. -/
  specialProcedure : Bool
  /-- (2) the special procedure is that of PD 49D (recovery of taxes and
  duties), which does not count. -/
  pd49D : Bool
  deriving DecidableEq, Repr

/-- Para 5.1: form N1 must be sent to the Civil National Business Centre. -/
def CNBCClaim.sendToCNBC (c : CNBCClaim) : Bool :=
  c.countyCourtPart7 && c.moneyOnly && (!c.specialProcedure || c.pd49D)

/-- Para 5.1(2): a PD 49D claim for taxes goes to the Centre. -/
theorem pd49D_to_cnbc : CNBCClaim.sendToCNBC ⟨true, true, true, true⟩ = true := rfl

/-- Para 5.2: the claimant must specify a preferred hearing centre on form N1.

Modelling choice: [QA pd07a-para5-2] para 5.2 refers to "paragraph 4A.1",
which does not exist. It is read as referring to the claims sent to the
Civil National Business Centre under para 5.1. -/
def preferredCentreRequired (c : CNBCClaim) : Bool := c.sendToCNBC

/-! ## Paras 6.1–6.5: start of proceedings -/

/-- Para 6.1: the date on which a claim is "brought" for the Limitation Act
1980: the date the claim form was received in the court office, if earlier
than the date of issue (r 7.2). -/
def broughtOn (received issued : Date) : Date :=
  if received.num < issued.num then received else issued

/-- The claim is never "brought" later than it is issued. -/
theorem brought_not_after_issue (r i : Date) : (broughtOn r i).num ≤ i.num := by
  unfold broughtOn; split <;> omega

/-- Para 6.1: the claim is in time for a limitation period ending on
`expiry`. -/
def inTimeForLimitation (received issued expiry : Date) : Bool :=
  decide ((broughtOn received issued).num ≤ expiry.num)

/-- Para 6.1 with r 7.2: a claim form received on Friday 28 May 2027 and
issued on Wednesday 2 June 2027 is brought on 28 May, so it is in time for a
limitation period ending on Monday 31 May 2027, although proceedings start
(r 7.2) only on 2 June. -/
example : inTimeForLimitation (ofYMD 2027 5 28) (ofYMD 2027 6 2) (ofYMD 2027 5 31) = true ∧
    ¬ ClaimFormRecord.startedBy ⟨ofYMD 2027 5 28, some (ofYMD 2027 6 2)⟩ (ofYMD 2027 5 31) := by
  decide

/-- Para 6.5: a claim against the estate of a deceased defendant without a
grant is issued against "the personal representatives of A.B. deceased";
the claimant should apply for a person to represent the estate before the
period for service of the claim form expires (r 7.5(1)). -/
def representativeApplicationInTime (issued applied : Date) : Bool :=
  decide (applied.num ≤ (lastDayForStep issued).num)

/-- Para 6.5: for a claim form issued on 2 June 2027 the application should
be made by 2 October 2027. -/
example : representativeApplicationInTime (ofYMD 2027 6 2) (ofYMD 2027 10 2) = true ∧
    representativeApplicationInTime (ofYMD 2027 6 2) (ofYMD 2027 10 3) = false := by decide

/-! ## Paras 7–8: partnerships -/

/-- Para 7.1: the facts about a claim by or against partners. -/
structure PartnershipClaim where
  /-- Two or more persons who were business partners ("partners" includes
  persons claiming to be, or alleged to be, partners: para 7.2). -/
  partners : Bool
  /-- They carried on the partnership business within the jurisdiction when
  the cause of action accrued. -/
  businessWithin : Bool
  /-- Para 7.3: the partnership has a name. -/
  hasName : Bool
  /-- Para 7.3: it is inappropriate to use the name. -/
  inappropriate : Bool
  deriving DecidableEq, Repr

/-- Para 7.1: paras 7 and 8 apply. -/
def PartnershipClaim.applies (p : PartnershipClaim) : Bool := p.partners && p.businessWithin

/-- Para 7.3: the claim must be brought in or against the firm name used when
the cause of action accrued. -/
def PartnershipClaim.mustUseFirmName (p : PartnershipClaim) : Bool :=
  p.applies && p.hasName && !p.inappropriate

/-- Para 8.2: a partnership membership statement requested on `received` and
provided on `provided` is in time if provided within 14 days of receipt of
the request. -/
abbrev membershipStatementInTime (cal : Calendar) (received provided : Date) : Prop :=
  withinDaysAfter cal 14 received provided

theorem membershipStatementInTime_iff (cal : Calendar) (r p : Date) :
    membershipStatementInTime cal r p ↔ r.num ≤ p.num ∧ p.num ≤ r.num + 14 :=
  withinDaysAfter_long cal (by decide) r p

/-- Para 8.1, 8.3: the statement gives the names and last known places of
residence of all partners at the date of accrual specified in the
request. -/
structure MembershipStatement where
  written : Bool
  allNames : Bool
  lastKnownResidences : Bool
  /-- Para 8.3: the request specified the date of accrual. -/
  requestSpecifiedDate : Bool
  deriving DecidableEq, Repr

def MembershipStatement.complete (m : MembershipStatement) : Bool :=
  m.written && m.allNames && m.lastKnownResidences && m.requestSpecifiedDate

/-- A request received on Monday 1 March 2027 must be met by Monday 15 March
2027. -/
example : membershipStatementInTime Calendar.englandWales (ofYMD 2027 3 1) (ofYMD 2027 3 15) ∧
    ¬ membershipStatementInTime Calendar.englandWales (ofYMD 2027 3 1) (ofYMD 2027 3 16) := by
  decide

/-! ## Para 9: business names -/

/-- Para 9.1: the conditions for suing an individual in a business name. -/
structure BusinessName where
  /-- (1) the claim is against an individual. -/
  againstIndividual : Bool
  /-- (2) the individual carries on business within the jurisdiction (even
  if not personally within it). -/
  businessWithin : Bool
  /-- (3) the business is carried on in a name other than the individual's
  own. -/
  otherName : Bool
  deriving DecidableEq, Repr

/-- Para 9.2: the claim may be brought against the business name as if it
were the name of a partnership. -/
def BusinessName.mayUse (b : BusinessName) : Bool :=
  b.againstIndividual && b.businessWithin && b.otherName

/-! ## Para 10: statement of truth (structural)

Para 10.1 refers to the form in PD 22 para 2.1; para 10.2 draws attention to
r 32.14. -/

/-! ## Para 11: extension of time for serving the claim form -/

/-- Para 11.2: the evidence in support of an application under r 7.6. -/
structure ExtensionEvidence where
  /-- (1) all the circumstances relied on. -/
  circumstances : Bool
  /-- (2) the date of issue of the claim. -/
  dateOfIssue : Bool
  /-- (3) the expiry date of any r 7.6 extension. -/
  expiryOfExtension : Bool
  /-- (4) a full explanation of why the claim has not been served. -/
  explanation : Bool
  deriving DecidableEq, Repr

def ExtensionEvidence.complete (e : ExtensionEvidence) : Bool :=
  e.circumstances && e.dateOfIssue && e.expiryOfExtension && e.explanation

/-- Para 11.1: the application is made under Part 23 and supported by
evidence; with r 7.6 it is in order where the power exists and the evidence
has the para 11.2 contents. -/
abbrev extensionInOrder (a : ExtensionApplication) (e : ExtensionEvidence) : Prop :=
  a.courtMayExtend ∧ e.complete = true

/-- Para 11 adds requirements to r 7.6 and removes none, so an application
in order under para 11 meets r 7.6. -/
theorem extensionInOrder_rule (a : ExtensionApplication) (e : ExtensionEvidence)
    (h : extensionInOrder a e) : a.courtMayExtend := h.1

end PD07A
end CPR
