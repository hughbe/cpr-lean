import CPR.Part08.Main

/-!
# CPR Part 67: Proceedings relating to Solicitors

Sources:
* <https://www.legislation.gov.uk/uksi/1998/3132/part/67> (up to date to
  14 December 2026). **This file models the legislation.gov.uk text.**
* <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part67>
  (page "Updated: Monday, 30 January 2017").

Differences (justice.gov.uk → legislation.gov.uk):
* r 67.3(1)(a)(i) and note [QA r67-3-1-a-i]: justice.gov.uk reads "relates to
  contentious business done in a county court"; legislation.gov.uk reads "in
  [the County Court]" (S.I. 2014/407, r 4(a)). In the note to r 67.3(1)
  justice.gov.uk also reads "to another county court".
* r 67.4(1)(a): both read "a Business List of the Business and Property
  Division", although legislation.gov.uk records the words as substituted
  with effect from 1 October 2026 (S.I. 2026/817); the justice.gov.uk page,
  despite its 2017 date, already carries them.
* The footnotes differ: legislation.gov.uk's footnotes to r 67.1 and
  r 67.3 cite unrelated chapter numbers (see below), which does not affect the text.
  justice.gov.uk also adds table-cell separators in the r 67.4(5) table
  [QA b3-part67].

## Points in the official text

* Footnotes [QA part67-footnotes]: none of the three legislation.gov.uk
  footnotes matches its marker. The markers follow "Solicitors Act 1974"
  (r 67.1(1)(b)), "Solicitors Act 1974" (r 67.1(1)(c)) and "section 69(3) of
  the Act" (r 67.3(1)(a)(ii)); the footnotes printed are "1981 c. 54.",
  "1894 c. 39." and "1983 c. 20.". justice.gov.uk prints footnotes on the
  1974 Act and on the s 69(3) limit.
* Second note to r 67.1 [QA r67-1-note-pd52]: "[Practice Direction 52]
  contains provisions about appeals to the High Court from the Solicitors
  Disciplinary Tribunal under section 49 of the Act". Part 52 is supplemented
  by Practice Directions 52A to 52E; the provisions about those appeals are
  in Practice Direction 52D para 27.1. See `Kind`.
* Note to r 67.3(1) [QA r67-3-1-note]: "Rule 30.2 makes provision for [the
  County Court] to transfer the proceedings to another [County Court] for
  detailed assessment of costs". Since 2014 there is a single County Court;
  r 30.2 deals with transfer between County Court hearing centres. See
  `AssessmentClaim.permittedCourts`.
* Note to r 67.3(2) [QA r67-3-2-note]: "A model form of claim form is annexed
  to the Costs Practice Direction". The Costs Practice Direction was replaced
  by Practice Directions 44–48 from 1 April 2013; the note to r 67.1 was
  updated for that change, this one was not. See `vehicleOk`.

"The Act" is the Solicitors Act 1974. The r 67.3(1)(a)(ii) financial limit
is the one in s 69(3) of the Act: a bill whose amount does not exceed
£5,000 (s 69(3) as amended, on legislation.gov.uk).

