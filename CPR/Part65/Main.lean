import CPR.Part26.Main
import CPR.Part25.Main

/-!
# CPR Part 65: Proceedings relating to Anti-Social Behaviour and Harassment

This file: r 65.1 and Sections I–V (rr 65.2–65.30), plus the notice
periods shared by the whole Part. Sections VI–IX (rr 65.31–65.55) are in
`CPR/Part65/Injunctions.lean`, which imports this file. Practice
Direction 65 is modelled in `CPR/PD/PD65.lean`.

Sources:
* <https://www.legislation.gov.uk/uksi/1998/3132/part/65> (up to date to
  14 December 2026). **This file models the legislation.gov.uk text.**
* <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part65>
  (page "Updated: Sunday, 1 October 2023", although it already carries
  Section IX, inserted with effect from 26 October 2026).

Differences between the two (justice.gov.uk → legislation.gov.uk):
* r 65.10(2) [QA r65-10-2]: justice.gov.uk still prints "(2) CCR Order 29,
  rule 1 shall apply where an application is made in a county court to
  commit a person for breach of an injunction."; legislation.gov.uk shows
  "(2) . . ." (omitted on 22 April 2014 by S.I. 2014/407, r 28(b)).
* Section III heading [QA part65-section3-heading]: justice.gov.uk, in its
  contents and in the body, keeps "DEMOTION CLAIMS, PROCEEDINGS RELATED TO
  DEMOTED TENANCIES AND APPLICATIONS TO SUSPEND THE RIGHT TO BUY";
  legislation.gov.uk has "DEMOTION CLAIMS, PROHIBITED CONDUCT STANDARD
  CONTRACT ORDER CLAIMS (IN WALES), RELATED PROCEEDINGS AND APPLICATIONS (IN
  ENGLAND) TO SUSPEND THE RIGHT TO BUY" (substituted on 1 December 2022 by
  S.I. 2022/783, r 29(3)).
* r 65.11(1)(c), (2)(bb), (2)(bc) [QA r65-11-1-c-2-bb-bc]: justice.gov.uk
  reads "section 116(4)", "section 116(6)(5)" and "section 116(6)";
  legislation.gov.uk reads "section 116", "section 116(6)" and "section 116".
  In S.I. 2022/783 as made, "(4)", "(5)" and "(6)" are footnote markers 4–6;
  justice.gov.uk prints them as subsection numbers, so its references are
  wrong, and "116(6)(5)" does not exist.
* r 65.12(1) [QA r65-12-1]: justice.gov.uk reads "the claim must be made in
  the County Court in accordance with rule 55.3(1)"; legislation.gov.uk reads
  "the claim must be made [in accordance with rule 55.3(1)]" (S.I. 2014/407,
  r 28(c)). The difference has no practical effect.
* Section IV heading: justice.gov.uk adds the word "MADE" [QA b3-part65].
* r 65.28(1): justice.gov.uk labels the venue limb "(b)"; legislation.gov.uk
  shows the old (b) words as omitted, so that (i)–(ii) follow on from (a)
  [QA b3-part65].
* r 65.29(1) [QA r65-29-1]: justice.gov.uk letters both limbs "(a)";
  legislation.gov.uk has "(a) must be made in accordance with Part 23; and"
  and "(b) may be made without notice."
* r 65.47(5): shown as omitted (1 October 2018) on legislation.gov.uk; not
  printed at all on justice.gov.uk [QA b3-part65].
* r 65.48(1)(c) [QA r65-48-1-c]: justice.gov.uk reads "a justices' clerk";
  legislation.gov.uk reads "a justices' [legal adviser]" (substituted on
  6 April 2020 by S.I. 2020/100, Sch para 5(3)).
There are no other differences of wording (beyond footnote numbers run into the text,
punctuation, amendment markers and link artefacts) [QA b3-part65].

## Points in the official text

* r 65.10(1), (1A) [QA r65-10-1-1a]: both paragraphs apply only rules of
  Section I that were omitted on 1 October 2018 (`appliedBy65_10`,
  `r65_10_applies_only_revoked_rules`).
* Sections IV and VI [QA part65-sections-iv-vi]: the powers whose procedure
  they set out have been repealed (`Section.powerRepealed`).
* r 65.28(2) [QA r65-28-2]: the paragraph cites limbs "(a)(i) or (ii)" that
  it does not have, and its note refers to "the property" (`mustSendOn`,
  `sendOnTo`).
* Contents table [QA part65-contents-headings]: on legislation.gov.uk the
  entries for rr 65.9, 65.22, 65.24, 65.27, 65.29 and 65.47 and the heading
  of Section V differ from the headings in the body, and the table still
  lists rr 65.2–65.7, omitted on 1 October 2018 (`Section.rules`,
  `Section.revoked`).
* r 65.42(2)(a), r 65.43(2A), contents entry for r 65.41: see
  `CPR/Part65/Injunctions.lean`.

**Remand.** Neither source contains any remand limit. The former r 65.6
and r 65.47(5) were omitted on 1 October 2018 (S.I. 2018/975). The "8 clear
days" limit is now found only in the statutes, e.g. Sch 1 para 4 to the
Anti-social Behaviour, Crime and Policing Act 2014; that paragraph is modelled
as statutory context in `Injunctions.lean` because r 65.48 operates on it.

