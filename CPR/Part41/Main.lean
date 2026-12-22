import CPR.Part02.Time

/-!
# CPR Part 41: Damages

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/41>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part41>
(page "Updated: Thursday, 6 April 2023").

| Rule | Subject | Status |
|---|---|---|
| **Section I** | **Provisional damages (s 32A SCA 1981 / s 51 CCA 1984)** | |
| r 41.1 | Application and definitions ("award of provisional damages") | formalised |
| r 41.2 | Order for an award of provisional damages; contents; extension | formalised |
| r 41.3 | Application for further damages: time, one per disease, 28-day notice, 21 days for directions | formalised ((6) omitted by S.I. 2004/3419 r 7) |
| **Section IA** | **Apportionment in fatality cases** | |
| r 41.3A | Apportionment between FAA 1976 / LR(MP)A 1934 claims and dependants | formalised |
| **Section II** | **Periodical payments under the Damages Act 1996** | |
| r 41.4 | Scope and interpretation | structural |
| r 41.5 | Statement of case: preference for periodical payments or lump sum | formalised |
| r 41.6 | Court's indication to the parties | structural |
| r 41.7 | Factors to be taken into account | structural (the factors are in PD 41B, which is modelled in `CPR/PD/PD41B.lean`) |
| r 41.8 | The award: contents of the order | formalised |
| r 41.9 | Continuity of payment: s 2(4) funding or an alternative reasonably secure method | formalised |
| r 41.10 | Assignment or charge | structural (the factors are in PD 41B, which is modelled in `CPR/PD/PD41B.lean`) |

Counts: 7 formalised, 0 partial, 4 structural, 0 omitted.

The underlying statutory test (s 32A Senior Courts Act 1981, s 51 County
Courts Act 1984; s 2 Damages Act 1996) is modelled only as far as the
rules refer to it, by `Bool` facts. Money is in pence. The 28- and 21-day
periods of r 41.3 are over 5 days, so by r 2.8 every day counts.

## Source check

The legislation.gov.uk text
<https://www.legislation.gov.uk/uksi/1998/3132/part/41> is "up to date with
all changes known to be in force on or before 14 December 2026"; its
outstanding-changes box lists only S.I. 2026/97 r 7(3)(c), (4), inserting
rr 77.1A(c) and 77.2A, which do not touch Part 41. The justice.gov.uk text
differs from it in no point of substance. The last amendment to Part 41 is
S.I. 2023/105 r 23 (Section IA heading, 6 April 2023), and justice.gov.uk
prints it. The differences are cosmetic [QA b3-part41]: legislation.gov.uk
prints "28 days written notice" (r 41.3(3), (4)) without the apostrophe that
justice.gov.uk adds; justice.gov.uk uses single quotation marks in Section I
(and double ones in Section II); and justice.gov.uk prints two footnotes to
r 41.4(2) (to the Damages Act 1996) that legislation.gov.uk does not print,
the second reading "Section 21 is substituted by section 100 of the Courts
Act 2003 (c. 39)" against a reference to section 2(1).

## Points in the official text

* [QA r41-1-2-a-section-i] r 41.1(2)(a) defines "SCA s.32A" as "section 32A
  of the Supreme Court Act 1981", and the Section I heading reads "SECTION
  32A OF THE SUPREME COURT ACT 1981". That was the Act's name before
  1 October 2009.
  Constitutional Reform Act 2005 Sch 11 para 1(2) substitutes "Senior
  Courts Act 1981" wherever the old name occurs in any enactment, but
  legislation.gov.uk has not applied it to this rule or heading;
  justice.gov.uk prints the same. This has no effect on the model, which
  refers to the Senior Courts Act 1981 (`StatutoryFacts`).
* [QA r41-3a-3-a] r 41.3A(3)(a) glosses r 21.11 as "control of money
  received by a child or patient". The heading of r 21.11 is "Control of
  money recovered by or on behalf of a child or protected party" (see
  `ApportionmentOccasion.rule21_11Directions`).
-/

namespace CPR
namespace Part41

open Date Part02

/-! ## r 41.1: definitions -/

/-- The facts that bring a claim within s 32A of the Senior Courts Act 1981
(or s 51 of the County Courts Act 1984), to which Section I applies
(r 41.1(1)).

