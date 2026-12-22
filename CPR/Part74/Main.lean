import CPR.Part02.Time
import CPR.Part02.Interpretation
import CPR.Part25.PaymentsAndSecurity

/-!
# CPR Part 74: Enforcement of Judgments in Different Jurisdictions

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/74> (stated to be up to
date to 14 December 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part74>
(page "Updated: Wednesday, 14 April 2021"). Where they differ the legislation.gov.uk text is
modelled; the differences are listed at the end of this docstring.

The Sections in force are I (foreign judgments registered in England and Wales,
rr 74.2–74.11), II (High Court and County Court judgments for enforcement
abroad, rr 74.12–74.13), III (UK judgments in other parts of the UK,
rr 74.14–74.18), VI (protection measures, rr 74.34–74.50). Sections IV
(European Community judgments, rr 74.19–74.26) and V (European Enforcement
Orders, rr 74.27–74.33) were omitted from 31 December 2020 by S.I. 2019/521
(EU exit), as were rr 74.3A, 74.4A, 74.7A–74.7C, 74.11A and parts of other
rules (the Judgments Regulation and Lugano Convention machinery). r 74.8
(appeals) was omitted by S.I. 2024/595, which also added the 2019 Hague
Convention (s 4C of the 1982 Act).

| Rule | Subject | Status |
|---|---|---|
| r 74.1 | Scope; the Acts and Conventions | formalised ((4), (4A), (4B)(a), (5)(d)–(f) omitted by S.I. 2019/521) |
| r 74.2 | Interpretation: "judgment", "writ of execution", "writ of control" | formalised |
| r 74.3 | Applications for registration: the four regimes; High Court; without notice | formalised |
| r 74.4 | Evidence in support, by regime | formalised |
| r 74.5 | Security for costs (Part 25 Section VI as modified) | formalised, reusing `Part25.mayOrderSecurity` |
| r 74.6 | Registration orders: service; contents | formalised |
| r 74.7 | Set-aside applications: period in the order; extension only if sought in time | formalised |
| r 74.8 | Appeals | omitted (S.I. 2024/595 r 4(8)) |
| r 74.9 | Enforcement: no steps before the set-aside period ends or while an application is pending; evidence of service | formalised |
| r 74.10 | Recognition under the Hague Conventions | formalised |
| r 74.11 | Court settlements under the Hague Conventions | structural |
| rr 74.12–74.13 | Certified copies for enforcement abroad; evidence | formalised |
| r 74.14 | Money / non-money provisions | formalised |
| r 74.15 | Registration of money provisions: certificate filed within six months of issue | formalised |
| r 74.16 | Registration of non-money provisions: certificate not more than six months old | formalised |
| rr 74.17–74.18 | Certificates and certified copies for enforcement elsewhere in the UK | formalised |
| rr 74.19–74.33 | Sections IV and V | omitted (S.I. 2019/521) |
| r 74.34 | Section VI interpretation | formalised ((a), (b), (d), (f) omitted) |
| r 74.35 | Section VI applications under Part 23 | structural |
| rr 74.36–74.45 | Outgoing protection measures | omitted (S.I. 2019/521) |
| r 74.46 | Adjustment under Article 11 | formalised |
| r 74.47 | Notifying the adjustment | formalised |
| r 74.48 | Part 81 applies to breach of an incoming measure | structural |
| r 74.49 | Refusal of recognition or enforcement under Article 13 | formalised |
| r 74.50 | Article 14 certificates from other Member States | formalised |

Counts (one per rule number, 50 rule numbers): 21 formalised, 0 partial,
3 structural (74.11, 74.35, 74.48), 26 omitted (74.8, 74.19–74.33,
74.36–74.45). The omitted lettered rules 74.3A, 74.4A, 74.7A–C and 74.11A
are not counted.

## Time limits that are not in the rules

The rules contain no limitation period for registration. The time limits
come from the Acts and are modelled as statutory context (the
legislation.gov.uk text as at 14 December 2026):

* 1933 Act s 2(1): within six years after the date of the judgment or, where
  there has been an appeal, of the last judgment in the appeal proceedings;
  no power to extend; no registration if the judgment has been wholly
  satisfied or could not be enforced by execution in the original country.
* 1920 Act s 9(1): within twelve months after the date of the judgment "or
  such longer period as may be allowed by the court".

The period for applying to set aside (r 74.6(3)(d), r 74.7(1)) is fixed by
the registration order itself and is a parameter here.

## Differences between justice.gov.uk and legislation.gov.uk

* r 74.1(4B)(a) [QA r74-1-4b-a] ("the certification in England and Wales of
  outgoing protection measures; and") is still printed on justice.gov.uk;
  legislation.gov.uk shows it omitted from 31 December 2020 (S.I. 2019/521
  reg 15(3)(b)(i)). Modelled as omitted (`Section`).
* r 74.13(1)(d) [QA r74-13-1-d]: justice.gov.uk reads "the applicant was an
  assisted person or an LSC funded client, as defined in rule 43.2(1)(h) and
  (i)"; legislation.gov.uk reads "the applicant was [a person to whom legal
  aid, as defined in rule 44.1, was provided]" (S.I. 2013/534, from 1 April
  2013). The legislation.gov.uk wording is modelled (`OutgoingEvidence`).
* r 74.3(1) [QA r74-3-1]: justice.gov.uk puts (d) ("section 4C of the 1982
  Act") after the closing words "for the registration of foreign judgments
  for enforcement in England and Wales" and drops the "and" after (c).
  legislation.gov.uk has the closing words after (d), as S.I. 2024/595 r 4(3)
  requires, so they govern all four heads; modelled that way (`Regime`).
* r 74.5(1): "section VI" (justice.gov.uk) / "Section VI" (legislation.gov.uk,
  S.I. 2025/106). No difference in substance [QA b3-part74].
* The S.I. 2024/595 amendments (2019 Hague Convention; omission of r 74.8)
  appear on both pages although the justice.gov.uk page is dated 14 April
  2021 [QA b3-part74].

## Points in the official text

* Footnotes [QA part74-footnotes]: none of the four legislation.gov.uk
  footnotes to r 74.1(5)(a)–(c) and r 74.4(3)(b) matches its marker. The
  markers follow "Administration of Justice Act 1920", "Foreign Judgments
  (Reciprocal Enforcement) Act 1933", "Civil Jurisdiction and Judgments Act
  1982" and "Protection of Trading Interests Act 1980"; the footnotes printed
  are "1978 c. 33.", "1981 c. 54. Section 35A was inserted …", "1984 c. 28.
  Section 69 was amended …" and "1980 c. 58.". justice.gov.uk prints the
  correct footnotes.
* r 74.2(1)(f) [QA r74-2-1-f]: "any further writ in favour of any such writs"
  (`Writ.inAid`).
* r 74.5(1)(b) [QA r74-5-1-b]: the S.I. 2024/595 instruction is the wrong way
  round (`mayOrderSecurity`).
* r 74.16(4) [QA r74-16-4]: still compares Schedule 7 registrations with
  registration under s 4 of the 1982 Act (`rulesAppliedToSchedule7`).
* r 74.50(1), (3), (4) [QA r74-50-1-3-4]: "Article 14 certificate" is used
  but no longer defined (`VIApplication.article14`,
  `Article14Application.valid`, `article14Certificate_undefined`).
* Contents entry for r 74.8 [QA part74-contents-r74-8]: both sites still
  list "Appeals | Rule 74.8". S.I. 2024/595 r 4(8) omitted r 74.8, and r 4(1)
  of that instrument amended only the contents entry for r 74.7
  (`omittedRules`).
* r 74.11 heading [QA r74-11-heading]: the heading and the contents entry
  read "Authentic instruments and court settlements"; the rule applies only
  to court settlements under the two Hague Conventions (`settlementArticle`).
* r 74.47(2) [QA r74-47-2]: "a country outside the European Union" now
  includes the United Kingdom, so paragraph (2), read literally, leaves
  paragraph (1) with nothing to apply to (`article11Method`).
-/

namespace CPR
namespace Part74

open Date Calendar Part02

/-! ## r 74.1: scope -/

/-- r 74.1(1)–(4B): the live Sections of this Part. r 74.1(4B)(a) (outgoing
protection measures) is omitted; justice.gov.uk still prints it
[QA r74-1-4b-a]. -/
inductive Section
  | I
  | II
  | III
  | VI
  deriving DecidableEq, Repr

/-- What each live Section governs. -/
def Section.governs : Section → String
  | .I => "enforcement in England and Wales of judgments of foreign courts"
  | .II => "enforcement in foreign countries of judgments of the High Court and the County Court"
  | .III => "enforcement of United Kingdom judgments in other parts of the United Kingdom"
  | .VI => "enforcement in England and Wales of certified protection measures from EU Member States other than Denmark"

/-- The day from which Sections IV and V (and the EU-derived parts of
Section I and VI) ceased to have effect (S.I. 2019/521). -/
def euExit : Date := ofYMD 2020 12 31

/-! ## r 74.2: interpretation -/

/-- r 74.2(1)(c): the forms a foreign "judgment" may take, whatever it is called. -/
inductive JudgmentForm
  | decree
  | order
  | decision
  | writOfExecution
  | writOfControl
  /-- The determination of costs by an officer of the court. -/
  | costsDetermination
  /-- Anything else given by a foreign court or tribunal. -/
  | other
  deriving DecidableEq, Repr

/-- r 74.2(1)(c): every form listed is a "judgment" (subject to any other
enactment); the list is inclusive. -/
def JudgmentForm.isJudgment (_ : JudgmentForm) : Bool := true

/-- r 74.2(1)(f): kinds of writ. -/
inductive Writ
  | possession
  | delivery
  | sequestration
  | fieriFaciasDeBonisEcclesiasticis
  /-- A further writ in aid of one of the above. [QA r74-2-1-f] The official
  text of r 74.2(1)(f) says "and any further writ in favour of any such
  writs", in S.I. 2014/407 as made. The same S.I. inserted definitions of
  "writ of execution" in r 83.1(2)(l) and r 85.2(1)(s), which both say "any
  further writ in aid of any such writs"; a writ in aid is the term of art. Modelling
  choice: read as "in aid of". -/
  | inAid
  | control
  deriving DecidableEq, Repr

/-- r 74.2(1)(f): a "writ of execution" includes the listed writs and writs
in aid, but not a writ of control. -/
def Writ.isWritOfExecution : Writ → Bool
  | .control => false
  | _ => true

theorem writOfControl_not_execution : Writ.control.isWritOfExecution = false := rfl

/-! ## r 74.3: applications for registration -/

/-- r 74.3(1): the four statutory regimes for registering a foreign judgment.
The closing words "for the registration of foreign judgments for enforcement
in England and Wales" follow (d) and govern all four; justice.gov.uk prints
them before (d) [QA r74-3-1]. -/
inductive Regime
  /-- s 9 of the Administration of Justice Act 1920 (Part II). -/
  | act1920
  /-- s 2 of the Foreign Judgments (Reciprocal Enforcement) Act 1933 (Part I). -/
  | act1933
  /-- s 4B of the Civil Jurisdiction and Judgments Act 1982: the 2005 Hague
  Convention on Choice of Court Agreements. -/
  | hague2005
  /-- s 4C of the 1982 Act: the 2019 Hague Judgments Convention. -/
  | hague2019
  deriving DecidableEq, Repr

/-- Whether the regime is under the 1982 Act (rr 74.4(5), 74.5(2)). -/
def Regime.under1982 : Regime → Bool
  | .hague2005 | .hague2019 => true
  | _ => false

/-- r 74.3(2): applications must be made to the High Court, and may be made
without notice. -/
abbrev properCourt (c : Court) : Prop := c = .highCourt

def withoutNoticePermitted : Bool := true

/-- The date on which the S.I. 2024/595 amendments (2019 Hague Convention)
came into force, which is the day the 2019 Convention entered into force
for the United Kingdom (S.I. 2024/595 r 1(1)).

legislation.gov.uk does not state the date. 1 July 2025 follows from the
Convention's entry-into-force rule (Art 28(2)(a): the first day of the month
after twelve months from the UK's ratification of 27 June 2024), and is the
UK entry-into-force date shown in the HCCH status table (as at
14 Dec 2026: <https://www.hcch.net/en/instruments/conventions/status-table/?cid=137>).
Applications under s 4B made
before this day continue under the old text (S.I. 2024/595 r 2). -/
def hague2019From : Date := ofYMD 2025 7 1

/-- An application under s 4C (2019 Convention) can only be made from the
day the Convention entered into force for the UK. -/
abbrev Regime.available (r : Regime) (d : Date) : Prop :=
  r ≠ .hague2019 ∨ hague2019From ≤ d

/-! ## r 74.4: evidence in support -/

/-- The evidence filed with an application for registration. -/
structure Evidence where
  /-- (1)(a) the judgment or an authenticated copy. -/
  judgmentCopy : Bool
  /-- (1)(b) the judgment is in English. -/
  inEnglish : Bool
  /-- (1)(b)(i)–(ii) a certified or verified translation. -/
  translation : Bool
  /-- (2)(a)–(c) creditor's name and address for service; debtor's name and
  address if known; grounds of entitlement to enforce. -/
  partiesAndGrounds : Bool
  /-- (2)(d) the judgment is a money judgment. -/
  moneyJudgment : Bool
  /-- (2)(d) the amount unsatisfied. -/
  amountUnsatisfied : Bool
  /-- (2)(e) interest is recoverable under the law of the State of origin. -/
  interestRecoverable : Bool
  /-- (2)(e)(i)–(ii) the interest accrued, or rate and dates. -/
  interestParticulars : Bool
  /-- (3)(a) / (4)(c): the judgment is not barred from registration (s 9 of
  the 1920 Act; s 4 of the 1933 Act). -/
  notBarredUnderAct : Bool
  /-- (3)(b) / (4)(d): s 5 of the Protection of Trading Interests Act 1980
  does not apply. -/
  notPTIA : Bool
  /-- (4)(b): enforceable by execution in the State of origin. -/
  enforceableByExecution : Bool
  /-- (4)(e): the judgment has provisions not all of which can be registered. -/
  mixedProvisions : Bool
  /-- (4)(e): the provisions to be registered are set out. -/
  provisionsSetOut : Bool
  /-- (4)(f): further evidence required by the Order in Council supplied. -/
  orderInCouncilEvidence : Bool
  /-- (5)(a): enforceable on the debtor and served, under the law of origin. -/
  enforceableAndServed : Bool
  /-- (5)(b): the judgment is a default judgment. -/
  defaultJudgment : Bool
  /-- (5)(b): service of the document instituting proceedings. -/
  institutingDocumentServed : Bool
  /-- (5)(c): the creditor has legal aid in the State of origin. -/
  legalAidAbroad : Bool
  /-- (5)(c): the document showing it. -/
  legalAidDocument : Bool
  /-- (6)(a) / (7)(a): confirmation of Art 8(3) (2005) or Art 4(3) (2019). -/
  conventionCondition : Bool
  /-- (7)(a)(ii): at least one condition in Art 5 or 6 of the 2019 Convention. -/
  article5or6 : Bool
  /-- (6)(a)(ii) / (7)(a)(iii): otherwise meets the Convention's requirements. -/
  meetsConvention : Bool
  /-- (6)(b) / (7)(b): evidence under Art 13 (2005) or Art 12 (2019). -/
  conventionDocuments : Bool
  deriving DecidableEq, Repr

/-- r 74.4(1)–(2): the requirements common to every regime. -/
abbrev Evidence.common (e : Evidence) : Prop :=
  e.judgmentCopy = true ∧ (e.inEnglish = false → e.translation = true) ∧
    e.partiesAndGrounds = true ∧
    (e.moneyJudgment = true → e.amountUnsatisfied = true) ∧
    (e.interestRecoverable = true → e.interestParticulars = true)

/-- r 74.4(5), as limited by r 74.10(2) for a recognition-only application. -/
abbrev Evidence.act1982 (e : Evidence) (recognitionOnly : Bool) : Prop :=
  (recognitionOnly = false → e.enforceableAndServed = true) ∧
    (e.defaultJudgment = true → e.institutingDocumentServed = true) ∧
    (recognitionOnly = false → e.legalAidAbroad = true → e.legalAidDocument = true)

/-- r 74.4(3)–(7): the regime-specific requirements. -/
abbrev Evidence.specific (e : Evidence) (recognitionOnly : Bool) : Regime → Prop
  | .act1920 => e.notBarredUnderAct = true ∧ e.notPTIA = true
  | .act1933 =>
    e.moneyJudgment = true ∧ e.enforceableByExecution = true ∧ e.notBarredUnderAct = true ∧
      e.notPTIA = true ∧ (e.mixedProvisions = true → e.provisionsSetOut = true) ∧
      e.orderInCouncilEvidence = true
  | .hague2005 =>
    e.act1982 recognitionOnly ∧ e.conventionCondition = true ∧ e.meetsConvention = true ∧
      e.conventionDocuments = true
  | .hague2019 =>
    e.act1982 recognitionOnly ∧ e.conventionCondition = true ∧ e.article5or6 = true ∧
      e.meetsConvention = true ∧ e.conventionDocuments = true

abbrev Evidence.complete (e : Evidence) (r : Regime) (recognitionOnly : Bool) : Prop :=
  e.common ∧ e.specific recognitionOnly r

/-- r 74.4(4)(a): the 1933 Act registers money judgments only. -/
theorem act1933_needs_money (e : Evidence) (ro : Bool) (h : e.moneyJudgment = false) :
    ¬ e.complete .act1933 ro := by
  rintro ⟨-, hm, -⟩; rw [h] at hm; cases hm

/-- r 74.4(7)(a)(ii): a 2019 Convention judgment must meet a jurisdictional
filter in Art 5 or 6. -/
theorem hague2019_needs_filter (e : Evidence) (ro : Bool) (h : e.article5or6 = false) :
    ¬ e.complete .hague2019 ro := by
  rintro ⟨-, -, -, ha, -⟩; rw [h] at ha; cases ha

/-- r 74.4(5)(a): an application under the Hague Conventions for recognition
*and enforcement* needs evidence that the judgment is enforceable on the
debtor and has been served under the law of the State of origin. (r 74.10(2)
disapplies this for recognition only: see the example below.) -/
theorem hague_enforcement_needs_5a (e : Evidence) (r : Regime) (hr : r.under1982 = true)
    (h : e.complete r false) : e.enforceableAndServed = true := by
  cases r <;> simp [Regime.under1982] at hr
  · exact h.2.1.1 rfl
  · exact h.2.1.1 rfl

/-- r 74.10(2): evidence that is complete for recognition only can lack
the (5)(a) documents altogether. -/
example : ∃ e : Evidence, e.complete .hague2005 true ∧ e.enforceableAndServed = false :=
  ⟨{ judgmentCopy := true, inEnglish := true, translation := false, partiesAndGrounds := true,
     moneyJudgment := false, amountUnsatisfied := false, interestRecoverable := false,
     interestParticulars := false, notBarredUnderAct := false, notPTIA := false,
     enforceableByExecution := false, mixedProvisions := false, provisionsSetOut := false,
     orderInCouncilEvidence := false, enforceableAndServed := false, defaultJudgment := false,
     institutingDocumentServed := false, legalAidAbroad := false, legalAidDocument := false,
     conventionCondition := true, article5or6 := false, meetsConvention := true,
     conventionDocuments := true }, by decide⟩

/-! ## r 74.5: security for costs -/

/-- r 74.5: when security for the costs of the registration application, or
of proceedings to set the registration aside, may be ordered against the
judgment creditor (treated as a claimant under Part 25 Section VI).

[QA r74-5-1-b] legislation.gov.uk prints (1)(a) "the application for
registration; [and]" and (1)(b) "any proceedings brought to set aside the
registration[, ]", with annotation F38 "comma substituted for word". S.I.
2024/595, r 4(5)(b), as made, says "at the end of sub-paragraph (b),
substitute “; and” for a comma", but before that amendment (b) ended "; and",
not with a comma. legislation.gov.uk has applied the evident intention; the
consolidated text needs no change.

* (2): under the 1982 Act, security may not be ordered solely because the
  creditor is resident out of the jurisdiction.
* (3): under the 1933 Act, security may not be ordered at all if the
  relevant Order in Council otherwise provides. -/
abbrev mayOrderSecurity (r : Regime) (orderInCouncilExcludes just enactment : Bool)
    (f : Part25.ClaimantFacts) : Prop :=
  ¬ (r = .act1933 ∧ orderInCouncilExcludes = true) ∧
    if r.under1982 then Part25.mayOrderSecurity just enactment { f with residentAbroad := false }
    else Part25.mayOrderSecurity just enactment f

/-- r 74.5(2): a Hague Convention creditor whose only ground is residence
abroad cannot be made to give security. -/
theorem hague_residence_alone_no_security (r : Regime) (hr : r.under1982 = true) (oic just : Bool)
    (f : Part25.ClaimantFacts) (h2 : f.companyOrBody = false) (h3 : f.changedAddressToEvade = false)
    (h4 : f.addressMissingOrIncorrect = false) (h5 : f.nominal = false)
    (h6 : f.assetStepsHinderEnforcement = false) :
    ¬ mayOrderSecurity r oic just false f := by
  rintro ⟨-, h⟩
  simp only [hr, ↓reduceIte] at h
  exact Part25.impecunious_individual_no_security just { f with residentAbroad := false } rfl
    h2 h3 h4 h5 h6 h

/-- r 74.5(1): under the 1920 Act, by contrast, residence abroad is a
sufficient ground if it is just to order security. -/
theorem act1920_residence_suffices (oic : Bool) (f : Part25.ClaimantFacts)
    (h : f.residentAbroad = true) : mayOrderSecurity .act1920 oic true false f :=
  ⟨(by rintro ⟨h', -⟩; cases h'),
    by simp only [Regime.under1982, Bool.false_eq_true, ↓reduceIte]
       exact Part25.resident_abroad_suffices f h⟩

/-- r 74.5(3): no security under the 1933 Act where the Order in Council
otherwise provides. -/
theorem act1933_orderInCouncil (just e : Bool) (f : Part25.ClaimantFacts) :
    ¬ mayOrderSecurity .act1933 true just e f := by
  rintro ⟨h, -⟩; exact h ⟨rfl, rfl⟩

/-! ## r 74.6: registration orders -/

/-- r 74.6(1): permitted methods of serving a registration order. -/
inductive OrderService
  | personal
  | companiesAct2006
  | courtDirected
  deriving DecidableEq, Repr

/-- r 74.6(2): permission is not needed to serve out of the jurisdiction
(rr 6.40, 6.42, 6.43 and 6.46 apply as for a claim form). -/
def permissionToServeAbroad : Bool := false

/-- r 74.6(3): contents of a registration order. -/
structure RegistrationOrder where
  /-- Drawn up by the judgment creditor (r 74.6(1)). -/
  drawnUpByCreditor : Bool
  particulars : Bool
  creditorAndAddress : Bool
  /-- (c) the right to apply to set aside. -/
  statesRightToSetAside : Bool
  /-- (d) the last day of the set-aside period. -/
  setAsideEnds : Option Date
  /-- (e) no enforcement before the end of the period, other than
  preservation measures. -/
  statesNoEnforcement : Bool
  deriving DecidableEq, Repr

abbrev RegistrationOrder.complete (o : RegistrationOrder) : Prop :=
  o.drawnUpByCreditor = true ∧ o.particulars = true ∧ o.creditorAndAddress = true ∧
    o.statesRightToSetAside = true ∧ o.setAsideEnds.isSome = true ∧ o.statesNoEnforcement = true

/-! ## r 74.7: set-aside applications and extensions -/

/-- r 74.7(2): applications to extend the set-aside period, in the order
made: each is (date applied, new last day if granted). -/
def periodEnd (fixed : Date) : List (Date × Date) → Date
  | [] => fixed
  | (applied, newEnd) :: rest =>
    -- The court has power to extend only if the application is made before
    -- the end of the period as it then stands.
    if applied ≤ fixed then periodEnd newEnd rest else periodEnd fixed rest

/-- r 74.7(2): the power to extend exists only if the extension is sought
before the end of the current period.

Modelling choice: "before the end of the period" is read as on or before its
last day. -/
abbrev mayExtend (currentEnd applied : Date) : Prop := applied ≤ currentEnd

/-- r 74.7(1): a set-aside application is in time if made on or before the
last day of the period fixed by the order, as extended. -/
abbrev setAsideInTime (fixed : Date) (exts : List (Date × Date)) (made : Date) : Prop :=
  made ≤ periodEnd fixed exts

/-- r 74.7(2): an extension sought after the period has run out has no
effect. -/
theorem late_extension_ignored (fixed applied newEnd : Date) (h : fixed < applied)
    (rest : List (Date × Date)) :
    periodEnd fixed ((applied, newEnd) :: rest) = periodEnd fixed rest := by
  have : ¬ applied ≤ fixed := by
    simp only [Date.lt_iff, Date.le_iff] at h ⊢; omega
  simp [periodEnd, this]

/-! ## r 74.9: enforcement -/

/-- The state of a registered judgment on a given day. -/
structure Registration where
  regime : Regime
  /-- The set-aside period's last day, as fixed and extended. -/
  setAsideEnds : Date
  /-- An application under r 74.7 has been made and not yet determined. -/
  setAsidePending : Bool
  /-- r 74.9(3): evidence of service of the registration order (and any other
  relevant order) has been filed. -/
  serviceEvidenceFiled : Bool
  deriving DecidableEq, Repr

/-- r 74.9(2)–(3): may steps be taken to enforce on day `d`? Preservation
orders under r 74.9(4) are always available to the court and are not "steps to
enforce". -/
abbrev mayEnforce (r : Registration) (d : Date) : Prop :=
  r.setAsideEnds < d ∧ r.setAsidePending = false ∧ r.serviceEvidenceFiled = true

/-- r 74.9(2)(a): nothing can be enforced on or before the last day for
applying to set aside. -/
theorem no_enforcement_within_period (r : Registration) (d : Date) (h : d ≤ r.setAsideEnds) :
    ¬ mayEnforce r d := by
  rintro ⟨h1, -⟩
  simp only [Date.lt_iff, Date.le_iff] at h h1
  omega

/-- r 74.9(2)(b): nothing can be enforced while a set-aside application is
pending. -/
theorem no_enforcement_while_pending (r : Registration) (d : Date) (h : r.setAsidePending = true) :
    ¬ mayEnforce r d := by
  rintro ⟨-, h2, -⟩; rw [h] at h2; cases h2

/-- The rule numbers of Section I that are shown as omitted: r 74.8
(appeals), omitted by S.I. 2024/595 r 4(8).

[QA part74-contents-r74-8] The contents table of the Part still has the
entry "Appeals | Rule 74.8". S.I. 2024/595 r 4(1) amended the contents entry
for r 74.7 and made no change to the entry for r 74.8. -/
def omittedRules : List String := ["74.8"]

/-- The contents entries of Section I, by rule number, as both sites print
them. -/
def contentsEntriesSectionI : List String :=
  ["74.2", "74.3", "74.4", "74.5", "74.6", "74.7", "74.8", "74.9", "74.10", "74.11"]

/-- [QA part74-contents-r74-8] The contents table lists a rule that is no
longer in the Part. -/
theorem contents_lists_omitted_rule : ∃ r ∈ contentsEntriesSectionI, r ∈ omittedRules := by
  decide

/-! ## r 74.10–74.11: recognition and court settlements -/

/-- r 74.10(1): registration under s 4B or s 4C is a decision that the
judgment is recognised for the purposes of the relevant Convention. -/
def registrationIsRecognition (r : Regime) : Bool := r.under1982

/-- r 74.11: the 1982 Act registration rules apply, with modifications, to
court settlements under Art 12 (2005) or Art 11 (2019) of the Hague
Conventions.

[QA r74-11-heading] The heading of the rule is "Authentic instruments and
court settlements". The rule itself provides only "for the enforcement of
court settlements which are subject to article 12 of the 2005 Hague
Convention or article 11 of the 2019 Hague Convention"; it gives no
procedure for authentic instruments. -/
def settlementArticle : Regime → Option Nat
  | .hague2005 => some 12
  | .hague2019 => some 11
  | _ => none

/-! ## Statutory context: time for applying to register -/

/-- 1933 Act s 2(1): the last day for applying, six years after the date of
the judgment or of the last judgment in any appeal.

Modelling choice: six years is taken as 72 calendar months under the
corresponding-date rule (`Date.addMonths`), so a judgment of 29 February
runs to 28 February six years later unless that year is a leap year. -/
def act1933LastDay (judgment : Date) (lastAppealJudgment : Option Date) : Date :=
  (lastAppealJudgment.getD judgment).addMonths 72

/-- 1920 Act s 9(1): twelve months after the date of the judgment, or such
longer period as the court allows. -/
def act1920LastDay (judgment : Date) (allowed : Option Date) : Date :=
  allowed.getD (judgment.addMonths 12)

/-- The statutory time condition for an application for registration made on
`d`. The Hague regimes have no time limit in the 1982 Act. -/
abbrev registrationInTime (r : Regime) (judgment : Date) (lastAppeal allowed : Option Date)
    (d : Date) : Prop :=
  match r with
  | .act1933 => d ≤ act1933LastDay judgment lastAppeal
  | .act1920 => d ≤ act1920LastDay judgment allowed
  | _ => True

/-- 1933 Act s 2(1): there is no power to extend; a court allowance (relevant
only to the 1920 Act) has no effect. -/
theorem act1933_no_extension (j d : Date) (la a a' : Option Date) :
    registrationInTime .act1933 j la a d ↔ registrationInTime .act1933 j la a' d := Iff.rfl

/-- 1933 Act s 2(1): where there has been an appeal, the six years run from
the last judgment in the appeal proceedings, whatever the original date. -/
theorem act1933_runs_from_appeal (j j' a : Date) :
    act1933LastDay j (some a) = act1933LastDay j' (some a) := rfl

/-- 1933 Act s 2(1) proviso and r 74.4(4)(b): a judgment that is wholly
satisfied, or not enforceable by execution in the original country, is not
registered. -/
abbrev act1933Registrable (whollySatisfied enforceableByExecution : Bool) : Prop :=
  whollySatisfied = false ∧ enforceableByExecution = true

/-! ## Section II: enforcement abroad of High Court and County Court judgments -/

/-- r 74.12(1): the courts to which an application for a certified copy may
be made, by statute: s 10 of the 1920 Act (High Court only); s 10 of the
1933 Act and s 12 of the 1982 Act (High Court or County Court). -/
inductive OutgoingBasis
  | act1920s10
  | act1933s10
  | act1982s12
  deriving DecidableEq, Repr

abbrev OutgoingBasis.courtOk : OutgoingBasis → Court → Prop
  | .act1920s10, c => c = .highCourt
  | _, c => c = .highCourt ∨ c = .countyCourt

/-- r 74.12(1)(a): a County Court judgment creditor cannot use s 10 of the
1920 Act through this Section. -/
theorem act1920_outgoing_high_court_only : ¬ OutgoingBasis.act1920s10.courtOk .countyCourt := by
  intro h; cases h

/-- r 74.13: evidence for a certified copy. -/
structure OutgoingEvidence where
  claimForm : Bool
  serviceOfClaimForm : Bool
  statementsOfCase : Bool
  /-- (1)(d): legal aid (as defined in r 44.1) was provided, and a document
  shows it. justice.gov.uk still reads "an assisted person or an LSC funded
  client, as defined in rule 43.2(1)(h) and (i)" [QA r74-13-1-d]. -/
  legalAid : Bool
  legalAidDocument : Bool
  groundsOfJudgment : Bool
  jurisdictionObjectionStated : Bool
  /-- (2)(c)(i): served in accordance with Part 6 and r 40.4. -/
  judgmentServed : Bool
  /-- (2)(c)(ii): not subject to a stay of execution. -/
  notStayed : Bool
  /-- (2)(d): appeal time, appeal notice, permission, pending appeal. -/
  appealPosition : Bool
  moneyStatement : Bool
  interestStatement : Bool
  deriving DecidableEq, Repr

abbrev OutgoingEvidence.complete (e : OutgoingEvidence) : Prop :=
  e.claimForm = true ∧ e.serviceOfClaimForm = true ∧ e.statementsOfCase = true ∧
    (e.legalAid = true → e.legalAidDocument = true) ∧ e.groundsOfJudgment = true ∧
    e.jurisdictionObjectionStated = true ∧ e.judgmentServed = true ∧ e.notStayed = true ∧
    e.appealPosition = true ∧ e.moneyStatement = true ∧ e.interestStatement = true

/-- r 74.13(2)(c)(ii): a judgment under a stay of execution cannot be
certified for enforcement abroad. -/
theorem stayed_not_certified (e : OutgoingEvidence) (h : e.notStayed = false) : ¬ e.complete := by
  rintro ⟨-, -, -, -, -, -, -, h', -⟩; rw [h] at h'; cases h'

/-! ## Section III: UK judgments in other parts of the UK -/

/-- r 74.14: the two kinds of provision in a judgment governed by s 18 of the
1982 Act. -/
inductive Provision
  /-- Schedule 6: payment of money. -/
  | money
  /-- Schedule 7: any other relief or remedy. -/
  | nonMoney
  deriving DecidableEq, Repr

/-- r 74.15(2): a Schedule 6 certificate must be filed in the Central Office
"within six months of the date of its issue".

Modelling choice: six months is six calendar months (r 2.10) ending on the
corresponding date (`Date.addMonths`), or on the last day of the month where
there is no corresponding date; filing on the day of issue is in time. -/
abbrev moneyCertificateInTime (issued filed : Date) : Prop :=
  issued ≤ filed ∧ filed ≤ issued.addMonths 6

/-- r 74.16(3)(b): a Schedule 7 application must be accompanied by a
certificate issued not more than six months before the application. -/
abbrev nonMoneyCertificateFresh (issued applied : Date) : Prop :=
  issued ≤ applied ∧ applied ≤ issued.addMonths 6

/-- The two six-month rules of Section III impose the same test. -/
theorem six_month_rules_agree (i d : Date) :
    moneyCertificateInTime i d ↔ nonMoneyCertificateFresh i d := Iff.rfl

/-- r 74.16(4)–(5): rr 74.6 and 74.7 apply to Schedule 7 registrations, so
the r 74.9 bar on early enforcement is reached through the registration
order's set-aside period.

[QA r74-16-4] Paragraph (4) reads "Rule 74.6 applies to judgments registered
under Schedule 7 to the 1982 Act as it applies to judgments registered under
section 4 of that Act". Section 4 of the 1982 Act was omitted from 31
December 2020 (S.I. 2019/479 reg 10), and S.I. 2019/521 removed the matching
reference from r 74.3(1)(c) but not from r 74.16(4). Paragraph (4) still has
effect, because r 74.6 governs any "order granting permission to register a
judgment"; the closing words are surplus. -/
def rulesAppliedToSchedule7 : List String := ["74.6", "74.7"]

/-- r 74.17(2): evidence for a Schedule 6 certificate. -/
structure MoneyCertificateEvidence where
  namesAndAddresses : Bool
  sumsUnsatisfied : Bool
  interestRecoverable : Bool
  interestParticulars : Bool
  notStayed : Bool
  appealTime : Bool
  appealNotice : Bool
  permissionStatus : Bool
  appealPending : Bool
  deriving DecidableEq, Repr

abbrev MoneyCertificateEvidence.complete (e : MoneyCertificateEvidence) : Prop :=
  e.namesAndAddresses = true ∧ e.sumsUnsatisfied = true ∧
    (e.interestRecoverable = true → e.interestParticulars = true) ∧ e.notStayed = true ∧
    e.appealTime = true ∧ e.appealNotice = true ∧ e.permissionStatus = true ∧
    e.appealPending = true

/-- r 74.18(3): evidence for a Schedule 7 certified copy. -/
structure NonMoneyCopyEvidence where
  particulars : Bool
  namesAndAddresses : Bool
  notStayed : Bool
  appealTime : Bool
  appealNotice : Bool
  permissionStatus : Bool
  appealPending : Bool
  deriving DecidableEq, Repr

abbrev NonMoneyCopyEvidence.complete (e : NonMoneyCopyEvidence) : Prop :=
  e.particulars = true ∧ e.namesAndAddresses = true ∧ e.notStayed = true ∧
    e.appealTime = true ∧ e.appealNotice = true ∧ e.permissionStatus = true ∧
    e.appealPending = true

/-! ## Section VI: protection measures -/

/-- Where a protection measure was ordered (r 74.34(e)). -/
inductive Origin
  | unitedKingdom
  | denmark
  | otherMemberState
  | nonEU
  deriving DecidableEq, Repr

/-- r 74.34(e): an "incoming protection measure" is one ordered in an EU
Member State other than the United Kingdom or Denmark. -/
def Origin.incoming : Origin → Bool
  | .otherMemberState => true
  | _ => false

/-- r 74.46, r 74.49, r 74.50(2): who may apply for what. -/
inductive Role
  | protectedPerson
  | personCausingRisk
  deriving DecidableEq, Repr

inductive VIApplication
  /-- r 74.46: adjust the factual elements (Art 11). -/
  | adjustment
  /-- r 74.49: refusal of recognition or enforcement (Art 13). -/
  | refusal
  /-- r 74.50(2): stay, suspend or withdraw recognition or enforcement
  following an Article 14 certificate. [QA r74-50-1-3-4] The term
  "Article 14 certificate" has had no definition since 31 December 2020:
  S.I. 2019/521 reg 15(20) omitted r 74.34(d), which defined it, but
  r 74.50(1), (3) and (4) still use it. Modelling choice: read as a
  certificate issued under Article 14(1) of Regulation (EU) No 606/2013 as it
  has effect in EU law. -/
  | article14
  deriving DecidableEq, Repr

/-- The Section VI applications open to each person (all made under Part 23,
r 74.35). -/
abbrev mayApply (who : Role) (o : Origin) : VIApplication → Prop
  | .adjustment => who = .protectedPerson ∧ o.incoming = true
  | .refusal => who = .personCausingRisk ∧ o.incoming = true
  | .article14 => o.incoming = true

/-- r 74.46, r 74.49: only the protected person may seek adjustment; only
the person causing the risk may seek refusal. -/
theorem refusal_only_by_risk (o : Origin) : ¬ mayApply .protectedPerson o .refusal := by
  rintro ⟨h, -⟩; cases h

/-- Nothing in Section VI applies to a measure ordered in Denmark. -/
theorem denmark_outside (who : Role) (a : VIApplication) : ¬ mayApply who .denmark a := by
  cases a <;> simp [mayApply, Origin.incoming]

/-- r 74.47: how the Article 11 notice of an adjustment is given. -/
inductive NoticeMethod
  /-- r 74.47(1): service under Section III of Part 6. -/
  | part6SectionIII
  /-- r 74.47(2): registered letter with acknowledgment of receipt (or
  equivalent) to the last known place of residence. -/
  | registeredLetter
  deriving DecidableEq, Repr

/-- r 74.47: the method depends on where the person causing the risk resides.
The argument here is that person's place of residence (not the State where
the measure was ordered): r 74.47(2) applies where that person "resides in
a Member State of the European Union other than the United Kingdom or in a
country outside the European Union", and r 74.47(1) otherwise.

[QA r74-47-2] The United Kingdom is no longer a Member State and is itself
"a country outside the European Union". Read literally, r 74.47(2) therefore
covers a person residing in the United Kingdom as well, and r 74.47(1) has
no case left to apply to. Modelling choice: the paragraphs are read as they
operated when the rule was made, so that a person residing in the United
Kingdom is served under r 74.47(1) and anyone residing elsewhere is sent a
registered letter under r 74.47(2). -/
def article11Method : Origin → NoticeMethod
  | .unitedKingdom => .part6SectionIII
  | _ => .registeredLetter

/-- r 74.50(3)–(4): an Article 14 application must include a copy of the
certificate; the court must then give effect to the certificate. r 74.50(1),
like r 74.34(e), still says "other than the United Kingdom". S.I. 2019/521
reg 15(3)(b)(ii) removed "the United Kingdom or" from r 74.1(4B)(b); in
rr 74.34(e) and 74.50(1) the words are surplus [QA r74-50-1-3-4]. The same
words in r 74.47(2) have a different effect [QA r74-47-2]. -/
abbrev Article14Application.valid (copyIncluded : Bool) (o : Origin) : Prop :=
  copyIncluded = true ∧ o.incoming = true

/-- The sub-paragraphs of r 74.34 now in force, with the term each defines:
(c), (e) and (g)–(j); (a), (b), (d) and (f) are omitted. -/
def definedIn74_34 : List (Char × String) :=
  [('c', "Article 11 notice"), ('e', "incoming protection measure"),
   ('g', "person causing the risk"), ('h', "protected person"),
   ('i', "protection measure"), ('j', "Protection Measures Regulation")]

/-- The Section VI terms used in r 74.50. -/
def usedIn74_50 : List String :=
  ["Article 14 certificate", "protected person", "person causing the risk",
   "protection measure"]

/-- [QA r74-50-1-3-4] r 74.50 uses a term that r 74.34 no longer defines. -/
theorem article14Certificate_undefined :
    "Article 14 certificate" ∈ usedIn74_50 ∧
      "Article 14 certificate" ∉ definedIn74_34.map Prod.snd := by
  decide

/-! ## Dated examples -/

abbrev ymd := Date.ofYMD

/-- For a judgment of a 1933 Act country on 15 March 2020, affirmed on appeal
on 10 June 2021, the last day to apply is 10 June 2027. -/
example : act1933LastDay (ymd 2020 3 15) (some (ymd 2021 6 10)) = ymd 2027 6 10 := by decide
example : registrationInTime .act1933 (ymd 2020 3 15) (some (ymd 2021 6 10)) none (ymd 2027 6 10) := by
  decide
example : ¬ registrationInTime .act1933 (ymd 2020 3 15) (some (ymd 2021 6 10)) none (ymd 2027 6 11) := by
  decide

/-- Without the appeal the six years would have ended on 15 March 2026. -/
example : act1933LastDay (ymd 2020 3 15) none = ymd 2026 3 15 := by decide

/-- For a 1920 Act judgment of 29 February 2024, the twelve months run to
28 February 2025 unless the court allows longer. -/
example : act1920LastDay (ymd 2024 2 29) none = ymd 2025 2 28 := by decide
example : registrationInTime .act1920 (ymd 2024 2 29) none (some (ymd 2025 6 30)) (ymd 2025 5 1) := by
  decide

/-- r 74.7: the registration order fixes 30 January 2026 as the last day to apply
to set aside. An extension to 27 February sought on 30 January is effective;
one sought on 31 January is not. -/
example : periodEnd (ymd 2026 1 30) [(ymd 2026 1 30, ymd 2026 2 27)] = ymd 2026 2 27 := by decide
example : periodEnd (ymd 2026 1 30) [(ymd 2026 1 31, ymd 2026 2 27)] = ymd 2026 1 30 := by decide
example : setAsideInTime (ymd 2026 1 30) [(ymd 2026 1 30, ymd 2026 2 27)] (ymd 2026 2 20) := by decide

/-- r 74.9: with the period ending 30 January 2026 and no application, the
creditor (having filed evidence of service) may enforce from 31 January. -/
def exReg : Registration := ⟨.act1933, ymd 2026 1 30, false, true⟩

example : ¬ mayEnforce exReg (ymd 2026 1 30) := by decide
example : mayEnforce exReg (ymd 2026 1 31) := by decide

/-- r 74.15(2): a Scottish certificate issued on 31 August 2026 must be filed
by 28 February 2027. -/
example : moneyCertificateInTime (ymd 2026 8 31) (ymd 2027 2 28) := by decide
example : ¬ moneyCertificateInTime (ymd 2026 8 31) (ymd 2027 3 1) := by decide

/-- A 2019 Convention application could not be made in June 2025. -/
example : ¬ Regime.hague2019.available (ymd 2025 6 30) := by decide
example : Regime.hague2019.available (ymd 2025 7 1) := by decide

end Part74
end CPR
