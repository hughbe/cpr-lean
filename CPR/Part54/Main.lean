import CPR.Part02.Time

/-!
# CPR Part 54: Judicial Review and Statutory Review — Section I, rr 54.1–54.7A

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/54> (see "Source check"), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part54>
(page "Updated: Saturday, 6 April 2024").

Despite its title, the Part as printed has three Sections: I Judicial Review
(rr 54.1–54.20), II Planning Court (rr 54.21–54.24) and III Environmental
Review under the Environment Act 2021 (rr 54.25–54.35). There is no
statutory review section (the old Section II, on review under s 101(2)
Nationality, Immigration and Asylum Act 2002, was omitted on 6 April 2008 by
S.I. 2007/3543, r 7(d), and the old Section III, on review under s 103A of
that Act, on 15 February 2010 by S.I. 2009/3390, r 29(c)) and no rule on
transfer to the Upper Tribunal: r 54.20 is a general transfer power, with a
note pointing to Part 30.

The Part is split into three files, each type-checking on its own:

* `CPR/Part54/Main.lean` (this file): rr 54.1–54.7A — scope, remedies,
  permission, the **r 54.5 time limit**, the claim form, service, and
  judicial review of Upper Tribunal permission refusals.
* `CPR/Part54/Procedure.lean`: rr 54.8–54.20 — acknowledgment of service,
  reply, permission decisions and renewal, response, evidence, hearing,
  quashing orders, transfer.
* `CPR/Part54/PlanningAndEnvironmental.lean`: Sections II and III.

## Rule-status table (whole Part)

