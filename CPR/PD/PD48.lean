import CPR.Part48.Main

/-!
# Practice Direction 48: Part 2 of the Legal Aid, Sentencing and Punishment of Offenders Act 2012 relating to civil litigation funding and costs: transitional provision and exceptions

Supplements CPR Part 48.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-48-part-2of-the-legal-aid,-sentencing-and-punishment-of-offenders-act-2012-relating-to-civil-litigation-funding-and-costs-transitional-provision-in-relation-to-pre-commencement-funding-arrangements/part-48-part-2of-the-legal-aid,-sentencing-and-punishment-of-offenders-act-2012-relating-to-civil-litigation-funding-and-costs-transitional-provision-in-relation-to-pre-commencement-funding-arrangements2>,
page "Updated: Monday, 30 January 2017", as served on 22 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. Rule 48.1 is read from
legislation.gov.uk (SI 1998/3132, up to date to 22 Dec 2026). Sections 44,
46 and 48 of the Legal Aid, Sentencing and Punishment of Offenders Act 2012
("the 2012 Act") are read from legislation.gov.uk (up to date to
18 Dec 2026), and S.I. 2013/739 from legislation.gov.uk as made.

The page is headed "PRACTICE DIRECTION 48 – PART 2 OF THE LEGAL AID,
SENTENCING AND PUNISHMENT OF OFFENDERS ACT 2012 RELATING TO CIVIL LITIGATION
FUNDING AND COSTS: TRANSITIONAL PROVISION AND EXCEPTIONS". Its contents
table lists four headings (paras 1.1, 2.1, 3.1 and 4.1), which match the
body.

| Para | Subject | Status |
|------|---------|--------|
| 1.1 | Sections 44 and 46 of the 2012 Act: a costs order may not include a success fee or a costs insurance premium; in force 1 April 2013 | formalised (`Additional`, `changesInForce`) |
| 1.2 | Saving provisions (ss 44(6) and 46(3)) for agreements entered into, and policies taken out, before the changes | formalised (`savedBy`, `savedBy_general`) |
| 1.3 | The revoked CPR provisions on funding arrangements continue to have effect for the saved cases | formalised (`old_rules_iff`, through `Part48.regime`) |
| 1.4 | The CPR provisions relating to funding arrangements | formalised (`fundingProvisions`) |
| 2.1 | Mesothelioma claims: ss 44 and 46 not commenced, so the old provisions continue | formalised (`mesothelioma_old_provisions`) |
| 2.2 | Mesothelioma claims: on commencement the saving provisions run from the later date | formalised (`mesothelioma_later_date`) |
| 3.1 | Insolvency-related proceedings: in a similar position until ss 44 and 46 are commenced for them | formalised (`similar_position_until_commenced`, `para3_positions_differ`) |
| 3.2 | Publication and privacy proceedings: the same | formalised (`similar_position_until_commenced`, `para3_positions_differ`) |
| 4.1 | Clinical negligence: regulations may allow recovery of the part of a premium that relates to expert reports | formalised (`ClinicalNegligencePremium`, `mayInclude`) |
| 4.2 | The regulations made; they relate to policies taken out on or after 1 April 2013 | formalised (`regulationsApply`, `regulations_exclude_old_provisions`) |

Counts: 10 formalised, 0 partial, 0 structural, 0 omitted.

The practice direction explains the transition and imposes no step or time
limit of its own. The operative rule is r 48.1(1): "The provisions of CPR
Parts 43 to 48 relating to funding arrangements, and the attendant
provisions of the Costs Practice Direction, will apply in relation to a
pre-commencement funding arrangement as they were in force immediately
before 1 April 2013, with such modifications (if any) as may be made by a
practice direction on or after that date." The model therefore states each
paragraph through `CPR/Part48/Main.lean` (`Part48.regime`,
`Part48.isPreCommencement`).

## Source check

* [QA pd48-para1-4-date] Para 1.4 reads "The provisions in the CPR in force
  prior to 1 April 2012 relating to funding arrangements include –". Paras
  1.1 and 1.3 give 1 April 2013 as the date of the changes, paras 2.1 and
  4.2 refer to the provisions in force before 1 April 2013, and r 48.1(1)
  says "immediately before 1 April 2013" (`para1_4PrintedDate`).
