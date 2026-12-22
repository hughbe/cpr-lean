import CPR.Part64.Main
import CPR.Part08.Main

/-!
# Practice Direction 64A: Estates, Trusts and Charities

Supplements CPR Part 64.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part64/pd_part64a>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1         | Examples of claims under r 64.2(a)                          | formalised (linked to `Part64.ClaimKind`) |
| 1A.1–1A.6 | Trustees' claims for approval decided without a hearing     | formalised (1A.2 linked to `Part08.UnnamedDefendantIssue`) |
| 2         | Applications by trustees for directions: PD 64B             | structural |
| 3.1–3.4   | Administration orders                                       | formalised |
| 4.1–4.4   | Applications under the Variation of Trusts Act 1958         | formalised |
| 5         | Applications under s 48 of the Administration of Justice Act 1985 | formalised (linked to `Part08.UnnamedDefendantIssue`) |
| 6.1–6.8   | Prospective costs orders                                    | formalised (6.5–6.6, 6.8 structural) |
| 7         | The Attorney-General as a party to charity proceedings      | formalised |
| 8         | Service on the Commissioners or the Attorney-General        | formalised |
| 9.1–9.2   | Applications for permission to take charity proceedings     | formalised (linked to `Part64.CharityApplication`) |
| 10        | Appeals against orders of the Charity Commissioners         | structural |
| Appendix  | Model form of prospective costs order                       | structural |

Counts: 9 formalised, 0 partial, 3 structural, 0 omitted.

## Source check

The rules cited in the practice direction (rr 8.2A, 44.5, 64.2, 64.6) are
current on legislation.gov.uk to 14 December 2026. Points in the text:

* [QA pd64a-para1a-6] Para 1A.6(a) refers to service of notice of the order
  "in accordance with rule 19.8A". Rule 19.8A was renumbered rule 19.13 from
  6 April 2023 by S.I. 2023/105, r 12(14).
* [QA pd64a-paras7-9-charity-commissioners] Paras 7, 8 and 9 refer to "the
  Charity Commissioners" or "the Commissioners", and para 9.1 to "section
  33(5) of the Act" (the Charities Act 1993, by r 64.5(2)(a)). The
  Commissioners were replaced by the Charity Commission for England and
  Wales, and the 1993 Act was repealed and replaced by the Charities Act 2011,
  whose s 115(5) now governs permission to take charity proceedings. The same
  point affects rr 64.5 and 64.6 ([QA r64-5-2-r64-6]).
* [QA pd64a-para10] Para 10 says that Part 52 applies to "any appeal against
  an order of the Charity Commissioners" and that "Section III of Practice
  Direction 52" contains special provisions for such appeals. An appeal
  against an order of the Charity Commission lies to the Tribunal under
  s 319 of, and Sch 6 to, the Charities Act 2011, not to the High Court. The
  single Practice Direction 52 was replaced by Practice Directions 52A to
  52E; Section III of PD 52A is "Destinations of appeal" and makes no
  provision for charity appeals.
-/

namespace CPR
namespace PD64A

open Date Part02 Calendar

/-! ## Para 1: examples of claims under r 64.2(a) -/

/-- Para 1: examples of claims under r 64.2(a). -/
inductive Example
  /-- (1)(a): who is in a class of persons with a claim against a deceased
  person's estate (i), a beneficial interest in it (ii), or a beneficial
  interest in trust property (iii). -/
  | classMembership (estate : Bool)
  /-- (1)(b): the rights or interests of a person claiming to be a creditor
  of the estate (i), entitled under a will or intestacy (ii), or
  beneficially entitled under a trust (iii). -/
  | rightsOfClaimant (estate : Bool)
  /-- (2)(a): an order requiring a trustee to provide and verify accounts,
  pay into court money held as trustee, or do or not do a particular act. -/
  | orderAgainstTrustee
  /-- (2)(b): approval of a sale, purchase, compromise or other transaction
  by a trustee (administrative or dispositive). -/
  | approvalOfTransaction
  /-- (2)(c): an order directing an act the court could order if the estate
  or trust were administered under its direction. -/
  | actAsUnderAdministration
  deriving DecidableEq, Repr

/-- The r 64.2(a) limb an example falls under.

Modelling choice: examples in para 1(2), which may concern either an estate
or a trust, are classed as questions in the execution of a trust (personal
representatives being trustees for this purpose, r 64.1(2)). -/
def Example.kind : Example → Part64.ClaimKind
  | .classMembership true | .rightsOfClaimant true => .estateQuestion
  | _ => .trustQuestion

