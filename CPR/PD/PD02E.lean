import CPR.Part02.Interpretation
import CPR.Part02.Time

/-!
# Practice Direction 2E: Jurisdiction of the County Court that may be Exercised by a Legal Adviser

Supplements CPR Part 2 (r 2.4(2)).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part02/practice-direction-2e-jurisdiction-of-the-county-court-that-may-be-exercised-by-a-legal-adviser>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para     | Subject                                                         | Status |
|----------|-----------------------------------------------------------------|--------|
| 1.1      | Scope: claims in, and applications required to be made at, the Civil National Business Centre | formalised |
| 1.2      | Definitions: the Centre; "legal adviser"                       | formalised |
| 2.1      | Jurisdiction: the Schedule's work types, subject to its restrictions | formalised (linked to `Part02.CourtAct`) |
| 3.1–3.5  | Decisions without a hearing; reconsideration by a District Judge within 14 days | formalised |
| Schedule | 22 work types and their restrictions                            | formalised |

Counts: 5 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

r 2.4(2) lets a legal adviser, "defined in paragraph 1.2(b) of Practice
Direction 2E", exercise the jurisdiction of the County Court specified in
that practice direction; `Part02.CourtAct.withinPD2E` is the flag that this
file computes (`toCourtAct`). The rules cited in the Schedule (rr 6.15(1),
7.4, 7.6, 13.2, 13.3, 17.1(2), 17.4(1)(b), 19.4, 20.4(2)(b), 21.7(1)(c),
25.21, 26.4(1), 26.5(3)–(4), 40.6(2), (3)(b)(ii) and (5), 42.3, 74.12,
74.17) are current on legislation.gov.uk to 14 December 2026; r 25.21 is the
rule on applications for interim payments in Part 25 as substituted on
6 April 2025. Points in the text:

* [QA pd02e-schedule-row1] Row 1 of the Schedule has "Limited to errors made
  by the court" in both columns. The first column, which names the work
  type, gives no work type (`WorkType.row1`).
* [QA pd02e-schedule-row16] Row 16(b) ends "was made by a legal adviser"
  with no full stop; every other restriction in the second column ends with
  one.
* [QA pd02e-schedule-row17] Row 17 ends "Limited to applications where all
  parties consent to the payment.”." with a closing quotation mark and a
  second full stop.
-/

namespace CPR
namespace PD02E

open Date Part02 Calendar

/-! ## Para 1: scope and definitions -/

/-- Para 1.2(a): where a claim is proceeding. The Civil National Business
Centre includes the Production Centre and Money Claim Online. -/
inductive Centre
  | civilNationalBusinessCentre
  | productionCentre
  | moneyClaimOnline
  /-- A County Court hearing centre, or anywhere else. -/
  | other
  deriving DecidableEq, Repr

/-- Para 1.2(a). -/
def Centre.isCNBC : Centre → Bool
  | .other => false
  | _ => true

/-- Para 1.1(a)–(b): the matter is within the practice direction, as a claim
proceeding in the Centre or as an application that a rule or practice
direction requires to be made at the Centre. -/
def inScope (proceedingIn : Centre) (applicationRequiredAtCentre : Bool) : Bool :=
  proceedingIn.isCNBC || applicationRequiredAtCentre

/-- Para 1.2(b)(i)–(iii): the professional qualifications of a legal
adviser. -/
inductive Qualification
  | barrister
  | solicitor
  /-- A Fellow of the Chartered Institute of Legal Executives, or a CILEX
  lawyer. -/
  | cilex
  | none
  deriving DecidableEq, Repr

/-- Para 1.2(b): a court officer is a legal adviser if assigned to the
County Court, qualified under (i)–(iii), and acting with the consent of the
relevant Designated Civil Judge or their nominee. -/
structure Officer where
  assignedToCountyCourt : Bool
  qualification : Qualification
  dcjConsent : Bool
  deriving DecidableEq, Repr

def Officer.isLegalAdviser (o : Officer) : Bool :=
  o.assignedToCountyCourt && o.qualification != .none && o.dcjConsent

/-- A court officer without one of the three qualifications is never a
legal adviser, whatever consent is given. -/
theorem unqualified_not_adviser (a c : Bool) :
    (Officer.mk a .none c).isLegalAdviser = false := by
  cases a <;> cases c <;> rfl

/-! ## The Schedule -/