* [QA pd48-para2-1-bracket] The last sentence of para 2.1 ends "taken out
  before 1 April 2013)." with a closing bracket. The only bracket opened in
  that sentence, before "CPR 45.23 to 45.26", is closed after "45.26".
* [QA pd48-para2-2-s44-3] Para 2.2 refers to "the saving provisions of
  sections 44(6) and 44(3)". Para 1.2 gives the saving provisions as
  ss 44(6) and 46(3). Section 44(3) of the 2012 Act amends s 58A(5) of the
  Courts and Legal Services Act 1990 and saves nothing; s 46(3) is the
  saving for costs insurance policies (`savingProvisions`).
* [QA pd48-para3-commencement] Paras 3.1 and 3.2 say that ss 44 and 46 "are
  not being commenced immediately" for certain insolvency proceedings and
  for publication and privacy proceedings. The commencement notes to ss 44
  and 46 on legislation.gov.uk record that both sections came into force
  for the insolvency proceedings on 6 April 2016 (S.I. 2016/345, art 2) and
  that s 44 came into force for publication and privacy proceedings on
  6 April 2019 (S.I. 2018/1287, art 2). No note records s 46 as in force
  for publication and privacy proceedings (`para3_positions_differ`).
* [QA pd48-para4-2-si] Para 4.2 names "the Recovery of Costs Insurance
  Premiums in Clinical Negligence Proceedings Regulations 2013 (S.I.
  2013/92)". Regulation 2 of the Recovery of Costs Insurance Premiums in
  Clinical Negligence Proceedings (No. 2) Regulations 2013 (S.I. 2013/739),
  in force on 1 April 2013, revoked those regulations
  (`para4_2_cites_revoked_instrument`).
* [QA pd48-page] The justice.gov.uk rules index links to this page as
  "Practice Direction 48 – Part 2 of the Legal Aid, Sentencing and
  Punishment of Offenders Act 2012, elating to civil litigation funding and
  costs: transitional provision and exceptions", with "elating" for
  "relating". Its link to Part 48 has the same slip and ends "transitional
  provision in relation to pre-commencement funding", without
  "arrangements".

Para 2.1 describes mesothelioma claims as "defined by section 48(2) of the
Act". Section 48(2) defines "diffuse mesothelioma"; s 48(1) refers to
"proceedings relating to a claim for damages in respect of diffuse
mesothelioma".
-/

namespace CPR
namespace PD48

open Date Part48

/-! ## Para 1: the changes and the saving provisions -/

/-- Para 1.1: the two sums that, under ss 44 and 46 of the 2012 Act, a costs
order may not require one party to pay to another. -/
inductive Additional
  /-- All or part of a success fee payable under a conditional fee agreement
  (s 44 of the 2012 Act). -/
  | successFee
  /-- An amount in respect of all or part of the premium of a costs insurance
  policy (s 46 of the 2012 Act). -/
  | insurancePremium
  deriving DecidableEq, Repr

/-- Para 1.1: "These changes come into force on 1 April 2013." -/
def changesInForce : Date := Date.ofYMD 2013 4 1

/-- The date in para 1.1 is the cut-off of r 48.1(1) and r 48.2(1)(a). -/
theorem changesInForce_eq : changesInForce = Part48.commencementDate := rfl

/-- [QA pd48-para2-2-s44-3] Para 1.2: the saving provision of the 2012 Act
for each change. Para 2.2 prints "sections 44(6) and 44(3)". -/
def savingProvisions : Additional → String
  | .successFee => "section 44(6)"
  | .insurancePremium => "section 46(3)"

/-- Para 1.2: whether the saving provisions keep a funding arrangement
outside the changes, where `operative` is the date on which the changes come
into force for the proceedings.

Modelling choice: para 1.2 reads "was entered into (or, in relation to a
collective conditional fee agreement, services were provided to the party
under the agreement)". Section 44(6) of the 2012 Act requires the agreement
to have been entered into before the commencement day in every case, and
then either that it was entered into specifically for the matter or that
services were provided under it in connection with the matter before that
day. The function follows s 44(6), as r 48.2(1)(a)(i) does. Para 1.2 does
not mention an arrangement with a membership organisation, so the function
returns `false` for one. -/
def savedBy (operative : Date) : Arrangement → Bool
  | .cfa entered specific servicesFrom =>
    decide (entered.num < operative.num) &&
      (specific || servicesFrom.any (fun s => decide (s.num < operative.num)))
  | .insurance takenOut => decide (takenOut.num < operative.num)
  | .membership _ _ => false