[QA r41-1-2-a-section-i] r 41.1(2)(a) and the Section I heading still name
the Act by its pre-2009 title: "“SCA s.32A” means section 32A of the Supreme
Court Act 1981". The Act was renamed the Senior Courts Act 1981 from
1 October 2009 (Constitutional Reform Act 2005 Sch 11 para 1); the
reference is to the same section, so nothing turns on it here. -/
structure StatutoryFacts where
  /-- An action for damages for personal injuries. -/
  personalInjury : Bool
  /-- It is proved or admitted that there is a *chance* that at some
  definite or indefinite future time the injured person will, as a result
  of the act or omission sued on, develop some serious disease or suffer
  some serious deterioration in physical or mental condition. -/
  chanceOfSeriousDiseaseOrDeterioration : Bool
  deriving Repr, DecidableEq

abbrev StatutoryFacts.applies (f : StatutoryFacts) : Prop :=
  f.personalInjury = true ∧ f.chanceOfSeriousDiseaseOrDeterioration = true

/-- r 41.1(2)(c): an award of provisional damages assesses damages on the
assumption that the injured person will not develop the disease or suffer
the deterioration, and permits a later application for further damages if
they do. -/
structure ProvisionalAward where
  assumesNoDiseaseOrDeterioration : Bool
  permitsFurtherApplication : Bool
  deriving Repr

def ProvisionalAward.isProvisional (a : ProvisionalAward) : Bool :=
  a.assumesNoDiseaseOrDeterioration && a.permitsFurtherApplication

/-! ## r 41.2: order for an award of provisional damages -/

/-- A claim in which provisional damages are sought. -/
structure ProvisionalClaim where
  /-- r 41.2(1)(a), r 16.4(1)(d): the particulars of claim include a claim
  for provisional damages. -/
  pleaded : Bool
  /-- r 41.2(1)(b): the court is satisfied that s 32A / s 51 applies. -/
  facts : StatutoryFacts
  deriving Repr, DecidableEq

/-- **r 41.2(1)**: the court may make an order for an award of provisional
damages if, and only if, the claim was pleaded and the statute applies. -/
abbrev ProvisionalClaim.mayAward (c : ProvisionalClaim) : Prop :=
  c.pleaded = true ∧ c.facts.applies

/-- A claim for provisional damages that was not pleaded in the particulars
cannot succeed, however serious the risk. -/
theorem unpleaded_no_award (c : ProvisionalClaim) (h : c.pleaded = false) : ¬ c.mayAward := by
  simp [ProvisionalClaim.mayAward, h]

/-- Without a proved or admitted chance of a *serious* disease or
deterioration, there is no power to award provisional damages. -/
theorem no_chance_no_award (c : ProvisionalClaim)
    (h : c.facts.chanceOfSeriousDiseaseOrDeterioration = false) : ¬ c.mayAward := by
  rintro ⟨-, -, h'⟩
  simp_all

/-- One disease or type of deterioration specified in an order (r 41.2(2)). -/
structure Specified where
  /-- r 41.2(2)(a): the disease or type of deterioration. -/
  condition : String
  /-- r 41.2(2)(b): the end of the period within which an application for
  further damages may be made. -/
  periodEnds : Date
  /-- r 41.2(3): ends of the extended periods granted on the claimant's
  applications (more than one may be made). -/
  extensions : List Date
  deriving Repr, DecidableEq

/-- The last day for applying, taking account of all extensions.

Modelling choice: an extension replaces the period only if it is later;
the effective period ends on the latest date ordered. -/
def Specified.deadline (s : Specified) : Date :=
  s.extensions.foldl (fun d e => if d.num < e.num then e else d) s.periodEnds

theorem foldl_max_ge (l : List Date) (d : Date) :
    d.num ≤ (l.foldl (fun d e => if d.num < e.num then e else d) d).num := by
  induction l generalizing d with
  | nil => simp
  | cons e l ih =>
    simp only [List.foldl_cons]
    refine Nat.le_trans ?_ (ih _)
    split <;> omega

/-- Extensions never shorten the period. -/
theorem deadline_ge (s : Specified) : s.periodEnds.num ≤ s.deadline.num :=
  foldl_max_ge _ _

/-- An order for an award of provisional damages. -/
structure ProvisionalOrder where
  /-- r 41.2(2)(c): may be for more than one disease or type of
  deterioration, with a different period for each. -/
  specified : List Specified
  deriving Repr

/-- r 41.2(2)(a), (b): the order must specify at least one disease or type
of deterioration and, for each, a period (here every `Specified` carries
one, so the condition is that the list is non-empty). -/
def ProvisionalOrder.complete (o : ProvisionalOrder) : Bool := !o.specified.isEmpty