/-- Every example is a claim within Section I of Part 64, so it must be made
by Part 8 claim form (r 64.3). -/
theorem example_sectionI (e : Example) : e.kind.sectionI = true := by
  cases e with
  | classMembership b => cases b <;> rfl
  | rightsOfClaimant b => cases b <;> rfl
  | _ => rfl

theorem example_part8 (e : Example) : ¬ Part64.properlyIssued e.kind false := by
  intro h; have := h (example_sectionI e); cases this

/-! ## Para 1A: approval claims decided without a hearing -/

/-- Para 1A.3: what accompanies the claim form. -/
structure PaperApprovalPapers where
  /-- (a): a witness statement of the material facts justifying
  determination without a hearing. -/
  witnessStatement : Bool
  /-- (a)(i): identifying those affected by the remedy. -/
  identifiesAffected : Bool
  /-- (a)(ii): detailing any consultation of them and its result. -/
  detailsConsultation : Bool
  /-- (b): the advice of a lawyer with a 10-year High Court qualification
  (s 71 Courts and Legal Services Act 1990) on the merits. -/
  qualifiedAdvice : Bool
  /-- (c): a draft order. -/
  draftOrder : Bool
  /-- (d): a statement of costs. -/
  costsStatement : Bool
  deriving DecidableEq, Repr

def PaperApprovalPapers.complete (p : PaperApprovalPapers) : Bool :=
  p.witnessStatement && p.identifiesAffected && p.detailsConsultation && p.qualifiedAdvice
    && p.draftOrder && p.costsStatement

/-- s 71(3)(b) and (5) of the Courts and Legal Services Act 1990: a person
has a 10-year High Court qualification if they have a right of audience in
relation to all proceedings in the High Court (s 71(3)(b)), have it for the
time being (s 71(5)(a)) and have had it for a period, which need not be
continuous, of at least 10 years (s 71(5)(b)). The argument is the number of
whole years for which a person who has the qualification for the time being
has had it. A period in which the person was prevented from exercising the
right as a result of disciplinary proceedings does not count (s 71(6)). -/
def tenYearQualification (yearsWithHighCourtAudience : Nat) : Bool :=
  decide (10 ≤ yearsWithHighCourtAudience)

/-- Para 1A.1: the request for a paper determination is open only to a claim
by a trustee for a remedy within para 1(2)(b) (approval of a transaction,
including one affected by a conflict). -/
abbrev mayRequestPaperDetermination (byTrustee : Bool) (e : Example) : Prop :=
  byTrustee = true ∧ e = .approvalOfTransaction

/-- Para 1A.2 (and para 5): the claim form may be issued without naming
defendants under r 8.2A, and no separate application for permission is
needed. -/
def para1A2Issue : Part08.UnnamedDefendantIssue := ⟨true, false, false, false⟩

/-- Under para 1A.2, r 8.2A allows issue without naming a defendant and
without any permission. -/
theorem para1A2_may_issue : para1A2Issue.mayIssue := by decide

/-- Paras 1A.4–1A.5: how the court proceeds. -/
inductive PaperOutcome
  /-- 1A.4: on the papers. -/
  | onPapers
  /-- 1A.5: directions for an oral hearing. -/
  | directionsForHearing
  deriving DecidableEq, Repr

def paperOutcome (oralHearingRequired : Bool) : PaperOutcome :=
  if oralHearingRequired then .directionsForHearing else .onPapers

/-- Para 1A.6(b): where the court directs notice of the order to interested
parties (under r 19.13, formerly r 19.8A, [QA pd64a-para1a-6]), the
certificate of service is filed within 7 days of service. -/
abbrev certificateInTime (cal : Calendar) (served filed : Date) : Prop :=
  withinDaysAfter cal 7 served filed

/-! ## Para 3: administration orders -/

/-- Para 3.1: the court makes an administration order only if the issues
cannot properly be resolved in any other way. -/
abbrev mayMakeAdministrationOrder (resolvableOtherwise : Bool) : Prop :=
  resolvableOtherwise = false

/-- Para 3.2: the options where the claimant says the trustees have not
provided proper accounts. -/
inductive AccountsResponse
  /-- (1) stay for a specified period and order accounts within it. -/
  | stayAndOrderAccounts
  /-- (2) make an administration order restraining other proceedings
  without permission, if necessary to prevent them. -/
  | orderWithRestraint
  deriving DecidableEq, Repr

