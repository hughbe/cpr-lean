import CPR.Part02.Interpretation
import CPR.Part25.Main
import CPR.Basic.Track

/-!
# Practice Direction 2B: Allocation of cases to levels of judiciary

Supplements CPR Part 2 (r 2.4).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part02/pd_part02b>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).
"Business and Property Division" is the name used by Part 57A as
substituted by S.I. 2026/817 (1 October 2026).

| Para      | Subject                                                       | Status |
|-----------|---------------------------------------------------------------|--------|
| 1.1–1.1A  | Scope; r 2.4; Circuit and District Judges in the County Court | formalised (linked to `Part02.CourtAct`) |
| 1.1B–1.1C | Other jurisdiction; directions of the heads; family proceedings | structural |
| 1.2       | Referral by a Master or District Judge to a Judge             | structural |
| 1.3       | Who counts as a Circuit Judge or District Judge in the County Court | formalised |
| 2         | Search orders, freezing orders and ancillary orders: Judge only | formalised (linked to r 25.5(4)) |
| 3.1–3.1A  | Orders a Master or District Judge may not make; Administrative Court Masters | formalised |
| 4.1       | Early trials: consultation                                    | formalised |
| 6.1–6.2   | Assignment of claims to Masters                               | structural |
| 7         | Cross-examination on assets after a freezing order            | formalised |
| 7A        | Human rights claims a deputy, Master or District Judge may not try | formalised |
| 7B.1–7B.4 | Business and Property Division: consent requirements          | partial (para 7B.2(a)(i) threshold and para 7B.3 modelled; paras 7B.1, 7B.2(a)(ii)–(e) and 7B.4 not modelled) |
| 8.1–8.4   | County Court injunctions, committal, freezing orders          | partial (paras 8.2 and 8.4(2) not modelled) |
| 9–10      | Homelessness appeals; para 3.1(d)–(e) proceedings             | formalised |
| 11.1–11.2 | Trials and assessments of damages by District Judges          | partial (para 11.1(b)–(d) not modelled) |
| 12        | Other proceedings allocated by enactment                      | formalised |
| 13, 14.2  | Distribution of business; another District Judge may deal with an assigned case | structural |
| 14.1      | Who arranges the assignment of proceedings to District Judges | formalised |
| 15        | Discrimination claims against public authorities              | formalised |

Counts: 11 formalised, 3 partial, 4 structural, 0 omitted.

## Source check

Rules cited: r 2.4 (`Part02.CourtAct.mayPerform`), r 25.1(1)(f)–(h) (freezing
injunction, asset information, search order: `Part25.Remedy`), r 25.5(4)
(`Part25.mayGrantSearchOrFreezing`), r 47.21 (appeal from an authorised
court officer), r 8.9(c) (Part 8 claims treated as allocated to the
multi-track). All are current on legislation.gov.uk to 14 December 2026.
Enactments are cited from legislation.gov.uk as it stood on 18 December 2026.

* [QA pd02b-para1-1b] Para 1.1B refers to "Part 26, paragraphs 12.1-10".
  Practice Direction 26 (in force from 1 October 2023) has paragraphs 1 to
  24 and no paragraph 12.1; its para 12 is about summary disposal on the
  court's own initiative, and its para 24 is headed "Jurisdiction of Masters
  and District Judges".
* [QA pd02b-para3-1-g] Para 3.1(g) is lettered "g)", with no opening
  bracket.
* [QA pd02b-para7] Para 7 refers to "a freezing order under rule 25.1(f)";
  the freezing injunction is r 25.1(1)(f).
* [QA pd02b-para8-1-c] Para 8.1(c)(i) cites "sections 36A, 26B or 26C or
  91(3) of the Anti-social Behaviour Act 2002". The parenting order
  provisions are ss 26A–26C of the Anti-social Behaviour Act 2003; there is
  no Act of 2002 of that name. Section 91 of the 2003 Act was repealed for
  England on 6 April 2007. Para 8.1(c)(ii) cites "section 27(3) of the Police
  and Justice Act 2009"; the Act is the Police and Justice Act 2006.
* [QA pd02b-para8-1-d] Paras 8.1(d) and 8.2 refer to "Part Al" (letter l)
  of the Anti-social Behaviour, Crime and Policing Act 2014; the Part on
  respect orders is Part A1.