/-- Paras 1.2 and 1.3 against r 48.2(1)(a): in proceedings outside the three
special kinds, a conditional fee agreement or costs insurance policy is a
pre-commencement funding arrangement exactly when the saving provisions keep
it, with 1 April 2013 as the operative date. -/
theorem savedBy_general (rd : RelevantDates) (a : Arrangement)
    (h : ∀ m s, a ≠ .membership m s) :
    isPreCommencement rd .general a = savedBy changesInForce a := by
  cases a with
  | cfa e sp sf => rfl
  | insurance t => rfl
  | membership m s => exact absurd rfl (h m s)

/-- Para 1.3 and r 48.1(1): the revoked provisions govern an arrangement
exactly when it is a pre-commencement funding arrangement under r 48.2. -/
theorem old_rules_iff (rd : RelevantDates) (p : Proceedings) (a : Arrangement) :
    regime rd p a = .pre2013Rules ↔ isPreCommencement rd p.category a = true := by
  unfold regime
  split <;> simp_all

/-- r 48.2(1)(a)(iii) and (b): a membership organisation arrangement can be
pre-commencement only in proceedings outside the three special kinds. -/
theorem membership_only_general (rd : RelevantDates) (p : Proceedings) (m : Date) (s : Bool)
    (h : p.category ≠ .general) :
    regime rd p (.membership m s) = .currentRules := by
  simp [regime, isPreCommencement, h]

/-- Para 1.4: the provisions of the CPR relating to funding arrangements, as
sub-paragraphs (a) to (e) print them. The paragraph says the provisions
"include" these, so the list is not stated to be complete. -/
def fundingProvisions : List (String × String) :=
  [("(a)", "CPR 43.2(1)(a), (k), (l), (m), (n), (o), 43.2(3) and 43.2(4)"),
   ("(b)", "CPR 44.3A, 44.3B, 44.12B, 44.15 and 44.16"),
   ("(c)", "CPR 45.8, 45.10, 45.12, 45.13, Sections III to V (45.15 to 45.19, 45.20 to 22 and 45.23 to 26), 45.28 and 45.31 to 45.40"),
   ("(d)", "CPR 46.3"),
   ("(e)", "CPR 48.8")]

/-- [QA pd48-para1-4-date] The date para 1.4 prints: "in force prior to
1 April 2012". -/
def para1_4PrintedDate : Date := Date.ofYMD 2012 4 1

/-- [QA pd48-para1-4-date] The date in para 1.4 is not the date of the
changes given in para 1.1. -/
theorem para1_4_date_differs : para1_4PrintedDate ≠ changesInForce := by decide

/-! ## Para 2: mesothelioma claims -/

/-- Para 2.1: while ss 44 and 46 are not in force for mesothelioma claims, a
conditional fee agreement entered into specifically for the matter and a
costs insurance policy are governed by the provisions in force immediately
before 1 April 2013, whatever their date. Para 2.1 applies to such proceedings
"whether commenced before or after 1 April 2013". -/
theorem mesothelioma_old_provisions (rd : RelevantDates) (hrd : rd.mesothelioma = ⟨none, none⟩)
    (p : Proceedings) (hp : p.category = .mesothelioma) (d : Date) (s : Option Date) :
    regime rd p (.cfa d true s) = .pre2013Rules ∧ regime rd p (.insurance d) = .pre2013Rules := by
  refine ⟨?_, ?_⟩ <;>
    simp [regime, hp, isPreCommencement, cutOff, cutOffInsurance, RelevantDates.forCategory, hrd,
      beforeCutOff]

/-- Para 2.2: once ss 44 and 46 are in force for mesothelioma claims from a
later date `l`, the saving provisions apply with `l` as the operative date in
place of 1 April 2013. -/
theorem mesothelioma_later_date (rd : RelevantDates) (l : Date)
    (hrd : rd.mesothelioma = ⟨some l, some l⟩) (a : Arrangement) :
    isPreCommencement rd .mesothelioma a = savedBy l a := by
  cases a <;>
    simp [isPreCommencement, savedBy, cutOff, cutOffInsurance, RelevantDates.forCategory, hrd,
      beforeCutOff]