def AccountsResponse.available (necessaryToPreventProceedings : Bool) : AccountsResponse → Bool
  | .stayAndOrderAccounts => true
  | .orderWithRestraint => necessaryToPreventProceedings

/-- Para 3.3: after an administration order of a deceased person's estate,
who may take part in proceedings on a claim against the estate by a
non-party. Executors and administrators may; any other party needs the
court's permission or direction. -/
def mayTakePart (isPersonalRepresentative courtPermits : Bool) : Bool :=
  isPersonalRepresentative || courtPermits

/-- Para 3.4: the trustees have conduct of a sale of trust property unless
the court directs otherwise. -/
def trusteesConductSale (courtDirectsOtherwise : Bool) : Bool := !courtDirectsOtherwise

/-! ## Para 4: Variation of Trusts Act 1958 -/

/-- Paras 4.1–4.4: the evidence on an application affecting children or
unborn beneficiaries. -/
structure VTAEvidence where
  /-- Children or unborn beneficiaries are affected. -/
  minorsOrUnbornAffected : Bool
  /-- 4.1(1): the evidence shows that their litigation friends or the
  trustees support the arrangement as in their interests. -/
  showsSupport : Bool
  /-- 4.3: the arrangement is under s 1(1)(d) (discretionary interests under
  protective trusts). -/
  s1_1_d : Bool
  /-- 4.1(2): the court has ordered that no opinion is needed. -/
  courtDispenses : Bool
  /-- The number of written opinions filed by the advocate who will appear. -/
  opinions : Nat
  /-- 4.2: each opinion is accompanied by its instructions, or states fully
  its basis. -/
  basisShown : Bool
  deriving DecidableEq, Repr

/-- Para 4.1(2) with 4.3: an opinion is required. -/
def VTAEvidence.opinionRequired (e : VTAEvidence) : Bool :=
  e.minorsOrUnbornAffected && !e.s1_1_d && !e.courtDispenses

/-- Paras 4.1–4.2, 4.4: the evidence complies.

Modelling choice: para 4.1(2) asks for "a written opinion", and para 4.4
allows a single opinion where the interests of the children or unborn
beneficiaries are similar. Para 4.4 implies that separate opinions are
expected where their interests differ, but the practice direction does not
say how many. The model does not record whose interests each opinion covers,
and accepts one opinion in every case. -/
def VTAEvidence.complies (e : VTAEvidence) : Bool :=
  (!e.minorsOrUnbornAffected || e.showsSupport)
    && (!e.opinionRequired || (decide (1 ≤ e.opinions) && e.basisShown))

/-- No opinion is needed for a protective-trusts arrangement (para 4.3). -/
theorem protective_trusts_no_opinion (e : VTAEvidence) (h : e.s1_1_d = true) :
    e.opinionRequired = false := by
  simp [VTAEvidence.opinionRequired, h]

/-! ## Para 5: s 48 Administration of Justice Act 1985 -/

/-- Para 5: a s 48 application may be issued without naming a defendant
under r 8.2A, with no separate permission application. A s 48 application is
outside the r 64.4(1) party rules. -/
theorem s48_issue_and_parties (p : Part64.Parties) (h : p.kind = .s48AJA1985) :
    para1A2Issue.mayIssue ∧ p.trusteeRulesApply = false :=
  ⟨para1A2_may_issue, Part64.s48_exempt p h⟩

/-! ## Para 6: prospective costs orders -/

/-- The route by which a party's costs of an application under r 64.2(a)
come out of the trust fund. -/
inductive CostsRoute
  /-- 6.2: the trustees exercise a power to agree to pay the costs; r 44.5
  applies and no order is needed. -/
  | agreementUnderPower
  /-- 6.3: a prospective costs order. -/
  | prospectiveOrder
  deriving DecidableEq, Repr

/-- Paras 6.2–6.3: a prospective costs order is available only where the
trustees have no power to agree, or decide not to exercise it. -/
def CostsRoute.available (trusteesHavePower trusteesExercise : Bool) : CostsRoute → Bool
  | .agreementUnderPower => trusteesHavePower && trusteesExercise
  | .prospectiveOrder => !(trusteesHavePower && trusteesExercise)

/-- Exactly one route is available on any facts. -/
theorem one_route (p e : Bool) :
    CostsRoute.agreementUnderPower.available p e = !CostsRoute.prospectiveOrder.available p e := by
  simp [CostsRoute.available]

