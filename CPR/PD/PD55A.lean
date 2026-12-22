import CPR.Part55.Main
import CPR.Part55.Accelerated

/-!
# Practice Direction 55A: Possession claims

Supplements CPR Part 55.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part55/pd_part55a>,
page "Updated: Thursday, 1 December 2022", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                       | Status |
|-----------|---------------------------------------------------------------|--------|
| 1.1–1.4   | County Court or High Court; circumstances for the High Court  | formalised |
| 1.5–1.6   | Forms; High Court mortgage claims                             | structural |
| 1.7–1.8   | Other claims joined to a Section I possession claim           | formalised |
| 1.9       | Demotion claims                                               | formalised |
| 2.1       | Contents of particulars of claim                              | formalised |
| 2.2–2.4B  | Residential tenancies; rent arrears schedule                  | formalised |
| 2.5–2.5A  | Mortgage possession claims                                    | formalised |
| 2.6–2.7   | Trespassers; demoted tenancies                                | formalised |
| 3.1–3.3   | Shortening the r 55.5 periods                                 | formalised (linked to r 55.5) |
| 4.1       | Stakes and envelopes for service on trespassers               | formalised (linked to r 55.6(b)) |
| 5.1–5.5   | Evidence at the hearing                                       | formalised |
| 7.1–7.2   | Time orders; charging orders                                  | formalised |
| A8.1      | Issue and sending on in Section II claims                     | structural |
| 8.1–8.4   | Postponement of possession for exceptional hardship           | formalised (linked to rr 55.16–55.18) |
| 9.1–9.2   | Interim possession order forms                                | structural |
| 10.1–10.10 | Orders fixing a date for possession                          | formalised |
| 11.1–11.8 | Renting Homes (Wales) possession claims                       | formalised |

The practice direction has no paragraph 6.

Counts: 14 formalised, 0 partial, 3 structural, 0 omitted.

## Source check

The rules cited (rr 3.1(2)(a)–(b), 7.3, 23.7, 23.10, 55.2(1), 55.5(2)–(3),
55.6(b), 55.8(3)–(4), 55.16(2), 55.17, 55.18(1) and (3)) exist and say what
the practice direction attributes to them, on legislation.gov.uk to
14 December 2026. Points in the text:

* [QA pd55a-para1-9] Para 1.9 requires a demotion claim to be started "in
  the County Court for the district in which the land is situated". Since
  22 April 2014 there has been a single County Court without districts; the
  rest of the practice direction (para 1.1(2), para A8.1) and r 55.3(1)
  speak of the County Court hearing centre serving the address where the
  land is situated (`demotionClaimCentre`).
* [QA pd55a-para7-2] Para 7.2 directs a party enforcing a charging order by
  sale to "the procedure set out in rule 73.10". r 73.10 is now about
  further consideration of a charging order application without a hearing;
  the order for sale is in r 73.10C (`chargingOrderSaleRule`).
* [QA pd55a-para10-8] Para 10.8 disapplies "paragraphs 2.3, 2.4 and 2.5 of
  Practice Direction 23A (dealing with applications without a hearing)". In
  PD 23A as published, paras 2.3 and 2.4 deal with applications without a
  hearing and para 2.5 says that every application should be made as soon
  as it appears necessary (`pd23AParasDisapplied`).
* [QA pd55a-section5] Para 11.1 reads "paragraph 11. 3", with a space in
  the number, and para 11.4(a) reads "particular of claim" for "particulars
  of claim".

Para 1.6 assigns High Court mortgage possession claims to a Property,
Trusts and Probate List of the Business and Property Division, the Division
created on 1 October 2026 (Part 57A). The 14 days and 3 months of para 10.3
are periods of more than 5 days, so every day counts (r 2.8(4) does not
apply).
-/

namespace CPR
namespace PD55A

open Date Part02 Calendar

/-! ## Para 1: starting the claim -/