| Rule | Subject | Status |
|---|---|---|
| r 67.1 | Scope and interpretation | formalised (`Kind`, `Kind.rule`) |
| r 67.2 | Orders for delivery of a bill or cash account, money, papers | formalised; (3) structural (power on solicitor's costs claim) |
| r 67.3 | Assessment under Part III of the Act: venue, form, judges | formalised |
| r 67.4 | Proceedings under Schedule 1 (Law Society intervention) | formalised (defendants table, forms, interim orders) |
-/

namespace CPR
namespace Part67

open Date Part02

/-! ## r 67.1: scope -/

/-- r 67.1(1): the three kinds of proceedings relating to solicitors.
Appeals from the Solicitors Disciplinary Tribunal under s 49 of the Act are
outside the Part; the second note to r 67.1 sends the reader to "Practice
Direction 52", and the provisions are in Practice Direction 52D para 27.1
[QA r67-1-note-pd52]. -/
inductive Kind
  /-- (a) delivery of a bill or cash account; money or papers. -/
  | deliveryOfBill
  /-- (b) Part III of the Act (remuneration). -/
  | partIII
  /-- (c) Schedule 1 to the Act (Law Society intervention). -/
  | schedule1
  deriving DecidableEq, Repr

/-- The rule governing each kind. -/
def Kind.rule : Kind → String
  | .deliveryOfBill => "67.2"
  | .partIII => "67.3"
  | .schedule1 => "67.4"

/-- How proceedings are started. All three rules default to the Part 8
procedure. -/
inductive Vehicle
  | part8ClaimForm
  | part23ApplicationNotice
  deriving DecidableEq, Repr

/-- rr 67.2(2), 67.3(2): Part 8 claim form, or a Part 23 application notice
where the application or claim is made in existing proceedings. The note to
r 67.3(2) says a model claim form "is annexed to the Costs Practice
Direction", a practice direction replaced in 2013 [QA r67-3-2-note]. -/
def vehicleOk (inExistingProceedings : Bool) (v : Vehicle) : Bool :=
  match v with
  | .part8ClaimForm => true
  | .part23ApplicationNotice => inExistingProceedings

/-- A fresh application under r 67.2 or r 67.3 must be made by Part 8 claim
form. -/
theorem fresh_needs_part8 (v : Vehicle) (h : vehicleOk false v = true) : v = .part8ClaimForm := by
  cases v
  · rfl
  · simp [vehicleOk] at h

/-- A Part 8 claim under this Part, with no r 8.1(4) order, cannot end in
default judgment (r 8.1(5), r 12.2(b)). -/
theorem no_default_judgment (c : Part12.Claim) (cc rp : Bool)
    (h : c.exclusions = Part08.exclusionsFor ⟨true, false⟩ cc rp) :
    ∀ t, ¬ c.mayObtainDefaultJudgment t := by
  apply Part08.no_default_judgment
  simp [h, Part08.exclusionsFor, Part08.Status.part8Applies]

/-! ## r 67.2: delivery of a bill or cash account etc. -/

/-- r 67.2(1)(a)–(d): the orders the court may make against the solicitor. -/
inductive Order
  | deliverBillOrCashAccount
  | payOrDeliverUpMoneyOrSecurities
  | deliverListOfMoneysOrSecurities
  | payIntoOrLodgeInCourt
  deriving DecidableEq, Repr

/-- Who applies. -/
inductive Applicant
  | client
  | clientsPersonalRepresentatives
  | other
  deriving DecidableEq, Repr

structure DeliveryApplication where
  /-- r 67.2(1): the relationship of solicitor and client exists or has
  existed. -/
  relationshipExistsOrExisted : Bool
  applicant : Applicant
  inExistingProceedings : Bool
  vehicle : Vehicle
  deriving DecidableEq, Repr

/-- r 67.2(1)–(2): the power to make any r 67.2(1) order exists (the list
is inclusive: "include any of the following"). -/
abbrev DeliveryApplication.powerExists (a : DeliveryApplication) : Prop :=
  a.relationshipExistsOrExisted = true ∧ a.applicant ≠ .other
    ∧ vehicleOk a.inExistingProceedings a.vehicle = true

/-- r 67.2(1): a former client may still apply, because the relationship need
only "have existed". -/
theorem former_client_may_apply (a : DeliveryApplication) (hr : a.relationshipExistsOrExisted = true)
    (ha : a.applicant = .client) (hv : a.vehicle = .part8ClaimForm) : a.powerExists := by
  refine ⟨hr, ?_, ?_⟩
  · rw [ha]; decide
  · rw [hv]; rfl

/-- r 67.2(1): a stranger to the retainer has no standing under this rule. -/
theorem stranger_cannot (a : DeliveryApplication) (h : a.applicant = .other) : ¬ a.powerExists :=
  fun ⟨_, h', _⟩ => h' h

/-- r 67.2(3): if the solicitor alleges a claim for costs, the court may
order (a) detailed assessment and payment, and (b) security for the costs or
protection of the solicitor's lien (structural: when the power exists). -/
abbrev costsOrderPowerExists (solicitorAllegesCostsClaim : Bool) : Prop :=
  solicitorAllegesCostsClaim = true

/-! ## r 67.3: assessment under Part III of the Act -/

/-- s 69(3) of the Act: the County Court limit, in pence (£5,000). -/
def countyCourtLimit : Nat := 500000

/-- The courts. -/
inductive Court
  | countyCourt
  | highCourt
  deriving DecidableEq, Repr

/-- A claim for assessment of a solicitor's costs payable by the client. -/
structure AssessmentClaim where
  /-- r 67.3(1)(a)(i): the costs relate to contentious business done in
  the County Court. -/
  contentiousInCountyCourt : Bool
  /-- The amount of the bill, in pence. -/
  bill : Nat
  deriving DecidableEq, Repr

/-- r 67.3(1): the courts in which the claim may be made.

The note to r 67.3(1) refers to transfer "to another [County Court]"; since
2014 there is one County Court, and r 30.2 deals with transfer between its
hearing centres [QA r67-3-1-note]. justice.gov.uk still reads "a county
court" in (a)(i) and "another county court" in the note [QA r67-3-1-a-i].

Modelling choice: r 67.3(1)(a) says a claim within (i) and (ii) "may be
made in the County Court", and (b) that "in every other case" the claim
"must be made in the High Court". The rule does not say whether a claim
within (a) may also be made in the High Court. "May" is read as permissive
(s 69(3) of the Act lets the County Court exercise the High Court's powers
for such a bill; it does not remove them from the High Court), so both
courts are listed. -/
def AssessmentClaim.permittedCourts (c : AssessmentClaim) : List Court :=
  if c.contentiousInCountyCourt && decide (c.bill ≤ countyCourtLimit) then
    [.countyCourt, .highCourt]
  else [.highCourt]

/-- r 67.3(1)(a), on the permissive reading of "may be made in the County
Court" adopted in `permittedCourts`: the High Court is always available. -/
theorem highCourt_always (c : AssessmentClaim) : Court.highCourt ∈ c.permittedCourts := by
  unfold AssessmentClaim.permittedCourts; split <;> simp

/-- r 67.3(1)(b): a bill over £5,000 must go to the High Court. -/
theorem large_bill_high_court (c : AssessmentClaim) (h : countyCourtLimit < c.bill) :
    c.permittedCourts = [.highCourt] := by
  have : ¬ c.bill ≤ countyCourtLimit := by omega
  simp [AssessmentClaim.permittedCourts, this]

/-- r 67.3(1)(b): costs of non-contentious business (or of contentious
business outside the County Court) go to the High Court, however small. -/
theorem non_county_court_business_high_court (c : AssessmentClaim)
    (h : c.contentiousInCountyCourt = false) : c.permittedCourts = [.highCourt] := by
  simp [AssessmentClaim.permittedCourts, h]

/-- r 67.3(3): the judges who may determine a High Court claim. -/
inductive Judge
  | highCourtJudge
  /-- (b) a Master, a costs judge, or a District Judge of the Principal
  Registry of the Family Division. -/
  | masterCostsJudgeOrPRFDDistrictJudge
  /-- (c) a District Judge (of a District Registry). -/
  | districtJudge
  deriving DecidableEq, Repr

/-- The business to which the costs relate, as classified by r 67.3(3)(c). -/
inductive Business
  /-- (c)(i) contentious business in proceedings in the judge's own District
  Registry. -/
  | contentiousInOwnRegistry
  /-- (c)(ii) contentious business in the County Court within the district
  of the judge's District Registry. -/
  | contentiousInCountyCourtInDistrict
  /-- (c)(iii) non-contentious business. -/
  | nonContentious
  /-- Any other contentious business. -/
  | otherContentious
  deriving DecidableEq, Repr

/-- r 67.3(3). -/
def mayDetermine : Judge → Business → Bool
  | .highCourtJudge, _ => true
  | .masterCostsJudgeOrPRFDDistrictJudge, _ => true
  | .districtJudge, .otherContentious => false
  | .districtJudge, _ => true

/-- r 67.3(3)(c)(iii): any District Judge may assess non-contentious costs. -/
theorem dj_noncontentious : mayDetermine .districtJudge .nonContentious = true := rfl

/-- r 67.3(3)(c): a District Judge cannot assess costs of contentious
business done elsewhere. -/
theorem dj_not_elsewhere : mayDetermine .districtJudge .otherContentious = false := rfl

/-! ## r 67.4: proceedings under Schedule 1 to the Act -/

/-- The paragraph of Schedule 1 under which the application is made
(r 67.4(5) table). -/
inductive Para
  | p5
  | p6_4
  | p8
  | p9_4
  | p9_5
  | p9_6
  | p9_8
  | p9_10
  | p10
  | p11
  deriving DecidableEq, Repr

/-- Whose money or post the application concerns (paragraphs 5 and 10). -/
inductive Holder
  | individualSolicitor
  | firm
  | llpOrOtherCorporation
  deriving DecidableEq, Repr

/-- The defendants named in the r 67.4(5) table. -/
inductive Defendant
  | theSolicitor
  | everyPartner
  | theLLPOrCorporation
  | lawSociety
  /-- Paras 8, 9(4)–(6): the person against whom the Society seeks an order. -/
  | personAgainstWhomOrderSought
  /-- Para 9(10): the person from whom the Society took the documents. -/
  | personFromWhomDocumentsTaken
  /-- Para 11: the trustee to be replaced and any co-trustees. -/
  | trusteeAndCoTrustees
  deriving DecidableEq, Repr

def Holder.defendant : Holder → Defendant
  | .individualSolicitor => .theSolicitor
  | .firm => .everyPartner
  | .llpOrOtherCorporation => .theLLPOrCorporation

/-- r 67.4(5): who must be made a defendant. -/
def defendant (p : Para) (h : Holder) : Defendant :=
  match p with
  | .p5 | .p10 => h.defendant
  | .p6_4 | .p9_8 => .lawSociety
  | .p8 | .p9_4 | .p9_5 | .p9_6 => .personAgainstWhomOrderSought
  | .p9_10 => .personFromWhomDocumentsTaken
  | .p11 => .trusteeAndCoTrustees

/-- Under paras 6(4) and 9(8) (applications to the High Court by a person
served with a notice by the Society) the Law Society is the defendant,
whoever the solicitor is. -/
theorem society_defends_challenges (h : Holder) :
    defendant .p6_4 h = .lawSociety ∧ defendant .p9_8 h = .lawSociety := ⟨rfl, rfl⟩

/-- r 67.4(5): on a para 5 application about money held for a firm, every
partner must be made a defendant. -/
theorem firm_money_every_partner : defendant .p5 .firm = .everyPartner := rfl

/-- r 67.4(3): on issue under para 6(4) or 9(8) the court gives directions
and fixes a hearing date immediately. -/
def immediateDirections : Para → Bool
  | .p6_4 | .p9_8 => true
  | _ => false

/-- r 67.4(1)–(4): a Schedule 1 claim in the High Court. -/
structure Schedule1Claim where
  para : Para
  /-- (1)(a) in a Business List of the Business and Property Division. -/
  businessList : Bool
  /-- (4) an order under Schedule 1 has already been made between the same
  parties. -/
  earlierOrderSameParties : Bool
  vehicle : Vehicle
  /-- (2) the heading states that the claim relates to a solicitor and is
  made under Schedule 1. -/
  headingOk : Bool
  deriving DecidableEq, Repr

/-- r 67.4(1), (2), (4).

Modelling choice: under (4) a later application "may be made" by Part 23,
so a fresh Part 8 claim remains permissible; the heading requirement (2)
attaches to a claim form only. -/
abbrev Schedule1Claim.ok (c : Schedule1Claim) : Prop :=
  c.businessList = true
    ∧ (c.vehicle = .part23ApplicationNotice → c.earlierOrderSameParties = true)
    ∧ (c.vehicle = .part8ClaimForm → c.headingOk = true)

/-- r 67.4(1)(b), (4): a first Schedule 1 application cannot be made by
Part 23 application. -/
theorem first_application_part8 (c : Schedule1Claim) (h : c.earlierOrderSameParties = false)
    (hv : c.vehicle = .part23ApplicationNotice) : ¬ c.ok := by
  rintro ⟨-, h', -⟩; rw [h' hv] at h; cases h

/-- r 67.4(6): after the Society has issued a para 5 application, the court
may on the Society's application make an interim order to last until the
hearing, and order an objecting defendant to file and serve evidence showing
cause. The power exists only for para 5 applications already issued. -/
abbrev interimOrderPowerExists (p : Para) (issued applicationBySociety : Bool) : Prop :=
  p = .p5 ∧ issued = true ∧ applicationBySociety = true

/-! ## Examples -/

/-- A £4,200 bill for contentious County Court work may be assessed in the
County Court; a £5,000.01 bill may not. -/
example : (⟨true, 420000⟩ : AssessmentClaim).permittedCourts = [.countyCourt, .highCourt] := by
  decide
example : (⟨true, 500000⟩ : AssessmentClaim).permittedCourts = [.countyCourt, .highCourt] := by
  decide
example : (⟨true, 500001⟩ : AssessmentClaim).permittedCourts = [.highCourt] := by decide

/-- Where the post is addressed to an LLP, the LLP is the defendant to a
para 10 application. -/
example : defendant .p10 .llpOrOtherCorporation = .theLLPOrCorporation := rfl

end Part67
end CPR
