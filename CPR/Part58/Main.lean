import CPR.Part15.Rest
import CPR.Part12.Rest
import CPR.Part06.OutOfJurisdiction
import CPR.Part11.Main
import CPR.Part08.Main
import CPR.Part14.Main
import CPR.Part16.Main
import CPR.Part29.Main
import CPR.Part30.Main
import CPR.Part40.Main
import CPR.Part07.Rest

/-!
# CPR Part 58: Commercial Court

Sources: <https://www.legislation.gov.uk/uksi/1998/3132/part/58> (stated to be
up to date with all changes in force on or before 14 December 2026; this is
the text modelled) compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part58>
(page "Updated: Sunday, 1 October 2023", although it already contains the
r 58.16 inserted from 1 October 2026 by S.I. 2026/817).

Differences between the two texts (none of substance):
* r 58.4(2): legislation.gov.uk reads "Rule 30.5 applies applies";
  justice.gov.uk "Rule 30.5 applies", which is the law. S.I. 2005/3515, r 14
  (6 April 2006), substituted "Rule 30.5 applies" for the whole phrase "Rule
  30.5(3) applies", so the second "applies" is a legislation.gov.uk editorial
  error [QA r58-4-2] (the same error is in r 59.3).
* r 58.9: justice.gov.uk numbers the single paragraph "(1)"; legislation.gov.uk
  has no paragraph number [QA b3-part58].
* r 58.16: justice.gov.uk prints no heading in the body (the contents table
  has "Enforcement"); legislation.gov.uk has the heading [QA b3-part58].
* Punctuation only: the dash in the r 58.14 heading, the full stop in the
  bracketed note to r 58.4 [QA b3-part58].

Several rules defer to Practice Direction 58 (e.g. the fixing of the CMC
in r 58.13(3)). PD 58 is modelled in `CPR/PD/PD58.lean`.

| Rule | Subject | Status |
|---|---|---|
| r 58.1 | Scope; "commercial claim" (a)–(k) | formalised |
| r 58.2 | The commercial list is a specialist list; judge in charge | structural |
| r 58.3 | CPR apply unless Part 58 or a PD provides otherwise | structural |
| r 58.4 | Starting in the list; r 30.5 transfers, Commercial Court judge may transfer to any specialist list | formalised |
| r 58.5 | Claim form: particulars to follow (statement, r 7.8(1) pack, 28 days after AoS, r 7.4(2) disapplied); no statement of value; interest | formalised |
| r 58.6 | Acknowledgment of service in every case; 14 days after service of the claim form; out of the jurisdiction | formalised (periods under rr 6.12(3), 6.37(5) and PD 6B taken as inputs) |
| r 58.7 | Part 11: application within 28 days after AoS; particulars not needed before the hearing | formalised |
| r 58.8 | Default judgment without particulars; r 12.7(1)(a) read as the claim form | formalised |
| r 58.9 | Part admission of a specified sum: application under Part 14; rr 14.2, 14.6(5)–(7) disapplied | formalised |
| r 58.10 | Reply 21 days after service of the defence; defence period out of the jurisdiction (28 days where particulars follow the AoS) | formalised |
| r 58.11 | Court may order the claim to proceed without statements of case | formalised (as a power that always exists, compared with r 16.8) |
| r 58.12 | Part 8: defendant's evidence within 28 days after AoS | formalised |
| r 58.13 | Multi-track; Part 26 disapplied; only rr 29.2(1A), 29.3(2), 29.5 (less 29.5(1)(c)) apply; CMC; directions | formalised ((3) "as soon as practicable" and PD 58 fixing structural) |
| r 58.14 | Ships papers on specific disclosure applications by underwriters | formalised (condition for the power; (2) terms structural) |
| r 58.15 | Judgments and orders drawn up by the parties; consent order drafts; r 40.6 disapplied | formalised |
| r 58.16 | Enforcement of money judgments by a KBD Master or District Judge | formalised |

Counts (16 rules): formalised 14, partial 0, structural 2 (rr 58.2, 58.3),
omitted/revoked 0.

Relationships proved with the general rules: the commercial acknowledgment
deadline is never later than r 10.3's; the commercial defence deadline is
never earlier than r 15.4's; r 58.7 is at least as generous as r 11(4);
r 58.12 at least as generous as r 8.5(3); default judgment available under
Part 12 is available in the commercial list, and sometimes earlier; the
commercial version of r 29.5 permits every agreed variation that r 29.5
permits, and more; r 58.11 extends r 16.8; all Part 58 time limits remain
variable by written agreement under r 2.11, while r 29.5 (applied by
r 58.13(2)(b)) still is not.
-/

namespace CPR
namespace Part58

open Date Part02

/-! ## r 58.1: scope and "commercial claim" -/

/-- r 58.1(1): Part 58 applies to claims in the Commercial Court of the
Business and Property Division. -/
abbrev partApplies (inCommercialCourt : Bool) : Prop := inCommercialCourt = true

/-- r 58.1(2)(a)–(k): the matters a commercial claim includes claims
"relating to". -/
inductive Subject
  /-- (a) a business document or contract. -/
  | businessDocumentOrContract
  /-- (b) the export or import of goods. -/
  | exportOrImport
  /-- (c) the carriage of goods by land, sea, air or pipeline. -/
  | carriageOfGoods
  /-- (d) the exploitation of oil and gas reserves or other natural resources. -/
  | naturalResources
  /-- (e) insurance and re-insurance. -/
  | insurance
  /-- (f) banking and financial services. -/
  | bankingAndFinancialServices
  /-- (g) the operation of markets and exchanges. -/
  | marketsAndExchanges
  /-- (h) the purchase and sale of commodities. -/
  | commodities
  /-- (i) the construction of ships. -/
  | shipConstruction
  /-- (j) business agency. -/
  | businessAgency
  /-- (k) arbitration. -/
  | arbitration
  deriving DecidableEq, Repr