/-! ## Para 3: insolvency-related proceedings and publication and privacy proceedings -/

/-- Paras 3.1 and 3.2: until ss 44 and 46 are commenced for a kind of
proceedings, those proceedings are "in a similar position as regards funding
arrangements to mesothelioma claims". A conditional fee agreement entered
into specifically for the matter and a costs insurance policy are
pre-commencement funding arrangements whatever their date. -/
theorem similar_position_until_commenced (rd : RelevantDates) (c : Category)
    (hrd : rd.forCategory c = ⟨none, none⟩) (d : Date) (s : Option Date) :
    isPreCommencement rd c (.cfa d true s) = true ∧
      isPreCommencement rd c (.insurance d) = true := by
  simp [isPreCommencement, cutOff, cutOffInsurance, hrd, beforeCutOff]

/-- A trustee in bankruptcy's claim in England and Wales is
insolvency-related (r 48.2(2)(a)(i)(bb)). -/
def trusteeClaim : Proceedings := ⟨.trusteeInBankruptcy, true, .other⟩

example : trusteeClaim.category = .insolvencyRelated := by decide

/-- A claim for damages in respect of diffuse mesothelioma (r 48.2(2)(d)). -/
def mesotheliomaExample : Proceedings := ⟨.other, true, .mesothelioma⟩

example : mesotheliomaExample.category = .mesothelioma := by decide

/-- [QA pd48-para3-commencement] With the commencement dates recorded in
`Part48.laspoRelevantDates`, the proceedings in paras 3.1 and 3.2 are not in
the position of mesothelioma claims. A costs insurance policy taken out by a
trustee in bankruptcy on Wednesday 6 April 2016, and a conditional fee
agreement entered into by a libel claimant on Saturday 6 April 2019, are
under the current rules. The same policy and the same agreement in a
mesothelioma claim are under the old provisions. A costs insurance policy
taken out by a libel claimant on 6 April 2019 is also under the old
provisions, because s 46 is not in force for publication and privacy
proceedings. -/
theorem para3_positions_differ :
    regime laspoRelevantDates trusteeClaim (.insurance (Date.ofYMD 2016 4 6)) = .currentRules ∧
    regime laspoRelevantDates libelClaim (.cfa (Date.ofYMD 2019 4 6) true none) = .currentRules ∧
    regime laspoRelevantDates mesotheliomaExample (.insurance (Date.ofYMD 2016 4 6)) =
      .pre2013Rules ∧
    regime laspoRelevantDates mesotheliomaExample (.cfa (Date.ofYMD 2019 4 6) true none) =
      .pre2013Rules ∧
    regime laspoRelevantDates libelClaim (.insurance (Date.ofYMD 2019 4 6)) = .pre2013Rules := by
  decide

/-- An after-the-event policy taken out by the trustee on Tuesday 5 April
2016 is pre-commencement; one taken out on Wednesday 6 April 2016 is not. -/
example : regime laspoRelevantDates trusteeClaim (.insurance (Date.ofYMD 2016 4 5)) =
    .pre2013Rules := by decide
example : regime laspoRelevantDates trusteeClaim (.insurance (Date.ofYMD 2016 4 6)) =
    .currentRules := by decide

/-- A company in administration is within r 48.2(2)(a)(iv) wherever the
proceedings are brought. -/
example : (Proceedings.mk .companyInAdministration false .other).category =
    .insolvencyRelated := by decide

/-- A membership organisation arrangement of 1 March 2013 in a misuse of
private information claim is never pre-commencement; in an ordinary claim
it is. -/
example : regime laspoRelevantDates ⟨.other, true, .misuseOfPrivateInformation⟩
    (.membership (Date.ofYMD 2013 3 1) true) = .currentRules := by decide
example : regime laspoRelevantDates ⟨.other, true, .other⟩
    (.membership (Date.ofYMD 2013 3 1) true) = .pre2013Rules := by decide

/-! ## Para 4: clinical negligence claims -/