* [QA pd02b-para10] Para 10 reads "The proceedings specified paragraph
  3.1(d) and (e) above"; "in" is missing.
* [QA pd02b-para11-1-a] Para 11.1(a)(v) excepts claims "under section 45(2)
  of the Matrimonial Causes Act 1973", repealed by the Family Law Act 1986
  (s 68(2), Sch 2); para 11.1(a)(vi) excepts claims "under section 35, 38 or
  40 of the Fair Trading Act 1973", repealed with the rest of ss 34–42 on
  20 June 2003 by the Enterprise Act 2002.
* [QA pd02b-para12-3-a] Para 12(3)(a) reads "the County Court's Act 1984".
* [QA pd02b-para12-3-d] Para 12(3)(d) cites "paragraphs 6 and 7 of the Local
  Authorities and Transport for London Act 2003". The Act is the London Local
  Authorities and Transport for London Act 2003 (2003 c. iii), which has
  four Schedules; the county court provisions are paragraphs 6 and 7 of
  Schedule 1, and para 12(3)(d) names no Schedule. Para 12(3)(e) cites the
  "Tribunals Courts and Enforcement Act 2007", without the comma in the
  short title.
* [QA pd02b-para14-1] Para 14.1 reads "in cases proceeding in the BPD DRS".
  Rule 57A.1(b) defines "BPD DR", and r 57A.1(c)(ii) writes the plural
  "the BPD DRs". PD 2B does not define either term.
* [QA pd02b-para15] Para 15 allocates claims of indirect discrimination
  unlawful "under section 19B of the Race Relations Act 1976". The 1976 Act was
  repealed by the Equality Act 2010 (s 211(2), Sch 27 Pt 1), from 1 October
  2010.
* [QA pd02b-contents] The contents table gives "Other pre-trial Orders and
  Interim Remedies" as para 10.1 and "Other Proceedings" as para 12.1, but
  the body numbers them 10 and 12. The heading before para 8.1 reads
  "Injunctions, Anti-social Behaviour Orders, Respect Orders and, Committal
  and Freezing Orders", with a stray comma, where the contents table has
  "Injunctions, Anti-social Behaviour Orders, Committal and Freezing Orders".
-/

namespace CPR
namespace PD02B

open Part02

/-! ## Para 1: scope and the County Court levels -/

/-- The two levels of the County Court judiciary in Section III. -/
inductive Level
  | circuitJudge
  | districtJudge
  deriving DecidableEq, Repr

/-- Para 1.3: in the County Court, "Circuit Judge" includes all judges of
the Senior Courts (including deputies) and Recorders; "District Judge"
includes all other judges and High Court officers such as Masters and
Registrars (para 1.1: references to Masters and District Judges include
Deputies). -/
def countyCourtLevel : JudicialOffice → Level
  | .lordJustice | .highCourtJudge | .deputyHighCourtJudge | .circuitJudge | .recorder =>
    .circuitJudge
  | .master | .admiraltyRegistrar | .iccJudge | .districtJudge | .deputyDistrictJudge =>
    .districtJudge

/-- A Master sitting in the County Court counts as a District Judge. -/
example : countyCourtLevel .master = .districtJudge := rfl
/-- A deputy High Court judge counts as a Circuit Judge. -/
example : countyCourtLevel .deputyHighCourtJudge = .circuitJudge := rfl

/-- Para 1.1: Masters and District Judges of the High Court. Para 1.1B
adds that other practice directions also confer jurisdiction on them
([QA pd02b-para1-1b]: its reference to "Part 26, paragraphs 12.1-10" matches
no paragraph of PD 26). -/
def isMasterOrDJ : JudicialOffice → Bool
  | .master | .admiraltyRegistrar | .iccJudge | .districtJudge | .deputyDistrictJudge => true
  | _ => false

/-- Para 1.1: a matter reserved to a Judge by Section II is a provision
"otherwise" under r 2.4(1). As a special provision for `Part02.CourtAct` it
allows every office except Masters and District Judges. -/
def judgeOnly : JudicialOffice → Bool := fun o => !isMasterOrDJ o

/-- With PD 2B's reservation as the r 2.4(1) special provision, a Master may
not perform the act, though without it r 2.4(1)(a) would allow it
(`Part02.master_may_act_HC`). -/
theorem reserved_master_excluded (a : CourtAct) (h : a.specialProvision = some judgeOnly) :
    ¬ a.mayPerform (.judge .master) := by
  simp [CourtAct.mayPerform, CourtAct.judgeMay, h, judgeOnly, isMasterOrDJ]