namespace Subject

def all : List Subject :=
  [businessDocumentOrContract, exportOrImport, carriageOfGoods, naturalResources, insurance,
    bankingAndFinancialServices, marketsAndExchanges, commodities, shipConstruction,
    businessAgency, arbitration]

theorem mem_all (s : Subject) : s ∈ all := by cases s <;> decide

theorem all_length : all.length = 11 := rfl

end Subject

/-- The facts that decide whether a claim is a "commercial claim". -/
structure ClaimFacts where
  /-- The claim arises out of the transaction of trade and commerce. -/
  tradeAndCommerce : Bool
  /-- The listed matters (r 58.1(2)(a)–(k)) the claim relates to. -/
  relatesTo : List Subject
  deriving Repr

/-- r 58.1(2): a commercial claim.

Modelling choice: "includes any claim relating to" (a)–(k) is read as
bringing every claim relating to a listed matter within the definition,
whether or not it would otherwise be said to arise out of trade and
commerce. -/
abbrev ClaimFacts.isCommercialClaim (c : ClaimFacts) : Prop :=
  c.tradeAndCommerce = true ∨ c.relatesTo ≠ []

/-- A claim on a re-insurance treaty is a commercial claim (r 58.1(2)(e)). -/
theorem insurance_commercial (c : ClaimFacts) (h : Subject.insurance ∈ c.relatesTo) :
    c.isCommercialClaim := by
  right; intro he; rw [he] at h; cases h

/-! ## rr 58.2–58.4: the commercial list -/

/-- r 58.2: the commercial list, a specialist list for claims proceeding in
the Commercial Court, with one of the Commercial Court judges in charge
(structural). -/
structure CommercialList where
  judgeInCharge : String

/-- r 58.3: a general rule or practice direction applies to a claim in the
commercial list unless Part 58 or a practice direction provides otherwise
(structural). -/
abbrev generalRuleApplies (displacedByPart58OrPD : Bool) : Prop :=
  displacedByPart58OrPD = false

/-- r 58.4(1): a commercial claim may be started in the commercial list. -/
abbrev mayStartInList (c : ClaimFacts) : Prop := c.isCommercialClaim

/-- A transfer to or from a specialist list, for r 58.4(2). -/
structure Transfer where
  /-- The r 30.5 facts. -/
  general : Part30.ListTransfer
  /-- The claim is transferred out of the commercial list. -/
  fromCommercialList : Bool
  /-- The order is made by a Commercial Court judge. -/
  byCommercialCourtJudge : Bool

/-- r 58.4(2): r 30.5 applies, except that a Commercial Court judge may
order a claim to be transferred to any other specialist list.
(legislation.gov.uk prints "[Rule 30.5 applies] applies to claims in the
commercial list", the second "applies" left over from the words that
S.I. 2005/3515, r 14, replaced [QA r58-4-2].)

Modelling choice: the exception is read as a free-standing power, not
subject to the r 30.5(4) consent requirement for transfers between lists of
the Business and Property Division. -/
abbrev Transfer.valid (t : Transfer) : Prop :=
  t.general.valid ∨ (t.fromCommercialList = true ∧ t.byCommercialCourtJudge = true)

/-- Whatever r 30.5 permits remains permitted. -/
theorem Transfer.valid_of_general (t : Transfer) (h : t.general.valid) : t.valid := .inl h

/-- A Commercial Court judge may send a claim to another Business and
Property list even without the consent r 30.5(4) would require. -/
example : Transfer.valid ⟨⟨true, true, false⟩, true, true⟩ ∧
    ¬ Part30.ListTransfer.valid ⟨true, true, false⟩ := by decide

/-! ## r 58.5: claim form and particulars of claim -/

/-- The claim form, for r 58.5. -/
structure ClaimForm where
  /-- Particulars are contained in or served with the claim form. -/
  particularsWithClaimForm : Bool
  /-- r 58.5(1)(a): the claim form states that, if an acknowledgment
  indicating an intention to defend is filed, particulars will follow. -/
  statesParticularsWillFollow : Bool
  /-- r 58.5(1)(b): the forms that accompany the claim form on service. -/
  responsePack : Part07.ResponsePack
  /-- r 58.5(2): whether a statement of value is included (not required). -/
  statementOfValue : Bool
  /-- r 58.5(3): the claimant claims interest. -/
  claimsInterest : Bool
  /-- r 58.5(3)(a): the claim form states that interest is claimed. -/
  interestStatement : Bool
  /-- r 58.5(3)(b): the claim form gives the r 16.4(2) details. -/
  interestDetails : Bool
  deriving Repr

/-- r 58.5(1)(a)–(b), (3) as they bear on the claim form. -/
abbrev ClaimForm.compliant (c : ClaimForm) : Prop :=
  (c.particularsWithClaimForm = false →
      c.statesParticularsWillFollow = true ∧ c.responsePack.complete false)
  ∧ (c.claimsInterest = true → c.interestStatement = true ∧ c.interestDetails = true)