/-- Para 1.3: the circumstances which may justify starting in the High
Court. -/
structure HighCourtCircumstances where
  /-- (1) complicated disputes of fact. -/
  complicatedFacts : Bool
  /-- (2) points of law of general importance. -/
  importantLaw : Bool
  /-- (3) a claim against trespassers with a substantial risk of public
  disturbance or serious harm requiring immediate determination. -/
  trespasserRisk : Bool
  /-- Para 1.4: the value of the property or the amount of any financial
  claim is high. -/
  highValue : Bool
  deriving DecidableEq, Repr

/-- Paras 1.1(1), 1.3–1.4: a circumstance listed in para 1.3 is present.
Value alone is not one of them (para 1.4: it "will not normally justify"
the High Court).

Modelling choice: the listed circumstances are those that "may, in an
appropriate case" justify the High Court; whether they do in a given case
is for the court. -/
def HighCourtCircumstances.listed (c : HighCourtCircumstances) : Bool :=
  c.complicatedFacts || c.importantLaw || c.trespasserRisk

/-- Para 1.4: value alone is never a listed circumstance. -/
theorem value_alone_not_listed : (HighCourtCircumstances.mk false false false true).listed = false :=
  rfl

/-- Para 1.2: what the court will normally do with a claim started in the
High Court that should have been started in the County Court. -/
inductive WrongCourtOutcome
  | strikeOut
  | transferToCountyCourt
  deriving DecidableEq, Repr

/-- Para 1.2 with r 55.3(2): the claim must still have the r 55.3(2)
certificate to be properly started; a listed circumstance does not replace
it (`Part55.Start.proper`). -/
theorem certificate_still_needed (s : Part55.Start) (h : s.court = .highCourt)
    (hc : s.highCourtCertificate = false) : ¬ s.proper :=
  Part55.highCourt_needs_certificate s h hc

/-- Para 1.5: the defence forms. -/
inductive DefenceForm
  | n11 | n11B | n11M | n11R
  deriving DecidableEq, Repr

/-- Paras 1.7–1.8: a claim that is not a possession claim may use the
Section I procedure if started in the same claim form as a possession claim
that must be brought under Section I (r 55.2(1)). -/
def mayUseSectionI (isPossessionClaim sameClaimFormAsSectionIClaim : Bool) : Bool :=
  isPossessionClaim || sameClaimFormAsSectionIClaim

/-- Para 1.9: where a claim form including a demotion claim is started.

[QA pd55a-para1-9] The paragraph says "the County Court for the district in
which the land is situated". The model reads it as the County Court hearing
centre serving the address where the land is situated, the place to which
r 55.3(1)(c) sends a possession claim (`Part55.countyCourtCentres`). -/
def demotionClaimCentre {α : Type} (servingAddress : α) : α := servingAddress

/-- A demotion claim ends up where any other Section I possession claim
does. -/
theorem demotion_centre_agrees {α : Type} [DecidableEq α] (madeAt s : α) :
    demotionClaimCentre s = (Part55.countyCourtCentres madeAt s).2 :=
  (Part55.ends_up_at_local_centre madeAt s).symm

/-! ## Para 2: particulars of claim -/

/-- Para 2.1: the contents of the particulars in every possession claim. -/
structure GeneralParticulars where
  /-- (1) the land. -/
  land : Bool
  /-- (2) whether it is residential property. -/
  residentialStated : Bool
  /-- (3) the ground for possession. -/
  ground : Bool
  /-- (4) details of any mortgage or tenancy agreement. -/
  mortgageOrTenancy : Bool
  /-- (5) every person in possession, to the claimant's knowledge. -/
  personsInPossession : Bool
  deriving DecidableEq, Repr

def GeneralParticulars.complete (p : GeneralParticulars) : Bool :=
  p.land && p.residentialStated && p.ground && p.mortgageOrTenancy && p.personsInPossession

/-- Paras 2.3–2.4B: further contents where residential property let on a
tenancy is claimed. -/
structure TenancyParticulars where
  /-- The claim includes non-payment of rent. -/
  rentClaim : Bool
  /-- 2.3(1)–(5): amount due, schedule, daily rate, previous steps, the
  defendant's circumstances. -/
  arrearsDetails : Bool
  /-- 2.4: a person entitled to claim relief against forfeiture is known. -/
  reliefClaimantKnown : Bool
  /-- 2.4(1)–(2): that person's name and address, and a copy for service. -/
  reliefClaimantDetails : Bool
  /-- 2.4A: the claim relates to the tenant's conduct. -/
  conductClaim : Bool
  conductDetails : Bool
  /-- 2.4B: the claim relies on a statutory ground. -/
  statutoryGround : Bool
  groundsSpecified : Bool
  deriving DecidableEq, Repr