theorem reserved_judge_included (a : CourtAct) (h : a.specialProvision = some judgeOnly) :
    a.mayPerform (.judge .highCourtJudge) := by
  simp [CourtAct.mayPerform, CourtAct.judgeMay, h, judgeOnly, isMasterOrDJ]

/-! ## Section II: the High Court -/

/-- Para 2: search orders (r 25.1(1)(h)), freezing orders (r 25.1(1)(f)) and
ancillary orders under r 25.1(1)(g) may be made only by a Judge. -/
def judgeOnlyRemedy : Part25.Remedy → Bool
  | .searchOrder | .freezingInjunction | .assetInformation => true
  | _ => false

/-- Para 2 agrees with r 25.5(4) for freezing injunctions and search orders:
neither allows a Master or District Judge to grant one. -/
theorem para2_agrees_r25_5_4 (c : Part25.InjunctionContext) (r : Part25.Remedy)
    (hr : r = .freezingInjunction ∨ r = .searchOrder) :
    judgeOnlyRemedy r = true ∧ ¬ Part25.mayGrant .masterOrDistrictJudge c r := by
  refine ⟨?_, Part25.master_no_freezing c r hr⟩
  rcases hr with rfl | rfl <;> rfl

/-- Para 3.1(a)–(g): matters on which a Master or District Judge may not make
orders or grant interim remedies. -/
inductive Restricted
  /-- (a) the liberty of the subject. -/
  | liberty
  /-- (b) criminal proceedings or matters, other than procedural applications
  in appeals to the High Court (`proceduralInAppeal`). -/
  | criminal (proceduralInAppeal : Bool)
  /-- (c) claims for judicial review, other than interim applications to
  Masters of the King's Bench Division (`interim`). -/
  | judicialReview (interim : Bool)
  /-- (d) appeals from Masters or District Judges. -/
  | appealFromMaster
  /-- (e) appeals against costs assessment under Parts 44–47, other than an
  appeal under r 47.21 from an authorised court officer (`fromACO`). -/
  | costsAppeal (fromACO : Bool)
  /-- (f) applications under s 42 Senior Courts Act 1981 by a person subject
  to a civil, criminal or all proceedings order. `forJR` marks an
  application for permission to start or continue a claim for judicial
  review (para 3.1A(c)). -/
  | vexatious (forJR : Bool)
  /-- [QA pd02b-para3-1-g] (g) applications under s 139 Mental Health Act
  1983 for permission to bring proceedings. -/
  | mentalHealth139
  deriving DecidableEq, Repr

/-- The kinds of Master for para 3.1A. -/
inductive MasterKind
  /-- A Master of the Crown Office or of the Administrative Court. -/
  | administrativeCourt
  /-- A Master of the King's Bench Division. -/
  | kingsBench
  /-- Any other Master or District Judge. -/
  | other
  deriving DecidableEq, Repr

/-- Paras 3.1–3.1A: whether a Master or District Judge of kind `k` may make
an order on a matter. `none` means the matter is not within para 3.1. -/
def masterMay (k : MasterKind) : Option Restricted → Bool
  | none => true
  | some (.criminal p) => p
  | some (.judicialReview interim) =>
    k == .administrativeCourt || (interim && (k == .kingsBench || k == .administrativeCourt))
  | some (.costsAppeal aco) => aco
  | some (.vexatious jr) => jr && k == .administrativeCourt
  | some _ => false

/-- Para 3.1A(a): an Administrative Court Master may make orders in a claim
for judicial review, interim or not. -/
example : masterMay .administrativeCourt (some (.judicialReview false)) = true := rfl
/-- Para 3.1(c): a King's Bench Master may deal only with interim
applications. -/
example : masterMay .kingsBench (some (.judicialReview false)) = false := rfl
example : masterMay .kingsBench (some (.judicialReview true)) = true := rfl
/-- Para 3.1(e): an appeal from an authorised court officer under r 47.21
may go to a Master. -/
example : masterMay .other (some (.costsAppeal true)) = true := rfl

/-- No Master may make orders relating to the liberty of the subject. -/
theorem liberty_never (k : MasterKind) : masterMay k (some .liberty) = false := rfl