/-- r 58.5(2): whether or not a statement of value is included makes no
difference to compliance. -/
theorem statementOfValue_irrelevant (c : ClaimForm) (b : Bool) :
    c.compliant ↔ ({ c with statementOfValue := b } : ClaimForm).compliant := Iff.rfl

/-- r 58.5(1)(c): the last day for serving particulars of claim that are to
follow: 28 days after the filing of an acknowledgment of service indicating
an intention to defend. -/
def particularsLastDay (aosFiled : Date) : Date := aosFiled + 28

/-- r 58.5(1)(c).

Modelling choice: "within 28 days of the filing" is read as "within 28 days
after" it (r 2.8, clear days). r 58.5(1)(c) displaces the 14 days of
r 7.4(1)(b), and r 58.5(1)(d) disapplies the r 7.4(2) long-stop, so nothing
here refers to the date of issue. -/
abbrev particularsInTime (cal : Calendar) (aosFiled served : Date) : Prop :=
  withinDaysAfter cal 28 aosFiled served

theorem particularsInTime_iff (cal : Calendar) (aos d : Date) :
    particularsInTime cal aos d ↔ aos.num ≤ d.num ∧ d.num ≤ (particularsLastDay aos).num := by
  rw [particularsInTime, withinDaysAfter_long cal (by decide)]
  simp [particularsLastDay]

/-- r 58.5(1)(d): with r 7.4(2) disapplied, particulars may be served after
the last day for serving the claim form. Claim form issued Friday
2 January 2026 and served Thursday 30 April 2026 (the r 7.5 last day is
2 May); acknowledgment filed Thursday 14 May; particulars served Thursday
11 June: in time under r 58.5(1)(c), out of time under r 7.4. -/
example :
    particularsInTime Calendar.englandWales (ofYMD 2026 5 14) (ofYMD 2026 6 11) ∧
    ¬ Part07.particularsInTime Calendar.englandWales (ofYMD 2026 1 2) (ofYMD 2026 4 30)
      (.servedLater (ofYMD 2026 6 11)) := by
  decide

/-! ## r 58.6: acknowledgment of service -/

/-- How the claim form was served, for the periods of rr 58.6 and 58.10(2). -/
inductive Service
  | withinJurisdiction
  /-- Served in Scotland or Northern Ireland under r 6.32: r 6.35(2). -/
  | scotlandOrNI
  /-- Otherwise served out of the jurisdiction, or on the agent of an
  overseas defendant: the periods (in days) for an acknowledgment and a
  defence under r 6.12(3), r 6.35(3)–(5) (PD 6B) or r 6.37(5). -/
  | outOther (aosDays defenceDays : Nat)
  deriving DecidableEq, Repr

/-- r 58.6(2)–(3): the acknowledgment period, in days after service of the
claim form. -/
def aosPeriod : Service → Nat
  | .withinJurisdiction => 14
  | .scotlandOrNI => Part06.period635 false .acknowledgment
  | .outOther a _ => a

/-- r 58.6(1): a defendant must file an acknowledgment of service in every
case, unlike r 10.1(3). -/
abbrev mustAcknowledge : Prop := True

/-- r 58.6(2)–(3): the last day for the acknowledgment. The period always
runs from service of the claim form, even where particulars are to follow. -/
def aosDeadlineFor (s : Service) (claimFormServed : Date) : Date :=
  claimFormServed + aosPeriod s

/-- r 58.6(2): the ordinary case. -/
def aosDeadline (claimFormServed : Date) : Date := aosDeadlineFor .withinJurisdiction claimFormServed

theorem aosInTime_iff (cal : Calendar) (cf d : Date) :
    withinDaysAfter cal 14 cf d ↔ cf.num ≤ d.num ∧ d.num ≤ (aosDeadline cf).num := by
  rw [withinDaysAfter_long cal (by decide)]
  simp [aosDeadline, aosDeadlineFor, aosPeriod]

/-- **r 58.6 against r 10.3**: the commercial acknowledgment deadline is
never later than the general one (particulars are never served before the
claim form), and it is the same where particulars are served with the claim
form. -/
theorem aosDeadline_le_part10 (cf : Date) (p : Part07.Particulars)
    (hp : cf.num ≤ (Part10.periodStart cf p).num) :
    (aosDeadline cf).num ≤ (Part10.deadline cf p).num := by
  simp [aosDeadline, aosDeadlineFor, aosPeriod, Part10.deadline]; omega

theorem aosDeadline_eq_part10 (cf : Date) :
    aosDeadline cf = Part10.deadline cf .withClaimForm := rfl

/-- Where particulars follow `k` days after the claim form, the commercial
defendant must acknowledge `k` days sooner than under r 10.3(1)(a). -/
theorem aosDeadline_earlier (cf : Date) (k : Nat) :
    (Part10.deadline cf (.servedLater (cf + k))).num = (aosDeadline cf).num + k := by
  simp [aosDeadline, aosDeadlineFor, aosPeriod, Part10.deadline, Part10.periodStart]; omega

/-- r 58.6(3) with r 6.35(2): a defendant served in Scotland or Northern
Ireland has 21 days from service of the claim form, 7 more than one served
in England and Wales. -/
theorem aos_scotland (cf : Date) :
    (aosDeadlineFor .scotlandOrNI cf).num = (aosDeadline cf).num + 7 := by
  simp [aosDeadline, aosDeadlineFor, aosPeriod, Part06.period635]

/-! ## r 58.7: disputing the court's jurisdiction -/

/-- r 58.7(2): the last day for an application under r 11(1): 28 days after
filing the acknowledgment (instead of the 14 days of r 11(4)(a)). -/
def jurisdictionApplicationLastDay (aos : Date) : Date := aos + 28