/-- The first column of the Schedule: the work types. -/
inductive WorkType
  /-- Row 1. [QA pd02e-schedule-row1] The first column reads "Limited to
  errors made by the court", the same words as the second column, so the
  work type is not stated. -/
  | row1
  /-- Row 2: application to extend time for service of the claim form
  (r 7.6). -/
  | extendClaimFormService
  /-- Row 3: service at an alternative place (r 6.15(1)). -/
  | alternativePlace
  /-- Row 4: extension of time to serve the particulars of claim. -/
  | extendParticularsService
  /-- Row 5: amending a party's address or details after service
  (r 17.1(2)). -/
  | amendAddress
  /-- Row 6: amending the particulars or the amount claimed (r 17.1(2)),
  excluding applications to which r 17.4(1)(b) applies. -/
  | amendParticulars
  /-- Row 7: adding or substituting a party (r 19.4). -/
  | addOrSubstituteParty
  /-- Row 8: setting aside default judgment under r 13.2. -/
  | setAsideMandatory
  /-- Row 9: setting aside default judgment under r 13.3. -/
  | setAsideDiscretionary
  /-- Row 10: varying a Part 12 default judgment under r 13.3. -/
  | varyDefaultJudgment
  /-- Row 11: extending time to file or serve a defence. -/
  | extendDefence
  /-- Row 12: counterclaim after a defence (r 20.4(2)(b)). -/
  | lateCounterclaim
  /-- Row 13: new litigation friend instead of an existing one
  (r 21.7(1)(c)). -/
  | newLitigationFriend
  /-- Row 14: extending time to comply with a notice of proposed allocation
  (r 26.4(1)). -/
  | extendAllocationNotice
  /-- Row 15: a stay under r 26.5(3), or extending it under r 26.5(4). -/
  | stay
  /-- Row 16: removing a stay. [QA pd02e-schedule-row16] Row 16(b) has no
  full stop. -/
  | removeStay
  /-- Row 17: interim payments (r 25.21). [QA pd02e-schedule-row17] -/
  | interimPayment
  /-- Row 18: entering and sealing an agreed judgment (r 40.6(2)). -/
  | agreedJudgment
  /-- Row 19: judgments or orders in agreed terms (r 40.6(5), including
  orders under r 40.6(3)(b)(ii)). -/
  | agreedTermsOrder
  /-- Row 20: order that a solicitor has ceased to act (r 42.3). -/
  | solicitorCeased
  /-- Row 21: certificate of judgment for enforcement abroad (r 74.12). -/
  | certificateAbroad
  /-- Row 22: certificate of money provisions for enforcement elsewhere in
  the United Kingdom (r 74.17). -/
  | certificateUK
  deriving DecidableEq, Repr

/-- The facts the restrictions in the second column turn on. Fields that do
not matter to a work type are ignored. -/
structure Facts where
  /-- Row 1: the error was made by the court. -/
  errorByCourt : Bool := false
  /-- Rows 2 and 11: this is the first such application (row 11: by this
  defendant). -/
  firstApplication : Bool := false
  /-- Row 2(a): made within the period in r 7.6(2); row 4: within the r 7.4
  period, or any extension of it. -/
  withinRulePeriod : Bool := false
  /-- Row 2(b): the limitation period for the claim has not expired; row 12:
  that for the counterclaim has not expired. -/
  limitationNotExpired : Bool := false
  /-- Row 6(a): the application was received before a defence was filed. -/
  beforeDefence : Bool := false
  /-- Row 6(b): the claim has been, or would normally be, allocated to the
  small claims track or the fast track. -/
  smallOrFastTrack : Bool := false
  /-- Row 6: r 17.4(1)(b) applies (a period of limitation has expired). -/
  r17_4Applies : Bool := false
  /-- Rows 7, 9, 16 and 17: the consent required by the row has been given.
  Row 7: all existing parties served who have acknowledged service, and the
  proposed new party; rows 9, 16, 17: all parties. -/
  allConsent : Bool := false
  /-- Row 9(b): the judgment is not satisfied. -/
  judgmentNotSatisfied : Bool := false
  /-- Row 10: the application relates to the time or rate of payment. -/
  timeOrRateOnly : Bool := false
  /-- Rows 11, 14 and 15: the length of the extension or stay, in days. -/
  periodDays : Nat := 0
  /-- Row 16(b): the stay was ordered by a legal adviser. -/
  stayByLegalAdviser : Bool := false
  deriving DecidableEq, Repr