| Rule | Subject | Status | File |
|---|---|---|---|
| r 54.1 | Scope and interpretation | formalised (`Subject.isClaimForJudicialReview`, `isInterestedParty`) | Main |
| r 54.1A | Court officers of the Administrative Court | formalised (`OfficerDecision.officerMay`, review request within 7 days) | Main |
| r 54.2 | When the JR procedure must be used | formalised (`mustUseJRProcedure`) | Main |
| r 54.3 | When it may be used; money remedies not alone | formalised (`mayUseJRProcedure`, `remediesPermitted`) | Main |
| r 54.4 | Permission required | formalised (`mayProceed`) | Main |
| r 54.5 | Time limit for filing the claim form | formalised (`Claim.inTime`): (1) promptness as a fact and the 3-month limit; (2) no extension by agreement (via `Part02.TimeLimit`); (3) shorter enactment limits; (4)–(7) planning (6 weeks), PCR 2015 reg 92(2), Procurement Act 2023 s 106(1)–(2), Transport PSO Regs 2023 reg 24(1) (the last as an externally supplied date) | Main |
| r 54.6 | Claim form contents | formalised (`ClaimFormContents.complete`) | Main |
| r 54.7 | Service of the claim form within 7 days | formalised (`ClaimService.complies`) | Main |
| r 54.7A | JR of Upper Tribunal permission refusals (*Cart*) | formalised (`CartApplication.mayBeMade`, 16-day limit) | Main |
| r 54.8 | Acknowledgment of service | formalised (21 days, service within 7 days, contents, no agreed extension) | Procedure |
| r 54.8A | Reply to acknowledgment of service | formalised (7 days, service within 7 days, no agreed extension; (4) refers to PD 54A) | Procedure |
| r 54.9 | Failure to file acknowledgment of service | formalised (participation); (2) costs factor structural | Procedure |
| r 54.10 | Permission given: directions | structural (`PermissionDirection`) | Procedure |
| r 54.11 | Service of order giving or refusing permission | formalised (`mustBeServedWithPermissionOrder`) | Procedure |
| r 54.11A | Permission hearing on "highly likely" issue | formalised (when it applies; 2 days' notice; reasons) | Procedure |
| r 54.12 | Permission decided without a hearing; reconsideration | formalised (`mayRequestReconsideration`, 7 days, TWM bar, 2 days' notice) | Procedure |
| r 54.13 | Defendant may not apply to set aside permission | formalised (`maySetAsidePermission`) | Procedure |
| r 54.14 | Response within 35 days | formalised (`Response.inTime`) | Procedure |
| r 54.15 | Additional grounds need permission | formalised (`mayRelyOnGround`) | Procedure |
| r 54.16 | Evidence | formalised (`mayRelyOnEvidence`) | Procedure |
| r 54.17 | Court's power to hear any person | structural ("should" be made promptly: a factor, `ThirdPartyApplication`) | Procedure |
| r 54.18 | Decision without a hearing | formalised (`mayDecideWithoutHearing`) | Procedure |
| r 54.19 | Powers on quashing orders | formalised (`QuashingPower.available`) | Procedure |
| r 54.20 | Transfer | structural (`mayOrderContinuanceOutsideSection`) | Procedure |
| r 54.21 | Planning Court claims | formalised (`isPlanningCourtClaim`) | PlanningAndEnvironmental |
| r 54.22 | Planning Court specialist list | structural | PlanningAndEnvironmental |
| r 54.23 | Application of the CPR | structural | PlanningAndEnvironmental |
| r 54.24 | Further provision in PD 54D | structural (pointer only) | PlanningAndEnvironmental |
| r 54.25 | Environmental review: scope and interpretation | formalised | PlanningAndEnvironmental |
| r 54.26 | Who may exercise High Court powers; Planning Court | formalised (r 54.1A applied without (3)(a); assignment to the Planning Court) | PlanningAndEnvironmental |
| r 54.27 | When environmental review procedure must be used | formalised | PlanningAndEnvironmental |
| r 54.28 | Time limit: 6 months; extension only on claimant's application | formalised | PlanningAndEnvironmental |
| r 54.29 | Claim form contents | formalised | PlanningAndEnvironmental |
| r 54.30 | Service within 7 days | formalised | PlanningAndEnvironmental |
| r 54.31 | Acknowledgment of service (35 days) | formalised | PlanningAndEnvironmental |
| r 54.32 | Detailed grounds and evidence with the acknowledgment | formalised ((1); (2)–(3) omitted 6.4.2023 by S.I. 2023/105, r 28(4)) | PlanningAndEnvironmental |
| r 54.33 | Failure to file acknowledgment of service | formalised (participation); (2) costs structural | PlanningAndEnvironmental |
| r 54.34 | Additional grounds need permission | formalised | PlanningAndEnvironmental |
| r 54.35 | Other Section I rules applied | formalised (list of applied rules and the two readings) | PlanningAndEnvironmental |

Counts (39 rules: 24 in Section I, 4 in Section II, 11 in Section III):
formalised 33, partial 0, structural 6 (rr 54.10, 54.17, 54.20, 54.22,
54.23, 54.24), omitted/revoked 0 (only the sub-paragraphs r 54.1(2)(b)–(d),
r 54.19(3) and r 54.32(2)–(3) are revoked or omitted). The costs factors in
rr 54.9(2) and 54.33(2) are structural parts of otherwise formalised rules.

## Source check

As at 14 December 2026, the legislation.gov.uk revised text of Part 54
states that it is "up to date with all changes known to be in force on or
before 14 December 2026"; its "outstanding changes" box lists only
rr 77.1A(c) and 77.2A, S.I. 2026/97, which are not in Part 54. There are
**no differences of substance** from the justice.gov.uk text; the
justice.gov.uk page (although dated 6 April 2024) carries the 2026
amendments. The points of difference are these:

* Structure [QA part54-heading]: legislation.gov.uk has the same three
  Sections (I Judicial Review, II Planning Court, III Environmental Review
  under the Environment Act 2021) and **no statutory review Section**,
  although the Part is still headed "[JUDICIAL REVIEW AND STATUTORY REVIEW]"
  (heading substituted by S.I. 2003/364, r 3, 1 April 2003). "Statutory
  Review" referred to the review procedures under the Nationality,
  Immigration and Asylum Act 2002, which have not been in the Part since
  2010 (see above); environmental
  review and Planning Court "statutory challenges" arguably fall under the
  phrase, but only by coincidence.
* Contents table [QA part54-contents-r54-8a-r54-11a]: the legislation.gov.uk
  contents table has no entries for r 54.8A (inserted 6 April 2024 by
  S.I. 2024/106, r 10(4)) or r 54.11A (inserted 13 April 2015 by
  S.I. 2015/670, r 10); justice.gov.uk lists "Reply to acknowledgment of
  service Rule 54.8A" and "Permission decision where court requires a
  hearing Rule 54.11A".
* "Supreme Court Act 1981" [QA r54-2-d-r54-3-r54-19]: both sites print the
  Act's old name in r 54.2(d), in the notes under r 54.3 and in the note
  under r 54.19(2), while the note on s 31(3C) and r 54.11(ai) say "Senior
  Courts Act 1981". For words in Part 54 on 1 October 2009 CRA 2005 Sch 11
  para 1(2) has substituted the new name. See `Remedy.s30Injunction`,
  `Remedy.monetary` and, in `Procedure.lean`, `QuashingPower`.
* r 54.3, second note: justice.gov.uk reads "(Section 31(4) of the Supreme
  Court Act sets out …", without "1981" [QA r54-3-note].
* r 54.5(7) says "public services contract"; the Regulations it applies
  define "public service contract" [QA r54-5-7]; see `Kind.transportPSO`.
* r 54.6(1)(b): justice.gov.uk prints "(b) that he is requesting permission
  to proceed with a claim for judicial review; and", keeping the "and"
  omitted by S.I. 2013/262 (annotation F38) [QA r54-6-1-b]; the note after
  (d) reads "(Rules 46.24 to 46.27 make provision about costs in Aarhus
  Convention claims.)" on both sites, leaving out r 46.28 [QA r54-6-1-note].
  See `ClaimFormContents`.
* r 54.5(4) and (6A): word inserted and para (6A) (Procurement Act 2023
  s 106(1)–(2)) inserted with effect from 6 April 2026 by S.I. 2026/97,
  r 6; r 54.5(7) (Transport PSO Regulations 2023) inserted 6 April 2024 by
  S.I. 2024/106, r 10(2)(b). Both are modelled.
* r 54.8(1), (4) (renumbering) and r 54.8A (reply) from 6 April 2024
  (S.I. 2024/106, r 10); r 54.6(1) words substituted 1 October 2023
  (S.I. 2023/572, r 18). These are modelled.
* r 54.19(3) (omitted 2008) and r 54.32(2)–(3) (omitted 6 April 2023,
  S.I. 2023/105, r 28(4)) appear on legislation.gov.uk as omitted
  paragraphs; the justice.gov.uk page leaves them out silently
  [QA b3-part54]. They are recorded in the table only.
* Wording only: r 54.1A(1)(a) "a barrister;" (justice.gov.uk "a
  barrister,") [QA b3-part54]; r 54.21(2)(a)(ix) on legislation.gov.uk reads
  "any other matter the judge appointed under rule 54.22(2) [considers
  appropriate] considers appropriate; and", an editorial duplication:
  S.I. 2014/2044, r 9 inserted the words, which legislation.gov.uk's "as
  made" text of S.I. 2014/610 already contains (the printed S.I. lacks them);
  the law has them once, as justice.gov.uk prints [QA r54-21-2-a-ix]; no
  effect on the model.
* No 2024–2026 instrument has added any other Planning Court or
  environmental review rule.

The **time-limit choices** (shared across the files):

* "Not later than 3 months after" (r 54.5(1)(b)) is on or before
  `Date.addMonths 3` of the day the grounds first arose (corresponding date
  rule, as everywhere in this project).
* Days-based limits use `Part02.withinDaysAfter` (r 2.8 clear days).
* r 2.8(5) (court office closed on the last day) applies to filing the claim
  form, which is an act at the court office.
-/

namespace CPR
namespace Part54

open Date Calendar Part02

/-- An optional act done "within `n` days after `start`" (r 2.8): false if
the act was never done. -/
def doneWithin (cal : Calendar) (n : Nat) (start : Date) : Option Date → Prop
  | none => False
  | some d => withinDaysAfter cal n start d

instance (cal : Calendar) (n : Nat) (start : Date) (o : Option Date) :
    Decidable (doneWithin cal n start o) := by
  cases o <;> unfold doneWithin <;> infer_instance

/-! ## r 54.1: scope and interpretation -/

/-- What the claim seeks to review (r 54.1(2)(a)). -/
inductive Target
  /-- (i) an enactment. -/
  | enactment
  /-- (ii) a decision ... -/
  | decision
  /-- (ii) ... an action ... -/
  | action
  /-- (ii) ... or a failure to act. -/
  | failureToAct
  deriving DecidableEq, Repr

/-- The subject of a claim, for r 54.1(2)(a). -/
structure Subject where
  target : Target
  /-- r 54.1(2)(a)(ii): the decision, action or failure is "in relation to
  the exercise of a public function". -/
  publicFunction : Bool
  /-- The claim is to review the *lawfulness* of the target. -/
  lawfulness : Bool
  deriving DecidableEq, Repr

/-- r 54.1(2)(a): a "claim for judicial review". -/
abbrev Subject.isClaimForJudicialReview (s : Subject) : Prop :=
  s.lawfulness = true ∧ (s.target = .enactment ∨ s.publicFunction = true)

/-- A decision of a purely private body, not exercising a public function,
cannot be the subject of a claim for judicial review (r 54.1(2)(a)(ii)). -/
theorem private_decision_not_jr (s : Subject) (ht : s.target ≠ .enactment)
    (hp : s.publicFunction = false) : ¬ s.isClaimForJudicialReview := by
  rintro ⟨-, h | h⟩
  · exact ht h
  · rw [hp] at h; cases h

/-- r 54.1(2)(f): an "interested party" is any person other than the
claimant and defendant who is directly affected by the claim. -/
abbrev isInterestedParty (isClaimant isDefendant directlyAffected : Bool) : Prop :=
  isClaimant = false ∧ isDefendant = false ∧ directlyAffected = true

/-! ## r 54.1A: court officers -/

/-- r 54.1A(1)(a)–(c): the qualifications of a court officer who may
exercise the jurisdiction of the High Court. -/
inductive Qualification
  | barrister
  | solicitor
  /-- A Fellow of CILEx or a CILEX lawyer. -/
  | cilex
  | none
  deriving DecidableEq, Repr

/-- r 54.1A(2): the matters on which a qualified officer may act. -/
inductive OfficerMatter
  /-- (a) any matter incidental to any proceedings in the High Court. -/
  | incidental
  /-- (b) any other matter where there is no substantial dispute. -/
  | noSubstantialDispute
  /-- (c) dismissal of an appeal or application for non-compliance. -/
  | dismissalForNonCompliance
  | other
  deriving DecidableEq, Repr

/-- The application, for the r 54.1A(3) exclusions. -/
inductive OfficerApplication
  /-- (3)(a) permission to bring judicial review proceedings. -/
  | permission
  /-- (3)(b) an injunction. -/
  | injunction
  /-- (3)(c) a stay of proceedings. `temporaryLowerCourtStay` is a temporary
  stay of an order or decision of the lower court over a period when the
  High Court is not sitting or cannot conveniently be convened; `byConsent`
  is a stay the parties seek by consent. -/
  | stay (temporaryLowerCourtStay byConsent : Bool)
  /-- Anything else. -/
  | other
  deriving DecidableEq, Repr

/-- r 54.1A(3): the applications a court officer may not decide. -/
def OfficerApplication.excluded : OfficerApplication → Bool
  | .permission => true
  | .injunction => true
  | .stay t c => !(t || c)
  | .other => false

/-- A proposed decision by a court officer. -/
structure OfficerDecision where
  qualification : Qualification
  /-- r 54.1A(1): the officer is assigned to the Administrative Court office. -/
  assignedToAdminCourtOffice : Bool
  /-- r 54.1A(1): with the consent of the President of the KBD. -/
  presidentConsent : Bool
  matter : OfficerMatter
  application : OfficerApplication
  deriving DecidableEq, Repr

/-- r 54.1A(1)–(3): whether the officer may make the decision.

Modelling choice: in r 54.1A(3)(c) the closing words "unless the parties seek
a stay by consent" are read as a second exception to the stay exclusion, so
an officer may decide a consensual stay. -/
abbrev OfficerDecision.officerMay (o : OfficerDecision) : Prop :=
  o.qualification ≠ .none ∧ o.assignedToAdminCourtOffice = true ∧ o.presidentConsent = true ∧
    o.matter ≠ .other ∧ o.application.excluded = false

/-- A court officer can never decide an application for permission to apply
for judicial review (r 54.1A(3)(a)). -/
theorem officer_never_decides_permission (o : OfficerDecision) (h : o.application = .permission) :
    ¬ o.officerMay := by
  rintro ⟨-, -, -, -, h'⟩; rw [h] at h'; cases h'

/-- r 54.1A(5)–(7): a request for review by a judge (or for a hearing to
reconsider a paper decision) must be filed within 7 days after the party is
served with notice of the decision. -/
abbrev reviewRequestInTime (cal : Calendar) (noticeServed filed : Date) : Prop :=
  withinDaysAfter cal 7 noticeServed filed

theorem reviewRequestInTime_iff (cal : Calendar) (s f : Date) :
    reviewRequestInTime cal s f ↔ s.num ≤ f.num ∧ f.num ≤ s.num + 7 :=
  withinDaysAfter_long cal (by decide) s f

/-! ## rr 54.2–54.3: remedies and the judicial review procedure -/

/-- The remedies named in rr 54.2–54.3. -/
inductive Remedy
  | mandatoryOrder
  | prohibitingOrder
  | quashingOrder
  /-- r 54.2(d): "an injunction under section 30 of the Supreme Court Act
  1981 (restraining a person from acting in any office in which he is not
  entitled to act)". [QA r54-2-d-r54-3-r54-19] Both sites print the Act's
  old name; CRA 2005 Sch 11 para 1(2) has substituted "Senior Courts Act
  1981", which the model reads. -/
  | s30Injunction
  | declaration
  | injunction
  | damages
  | restitution
  | sumDue
  deriving DecidableEq, Repr

/-- r 54.2: remedies for which the judicial review procedure must be used. -/
def Remedy.requiresJR : Remedy → Bool
  | .mandatoryOrder | .prohibitingOrder | .quashingOrder | .s30Injunction => true
  | _ => false

/-- r 54.3(1): remedies for which the procedure may be used. -/
def Remedy.permitsJR : Remedy → Bool
  | .declaration | .injunction => true
  | _ => false

/-- r 54.3(2): the money remedies, which may be included but not sought alone.

The notes under r 54.3 read "(Section 31(2) of the Supreme Court Act 1981
sets out the circumstances in which the court may grant a declaration or
injunction …)" and "(Section 31(4) of the Supreme Court Act 1981 sets out the
circumstances in which the court may award damages, restitution or the
recovery of a sum due …)": the Act's old name [QA r54-2-d-r54-3-r54-19].
justice.gov.uk prints the second note as "Section 31(4) of the Supreme Court
Act sets out", without "1981" [QA r54-3-note]. -/
def Remedy.monetary : Remedy → Bool
  | .damages | .restitution | .sumDue => true
  | _ => false