abbrev jurisdictionApplicationInTime (cal : Calendar) (aos d : Date) : Prop :=
  withinDaysAfter cal 28 aos d

theorem jurisdictionApplicationInTime_iff (cal : Calendar) (aos d : Date) :
    jurisdictionApplicationInTime cal aos d ↔
      aos.num ≤ d.num ∧ d.num ≤ (jurisdictionApplicationLastDay aos).num := by
  rw [jurisdictionApplicationInTime, withinDaysAfter_long cal (by decide)]
  simp [jurisdictionApplicationLastDay]

/-- r 58.7(2) gives 14 more days than r 11(4)(a). -/
theorem jurisdiction_fourteen_more (aos : Date) :
    (jurisdictionApplicationLastDay aos).num = (Part11.applicationLastDay aos).num + 14 := by
  simp [jurisdictionApplicationLastDay, Part11.applicationLastDay]

/-- Every application in time under r 11(4)(a) is in time under r 58.7(2). -/
theorem jurisdiction_general_in_time (cal : Calendar) (aos d : Date)
    (h : Part11.applicationInTime cal aos d) : jurisdictionApplicationInTime cal aos d := by
  rw [Part11.applicationInTime_iff] at h
  rw [jurisdictionApplicationInTime_iff]
  have := jurisdiction_fourteen_more aos
  omega

/-- r 58.7(3): whether the claimant must serve particulars before the hearing
of the jurisdiction application. It need not if the acknowledgment indicates
an intention to dispute jurisdiction. -/
def particularsRequiredBeforeHearing (aosDisputesJurisdiction : Bool) : Bool :=
  !aosDisputesJurisdiction

/-! ## r 58.8: default judgment

The model reuses `Part12.Claim`. Only the acknowledgment deadline changes: under
r 58.6(2) it runs from service of the claim form, and by r 58.8(1) the
claimant need not serve particulars before obtaining judgment in default of
acknowledgment. The defence deadline is `Part12.Claim.defenceDeadline` (the
r 15.4(1)(b) period, the defendant always acknowledging under r 58.6(1)).
-/

namespace DJ

open Part12

/-- r 12.3(1) read with rr 58.6(2), 58.8(1). -/
abbrev defaultOfAcknowledgment (c : Claim) (t : Date) : Prop :=
  c.aosBy t = false ∧ c.defenceBy t = false ∧ (aosDeadline c.claimFormServed).num < t.num

/-- r 12.2, r 12.3 and r 6.17(2)(b), as modified by r 58.8(1). -/
abbrev mayObtainDefaultJudgment (c : Claim) (t : Date) : Prop :=
  c.exclusions.any = false
  ∧ (c.claimantServed = true → c.certificateOfServiceFiled = true)
  ∧ (defaultOfAcknowledgment c t ∨ c.defaultOfDefence t)
  ∧ c.bars.any c.moneyClaim = false

/-- Wherever Part 12 would allow default judgment, so does Part 58 (the
particulars being served no earlier than the claim form). -/
theorem of_general (c : Claim) (t : Date)
    (hp : c.claimFormServed.num ≤ (Part10.periodStart c.claimFormServed c.particulars).num)
    (h : c.mayObtainDefaultJudgment t) : mayObtainDefaultJudgment c t := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨h1, h2, ?_, h4⟩
  rcases h3 with ⟨a, b, d⟩ | h3
  · have := aosDeadline_le_part10 c.claimFormServed c.particulars hp
    exact .inl ⟨a, b, by simp only [Claim.aosDeadline] at d; omega⟩
  · exact .inr h3

/-- **r 58.8(1)**: where particulars are to follow and have not been served,
the general rules give no default judgment until 14 days after they are
served ... -/
theorem general_waits_for_particulars (c : Claim) (t d : Date)
    (hp : c.particulars = .servedLater d) (ht : t.num ≤ d.num + 14) :
    ¬ c.mayObtainDefaultJudgment t := by
  apply Claim.no_default_before_aos_deadline
  simp [Claim.aosDeadline, Part10.deadline, Part10.periodStart, hp]; omega

/-- ... but in the commercial list judgment in default of acknowledgment is
available 15 days after service of the claim form. Claim form deemed served
Monday 5 January 2026, no acknowledgment, certificate of service filed;
particulars would follow on 2 February. On Tuesday 20 January the commercial
claimant may have judgment; under the general rules it may not. -/
example :
    let c : Claim :=
      { cal := Calendar.englandWales, issued := ofYMD 2026 1 2,
        claimFormServed := ofYMD 2026 1 5, particulars := .servedLater (ofYMD 2026 2 2),
        aosFiledOn := none, defenceFiledOn := none, defenceExtension := Part15.Extension.none,
        moneyClaim := true, exclusions := ⟨false, false, false⟩,
        bars := ⟨false, false, false, false⟩, claimantServed := true,
        certificateOfServiceFiled := true }
    mayObtainDefaultJudgment c (ofYMD 2026 1 20) ∧ ¬ c.mayObtainDefaultJudgment (ofYMD 2026 1 20) := by
  decide

/-- No default judgment in the commercial list until the acknowledgment
period (14 days after service of the claim form) has expired. -/
theorem none_before_aos_deadline (c : Claim) (t : Date)
    (hp : c.claimFormServed.num ≤ (Part15.particularsServed c.claimFormServed c.particulars).num)
    (h : t.num ≤ (aosDeadline c.claimFormServed).num) : ¬ mayObtainDefaultJudgment c t := by
  rintro ⟨-, -, (⟨-, -, h'⟩ | ⟨-, -, h'⟩), -⟩
  · omega
  · simp only [Claim.defenceDeadline, Part15.deadline, Part15.period, add_num, aosDeadline,
      aosDeadlineFor, aosPeriod, ite_true] at *
    omega