def TenancyParticulars.complete (p : TenancyParticulars) : Bool :=
  (!p.rentClaim || p.arrearsDetails) && (!p.reliefClaimantKnown || p.reliefClaimantDetails)
    && (!p.conductClaim || p.conductDetails) && (!p.statutoryGround || p.groundsSpecified)

/-- The date two years before `d`.

Modelling choice: the same day and month two years earlier; for 29 February
`Date.ofYMD` gives 1 March in a year that is not a leap year. -/
def twoYearsBefore (d : Date) : Date := Date.ofYMD (d.year - 2) d.month d.day

/-- Paras 2.3(2) and 2.5(3)(a): the schedule of payments runs for the two
years before issue, or from the first date of default if that was less than
two years before issue. -/
def scheduleStart (issue firstDefault : Date) : Date :=
  if (twoYearsBefore issue).num < firstDefault.num then firstDefault else twoYearsBefore issue

/-- The schedule never starts more than two years before issue. -/
theorem scheduleStart_ge (issue firstDefault : Date) :
    (twoYearsBefore issue).num ≤ (scheduleStart issue firstDefault).num := by
  unfold scheduleStart; split <;> omega

/-- Paras 2.3A and 2.5A: a longer history is stated in the particulars and
exhibited to a witness statement. -/
def longerHistoryProper (reliesOnLonger statedInParticulars exhibited : Bool) : Bool :=
  !reliesOnLonger || (statedInParticulars && exhibited)

/-- Para 2.5: the further contents of a mortgagee's particulars. -/
structure MortgageParticulars where
  residential : Bool
  /-- 2.5(1): land charge, matrimonial homes or Family Law Act 1996 notices. -/
  homeRightsRegistrations : Bool
  /-- 2.5(2): the state of the mortgage account (advance, payments,
  redemption figure within 14 days of the claim, interest rates). -/
  accountState : Bool
  /-- 2.5(3): the claim is for failure to pay periodic payments. -/
  arrearsClaim : Bool
  /-- 2.5(3)(a)–(b): schedule and other payments. -/
  arrearsDetails : Bool
  /-- 2.5(4): whether a regulated consumer credit agreement, and the date of
  any s 76 or s 87 Consumer Credit Act 1974 notice. 2.5(5): "if
  appropriate", details showing that the property is not one to which s 141
  of that Act applies. -/
  consumerCredit : Bool
  /-- 2.5(6): the defendant's circumstances. -/
  defendantCircumstances : Bool
  /-- 2.5(7): any tenancy between mortgagor and mortgagee. -/
  tenancyDetails : Bool
  /-- 2.5(8): previous steps to recover. -/
  previousSteps : Bool
  deriving DecidableEq, Repr

def MortgageParticulars.complete (p : MortgageParticulars) : Bool :=
  (!p.residential || p.homeRightsRegistrations) && p.accountState
    && (!p.arrearsClaim || p.arrearsDetails) && p.consumerCredit && p.defendantCircumstances
    && p.tenancyDetails && p.previousSteps

/-- Para 2.5(2)(b): the redemption figure is stated at a date not more than
14 days after the claim started. -/
abbrev redemptionDateOk (claimStarted stated : Date) : Prop :=
  claimStarted.num ≤ stated.num ∧ stated.num ≤ claimStarted.num + 14

/-- Para 2.6: a claim against trespassers states the claimant's interest and
how the land came to be occupied without licence or consent. Para 2.7: a
claim under s 143D Housing Act 1996 attaches the s 143E notice. -/
structure OtherParticulars where
  interestStated : Bool
  circumstancesStated : Bool
  s143ENoticeAttached : Bool
  deriving DecidableEq, Repr