/-- Para 2.1 and the second column: whether a legal adviser may deal with
work of type `w` on facts `f`. Rows with nothing in the second column are
unrestricted. -/
def allowed (w : WorkType) (f : Facts) : Bool :=
  match w with
  | .row1 => f.errorByCourt
  | .extendClaimFormService => f.firstApplication && f.withinRulePeriod && f.limitationNotExpired
  | .extendParticularsService => f.withinRulePeriod
  | .amendParticulars => !f.r17_4Applies && (f.beforeDefence || f.smallOrFastTrack)
  | .addOrSubstituteParty => f.allConsent
  | .setAsideDiscretionary => f.allConsent && f.judgmentNotSatisfied
  | .varyDefaultJudgment => f.timeOrRateOnly
  | .extendDefence => f.firstApplication && decide (f.periodDays ≤ 28)
  | .lateCounterclaim => f.limitationNotExpired
  | .extendAllocationNotice => decide (f.periodDays ≤ 28)
  | .stay => decide (f.periodDays ≤ 28)
  | .removeStay => f.allConsent || f.stayByLegalAdviser
  | .interimPayment => f.allConsent
  | .alternativePlace | .amendAddress | .setAsideMandatory | .newLitigationFriend
  | .agreedJudgment | .agreedTermsOrder | .solicitorCeased | .certificateAbroad
  | .certificateUK => true

/-- Row 8: a mandatory set-aside under r 13.2 is always within a legal
adviser's jurisdiction. -/
theorem mandatory_set_aside_unrestricted (f : Facts) : allowed .setAsideMandatory f = true := rfl

/-- Row 9: a discretionary set-aside needs the consent of all parties. -/
theorem discretionary_needs_consent (f : Facts) (h : f.allConsent = false) :
    allowed .setAsideDiscretionary f = false := by
  simp [allowed, h]

/-- Row 11: a defence extension of more than 28 days is for a judge. -/
theorem long_defence_extension_for_judge (f : Facts) (h : 28 < f.periodDays) :
    allowed .extendDefence f = false := by
  simp [allowed]; omega

/-- Row 6: an amendment to which r 17.4(1)(b) applies (a limitation period
has expired) is never for a legal adviser. -/
theorem post_limitation_amendment_excluded (f : Facts) (h : f.r17_4Applies = true) :
    allowed .amendParticulars f = false := by
  simp [allowed, h]

/-- r 2.4(2): the court act of dealing with work of type `w` on facts `f` in
a claim within para 1.1, as an act of the County Court. -/
def toCourtAct (w : WorkType) (f : Facts) (formal : Bool) : CourtAct :=
  { court := .countyCourt, formalOrAdministrative := formal,
    withinPD2E := allowed w f, specialProvision := none }

/-- r 2.4(2) with para 2.1: a legal adviser may perform the act exactly when
the Schedule allows it. -/
theorem adviser_may_iff (w : WorkType) (f : Facts) (formal : Bool) :
    (toCourtAct w f formal).mayPerform .legalAdviser ↔ allowed w f = true := by
  simp [toCourtAct, CourtAct.mayPerform]

/-! ## Para 3: reconsideration -/

/-- Para 3.1, 3.5: both the decision and its reconsideration are made
without a hearing. -/
def hearingHeld : Bool := false

/-- Para 3.2–3.4: a request that a District Judge reconsider a legal
adviser's decision. -/
structure Request where
  /-- The day the party was served with notice of the decision. -/
  noticeServed : Date
  /-- The day the request is filed. -/
  filed : Date
  /-- Para 3.4: the request includes a summary of the issue and an
  explanation (optional, because para 3.4 says "may include"). -/
  summaryIncluded : Bool
  deriving DecidableEq, Repr

/-- Para 3.3: the request is filed within 14 days after service of the
notice. A summary is optional (para 3.4) and does not affect time. -/
abbrev Request.inTime (cal : Calendar) (r : Request) : Prop :=
  withinDaysAfter cal 14 r.noticeServed r.filed

/-- Para 3.3: the period is more than 5 days, so weekends and bank holidays
count (r 2.8(4)) and the last day is the 14th calendar day after service. -/
theorem inTime_iff (cal : Calendar) (r : Request) :
    r.inTime cal ↔ r.noticeServed.num ≤ r.filed.num ∧ r.filed.num ≤ r.noticeServed.num + 14 :=
  withinDaysAfter_long cal (by decide) _ _

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Notice of a legal adviser's decision served on Thursday 23 December 2027:
a request for reconsideration may be filed up to Thursday 6 January 2028,
although Christmas, Boxing Day and New Year bank holidays fall within the
period. -/
example : Request.inTime ew ⟨ymd 2027 12 23, ymd 2028 1 6, false⟩ := by decide
example : ¬ Request.inTime ew ⟨ymd 2027 12 23, ymd 2028 1 7, true⟩ := by decide

/-- A first application for 28 more days to file a defence is within row 11;
29 days is not. -/
example : allowed .extendDefence { firstApplication := true, periodDays := 28 } = true := rfl
example : allowed .extendDefence { firstApplication := true, periodDays := 29 } = false := rfl

end PD02E
end CPR