/-- A commercial defendant who acknowledges within 14 days of service of the
claim form and defends within the r 15.4(1)(b) period (as extended under
r 15.5) can never suffer default judgment. -/
theorem diligent_defendant_safe (c : Claim) (a d : Date)
    (ha : c.aosFiledOn = some a) (ha' : a.num ≤ (aosDeadline c.claimFormServed).num)
    (hd : c.defenceFiledOn = some d) (hd' : d.num ≤ c.defenceDeadline.num) :
    ∀ t, ¬ mayObtainDefaultJudgment c t := by
  rintro t ⟨-, -, (⟨h1, -, h3⟩ | ⟨-, h2, h3⟩), -⟩
  · simp [Claim.aosBy, Claim.filedBy, ha] at h1; omega
  · simp [Claim.defenceBy, Claim.filedBy, hd] at h2; omega

/-- r 58.8(2): r 12.7(1) applies with paragraph (a) read as referring to
the claim form: interest may be included in a default judgment on request
if the claim form (not the particulars) gives the r 16.4 details. -/
def interestIncludable (i : InterestClaim) (claimFormHas16_4Details : Bool) : Bool :=
  InterestClaim.includable { i with rule16_4Details := claimFormHas16_4Details }

/-- Under r 58.5(3) the claim form must carry the details, so a compliant
claim form satisfies r 12.7(1)(a) as modified, whatever the particulars say
(or even if none have been served). -/
theorem interest_from_compliant_claim_form (cf : ClaimForm) (i : InterestClaim)
    (hc : cf.compliant) (hi : cf.claimsInterest = true) :
    interestIncludable i cf.interestDetails =
      InterestClaim.includable { i with rule16_4Details := true } := by
  rw [(hc.2 hi).2]; rfl

end DJ

/-! ## r 58.9: admissions -/

/-- r 58.9 applies where the claim is for a specified sum and the defendant
admits part of it (amounts in pence). -/
abbrev partAdmission (claimed admitted : Nat) : Prop := 0 < admitted ∧ admitted < claimed

/-- r 58.9: the rules disapplied in that case: "rules 14.2 and 14.6(5) to
(7) do not apply".

[QA r58-9-r59-8] The words disapply the whole of r 14.2, including
r 14.2(11) ("The court’s permission is required to amend or withdraw an
admission"); before 1 October 2023 r 58.9 disapplied only the part-admission
request procedure (old r 14.5). Read as written, a defendant who admits
part of a specified sum in the commercial list may withdraw the admission
without permission, while one who admits the whole may not
(`permissionToWithdrawRequired`). -/
def disappliedPart14 : List String := ["14.2", "14.6(5)", "14.6(6)", "14.6(7)"]

/-- r 58.9 read as written: whether r 14.2(11) (the court's permission to
amend or withdraw an admission) applies to an admission of `admitted` of a
specified sum of `claimed` (pence) [QA r58-9-r59-8]. -/
def permissionToWithdrawRequired (claimed admitted : Nat) : Bool :=
  !(decide (0 < admitted ∧ admitted < claimed))

/-- [QA r58-9-r59-8] On a claim for £1,000,000, a defendant who admits
£400,000 is outside r 14.2(11); one who admits the whole is within it. -/
theorem part_admitter_needs_no_permission :
    permissionToWithdrawRequired 100000000 40000000 = false ∧
      permissionToWithdrawRequired 100000000 100000000 = true := by decide

/-- r 14.2(11) does not apply to any part admission of a specified sum. -/
theorem part_admission_no_r14_2_11 (claimed admitted : Nat) (h : partAdmission claimed admitted) :
    permissionToWithdrawRequired claimed admitted = false := by
  simp [permissionToWithdrawRequired, h]

/-- r 58.9: whether the claimant may file a *request* for judgment
(r 14.2(4)). It may not on a part admission of a specified sum: r 14.2 does not apply, and the
claimant must apply under Part 14.

Modelling choice: the disapplication in r 58.9 is confined to the case the
rule describes (a part admission of a specified sum) [QA r58-9-r59-8]. -/
def requestAvailable (claimed admitted : Nat) : Bool :=
  !(decide (0 < admitted ∧ admitted < claimed)) &&
    (Part14.MoneyAdmission.specified claimed admitted).requestAvailable

theorem part_admission_needs_application (claimed admitted : Nat)
    (h : partAdmission claimed admitted) :
    requestAvailable claimed admitted = false ∧
      (Part14.MoneyAdmission.specified claimed admitted).requestAvailable = true := by
  simp [requestAvailable, Part14.MoneyAdmission.requestAvailable, h]

/-- r 58.9: a court officer's determination of the rate of payment cannot be
re-determined by a judge under r 14.6(5), nor varied under r 14.6(7). -/
def redeterminationAvailable (claimed admitted : Nat) : Bool :=
  !(decide (0 < admitted ∧ admitted < claimed))

example : requestAvailable 1000000 1000000 = true ∧ requestAvailable 1000000 400000 = false ∧
    redeterminationAvailable 1000000 400000 = false := by decide

/-! ## r 58.10: defence and reply -/

/-- r 58.10 with r 15.4(1)(b) and r 6.35: the defence period in days after
service of the particulars. Within the jurisdiction the defendant always
acknowledges (r 58.6(1)), so r 15.4(1)(b) gives 28 days. Out of the
jurisdiction r 6.35 applies, except that particulars served after the
acknowledgment give 28 days (r 58.10(2)). -/
def defencePeriod : Service → (particularsAfterAos : Bool) → Nat
  | .withinJurisdiction, _ => Part15.period true
  | _, true => 28
  | .scotlandOrNI, false => Part06.period635 true .defence
  | .outOther _ d, false => d

/-- The last day for the defence, with any r 15.5 agreed extension. -/
def defenceDeadline (s : Service) (particularsServed : Date) (particularsAfterAos : Bool)
    (ext : Part15.Extension) : Date :=
  particularsServed + (defencePeriod s particularsAfterAos + ext.days)

/-- Within the jurisdiction the commercial deadline is the r 15.4(1)(b)
deadline. -/
theorem defenceDeadline_within (cf : Date) (p : Part07.Particulars) (b : Bool)
    (ext : Part15.Extension) :
    defenceDeadline .withinJurisdiction (Part15.particularsServed cf p) b ext =
      Part15.deadline cf p true ext := rfl

/-- **r 58.10 against r 15.4**: the commercial defence deadline is never
earlier than the general one, whether or not a defendant under the general
rules would have acknowledged service. -/
theorem defenceDeadline_ge_part15 (cf : Date) (p : Part07.Particulars) (aos b : Bool)
    (ext : Part15.Extension) :
    (Part15.deadline cf p aos ext).num ≤
      (defenceDeadline .withinJurisdiction (Part15.particularsServed cf p) b ext).num := by
  rw [defenceDeadline_within]
  cases aos
  · have := Part15.aos_adds_fourteen cf p ext; omega
  · exact Nat.le_refl _

/-- Where particulars follow the acknowledgment, the defendant has 28 days
however the claim form was served. -/
theorem after_aos_uniform (s : Service) : defencePeriod s true = 28 := by
  cases s <;> rfl

/-- r 58.10(2) against r 6.35(2)(b): a defendant in Scotland or Northern
Ireland who receives the particulars after acknowledging gets 7 days less
than r 6.35 would give. -/
theorem scotland_after_aos_shorter :
    defencePeriod .scotlandOrNI true + 7 = Part06.period635 true .defence := rfl

/-- The whole commercial timetable where particulars are to follow:
acknowledgment within 14 days of service of the claim form, particulars
within 28 days after it, defence within 28 days after those (plus any r 15.5
extension, at most 28): the defence is never due more than 98 days after
service of the claim form, or 70 days without an agreed extension. -/
theorem defence_due_within_98_days (cf a ps : Date) (ext : Part15.Extension)
    (ha : a.num ≤ (aosDeadline cf).num) (hps : ps.num ≤ (particularsLastDay a).num) :
    (defenceDeadline .withinJurisdiction ps true ext).num ≤ cf.num + 70 + ext.days ∧
      (defenceDeadline .withinJurisdiction ps true ext).num ≤ cf.num + 98 := by
  have := ext.le_28
  simp [defenceDeadline, defencePeriod, Part15.period, aosDeadline, aosDeadlineFor, aosPeriod,
    particularsLastDay] at *
  omega

/-- A commercial reply (r 58.10(1), modifying r 15.8(a)). -/
structure Reply where
  filedOn : Date
  /-- Each other party, with the date (if any) the reply was served on it. -/
  service : List (String × Option Date)
  deriving Repr

/-- r 58.10(1): the last day for filing and serving a reply: 21 days after
service of the defence. -/
def replyLastDay (defenceServed : Date) : Date := defenceServed + 21

/-- r 58.10(1): the reply is filed, and served on all other parties, within
21 days after service of the defence. Unlike r 15.8(a) this has nothing to
do with a directions questionnaire (Part 26 does not apply, r 58.13(1)). -/
abbrev Reply.inTime (cal : Calendar) (defenceServed : Date) (r : Reply) : Prop :=
  withinDaysAfter cal 21 defenceServed r.filedOn ∧
    ∀ s ∈ r.service, ∃ d, s.2 = some d ∧ withinDaysAfter cal 21 defenceServed d

theorem replyFiledInTime_iff (cal : Calendar) (ds d : Date) :
    withinDaysAfter cal 21 ds d ↔ ds.num ≤ d.num ∧ d.num ≤ (replyLastDay ds).num := by
  rw [withinDaysAfter_long cal (by decide)]
  simp [replyLastDay]

/-- Defence served Friday 6 March 2026: a reply filed and served on Friday
27 March is in time; one served on the other party on Saturday 28 March is
not. -/
example :
    Reply.inTime Calendar.englandWales (ofYMD 2026 3 6)
      ⟨ofYMD 2026 3 27, [("D", some (ofYMD 2026 3 27))]⟩ ∧
    ¬ Reply.inTime Calendar.englandWales (ofYMD 2026 3 6)
      ⟨ofYMD 2026 3 27, [("D", some (ofYMD 2026 3 28))]⟩ := by
  decide

/-! ## r 58.11: statements of case -/

/-- r 58.11: the court may order a claim to proceed without the filing or
service of statements of case "at any time before or after the issue of the
claim form": the power always exists. `issued` is the date of issue, if any. -/
abbrev mayDispenseWithStatementsOfCase (_issued : Option Date) (_today : Date) : Prop := True

/-- r 58.11 extends r 16.8: whenever r 16.8 would allow it, so does r 58.11,
and r 58.11 allows it even before issue, when r 16.8 cannot. -/
theorem dispense_extends_16_8 (b : Bool) (i s t : Date)
    (_h : Part16.mayDispenseWithStatements b i s) : mayDispenseWithStatementsOfCase (some i) t :=
  trivial

example : mayDispenseWithStatementsOfCase none (ofYMD 2026 1 5) ∧
    ¬ Part16.mayDispenseWithStatements false (ofYMD 2026 1 5) (ofYMD 2026 1 6) := by decide

/-! ## r 58.12: Part 8 claims -/

/-- r 58.12: the last day for a Part 8 defendant's written evidence: 28 days
after filing the acknowledgment (instead of r 8.5(3)). -/
def part8EvidenceLastDay (aos : Date) : Date := aos + 28

/-- **r 58.12 against r 8.5(3), (9)**: the commercial period is never shorter
than the general one, even with the maximum agreed extension. -/
theorem part8_evidence_ge_general (aos D : Date) (j : Part08.Jurisdiction)
    (ext : Part08.Agreement 14) (h : Part08.defendantEvidenceDeadline aos j ext = some D) :
    D.num ≤ (part8EvidenceLastDay aos).num := by
  have := ext.le_max
  cases j <;> simp only [Part08.defendantEvidenceDeadline, Option.some.injEq,
    reduceCtorEq] at h <;> subst h <;> simp [part8EvidenceLastDay] <;> omega

/-! ## r 58.13: case management -/

/-- r 58.13(1): every claim in the commercial list is treated as allocated
to the multi-track (and Part 26 does not apply). -/
def track : Track := .multi

theorem part29_scope : Part29.partApplies track := rfl

/-- r 58.13(2): the only provisions of Part 29 that apply. -/
def part29Applied : List String := ["29.3(2)", "29.5", "29.2(1A)"]

def part29Applies (r : String) : Bool := part29Applied.contains r

example : part29Applies "29.5" = true ∧ part29Applies "29.6" = false ∧
    part29Applies "29.2(1)" = false := by decide

/-- r 58.13(2)(b): r 29.5 applies "with the exception of rule 29.5(1)(c)":
the date for return of a pre-trial check list is not a protected date. -/
def protectedInList (e : Part29.ProtectedEvent) : Bool := e != .checklistReturn

/-- r 29.5(2) as applied: whether the agreed date would make it necessary to
vary a protected date. -/
def requiresProtectedChange (tt : Part29.Timetable) (s : Part29.Step) (d : Date) : Bool :=
  s.mustPrecede.any (fun c => protectedInList c.1 && Part29.breaches tt d c)

/-- r 29.5 (less (1)(c)) with r 2.11: when the parties may vary a date by
written agreement in the commercial list.

Modelling choice: a date fixed for return of a pre-trial check list, no
longer protected, falls under r 2.11 like any other date fixed by the court,
and may be varied by written agreement. -/
abbrev permitted (tt : Part29.Timetable) (v : Part29.AgreedVariation) : Prop :=
  match v.target with
  | .protectedDate e => protectedInList e = false ∧ v.inWriting = true
  | .step s =>
    v.inWriting = true ∧ s.limit.variableByAgreement = true ∧
      requiresProtectedChange tt s v.newDate = false

instance (tt : Part29.Timetable) (v : Part29.AgreedVariation) : Decidable (permitted tt v) := by
  unfold permitted
  cases v.target <;> infer_instance

/-- Every variation r 29.5 permits is permitted in the commercial list. -/
theorem permitted_of_general (tt : Part29.Timetable) (v : Part29.AgreedVariation)
    (h : v.permitted tt) : permitted tt v := by
  obtain ⟨tgt, d, w⟩ := v
  cases tgt with
  | protectedDate e => exact absurd h (Part29.protected_needs_application tt e d w)
  | step s =>
    rw [Part29.step_permitted_iff] at h
    obtain ⟨h1, h2, h3⟩ := h
    refine ⟨h1, h2, ?_⟩
    simp only [requiresProtectedChange, List.any_eq_false, Bool.and_eq_true, not_and]
    intro c hc _ hb
    rw [h3 c hc] at hb
    cases hb

/-- The trial, the trial period, the CMC and the pre-trial review remain
protected: the parties can never vary them by agreement. -/
theorem trial_still_protected (tt : Part29.Timetable) (e : Part29.ProtectedEvent) (d : Date)
    (w : Bool) (he : e ≠ .checklistReturn) :
    ¬ permitted tt ⟨.protectedDate e, d, w⟩ := by
  rintro ⟨h, -⟩
  cases e <;> simp_all [protectedInList]

/-- The two regimes differ in one case. A step that must be done by the
check-list date can be moved past it by agreement in the commercial list,
but not under r 29.5. -/
example :
    let tt : Part29.Timetable :=
      ⟨none, none, some (ofYMD 2026 6 1), some (ofYMD 2026 9 7), none⟩
    let s : Part29.Step := ⟨ofYMD 2026 5 15, ⟨.courtOrder, false, false⟩,
      [(.checklistReturn, 0), (.trial, 28)]⟩
    permitted tt ⟨.step s, ofYMD 2026 6 10, true⟩ ∧
      ¬ Part29.AgreedVariation.permitted tt ⟨.step s, ofYMD 2026 6 10, true⟩ := by
  decide

/-- r 58.13(4): the court may give case management directions at the case
management conference or at any hearing at which the parties are
represented. -/
abbrev mayGiveDirections (atCMC partiesRepresented : Bool) : Prop :=
  atCMC = true ∨ partiesRepresented = true

/-! ## r 2.11 and the Part 58 time limits -/

/-- The time limits Part 58 itself sets. -/
def ownTimeLimits : List TimeLimit :=
  [⟨.rule "58.5", false, false⟩, ⟨.rule "58.6", false, false⟩, ⟨.rule "58.7", false, false⟩,
    ⟨.rule "58.10", false, false⟩, ⟨.rule "58.12", false, false⟩]

/-- Absent a court order, every Part 58 time limit may be varied by written
agreement under r 2.11 (Part 58 does not provide otherwise) ... -/
theorem own_limits_variable : ownTimeLimits.all (·.variableByAgreement) = true := by decide

/-- ... but r 29.5, which r 58.13(2)(b) applies, is one of the rules the
r 2.11 note excludes. -/
theorem r29_5_not_variable :
    (TimeLimit.mk (.rule "29.5") false false).variableByAgreement = false := by decide

/-! ## r 58.14: ships papers -/

/-- An application relevant to r 58.14. -/
structure ShipsPapersApplication where
  /-- The proceedings relate to a marine insurance policy. -/
  marineInsurancePolicy : Bool
  /-- The underwriters make the application. -/
  byUnderwriters : Bool
  /-- It is an application for specific disclosure under r 31.12. -/
  specificDisclosure31_12 : Bool
  deriving Repr

/-- r 58.14(1): when the court may order a party to produce all the ships
papers and to use best endeavours to obtain and disclose documents not (and
never) in its control. By r 58.14(2) the order may be made at any stage and
on terms (structural). -/
abbrev ShipsPapersApplication.mayOrder (a : ShipsPapersApplication) : Prop :=
  a.marineInsurancePolicy = true ∧ a.byUnderwriters = true ∧ a.specificDisclosure31_12 = true

theorem assured_cannot_invoke (a : ShipsPapersApplication) (h : a.byUnderwriters = false) :
    ¬ a.mayOrder := by
  rintro ⟨-, h', -⟩; simp_all

/-! ## r 58.15: judgments and orders -/

/-- r 58.15(1): who draws up a judgment or order in the commercial list.

Modelling choice: orders made on the court's own initiative, and cases where
the court has ordered otherwise (including dispensing with drawing up,
r 40.3(1)(c)), are left to the unmodified r 40.3. -/
def drafter (x : Part40.DrawingUp) : Part40.Drafter :=
  if x.ownInitiative || x.courtOrderedOtherwise || x.dispensed then x.drafter else .party

theorem parties_draw_by_default (x : Part40.DrawingUp) (h1 : x.ownInitiative = false)
    (h2 : x.courtOrderedOtherwise = false) (h3 : x.dispensed = false) : drafter x = .party := by
  simp [drafter, h1, h2, h3]

/-- Where r 40.3(1) would have the court draw up, the parties do so in the
commercial list. -/
example : let x : Part40.DrawingUp := ⟨false, false, false, false, false, false, false⟩
    x.drafter = .court ∧ drafter x = .party := by decide

/-- r 58.15(2): an application for a consent order. -/
structure ConsentApplication where
  draftIncluded : Bool
  /-- The parties to whom the proposed order relates. -/
  partiesConcerned : List String
  /-- The parties on whose behalf the draft is signed. -/
  signedOnBehalfOf : List String
  deriving Repr

abbrev ConsentApplication.compliant (a : ConsentApplication) : Prop :=
  a.draftIncluded = true ∧ ∀ p ∈ a.partiesConcerned, p ∈ a.signedOnBehalfOf

/-- r 58.15(3): r 40.6 does not apply, so a court officer can never enter a
consent judgment or order administratively. -/
abbrev officerMayEnter (_ : Part40.ConsentOrder) : Prop := False

theorem consent_needs_court (c : Part40.ConsentOrder) : ¬ officerMayEnter c := id

/-- A money consent order that r 40.6(2) would let a court officer enter. -/
example : let c : Part40.ConsentOrder := ⟨.payment, false, false, true, true, true⟩
    c.officerMayEnter ∧ ¬ officerMayEnter c := by decide

example : ConsentApplication.compliant ⟨true, ["C", "D"], ["D", "C"]⟩ ∧
    ¬ ConsentApplication.compliant ⟨true, ["C", "D"], ["C"]⟩ := by decide

/-! ## r 58.16: enforcement -/

/-- Judges who might exercise enforcement jurisdiction. -/
inductive Judge
  | commercialCourtJudge
  | kbdMaster
  | districtJudge
  | other
  deriving DecidableEq, Repr

/-- r 58.16: who may exercise jurisdiction relating to enforcement of a
Commercial Court judgment or order.

Modelling choice: r 58.16 adds to, and does not take away, the jurisdiction
of the Commercial Court judges themselves. -/
abbrev mayExerciseEnforcement (j : Judge) (forPaymentOfMoney courtOrderedOtherwise : Bool) : Prop :=
  j = .commercialCourtJudge ∨
    (forPaymentOfMoney = true ∧ courtOrderedOtherwise = false ∧
      (j = .kbdMaster ∨ j = .districtJudge))

theorem master_needs_money_judgment (o : Bool) : ¬ mayExerciseEnforcement .kbdMaster false o := by
  cases o <;> decide

example : mayExerciseEnforcement .districtJudge true false ∧
    ¬ mayExerciseEnforcement .districtJudge true true := by decide

end Part58
end CPR