/-- Para 4.1: a Master or District Judge may give directions for early trial
only after consulting the Head of the relevant Division or a Judge nominated
by the Head of Division. -/
def mayDirectEarlyTrial (consultedHeadOrNominee : Bool) : Bool := consultedHeadOrNominee

/-- Para 7: who conducts the cross-examination of a person ordered to give a
statement about assets under a freezing order. -/
inductive Examiner
  | judge
  | masterOrDistrictJudge
  | examinerOfCourt
  deriving DecidableEq, Repr

/-- Para 7: the cross-examination takes place before a Master or District
Judge unless the Judge directs otherwise, or before an examiner of the
Court if the Master or District Judge so directs.

[QA pd02b-para7] Para 7 cites "rule 25.1(f)" for r 25.1(1)(f). -/
def para7Examiner (judgeDirection : Option Examiner) (masterDirectsExaminer : Bool) : Examiner :=
  match judgeDirection with
  | some e => e
  | none => if masterDirectsExaminer then .examinerOfCourt else .masterOrDistrictJudge

/-- Para 7A: claims a deputy High Court Judge, Master or District Judge may
not try. -/
inductive HumanRightsClaim
  /-- (1) a claim in respect of a judicial act under the Human Rights Act
  1998. -/
  | judicialAct
  /-- (2) a claim for a declaration of incompatibility under s 4. -/
  | declarationOfIncompatibility
  deriving DecidableEq, Repr

def mayTryHumanRights (o : JudicialOffice) (_c : HumanRightsClaim) : Bool :=
  !(o == .deputyHighCourtJudge || isMasterOrDJ o)

example : mayTryHumanRights .highCourtJudge .judicialAct = true := rfl
example : mayTryHumanRights .deputyHighCourtJudge .declarationOfIncompatibility = false := rfl

/-! ### Para 7B: the Business and Property Division -/

/-- £100,000, the para 7B.2(a) threshold, in pounds. -/
def compromiseThreshold : Nat := 100000

/-- Para 7B.2(a)(i): a District Judge needs consent to approve a compromise
on behalf of a person under disability where that person's interest in a
fund (or, if there is no fund, the maximum amount of the claim) exceeds
£100,000 or any larger sum specified by the President of the Business and
Property Division. Compromises of applications under the Inheritance
(Provision for Family and Dependants) Act 1975 are excluded. Amounts in
pounds. -/
def compromiseNeedsConsent (amount : Nat) (specified : Option Nat) (inheritanceAct : Bool) : Bool :=
  !inheritanceAct && decide (max compromiseThreshold (specified.getD 0) < amount)

example : compromiseNeedsConsent 100000 none false = false := by decide
example : compromiseNeedsConsent 100001 none false = true := by decide
/-- A larger specified sum raises the threshold; a smaller one does not lower
it. -/
example : compromiseNeedsConsent 120000 (some 150000) false = false := by decide
example : compromiseNeedsConsent 120000 (some 50000) false = true := by decide
example : compromiseNeedsConsent 5000000 none true = false := by decide

/-- A compromise at or below £100,000 never needs consent under
para 7B.2(a)(i). -/
theorem small_compromise_free (a : Nat) (s : Option Nat) (i : Bool) (h : a ≤ compromiseThreshold) :
    compromiseNeedsConsent a s i = false := by
  have hm : ¬ (max compromiseThreshold (s.getD 0) < a) := by
    have := Nat.le_max_left compromiseThreshold (s.getD 0); omega
  simp [compromiseNeedsConsent, hm]

/-- Para 7B.3: who gives consent under para 7B.2, and for what. -/
inductive ConsentScope
  /-- For an individual case. -/
  | individualCase
  /-- For a category of cases listed in para 7B.2(a)–(e). -/
  | category
  deriving DecidableEq, Repr

/-- Para 7B.3: the Supervising Judge may consent for a case or a category;
the Supervising Judge's nominee only for an individual case. -/
def consentValid (byNominee : Bool) (s : ConsentScope) : Bool :=
  !byNominee || s == .individualCase

example : consentValid true .category = false := rfl

/-! ## Section III: the County Court -/

/-- £25,000, the fast track financial limit (r 26.9(5)), in pounds. -/
def fastTrackLimit : Nat := 25000

