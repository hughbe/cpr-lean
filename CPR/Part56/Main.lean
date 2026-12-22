import CPR.Part08.Main

/-!
# CPR Part 56: landlord and tenant claims and miscellaneous provisions about land and claims under the Renting Homes (Wales) Act 2016

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/56> (see "Source check"), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part56>
(page "Updated: Sunday, 1 October 2023").

| Rule | Subject | Status |
|---|---|---|
| r 56.1 | Scope; "landlord and tenant claim" | formalised ((2) structural: practice direction power) |
| r 56.2 | Starting the claim | formalised ((3) structural: PD 56; (4) omitted 1.6.2004) |
| r 56.3 | 1954 Act claims: unopposed (Part 8) and opposed (Part 7) | formalised; (3)(b) omitted on the page |
| r 56.4 | Miscellaneous provisions about land | structural (practice direction power) |
| r 56.5 | "Renting Homes (Wales) claim" | formalised |
| r 56.6 | Making a Renting Homes (Wales) claim | formalised |
| r 56.7 | Further provision by practice direction | structural |

Counts (7 rules): formalised 5, partial 0, structural 2 (rr 56.4, 56.7), omitted/revoked 0
(r 56.3(3)(b) is printed "Omitted").

The time limits for *bringing* 1954 Act claims (ss 29A–29B of the Act) are
statutory, not in the rule, and are not modelled. PD 56 (evidence in opposed
claims, contents of claim forms) is modelled in `CPR/PD/PD56.lean`, and
PD 56A (Renting Homes (Wales) claims) in `CPR/PD/PD56A.lean`.

## Source check

On 14 December 2026 the legislation.gov.uk revised text of Part 56 was
marked "up to date with all changes known to be in force on or before
14 December 2026"; the "outstanding changes" box lists only rr 77.1A(c) and
77.2A, S.I. 2026/97, which are not in Part 56. The latest amendments
recorded take effect on 6 April 2023 (r 56.5(1)(b)(iv), S.I. 2023/105, r 29)
and 1 October 2023 (r 56.2(2), S.I. 2023/788, r 26), and the justice.gov.uk
page includes both. No 2024–2026 instrument amends Part 56, and the
Renters' Rights Act 2025 has produced no change to it. There are no
differences of substance except the following:

* r 56.2(3): legislation.gov.uk prints "[Practice Direction 55A] refers to
  circumstances which may justify starting the claim in the High Court";
  justice.gov.uk and the amending S.I. 2009/3390, r 31(a), as made, say
  "Practice Direction 56". This is a legislation.gov.uk editorial error,
  probably taken from r 30 of the same instrument, which substitutes
  "Practice Direction 55A" in Part 55 [QA r56-2-3]. The model reads it as
  PD 56 (see `Start.proper`), and r 56.2(3) is structural.
* r 56.2(4) (omitted 1.6.2004) appears as an omitted paragraph on
  legislation.gov.uk only; justice.gov.uk leaves it out without comment
  [QA b3-part56].
* r 56.5(1)(b)(ii) and the closing words: "section 116" and "section 78"
  (legislation.gov.uk and S.I. 2022/783) where justice.gov.uk shows
  "116(2)" and "78(3)": the footnote markers "(b)" and "(c)" of the printed
  S.I. appear there as plain-text subsection numbers, so the page cites
  provisions the rule does not [QA r56-5-1-b]. The docstrings follow
  legislation.gov.uk, and the difference has no effect on the model.
* Contents table: legislation.gov.uk still gives the pre-2004 entry
  "Claims under section 24 of the Landlord and Tenant Act 1954" for r 56.3,
  because S.I. 2004/1306, r 16, which substituted r 56.3 with its present
  heading, did not amend the contents table; the table also heads Section I
  "LANDLORD AND TENANTS CLAIMS" where the body reads "LANDLORD AND TENANT
  CLAIMS" [QA part56-contents-r56-3]. The rule heading itself, and the
  justice.gov.uk contents table, carry the current heading.