/-- r 54.2: the procedure must be used if any r 54.2 remedy is sought (the
note to r 54.3(1) confirms this holds even with a declaration or
injunction added). -/
abbrev mustUseJRProcedure (rs : List Remedy) : Prop := rs.any Remedy.requiresJR = true

/-- r 54.3(2): the remedies sought may include money remedies but must not
consist of them alone (nor be empty). -/
abbrev remediesPermitted (rs : List Remedy) : Prop :=
  rs.any (fun r => !r.monetary) = true

/-- rr 54.2–54.3: the procedure may be used where a r 54.2 or r 54.3(1)
remedy is sought and r 54.3(2) is respected. -/
abbrev mayUseJRProcedure (rs : List Remedy) : Prop :=
  rs.any (fun r => r.requiresJR || r.permitsJR) = true ∧ remediesPermitted rs

/-- A claim for damages alone cannot be brought by judicial review
(r 54.3(2)). -/
theorem damages_alone_not_jr : ¬ mayUseJRProcedure [.damages] := by decide

/-- Any claim that must use the procedure may use it, if money remedies are
not sought alone. -/
theorem must_implies_may (rs : List Remedy) (h : mustUseJRProcedure rs) :
    mayUseJRProcedure rs := by
  simp only [mustUseJRProcedure, List.any_eq_true] at h
  obtain ⟨r, hr, hreq⟩ := h
  refine ⟨List.any_eq_true.mpr ⟨r, hr, by simp [hreq]⟩, List.any_eq_true.mpr ⟨r, hr, ?_⟩⟩
  cases r <;> simp_all [Remedy.requiresJR, Remedy.monetary]