def OtherParticulars.complete (againstTrespassers s143D : Bool) (p : OtherParticulars) : Bool :=
  (!againstTrespassers || (p.interestStated && p.circumstancesStated))
    && (!s143D || p.s143ENoticeAttached)

/-! ## Para 3: hearing date -/

/-- Para 3.2: the matters that call for particular consideration of
shortening the r 55.5 periods. -/
structure ShorteningFactors where
  /-- (1) assault or threatened assault on the claimant, staff or another
  resident. -/
  assault : Bool
  /-- (2) reasonable grounds for fearing an assault. -/
  fearOfAssault : Bool
  /-- (3) serious damage or threatened serious damage to property. -/
  seriousDamage : Bool
  deriving DecidableEq, Repr

def ShorteningFactors.any (f : ShorteningFactors) : Bool :=
  f.assault || f.fearOfAssault || f.seriousDamage

/-- Para 3.1 with r 3.1(2)(a)–(b): the court may shorten the periods in
r 55.5(2) and (3). A hearing fixed under a shortening order satisfies the
r 55.5 timetable as modelled in `Part55.hearingTimetableOk`. -/
theorem shortened_timetable_ok (cal : Calendar) (i h s : Date) :
    Part55.hearingTimetableOk cal true i h s := Or.inl rfl

/-! ## Para 4: service on trespassers -/

/-- Para 4.1: where the court serves under r 55.6(b) (stakes), the claimant
provides the stakes and transparent envelopes. -/
def claimantProvidesStakes (courtServes stakesMethod : Bool) : Bool := courtServes && stakesMethod

/-- Para 4.1 applies to the r 55.6(b) method (`Part55.UnknownsService.stakes`). -/
def para4_1Applies (courtServes : Bool) (u : Part55.UnknownsService) : Bool :=
  claimantProvidesStakes courtServes u.stakes

/-! ## Para 5: the hearing -/

/-- Paras 5.2 and 5.5: what the claimant brings or proves at the hearing. -/
structure ClaimantHearingEvidence where
  /-- 5.2: arrears and interest, up to date if possible (a daily rate may be
  given). -/
  arrearsUpToDate : Bool
  /-- 5.5: completed copies of Form N123. -/
  n123Copies : Nat
  deriving DecidableEq, Repr

def ClaimantHearingEvidence.complies (arrearsRelevant : Bool) (e : ClaimantHearingEvidence) : Bool :=
  (!arrearsRelevant || e.arrearsUpToDate) && decide (2 ≤ e.n123Copies)

/-- Para 5.4: where a witness does not attend and the other party disputes
material evidence in the statement, the court will normally adjourn for
oral evidence. -/
def normallyAdjourn (makerAbsent materialEvidenceDisputed : Bool) : Bool :=
  makerAbsent && materialEvidenceDisputed

/-! ## Para 7: consumer credit and charging orders -/

/-- Para 7.1: how a defendant applies for a time order under s 129 Consumer
Credit Act 1974. -/
inductive TimeOrderRoute
  | inDefence
  | applicationNotice
  deriving DecidableEq, Repr

/-- [QA pd55a-para7-2] The rule para 7.2 names for enforcing a charging order
by sale ("rule 73.10"), and the rule that now provides for an order for sale
(r 73.10C; r 73.10 is further consideration without a hearing). -/
def chargingOrderSaleRuleCited : String := "73.10"
def chargingOrderSaleRule : String := "73.10C"

/-! ## Para 8: postponement of possession (Section II) -/

/-- s 89 Housing Act 1980, applied by paras 8.2 and 8.4: the latest date to
which possession may be postponed, 6 weeks after the order. -/
def latestPossessionDate (orderMade : Date) : Date := orderMade + 42

/-- Para 8.2: the judge postpones possession without a hearing only if the
date is 6 weeks after the order (or an earlier date the defendant asked for)
and the claimant indicated in the claim form that an order without a hearing
was acceptable. Otherwise para 8.3 requires a hearing under r 55.18(1). -/
structure PostponementFacts where
  exceptionalHardship : Bool
  orderMade : Date
  proposedDate : Date
  /-- The earlier date the defendant asked for, if any. -/
  defendantAsked : Option Date
  claimantContent : Bool
  deriving DecidableEq, Repr