* Contents table: the entry for r 56.6 reads "Making the claim", while the
  rule is headed "Making the Renting Homes (Wales) claim". legislation.gov.uk
  and justice.gov.uk both have the two forms, and so does S.I. 2022/783,
  r 23(2) (contents) and r 23(3) (rule), as made [QA part56-contents-r56-6].
* Footnotes on legislation.gov.uk cite Acts other than those named in the
  text: the marker after "Landlord and Tenant Act 1927" in r 56.1(1)(a)
  links to "1978 c. 33", the marker after "Chancel Repairs Act 1932" in
  r 56.4(a) to "1995 c. 21", and the marker after "Leasehold Reform Act
  1967" in r 56.4(b) to "1980 c. 58" [QA parts55-56-footnotes].
  justice.gov.uk runs its footnote numbers into the text ("Landlord and
  Tenant Act 19271") [QA b3-part56].
-/

namespace CPR
namespace Part56

open Date Part02 Part07

/-! ## r 56.1: scope -/

/-- The enactment under which a claim is made. -/
inductive Enactment
  /-- (1)(a) the Landlord and Tenant Act 1927. -/
  | lta1927
  /-- (1)(b) the Leasehold Property (Repairs) Act 1938. -/
  | lpra1938
  /-- (1)(c) the Landlord and Tenant Act 1954. -/
  | lta1954
  /-- (1)(d) the Landlord and Tenant Act 1985. -/
  | lta1985
  /-- (1)(e) the Landlord and Tenant Act 1987. -/
  | lta1987
  /-- (1)(f) s 214 Housing Act 2004 (tenancy deposits). -/
  | ha2004s214
  /-- Any other enactment (e.g. the Housing Act 1988, the Renting Homes
  (Wales) Act 2016). -/
  | other
  deriving DecidableEq, Repr

/-- r 56.1(1): a "landlord and tenant claim". -/
def isLandlordAndTenantClaim : Enactment → Bool
  | .other => false
  | _ => true

/-- r 56.1(2): a practice direction may make special provision for any
category of landlord and tenant claim. Structural. -/
abbrev pdMaySpeciallyProvide (e : Enactment) : Prop := isLandlordAndTenantClaim e = true

/-! ## r 56.2: starting the claim -/

inductive Court
  | countyCourt
  | highCourt
  deriving DecidableEq, Repr

structure Start where
  court : Court
  /-- (1)(a) an enactment provides otherwise about the County Court hearing
  centre. -/
  enactmentOtherwiseCountyCourt : Bool
  /-- (2) an enactment provides otherwise about starting in the High Court. -/
  enactmentOtherwiseHighCourt : Bool
  /-- (2) a certificate of the reasons for the High Court ... -/
  highCourtCertificate : Bool
  /-- ... verified by a statement of truth. -/
  certificateVerified : Bool
  deriving DecidableEq, Repr

/-- r 56.2(1)–(2): the claim was properly started. Whether the High Court
reasons are good ones is for PD 56 (r 56.2(3)) and is not modelled here.
PD 56 paras 2.2–2.6 are modelled in `CPR/PD/PD56.lean`.

Source check: the legislation.gov.uk revised text of r 56.2(3) reads
"Practice Direction 55A" (annotation F11: words substituted 6.4.2010 by
S.I. 2009/3390, r 31(a)), but S.I. 2009/3390 r 31(a) as made substitutes
"Practice Direction 56", which is what the justice.gov.uk page prints.

Modelling choice: the model follows the amending instrument as made (PD 56)
and treats the legislation.gov.uk wording as an editorial error [QA r56-2-3].
Nothing turns on it in the model, which leaves r 56.2(3) structural. -/
abbrev Start.proper (s : Start) : Prop :=
  match s.court with
  | .countyCourt => s.enactmentOtherwiseCountyCourt = false
  | .highCourt => s.enactmentOtherwiseHighCourt = false ∧ s.highCourtCertificate = true ∧
      s.certificateVerified = true

/-- r 56.2(2): no landlord and tenant claim may be started in the High Court
without a verified certificate of reasons. -/
theorem highCourt_needs_certificate (s : Start) (h : s.court = .highCourt)
    (hc : s.highCourtCertificate = false ∨ s.certificateVerified = false) : ¬ s.proper := by
  simp only [Start.proper, h]; rcases hc with hc | hc <;> simp [hc]

/-- r 56.2(1)(b)–(c), r 56.6(b)–(c): issued where made; then sent to the
hearing centre serving the address of the land if that is elsewhere. Returns
(issuing centre, centre that handles the claim). -/
def countyCourtCentres {α : Type} [DecidableEq α] (madeAt servingAddress : α) : α × α :=
  (madeAt, if madeAt = servingAddress then madeAt else servingAddress)

theorem ends_up_at_local_centre {α : Type} [DecidableEq α] (m s : α) :
    (countyCourtCentres m s).2 = s := by
  unfold countyCourtCentres; split <;> simp_all

/-! ## r 56.3: claims under the Landlord and Tenant Act 1954, Part II -/

/-- r 56.3(1): the claims to which the rule applies. -/
inductive Claim1954
  /-- A claim for a new tenancy under s 24 (by tenant or landlord), with the
  grant of a new tenancy opposed or not. -/
  | newTenancy (opposed : Bool)
  /-- A landlord's claim for termination of the tenancy under s 29(2). -/
  | termination
  deriving DecidableEq, Repr

/-- r 56.3(2)(b)–(c). -/
inductive Kind
  | unopposed
  | opposed
  deriving DecidableEq, Repr

/-- r 56.3(2): classification. -/
def Claim1954.kind : Claim1954 → Kind
  | .newTenancy false => .unopposed
  | .newTenancy true => .opposed
  | .termination => .opposed

/-- r 56.3(2)(c)(ii): a termination claim under s 29(2) is always an opposed
claim. -/
theorem termination_is_opposed : Claim1954.termination.kind = .opposed := rfl

/-- The procedure to be used. -/
inductive Procedure
  | part7
  | part8
  deriving DecidableEq, Repr

/-- r 56.3(3)(a), (4): unopposed claims use Part 8, opposed claims Part 7. -/
def procedure : Kind → Procedure
  | .unopposed => .part8
  | .opposed => .part7

/-- The Part 8 rules whose application r 56.3(3)(a) addresses. -/
inductive Part8Rule
  /-- r 8.5: the evidence timetable (claimant's evidence with the claim form,
  defendant's with the acknowledgment, reply within 14 days). -/
  | r8_5
  /-- r 8.6: no written evidence unless served under r 8.5 or permitted. -/
  | r8_6
  /-- Any other Part 8 rule. -/
  | other
  deriving DecidableEq, Repr

/-- r 56.3(3)(a)(i)–(ii): in an unopposed claim, rr 8.5 and 8.6 do not apply;
the other Part 8 rules do. -/
def part8RuleApplies : Part8Rule → Bool
  | .r8_5 => false
  | .r8_6 => false
  | .other => true

/-- The Part 8 status of a 1954 Act claim, for `Part08`'s consequences. -/
def part8Status (k : Kind) : Part08.Status :=
  ⟨procedure k == .part8, false⟩

/-- An unopposed claim is a Part 8 claim, so (r 8.1(5), r 12.2(b)) no
default judgment is ever available in it. -/
theorem unopposed_no_default_judgment (c : Part12.Claim) (cc rp : Bool)
    (h : c.exclusions = Part08.exclusionsFor (part8Status .unopposed) cc rp) :
    ∀ t, ¬ c.mayObtainDefaultJudgment t :=
  Part08.no_default_judgment c (by simp [h, Part08.exclusionsFor, part8Status, procedure,
    Part08.Status.part8Applies])

/-- An unopposed claim is treated as allocated to the multi-track
(r 8.9(c)). -/
theorem unopposed_multi_track (t : Track) :
    Part08.track (part8Status .unopposed) t = .multi := by
  simp [Part08.track, part8Status, procedure, Part08.Status.part8Applies]

/-- An opposed claim proceeds under Part 7, so the Part 8 exclusion of default
judgment does not apply (r 12.2(b)); Part 56 itself contains no exclusion. -/
theorem opposed_not_part8_excluded (cc rp : Bool) :
    (Part08.exclusionsFor (part8Status .opposed) cc rp).part8Claim = false := by
  simp [Part08.exclusionsFor, part8Status, procedure, Part08.Status.part8Applies]

/-- r 56.3(3)(a) with r 8.3, and r 56.3(4) with r 10.3: the last day for the
acknowledgment of service. In an unopposed claim it is 14 days after service
of the claim form (r 8.3(1)); in an opposed claim 14 days after service of
the particulars (r 10.3(1)). -/
def aosDeadline (k : Kind) (claimFormServed : Date) (p : Particulars) : Date :=
  match k with
  | .unopposed => Part08.aosDeadline claimFormServed
  | .opposed => Part10.deadline claimFormServed p

/-- The two deadlines coincide when the particulars accompany the claim
form; they differ only when particulars are served later in an
opposed claim. -/
theorem aosDeadline_agree (cf : Date) :
    aosDeadline .unopposed cf .withClaimForm = aosDeadline .opposed cf .withClaimForm := rfl

/-- In an opposed claim, particulars served after the claim form put the
acknowledgment deadline back; in an unopposed claim they do not. -/
example : aosDeadline .opposed (Date.ofYMD 2026 3 2) (.servedLater (Date.ofYMD 2026 3 10))
      = Date.ofYMD 2026 3 24 ∧
    aosDeadline .unopposed (Date.ofYMD 2026 3 2) (.servedLater (Date.ofYMD 2026 3 10))
      = Date.ofYMD 2026 3 16 := by decide

/-- r 56.3(3)(c): in an unopposed claim the court gives directions about the
future management of the claim after it receives the acknowledgment of
service. The duty is triggered on the day the acknowledgment is received. -/
abbrev directionsDue (k : Kind) (aosReceived : Option Date) (t : Date) : Prop :=
  k = .unopposed ∧ aosReceived.any (·.num ≤ t.num) = true

/-- r 56.3(3)(a): since r 8.5 does not apply, the claimant in an unopposed
claim does not have to file written evidence with the claim form (as an
ordinary Part 8 claimant must, r 8.5(1)); since r 8.6 does not apply, the
r 8.6(1) bar on unserved evidence does not apply either. -/
theorem unopposed_no_part8_evidence_timetable :
    part8RuleApplies .r8_5 = false ∧ part8RuleApplies .r8_6 = false := ⟨rfl, rfl⟩

/-- An opposed 1954 Act claim, served Monday 2 March 2026 with particulars,
in which the defendant does nothing: Part 56 leaves the ordinary default
judgment rules in place, so by 1 April 2026 the Part 12 conditions are met.
(Contrast `unopposed_no_default_judgment`.) -/
def silentOpposed : Part12.Claim where
  cal := Calendar.englandWales
  issued := Date.ofYMD 2026 2 27
  claimFormServed := Date.ofYMD 2026 3 2
  particulars := .withClaimForm
  aosFiledOn := none
  defenceFiledOn := none
  defenceExtension := Part15.Extension.none
  moneyClaim := false
  exclusions := Part08.exclusionsFor (part8Status .opposed) false false
  bars := ⟨false, false, false, false⟩
  claimantServed := false
  certificateOfServiceFiled := false

example : silentOpposed.mayObtainDefaultJudgment (Date.ofYMD 2026 4 1) := by decide
example : ¬ { silentOpposed with
    exclusions := Part08.exclusionsFor (part8Status .unopposed) false false }.mayObtainDefaultJudgment
      (Date.ofYMD 2026 4 1) := by decide

/-! ## r 56.4: miscellaneous provisions about land -/

/-- r 56.4: the enactments for whose claims a practice direction may make
special provision. Structural. -/
inductive MiscEnactment
  /-- (a) the Chancel Repairs Act 1932. -/
  | chancelRepairs1932
  /-- (b) the Leasehold Reform Act 1967. -/
  | leaseholdReform1967
  /-- (c) the Access to Neighbouring Land Act 1992. -/
  | accessToNeighbouringLand1992
  /-- (d) the Leasehold Reform, Housing and Urban Development Act 1993. -/
  | lrhud1993
  /-- (e) the Commonhold and Leasehold Reform Act 2002. -/
  | commonholdLeaseholdReform2002
  deriving DecidableEq, Repr

/-! ## r 56.5–56.7: Renting Homes (Wales) Act 2016 claims -/

/-- The facts that decide whether a claim is a "Renting Homes (Wales) claim". -/
structure RHWClaim where
  /-- A claim or application under the 2016 Act. -/
  underAct2016 : Bool
  /-- (1)(b)(i) for possession. -/
  possession : Bool
  /-- (1)(b)(ii) for a prohibited conduct standard contract order under
  s 116 of the 2016 Act.

  Source check: legislation.gov.uk and S.I. 2022/783 as made read
  "section 116"; the justice.gov.uk page prints "section 116(2)", turning
  the S.I.'s footnote marker into a subsection number [QA r56-5-1-b]. -/
  prohibitedConductOrder : Bool
  /-- (1)(b)(iii) one to which the Pre-Action Protocol for Housing
  Disrepair Cases applies. -/
  disrepairProtocol : Bool
  /-- (1)(b)(iv) brought in the same proceedings as one of (i)–(iii). -/
  sameProceedingsAsExcluded : Bool
  /-- (1)(b) an appeal under s 78 of the 2016 Act.

  Source check: legislation.gov.uk and S.I. 2022/783 as made read
  "section 78"; the justice.gov.uk page prints "section 78(3)", turning the
  S.I.'s footnote marker into a subsection number [QA r56-5-1-b]. -/
  appealS78 : Bool
  deriving DecidableEq, Repr

/-- r 56.5(1)(b).

Modelling choice: the final words ("and includes an appeal under section
78") are read as bringing in every s 78 appeal, even one that would
otherwise fall within an exclusion. -/
abbrev RHWClaim.qualifies (c : RHWClaim) : Prop :=
  c.appealS78 = true ∨
    (c.underAct2016 = true ∧ c.possession = false ∧ c.prohibitedConductOrder = false ∧
      c.disrepairProtocol = false ∧ c.sameProceedingsAsExcluded = false)

/-- r 56.5(1)(b)(i): Renting Homes possession claims are not Section III
claims (they are governed by Part 55, Sections IV–V). -/
theorem possession_excluded (c : RHWClaim) (h1 : c.possession = true) (h2 : c.appealS78 = false) :
    ¬ c.qualifies := by
  rintro (h | ⟨-, h, -⟩) <;> simp_all

/-- r 56.5(1)(b)(iv): a 2016 Act application joined to a disrepair claim is
not a Renting Homes (Wales) claim. -/
theorem joined_to_disrepair_excluded (c : RHWClaim) (h1 : c.sameProceedingsAsExcluded = true)
    (h2 : c.appealS78 = false) : ¬ c.qualifies := by
  rintro (h | ⟨-, -, -, -, h⟩) <;> simp_all

/-- r 56.5(1)(c): "the claimant" is whoever makes the claim or application.
r 56.6: in the County Court it may be made at any hearing centre, is issued
there, and is sent to the hearing centre serving the address of the land if
made elsewhere (as `countyCourtCentres`). Unlike r 56.2(1)(a) there is no
"unless an enactment provides otherwise".

[QA part56-contents-r56-6] The rule is headed "Making the Renting Homes
(Wales) claim"; the contents table lists it as "Making the claim". -/
abbrev rhwCentres {α : Type} [DecidableEq α] (madeAt servingAddress : α) : α × α :=
  countyCourtCentres madeAt servingAddress

/-! r 56.7: a practice direction may make provision for Renting Homes (Wales)
claims. Structural. -/

end Part56
end CPR
