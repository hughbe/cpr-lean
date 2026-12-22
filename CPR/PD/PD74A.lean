import CPR.Part74.Main

/-!
# Practice Direction 74A: Enforcement of Judgments in Different Jurisdictions

Supplements CPR Part 74.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part74/pd_part74a>,
page "Updated: Tuesday, 7 February 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026),
through `CPR/Part74/Main.lean`, and the Civil Jurisdiction and Judgments Act
1982 ("the 1982 Act") from its legislation.gov.uk text.

| Para    | Subject                                                        | Status |
|---------|----------------------------------------------------------------|--------|
| 1       | Division into Sections I and II                                | structural |
| 2       | Enactments limiting "judgment" in r 74.2(1)(c)                 | formalised |
| 3       | Registers kept in the Central Office                           | formalised |
| 4.1     | Registration applications: King's Bench Division; Master       | formalised |
| 4.2–4.3 | Who hears applications for certified copies and certificates   | formalised |
| 4.4     | Applications made under Part 23                                | formalised |
| 5       | Orders in Council under the 1920 and 1933 Acts                 | partial (the text breaks off) |
| 6.1–6D.2 | Omitted in the text                                           | omitted |
| 6E–6E.4 | The 2005 Hague Convention                                      | structural |
| 7.1–7.7 | Certified copies for enforcement abroad; forms of certificate  | formalised (7.4–7.5 omitted in the text) |
| 8.1–8.3 | Section III certificates: filing; Forms 111 and 112            | formalised |
| Section II, Appendix | Omitted; an Official Journal extract          | omitted |

Counts: 7 formalised, 1 partial, 2 structural, 2 omitted.

## Source check

The rules cited (rr 74.2(1)(c), 74.3, 74.7, 74.12, 74.15(2), 74.16(3),
74.17, 74.18) exist on legislation.gov.uk and say what the practice direction
attributes to them. Section 15(1) of the 1982 Act defines "judgment" by
article 4(1) of the 2005 Hague Convention and article 3(1) of the 2019 Hague
Convention, as para 2(4) says. Points in the text:

* [QA pd74a-para5] Para 5 breaks off in mid-word: "and the rules in Section
  I of P". The HTML of the page ends the paragraph there (`para5Complete`).
* [QA pd74a-para7-3] Para 7.3 says that "Subject to paragraph 7.6", in
  applications under the 1920, 1933 or 1982 Acts the certificate is in
  Form 110. Para 7.7 says that for a judgment under the 2019 Hague
  Convention (also a 1982 Act application, under s 12) the certificate is in
  the form recommended by the Hague Conference. Para 7.3 is not made subject
  to para 7.7, so the two paragraphs prescribe different forms for the same
  certificate (`certificateForm`).
* [QA pd74a-para1] Para 1 says that the practice direction has two Sections,
  Section II being "The Merchant Shipping (Liner Conferences) Act 1982". The
  page then prints "Section II – Omitted" (`Section`).
* [QA pd74a-contents] The contents table gives "Making an application" as
  para 4.1, but para 4.1 is under the heading "Registration of judgments for
  enforcement" and "Making an application" stands before para 4.2. It names
  para 5 "Applications under the 1933 Act"; the heading over para 5 reads
  "Applications under the 1920 Act or 1933 Act". It lists "Omitted" at
  "Para. 9.1", and the body has no para 9; it has no entry for the heading
  above para 6E.
* [QA pd74a-para3] Para 3(1)(c) provides for registers of judgments
  registered under "sections 4, 4B and 4C of the 1982 Act". Section 4 was
  omitted from 31 December 2020 by S.I. 2019/479 (the same point as
  [QA r74-16-4] in r 74.16(4)) (`Register`).
* [QA pd74a-paras2-3-4-7] Para 2(4) prints "section 15 (1)"; para 3(2) reads
  "under article 13 of the 2005 Hague Convention, article 12 of the 2019
  Hague Convention" without "and"; para 4.2(1) reads "the Kings Bench
  Division" where para 4.3(1) has "the King’s Bench Division"; para 4.4(4)
  ends the list with a semicolon; and the line for paras 7.4 and 7.5 reads
  "7.4 and 7. 5 Omitted" (`hearer`).
* [QA pd74a-appendix] The page keeps an "Appendix" that links to a document
  named "Official Journal of the European Communities". No paragraph of the
  practice direction refers to an Appendix (`para5Complete`).
-/

namespace CPR
namespace PD74A

open Date Part74

/-! ## Para 1: Sections -/

/-- Para 1: the Sections of the practice direction.

[QA pd74a-para1] Para 1 describes Section II as concerning the Merchant
Shipping (Liner Conferences) Act 1982, but the page prints Section II as
omitted. -/
inductive Section
  | I
  /-- Omitted in the published text. -/
  | II
  deriving DecidableEq, Repr

def Section.inForce : Section → Bool
  | .I => true
  | .II => false

/-! ## Para 2: enactments limiting "judgment" -/