/-- Para 8.1: what an application for an order or interim remedy in the
County Court concerns. -/
inductive InjunctionCase
  /-- (a) proceedings allocated or allocable to a District Judge under
  para 11.1. -/
  | para11Proceedings
  /-- (b) an injunction in a money claim not yet allocated to a track;
  `claimed` is the amount claimed, in pounds. -/
  | unallocatedMoneyClaim (claimed : Nat)
  /-- (c) an injunction under one of the listed statutory provisions
  ([QA pd02b-para8-1-c]). -/
  | listedStatute
  /-- (d) an order under Part A1 of the Anti-social Behaviour, Crime and
  Policing Act 2014 ([QA pd02b-para8-1-d]). -/
  | respectOrder
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- Para 8.1: applications allocated in the first instance to a District
Judge. An order that a District Judge could not make in the High Court
(`hcRestricted`) is never allocated to a District Judge. -/
def para8_1DistrictJudge (hcRestricted : Bool) : InjunctionCase → Bool
  | .para11Proceedings | .listedStatute | .respectOrder => !hcRestricted
  | .unallocatedMoneyClaim c => !hcRestricted && decide (c ≤ fastTrackLimit)
  | .other => false

example : para8_1DistrictJudge false (.unallocatedMoneyClaim 25000) = true := by decide
example : para8_1DistrictJudge false (.unallocatedMoneyClaim 25001) = false := by decide

/-- Para 8.3: a committal, power of arrest or remand. -/
structure Committal where
  /-- (a) in proceedings allocated or allocable to a District Judge under
  para 8.1. -/
  inPara8_1Proceedings : Bool
  /-- (b) under s 23 Attachment of Earnings Act 1971. -/
  attachmentOfEarnings : Bool
  /-- (c) under "section 14 and section 118 (but only in relation to
  proceedings before a District Judge)" of the County Courts Act 1984. -/
  ccaSection14Or118 : Bool
  /-- A breach of an undertaking given in proceedings within (a)–(c). -/
  undertakingInSuch : Bool
  deriving DecidableEq, Repr

/-- Para 8.3: such proceedings go to a Circuit Judge unless an exception
applies.

Modelling choice: where an exception applies, para 8.3 does not name a
level of judge. The function returns `districtJudge` for those cases, which
means only that para 8.3 does not require a Circuit Judge. -/
def Committal.level (c : Committal) : Level :=
  if c.inPara8_1Proceedings || c.attachmentOfEarnings || c.ccaSection14Or118 || c.undertakingInSuch
  then .districtJudge else .circuitJudge

/-- Para 8.4(1): a County Court freezing order goes to a Circuit Judge
authorised by the Master of the Rolls or the Deputy Head of Civil Justice.
This is consistent with r 25.5(4) (`Part25.mayGrantSearchOrFreezing`), which
allows "High Court Judges or any other judges duly authorised" to grant
freezing injunctions. -/
theorem para8_4_consistent : Part25.mayGrantSearchOrFreezing .authorisedJudge := Or.inr rfl

/-! ### Paras 9–12: allocation in the County Court -/

/-- Para 11.1(a)(i)–(vii): claims excepted from the District Judge's
normal trial jurisdiction. -/
inductive Para11Exception
  /-- (i) Part I Landlord and Tenant Act 1927. -/
  | lta1927
  /-- (ii) s 24 or s 29(2) Landlord and Tenant Act 1954. -/
  | lta1954
  /-- (iii) s 38 or s 40 Landlord and Tenant Act 1987. -/
  | lta1987
  /-- (iv) Sch 11 paras 26–27 or s 27 Agricultural Holdings Act 1986. -/
  | agriculturalHoldings
  /-- (v) s 45(2) Matrimonial Causes Act 1973 ([QA pd02b-para11-1-a]:
  repealed). -/
  | mca1973s45
  /-- (vi) ss 35, 38, 40 Fair Trading Act 1973 ([QA pd02b-para11-1-a]:
  repealed). -/
  | fairTrading1973
  /-- (vii) Part II Mental Health Act 1983. -/
  | mentalHealthPartII
  deriving DecidableEq, Repr

/-- Para 11.1(a): how a claim stands for allocation. -/
inductive TrialClaim
  /-- Allocated to a track. `part8` marks a Part 8 claim treated as
  allocated to the multi-track under r 8.9(c). -/
  | allocated (t : Track) (part8 : Bool)
  /-- A claim in the table at Section B of Practice Direction 49E. -/
  | pd49eSectionB
  deriving DecidableEq, Repr