| Rule | Subject | Status |
|---|---|---|
| r 65.1 | Scope of the Part (Sections I–IX) | formalised (`Section`, `Section.rules`) |
| rr 65.2–65.7 | Section I: Housing Act 1996 injunctions | revoked (omitted 1 Oct 2018, S.I. 2018/975) |
| r 65.8 | Section II scope; 2003 and 2006 Acts | formalised (`ArrestStatute`) |
| r 65.9 | Power-of-arrest applications by local authorities | formalised (vehicle, evidence, 2 days' personal service) |
| r 65.10 | Section I rules applied to Section II | formalised: (1), (1A) apply only revoked rules (`r65_10_applies_only_revoked_rules`); (2) revoked (2014) |
| r 65.11 | Section III scope and definitions | formalised (`OrderSought`) |
| r 65.12 | Claims in the alternative to possession | formalised (`procedureFor`) |
| r 65.13 | Other Section III claims | formalised (`procedureFor`) |
| r 65.14 | Starting the claim; hearing centre; forms | formalised (centre routing); (2) forms structural |
| r 65.15 | Particulars filed and served with claim form | formalised |
| r 65.16 | Hearing date (28 days, 8 weeks, 21 days' service) | formalised |
| r 65.17 | No acknowledgment; late defence; no default judgment | formalised (Part 12 link) |
| r 65.18 | The hearing; allocation; written evidence; certificate of service | formalised; (1) choice between deciding and directions structural |
| r 65.19 | Allocation factors | structural |
| r 65.20 | Practice direction on demoted tenancies etc. | structural (PD 65 paras 10.1–12.1 make that provision and are modelled in `CPR/PD/PD65.lean`) |
| r 65.21 | Section IV scope and interpretation | formalised (`Position`) |
| r 65.22 | Authority a party: how to apply | formalised (`requiredVehicle`) |
| r 65.23 | Joining a person to principal proceedings | formalised |
| r 65.24 | Authority not a party | formalised (`requiredVehicle`) |
| r 65.25 | Evidence | formalised |
| r 65.26 | Interim orders | formalised (Part 25 link) |
| r 65.27 | Section V scope | structural |
| r 65.28 | Harassment claims: Part 8; venue; transfer | formalised (Part 8 / Part 12 link) |
| r 65.29 | Warrant of arrest under s 3(3) PHA 1997 | formalised |
| r 65.30 | Proceedings following arrest | formalised (28 days; 2 days' notice) |
-/

namespace CPR
namespace Part65

open Date Part02

/-! ## Notice periods used throughout the Part

Several rules of this Part set a period of 2 days before a hearing.
Rules 65.9(3), 65.43(6)(a), 65.49(3) and 65.52(2)(a) require service "not
less than 2 days before the hearing". Rule 65.18(4) requires witness
statements to be filed and served "at least two days before the hearing".
Rules 65.30(2)(b) and 65.47(3)(b) require "not less than 2 days' notice of
the hearing". Under r 2.8(2)–(3) these are clear days, and because the
period is 5 days or less, r 2.8(4) excludes weekends, bank holidays,
Christmas Day and Good Friday. -/

/-- "Not less than 2 days before the hearing", "at least two days before the
hearing" and "not less than 2 days' notice of the hearing": doing the act on
`served` is in time for a hearing on `hearing`. -/
abbrev twoDaysBefore (cal : Calendar) (hearing served : Date) : Prop :=
  atLeastDaysBefore cal 2 hearing served

/-- Two clear days' notice always needs at least a three-day gap in day
numbers, whatever the calendar (bank holidays can only lengthen it). -/
theorem twoDaysBefore_gap (cal : Calendar) (hearing served : Date)
    (h : twoDaysBefore cal hearing served) : served.num + 3 ≤ hearing.num := by
  obtain ⟨-, hc⟩ := h
  have := clearDays_le cal 2 served hearing
  omega

/-- Notice given on the day before the hearing is never enough. -/
theorem day_before_never_enough (cal : Calendar) (hearing served : Date)
    (h : served.num + 1 = hearing.num) : ¬ twoDaysBefore cal hearing served := by
  intro h'
  have := twoDaysBefore_gap cal hearing served h'
  omega

/-! ## r 65.1: scope -/

/-- r 65.1(a)–(i): the nine Sections of the Part. -/
inductive Section
  /-- (a) injunctions under the Housing Act 1996. -/
  | housingAct1996
  /-- (b) local authority applications under s 91(3) ASBA 2003 (and
  s 27(3) PJA 2006, r 65.8) for a power of arrest. -/
  | localAuthorityPowerOfArrest
  /-- (c) demotion, suspension and prohibited conduct standard contract
  order claims. -/
  | demotionAndRelated
  /-- (d) anti-social behaviour orders under the Crime and Disorder Act 1998. -/
  | asbo
  /-- (e) claims under s 3 Protection from Harassment Act 1997. -/
  | harassment
  /-- (f) drinking banning orders under the Violent Crime Reduction Act 2006. -/
  | drinkingBanning
  /-- (g) parenting orders under ss 26A–26B ASBA 2003. -/
  | parenting
  /-- (h) injunctions under the Policing and Crime Act 2009 (and Part 1 of
  the 2014 Act, r 65.42). -/
  | injunctions2009And2014
  /-- (i) respect orders under Part A1 of the 2014 Act. -/
  | respectOrders
  deriving DecidableEq, Repr

namespace Section

def all : List Section :=
  [housingAct1996, localAuthorityPowerOfArrest, demotionAndRelated, asbo, harassment,
   drinkingBanning, parenting, injunctions2009And2014, respectOrders]

/-- The rule numbers (65.n, by `n`) in each Section, from the Part's table
of contents. The table lists the Section VII evidence rule as "Rule 56.41"
[QA part65-contents-r65-41] and still lists rr 65.2–65.7
[QA part65-contents-headings]. -/
def rules : Section → List Nat
  | housingAct1996 => [2, 3, 4, 5, 6, 7]
  | localAuthorityPowerOfArrest => [8, 9, 10]
  | demotionAndRelated => [11, 12, 13, 14, 15, 16, 17, 18, 19, 20]
  | asbo => [21, 22, 23, 24, 25, 26]
  | harassment => [27, 28, 29, 30]
  | drinkingBanning => [31, 32, 33, 34, 35, 36]
  | parenting => [37, 38, 39, 40, 41]
  | injunctions2009And2014 => [42, 43, 44, 45, 46, 47, 48, 49]
  | respectOrders => [50, 51, 52, 53, 54, 55]

/-- Section I (rr 65.2–65.7) was omitted on 1 October 2018 by
S.I. 2018/975; its heading remains. -/
def revoked : Section → Bool
  | housingAct1996 => true
  | _ => false

/-- [QA part65-sections-iv-vi] The statutory power under which the Section's
applications are made has been repealed, subject only to the time-limited
savings in the Anti-social Behaviour, Crime and Policing Act 2014: ss 1–1K
of the Crime and Disorder Act 1998 (anti-social behaviour orders, Section
IV; r 65.21(1) cites "section 1B of the Crime and Disorder Act 1998") and
ss 1–7 of the Violent Crime Reduction Act 2006 (drinking banning orders,
Section VI; r 65.31(1) cites "section 4 of the Violent Crime Reduction Act
2006"), both repealed by Sch 11 to the 2014 Act. -/
def powerRepealed : Section → Bool
  | asbo | drinkingBanning => true
  | _ => false

end Section

/-- Every rule from r 65.2 to r 65.55 belongs to exactly one Section. -/
theorem sections_partition :
    ∀ n ∈ List.range' 2 54, (Section.all.filter (fun s => s.rules.contains n)).length = 1 := by
  decide

/-- Section I is the only revoked Section. -/
theorem only_section_I_revoked : Section.all.filter Section.revoked = [.housingAct1996] := by
  decide

/-- [QA part65-sections-iv-vi] Sections IV and VI remain in the Part although
the powers whose procedure they set out have been repealed; Section I, which
the 2014 Act likewise superseded, was omitted in 2018. -/
theorem sections_iv_vi_unrevoked_but_repealed :
    Section.all.filter (fun s => s.powerRepealed && !s.revoked) = [.asbo, .drinkingBanning] := by
  decide

/-! ## Section I (rr 65.2–65.7): revoked

All six rules were omitted on 1 October 2018 (S.I. 2018/975, r 6(a)). -/

/-- rr 65.2–65.7 are revoked. -/
def revokedRule (n : Nat) : Bool := 2 ≤ n && n ≤ 7

/-! ## Section II (rr 65.8–65.10): local authority applications for a
power of arrest -/

/-- r 65.8(1): the two statutory powers under which a local authority may
apply for a power of arrest to be attached to an injunction. Section 91 of
the 2003 Act and s 27 of the 2006 Act apply where the authority is a party by
virtue of s 222 Local Government Act 1972. -/
inductive ArrestStatute
  /-- s 91(3) Anti-social Behaviour Act 2003. -/
  | asba2003
  /-- s 27(3) Police and Justice Act 2006. -/
  | pja2006
  deriving DecidableEq, Repr

/-- r 65.9(1): how the application is made, within the proceedings seeking
the injunction. -/
inductive Vehicle659
  | claimForm
  | acknowledgmentOfService
  /-- (c) the defence or counterclaim, available only in a Part 7 claim. -/
  | defenceOrCounterclaim (inPart7Claim : Bool)
  | part23Application
  deriving DecidableEq, Repr

def Vehicle659.ok : Vehicle659 → Bool
  | .defenceOrCounterclaim p => p
  | _ => true

/-- An application under r 65.9. -/
structure PowerOfArrestApplication where
  cal : Calendar
  statute : ArrestStatute
  /-- r 65.9(1): made in the proceedings seeking the injunction. -/
  inInjunctionProceedings : Bool
  vehicle : Vehicle659
  /-- r 65.9(2): supported by written evidence. -/
  writtenEvidence : Bool
  onNotice : Bool
  /-- r 65.9(3): served personally, with a copy of the written evidence, by
  the local authority on the person against whom the injunction is sought. -/
  servedPersonallyWithEvidence : Bool
  servedOn : Option Date
  hearing : Date

/-- r 65.9: the application complies. (Without-notice applications are
governed by r 25.3(3), to which r 65.9 draws attention.) -/
abbrev PowerOfArrestApplication.compliant (a : PowerOfArrestApplication) : Prop :=
  a.inInjunctionProceedings = true ∧ a.vehicle.ok = true ∧ a.writtenEvidence = true
    ∧ (a.onNotice = true →
        a.servedPersonallyWithEvidence = true
          ∧ ∃ d, a.servedOn = some d ∧ twoDaysBefore a.cal a.hearing d)

/-- r 65.9(1)(c): an application in a defence or counterclaim is only
possible in a Part 7 claim. -/
theorem defence_vehicle_needs_part7 (a : PowerOfArrestApplication)
    (h : a.vehicle = .defenceOrCounterclaim false) : ¬ a.compliant := by
  rintro ⟨-, hv, -⟩
  simp [h, Vehicle659.ok] at hv

/-- r 65.9(3): an on-notice application served the day before the hearing
does not comply. -/
theorem on_notice_day_before_fails (a : PowerOfArrestApplication) (d : Date)
    (hn : a.onNotice = true) (hs : a.servedOn = some d) (hd : d.num + 1 = a.hearing.num) :
    ¬ a.compliant := by
  rintro ⟨-, -, -, h⟩
  obtain ⟨-, d', hd', ht⟩ := h hn
  rw [hs] at hd'; cases hd'
  exact day_before_never_enough a.cal a.hearing d hd ht

/-- r 65.10(1), (1A): the Section I provisions applied to Section II.
[QA r65-10-1-1a] -/
inductive SectionIRef
  | r65_4
  | r65_6 (para : Nat)
  | r65_7 (para : Nat)
  deriving DecidableEq, Repr

def SectionIRef.rule : SectionIRef → Nat
  | .r65_4 => 4
  | .r65_6 _ => 6
  | .r65_7 _ => 7

/-- r 65.10(1) (2003 Act) and r 65.10(1A) (2006 Act). -/
def appliedBy65_10 : ArrestStatute → List SectionIRef
  | .asba2003 => [.r65_4, .r65_6 1, .r65_6 2, .r65_6 4, .r65_6 5]
  | .pja2006 => [.r65_4, .r65_6 1, .r65_6 2, .r65_6 4, .r65_6 5, .r65_7 1, .r65_7 2]

/-- [QA r65-10-1-1a] r 65.10 applies, to Section II, only rules of Section I
that were omitted in 2018. Paragraph (1) applies "rule 65.4" and "paragraphs
(1), (2), (4) and (5) of rule 65.6"; paragraph (1A) applies those and
paragraphs (1) and (2) of rule 65.7. legislation.gov.uk shows rr 65.4, 65.6
and 65.7 as omitted (1 October 2018, S.I. 2018/975, r 6(a)). As the text
stands, r 65.10(1) and (1A) have no operative content: after an arrest under
a power attached on a local authority's application under s 27(3) of the
Police and Justice Act 2006, no rule of the CPR governs delivery to the
police, the hearing after arrest or the recognizance. r 65.10(2) was itself
omitted in 2014; justice.gov.uk still prints it [QA r65-10-2]. -/
theorem r65_10_applies_only_revoked_rules (s : ArrestStatute) :
    ∀ r ∈ appliedBy65_10 s, revokedRule r.rule = true := by
  cases s <;> decide

/-! ## Section III (rr 65.11–65.20): demotion, suspension and prohibited
conduct standard contract order claims -/

/-- r 65.11(1): the orders claimed in Section III. -/
inductive OrderSought
  /-- s 82A Housing Act 1985 or s 6A Housing Act 1988. -/
  | demotion
  /-- s 121A Housing Act 1985 (suspension of the right to buy). -/
  | suspension
  /-- r 65.12(1), r 65.13: "demotion order or suspension order (or both)". -/
  | demotionAndSuspension
  /-- s 116 Renting Homes (Wales) Act 2016. -/
  | prohibitedConductStandardContract
  deriving DecidableEq, Repr

/-- The Welsh order (Renting Homes (Wales) Act 2016). -/
def OrderSought.welsh : OrderSought → Bool
  | .prohibitedConductStandardContract => true
  | _ => false

/-- The procedure a Section III claim follows. -/
inductive Procedure
  /-- r 65.12(1): Part 55, Section I, the claim made under r 55.3(1). -/
  | part55SectionI
  /-- r 65.12(2): Part 55, Section IV. -/
  | part55SectionIV
  /-- r 65.13: rr 65.14–65.19. -/
  | section3Rules
  deriving DecidableEq, Repr

/-- rr 65.12–65.13: which procedure applies. `inPossessionClaim` means the
order is claimed in the alternative to a possession order (in a possession
claim or a Renting Homes possession claim). -/
def procedureFor (o : OrderSought) (inPossessionClaim : Bool) : Procedure :=
  if inPossessionClaim then (if o.welsh then .part55SectionIV else .part55SectionI)
  else .section3Rules

theorem standalone_uses_section3 (o : OrderSought) : procedureFor o false = .section3Rules := rfl

/-- r 65.14(1): the claim may be made at any County Court hearing centre and
is issued there; if that centre does not serve the address of the property
(or dwelling), the issued claim is sent to the centre that does. Returns the
centre to which the claim is sent, if any. -/
def sentTo {Centre : Type} [DecidableEq Centre] (madeAt propertyCentre : Centre) :
    Option Centre :=
  if madeAt = propertyCentre then none else some propertyCentre

/-- The centre at which the claim proceeds after r 65.14(1)(c). -/
def finalCentre {Centre : Type} [DecidableEq Centre] (madeAt propertyCentre : Centre) :
    Centre :=
  (sentTo madeAt propertyCentre).getD madeAt

/-- r 65.14(1): wherever the claim is made, it proceeds at the centre
serving the property. -/
theorem ends_at_property_centre {Centre : Type} [DecidableEq Centre] (m p : Centre) :
    finalCentre m p = p := by
  unfold finalCentre sentTo
  by_cases h : m = p <;> simp [h]

/-- r 65.15–65.16: the timetable of a claim under r 65.13. -/
structure Timetable where
  cal : Calendar
  issued : Date
  /-- r 65.16(1): the hearing date fixed on issue. -/
  hearing : Date
  /-- r 65.15: the particulars of claim are filed and served with the claim
  form. -/
  particularsWithClaimForm : Bool
  /-- r 65.16(4): the day the claim form and particulars are served. -/
  served : Date

namespace Timetable

/-- r 65.16(2): the hearing date is "not less than 28 days from the date of
issue".

Modelling choice: read with r 2.8(2)–(3) as 28 clear days after issue. -/
abbrev hearingDateOk (t : Timetable) : Prop := atLeastDaysAfter t.cal 28 t.issued t.hearing

/-- r 65.16(3): the standard period between issue and hearing is "not more
than 8 weeks".

Modelling choice: a "standard" period is a norm, not a condition of
validity, so it is a separate predicate from `hearingDateOk`; 8 weeks is
read as 56 days, the hearing being on or before `issued + 56`. -/
abbrev withinStandardPeriod (t : Timetable) : Prop := t.hearing.num ≤ t.issued.num + 56

/-- r 65.16(4): served "not less than 21 days before the hearing date". -/
abbrev serviceOk (t : Timetable) : Prop := atLeastDaysBefore t.cal 21 t.hearing t.served

/-- rr 65.15–65.16 together (subject to the court's r 3.1(2) powers to vary
time and to adjourn or bring forward the hearing, which are not modelled). -/
abbrev compliant (t : Timetable) : Prop :=
  t.particularsWithClaimForm = true ∧ t.hearingDateOk ∧ t.serviceOk

theorem hearingDateOk_iff (t : Timetable) :
    t.hearingDateOk ↔ t.issued.num + 29 ≤ t.hearing.num :=
  atLeastDaysAfter_long t.cal (by decide) t.issued t.hearing

theorem serviceOk_iff (t : Timetable) : t.serviceOk ↔ t.served.num + 22 ≤ t.hearing.num :=
  atLeastDaysBefore_long t.cal (by decide) t.hearing t.served

/-- r 65.16(2)–(3): a hearing date that is both valid and within the
standard period falls in the 28-day window from the 29th to the 56th day
after issue. -/
theorem standard_window (t : Timetable) :
    t.hearingDateOk ∧ t.withinStandardPeriod ↔
      t.issued.num + 29 ≤ t.hearing.num ∧ t.hearing.num ≤ t.issued.num + 56 := by
  rw [hearingDateOk_iff]

/-- If the court lists the earliest permissible hearing, the claim form and
particulars must be served within 7 days of issue. -/
theorem earliest_hearing_forces_prompt_service (t : Timetable)
    (hh : t.hearing.num = t.issued.num + 29) (hs : t.serviceOk) :
    t.served.num ≤ t.issued.num + 7 := by
  rw [serviceOk_iff] at hs; omega

/-- In every compliant timetable the hearing is at least 29 days after issue
and at least 22 days after service. -/
theorem compliant_bounds (t : Timetable) (h : t.compliant) :
    t.issued.num + 29 ≤ t.hearing.num ∧ t.served.num + 22 ≤ t.hearing.num := by
  obtain ⟨-, h1, h2⟩ := h
  exact ⟨(hearingDateOk_iff t).1 h1, (serviceOk_iff t).1 h2⟩

end Timetable

/-! ### r 65.17: the defendant's response -/

/-- r 65.17(3): "Part 12 (default judgment) does not apply": the r 12.2
exclusions for a Section III claim.

Modelling choice: disapplying Part 12 is expressed through r 12.2(c) (a rule
provides that default judgment may not be obtained), so that the existing
`Part12.Claim.mayObtainDefaultJudgment` can be reused. -/
def exclusions65_17 (consumerCreditGoods part8 : Bool) : Part12.Exclusions :=
  ⟨consumerCreditGoods, part8, true⟩

/-- r 65.17(3): no default judgment in a demotion, suspension or prohibited
conduct standard contract order claim, on any day, however long the
defendant stays silent. -/
theorem no_default_judgment_section_III (c : Part12.Claim) (cc p8 : Bool)
    (h : c.exclusions = exclusions65_17 cc p8) : ∀ t, ¬ c.mayObtainDefaultJudgment t := by
  rintro t ⟨he, -⟩
  simp [h, exclusions65_17, Part12.Exclusions.any] at he

/-- r 65.17(1)–(2): no acknowledgment of service is required, and a
defendant who files no defence within the r 15.4 period may still take part
in the hearing (the failure going only to costs). -/
structure Response where
  defenceFiledInTime : Bool
  /-- r 65.17(2): the court may take the failure into account on costs. -/
  failureRelevantToCosts : Bool

/-- r 65.17(1)–(2): the defendant may take part in the hearing whatever
they have or have not filed. -/
abbrev Response.mayTakePart (_r : Response) : Prop := True

/-- r 65.17(2): the costs consequence can only arise from a failure to
defend in time. -/
abbrev Response.costsConsequencePermitted (r : Response) : Prop :=
  r.failureRelevantToCosts = true → r.defenceFiledInTime = false

/-! ### r 65.18: the hearing -/

/-- The facts at the r 65.16(1) hearing (or an adjournment of it). -/
structure Hearing where
  cal : Calendar
  date : Date
  /-- r 65.18(1): the court has taken appropriate steps to ensure the
  respondent knows of their entitlement to a reasonable opportunity to obtain
  legal representation and to apply for legal aid (possibly without a means
  test). -/
  legalRepresentationStepsTaken : Bool
  /-- r 65.18(2): the claim is genuinely disputed on grounds which appear to
  be substantial. -/
  genuinelyDisputed : Bool
  allocatedTo : Option Track
  /-- r 65.18(3)(b): the court has directed otherwise. -/
  courtDirectsOralEvidence : Bool
  /-- r 65.18(4): the day by which all witness statements were filed and
  served (the later of the two); `none` if there are no witness
  statements. -/
  witnessStatementsServed : Option Date
  /-- r 65.18(5): the claimant (not the court) served the claim form and
  particulars. -/
  claimantServed : Bool
  certificateOfServiceProduced : Bool

namespace Hearing

/-- r 65.18(3)(a): the tracks on which written evidence is not automatically
permitted. -/
def heavyTrack : Option Track → Bool
  | some .fast | some .intermediate | some .multi => true
  | _ => false

/-- r 65.18(3): facts needing witnesses may be proved by evidence in writing
(displacing r 32.2(1)). -/
abbrev writtenEvidencePermitted (h : Hearing) : Prop :=
  heavyTrack h.allocatedTo = false ∧ h.courtDirectsOralEvidence = false

/-- r 65.18(1)(b), (2): case management directions given on a genuinely
disputed claim must include allocation, or directions enabling it. -/
abbrev directionsOk (h : Hearing) (includeAllocation : Bool) : Prop :=
  h.genuinelyDisputed = true → includeAllocation = true

/-- r 65.18(1), (4), (5): the procedural requirements of the hearing. r
6.17(2)(a) is displaced by the requirement to produce a certificate at the
hearing. r 65.18(4) applies to "all witness statements" and does not require
that there be any, so the condition holds when there are none. -/
abbrev procedurallyOk (h : Hearing) : Prop :=
  h.legalRepresentationStepsTaken = true
    ∧ (∀ d, h.witnessStatementsServed = some d → twoDaysBefore h.cal h.date d)
    ∧ (h.claimantServed = true → h.certificateOfServiceProduced = true)

/-- r 65.18(4): witness statements served on the day before the hearing are
served too late. -/
theorem late_witness_statements_not_ok (h : Hearing) (d : Date)
    (hs : h.witnessStatementsServed = some d) (hd : d.num + 1 = h.date.num) :
    ¬ h.procedurallyOk := by
  rintro ⟨-, h', -⟩
  exact day_before_never_enough h.cal h.date d hd (h' d hs)

/-- r 65.18(3): before allocation, and absent a contrary direction, the claim
may be proved by evidence in writing. -/
theorem unallocated_written (h : Hearing) (ha : h.allocatedTo = none)
    (hd : h.courtDirectsOralEvidence = false) : h.writtenEvidencePermitted := by
  simp [writtenEvidencePermitted, ha, hd, heavyTrack]

/-- r 65.18(3): a claim allocated to the small claims track may still be
proved by evidence in writing absent a contrary direction. -/
theorem small_claims_written (h : Hearing) (ha : h.allocatedTo = some .smallClaims)
    (hd : h.courtDirectsOralEvidence = false) : h.writtenEvidencePermitted := by
  simp [writtenEvidencePermitted, ha, hd, heavyTrack]

/-- r 65.18(3)(a): once allocated to the fast, intermediate or multi-track,
the general rule (oral evidence at trial) applies again. -/
theorem heavy_track_not_written (h : Hearing) (t : Track) (ha : h.allocatedTo = some t)
    (ht : t ≠ .smallClaims) : ¬ h.writtenEvidencePermitted := by
  rintro ⟨hh, -⟩
  cases t <;> simp_all [heavyTrack]

/-- r 65.18(5): a claimant who served the papers but cannot produce a
certificate of service at the hearing is in breach. -/
theorem no_certificate_not_ok (h : Hearing) (hs : h.claimantServed = true)
    (hc : h.certificateOfServiceProduced = false) : ¬ h.procedurallyOk := by
  rintro ⟨-, -, h'⟩
  rw [h' hs] at hc; cases hc

end Hearing

/-- r 65.19: the matters to which the court must have regard when choosing a
track (structural). -/
structure AllocationFactors where
  /-- r 65.19(a): the matters in r 26.13. -/
  r26_13Matters : Bool
  /-- r 65.19(b): the nature and extent of the conduct alleged. -/
  natureAndExtentOfConduct : Bool

/-- r 65.20: a practice direction may make provision about proceedings
relating to demoted tenancies or prohibited conduct standard contracts
(structural). PD 65 paras 10.1–12.1 make that provision and are modelled in
`CPR/PD/PD65.lean`. -/
def r65_20PDMayProvide : Bool := true

/-! ## Section IV (rr 65.21–65.26): anti-social behaviour orders under the
Crime and Disorder Act 1998

The underlying order-making powers in the 1998 Act were repealed by the
Anti-social Behaviour, Crime and Policing Act 2014 (subject to transitional
provision); the rules remain in the CPR and are modelled as they stand
[QA part65-sections-iv-vi] (`Section.powerRepealed`).
The same scheme recurs, with variations, in Sections VI and VII. -/

/-- r 65.21(2)(c), r 65.22, r 65.24: the relevant authority's position in
the principal proceedings (any proceedings in the County Court). -/
inductive Position
  | claimant
  | defendant
  | notParty
  deriving DecidableEq, Repr

/-- How the application for the order is made. -/
inductive Vehicle
  /-- r 65.22(1)(a): in the claim form. -/
  | claimForm
  /-- r 65.22(1)(b): by application notice filed with the defence. -/
  | applicationNoticeWithDefence
  /-- r 65.22(2): by application notice as soon as possible after the
  authority became aware of the circumstances. -/
  | applicationNoticeASAP
  /-- r 65.24(1): one application notice both to be made a party (Part 19,
  Section I) and for the order, as soon as possible after the authority
  becomes aware of the principal proceedings. -/
  | joinderAndOrderNotice
  deriving DecidableEq, Repr

/-- rr 65.22 and 65.24 (and rr 65.32–65.33, 65.38–65.39): the vehicle
required. `awareLater` means the authority became aware of the
circumstances leading it to apply only after its claim was issued or its
defence filed. -/
def requiredVehicle : Position → Bool → Vehicle
  | .notParty, _ => .joinderAndOrderNotice
  | _, true => .applicationNoticeASAP
  | .claimant, false => .claimForm
  | .defendant, false => .applicationNoticeWithDefence

/-- r 65.22(1)(b): an authority that is a defendant and knew the
circumstances when it defended must apply with its defence. -/
theorem defendant_applies_with_defence :
    requiredVehicle .defendant false = .applicationNoticeWithDefence := rfl

/-- r 65.22(2): an authority that becomes aware of the circumstances later
must always apply by a separate application notice, whether it is claimant or
defendant. -/
theorem later_knowledge_notice (p : Position) (hp : p ≠ .notParty) :
    requiredVehicle p true = .applicationNoticeASAP := by
  cases p <;> simp_all [requiredVehicle]

/-- r 65.22(3), r 65.23(3), r 65.24(2)(b), r 65.26(2)(b): an application by
application notice "should normally" be made on notice. This is modelled
as a default, not a condition: the court keeps its general power to hear
without notice. -/
def Vehicle.normallyOnNotice : Vehicle → Bool
  | .claimForm => false
  | _ => true

/-- r 65.23: an application by an authority which is a party to join a
person to the principal proceedings (s 1B(3B) CDA 1998). -/
structure JoinderApplication where
  /-- (1)(a) in accordance with Section I of Part 19. -/
  part19SectionI : Bool
  /-- (1)(b) in the same application notice as the application for the
  order against that person. -/
  sameNoticeAsOrder : Bool
  /-- (1)(c) as soon as possible after the authority considers the s 1B(3A)
  criteria met. -/
  asSoonAsPossible : Bool
  /-- (2)(a) reasons why the person's acts are material to the principal
  proceedings. -/
  statesMateriality : Bool
  /-- (2)(b) details of the anti-social acts alleged. -/
  detailsOfActs : Bool
  deriving DecidableEq, Repr

abbrev JoinderApplication.complete (j : JoinderApplication) : Prop :=
  j.part19SectionI = true ∧ j.sameNoticeAsOrder = true ∧ j.asSoonAsPossible = true
    ∧ j.statesMateriality = true ∧ j.detailsOfActs = true

/-- r 65.25: the written evidence accompanying an application for an order
under s 1B(4). -/
structure Evidence where
  writtenEvidence : Bool
  /-- Evidence that s 1E (consultation) has been complied with. -/
  showsConsultation : Bool
  deriving DecidableEq, Repr

abbrev Evidence.ok (e : Evidence) : Prop :=
  e.writtenEvidence = true ∧ e.showsConsultation = true

/-- r 65.26(1): an interim order under s 1D is applied for under Part 25, so
the r 25.3 conditions govern it. -/
abbrev interimOk (a : Part25.InterimApplication) : Prop := a.procedurallyOk

/-- r 65.26 with r 25.3(2): no interim order without notice unless there
are good reasons for not giving notice. -/
theorem interim_without_notice_needs_reasons (a : Part25.InterimApplication)
    (hw : a.withoutNotice = true) (hg : a.goodReasonsForNoNotice = false) : ¬ interimOk a :=
  Part25.without_notice_needs_good_reasons a hw hg

/-! ## Section V (rr 65.27–65.30): Protection from Harassment Act 1997 -/

/-- r 65.28(1)(a)(i)–(ii): where a s 3 claim is started. -/
inductive Court
  /-- (i) the High Court: must be the King's Bench Division. -/
  | highCourt (kingsBench : Bool)
  /-- (ii) the County Court: any hearing centre. -/
  | countyCourt
  deriving DecidableEq, Repr

def Court.ok : Court → Bool
  | .highCourt kb => kb
  | .countyCourt => true

/-- r 65.28(2): the claim must be sent on from the hearing centre where it
was commenced.

[QA r65-28-2] The paragraph sends the claim "to the hearing centre serving the
address at (a)(i) or (ii), as appropriate", but its own limbs are (a) (where
the defendant resides or carries on business) and (b) (where the claimant
does). The only "(a)(i) or (ii)" in r 65.28 is in paragraph (1), whose limbs
name courts ("in the High Court" and "in the County Court"), not addresses.
The note to the paragraph refers to the hearing centre "which serves the
address where the property is situated", although a claim under s 3 of the
1997 Act concerns no property; and the paragraph says "the application" for
the claim. All three slips are in S.I. 2014/407 as made.

Modelling choice: the paragraph applies where the centre serves the
address of *neither* the defendant nor the claimant (a centre serving the
claimant's own address is not displaced in favour of the defendant's); the
destination is then whichever of the two centres is appropriate, reading
"(a)(i) or (ii)" as "(a) or (b)" (`sendOnTo`). -/
def mustSendOn {Centre : Type} [DecidableEq Centre] (madeAt defendantCentre claimantCentre : Centre) :
    Bool :=
  madeAt ≠ defendantCentre && madeAt ≠ claimantCentre

/-- The two readings of "the address at (a)(i) or (ii)" in r 65.28(2). -/
inductive SendOnReading
  /-- As printed: r 65.28(1)(a)(i)–(ii), which name the High Court and the
  County Court and identify no address. -/
  | literal
  /-- As evidently meant: the addresses in limbs (a) and (b) of paragraph (2). -/
  | limbsAB
  deriving DecidableEq, Repr

/-- [QA r65-28-2] r 65.28(2): the hearing centres to which the claim may be
sent on, on each reading. On the literal reading the cross-reference yields
no address, so no destination. -/
def sendOnTo {Centre : Type} [DecidableEq Centre] (r : SendOnReading)
    (madeAt defendantCentre claimantCentre : Centre) : List Centre :=
  if mustSendOn madeAt defendantCentre claimantCentre then
    match r with
    | .literal => []
    | .limbsAB => [defendantCentre, claimantCentre]
  else []

/-- [QA r65-28-2] Wherever r 65.28(2) requires the claim to be sent on, the
literal cross-reference names no destination, while the evident reading names
the centres serving the defendant's and the claimant's addresses. -/
theorem sendOn_readings_differ {Centre : Type} [DecidableEq Centre] (m d c : Centre)
    (h : mustSendOn m d c = true) :
    sendOnTo .literal m d c = [] ∧ sendOnTo .limbsAB m d c = [d, c] := by
  simp [sendOnTo, h]

/-- r 65.28(1)(a): a s 3 claim uses the Part 8 procedure. This is its Part 8
status (no r 8.1(4) order), used for the r 12.2(b) exclusion. -/
def harassmentStatus : Part08.Status := ⟨true, false⟩

/-- r 65.28(1)(a) with r 8.1(5) and r 12.2(b): there is no default judgment
in a harassment claim under s 3 (unless the court orders under r 8.1(4) that
it continue as if Part 8 had not been used). -/
theorem harassment_no_default_judgment (c : Part12.Claim) (cc rp : Bool)
    (h : c.exclusions = Part08.exclusionsFor harassmentStatus cc rp) :
    ∀ t, ¬ c.mayObtainDefaultJudgment t := by
  apply Part08.no_default_judgment
  simp [h, Part08.exclusionsFor, harassmentStatus, Part08.Status.part8Applies]

/-- r 65.29: an application for a warrant of arrest under s 3(3).
justice.gov.uk letters both limbs of paragraph (1) "(a)"; legislation.gov.uk
has (a) and (b) [QA r65-29-1]. -/
structure WarrantApplication where
  /-- (1)(a) made in accordance with Part 23 ((1)(b): it may be made without
  notice, so notice is not a condition). -/
  part23 : Bool
  /-- (2) supported by affidavit evidence (not merely a witness statement). -/
  affidavit : Bool
  /-- (2)(a) setting out the grounds. -/
  grounds : Bool
  /-- (2)(b) stating whether the claimant has told the police. -/
  statesWhetherPoliceInformed : Bool
  /-- (2)(c) stating whether, to the claimant's knowledge, criminal
  proceedings are being pursued. -/
  statesWhetherCriminalProceedings : Bool
  /-- The underlying facts: whether the police have in fact been informed. -/
  policeInformed : Bool
  withoutNotice : Bool
  deriving DecidableEq, Repr

abbrev WarrantApplication.complete (w : WarrantApplication) : Prop :=
  w.part23 = true ∧ w.affidavit = true ∧ w.grounds = true
    ∧ w.statesWhetherPoliceInformed = true ∧ w.statesWhetherCriminalProceedings = true

/-- r 65.29(2)(b): the affidavit must *say* whether the police have been
told; not having told them is no bar. -/
theorem police_need_not_be_told (w : WarrantApplication) (h : w.complete) :
    { w with policeInformed := false }.complete := h

/-- r 65.29(1)(b): proceeding without notice is no defect. -/
theorem without_notice_permitted (w : WarrantApplication) (h : w.complete) :
    { w with withoutNotice := true }.complete := h

/-- r 65.30 (and r 65.47(3)): an adjournment after arrest where the arrested
person is released. -/
structure Adjournment where
  cal : Calendar
  /-- The day the arrested person appears in court. -/
  appearance : Date
  /-- The day the matter is dealt with. -/
  dealtWith : Date
  /-- The day the arrested person is given notice of that hearing. -/
  noticeGiven : Date

/-- r 65.30(2): dealt with (by the same or another judge) within 28 days of
the appearance, on not less than 2 days' notice. -/
abbrev Adjournment.compliant (a : Adjournment) : Prop :=
  withinDaysAfter a.cal 28 a.appearance a.dealtWith ∧ twoDaysBefore a.cal a.dealtWith a.noticeGiven

/-- r 65.30(2)(a): the 28-day limit as a calendar date. -/
theorem Adjournment.deadline (a : Adjournment) (h : a.compliant) :
    a.dealtWith.num ≤ a.appearance.num + 28 :=
  ((withinDaysAfter_long a.cal (by decide) _ _).1 h.1).2

/-- r 65.30(2): the notice must be given at least three calendar days before
the adjourned hearing, so no later than 25 days after the appearance. -/
theorem Adjournment.notice_bound (a : Adjournment) (h : a.compliant) :
    a.noticeGiven.num + 3 ≤ a.dealtWith.num ∧ a.noticeGiven.num ≤ a.appearance.num + 25 := by
  have h1 := a.deadline h
  have h2 := twoDaysBefore_gap a.cal a.dealtWith a.noticeGiven h.2
  omega

/-! ## Examples -/

section Examples

private def ymd := Date.ofYMD
private def ew := Calendar.englandWales

/-- For a hearing on Monday 16 November 2026, two days' notice must be given
by the previous Wednesday. -/
example : twoDaysBefore ew (ymd 2026 11 16) (ymd 2026 11 11) := by decide
example : ¬ twoDaysBefore ew (ymd 2026 11 16) (ymd 2026 11 12) := by decide
example : lastDayBefore ew 2 (ymd 2026 11 16) = some (ymd 2026 11 11) := by decide

/-- Over Easter 2026 (Good Friday 3 April, Easter Monday 6 April), for a
hearing on Tuesday 7 April notice must be given by Tuesday 31 March. -/
example : lastDayBefore ew 2 (ymd 2026 4 7) = some (ymd 2026 3 31) := by decide

/-- For a demotion claim issued on Monday 2 November 2026, the earliest
hearing is Tuesday 1 December 2026; a hearing listed then requires service by
Monday 9 November; the standard period runs to 28 December. -/
private def demotion (hearing served : Date) : Timetable :=
  ⟨ew, ymd 2026 11 2, hearing, true, served⟩

example : (demotion (ymd 2026 12 1) (ymd 2026 11 9)).compliant := by decide
example : ¬ (demotion (ymd 2026 11 30) (ymd 2026 11 3)).hearingDateOk := by decide
example : ¬ (demotion (ymd 2026 12 1) (ymd 2026 11 10)).serviceOk := by decide
example : (demotion (ymd 2026 12 28) (ymd 2026 11 10)).withinStandardPeriod := by decide
example : ¬ (demotion (ymd 2026 12 29) (ymd 2026 11 10)).withinStandardPeriod := by decide

/-- Where the arrested person is released and appears on Tuesday 1 December
2026, the adjourned matter must be dealt with by Tuesday 29 December 2026. For that
date, notice must be given by Tuesday 22 December: 25 December, the weekend
and Monday 28 December (the Boxing Day substitute bank holiday) do not
count, so notice on Wednesday 23 December leaves only one counting day. -/
example : (⟨ew, ymd 2026 12 1, ymd 2026 12 29, ymd 2026 12 22⟩ : Adjournment).compliant := by
  decide
example : ¬ (⟨ew, ymd 2026 12 1, ymd 2026 12 29, ymd 2026 12 23⟩ : Adjournment).compliant := by
  decide
example : ¬ (⟨ew, ymd 2026 12 1, ymd 2026 12 30, ymd 2026 12 22⟩ : Adjournment).compliant := by
  decide

end Examples

end Part65
end CPR