/-- Para 2: the enactments to which the r 74.2(1)(c) definition of
"judgment" is subject. -/
inductive Limit
  /-- (1) s 9(1) of the 1920 Act: judgments of superior courts. -/
  | superiorCourtsOnly
  /-- (2) s 1(1) of the 1933 Act: courts specified in the Order in Council. -/
  | orderInCouncilCourts
  /-- (3) s 1(2) of the 1933 Act: money judgments. -/
  | moneyJudgmentsOnly
  /-- (4) s 15(1) of the 1982 Act: art 4(1) of the 2005 Hague Convention. -/
  | hague2005Article4_1
  /-- (4) s 15(1) of the 1982 Act: art 3(1) of the 2019 Hague Convention. -/
  | hague2019Article3_1
  deriving DecidableEq, Repr

/-- Para 2: the limits that apply under each registration regime (r 74.3(1)). -/
def limitsFor : Regime → List Limit
  | .act1920 => [.superiorCourtsOnly]
  | .act1933 => [.orderInCouncilCourts, .moneyJudgmentsOnly]
  | .hague2005 => [.hague2005Article4_1]
  | .hague2019 => [.hague2019Article3_1]

/-- Every regime limits what is a registrable "judgment"; r 74.2(1)(c) never
operates unqualified. -/
theorem every_regime_limited (r : Regime) : limitsFor r ≠ [] := by
  cases r <;> simp [limitsFor]

/-- Para 2(3) and r 74.4: under the 1933 Act only money judgments are
registrable, and the evidence for one that is not a money judgment is never
complete. -/
theorem act1933_money (e : Evidence) (ro : Bool) (h : e.moneyJudgment = false) :
    Limit.moneyJudgmentsOnly ∈ limitsFor .act1933 ∧ ¬ e.complete .act1933 ro :=
  ⟨by simp [limitsFor], act1933_needs_money e ro h⟩

/-! ## Para 3: registers -/

/-- Para 3: the registers kept in the Central Office under the direction of
the Senior Master.

[QA pd74a-para3] Para 3(1)(c) still lists s 4 of the 1982 Act, which was
omitted from 31 December 2020. -/
inductive Register
  /-- (1)(a)–(c) foreign judgments registered under s 9 of the 1920 Act, s 2
  of the 1933 Act, or ss 4, 4B, 4C of the 1982 Act. -/
  | foreignJudgments
  /-- (2) certificates for enforcement abroad of High Court judgments. -/
  | outgoingCertificates
  /-- (3) certificates filed under r 74.15(2) (Scottish and Northern Irish
  money judgments). -/
  | incomingMoneyCertificates
  /-- (4) certificates issued under r 74.16(3) (non-money judgments). -/
  | incomingNonMoney
  /-- (5) certificates issued under rr 74.17 and 74.18. -/
  | outgoingUKCertificates
  deriving DecidableEq, Repr

/-- Para 3(1): the register in which a foreign judgment registered under each
regime is entered. -/
def registerFor (_ : Regime) : Register := .foreignJudgments

/-! ## Para 4: making applications -/

/-- Para 4.1: applications for registration under r 74.3, r 74.15 or r 74.16
are assigned to the King's Bench Division and may be heard by a Master. -/
inductive Division
  | kingsBench
  | businessAndProperty
  | family
  deriving DecidableEq, Repr

/-- Paras 4.2–4.3: the court of the judgment for which a certified copy or
certificate is sought. -/
inductive JudgmentCourt
  | highCourt (d : Division)
  | countyCourt
  deriving DecidableEq, Repr

/-- Paras 4.2–4.3: who hears the application. -/
inductive Hearer
  /-- A Master, Registrar or district judge. -/
  | masterRegistrarOrDJ
  /-- A district judge of the Family Division. -/
  | familyDJ
  /-- A district judge of the County Court. -/
  | countyCourtDJ
  /-- A legal adviser, where Practice Direction 2E applies. -/
  | legalAdviser
  deriving DecidableEq, Repr

/-- Paras 4.2 (r 74.12) and 4.3 (rr 74.17, 74.18): the same allocation for
both. [QA pd74a-paras2-3-4-7] Para 4.2(1) prints "Kings Bench Division". -/
def hearer (c : JudgmentCourt) (pd2EApplies : Bool) : Hearer :=
  match c with
  | .highCourt .family => .familyDJ
  | .highCourt _ => .masterRegistrarOrDJ
  | .countyCourt => if pd2EApplies then .legalAdviser else .countyCourtDJ

/-- Para 4.4: the applications made under Part 23. -/
inductive Part23Application
  /-- (1) registration under r 74.3. -/
  | registration
  /-- (2) setting aside registration under r 74.7. -/
  | setAside
  /-- (3) a certified copy under r 74.12. -/
  | certifiedCopy
  /-- (4) a certificate under Section III. -/
  | sectionIIICertificate
  deriving DecidableEq, Repr

/-- Para 4.4 is consistent with r 74.3(2): registration applications go to
the High Court. -/
theorem registration_high_court : properCourt .highCourt := rfl

/-! ## Para 5: Orders in Council -/