/-! ## r 41.3: application for further damages -/

/-- An application for further damages in respect of one specified disease
or type of deterioration. -/
structure FurtherApplication where
  item : Specified
  /-- r 41.3(2): applications already made for this disease or
  deterioration. -/
  previousApplications : Nat
  /-- r 41.3(3): date of written notice of intention to apply, to the
  defendant. -/
  noticeToDefendant : Date
  /-- r 41.3(4): the claimant knows the defendant is insured and the identity
  of the insurers. -/
  insurersKnown : Bool
  /-- r 41.3(4): date of written notice to the insurers, if given. -/
  noticeToInsurers : Option Date
  /-- r 41.3(1), (5): date of the application.

  Modelling choice: r 41.3(1) speaks of "an application for further damages"
  and r 41.3(5) of applying "for directions"; the rule does not say whether
  these are one step or two. A single date is recorded for both. -/
  appliedOn : Date
  deriving Repr, DecidableEq

namespace FurtherApplication

/-- The day the 28-day notice period ends.

Modelling choice: where notice is given to both defendant and insurers,
the "28 day notice period" of r 41.3(5) ends 28 days after the later
notice; and the period ends on the 28th day after notice. -/
def noticePeriodEnds (a : FurtherApplication) : Date :=
  let n := match a.noticeToInsurers with
    | some i => if a.noticeToDefendant.num < i.num then i else a.noticeToDefendant
    | none => a.noticeToDefendant
  n + 28

/-- **r 41.3**: the application is properly made:
(1) within the period (as extended);
(2) the first application for this disease or deterioration;
(3), (4) at least 28 days' written notice to the defendant and, if known,
the insurers;
(5) the application for directions is made after the end of the 28-day
notice period (so that the notice is of "at least 28 days", which by
r 2.8(2)–(3) are clear days) and within 21 days after that end. -/
abbrev valid (cal : Calendar) (a : FurtherApplication) : Prop :=
  a.appliedOn.num ≤ a.item.deadline.num
    ∧ a.previousApplications = 0
    ∧ (a.insurersKnown = true → a.noticeToInsurers.isSome = true)
    ∧ a.noticePeriodEnds.num < a.appliedOn.num
    ∧ withinDaysAfter cal 21 a.noticePeriodEnds a.appliedOn

/-- r 41.3(2): only one application for further damages may be made for
each disease or type of deterioration. -/
theorem second_application_barred (cal : Calendar) (a : FurtherApplication)
    (h : 0 < a.previousApplications) : ¬ a.valid cal := by
  rintro ⟨-, h2, -⟩
  omega

/-- r 41.3(1): no application may be made after the period (as extended)
has expired. -/
theorem out_of_time_barred (cal : Calendar) (a : FurtherApplication)
    (h : a.item.deadline.num < a.appliedOn.num) : ¬ a.valid cal := by
  rintro ⟨h1, -⟩
  omega

/-- r 41.3(1), (3), (5), on the reading that the application of r 41.3(1) is
the one made under r 41.3(5) (see `appliedOn`): notice to the defendant must
be given at least 28 clear days before the end of the period in the award
(as extended); a claimant who leaves notice later than that can never make
a valid application. -/
theorem notice_at_least_28_days_before_deadline (cal : Calendar) (a : FurtherApplication)
    (h : a.valid cal) : a.noticeToDefendant.num + 28 < a.item.deadline.num := by
  obtain ⟨h1, -, -, h5, h4⟩ := h
  rw [withinDaysAfter_long cal (by decide)] at h4
  have : a.noticeToDefendant.num + 28 ≤ a.noticePeriodEnds.num := by
    unfold noticePeriodEnds
    split
    · split <;> simp only [Date.add_num] <;> omega
    · simp only [Date.add_num]; omega
  omega

/-- r 41.3(3), (5): the application for directions comes no earlier than
the 29th and no later than the 49th day after the notice to the defendant,
where only the defendant is notified. -/
theorem directions_window (cal : Calendar) (a : FurtherApplication)
    (hi : a.noticeToInsurers = none) (h : a.valid cal) :
    a.noticeToDefendant.num + 29 ≤ a.appliedOn.num ∧
      a.appliedOn.num ≤ a.noticeToDefendant.num + 49 := by
  obtain ⟨-, -, -, h5, h4⟩ := h
  rw [withinDaysAfter_long cal (by decide)] at h4
  simp only [noticePeriodEnds, hi, Date.add_num] at h4 h5
  omega