/-- Para 4.1: the facts on which regulations may allow a costs order to
include an amount in respect of a costs insurance premium (s 58C(2) of the
Courts and Legal Services Act 1990, inserted by s 46(1) of the 2012 Act). -/
structure ClinicalNegligencePremium where
  /-- (a) The order is made in favour of a party to clinical negligence
  proceedings of a prescribed description. -/
  prescribedProceedings : Bool
  /-- (b) The party has taken out a costs insurance policy insuring against
  the risk of incurring a liability to pay for one or more expert reports in
  respect of clinical negligence in connection with the proceedings (or
  against that risk and other risks). -/
  insuresExpertReportRisk : Bool
  /-- (c) The policy is of a prescribed description. -/
  prescribedPolicy : Bool
  /-- (d) The policy states how much of the premium relates to the liability
  to pay for such an expert report or reports. -/
  statesExpertReportPart : Bool
  /-- The part of the premium that the policy states relates to that
  liability, in pence. -/
  expertReportPart : Nat
  deriving DecidableEq, Repr

/-- Para 4.1: whether a costs order may include `amount` (in pence) in
respect of the premium. Conditions (a) to (d) must all be met.

Modelling choice: sub-paragraph (d) ends "and the amount to be paid is in
respect of that part of the premium". The function reads this as a limit, so
that the amount may be all or part of the stated part and no more. -/
def ClinicalNegligencePremium.mayInclude (c : ClinicalNegligencePremium) (amount : Nat) : Bool :=
  c.prescribedProceedings && c.insuresExpertReportRisk && c.prescribedPolicy &&
    c.statesExpertReportPart && decide (amount ≤ c.expertReportPart)

/-- Para 4.1(d): a policy that does not state the part of the premium for
expert reports supports no recovery. -/
theorem no_stated_part_no_recovery (c : ClinicalNegligencePremium)
    (h : c.statesExpertReportPart = false) (amount : Nat) : c.mayInclude amount = false := by
  simp [ClinicalNegligencePremium.mayInclude, h]

/-- A premium of £1,200 of which the policy states £800 relates to expert
reports: £800 may be included, and £1,200 may not. -/
example : (ClinicalNegligencePremium.mk true true true true 80000).mayInclude 80000 = true ∧
    (ClinicalNegligencePremium.mk true true true true 80000).mayInclude 120000 = false := by
  decide

/-- Para 4.2: the regulations "relate only to clinical negligence cases where
a costs insurance policy is taken out on or after 1 April 2013". -/
def regulationsApply (takenOut : Date) : Bool := decide (changesInForce.num ≤ takenOut.num)

/-- Para 4.2, last clause, against r 48.2(1)(a)(ii): in proceedings outside
the three special kinds, the regulations relate to a policy exactly when it
is not a pre-commencement funding arrangement, "so the provisions in force in
the CPR prior to 1 April 2013 relating to funding arrangements will not
apply". -/
theorem regulations_exclude_old_provisions (rd : RelevantDates) (p : Proceedings)
    (hp : p.category = .general) (d : Date) :
    regulationsApply d = true ↔ regime rd p (.insurance d) = .currentRules := by
  simp [regulationsApply, regime, hp, isPreCommencement, cutOffInsurance,
    RelevantDates.forCategory, beforeCutOff, changesInForce, commencementDate]
  exact ⟨of_decide_eq_true, decide_eq_true⟩

/-- [QA pd48-para4-2-si] The instrument that para 4.2 cites. -/
def para4_2CitedInstrument : String := "S.I. 2013/92"

/-- The Recovery of Costs Insurance Premiums in Clinical Negligence
Proceedings (No. 2) Regulations 2013, in force on 1 April 2013. Regulation 2
revokes S.I. 2013/92. -/
def regulationsFrom1April2013 : String := "S.I. 2013/739"

/-- [QA pd48-para4-2-si] Para 4.2 cites the revoked instrument and not the
one that replaced it. -/
theorem para4_2_cites_revoked_instrument :
    para4_2CitedInstrument ≠ regulationsFrom1April2013 := by decide

/-! ## Weekdays named above -/

example : (Date.ofYMD 2016 4 5).weekday = .tuesday ∧ (Date.ofYMD 2016 4 6).weekday = .wednesday ∧
    (Date.ofYMD 2019 4 6).weekday = .saturday := by decide

end PD48
end CPR