/-- Para 5: the 1920 and 1933 Acts apply only where there is a reciprocal
agreement, and an Order in Council lists any limits it contains.

[QA pd74a-para5] The paragraph breaks off at "and the rules in Section I of
P"; what follows is missing from the page. [QA pd74a-appendix] No paragraph
refers to the Appendix that the page keeps. -/
def para5Complete : Bool := false

/-- Para 5: whether a judgment from a country may be registered under the 1920
or 1933 Act: there must be an agreement, and the judgment must be within any
limits the Order in Council lists. -/
abbrev reciprocalRegistrable (agreement withinOrderInCouncilLimits : Bool) : Prop :=
  agreement = true ∧ withinOrderInCouncilLimits = true

/-! ## Para 7: certified copies for enforcement abroad -/

/-- Paras 7.1–7.2: what a certified copy consists of. -/
structure CertifiedCopy where
  /-- 7.1: an office copy (High Court); 7.2: a sealed copy (County Court). -/
  officeCopy : Bool
  /-- The certificate is signed by a judge (or, 7.2, a legal adviser where
  Practice Direction 2E applies). -/
  certificateSigned : Bool
  /-- 7.1: sealed with the Seal of the Senior Courts. -/
  seniorCourtsSeal : Bool
  deriving DecidableEq, Repr

/-- Paras 7.1–7.2: the copy issued by each court. -/
def certifiedCopy (highCourt : Bool) : CertifiedCopy :=
  if highCourt then ⟨true, true, true⟩ else ⟨false, true, false⟩

/-- The statutory basis of an application for a certificate (paras 7.3,
7.6–7.7). -/
inductive Basis
  | act1920
  | act1933
  /-- s 12 of the 1982 Act, other than for a Hague Convention judgment. -/
  | act1982
  /-- s 12 of the 1982 Act, a judgment under the 2005 Hague Convention. -/
  | hague2005
  /-- s 12 of the 1982 Act, a judgment under the 2019 Hague Convention. -/
  | hague2019
  deriving DecidableEq, Repr

/-- The forms of certificate. -/
inductive CertificateForm
  /-- Form 110, with a copy of the claim form annexed (7.3). -/
  | form110
  /-- The form recommended by the Hague Conference for the 2005 Convention
  (7.6). -/
  | hcch2005
  /-- The form recommended by the Hague Conference for the 2019 Convention
  (7.7). -/
  | hcch2019
  deriving DecidableEq, Repr

/-- Para 7.3 as written: Form 110 for all applications under the three Acts,
subject only to para 7.6. -/
def para7_3Form : Basis → CertificateForm
  | .hague2005 => .hcch2005
  | _ => .form110

/-- Para 7.7. -/
def para7_7Form : Basis → Option CertificateForm
  | .hague2019 => some .hcch2019
  | _ => none

/-- [QA pd74a-para7-3] Paras 7.3 and 7.7 prescribe different forms for a 2019
Hague Convention certificate. -/
theorem paras7_3_and_7_7_conflict : para7_7Form .hague2019 ≠ some (para7_3Form .hague2019) := by
  decide

/-- The form used. Modelling choice: para 7.7, the specific provision, is
read as an exception to para 7.3 alongside para 7.6. -/
def certificateForm (b : Basis) : CertificateForm :=
  match para7_7Form b with
  | some f => f
  | none => para7_3Form b

theorem form110_for_old_acts (b : Basis) (h : b = .act1920 ∨ b = .act1933 ∨ b = .act1982) :
    certificateForm b = .form110 := by
  rcases h with rfl | rfl | rfl <;> rfl

/-! ## Para 8: Section III certificates -/

/-- Paras 8.2–8.3: the forms for enforcement elsewhere in the United Kingdom. -/
inductive UKForm
  /-- Form 111: money judgment (r 74.17, Schedule 6). -/
  | form111
  /-- Form 112: non-money judgment (r 74.18, Schedule 7). -/
  | form112
  deriving DecidableEq, Repr

def ukForm : Provision → UKForm
  | .money => .form111
  | .nonMoney => .form112

/-- Para 8.1: a Scottish or Northern Irish money certificate is filed in the
Action Department of the Central Office, within six months of issue
(r 74.15(2)). -/
abbrev para8_1FilingOk (issued filed : Date) (atActionDepartment : Bool) : Prop :=
  atActionDepartment = true ∧ moneyCertificateInTime issued filed

/-! ## Dated examples -/

abbrev ymd := Date.ofYMD

/-- A Scottish money certificate issued on 31 August 2026 may be filed up to
28 February 2027, the last day of the sixth month (r 74.15(2) with the
corresponding-date rule); filing on 1 March 2027 is too late. -/
example : para8_1FilingOk (ymd 2026 8 31) (ymd 2027 2 28) true := by decide
example : ¬ para8_1FilingOk (ymd 2026 8 31) (ymd 2027 3 1) true := by decide
/-- Filing elsewhere than the Action Department does not comply. -/
example : ¬ para8_1FilingOk (ymd 2026 8 31) (ymd 2026 9 1) false := by decide

end PD74A
end CPR