end FurtherApplication

/-- Provisional damages for a risk of mesothelioma, period ending 31
December 2030. Notice on 1 November 2030 with directions sought on
1 December 2030 is valid. Notice on 10 December 2030 is too late: the
28-day notice period ends on 7 January 2031, after the period in the
award. -/
def meso : Specified := ⟨"mesothelioma", ofYMD 2030 12 31, []⟩

example : (FurtherApplication.mk meso 0 (ofYMD 2030 11 1) false none
    (ofYMD 2030 12 1)).valid Calendar.englandWales := by decide

example : ¬ (FurtherApplication.mk meso 0 (ofYMD 2030 12 10) false none
    (ofYMD 2031 1 8)).valid Calendar.englandWales := by decide

/-- Notice on Friday 1 November 2030: the 28-day notice period ends on
Friday 29 November. An application on 29 November gives only 27 clear days'
notice and is too early; Saturday 30 November is the first possible day and
Friday 20 December 2030 (21 days after 29 November) the last. -/
example : ¬ (FurtherApplication.mk meso 0 (ofYMD 2030 11 1) false none
    (ofYMD 2030 11 29)).valid Calendar.englandWales := by decide
example : (FurtherApplication.mk meso 0 (ofYMD 2030 11 1) false none
    (ofYMD 2030 11 30)).valid Calendar.englandWales := by decide
example : (FurtherApplication.mk meso 0 (ofYMD 2030 11 1) false none
    (ofYMD 2030 12 20)).valid Calendar.englandWales := by decide
example : ¬ (FurtherApplication.mk meso 0 (ofYMD 2030 11 1) false none
    (ofYMD 2030 12 21)).valid Calendar.englandWales := by decide

/-- With an extension to 31 December 2032 (r 41.2(3)), the same late notice
becomes valid. -/
example : (FurtherApplication.mk { meso with extensions := [ofYMD 2032 12 31] } 0
    (ofYMD 2030 12 10) false none (ofYMD 2031 1 8)).valid Calendar.englandWales := by decide

/-- An application is invalid if known insurers were not notified. -/
example : ¬ (FurtherApplication.mk meso 0 (ofYMD 2030 11 1) true none
    (ofYMD 2030 12 1)).valid Calendar.englandWales := by decide

/-! ## r 41.3A: apportionment in fatality cases -/

/-- A fatality claim in which a single sum is ordered or agreed. -/
structure FatalityClaim where
  /-- (1)(a)(i) a claim under the Fatal Accidents Act 1976. -/
  underFAA1976 : Bool
  /-- (1)(a)(ii) a claim under the Law Reform (Miscellaneous Provisions) Act
  1934. -/
  underLRMPA1934 : Bool
  /-- (2) the FAA claim is by or on behalf of more than one person. -/
  severalDependants : Bool
  /-- (1)(b), (2) a single sum of money is ordered or agreed. -/
  singleSum : Bool
  /-- (3) already apportioned by the court, a jury, or agreement. -/
  alreadyApportioned : Bool
  deriving Repr

/-- r 41.3A(1): apportionment between the claims under the two Acts. -/
def FatalityClaim.apportionBetweenActs (c : FatalityClaim) : Bool :=
  c.underFAA1976 && c.underLRMPA1934 && c.singleSum && !c.alreadyApportioned

/-- r 41.3A(2): apportionment between the persons entitled under the 1976
Act. -/
def FatalityClaim.apportionBetweenDependants (c : FatalityClaim) : Bool :=
  c.underFAA1976 && c.severalDependants && c.singleSum && !c.alreadyApportioned

/-- r 41.3A(3): when the court apportions. -/
inductive ApportionmentOccasion
  /-- (3)(a) when giving directions under r 21.11. [QA r41-3a-3-a] The
  rule's parenthesis reads "(control of money received by a child or
  patient)". Rule 41.3A came into force on 6 April 2007 (S.I. 2006/3435
  r 9), when Part 21 spoke of a "patient"; the heading of r 21.11 as made
  was "Control of money recovered by or on behalf of child or patient".
  Part 21 was substituted from 1 October 2007 (S.I. 2007/2204), and the
  heading of r 21.11 is "Control of money recovered by or on behalf of a
  child or protected party". The cross-reference itself is right, so the
  occasion is modelled as directions under r 21.11 in its current form. -/
  | rule21_11Directions
  /-- (3)(b) otherwise, on application under Part 23. -/
  | part23Application
  deriving DecidableEq, Repr

