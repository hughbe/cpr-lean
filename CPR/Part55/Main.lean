import CPR.Part12.DefaultJudgment
import CPR.Part03.Main

/-!
# CPR Part 55: possession claims

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/55> (see "Source check"), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part55>
(page "Updated: Sunday, 1 October 2023").

The Part as printed has five Sections, plus r 55.A1:

* Section I, general rules (rr 55.1–55.10A);
* Section II, accelerated possession claims of property let on an assured
  shorthold tenancy (rr 55.11–55.19);
* Section III, interim possession orders (rr 55.20–55.28), followed by the
  spent coronavirus stay in r 55.29;
* Section IV, Renting Homes (Wales): general rules (rr 55.30–55.38);
* Section V, Renting Homes (Wales): accelerated possession claims of
  dwellings let on a standard contract (rr 55.39–55.48).

There is no Section on "possession claims online" on the page: electronic
issue is the subject of r 55.10A and r 55.38 only, which hand the detail to a
practice direction (PD 55B, which is modelled in `CPR/PD/PD55B.lean`).

The Part is split across three files, each of which type-checks on its own
(none imports another):

* `CPR/Part55/Main.lean` (this file): r 55.A1, Section I, r 55.29, Section IV;
* `CPR/Part55/Accelerated.lean`: Sections II and V;
* `CPR/Part55/InterimPossession.lean`: Section III.