def PostponementFacts.dateOk (p : PostponementFacts) : Bool :=
  match p.defendantAsked with
  | some d => p.proposedDate == d && decide (d.num ≤ (latestPossessionDate p.orderMade).num)
  | none => p.proposedDate == latestPossessionDate p.orderMade

/-- Para 8.2: postponement on the papers is available. -/
def PostponementFacts.withoutHearing (p : PostponementFacts) : Bool :=
  p.exceptionalHardship && p.dateOk && p.claimantContent

/-- Para 8.3: in all other cases where postponement is sought, a hearing is
directed under r 55.18(1). -/
def PostponementFacts.hearingRequired (p : PostponementFacts) : Bool := !p.withoutHearing

/-- If the claimant did not agree to an order without a hearing, a
postponement always needs a hearing. -/
theorem no_consent_hearing (p : PostponementFacts) (h : p.claimantContent = false) :
    p.hearingRequired = true := by
  simp [PostponementFacts.hearingRequired, PostponementFacts.withoutHearing, h]

/-- Para 8.4 with r 55.18(3): at the hearing the judge may vary the order to
a later date only if satisfied of exceptional hardship
(`Part55.Accelerated.mayVaryPossessionDate`), and to no later than 6 weeks
after the order. -/
abbrev mayVaryTo (hearingHeld hardship : Bool) (orderMade newDate : Date) : Prop :=
  Part55.Accelerated.mayVaryPossessionDate hearingHeld hardship ∧
    newDate.num ≤ (latestPossessionDate orderMade).num

/-! ## Para 9: interim possession orders -/

/-- Paras 9.1–9.2: the forms in Section III claims. The model treats these
paragraphs as structural. -/
inductive IPOForm
  | n5 | n130 | n133 | n134
  deriving DecidableEq, Repr

/-! ## Para 10: orders fixing a date for possession -/

/-- Para 10.3: the notice is given at least 14 days and not more than
3 months before the application.

Modelling choice: "at least 14 days before" is 14 clear days (r 2.8(3));
"not more than 3 months before" means the application is made on or before
the corresponding date 3 months after the notice (`Date.addMonths`). -/
abbrev noticeTimingOk (cal : Calendar) (notice applied : Date) : Prop :=
  atLeastDaysBefore cal 14 applied notice ∧ applied.num ≤ (notice.addMonths 3).num

/-- Para 10.4: the contents of the notice. -/
structure FixingNotice where
  /-- (1) the intention to apply. -/
  intention : Bool
  /-- (2) the arrears and the breaches, with a rent account statement. -/
  arrearsAndBreaches : Bool
  /-- (3) a request to reply within 7 days. -/
  replyRequest : Bool
  /-- (4) the defendant's right to apply for postponement or a stay. -/
  rightsStated : Bool
  deriving DecidableEq, Repr

def FixingNotice.complete (n : FixingNotice) : Bool :=
  n.intention && n.arrearsAndBreaches && n.replyRequest && n.rightsStated

/-- Paras 10.6–10.7: the application. -/
structure FixingApplication where
  /-- 10.6: a Part 23 application notice stating whether a housing benefit
  claim is outstanding. -/
  noticeStatesHousingBenefit : Bool
  /-- 10.7(1)–(2): copies of the notice, the reply and later
  correspondence. -/
  copies : Bool
  /-- 10.7(3): a rent account statement. -/
  rentStatement : Bool
  deriving DecidableEq, Repr

def FixingApplication.complete (a : FixingApplication) : Bool :=
  a.noticeStatesHousingBenefit && a.copies && a.rentStatement

/-- Para 10.8: the Part 23 provisions that do not apply. -/
def rulesDisapplied : List String := ["23.7", "23.10"]

/-- [QA pd55a-para10-8] The PD 23A paragraphs para 10.8 disapplies. In
PD 23A as published, para 2.5 is the duty to apply promptly, not a provision
on applications without a hearing. -/
def pd23AParasDisapplied : List String := ["2.3", "2.4", "2.5"]