def apportionmentOccasion (rule21_11Applies : Bool) : ApportionmentOccasion :=
  if rule21_11Applies then .rule21_11Directions else .part23Application

/-! ## rr 41.4–41.7: periodical payments, statements of case, indication -/

/-- r 41.4(2): "damages" in Section II means damages for future pecuniary
loss; "periodical payments" means payments under s 2(1) of the Damages
Act 1996. -/
inductive HeadOfLoss
  | futurePecuniary
  | pastLoss
  | painSufferingAndLossOfAmenity
  deriving DecidableEq, Repr

/-- r 41.4(2)(b): only future pecuniary loss is "damages" for Section II, so
only it may be ordered as periodical payments under s 2(1). -/
def HeadOfLoss.periodicalEligible : HeadOfLoss → Bool
  | .futurePecuniary => true
  | _ => false

/-- The form of award a party prefers. -/
inductive Preference
  | periodicalPayments
  | lumpSum
  deriving DecidableEq, Repr

/-- r 41.5: a party's statement of case in a personal injury claim. -/
structure StatementOfCase where
  /-- (1) the statement of whether periodical payments or a lump sum is
  more appropriate, if any. -/
  preference : Option Preference
  /-- (1) relevant particulars of the circumstances relied on. -/
  particulars : Bool
  deriving Repr

/-- r 41.5(1): a statement of preference must be accompanied by particulars. -/
def StatementOfCase.compliant (s : StatementOfCase) : Bool :=
  s.preference.isNone || s.particulars

/-- r 41.5(2): where no statement is given, the court may order one. -/
abbrev StatementOfCase.mayOrderStatement (s : StatementOfCase) : Prop :=
  s.preference = none

/-- r 41.5(3): where the particulars are insufficient, the court may order
further particulars. -/
abbrev StatementOfCase.mayOrderFurtherParticulars (s : StatementOfCase)
    (sufficient : Bool) : Prop :=
  s.preference.isSome = true ∧ sufficient = false

/-- r 41.6: the court must consider and indicate, as soon as practicable,
which form of award is likely to be more appropriate. Structural. -/
structure Indication where
  likelyForm : Preference
  deriving Repr

/-- r 41.7: in considering its indication or whether to order periodical
payments, the court must have regard to all the circumstances, in
particular the form of award that best meets the claimant's needs, and to
the factors in PD 41B. Structural. PD 41B is modelled in
`CPR/PD/PD41B.lean`, where `PD41B.considerations` sets `pd41BFactors` from
the para 1 factors. -/
structure Considerations where
  allCircumstances : Bool
  claimantsNeeds : Bool
  pd41BFactors : Bool
  deriving Repr

def Considerations.proper (c : Considerations) : Bool :=
  c.allCircumstances && c.claimantsNeeds && c.pd41BFactors

/-! ## r 41.8: the award -/

/-- The contents of an order for periodical payments. -/
structure PeriodicalOrder where
  /-- (1)(a) the annual amount, how each payment is to be made during the
  year and at what intervals. -/
  annualAmountAndIntervals : Bool
  /-- (1)(b)(i) the amount awarded for future loss of earnings and other
  income. -/
  futureEarningsAmount : Bool
  /-- (1)(b)(ii) the amount awarded for future care and medical costs and
  other recurring or capital costs. -/
  futureCareAmount : Bool
  /-- (1)(c) the claimant's annual future pecuniary losses are to be paid
  for the claimant's life, or for such other period as the court orders. -/
  durationStated : Bool
  /-- (1)(d) the amount of the payments is to vary annually by reference to
  the retail prices index. -/
  rpiIndexation : Bool
  /-- (1)(d), s 2(9): the court has ordered a different index or none. -/
  section2_9Order : Bool
  /-- (2) part of the award is to continue after the claimant's death for
  the benefit of dependants. -/
  continuesForDependants : Bool
  /-- (2) the relevant amount and duration, and how and when paid. -/
  dependantsDetails : Bool
  /-- (3) an amount under (1)(b) is to increase or decrease on a certain
  date. -/
  stepChange : Bool
  /-- (3)(a), (b) the date and the amount of the change at current value. -/
  stepChangeDetails : Bool
  /-- (4) damages for substantial capital purchases under (1)(b)(ii). -/
  capitalPurchases : Bool
  /-- (4)(a)–(c) the amount at current value, when paid, and RPI adjustment
  (unless otherwise ordered under s 2(9)). -/
  capitalPurchaseDetails : Bool
  deriving Repr, DecidableEq