/-- Para 11.1(a): the claim is normally allocated to a District Judge for
trial. A Part 7 multi-track claim is not within para 11.1(a). -/
def normallyDJ (c : TrialClaim) (exc : Option Para11Exception) : Bool :=
  exc.isNone && match c with
    | .allocated .multi part8 => part8
    | .allocated _ _ => true
    | .pd49eSectionB => true

/-- A small claim, fast track claim or intermediate track claim is normally
tried by a District Judge, unless excepted. -/
theorem lower_tracks_dj (t : Track) (ht : t ≠ .multi) (p : Bool) :
    normallyDJ (.allocated t p) none = true := by
  cases t <;> simp_all [normallyDJ]

/-- A Part 7 claim on the multi-track is not within para 11.1(a). -/
example : normallyDJ (.allocated .multi false) none = false := rfl
/-- A Part 8 claim is, through r 8.9(c). -/
example : normallyDJ (.allocated .multi true) none = true := rfl

/-- Para 11.2(1): a small claims track case may be assigned to a Circuit
Judge only with that judge's consent; para 11.2(2): likewise a reference
under s 65 County Courts Act 1984. -/
def mayAssignToCircuitJudge (smallClaimOrS65 judgeConsents : Bool) : Bool :=
  !smallClaimOrS65 || judgeConsents

/-- Para 12(4): for proceedings not referred to in Section III, where Sch 9
to the Crime and Courts Act 2013 amended the enactment that specified the
level of judge, allocation follows the enactment as it stood before the
amendment, unless another enactment, rule or practice direction provides
for allocation. -/
def para12_4Level (preAmendmentLevel : Level) (otherProvision : Option Level) : Level :=
  otherProvision.getD preAmendmentLevel

/-- Paras 9, 10, 12(1)–(2) and 15: proceedings allocated to a Circuit Judge.
[QA pd02b-contents] The contents table numbers paras 10 and 12 as "10.1"
and "12.1". -/
inductive CircuitJudgeMatter
  /-- Para 9: appeals under s 204 or s 204A Housing Act 1996. -/
  | homelessnessAppeal
  /-- Para 10: proceedings in para 3.1(d) and (e) ([QA pd02b-para10]). -/
  | para3_1dOrE
  /-- Para 12(1): proceedings under the listed enactments. -/
  | para12_1Enactment
  /-- Para 12(2): appointment of a court officer to take affidavits under
  s 56(1)(c) County Courts Act 1984. -/
  | affidavitOfficer
  /-- [QA pd02b-para15] Para 15: an allegation of indirect discrimination
  against a public authority that would be unlawful under s 19B Race
  Relations Act 1976 (repealed). -/
  | raceRelations19B
  deriving DecidableEq, Repr

def CircuitJudgeMatter.level (_ : CircuitJudgeMatter) : Level := .circuitJudge

/-- [QA pd02b-para12-3-a] [QA pd02b-para12-3-d] Para 12(3): proceedings
under the listed enactments are allocated to a District Judge. -/
def para12_3Level : Level := .districtJudge

/-! ### Para 14.1: assignment to individual District Judges -/

/-- Para 14.1: who makes the arrangements for assigning proceedings to
individual District Judges. -/
inductive Arranger
  /-- The Designated Civil Judge. -/
  | designatedCivilJudge
  /-- The Business and Property Division Supervising Judge or their
  nominee. -/
  | supervisingJudgeOrNominee
  deriving DecidableEq, Repr

/-- Para 14.1: in district registries of the High Court and in the County
Court the Designated Civil Judge makes the arrangements, but in cases
proceeding in the BPD district registries, or relating to Business and
Property work in the County Court, the Business and Property Division
Supervising Judge or their nominee makes them.

[QA pd02b-para14-1] Para 14.1 prints the plural of "BPD DR" (r 57A.1(b)) as
"BPD DRS". -/
def para14_1Arranger (bpdDistrictRegistry countyCourtBusinessAndProperty : Bool) : Arranger :=
  if bpdDistrictRegistry || countyCourtBusinessAndProperty then .supervisingJudgeOrNominee
  else .designatedCivilJudge

example : para14_1Arranger false false = .designatedCivilJudge := rfl
example : para14_1Arranger false true = .supervisingJudgeOrNominee := rfl

end PD02B
end CPR