example : mustUseJRProcedure [.declaration, .quashingOrder, .damages] := by decide
example : mayUseJRProcedure [.declaration, .damages] := by decide

/-! ## r 54.4: permission -/

/-- r 54.4: a claim for judicial review may proceed only with the court's
permission, whether started under Section I or transferred to the
Administrative Court. -/
abbrev mayProceed (permissionGiven : Bool) : Prop := permissionGiven = true

/-! ## r 54.5: time limit for filing the claim form

r 54.5(1): the claim form must be filed (a) promptly; and (b) in any event
not later than 3 months after the grounds to make the claim first arose.
Promptness is an evaluative judgment of the court and cannot be computed: it
is a `Bool` fact (`Claim.filedPromptly`). It is an *additional* requirement:
a claim filed within 3 months may still be out of time for want of
promptness, but no degree of promptness saves a claim filed after the 3
months.

r 54.5(4)–(7) displace para (1) (including the promptness requirement) in
planning, public contracts, Procurement Act 2023 and transport PSO cases.
-/

/-- The kind of decision, for r 54.5(4)–(7). -/
inductive Kind
  /-- r 54.5(1): the ordinary rule. -/
  | general
  /-- r 54.5(5): a decision of the Secretary of State or a local planning
  authority under the planning acts (s 336 TCPA 1990). -/
  | planning
  /-- r 54.5(6): a decision governed by the Public Contracts Regulations 2015;
  `knowledge` is the date when the claimant (treated as an economic operator)
  first knew or ought to have known that grounds had arisen (reg 92(2)). -/
  | publicContracts (knowledge : Date)
  /-- r 54.5(6A): a decision to which the Procurement Act 2023 applies;
  `knowledge` is the day the claimant (treated as a supplier) first knew or
  ought to have known about the circumstances giving rise to the claim;
  `setAsideContractDate` is, for specified set-aside proceedings (s 106(1)),
  the day the contract was entered into or modified. -/
  | procurementAct (knowledge : Date) (setAsideContractDate : Option Date)
  /-- r 54.5(7): failure to comply with the Public Service Obligations in
  Transport Regulations 2023; `lastDay` is the last day under reg 24(1) of
  those Regulations (S.I. 2023/1369; one month, extendable under
  reg 24(2)), which is not modelled.

  [QA r54-5-7] The rule reads "in deciding to enter into a public services
  contract or make a general rule"; reg 2 of the Regulations defines "public
  service contract", and reg 24(1) says "deciding to enter into a public
  service contract or make a general rule". The words were inserted in that
  form by S.I. 2024/106, r 10(2)(b). The slip has no effect on the model. -/
  | transportPSO (lastDay : Date)
  deriving DecidableEq, Repr

/-- The earlier of two dates. -/
def Date.earlier (a b : Date) : Date := if a.num ≤ b.num then a else b

theorem Date.earlier_le_left (a b : Date) : (Date.earlier a b).num ≤ a.num := by
  unfold Date.earlier
  by_cases h : a.num ≤ b.num
  · simp [h]
  · simp [h]; omega

/-- The last day of a period of `n` days "beginning with" day `d`: the start
day counts, so it is `d + (n - 1)`. -/
def lastDayOfDaysBeginningWith (n : Nat) (d : Date) : Date := d + (n - 1)

/-- The last day of a period of `n` months "beginning with" day `d`.

Modelling choice: a period of months "beginning with" a day ends on the day
before the corresponding date `n` months later (so six months beginning with
1 January ends on 30 June). Where the later month has no corresponding date,
the period ends on the last day of that month.

It is `Date.lastDayOfMonthsBeginning`, which ends a period beginning on a day with
no corresponding date (e.g. 29 February) on the last day of the later month,
not the day before it. -/
def lastDayOfMonthsBeginningWith (n : Nat) (d : Date) : Date := Date.lastDayOfMonthsBeginning d n

/-- r 54.5(6): reg 92(2) PCR 2015 (disregarding the rest of reg 92):
"within 30 days beginning with" the date of knowledge. -/
def reg92LastDay (knowledge : Date) : Date := lastDayOfDaysBeginningWith 30 knowledge

/-- r 54.5(6A): s 106(1)–(2) Procurement Act 2023 (disregarding the rest of
s 106, so no extension under s 106(3)): before the end of 30 days beginning
with the day of knowledge, and, for specified set-aside proceedings, before
the end of six months beginning with the contract date if earlier. -/
def s106LastDay (knowledge : Date) : Option Date → Date
  | none => lastDayOfDaysBeginningWith 30 knowledge
  | some c => Date.earlier (lastDayOfDaysBeginningWith 30 knowledge)
      (lastDayOfMonthsBeginningWith 6 c)

/-- The last day for filing the claim form under r 54.5, given the day the
grounds to make the claim first arose.