/-- **r 41.8**: the order specifies everything it must. -/
def PeriodicalOrder.complete (o : PeriodicalOrder) : Bool :=
  o.annualAmountAndIntervals && o.futureEarningsAmount && o.futureCareAmount
    && o.durationStated && (o.rpiIndexation || o.section2_9Order)
    && (!o.continuesForDependants || o.dependantsDetails)
    && (!o.stepChange || o.stepChangeDetails)
    && (!o.capitalPurchases || o.capitalPurchaseDetails)

/-- r 41.8(1)(d): an order that is not RPI-linked is incomplete unless the
court has made an order under s 2(9) of the Damages Act 1996 (e.g. for
ASHE 6115 indexation of care costs). -/
theorem unindexed_needs_s2_9_order (o : PeriodicalOrder) (h1 : o.rpiIndexation = false)
    (h2 : o.section2_9Order = false) : o.complete = false := by
  simp [PeriodicalOrder.complete, h1, h2]

/-- r 41.8(3): a step change (e.g. care costs rising when parents can no
longer care) must be dated and quantified in the order. -/
theorem step_change_must_be_specified (o : PeriodicalOrder) (h1 : o.stepChange = true)
    (h2 : o.stepChangeDetails = false) : o.complete = false := by
  simp [PeriodicalOrder.complete, h1, h2]

/-! ## r 41.9: continuity of payment -/

/-- How the periodical payments are to be funded. -/
inductive Funding
  /-- s 2(4) of the Damages Act 1996: continuity is treated as reasonably
  secure (Ministerial guarantee, FSCS protection, or a government or health
  service body). -/
  | section2_4
  /-- An alternative method of funding ordered under r 41.9(2). -/
  | alternative (method : String)
  deriving DecidableEq, Repr

/-- The court's findings relevant to r 41.9(2). -/
structure ContinuityFindings where
  /-- (2)(a) continuity of payment under the order is reasonably secure. -/
  reasonablySecure : Bool
  /-- (2)(b) the criteria in PD 41B are met. -/
  pd41BCriteriaMet : Bool
  deriving Repr, DecidableEq

/-- **r 41.9(1), (2)**: the funding the order may specify. The s 2(4) method
is always available; an alternative only if continuity is reasonably
secure and the PD 41B criteria are met. r 41.9(3) is satisfied because an
`alternative` names its method. PD 41B is modelled in `CPR/PD/PD41B.lean`,
where `PD41B.findings` sets `pd41BCriteriaMet` from the para 3 criteria. -/
abbrev mayOrderFunding (f : ContinuityFindings) : Funding → Prop
  | .section2_4 => True
  | .alternative _ => f.reasonablySecure = true ∧ f.pd41BCriteriaMet = true

instance (f : ContinuityFindings) (x : Funding) : Decidable (mayOrderFunding f x) := by
  cases x <;> unfold mayOrderFunding <;> infer_instance

/-- r 41.9(2)(a): an alternative method of funding (e.g. a self-funded
scheme by an uninsured defendant) cannot be ordered unless continuity of
payment is reasonably secure. -/
theorem alternative_needs_security (f : ContinuityFindings) (m : String)
    (h : f.reasonablySecure = false) : ¬ mayOrderFunding f (.alternative m) := by
  simp [mayOrderFunding, h]

/-- r 41.9(1): s 2(4) funding is always permissible. -/
theorem section2_4_always (f : ContinuityFindings) : mayOrderFunding f .section2_4 := trivial

/-! ## r 41.10: assignment or charge -/

/-- r 41.10: where the court is satisfied under s 2(6)(a) of the 1996 Act
that special circumstances make an assignment or charge of periodical
payments necessary, it must, in deciding whether to approve it, have
regard to the factors in PD 41B. The power to approve exists only on that
satisfaction. PD 41B is modelled in `CPR/PD/PD41B.lean`, where
`PD41B.assignment_needs_factors` applies this predicate to the para 4
factors. -/
abbrev mayApproveAssignment (specialCircumstancesNecessary hadRegardToPD41B : Bool) : Prop :=
  specialCircumstancesNecessary = true ∧ hadRegardToPD41B = true

end Part41
end CPR