/-- Para 10.9(1): the District Judge "will normally determine the application
without a hearing by fixing the date for possession as the next working
day".

Modelling choice: the paragraph does not say which day "the next working
day" follows. It is read as the next business day (r 6.2(b)) after the day
on which the District Judge determines the application. -/
def fixedPossessionDate (cal : Calendar) (determined : Date) : Option Date :=
  cal.nextBusinessDayAfter determined

/-- Para 10.7(3): the period of the rent account statement: from the first
failure to pay under the order, or two years before the application if that
failure was more than two years earlier. -/
def statementStart (application firstFailure : Date) : Date :=
  if firstFailure.num < (twoYearsBefore application).num then twoYearsBefore application
  else firstFailure

/-! ## Para 11: Renting Homes (Wales) possession claims -/

/-- Para 11.3: the paragraphs of Sections I, II and IV that do not apply to
Renting Homes possession claims. -/
def notApplyingInWales : List String := ["2.1(2)", "2.4", "2.5", "2.5A", "2.6", "4.1", "7.1", "7.2"]

/-- Para 11.1: whether a paragraph applies to a Renting Homes possession
claim. Section III (paras 9.1–9.2) is not applied. -/
def appliesInWales (para : String) (inSectionIII : Bool) : Bool :=
  !inSectionIII && !notApplyingInWales.contains para

/-- The mortgage particulars of para 2.5 do not apply to a Renting Homes
possession claim. -/
example : appliesInWales "2.5" false = false := rfl
example : appliesInWales "2.3" false = true := rfl

/-- Para 11.4(a): the Welsh claim and particulars forms. -/
inductive WelshForm
  | n5W | n5BW | n121W | n120W | n119W | n11RW
  deriving DecidableEq, Repr

/-- Para 11.4(c): a claim for an extended possession order is in the
relevant claim form and accompanied by the notice under s 65(3)(b) Renting
Homes (Wales) Act 2016. -/
def extendedOrderClaimProper (rightForm noticeAttached : Bool) : Bool := rightForm && noticeAttached

/-- Paras 11.7–11.8: the 2016 Act provisions read in. Para 11.7 adds s 219 to
s 89 Housing Act 1980 (paras 8.1, 8.3, 8.4); para 11.8 adds s 211(2)–(3) to
para 10.1. -/
def postponementProvisions : List String := ["Housing Act 1980 s 89", "2016 Act s 219"]

/-! ## Dated examples -/

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- Para 2.3(2): for a claim issued on 15 March 2027 where the tenant first
defaulted on 1 June 2024, the schedule runs from 15 March 2025; with a
first default on 1 June 2025, from that date. -/
example : scheduleStart (ymd 2027 3 15) (ymd 2024 6 1) = ymd 2025 3 15 := by decide
example : scheduleStart (ymd 2027 3 15) (ymd 2025 6 1) = ymd 2025 6 1 := by decide

/-- Para 8.2: an order made on Monday 1 March 2027 may postpone possession
to Monday 12 April 2027 at the latest. -/
example : latestPossessionDate (ymd 2027 3 1) = ymd 2027 4 12 := by decide

/-- Para 10.3: notice given on Monday 1 February 2027 allows an application
from Tuesday 16 February 2027 (14 clear days) until Saturday 1 May 2027. -/
example : noticeTimingOk ew (ymd 2027 2 1) (ymd 2027 2 16) := by decide
example : ¬ noticeTimingOk ew (ymd 2027 2 1) (ymd 2027 2 15) := by decide
example : noticeTimingOk ew (ymd 2027 2 1) (ymd 2027 5 1) := by decide
example : ¬ noticeTimingOk ew (ymd 2027 2 1) (ymd 2027 5 2) := by decide

/-- Para 10.9(1): for an application determined on Thursday 25 March 2027,
the date for possession is normally fixed as Tuesday 30 March 2027, after
Good Friday, the weekend and Easter Monday. -/
example : fixedPossessionDate ew (ymd 2027 3 25) = some (ymd 2027 3 30) := by decide

end PD55A
end CPR