Modelling choice: "not later than 3 months after" is on or before the
corresponding date three months later (`Date.addMonths`, r 2.10 and
*Dodds v Walker*); "not later than six weeks after" is on or before the
42nd day after (six weeks of seven days, r 2.8 clear-day counting; see
`planning_iff_withinDaysAfter`). -/
def lastDay (k : Kind) (groundsArose : Date) : Date :=
  match k with
  | .general => groundsArose.addMonths 3
  | .planning => groundsArose + 42
  | .publicContracts kn => reg92LastDay kn
  | .procurementAct kn c => s106LastDay kn c
  | .transportPSO d => d

/-- r 54.5(4): para (1), and with it the promptness requirement, applies
only in the ordinary case. -/
def Kind.requiresPromptness : Kind → Bool
  | .general => true
  | _ => false

/-- r 54.5 as a time limit in the sense of r 2.11. r 54.5(2) is a rule
providing otherwise, so the parties cannot vary it by agreement. -/
def limit54_5 : TimeLimit :=
  { source := .rule "54.5", rulesProvideOtherwise := true, courtOrderedOtherwise := false }

/-- r 54.5(2): the r 54.5 limits are not variable by agreement. -/
theorem limit54_5_not_variable : limit54_5.variableByAgreement = false := rfl

/-- The effect of a written agreement of the parties on the last day of a
time limit, under r 2.11: the agreed day takes effect only if the limit is
variable by agreement. -/
def afterAgreement (t : TimeLimit) (ruleDay : Date) (agreed : Option Date) : Date :=
  if t.variableByAgreement then agreed.getD ruleDay else ruleDay

/-- An agreement between the parties cannot move the r 54.5 limit, whatever
date it names (r 54.5(2) with r 2.11). -/
theorem agreement_cannot_extend (d : Date) (agreed : Option Date) :
    afterAgreement limit54_5 d agreed = d := rfl

/-- The facts of a claim relevant to r 54.5. -/
structure Claim where
  kind : Kind
  /-- The day the grounds to make the claim first arose. -/
  groundsArose : Date
  /-- The day the claim form was filed. -/
  filedOn : Date
  /-- r 54.5(1)(a): the court's assessment that the claim form was filed
  promptly. Not computable from dates. -/
  filedPromptly : Bool
  /-- r 54.5(3): the last day under another enactment specifying a time
  limit for the claim, if any. -/
  otherEnactmentLastDay : Option Date
  /-- A written agreement of the parties purporting to extend time to this
  day (ineffective: r 54.5(2)). -/
  agreedLastDay : Option Date
  /-- An order of the court under r 3.1(2)(a) extending time to this day. -/
  courtExtendedTo : Option Date
  /-- r 2.8(5): whether the court office is open on a given day. -/
  officeOpen : Date → Bool

namespace Claim

/-- The r 54.5 last day, after any (ineffective) agreement. -/
def ruleDay (c : Claim) : Date :=
  afterAgreement limit54_5 (lastDay c.kind c.groundsArose) c.agreedLastDay

/-- r 54.5(3): another enactment's limit displaces the rule when it is
shorter, i.e. ends before the r 54.5 last day.

Modelling choice: "a shorter time limit" is compared with the r 54.5 limit
that would otherwise apply (3 months, 6 weeks, etc.); promptness is not
weighed in the comparison. Where the rule is displaced, filing in time
under the enactment is what counts. -/
def displacingEnactment (c : Claim) : Option Date :=
  match c.otherEnactmentLastDay with
  | some e => if e.num < c.ruleDay.num then some e else none
  | none => none

/-- The effective last day for filing.

Modelling choice: r 54.5 does not exclude the court's general power under
r 3.1(2)(a) to extend time; an extension order is recorded as the new last
day and is taken to replace the whole r 54.5(1) requirement (promptness
included). An extension cannot override a shorter enactment's limit, which is
not a time "specified by a rule". -/
def deadline (c : Claim) : Date :=
  match c.displacingEnactment with
  | some e => e
  | none => c.courtExtendedTo.getD c.ruleDay

/-- Whether promptness is required: only where r 54.5(1) applies, i.e. in
the ordinary case, with no displacing enactment and no extension order. -/
def promptnessRequired (c : Claim) : Bool :=
  c.kind.requiresPromptness && c.displacingEnactment.isNone && c.courtExtendedTo.isNone

/-- r 54.5 (with r 2.8(5)): the claim form was filed in time. -/
abbrev inTime (c : Claim) : Prop :=
  inTimeAtCourtOffice c.officeOpen c.deadline c.filedOn ∧
    (c.promptnessRequired = true → c.filedPromptly = true)

/-- The case of the headline theorems: no shorter enactment and no court
extension. -/
abbrev ordinary (c : Claim) : Prop :=
  c.otherEnactmentLastDay = none ∧ c.courtExtendedTo = none

theorem deadline_ordinary (c : Claim) (h : c.ordinary) :
    c.deadline = lastDay c.kind c.groundsArose := by
  obtain ⟨h1, h2⟩ := h
  simp [deadline, displacingEnactment, h1, h2, ruleDay, agreement_cannot_extend]

/-- The ordinary deadline in a general case is three calendar months after
the grounds arose, whatever the parties have agreed. -/
theorem deadline_general (c : Claim) (h : c.ordinary) (hk : c.kind = .general) :
    c.deadline = c.groundsArose.addMonths 3 := by
  rw [deadline_ordinary c h, hk]; rfl

end Claim

/-- If the court office was open on some day `o` from the deadline onwards
and before the act, the act was not in time under r 2.8(5). -/
theorem not_inTimeAtCourtOffice (isOpen : Date → Bool) (deadline d o : Date)
    (h1 : deadline.num ≤ o.num) (h2 : o.num < d.num) (ho : isOpen o = true) :
    ¬ inTimeAtCourtOffice isOpen deadline d := by
  rintro (h | ⟨hc, -, -, hall⟩)
  · omega
  · by_cases he : o.num = deadline.num
    · have : o = deadline := by cases o; cases deadline; simp_all
      rw [this, hc] at ho; cases ho
    · have hk := hall (o.num - deadline.num - 1) (by omega)
      have : deadline + (o.num - deadline.num - 1 + 1) = o := by
        cases o; cases deadline
        show Date.mk _ = Date.mk _
        congr 1; simp only at *; omega
      rw [this, ho] at hk; cases hk

