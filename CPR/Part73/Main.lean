import CPR.Part02.Time
import CPR.Part02.Interpretation

/-!
# CPR Part 73: Charging Orders, Stop Orders and Stop Notices

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/73> (stated to be up to
date to 14 December 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part73>
(page "Updated: Monday, 14 August 2023"). The two texts agree in substance; the differences
are listed at the end of this docstring.

The order for sale which older editions numbered r 73.10 has been r 73.10C
since 6 April 2016 (S.I. 2016/234, which substituted rr 73.1–73.10C for the
old rr 73.1–73.10). Rule 73.10 is now "further consideration" of an interim
charging order made at the Civil National Business Centre (CNBC).

| Rule | Subject | Status |
|---|---|---|
| r 73.1 | Scope; definitions (home court, final / interim charging order, legal adviser, securities) | formalised (home court as a function; the rest as types) |
| r 73.2 | Scope of Section I (s 1 of the 1979 Act; reg 50 of the 1992 Regulations) | formalised |
| r 73.3 | Application: without notice; CNBC or (fund in court) the hearing centre that made the judgment; one application for several judgments; form and statement of truth | formalised |
| r 73.4 | Interim order at the CNBC: paper decision; when a court officer may deal; exceptions; officer / judge powers; transfer to the home court | formalised |
| r 73.5 | Reconsideration of a court officer's decision within 14 days | formalised |
| r 73.6 | Interim order elsewhere: judge on paper, must fix a hearing | formalised (the hearing is part of the route by construction) |
| r 73.7 | Service of the interim order: 21 / 28 days (CNBC); 21 days / 2 days before the hearing (elsewhere); who must be served; no permission to serve abroad | formalised |
| r 73.8 | Effect on securities: disposition invalid; liability of a person served who permits a transfer | formalised (liability as a computable function) |
| r 73.9 | Effect on funds in court | formalised |
| r 73.10 | Further consideration (CNBC, not transferred): 28-day objections; transfer to home court; paper decision; legal adviser's limited powers; unless orders under (6B); judge's powers; stop notice in order over securities; service | formalised |
| r 73.10ZA | Reconsideration of a legal adviser's decision within 14 days | formalised |
| r 73.10A | Further consideration at a hearing: objections 7 days before; court's powers; stop notice; service | formalised |
| r 73.10B | Discharge or variation: where to apply; transfer to home court | formalised |
| r 73.10C | Order for sale: separate Part 8 claim; venue; copy of the charging order | formalised, together with the statutory restrictions it is "subject to" (see below) |
| r 73.11 | "Stop order" | formalised |
| r 73.12 | Application for a stop order: High Court only; who may apply; how; service | formalised |
| r 73.13 | Stop order over funds in court: what it prohibits | formalised |
| r 73.14 | Stop order over securities: what it may prohibit; required contents | formalised |
| r 73.15 | Variation or discharge of a stop order | formalised |
| r 73.16 | "Stop notice"; "securities" excludes securities held in court | formalised |
| r 73.17 | Request for a stop notice: High Court; draft and evidence; officer must issue if compliant; service | formalised |
| r 73.18 | Effect of a stop notice: in force from service; 14 days' notice before a transfer | formalised |
| r 73.19 | Amended stop notice takes effect on service | formalised |
| r 73.20 | Withdrawal of a stop notice | formalised |
| r 73.21 | Discharge or variation of a stop notice | formalised |
| r 73.22 | Practice Direction 73 governs orders under s 23 Partnership Act 1890 | structural |

Counts: 25 formalised, 0 partial, 1 structural, 0 omitted (26 rules).

Files: this file covers rr 73.1–73.9 and r 73.10ZA's time limit;
`CPR/Part73/Consideration.lean` (imports this one) covers rr 73.10–73.10C;
`CPR/Part73/StopOrders.lean` (independent) covers rr 73.11–73.22.

## Statutory context modelled (not CPR text)

r 73.10C(1) is "subject to the provisions of any enactment". Three
restrictions on orders for sale come from statute, and are modelled because
the power in r 73.10C cannot be stated correctly without them. In the text
on legislation.gov.uk on 14 December 2026, they are:

* Charging Orders Act 1979 s 1(6)–(8): a charging order may be made although
  instalments are not in default (the court must take that into account);
* 1979 Act s 3(4A)–(4E): where the judgment is payable by instalments, the
  charge may not be enforced unless there has been default in payment of an
  instalment, and (absent rules of court) not unless an instalment that has
  fallen due remains unpaid at the time of enforcement;
* Charging Orders (Orders for Sale: Financial Thresholds) Regulations 2013
  (S.I. 2013/491) regs 2–4: where the judgment enforces a regulated
  agreement (Consumer Credit Act 1974 s 189(1)), an order for sale may not be
  made to recover less than £1,000, unless the application was made before 6 April 2013.

Money is in pence throughout.

## Differences between justice.gov.uk and legislation.gov.uk

* r 73.3: legislation.gov.uk shows a spent para (8) ("moved to become rule
  73.7(8)" by S.I. 2023/105); the justice.gov.uk page omits it silently
  [QA b3-part73].
* r 73.7(8): justice.gov.uk lacks the final full stop. No difference in
  substance [QA b3-part73].
* Other differences of form on justice.gov.uk, none of substance
  [QA b3-part73]: a comma after "Civil National Business Centre" in
  r 73.3(2); "(4) Omitted" at r 73.7(4), where legislation.gov.uk shows a
  dotted line; the contents entry "Rule 73.22 | Rule 73.22"; single
  quotation marks in rr 73.11 and 73.16; and Section headings in the form
  "SECTION I – CHARGING ORDERS" (legislation.gov.uk "SECTION I. CHARGING
  ORDERS" and "SECTION II—STOP ORDERS").

## Points in the official text

* r 73.1(2)(ea) [QA r73-1-2-ea]: the definition of "legal adviser", inserted
  in 2020, twice says "the county court" (`LegalAdviser`).
* r 73.7(2) [QA r73-7-2]: both sites print "the amount due under the
  judgement or order" (`paperCertificateInTime`).
* r 73.7(7)(e) [QA r73-7-7-e]: "(e) if the order relates to an interest under
  a trust, on such of the trustees as the court directs", with a stray "on"
  (`ServiceFacts`).
* Contents entry for r 73.9 [QA part73-contents-r73-9]: "Effect of interim
  charging order in relation to funds in court"; the heading over the rule
  reads "Effect of interim order in relation to funds in court"
  (`fundDispositionInvalid`).
* Contents entries for rr 73.15 and 73.22 [QA part73-contents-r73-15-r73-22]:
  see `CPR/Part73/StopOrders.lean`.
-/

namespace CPR
namespace Part73

open Date Calendar Part02

/-! ## r 73.1: scope and interpretation -/

/-- r 73.1(1): the three remedies of this Part, one per Section. -/
inductive Remedy
  | chargingOrder
  | stopOrder
  | stopNotice
  deriving DecidableEq, Repr

/-- r 73.1(1): the Section of this Part dealing with each remedy. -/
def Remedy.section : Remedy → Nat
  | .chargingOrder => 1
  | .stopOrder => 2
  | .stopNotice => 3

/-- A court location relevant to this Part. Districts are named by strings. -/
inductive Venue
  /-- The Civil National Business Centre (a County Court office). -/
  | cnbc
  /-- A County Court hearing centre, by district. -/
  | hearingCentre (district : String)
  /-- A High Court district registry, by district. -/
  | districtRegistry (district : String)
  /-- The Royal Courts of Justice. -/
  | rcj
  deriving DecidableEq, Repr

/-- The facts that fix the judgment debtor's home court (r 73.1(2)(c)). -/
structure HomeCourtFacts where
  /-- The court in which the application for a charging order is
  proceeding: the County Court or the High Court. -/
  proceedingIn : Court
  /-- The application is under the 1992 Regulations (council tax). -/
  under1992Regulations : Bool
  /-- The district in which the relevant dwelling (reg 50(3)(b) of the 1992
  Regulations) is situated. -/
  dwellingDistrict : String
  /-- The district in which the judgment debtor resides or carries on
  business. -/
  debtorDistrict : String
  /-- There is a district registry for the debtor's district. -/
  districtRegistryExists : Bool
  deriving DecidableEq, Repr

/-- r 73.1(2)(c): the judgment debtor's home court.

Modelling choice: r 73.1(2)(c) defines the home court only for
applications proceeding in the County Court or the High Court; any other
court is treated like the High Court (it cannot arise, as s 1 of the 1979
Act confers the power only on those courts and the family court, which the
CPR do not govern). -/
def homeCourt (f : HomeCourtFacts) : Venue :=
  match f.proceedingIn with
  | .countyCourt =>
    if f.under1992Regulations then .hearingCentre f.dwellingDistrict
    else .hearingCentre f.debtorDistrict
  | _ => if f.districtRegistryExists then .districtRegistry f.debtorDistrict else .rcj

/-- The home court is never the CNBC: transfers "to the judgment debtor's
home court" (rr 73.4(6)(b), 73.10(3), 73.10B(2), 73.10C(2)) always take the
matter out of the Centre. -/
theorem homeCourt_ne_cnbc (f : HomeCourtFacts) : homeCourt f ≠ .cnbc := by
  unfold homeCourt
  split
  · split <;> simp
  · split <;> simp

/-- r 73.1(2)(ea): a legal adviser is a court officer assigned to the
County Court who is a barrister, solicitor or Fellow of CILEx, acting with
the consent of the relevant Designated Civil Judge or their nominee.

[QA r73-1-2-ea] The definition reads "a court officer assigned to the county
court" and "who may exercise the jurisdiction of the county court", in lower
case, although it was inserted on 30 March 2020 (S.I. 2020/82, r 9(2)(b)),
six years after the single County Court was created; the rest of Part 73
says "the County Court". Modelling choice: read as the County Court
(`assignedToCountyCourt`). -/
structure LegalAdviser where
  barrister : Bool
  solicitor : Bool
  cilexFellow : Bool
  assignedToCountyCourt : Bool
  dcjConsent : Bool
  deriving DecidableEq, Repr

abbrev LegalAdviser.qualified (l : LegalAdviser) : Prop :=
  l.assignedToCountyCourt = true ∧ l.dcjConsent = true ∧
    (l.barrister = true ∨ l.solicitor = true ∨ l.cilexFellow = true)

/-- Kinds of securities (s 2(2)(b) of the 1979 Act, as used in r 73.7(7)(f)). -/
inductive SecurityKind
  /-- (f)(i) stock for which the Bank of England keeps the register. -/
  | bankOfEnglandStock
  /-- (f)(ii) other government stock. -/
  | otherGovernmentStock
  /-- (f)(iii) stock of a body incorporated within England and Wales. -/
  | englishBodyStock
  /-- (f)(iv) stock of a foreign body, state or territory registered in a
  register kept in England and Wales. -/
  | foreignStockRegisteredHere
  /-- (f)(v) units of a unit trust with a register of unit holders kept in
  England and Wales. -/
  | unitTrustUnits
  deriving DecidableEq, Repr

/-- The asset over which the debtor's interest is to be charged. -/
inductive Asset
  | land
  /-- An interest under a trust (other than land). -/
  | trustInterest
  /-- Securities other than securities held in court. -/
  | securities (k : SecurityKind)
  /-- Funds in court, which include securities held in court (r 73.1(2)(d)). -/
  | fundInCourt
  /-- A partner's interest in partnership property (s 23 Partnership Act 1890). -/
  | partnershipProperty
  deriving DecidableEq, Repr

/-! ## r 73.2: scope of Section I -/

/-- r 73.2: the two statutory bases for a charging order. -/
inductive Basis
  /-- s 1 of the Charging Orders Act 1979. -/
  | act1979
  /-- reg 50 of the Council Tax (Administration and Enforcement)
  Regulations 1992. -/
  | regs1992
  deriving DecidableEq, Repr

/-! ## r 73.3: the application -/

/-- An application for a charging order. -/
structure Application where
  basis : Basis
  /-- The court to which the application is made (s 1 of the 1979 Act says
  which; r 73.3 says where in the County Court). -/
  court : Court
  asset : Asset
  /-- The application is under s 2(1)(b)(i) of the 1979 Act (r 73.4(4)(a)). -/
  underS2_1_b_i : Bool
  /-- The date of any instalment order (r 73.4(4)(c)). -/
  instalmentOrder : Option Date
  /-- The number of judgments or orders against the same debtor covered
  (r 73.3(4)). -/
  judgments : Nat
  /-- The County Court hearing centre where the judgment or order was made
  (r 73.3(3)). -/
  judgmentCentre : String
  /-- r 73.3(5)(a): in the form, and with the information, of PD 73. -/
  pdForm : Bool
  /-- r 73.3(5)(b): verified by a statement of truth. -/
  statementOfTruth : Bool
  deriving DecidableEq, Repr

/-- r 73.3(2)–(3): a County Court application must be made at the CNBC
or, for a charging order over an interest in a fund in court, the hearing
centre where the order or judgment was made. For High Court applications the
rule names no particular office (`none`). -/
def Application.requiredVenue (a : Application) : Option Venue :=
  match a.court with
  | .countyCourt => if a.asset = .fundInCourt then some (.hearingCentre a.judgmentCentre) else some .cnbc
  | _ => none

/-- r 73.3(1): notice is not required. -/
def withoutNoticePermitted : Bool := true

/-- r 73.3(4)–(5): the application is properly constituted. A single
application may cover several judgments against the same debtor. -/
abbrev Application.wellFormed (a : Application) : Prop :=
  1 ≤ a.judgments ∧ a.pdForm = true ∧ a.statementOfTruth = true

/-- A County Court application over anything other than a fund in court
goes to the CNBC. -/
theorem countyCourt_goes_to_cnbc (a : Application) (hc : a.court = .countyCourt)
    (hf : a.asset ≠ .fundInCourt) : a.requiredVenue = some .cnbc := by
  simp [Application.requiredVenue, hc, hf]

/-! ## r 73.4: interim charging order at the CNBC -/

/-- r 73.4(4)(c): instalment orders made before this date. -/
def instalmentCutoff : Date := ofYMD 2012 10 1

/-- r 73.4(4): the exceptions which keep an application away from a court
officer. `officerRefers` is (d): the officer considers a judge should deal. -/
def Application.exception (a : Application) (officerRefers : Bool) : Bool :=
  a.underS2_1_b_i || a.asset == .partnershipProperty ||
    (match a.instalmentOrder with
     | some d => decide (d < instalmentCutoff)
     | none => false) ||
    officerRefers

/-- r 73.4(3): a court officer may initially deal with an application only if
it is solely for a charge on the debtor's interest in land and no exception
applies. -/
abbrev Application.officerMayDeal (a : Application) (officerRefers : Bool) : Prop :=
  a.asset = .land ∧ a.exception officerRefers = false

/-- How the interim charging order came to be made. -/
inductive Route
  /-- r 73.4(5): by a court officer at the CNBC. -/
  | cnbcOfficer
  /-- r 73.4(6)(a): by a judge at the CNBC, without transfer. -/
  | cnbcJudge
  /-- r 73.4(6)(b): by a judge at the CNBC, transferring the application to
  the home court for a hearing on the given date. -/
  | cnbcJudgeTransferred (hearing : Date)
  /-- r 73.6(3): by a judge elsewhere, who must fix a hearing. -/
  | elsewhere (hearing : Date)
  deriving DecidableEq, Repr

/-- The hearing, if any, fixed when the interim order was made. -/
def Route.hearing : Route → Option Date
  | .cnbcJudgeTransferred h | .elsewhere h => some h
  | _ => none

/-- r 73.7(1), r 73.10(1): the order was made at the CNBC and not
transferred for a hearing (the "paper" track). Otherwise rr 73.7(5) and
73.10A apply. -/
def Route.paper (r : Route) : Bool := r.hearing.isNone

/-- r 73.4(6)(b): only a judge can transfer; a court officer's interim order
always stays on the paper track. -/
theorem officer_order_is_paper : Route.cnbcOfficer.paper = true := rfl

/-- r 73.6(3)(b): an order made elsewhere than the CNBC always has a
hearing. -/
theorem elsewhere_not_paper (h : Date) : (Route.elsewhere h).paper = false := rfl

/-- r 73.4(5): an interim order by a court officer is permitted only where
the officer may deal with the application. -/
abbrev Route.permitted (a : Application) (officerRefers : Bool) : Route → Prop
  | .cnbcOfficer => a.requiredVenue = some .cnbc ∧ a.officerMayDeal officerRefers
  | .cnbcJudge | .cnbcJudgeTransferred _ => a.requiredVenue = some .cnbc
  | .elsewhere _ => a.requiredVenue ≠ some .cnbc

/-- r 73.4(4)(b): a court officer can never make an interim order over a
partner's interest in partnership property. -/
theorem officer_no_partnership (a : Application) (b : Bool)
    (h : a.asset = .partnershipProperty) : ¬ Route.permitted a b .cnbcOfficer := by
  rintro ⟨-, h1, -⟩
  rw [h] at h1
  cases h1

/-- r 73.4(4)(c): an instalment order made before 1 October 2012 takes the
application away from the court officer. -/
theorem officer_no_old_instalment_order (a : Application) (b : Bool) (d : Date)
    (h : a.instalmentOrder = some d) (hd : d < instalmentCutoff) :
    ¬ a.officerMayDeal b := by
  rintro ⟨-, h2⟩
  simp [Application.exception, h, hd] at h2

/-! ## rr 73.5 and 73.10ZA: reconsideration -/

/-- r 73.5(2): a request to reconsider a court officer's decision must be
filed within 14 days after the party is served with notice of it. -/
abbrev officerReviewInTime (cal : Calendar) (noticeServed filed : Date) : Prop :=
  withinDaysAfter cal 14 noticeServed filed

/-- r 73.10ZA(2): a request to reconsider a legal adviser's decision must be
filed within 14 days after the person is served with notice of it, or
becomes aware of it.

Modelling choice: the rule gives two triggers without saying which governs
when both occur. Time is taken to run from the earlier of them (the first
event that brings the decision to the person's notice). The later-trigger
reading is weaker; see `adviserReview_earlier_implies_later`. -/
def adviserReviewStart (served aware : Option Date) : Option Date :=
  match served, aware with
  | some s, some a => some (if s ≤ a then s else a)
  | some s, none => some s
  | none, some a => some a
  | none, none => none

abbrev adviserReviewInTime (cal : Calendar) (served aware : Option Date) (filed : Date) : Prop :=
  match adviserReviewStart served aware with
  | some t => withinDaysAfter cal 14 t filed
  | none => True

/-- Under the earlier-trigger reading, a request in time is also in time
measured from the later trigger, provided it is filed after that trigger. -/
theorem adviserReview_earlier_implies_later (cal : Calendar) (s a filed : Date)
    (h : adviserReviewInTime cal (some s) (some a) filed)
    (hl : (if s ≤ a then a else s) ≤ filed) :
    withinDaysAfter cal 14 (if s ≤ a then a else s) filed := by
  simp only [adviserReviewInTime, adviserReviewStart] at h
  rw [withinDaysAfter_long cal (by decide)] at h ⊢
  by_cases hs : s ≤ a
  · simp only [hs, ite_true] at h hl ⊢
    simp only [Date.le_iff] at hs hl
    omega
  · simp only [hs, ite_false] at h hl ⊢
    simp only [Date.le_iff] at hs hl
    omega

/-! ## r 73.7: service of the interim order -/

/-- r 73.7(7): the persons to be served. -/
inductive Person
  | judgmentDebtor
  | coOwner
  | spouseOrCivilPartner
  | otherCreditor (name : String)
  | trustee (name : String)
  | bankOfEngland
  | registerKeeper
  | issuingBody
  | accountantGeneral
  deriving DecidableEq, Repr

/-- The facts that determine who must be served under r 73.7(7). -/
structure ServiceFacts where
  asset : Asset
  /-- (c) the debtor's spouse or civil partner, if known. -/
  spouseKnown : Bool
  /-- (b) the land is co-owned. -/
  coOwned : Bool
  /-- (d) other creditors identified in the application notice or as the
  court directs. -/
  creditors : List String
  /-- (e) trustees the court directs to be served. The sub-paragraph reads
  "on such of the trustees as the court directs"; the stray "on" does not fit
  the list of "persons to be served" [QA r73-7-7-e]. -/
  trusteesDirected : List String
  deriving DecidableEq, Repr

/-- r 73.7(7)(f): the person to be served for each kind of securities. -/
def securitiesServee : SecurityKind → Person
  | .bankOfEnglandStock => .bankOfEngland
  | .otherGovernmentStock => .registerKeeper
  | .englishBodyStock => .issuingBody
  | .foreignStockRegisteredHere => .registerKeeper
  | .unitTrustUnits => .registerKeeper

/-- r 73.7(7): the list of persons to be served. -/
def personsToServe (f : ServiceFacts) : List Person :=
  [Person.judgmentDebtor] ++
  (if f.asset = .land && f.coOwned then [Person.coOwner] else []) ++
  (if f.spouseKnown then [Person.spouseOrCivilPartner] else []) ++
  f.creditors.map Person.otherCreditor ++
  (if f.asset = .trustInterest then f.trusteesDirected.map Person.trustee else []) ++
  (match f.asset with
   | .securities k => [securitiesServee k]
   | .fundInCourt => [Person.accountantGeneral]
   | _ => [])

/-- r 73.7(7)(a): the judgment debtor must always be served. -/
theorem debtor_always_served (f : ServiceFacts) : Person.judgmentDebtor ∈ personsToServe f := by
  simp [personsToServe]

/-- r 73.7(7)(g): the Accountant General is served for a fund in court. -/
theorem accountantGeneral_served_for_fund (f : ServiceFacts) (h : f.asset = .fundInCourt) :
    Person.accountantGeneral ∈ personsToServe f := by
  simp [personsToServe, h]

/-- r 73.7(1): on the paper track, service must be within 21 days of the
date of the interim order.

Modelling choice: "within 21 days of" the order is read as "within 21 days
after" it, counted under r 2.8. -/
abbrev paperServiceInTime (cal : Calendar) (made served : Date) : Prop :=
  withinDaysAfter cal 21 made served

/-- r 73.7(2): on the paper track, certificates of service and a statement
of the amount due must be filed within 28 days of the interim order. Both
sites print "the amount due under the judgement or order", where the CPR
elsewhere, and the same paragraph, use "judgment" [QA r73-7-2]. -/
abbrev paperCertificateInTime (cal : Calendar) (made filed : Date) : Prop :=
  withinDaysAfter cal 28 made filed

/-- r 73.7(5): on the hearing track, service must be not less than 21 days
before the hearing. -/
abbrev hearingServiceInTime (cal : Calendar) (hearing served : Date) : Prop :=
  atLeastDaysBefore cal 21 hearing served

/-- r 73.7(6): on the hearing track, a certificate of service is either filed
not less than 2 days before the hearing or produced at it. -/
inductive CertificateStep
  | filed (d : Date)
  | producedAtHearing
  deriving DecidableEq, Repr

abbrev hearingCertificateOk (cal : Calendar) (hearing : Date) : CertificateStep → Prop
  | .filed d => atLeastDaysBefore cal 2 hearing d
  | .producedAtHearing => True

/-- r 73.7(1): service is due by the 21st day after the interim order. -/
theorem paperService_iff (cal : Calendar) (made served : Date) :
    paperServiceInTime cal made served ↔ made.num ≤ served.num ∧ served.num ≤ made.num + 21 :=
  withinDaysAfter_long cal (by decide) made served

/-- r 73.7(2): the certificate is due by the 28th day after the interim
order, which is 7 days after the last day for service under r 73.7(1)
(`paperService_iff`). -/
theorem paperCertificate_iff (cal : Calendar) (made filed : Date) :
    paperCertificateInTime cal made filed ↔ made.num ≤ filed.num ∧ filed.num ≤ made.num + 28 :=
  withinDaysAfter_long cal (by decide) made filed

/-- r 73.7(5): service on the hearing track must be at least 22 days before
the hearing date (21 clear days between). -/
theorem hearingService_iff (cal : Calendar) (hearing served : Date) :
    hearingServiceInTime cal hearing served ↔ served.num + 22 ≤ hearing.num :=
  atLeastDaysBefore_long cal (by decide) hearing served

/-- r 73.7(8): permission is not needed to serve these documents out of the
jurisdiction. -/
def permissionNeededAbroad : Bool := false

/-! ### r 73.7(3) and r 73.10(6B): default in service or filing on the paper
track -/

/-- What the creditor did after a paper-track interim order. -/
structure PaperSteps where
  made : Date
  /-- The date by which every person listed in r 73.7(7) had been served
  (`none` if someone was never served). -/
  allServed : Option Date
  /-- The date certificates of service and the statement of the amount due
  were filed. -/
  certificateFiled : Option Date
  /-- An extension was applied for within the time under r 73.7(1)/(2). -/
  extensionSoughtInTime : Bool
  /-- Extended deadlines for service and for filing, if granted. -/
  extension : Option (Date × Date)
  deriving DecidableEq, Repr

def PaperSteps.compliedOriginal (cal : Calendar) (s : PaperSteps) : Bool :=
  (match s.allServed with
   | some d => decide (paperServiceInTime cal s.made d)
   | none => false) &&
  (match s.certificateFiled with
   | some d => decide (paperCertificateInTime cal s.made d)
   | none => false)

def PaperSteps.compliedExtended (s : PaperSteps) : Bool :=
  match s.extension, s.allServed, s.certificateFiled with
  | some (sd, cd), some d1, some d2 => decide (d1 ≤ sd) && decide (d2 ≤ cd)
  | _, _, _ => false

/-- r 73.10(6B): the paragraph applies where the creditor has not complied
with r 73.7(1) or (2) and either did not apply for an extension in time, or
was granted one and did not meet it. -/
def PaperSteps.sixBApplies (cal : Calendar) (s : PaperSteps) : Bool :=
  !s.compliedOriginal cal &&
    (!s.extensionSoughtInTime || (s.extension.isSome && !s.compliedExtended))

/-- A creditor who served and filed in time is never subject to r 73.10(6B). -/
theorem sixB_needs_default (cal : Calendar) (s : PaperSteps) (h : s.compliedOriginal cal = true) :
    s.sixBApplies cal = false := by
  simp [PaperSteps.sixBApplies, h]

/-! ## rr 73.8 and 73.9: effect of an interim order -/

/-- r 73.8(1): a disposition by the debtor of securities subject to an
interim order served on the debtor is invalid against the creditor while the
order is in force. -/
abbrev securitiesDispositionInvalid (servedOnDebtor inForce : Bool) : Prop :=
  servedOnDebtor = true ∧ inForce = true

/-- r 73.9: for funds in court the order must also have been served on the
Accountant General. The rule is headed "Effect of interim order in relation to
funds in court"; the contents entry says "interim charging order"
[QA part73-contents-r73-9]. -/
abbrev fundDispositionInvalid (servedOnDebtor servedOnAG inForce : Bool) : Prop :=
  servedOnDebtor = true ∧ servedOnAG = true ∧ inForce = true

/-- r 73.9: before the Accountant General is served, a disposition of funds
in court is not caught. -/
theorem fund_disposition_needs_AG (d i : Bool) : ¬ fundDispositionInvalid d false i := by
  rintro ⟨-, h, -⟩; cases h

/-- r 73.8(3): a person served under r 73.7(7)(f) who, without permission,
permits a transfer or makes a payment is liable to the creditor for the
value transferred or paid or, if less, the amount needed to satisfy the debt
(pence). -/
def breachLiability (valueOrPayment debtOutstanding : Nat) : Nat :=
  min valueOrPayment debtOutstanding

theorem breachLiability_le_debt (v d : Nat) : breachLiability v d ≤ d := Nat.min_le_right v d

theorem breachLiability_le_value (v d : Nat) : breachLiability v d ≤ v := Nat.min_le_left v d

/-- Where £50,000 of shares are transferred and the debt is £12,000, the
liability is £12,000. -/
example : breachLiability 5000000 1200000 = 1200000 := by decide

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- For an interim order made at the CNBC on Monday 2 March 2026, service is
due by Monday 23 March and certificates by Monday 30 March. -/
example : paperServiceInTime ew (ymd 2026 3 2) (ymd 2026 3 23) := by decide
example : ¬ paperServiceInTime ew (ymd 2026 3 2) (ymd 2026 3 24) := by decide
example : paperCertificateInTime ew (ymd 2026 3 2) (ymd 2026 3 30) := by decide
example : ¬ paperCertificateInTime ew (ymd 2026 3 2) (ymd 2026 3 31) := by decide

/-- On the hearing track, with the hearing on Tuesday 26 May 2026, service is
due by Monday 4 May (the Early May bank holiday counts, as 21 days is over 5),
objections are due by Monday 18 May, and a certificate filed instead of produced must be filed by Wednesday
20 May, as Saturday 23, Sunday 24 and the Spring bank holiday Monday 25 May
do not count towards the 2 days (r 2.8(4)). -/
example : hearingServiceInTime ew (ymd 2026 5 26) (ymd 2026 5 4) := by decide
example : ¬ hearingServiceInTime ew (ymd 2026 5 26) (ymd 2026 5 5) := by decide
example : lastDayBefore ew 7 (ymd 2026 5 26) = some (ymd 2026 5 18) := by decide
example : lastDayBefore ew 2 (ymd 2026 5 26) = some (ymd 2026 5 20) := by decide
example : hearingCertificateOk ew (ymd 2026 5 26) (.filed (ymd 2026 5 20)) := by decide
example : ¬ hearingCertificateOk ew (ymd 2026 5 26) (.filed (ymd 2026 5 21)) := by decide

/-- r 73.5: where notice of a court officer's decision is served on Tuesday
1 December 2026, the request must be filed by Tuesday 15 December. -/
example : officerReviewInTime ew (ymd 2026 12 1) (ymd 2026 12 15) := by decide
example : ¬ officerReviewInTime ew (ymd 2026 12 1) (ymd 2026 12 16) := by decide

/-- r 73.4(4)(c): an instalment order of 30 September 2012 keeps the
application from a court officer; one of 1 October 2012 does not. -/
def exLand (d : Date) : Application :=
  { basis := .act1979, court := .countyCourt, asset := .land, underS2_1_b_i := false,
    instalmentOrder := some d, judgments := 1, judgmentCentre := "Leeds", pdForm := true,
    statementOfTruth := true }

example : ¬ (exLand (ymd 2012 9 30)).officerMayDeal false := by decide
example : (exLand (ymd 2012 10 1)).officerMayDeal false := by decide

end Part73
end CPR