| Rule | Subject | Status | File |
|---|---|---|---|
| r 55.A1 | Coronavirus: PD 55C | structural | Main |
| r 55.1 | Interpretation | formalised ((b) claim against trespassers; (c)–(h) are labels, structural) | Main |
| r 55.2 | Scope of Section I | formalised (the Part 65 parenthesis structural) | Main |
| r 55.3 | Starting the claim | formalised ((3), (5) structural: PD 55A) | Main |
| r 55.4 | Particulars with claim form | formalised | Main |
| r 55.5 | Hearing date | formalised | Main |
| r 55.6 | Service on "persons unknown" | formalised | Main |
| r 55.7 | Defendant's response; no AoS, no default judgment | formalised | Main |
| r 55.8 | The hearing | formalised ((1) structural) | Main |
| r 55.9 | Allocation | formalised ((1) factors structural; Part 45 cap a parameter) | Main |
| r 55.10 | Mortgaged residential property: notices | formalised ((4A) structural) | Main |
| r 55.10A | Electronic issue | structural (practice direction power) | Main |
| r 55.11 | When Section II may be used | formalised (plus the Renters' Rights Act 2025 context, `Claim.maySectionIIInForce`) | Accelerated |
| r 55.12 | Conditions | formalised | Accelerated |
| r 55.13 | Claim form; court serves by post | formalised | Accelerated |
| r 55.14 | Defence within 14 days | formalised | Accelerated |
| r 55.15 | Claim referred to judge; request; 3-month stay | formalised | Accelerated |
| r 55.16 | Consideration of the claim | formalised | Accelerated |
| r 55.17 | Possession order | formalised | Accelerated |
| r 55.18 | Postponement of possession | formalised | Accelerated |
| r 55.19 | Set aside or vary | formalised | Accelerated |
| r 55.20 | When Section III may be used; hours | formalised | InterimPossession |
| r 55.21 | Conditions for IPO application | formalised | InterimPossession |
| r 55.22 | The application; hearing ≥ 3 days after issue | formalised ((2) forms structural) | InterimPossession |
| r 55.23 | Service within 24 hours | formalised | InterimPossession |
| r 55.24 | Defendant's response | formalised | InterimPossession |
| r 55.25 | Hearing of the application | formalised ((1) undertakings structural) | InterimPossession |
| r 55.26 | Service (48 hours) and enforcement of the IPO | formalised ((3) Part 83 disapplication structural) | InterimPossession |
| r 55.27 | After IPO made | formalised ((3), (5) structural) | InterimPossession |
| r 55.28 | Application to set aside IPO | formalised ((3), (6) structural) | InterimPossession |
| r 55.29 | Coronavirus stay to 20 September 2020 | formalised (spent; commencement date a parameter) | Main |
| r 55.30 | Interpretation (Wales) | structural (labels) | Main |
| r 55.31 | Scope of Section IV | formalised | Main |
| r 55.32 | Starting the claim (Wales) | formalised | Main |
| r 55.33 | Particulars with claim form (Wales) | formalised | Main |
| r 55.34 | Hearing date (Wales) | formalised | Main |
| r 55.35 | Response; adding sub-holder | formalised | Main |
| r 55.36 | The hearing (Wales) | formalised | Main |
| r 55.37 | Allocation (Wales) | formalised (as r 55.9) | Main |
| r 55.38 | Electronic issue (Wales) | structural | Main |
| r 55.39 | Interpretation (Section V) | structural | Accelerated |
| r 55.40 | When Section V may be used | formalised | Accelerated |
| r 55.41 | Conditions (Section V) | formalised | Accelerated |
| r 55.42 | Claim form (Section V) | formalised | Accelerated |
| r 55.43 | Defence within 14 days (Section V) | formalised | Accelerated |
| r 55.44 | Claim referred to judge (Section V) | formalised | Accelerated |
| r 55.45 | Consideration of the claim (Section V) | formalised (the rule runs from paragraph (3) to (5), with no (4), and has no "or" between (3)(b) and (3)(c): [QA r55-45]) | Accelerated |
| r 55.46 | Possession order (Section V) | formalised | Accelerated |
| r 55.47 | Postponement of possession (Section V) | formalised | Accelerated |
| r 55.48 | Set aside or vary (Section V) | formalised | Accelerated |

Counts (50 rule numbers): formalised 45, partial 0, structural 5
(rr 55.A1, 55.10A, 55.30, 55.38, 55.39), omitted/revoked 0. r 55.29 is spent
but is modelled as printed.

## Source check

On 14 December 2026 the legislation.gov.uk revised text of Part 55 was
marked "up to date with all changes known to be in force on or before
12 December 2026"; the "outstanding changes" box lists only rr 77.1A(c) and
77.2A, S.I. 2026/97, which are not in Part 55. The latest amendment to
Part 55 recorded there takes effect on 1 October 2023 (S.I. 2023/572 and
2023/788), and the justice.gov.uk page includes it. There are no differences
of substance in the rule text other than the two justice.gov.uk errors listed
below (r 55.11(1)(b) and r 55.41(c)(iv)). The points of difference are:

* r 55.10A is in the body on both sites but missing from the table of
  contents on legislation.gov.uk, which goes from "Possession claims
  relating to mortgaged residential property Rule 55.10" straight to
  Section II (S.I. 2005/2292, r 44, which inserted the rule, did not amend
  the contents table) [QA part55-contents-r55-10a]. The justice.gov.uk
  contents table lists it ("Electronic issue of certain possession claims
  Rule 55.10A"). No effect on the model.
* r 55.11(1)(b): legislation.gov.uk reads "all the conditions listed in
  rule 55.12 are satisfied"; justice.gov.uk reads "rule 55.12(1)". "55.12"
  was substituted on 6 April 2020 by S.I. 2020/82, r 8(1)(b)(ii), when
  r 55.12 was substituted without numbered paragraphs, and justice.gov.uk
  does not show the amendment [QA r55-11-1-b].
* Footnotes on legislation.gov.uk: the marker after "section 21 of the 1988
  Act" (r 55.11(1)(a)) links to the note "1984 c. 28. Section 69 was amended
  by the Courts and Legal Services Act 1990 ...", and the marker after
  "section 89 of the Housing Act 1980" (r 55.18(1)) to the note "1968 c. 48;
  1981 c. 9.". The markers after "section 59" (r 55.30(i)) and "section 170"
  (r 55.40(1)(a)(i)) are footnotes (1) and (2) again, and make those
  references read "section 59(1)" and "section 170(2)". The references are
  to the whole sections [QA parts55-56-footnotes]. justice.gov.uk runs its
  footnote numbers into the text ("Housing Act 19882", "1988 Act3",
  "Housing Act 19806", "Criminal Law Act 19777") [QA b3-part55].
* r 55.41(c)(iv): justice.gov.uk prints "section 19" for "section 191"
  (the final "1" is lost before its footnote number) [QA r55-41-c-iv]. The
  model uses s 191 (`AcceleratedWales.Ground.s191`).
* r 55.29: legislation.gov.uk numbers the opening words as paragraph (1);
  justice.gov.uk does not number them [QA b3-part55]. The model treats them
  as paragraph (1).
* rr 55.A1 and 55.29: r 55.29(1) stays the proceedings "until 20 September
  2020", and r 55.A1(1) provides for how claims "are to proceed following
  the expiry of the stay provided for by rule 55.29". Both rules have been
  spent since that date, but r 55.A1 still heads the Part, r 55.29 still
  stands after Section III, and both are in its contents table
  [QA r55-a1-r55-29] (`stayEnds`, `stay_spent`).
* **Renters' Rights Act 2025.** No CPR amendment made in 2025 or 2026
  (S.I. 2025/106, 2025/893, 2025/1229, 2026/97, 2026/817) amends Part 55.
  No amendment to Part 55 has been made that is not yet in force, and none
  appears among the outstanding changes. Section II (accelerated possession
  under s 21 Housing Act 1988) is therefore unchanged in the Rules. The
  statute behind it has changed: s 2(b) of the 2025 Act (omitting the
  assured shorthold provisions of the 1988 Act, including s 21) came into
  force on 1 May 2026 for assured tenancies that are not social housing
  assured tenancies (S.I. 2026/421, reg 2(a)), subject to Sch 6
  paras 3–4. That statutory context is modelled in `CPR/Part55/Accelerated.lean`
  (`S21Facts`, `rraPermitsS21Claim`, `Claim.maySectionIIInForce`):
  for English private-sector tenancies no new s 21 claim can be started
  after 31 July 2026 (the end of the three months beginning with 1 May 2026:
  Sch 6 para 4). Section II does not mention this [QA part55-section2]. Section 2(b)
  has not been brought into force for social housing assured tenancies, and
  the model treats it as not in force for them.
  The possession-claim practice directions PD 55A and PD 55B are modelled
  in `CPR/PD/PD55A.lean` and `CPR/PD/PD55B.lean`.
* Renting Homes (Wales) Sections IV–V: no amendment since 1 December 2022
  other than r 55.32(2), r 55.36(3)(a) and r 55.37 (October 2023), already
  in the justice.gov.uk text.
-/

namespace CPR
namespace Part55

open Date Part02 Part07

/-! ## r 55.A1: coronavirus

r 55.A1 makes the Part subject to Practice Direction 55C, for the period and
in the manner that PD specifies, after the expiry of the r 55.29 stay.
Structural: PD 55C is out of scope. -/

/-- r 55.A1(2): whether PD 55C modifies the Part for a given claim (a fact
determined by the practice direction). Structural. r 55.A1 is spent with
the r 55.29 stay [QA r55-a1-r55-29]. -/
abbrev subjectToPD55C (pdApplies : Bool) : Prop := pdApplies = true

/-! ## r 55.1: interpretation -/

/-- The facts that decide whether a possession claim is "a possession claim
against trespassers" (r 55.1(b)). -/
structure Occupation where
  /-- The claimant alleges that the land is occupied *only* by persons who
  entered or remained on it without the consent of a person entitled to
  possession. -/
  allOccupiersWithoutConsent : Bool
  /-- The claim is against a tenant or sub-tenant, whether or not the
  tenancy has been terminated. -/
  againstTenantOrSubTenant : Bool
  deriving DecidableEq, Repr

/-- r 55.1(b): a possession claim against trespassers. -/
abbrev Occupation.againstTrespassers (o : Occupation) : Prop :=
  o.allOccupiersWithoutConsent = true ∧ o.againstTenantOrSubTenant = false

/-- r 55.1(b): a claim against a former tenant, even one whose tenancy has
been terminated, is never a possession claim against trespassers. -/
theorem former_tenant_not_trespasser (o : Occupation) (h : o.againstTenantOrSubTenant = true) :
    ¬ o.againstTrespassers := by
  rintro ⟨-, h'⟩; simp_all

/-- r 55.1(c), (f)–(h): labels used elsewhere in the Rules. Structural. -/
inductive Label
  /-- (c) a legal or equitable mortgage or charge. -/
  | mortgage
  /-- (f) a demotion claim (s 82A Housing Act 1985 or s 6A Housing Act 1988). -/
  | demotionClaim
  /-- (g) a demoted tenancy. -/
  | demotedTenancy
  /-- (h) a suspension claim (s 121A Housing Act 1985). -/
  | suspensionClaim
  deriving DecidableEq, Repr

/-! ## r 55.2: scope of Section I -/

/-- The claims and procedural choices that decide whether Section I governs. -/
structure Scope where
  /-- (1)(a)(i) a possession claim by a landlord or former landlord. -/
  byLandlord : Bool
  /-- (1)(a)(ii) a possession claim by a mortgagee. -/
  byMortgagee : Bool
  /-- (1)(a)(iii) a possession claim by a licensor or former licensor. -/
  byLicensor : Bool
  /-- (1)(b) a possession claim against trespassers. -/
  againstTrespassers : Bool
  /-- (1)(c) a claim by a tenant seeking relief from forfeiture. -/
  reliefFromForfeiture : Bool
  /-- (2)(b) the claimant uses the accelerated procedure in Section II. -/
  usesSectionII : Bool
  /-- (2)(c) the claimant seeks an interim possession order under Section III. -/
  seeksIPO : Bool
  /-- (2)(c) "except where the court orders otherwise or that Section so
  provides" (e.g. r 55.25(5)(c), r 55.27(3)(c)). -/
  sectionIRestoredForIPO : Bool
  deriving DecidableEq, Repr

/-- r 55.2(1): the claim includes one of the listed kinds. -/
def Scope.listed (s : Scope) : Bool :=
  s.byLandlord || s.byMortgagee || s.byLicensor || s.againstTrespassers || s.reliefFromForfeiture

/-- r 55.2: Section I must be used. (r 55.2(2)(a), enactments and practice
directions with special provisions, is a qualification not modelled.) -/
abbrev Scope.sectionIMustBeUsed (s : Scope) : Prop :=
  s.listed = true ∧ s.usesSectionII = false ∧
    (s.seeksIPO = true → s.sectionIRestoredForIPO = true)

/-- r 55.2(2)(b): a claimant using the accelerated procedure is outside
Section I. -/
theorem sectionII_excludes_sectionI (s : Scope) (h : s.usesSectionII = true) :
    ¬ s.sectionIMustBeUsed := by
  rintro ⟨-, h', -⟩; simp_all

/-! ## r 55.3: starting the claim -/

/-- The two courts in which a possession claim may be started. -/
inductive Court
  | countyCourt
  | highCourt
  deriving DecidableEq, Repr

/-- How the claimant started the claim. -/
structure Start where
  court : Court
  /-- r 55.3(1)(a): an enactment provides otherwise about where the County
  Court claim may be made. -/
  enactmentProvidesOtherwise : Bool
  /-- r 55.3(2): a certificate stating the reasons for bringing the claim in
  the High Court was filed with the claim form... -/
  highCourtCertificate : Bool
  /-- ...verified by a statement of truth. -/
  certificateVerified : Bool
  deriving DecidableEq, Repr

/-- r 55.3(1)–(2): the claim was properly started. In the County Court it
may be made at *any* hearing centre (unless an enactment provides
otherwise); in the High Court only with a verified certificate of reasons.

Modelling choice: whether the High Court reasons are good enough (PD 55A
para 1.3, "exceptional circumstances") is for the practice direction and the
court, not the rule; the rule's own condition is the verified certificate. -/
abbrev Start.proper (s : Start) : Prop :=
  match s.court with
  | .countyCourt => s.enactmentProvidesOtherwise = false
  | .highCourt => s.highCourtCertificate = true ∧ s.certificateVerified = true

/-- r 55.3(2): no High Court possession claim without a certificate. -/
theorem highCourt_needs_certificate (s : Start) (h : s.court = .highCourt)
    (hc : s.highCourtCertificate = false) : ¬ s.proper := by
  simp [Start.proper, h, hc]

/-- r 55.3(1)(b)–(c): the claim is issued where it is made, and then (if
that is not the hearing centre serving the address of the land) sent to the
hearing centre serving the address. Returns (issuing centre, centre that
handles the claim). -/
def countyCourtCentres {α : Type} [DecidableEq α] (madeAt servingAddress : α) : α × α :=
  (madeAt, if madeAt = servingAddress then madeAt else servingAddress)

/-- r 55.3(1)(c): wherever a County Court possession claim is made, it ends
up at the hearing centre serving the address where the land is. -/
theorem ends_up_at_local_centre {α : Type} [DecidableEq α] (m s : α) :
    (countyCourtCentres m s).2 = s := by
  unfold countyCourtCentres; split <;> simp_all

/-- r 55.3(4): in a claim against trespassers, if the claimant does not know
the name of a person in occupation or possession, the claim must be brought
against "persons unknown" in addition to any named defendants. -/
abbrev personsUnknownCompliant (againstTrespassers someOccupierUnnamed
    personsUnknownJoined : Bool) : Prop :=
  againstTrespassers = true → someOccupierUnnamed = true → personsUnknownJoined = true

/-! ## r 55.4: particulars of claim -/

/-- r 55.4: the particulars of claim must be filed and served with the
claim form. -/
abbrev particularsCompliant (p : Particulars) : Prop := p = .withClaimForm

/-! ## r 55.5: the hearing date -/

/-- r 55.5(1)–(1A): the day on which the hearing date is fixed: on issue,
unless the claim was not made at the hearing centre serving the address of
the land, in which case when that hearing centre receives it. -/
def dateFixedOn (madeAtLocalCentre : Bool) (issued receivedByLocalCentre : Date) : Date :=
  if madeAtLocalCentre then issued else receivedByLocalCentre

/-- r 55.5(2): the kind of land in a claim against trespassers. -/
inductive Land
  | residential
  | other
  deriving DecidableEq, Repr

/-- r 55.5(2): the minimum notice in days for service in a claim against
trespassers. -/
def trespasserNoticeDays : Land → Nat
  | .residential => 5
  | .other => 2

/-- r 55.5(2): in a claim against trespassers, the claim form, particulars
and any witness statements were served "not less than" 5 days (residential
property) or 2 days (other land) before the hearing. These are periods of 5
days or less, so r 2.8(4) applies and weekends and bank holidays do not count. -/
abbrev trespasserServiceInTime (cal : Calendar) (l : Land) (hearing served : Date) : Prop :=
  atLeastDaysBefore cal (trespasserNoticeDays l) hearing served

/-- Clear days do not depend on the length of a short period: for any two
periods of 5 days or less, r 2.8(4) excludes the same days. -/
theorem clearDays_short_eq (cal : Calendar) {m n : Nat} (hm : m ≤ 5) (hn : n ≤ 5) (a b : Date) :
    clearDays cal m a b = clearDays cal n a b := by
  simp [clearDays, counts, hm, hn]

/-- r 55.5(2): service in time for residential property is always in time
for other land. -/
theorem residential_service_suffices_for_other (cal : Calendar) (h s : Date)
    (hr : trespasserServiceInTime cal .residential h s) :
    trespasserServiceInTime cal .other h s := by
  obtain ⟨h1, h2⟩ := hr
  refine ⟨h1, ?_⟩
  simp only [trespasserNoticeDays] at *
  rw [clearDays_short_eq cal (show 2 ≤ 5 by decide) (show 5 ≤ 5 by decide)]
  omega

/-- r 55.5(3)(a): in any other possession claim the hearing date is "not
less than 28 days from the date of issue".

Modelling choice: "not less than 28 days from" is read, like "at least 28
days after" in r 2.8(3) example (ii), as 28 clear days, so the earliest
hearing date is the 29th day after issue. -/
abbrev hearingDateOk (cal : Calendar) (issued hearing : Date) : Prop :=
  atLeastDaysAfter cal 28 issued hearing

/-- r 55.5(3)(b): "the standard period between the issue of the claim form
and the hearing will be not more than 8 weeks". It is a standard, not a
condition of validity, so the court may list the hearing outside it. -/
abbrev withinStandardPeriod (issued hearing : Date) : Prop :=
  hearing.num ≤ issued.num + 8 * 7

/-- r 55.5(3)(c): the claim form and particulars were served "not less than
21 days before the hearing date". -/
abbrev serviceInTime (cal : Calendar) (hearing served : Date) : Prop :=
  atLeastDaysBefore cal 21 hearing served

theorem hearingDateOk_iff (cal : Calendar) (i h : Date) :
    hearingDateOk cal i h ↔ i.num + 29 ≤ h.num := by
  rw [hearingDateOk, atLeastDaysAfter_long cal (by decide)]

theorem serviceInTime_iff (cal : Calendar) (h s : Date) :
    serviceInTime cal h s ↔ s.num + 22 ≤ h.num := by
  rw [serviceInTime, atLeastDaysBefore_long cal (by decide)]

/-- The r 55.5(3) hearing window has 28 possible dates: from the 29th to the
56th day after issue. -/
theorem standard_window (cal : Calendar) (i h : Date) :
    hearingDateOk cal i h ∧ withinStandardPeriod i h ↔
      i.num + 29 ≤ h.num ∧ h.num ≤ i.num + 56 := by
  rw [hearingDateOk_iff]

/-- r 55.5(3): if the hearing date is properly fixed, a claimant who serves
within 7 days of issue always serves in time. -/
theorem prompt_service_in_time (cal : Calendar) (i h s : Date)
    (hh : hearingDateOk cal i h) (hs : s.num ≤ i.num + 7) : serviceInTime cal h s := by
  rw [hearingDateOk_iff] at hh; rw [serviceInTime_iff]; omega

/-- r 55.5(3): with the hearing at the end of the standard period, the last
day for service is the 34th day after issue. -/
theorem last_service_at_eight_weeks (cal : Calendar) (i s : Date) :
    serviceInTime cal (i + 56) s ↔ s.num ≤ i.num + 34 := by
  rw [serviceInTime_iff, add_num]; omega

/-- r 55.5(3) with r 3.1(2)(a): the court may extend or shorten these times,
so compliance is judged against any order made. -/
abbrev hearingTimetableOk (cal : Calendar) (courtVaried : Bool) (i h s : Date) : Prop :=
  courtVaried = true ∨ (hearingDateOk cal i h ∧ serviceInTime cal h s)

/-! ### Dated examples -/

/-- Issued Monday 5 January 2026: the earliest hearing is Tuesday
3 February 2026 and the end of the standard 8 weeks is Monday 2 March 2026. -/
example : hearingDateOk Calendar.englandWales (Date.ofYMD 2026 1 5) (Date.ofYMD 2026 2 3) ∧
    ¬ hearingDateOk Calendar.englandWales (Date.ofYMD 2026 1 5) (Date.ofYMD 2026 2 2) ∧
    withinStandardPeriod (Date.ofYMD 2026 1 5) (Date.ofYMD 2026 3 2) ∧
    ¬ withinStandardPeriod (Date.ofYMD 2026 1 5) (Date.ofYMD 2026 3 3) := by decide

/-- Hearing on Tuesday 3 March 2026: the claim form must be served by
Monday 9 February 2026. -/
example : serviceInTime Calendar.englandWales (Date.ofYMD 2026 3 3) (Date.ofYMD 2026 2 9) ∧
    ¬ serviceInTime Calendar.englandWales (Date.ofYMD 2026 3 3) (Date.ofYMD 2026 2 10) := by
  decide

/-- Trespassers on other land, hearing on Monday 9 March 2026: service on
Thursday 5 March leaves only Friday as a counting day (r 2.8(4)), so it is
too late; Wednesday 4 March is in time. -/
example : ¬ trespasserServiceInTime Calendar.englandWales .other (Date.ofYMD 2026 3 9)
      (Date.ofYMD 2026 3 5) ∧
    trespasserServiceInTime Calendar.englandWales .other (Date.ofYMD 2026 3 9)
      (Date.ofYMD 2026 3 4) := by decide

/-- Trespassers in a house, hearing on Tuesday 7 April 2026 (the day after
Easter Monday): Easter Monday, the weekend, Good Friday 3 April and the
weekend before do not count, so the five counting days are 27 and 30-31 March
and 1-2 April and service must be by Thursday 26 March. -/
example : trespasserServiceInTime Calendar.englandWales .residential (Date.ofYMD 2026 4 7)
      (Date.ofYMD 2026 3 26) ∧
    ¬ trespasserServiceInTime Calendar.englandWales .residential (Date.ofYMD 2026 4 7)
      (Date.ofYMD 2026 3 27) := by decide

/-! ## r 55.6: service on "persons unknown" -/

/-- The steps taken to serve trespassers sued as "persons unknown". -/
structure UnknownsService where
  /-- (a)(i) copies of the claim form, particulars and any witness
  statements attached to the main door or another part of the land, clearly
  visible. -/
  attachedVisibly : Bool
  /-- (a)(ii) it was practicable to post copies through the letter box. -/
  letterboxPracticable : Bool
  /-- (a)(ii) copies inserted in a sealed transparent envelope addressed to
  "the occupiers" through the letter box. -/
  throughLetterbox : Bool
  /-- (b) stakes placed in clearly visible places with copies attached to
  each in a sealed transparent envelope addressed to "the occupiers". -/
  stakes : Bool
  deriving DecidableEq, Repr

/-- r 55.6(a): the method that r 55.23(2), r 55.26(2) and r 55.27(4) also
require. -/
abbrev UnknownsService.methodA (u : UnknownsService) : Prop :=
  u.attachedVisibly = true ∧ (u.letterboxPracticable = true → u.throughLetterbox = true)

/-- r 55.6: good service on persons unknown. -/
abbrev UnknownsService.valid (u : UnknownsService) : Prop := u.methodA ∨ u.stakes = true

/-! ## r 55.7: the defendant's response -/

/-- r 55.7(1): no acknowledgment of service is required and Part 10 does not
apply. -/
def aosRequired : Bool := false

/-- r 55.7(3) with r 15.4: the last day for the defence in a possession
claim. Particulars come with the claim form (r 55.4), and since Part 10 does
not apply (r 55.7(1)) the defendant never "files an acknowledgment of service
under Part 10", so the period is 14 days (r 15.4(1)(a)), extendable by
agreement under r 15.5.

Modelling choice: r 55.7(1) is read as making the 28-day period of
r 15.4(1)(b) unavailable. -/
def defenceDeadline (claimFormServed : Date) (ext : Part15.Extension) : Date :=
  Part15.deadline claimFormServed .withClaimForm aosRequired ext

theorem defenceDeadline_eq (cf : Date) :
    defenceDeadline cf Part15.Extension.none = cf + 14 := rfl

/-- The defendant's response to a Section I claim. -/
structure Response where
  againstTrespassers : Bool
  claimFormServed : Date
  defenceExtension : Part15.Extension
  defenceFiledOn : Option Date

/-- r 55.7(2): in a claim against trespassers, r 15.2 does not apply and
the defendant need not file a defence. -/
def Response.defenceRequired (r : Response) : Bool := !r.againstTrespassers

/-- r 55.7(3): a defendant (in a claim other than against trespassers) who
does not file a defence within the r 15.4 time may still take part in any
hearing; the only consequence the rule names is that the court may take the
failure into account on costs. -/
abbrev Response.mayTakePartInHearing (_ : Response) : Prop := True

/-- r 55.7(3): the court may take the failure to file a defence in time into
account when deciding costs. -/
abbrev Response.costsMayReflectLateDefence (r : Response) : Prop :=
  r.againstTrespassers = false ∧
    ¬ (r.defenceFiledOn.any (·.num ≤ (defenceDeadline r.claimFormServed r.defenceExtension).num))

/-- In a claim against trespassers, r 55.7(3) never lets the court take a
failure to file a defence into account on costs. -/
theorem trespasser_no_costs_point (r : Response) (h : r.againstTrespassers = true) :
    ¬ r.costsMayReflectLateDefence := by
  rintro ⟨h', -⟩; simp_all

/-- r 55.7(4): the Part 12 exclusions for a claim to which Part 55 applies:
r 12.2(c) ("a rule or practice direction provides otherwise") always holds. -/
def exclusions (consumerCreditGoods part8Claim : Bool) : Part12.Exclusions :=
  ⟨consumerCreditGoods, part8Claim, true⟩

/-- r 55.7(4): default judgment can never be obtained in a possession claim,
on any day, whatever the defendant has or has not filed. -/
theorem no_default_judgment (c : Part12.Claim) (h : c.exclusions.excludedByRuleOrPD = true) :
    ∀ t, ¬ c.mayObtainDefaultJudgment t := by
  rintro t ⟨he, -⟩
  simp [Part12.Exclusions.any, h] at he

theorem no_default_judgment' (c : Part12.Claim) (cc p8 : Bool) (h : c.exclusions = exclusions cc p8) :
    ∀ t, ¬ c.mayObtainDefaultJudgment t :=
  no_default_judgment c (by simp [h, exclusions])

/-- A possession claim, served Wednesday 7 January 2026, in which the
defendant filed nothing. Were it an ordinary Part 7 claim it would be open to
default judgment by 1 March 2026; under r 55.7(4) it is not. -/
def silentDefendant (ex : Part12.Exclusions) : Part12.Claim where
  cal := Calendar.englandWales
  issued := Date.ofYMD 2026 1 5
  claimFormServed := Date.ofYMD 2026 1 7
  particulars := .withClaimForm
  aosFiledOn := none
  defenceFiledOn := none
  defenceExtension := Part15.Extension.none
  moneyClaim := false
  exclusions := ex
  bars := ⟨false, false, false, false⟩
  claimantServed := false
  certificateOfServiceFiled := false

example : (silentDefendant ⟨false, false, false⟩).mayObtainDefaultJudgment (Date.ofYMD 2026 3 1) := by
  decide

example : ¬ (silentDefendant (exclusions false false)).mayObtainDefaultJudgment (Date.ofYMD 2026 3 1) :=
  no_default_judgment' _ false false rfl _

/-! ## r 55.8: the hearing -/

/-- r 55.8(1): what the court may do at the hearing fixed under r 55.5(1)
or an adjournment of it. -/
inductive HearingPower
  /-- (a) decide the claim. -/
  | decideClaim
  /-- (b) give case management directions. -/
  | directions
  deriving DecidableEq, Repr

/-- r 55.8(2): where the claim is genuinely disputed on grounds which appear
substantial, the case management directions must include allocation or
directions to enable allocation. -/
abbrev directionsIncludeAllocation (genuinelyDisputedOnSubstantialGrounds
    includesAllocation : Bool) : Prop :=
  genuinelyDisputedOnSubstantialGrounds = true → includesAllocation = true

/-- r 55.8(3): facts needing witness evidence may be proved by evidence in
writing, unless the claim is on the fast, intermediate or multi-track or the
court orders otherwise. -/
def writtenEvidenceSuffices (track : Option Track) (courtOrdersOtherwise : Bool) : Bool :=
  !courtOrdersOtherwise &&
    match track with
    | some .fast | some .intermediate | some .multi => false
    | _ => true

/-- r 55.8(3): on the small claims track, or before allocation, written
evidence suffices unless the court orders otherwise. -/
theorem written_evidence_before_allocation :
    writtenEvidenceSuffices none false = true ∧
      writtenEvidenceSuffices (some .smallClaims) false = true := by decide

/-- r 55.8(4)–(5): when witness statements must be filed and served. -/
structure WitnessStatement where
  filedOn : Date
  servedOn : Date
  /-- Filed and served with the claim form. -/
  withClaimForm : Bool

/-- r 55.8(4): at least 2 days before the hearing (r 2.8(4) applies); r 55.8(5):
in a claim against trespassers, with the claim form. -/
abbrev WitnessStatement.inTime (cal : Calendar) (againstTrespassers : Bool) (hearing : Date)
    (w : WitnessStatement) : Prop :=
  if againstTrespassers then w.withClaimForm = true
  else atLeastDaysBefore cal 2 hearing w.filedOn ∧ atLeastDaysBefore cal 2 hearing w.servedOn

/-- Hearing on Monday 9 February 2026: a witness statement filed and served
on Thursday 5 February is late (the weekend does not count), on Wednesday
4 February in time. -/
example : ¬ WitnessStatement.inTime Calendar.englandWales false (Date.ofYMD 2026 2 9)
      ⟨Date.ofYMD 2026 2 5, Date.ofYMD 2026 2 5, false⟩ ∧
    WitnessStatement.inTime Calendar.englandWales false (Date.ofYMD 2026 2 9)
      ⟨Date.ofYMD 2026 2 4, Date.ofYMD 2026 2 4, false⟩ := by decide

/-- r 55.8(6): where the claimant (not the court) served the claim form and
particulars, a certificate of service must be produced at the hearing;
r 6.17(2)(a) (certificate within 21 days of service) does not apply. -/
abbrev certificateProduced (claimantServed producedAtHearing : Bool) : Prop :=
  claimantServed = true → producedAtHearing = true

/-! ## r 55.9: allocation -/

/-- r 55.9(1): matters to which the court must have regard in deciding the
track (the list is not exhaustive: "include"). Structural. -/
structure AllocationMatters where
  /-- (a) the r 26.13 matters, as modified by the practice direction. -/
  rule26_13Matters : Bool
  /-- (b) the amount of any arrears of rent or mortgage instalments. -/
  arrears : Bool
  /-- (c) the importance to the defendant of retaining possession. -/
  importanceToDefendant : Bool
  /-- (d) the importance of vacant possession to the claimant. -/
  importanceToClaimant : Bool
  /-- (e) if applicable, the alleged conduct of the defendant. -/
  conduct : Bool

/-- r 55.9(2): a possession claim may be allocated to the small claims track
only if all the parties agree. -/
abbrev mayAllocate (allPartiesAgree : Bool) (t : Track) : Prop :=
  t = .smallClaims → allPartiesAgree = true

/-- The costs regime on the small claims track. -/
inductive SmallClaimsCosts
  /-- r 55.9(3): as if on the fast track, trial costs capped. -/
  | asFastTrack
  /-- r 55.9(4): r 27.14 applies. -/
  | rule27_14
  deriving DecidableEq, Repr

/-- r 55.9(3)–(4): the court may order that r 27.14 applies only where all
parties agree; otherwise (3) applies. -/
def smallClaimsCosts (allPartiesAgree orderedR27_14 : Bool) : SmallClaimsCosts :=
  if allPartiesAgree && orderedR27_14 then .rule27_14 else .asFastTrack

/-- r 55.9(3): permissible trial costs on the small claims track under the
fast-track regime: in the court's discretion but not exceeding the amount
recoverable under Part 45 for a claim valued up to £3,000. `cap` is that
Part 45 amount, given as an input. -/
abbrev trialCostsPermitted (regime : SmallClaimsCosts) (cap awarded : Nat) : Prop :=
  regime = .asFastTrack → awarded ≤ cap

/-- r 55.9(4): without the agreement of all parties, the trial costs cap
of r 55.9(3) always applies. -/
theorem cap_applies_without_agreement (o : Bool) :
    smallClaimsCosts false o = .asFastTrack := by simp [smallClaimsCosts]

/-! ## r 55.10: mortgaged residential property -/

/-- r 55.10(3): contents of a notice. -/
structure NoticeContents where
  /-- (3)(a) states that a possession claim has started. -/
  statesClaimStarted : Bool
  /-- (3)(b) names and addresses of claimant, defendant and the issuing court. -/
  namesAndAddresses : Bool
  /-- (3)(c) details of the hearing. -/
  hearingDetails : Bool
  /-- (3A) the full address of the property. -/
  fullAddress : Bool
  deriving DecidableEq, Repr

/-- The recipients of r 55.10(2) notices. -/
inductive Recipient
  /-- (a) the property, addressed to "the tenant or the occupier". -/
  | property
  /-- (b) the housing department of the local authority. -/
  | localAuthority
  /-- (c) a registered proprietor (other than the claimant) of a
  registered charge. -/
  | otherChargee
  deriving DecidableEq, Repr

/-- r 55.10(3), (3A): the content required of each notice.

[QA r55-10-3-3a] Paragraph (3A) begins "The notice referred to in
paragraph 2(b)", without the brackets of "(2)(b)". Paragraphs (3) and (3A)
prescribe the contents of the (2)(a) and (2)(b) notices only: nothing says
what the (2)(c) notice to "any registered proprietor (other than the
claimant) of a registered charge over the property" must contain.

Modelling choice: (3A) is read as referring to paragraph (2)(b), and no
content is imposed on the (2)(c) notice (`otherChargee_anything_goes`). -/
abbrev NoticeContents.complete (n : NoticeContents) : Recipient → Prop
  | .property => n.statesClaimStarted = true ∧ n.namesAndAddresses = true ∧ n.hearingDetails = true
  | .localAuthority => n.statesClaimStarted = true ∧ n.namesAndAddresses = true ∧
      n.hearingDetails = true ∧ n.fullAddress = true
  | .otherChargee => True

/-- r 55.10(3)–(3A) as printed: any notice, even one that states nothing at
all, satisfies the rule's content requirements when sent to a registered
chargee under (2)(c), while the same notice fails for the (2)(a) and (2)(b)
recipients [QA r55-10-3-3a]. -/
theorem otherChargee_anything_goes :
    let blank : NoticeContents := ⟨false, false, false, false⟩
    blank.complete .otherChargee ∧ ¬ blank.complete .property ∧
      ¬ blank.complete .localAuthority := by decide

/-- A notice good enough for the local authority is good enough for the
property. -/
theorem la_notice_suffices_for_property (n : NoticeContents)
    (h : n.complete .localAuthority) : n.complete .property := by
  obtain ⟨a, b, c, -⟩ := h; exact ⟨a, b, c⟩

/-- r 55.10(2): each notice sent "within 5 days of receiving notification of
the date of the hearing". A period of 5 days or less, so r 2.8(4) applies.

Modelling choice: "within 5 days of" is read as "within 5 days after" (and
likewise "within 14 days of service" in rr 55.19 and 55.48). -/
abbrev noticeSentInTime (cal : Calendar) (notified sent : Date) : Prop :=
  withinDaysAfter cal 5 notified sent

/-- Notified on Thursday 18 December 2025: the weekend, Christmas Day and
Boxing Day do not count, so the notices may be sent up to Monday 29 December
but not on Tuesday 30 December. -/
example : noticeSentInTime Calendar.englandWales (Date.ofYMD 2025 12 18) (Date.ofYMD 2025 12 29) ∧
    ¬ noticeSentInTime Calendar.englandWales (Date.ofYMD 2025 12 18) (Date.ofYMD 2025 12 30) := by
  decide

/-- r 55.10(4): what the claimant must produce at the hearing. -/
structure HearingProduction where
  /-- (a) a copy of the notices. -/
  copies : Bool
  /-- (b) evidence that they have been sent. -/
  evidenceOfSending : Bool
  deriving DecidableEq, Repr

abbrev HearingProduction.complete (p : HearingProduction) : Prop :=
  p.copies = true ∧ p.evidenceOfSending = true

/-- r 55.10(4A): an unauthorised tenant of residential property may apply
for the possession order to be suspended. Structural. -/
abbrev unauthorisedTenantMayApply (unauthorisedTenant residential : Bool) : Prop :=
  unauthorisedTenant = true ∧ residential = true

/-! ## r 55.10A: electronic issue

r 55.10A lets a practice direction (PD 55B, possession claims online) provide
for electronic issue of certain possession claims and disapply or modify the
Rules for them. Structural. -/

/-- r 55.10A(2): the matters such a practice direction may cover. -/
inductive ElectronicIssuePDMatter
  | particularProvisionsInSpecificCourts
  | typesOfClaim
  | conditions
  | court
  | electronicApplicationsAndSteps
  | requirementsForSteps
  | electronicCorrespondence
  | requirementsForCorrespondence
  | fees
  deriving DecidableEq, Repr

/-! ## r 55.29: the coronavirus stay (spent) -/

/-- Proceedings under Part 55, or enforcement by writ or warrant of
possession. -/
structure StayCandidate where
  /-- (1)(a) stayed immediately before r 55.29 came into force. -/
  stayedBeforeCommencement : Bool
  /-- When the proceedings were brought. -/
  broughtOn : Date
  /-- (2)(a) a claim against trespassers to which r 55.6 applies. -/
  trespassersUnknowns : Bool
  /-- (2)(b) proceedings under Section III (interim possession orders). -/
  sectionIII : Bool
  /-- (2)(c) an application for agreed case management directions. -/
  agreedDirections : Bool
  /-- (2)(d) a claim for injunctive relief. -/
  injunction : Bool

/-- The day on which the stay ends: r 55.29(1), "are stayed until
20 September 2020" (words substituted 22 August 2020 by S.I. 2020/889).

[QA r55-a1-r55-29] The stay has been spent since that date (`stay_spent`),
and r 55.A1, which exists only to manage its expiry through PD 55C, is
spent with it. Rule 55.A1 still heads Part 55, r 55.29 still stands after
Section III, and both are in the Part's contents table. -/
def stayEnds : Date := Date.ofYMD 2020 9 20

/-- r 55.29(1)–(2): the proceedings are stayed on day `t`. `commencement` is
the day r 55.29 came into force (not stated in the rule; annotation F64 on
legislation.gov.uk gives 25 June 2020, S.I. 2020/582).

Modelling choice: "stayed until 20 September 2020" is read as stayed on
every day before 20 September 2020. -/
abbrev StayCandidate.stayedOn (commencement : Date) (p : StayCandidate) (t : Date) : Prop :=
  (p.stayedBeforeCommencement = true ∨
      (commencement.num ≤ p.broughtOn.num ∧ p.broughtOn.num ≤ (Date.ofYMD 2020 9 19).num)) ∧
    p.trespassersUnknowns = false ∧ p.sectionIII = false ∧ p.agreedDirections = false ∧
    p.injunction = false ∧ t.num < stayEnds.num

/-- r 55.29 is spent: nothing is stayed by it on or after 20 September 2020. -/
theorem stay_spent (c : Date) (p : StayCandidate) (t : Date) (h : stayEnds.num ≤ t.num) :
    ¬ p.stayedOn c t := by
  rintro ⟨-, -, -, -, -, h'⟩; omega

/-- r 55.29(2)(b): interim possession order proceedings were never stayed. -/
theorem ipo_never_stayed (c : Date) (p : StayCandidate) (t : Date) (h : p.sectionIII = true) :
    ¬ p.stayedOn c t := by
  rintro ⟨-, -, h', -⟩; simp_all

/-- r 55.29(3): bringing a claim is not prevented by the stay; r 55.29(4):
while stayed, time does not run (modelled as: a stayed day never counts
towards a time limit) and the court need give no notice. -/
def dayCountsForTime (commencement : Date) (p : StayCandidate) (t : Date) : Bool :=
  !decide (p.stayedOn commencement t)

/-! ## Section IV: Renting Homes (Wales), general rules (rr 55.30–55.38) -/

namespace Wales

/-- r 55.30: the defined terms of Section IV (all referring to the Renting
Homes (Wales) Act 2016). Structural. -/
inductive Term
  | act2016 | contractHolder | conventionRights | dwelling | extendedPossessionOrder
  | occupationContract | prohibitedConductStandardContractOrderClaim
  | rentingHomesPossessionClaim | subHolder | standardContract
  deriving DecidableEq, Repr

/-- r 55.31: the claim and procedural choice. -/
structure Scope where
  /-- A claim for possession of a dwelling under the 2016 Act. -/
  rentingHomesPossessionClaim : Bool
  /-- (2)(b) the claimant uses the accelerated procedure of Section V. -/
  usesSectionV : Bool
  /-- (2)(c) an extended possession order (s 65) may be sought. This does not
  affect whether Section IV must be used. -/
  extendedPossessionOrderPossible : Bool
  deriving DecidableEq, Repr

/-- r 55.31(1)–(2): Section IV must be used. -/
abbrev Scope.sectionIVMustBeUsed (s : Scope) : Prop :=
  s.rentingHomesPossessionClaim = true ∧ s.usesSectionV = false

/-- r 55.31(2)(c): the possibility of an extended possession order makes no
difference. -/
theorem extended_irrelevant (s : Scope) :
    s.sectionIVMustBeUsed ↔ { s with extendedPossessionOrderPossible := false }.sectionIVMustBeUsed :=
  Iff.rfl

/-- r 55.32(1)–(2): starting the claim, as in r 55.3(1)–(2). -/
abbrev startProper (s : Start) : Prop := s.proper

/-- r 55.33: particulars of claim filed and served with the claim form. -/
abbrev particularsCompliant (p : Particulars) : Prop := p = .withClaimForm

/-- r 55.34(1)–(2): when the hearing date is fixed. -/
def dateFixedOn (sentOn : Bool) (issued receivedByLocalCentre : Date) : Date :=
  if sentOn then receivedByLocalCentre else issued

/-- r 55.34(3)(a): hearing not less than 28 days from issue. -/
abbrev hearingDateOk (cal : Calendar) (issued hearing : Date) : Prop :=
  atLeastDaysAfter cal 28 issued hearing

/-- r 55.34(3)(b): standard period not more than 8 weeks. -/
abbrev withinStandardPeriod (issued hearing : Date) : Prop :=
  hearing.num ≤ issued.num + 56

/-- r 55.34(3)(c): service not less than 21 days before the hearing. -/
abbrev serviceInTime (cal : Calendar) (hearing served : Date) : Prop :=
  atLeastDaysBefore cal 21 hearing served

/-- The Welsh hearing-date timetable is the r 55.5(3) timetable. -/
theorem timetable_same_as_sectionI (cal : Calendar) (i h s : Date) :
    (hearingDateOk cal i h ↔ Part55.hearingDateOk cal i h) ∧
    (withinStandardPeriod i h ↔ Part55.withinStandardPeriod i h) ∧
    (serviceInTime cal h s ↔ Part55.serviceInTime cal h s) := ⟨Iff.rfl, Iff.rfl, Iff.rfl⟩

/-- Unlike Section I, Section IV has no trespasser timetable: every Renting
Homes possession claim gets 28 days to the hearing and 21 days' service. -/
theorem no_short_notice (cal : Calendar) (i h : Date) (hh : hearingDateOk cal i h) :
    i.num + 29 ≤ h.num := (Part55.hearingDateOk_iff cal i h).mp hh

/-- r 55.35(1)–(3): no acknowledgment of service, late defence affects only
costs, and Part 12 does not apply. -/
theorem no_default_judgment (c : Part12.Claim) (h : c.exclusions.excludedByRuleOrPD = true) :
    ∀ t, ¬ c.mayObtainDefaultJudgment t := Part55.no_default_judgment c h

/-- r 55.35(2): the defence deadline, as in Section I. -/
def defenceDeadline (claimFormServed : Date) (ext : Part15.Extension) : Date :=
  Part55.defenceDeadline claimFormServed ext

/-- r 55.35(4): a sub-holder who applies to be added as a party must be
added as a defendant if entitled under s 65(4) of the 2016 Act. -/
abbrev subHolderAdded (applied entitledUnderS65_4 added : Bool) : Prop :=
  applied = true → entitledUnderS65_4 = true → added = true

/-- r 55.36(1)–(3), (5): as r 55.8(1)–(3), (6). -/
abbrev writtenEvidenceSuffices (track : Option Track) (courtOrdersOtherwise : Bool) : Bool :=
  Part55.writtenEvidenceSuffices track courtOrdersOtherwise

/-- r 55.36(4): all witness statements at least 2 days before the hearing
(there is no trespasser exception in Section IV). -/
abbrev witnessStatementInTime (cal : Calendar) (hearing : Date) (w : WitnessStatement) : Prop :=
  atLeastDaysBefore cal 2 hearing w.filedOn ∧ atLeastDaysBefore cal 2 hearing w.servedOn

/-- r 55.36(4) is r 55.8(4). -/
theorem witness_same_as_sectionI (cal : Calendar) (h : Date) (w : WitnessStatement) :
    witnessStatementInTime cal h w ↔ w.inTime cal false h := by
  simp [WitnessStatement.inTime, witnessStatementInTime]

/-- r 55.37(1): allocation matters (with arrears of rent only). Structural. -/
abbrev AllocationMatters := Part55.AllocationMatters

/-- r 55.37(2): small claims track only if all parties agree. -/
abbrev mayAllocate (allPartiesAgree : Bool) (t : Track) : Prop :=
  Part55.mayAllocate allPartiesAgree t

/-- r 55.37(3)–(4): costs on the small claims track, as r 55.9(3)–(4). -/
def smallClaimsCosts (allPartiesAgree orderedR27_14 : Bool) : SmallClaimsCosts :=
  Part55.smallClaimsCosts allPartiesAgree orderedR27_14

/-! r 55.38: a practice direction may provide for electronic issue of
Renting Homes possession claims (as r 55.10A). Structural. -/

/-- Issued Tuesday 1 December 2026: the earliest hearing is Wednesday
30 December 2026, and for that hearing the claim form must be served by
Tuesday 8 December 2026. -/
example : hearingDateOk Calendar.englandWales (Date.ofYMD 2026 12 1) (Date.ofYMD 2026 12 30) ∧
    ¬ hearingDateOk Calendar.englandWales (Date.ofYMD 2026 12 1) (Date.ofYMD 2026 12 29) ∧
    serviceInTime Calendar.englandWales (Date.ofYMD 2026 12 30) (Date.ofYMD 2026 12 8) ∧
    ¬ serviceInTime Calendar.englandWales (Date.ofYMD 2026 12 30) (Date.ofYMD 2026 12 9) := by
  decide

end Wales

end Part55
end CPR