/-- If the act is done on or before the deadline it is in time under
r 2.8(5) (which never shortens time). -/
theorem inTimeAtCourtOffice_of_le (isOpen : Date → Bool) (deadline d : Date)
    (h : d.num ≤ deadline.num) : inTimeAtCourtOffice isOpen deadline d := Or.inl h

/-! ### Headline theorems on r 54.5 -/

/-- **A claim filed after the 3 months is out of time, however promptly the
claimant acted** (r 54.5(1)(b)) — and whatever the parties agreed
(r 54.5(2)) — unless the court extends time or the court office was closed
from the last day until filing (r 2.8(5)). -/
theorem late_whatever_promptness (c : Claim) (h : c.ordinary) (hk : c.kind = .general)
    (hlate : (c.groundsArose.addMonths 3).num < c.filedOn.num)
    (hopen : c.officeOpen (c.groundsArose.addMonths 3) = true) : ¬ c.inTime := by
  rintro ⟨ht, -⟩
  rw [Claim.deadline_general c h hk] at ht
  exact not_inTimeAtCourtOffice _ _ _ _ (Nat.le_refl _) hlate hopen ht

/-- The same, stated for every promptness and every agreement at once. -/
theorem late_whatever_promptness_or_agreement (c : Claim) (h : c.ordinary)
    (hk : c.kind = .general) (hlate : (c.groundsArose.addMonths 3).num < c.filedOn.num)
    (hopen : c.officeOpen (c.groundsArose.addMonths 3) = true) (p : Bool) (a : Option Date) :
    ¬ ({ c with filedPromptly := p, agreedLastDay := a } : Claim).inTime :=
  late_whatever_promptness { c with filedPromptly := p, agreedLastDay := a } h hk hlate hopen