/-- Para 6.4(b): the basis of assessment of another party's costs under a
prospective costs order, if not agreed by the trustees. -/
inductive Basis
  | indemnity
  | standard
  deriving DecidableEq, Repr

def basisOfAssessment (courtDirectsStandard : Bool) : Basis :=
  if courtDirectsStandard then .standard else .indemnity

/-- Para 6.7: the evidence for a prospective costs order is by witness
statement, with full disclosure by the trustees and any other applicant. -/
structure PCOEvidence where
  byWitnessStatement : Bool
  fullDisclosure : Bool
  deriving DecidableEq, Repr

def PCOEvidence.complies (e : PCOEvidence) : Bool := e.byWitnessStatement && e.fullDisclosure

/-! ## Paras 7–9: charity proceedings -/

/-- Para 7: who commenced charity proceedings, and the Attorney-General's
position. -/
structure CharityParties where
  /-- The proceedings were commenced by the Commissioners (now the Charity
  Commission, [QA pd64a-paras7-9-charity-commissioners]). -/
  byCommissioners : Bool
  agIsClaimant : Bool
  agIsDefendant : Bool
  deriving DecidableEq, Repr

/-- Para 7: the Attorney-General is a necessary party to all charity
proceedings other than those commenced by the Commissioners, and is joined as
defendant if not a claimant. -/
def CharityParties.complies (p : CharityParties) : Bool :=
  p.byCommissioners || p.agIsClaimant || p.agIsDefendant

/-- Para 8: documents for the Commissioners or the Attorney-General are
served on the Treasury Solicitor (PD 66 para 2.1). -/
inductive Addressee
  | commissioners
  | attorneyGeneral
  | other
  deriving DecidableEq, Repr

def serveOnTreasurySolicitor : Addressee → Bool
  | .other => false
  | _ => true

/-- Para 9.1: the contents of the claim form on an application under
s 33(5) of the Charities Act 1993 (now s 115(5) of the Charities Act 2011,
[QA pd64a-paras7-9-charity-commissioners]). -/
structure PermissionClaimForm where
  /-- (1) the applicant's name, address and description. -/
  applicant : Bool
  /-- (2) details of the proposed proceedings. -/
  proceedings : Bool
  /-- (3) the date of the refusal. -/
  refusalDate : Bool
  /-- (4) the grounds on which it is a proper case. -/
  grounds : Bool
  /-- Another party to the proposed proceedings consents. -/
  withConsent : Bool
  /-- (5) that consent is stated. -/
  consentStated : Bool
  /-- 9.2: the Commissioners gave reasons for refusing. -/
  reasonsGiven : Bool
  /-- 9.2: a copy of the reasons is filed with the claim form. -/
  reasonsFiled : Bool
  deriving DecidableEq, Repr

def PermissionClaimForm.complete (f : PermissionClaimForm) : Bool :=
  f.applicant && f.proceedings && f.refusalDate && f.grounds
    && (!f.withConsent || f.consentStated) && (!f.reasonsGiven || f.reasonsFiled)

/-- The r 64.6(2) application with the claim form's para 9 contents filled
in. -/
def withPD64A (a : Part64.CharityApplication) (f : PermissionClaimForm) :
    Part64.CharityApplication :=
  { a with pd64AInformation := f.complete }

/-- An application whose claim form omits the date of refusal is not
properly made under r 64.6(2), whatever its timing. -/
theorem missing_refusal_date (cal : Calendar) (a : Part64.CharityApplication)
    (f : PermissionClaimForm) (h : f.refusalDate = false) :
    ¬ (withPD64A a f).properlyMade cal := by
  rintro ⟨-, -, h2, -⟩
  simp [withPD64A, PermissionClaimForm.complete, h] at h2

/-! ## Examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- A complete para 9.1 claim form issued on Tuesday 22 December 2026 after a
refusal on Tuesday 1 December 2026 makes the application properly made. -/
example : (withPD64A ⟨ymd 2026 12 1, ymd 2026 12 22, true, false, true⟩
    ⟨true, true, true, true, false, false, true, true⟩).properlyMade ew := by decide

/-- Notice of an approval order served on Thursday 24 December 2026: the
certificate of service is due by Thursday 31 December. -/
example : certificateInTime ew (ymd 2026 12 24) (ymd 2026 12 31) := by decide
example : ¬ certificateInTime ew (ymd 2026 12 24) (ymd 2027 1 1) := by decide

example : tenYearQualification 10 = true ∧ tenYearQualification 9 = false := ⟨rfl, rfl⟩

end PD64A
end CPR