/-- **Promptness is an extra requirement**: in the ordinary case a claim not
filed promptly is out of time even if filed well within 3 months
(r 54.5(1)(a)). -/
theorem not_prompt_out_of_time (c : Claim) (h : c.ordinary) (hk : c.kind = .general)
    (hp : c.filedPromptly = false) : ¬ c.inTime := by
  rintro ⟨-, h'⟩
  obtain ⟨h1, h2⟩ := h
  have : c.promptnessRequired = true := by
    simp [Claim.promptnessRequired, Claim.displacingEnactment, h1, h2, hk, Kind.requiresPromptness]
  rw [h' this] at hp; cases hp

/-- Filing promptly and within 3 months is in time (r 54.5(1)). -/
theorem prompt_within_three_months (c : Claim) (h : c.ordinary) (hk : c.kind = .general)
    (hp : c.filedPromptly = true) (hd : c.filedOn.num ≤ (c.groundsArose.addMonths 3).num) :
    c.inTime :=
  ⟨by rw [Claim.deadline_general c h hk]; exact Or.inl hd, fun _ => hp⟩

/-- In the ordinary general case, `inTime` is exactly: promptly, and on or
before the 3-month date (r 2.8(5) aside, i.e. if the office is open then). -/
theorem general_inTime_iff (c : Claim) (h : c.ordinary) (hk : c.kind = .general)
    (hopen : c.officeOpen (c.groundsArose.addMonths 3) = true) :
    c.inTime ↔ c.filedPromptly = true ∧ c.filedOn.num ≤ (c.groundsArose.addMonths 3).num := by
  constructor
  · intro hi
    refine ⟨Decidable.byContradiction fun hp => not_prompt_out_of_time c h hk (by simpa using hp) hi,
      Decidable.byContradiction fun hl =>
        late_whatever_promptness c h hk (by omega) hopen hi⟩
  · rintro ⟨hp, hd⟩; exact prompt_within_three_months c h hk hp hd

/-- **r 54.5(2)**: whether a claim is in time never depends on any agreement
between the parties. -/
theorem inTime_independent_of_agreement (c : Claim) (a : Option Date) :
    c.inTime ↔ ({ c with agreedLastDay := a } : Claim).inTime :=
  Iff.rfl

/-- **r 54.5(4)–(5)**: in a planning case promptness is not required: filing
within six weeks is enough, however slow the claimant was. -/
theorem planning_no_promptness (c : Claim) (h : c.ordinary) (hk : c.kind = .planning)
    (hd : c.filedOn.num ≤ c.groundsArose.num + 42) : c.inTime := by
  refine ⟨?_, ?_⟩
  · rw [Claim.deadline_ordinary c h, hk]; exact Or.inl hd
  · intro hp; simp [Claim.promptnessRequired, hk, Kind.requiresPromptness] at hp

/-- A planning claim filed after the six weeks is out of time if the office
was open on the last day. -/
theorem planning_late (c : Claim) (h : c.ordinary) (hk : c.kind = .planning)
    (hlate : c.groundsArose.num + 42 < c.filedOn.num)
    (hopen : c.officeOpen (c.groundsArose + 42) = true) : ¬ c.inTime := by
  rintro ⟨ht, -⟩
  rw [Claim.deadline_ordinary c h, hk] at ht
  exact not_inTimeAtCourtOffice _ _ _ _ (Nat.le_refl _) hlate hopen ht

/-- The planning limit is the r 2.8 "within 42 days after" limit. -/
theorem planning_iff_withinDaysAfter (cal : Calendar) (g d : Date) (hg : g.num ≤ d.num) :
    d.num ≤ (lastDay .planning g).num ↔ withinDaysAfter cal 42 g d := by
  rw [withinDaysAfter_long cal (by decide)]
  show d.num ≤ g.num + 42 ↔ _
  omega

/-- **r 54.5(3)**: where another enactment fixes a shorter limit, a claim
filed after that limit is out of time even though within 3 months and
prompt (if the office was open on the enactment's last day). -/
theorem shorter_enactment_governs (c : Claim) (e : Date) (he : c.otherEnactmentLastDay = some e)
    (hs : e.num < c.ruleDay.num) (hlate : e.num < c.filedOn.num) (hopen : c.officeOpen e = true) :
    ¬ c.inTime := by
  have hd : c.deadline = e := by simp [Claim.deadline, Claim.displacingEnactment, he, hs]
  rintro ⟨ht, -⟩
  rw [hd] at ht
  exact not_inTimeAtCourtOffice _ _ _ _ (Nat.le_refl _) hlate hopen ht

/-- r 54.5(6): the PCR 2015 limit is 30 days counting the day of knowledge,
i.e. the 29th day after it. -/
theorem reg92_lastDay (k : Date) : (reg92LastDay k).num = k.num + 29 := rfl

/-- r 54.5(6A): the Procurement Act limit is never later than 30 days
counting the day of knowledge. -/
theorem s106_le_30_days (k : Date) (c : Option Date) : (s106LastDay k c).num ≤ k.num + 29 := by
  cases c with
  | none => exact Nat.le_refl _
  | some c => exact Date.earlier_le_left _ _

/-! ## r 54.6: claim form -/

/-- r 54.6(1): what the claim form must state beyond r 8.2, and r 54.6(2)
(documents required by PD 54A, as one flag).

[QA r54-6-1-note] The note after r 54.6(1)(d) reads "(Rules 46.24 to 46.27
make provision about costs in Aarhus Convention claims.)". Section IX of
Part 46 runs from r 46.24 to r 46.28; the note leaves out r 46.28 (challenge
to Aarhus status and the costs of deciding it), while r 25.9(6) and
r 46.25(1)–(3) give the full range (`aarhus_note_omits_46_28`). S.I. 2023/572,
r 18 substituted "46.24 to 46.27" for "45.41 to 45.44", a range that had
already omitted r 45.45 since 2017. Notes are not otherwise modelled. -/
structure ClaimFormContents where
  /-- r 8.2 contents. -/
  part8Contents : Bool
  /-- (a) name and address of any person the claimant considers an
  interested party. -/
  interestedParties : Bool
  /-- (b) that the claimant is requesting permission to proceed.
  [QA r54-6-1-b] The "and" after (b) was omitted when (d) was added
  (S.I. 2013/262, annotation F38); justice.gov.uk still prints "(b) that he is
  requesting permission to proceed with a claim for judicial review; and". -/
  requestsPermission : Bool
  /-- (c) any remedy (including any interim remedy) claimed. -/
  remedies : Bool
  /-- (d) the claimant contends the claim is an Aarhus Convention claim. -/
  aarhusClaim : Bool
  /-- (d) the grounds for that contention are stated. -/
  aarhusGrounds : Bool
  /-- (2) accompanied by the PD 54A documents. -/
  pd54ADocuments : Bool
  deriving DecidableEq, Repr

/-- r 54.6: the claim form is complete. Para (1)(d) applies "where
appropriate", read as: where the claimant contends that the claim is an
Aarhus Convention claim. -/
abbrev ClaimFormContents.complete (c : ClaimFormContents) : Prop :=
  c.part8Contents = true ∧ c.interestedParties = true ∧ c.requestsPermission = true ∧
    c.remedies = true ∧ (c.aarhusClaim = true → c.aarhusGrounds = true) ∧ c.pd54ADocuments = true

/-- The rules named in the note after r 54.6(1)(d) ("Rules 46.24 to
46.27"). -/
def aarhusNoteRules : List String := ["46.24", "46.25", "46.26", "46.27"]

/-- The rules of Part 46 Section IX (Aarhus Convention claims). -/
def part46SectionIXRules : List String := ["46.24", "46.25", "46.26", "46.27", "46.28"]

/-- **Note to r 54.6(1)** [QA r54-6-1-note]: the range leaves out r 46.28,
which is in Section IX of Part 46. -/
theorem aarhus_note_omits_46_28 :
    "46.28" ∈ part46SectionIXRules ∧ "46.28" ∉ aarhusNoteRules := by decide

/-! ## r 54.7: service of the claim form -/

/-- Service of the claim form (r 54.7). -/
structure ClaimService where
  issued : Date
  /-- (a) service on the defendant. -/
  onDefendant : Option Date
  /-- (b) service on each person the claimant considers an interested party. -/
  onInterestedParties : List (Option Date)
  /-- (b) the court has directed otherwise. -/
  courtDirectedOtherwise : Bool

/-- r 54.7: the defendant, and (unless the court otherwise directs) every
interested party, must be served within 7 days after the date of issue. -/
abbrev ClaimService.complies (cal : Calendar) (s : ClaimService) : Prop :=
  doneWithin cal 7 s.issued s.onDefendant ∧
    (s.courtDirectedOtherwise = false → ∀ ip ∈ s.onInterestedParties, doneWithin cal 7 s.issued ip)

theorem doneWithin_7_iff (cal : Calendar) (start d : Date) :
    doneWithin cal 7 start (some d) ↔ start.num ≤ d.num ∧ d.num ≤ start.num + 7 :=
  withinDaysAfter_long cal (by decide) start d

/-- Without a direction, failing to serve an interested party at all is a
breach of r 54.7, however promptly the defendant was served. -/
theorem unserved_interested_party (cal : Calendar) (s : ClaimService)
    (hd : s.courtDirectedOtherwise = false) (hip : none ∈ s.onInterestedParties) :
    ¬ s.complies cal := by
  rintro ⟨-, h⟩
  exact h hd none hip

/-! ## r 54.7A: judicial review of Upper Tribunal permission refusals -/

/-- r 54.7A(1)(a)–(c): the only questions on which judicial review lies where
the Upper Tribunal has refused permission to appeal from the First-tier
Tribunal. -/
inductive CartQuestion
  /-- (a) whether the application for permission to appeal was validly made. -/
  | validlyMade
  /-- (b) whether the Upper Tribunal was properly constituted. -/
  | properlyConstituted
  /-- (c) bad faith, or a procedural defect amounting to a fundamental breach
  of natural justice. -/
  | badFaithOrFundamentalBreach
  /-- Any other question (e.g. an error of law in the First-tier decision). -/
  | other
  deriving DecidableEq, Repr

/-- An application for judicial review of the Upper Tribunal's refusal of
permission, or relating to the First-tier Tribunal's decision. -/
structure CartApplication where
  /-- The Upper Tribunal refused permission to appeal against a First-tier
  Tribunal decision. -/
  utRefusedPermission : Bool
  question : CartQuestion
  /-- Date on which notice of the Upper Tribunal's decision was sent to the
  applicant. -/
  noticeSent : Date
  /-- Date the claim form and supporting documents were filed. -/
  filedOn : Date
  deriving DecidableEq, Repr

/-- r 54.7A(1): such an application may be made only on the listed
questions. -/
abbrev CartApplication.mayBeMade (a : CartApplication) : Prop :=
  a.utRefusedPermission = false ∨ a.question ≠ .other

/-- r 54.7A(2): the claim form and supporting documents must be filed no
later than 16 days after notice of the decision was sent. -/
abbrev CartApplication.filedInTime (cal : Calendar) (a : CartApplication) : Prop :=
  withinDaysAfter cal 16 a.noticeSent a.filedOn

theorem CartApplication.filedInTime_iff (cal : Calendar) (a : CartApplication) :
    a.filedInTime cal ↔ a.noticeSent.num ≤ a.filedOn.num ∧ a.filedOn.num ≤ a.noticeSent.num + 16 :=
  withinDaysAfter_long cal (by decide) _ _

/-- After a refusal of permission by the Upper Tribunal, a judicial review
challenging the merits (any question outside r 54.7A(1)(a)–(c)) cannot be
brought, however quickly it is filed. -/
theorem cart_merits_barred (a : CartApplication) (hr : a.utRefusedPermission = true)
    (hq : a.question = .other) : ¬ a.mayBeMade := by
  rintro (h | h)
  · rw [hr] at h; cases h
  · exact h hq

/-! ## Dated examples (England and Wales calendar)

Modelling choice: in the examples the Administrative Court office is taken to
be open on business days in the sense of r 6.2 (`Calendar.isBusinessDay`). -/

section Examples

private abbrev ew : Calendar := Calendar.englandWales
private abbrev ymd := Date.ofYMD
private def openEW : Date → Bool := ew.isBusinessDay

/-- A general claim with the given dates and promptness. -/
private def gen (g f : Date) (p : Bool) : Claim :=
  { kind := .general, groundsArose := g, filedOn := f, filedPromptly := p,
    otherEnactmentLastDay := none, agreedLastDay := none, courtExtendedTo := none,
    officeOpen := openEW }

/-- Grounds arising on 31 March 2026: the 3 months end on 30 June 2026
(corresponding date rule; June has no 31st). -/
example : lastDay .general (ymd 2026 3 31) = ymd 2026 6 30 := by decide

/-- A leap-year month end: for grounds arising on 29 November 2023, the
3 months end on 29 February 2024. -/
example : lastDay .general (ymd 2023 11 29) = ymd 2024 2 29 := by decide

/-- For grounds arising on 31 August 2026, the 3 months end on 30 November
2026 (a Monday). -/
example : lastDay .general (ymd 2026 8 31) = ymd 2026 11 30 := by decide
example : (gen (ymd 2026 8 31) (ymd 2026 11 30) true).inTime := by decide
example : ¬ (gen (ymd 2026 8 31) (ymd 2026 12 1) true).inTime := by decide

/-- Grounds arising on 30 November 2025: the 3 months end on Saturday
28 February 2026. The office being closed, r 2.8(5) lets a claimant who has
acted promptly file on Monday 2 March 2026, but not on Tuesday 3 March. -/
example : lastDay .general (ymd 2025 11 30) = ymd 2026 2 28 := by decide
example : (ymd 2026 2 28).weekday = .saturday := by decide
example : (gen (ymd 2025 11 30) (ymd 2026 3 2) true).inTime := by decide
example : ¬ (gen (ymd 2025 11 30) (ymd 2026 3 3) true).inTime := by decide

/-- Grounds arising on 25 September 2026: the 3 months end on Christmas Day
2026 (a Friday). The office is next open on Tuesday 29 December 2026
(Saturday, Sunday, then the Boxing Day substitute bank holiday on Monday
28 December). -/
example : lastDay .general (ymd 2026 9 25) = ymd 2026 12 25 := by decide
example : (gen (ymd 2026 9 25) (ymd 2026 12 29) true).inTime := by decide
example : ¬ (gen (ymd 2026 9 25) (ymd 2026 12 30) true).inTime := by decide

/-- A claim filed a week after the grounds arose, but not promptly, is out
of time. -/
example : ¬ (gen (ymd 2026 8 31) (ymd 2026 9 7) false).inTime := by decide

/-- An agreement purporting to extend time to 31 January 2027 changes
nothing (r 54.5(2)). -/
example : ¬ ({ gen (ymd 2026 8 31) (ymd 2027 1 15) true with
    agreedLastDay := some (ymd 2027 1 31) } : Claim).inTime := by decide

/-- A court extension under r 3.1(2)(a) to 31 January 2027 does change it. -/
example : ({ gen (ymd 2026 8 31) (ymd 2027 1 15) false with
    courtExtendedTo := some (ymd 2027 1 31) } : Claim).inTime := by decide

/-- Planning: for a decision of 31 December 2025, the six weeks end on
Wednesday 11 February 2026. Filing then is in time even if not "prompt". -/
example : lastDay .planning (ymd 2025 12 31) = ymd 2026 2 11 := by decide
example : ({ gen (ymd 2025 12 31) (ymd 2026 2 11) false with kind := .planning } :
    Claim).inTime := by decide
example : ¬ ({ gen (ymd 2025 12 31) (ymd 2026 2 12) true with kind := .planning } :
    Claim).inTime := by decide

/-- Public contracts (reg 92(2) PCR 2015): knowledge on 1 February 2024
(a leap year); the 30 days beginning with that day end on 1 March 2024. -/
example : reg92LastDay (ymd 2024 2 1) = ymd 2024 3 1 := by decide

/-- Procurement Act 2023 set-aside proceedings: knowledge on 1 June 2026,
contract entered into on 1 January 2026. Six months beginning with 1 January
end on 30 June; 30 days beginning with 1 June also end on 30 June. -/
example : s106LastDay (ymd 2026 6 1) (some (ymd 2026 1 1)) = ymd 2026 6 30 := by decide

/-- ... and with knowledge on 15 June 2026 the six-month long-stop (30 June)
ends before the 30 days (14 July). -/
example : s106LastDay (ymd 2026 6 15) (some (ymd 2026 1 1)) = ymd 2026 6 30 := by decide
example : s106LastDay (ymd 2026 6 15) none = ymd 2026 7 14 := by decide

/-- r 54.7: a claim issued on Thursday 10 December 2026 must be served by
Thursday 17 December 2026. -/
example : doneWithin ew 7 (ymd 2026 12 10) (some (ymd 2026 12 17)) := by decide
example : ¬ doneWithin ew 7 (ymd 2026 12 10) (some (ymd 2026 12 18)) := by decide

/-- r 54.7A(2): where notice of the Upper Tribunal's refusal is sent on
1 December 2026, the claim form must be filed by 17 December 2026. -/
example : withinDaysAfter ew 16 (ymd 2026 12 1) (ymd 2026 12 17) := by decide
example : ¬ withinDaysAfter ew 16 (ymd 2026 12 1) (ymd 2026 12 18) := by decide

end Examples

end Part54
end CPR
