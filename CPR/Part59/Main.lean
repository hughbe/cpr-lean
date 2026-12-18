import CPR.Part58.Main

/-!
# CPR Part 59: Circuit Commercial Courts

Sources: <https://www.legislation.gov.uk/uksi/1998/3132/part/59> (stated to be
up to date with all changes in force on or before 14 December 2026; this is
the text modelled) compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part59>
(page "Updated: Sunday, 1 October 2023").

Differences between the two texts:
* r 59.9(2) and r 59.10: justice.gov.uk still says "mercantile claims" /
  "a mercantile claim"; legislation.gov.uk has "Circuit Commercial claims" /
  "a Circuit Commercial claim" (substituted from 1 October 2017 by
  S.I. 2017/889) [QA r59-9-2-r59-10]. The model uses "Circuit Commercial claim".
* r 59.1(1): justice.gov.uk "claims in Circuit Commercial Court";
  legislation.gov.uk "claims in Circuit Commercial Courts" [QA r59-1-1].
* The legislation.gov.uk contents table gives r 59.6 as "Default judgment"
  and r 59.7 as "Disputing the court’s jurisdiction"; the body (and the
  justice.gov.uk table) has them the other way round. The model follows the body.
  The swap is in S.I. 2001/4015 Sch 3 as made [QA part59-contents-r59-6-r59-7].
* r 59.3: legislation.gov.uk reads "[Rule 30.5 applies] applies with the
  modifications that—"; justice.gov.uk "Rule 30.5 applies", which is the
  law (S.I. 2005/3515, r 15, substituted the whole phrase "Rule 30.5(3)
  applies"). This is a legislation.gov.uk editorial error, as in r 58.4(2)
  [QA r59-3].
* legislation.gov.uk annotations: F8 reads "Rule 59(3)(a) substituted
  (2.10.2006)" for r 59.1(3)(a), and F20 "Word in ule 59.11(2)(b)
  substituted (6.4.2025)" [QA part59-annotations].
* r 59.8: justice.gov.uk numbers the single paragraph "(1)"; it also puts
  the r 59.1(3) definitions in single quotes [QA b3-part59].
* r 59.11(2)(a): legislation.gov.uk records the omission of the word "and"
  (2025); the justice.gov.uk text already reads that way.

Practice Direction 59 is modelled in `CPR/PD/PD59.lean`.

| Rule | Subject | Status |
|---|---|---|
| r 59.1 | Scope; when a claim may be started; definitions | formalised ((3)(a) list of courts is in PD 59) |
| r 59.2 | CPR apply unless Part 59 or a PD provides otherwise | structural |
| r 59.3 | Transfer: r 30.5 with transfers between Circuit Commercial Courts and from the Commercial Court | formalised |
| r 59.4 | Particulars to follow (statement, r 7.8(1) pack, 28 days after AoS, r 7.4(2) disapplied); interest; r 12.7(1)(a) read as the claim form | formalised |
| r 59.5 | Acknowledgment of service in every case; 14 days after service of the claim form; out of the jurisdiction | formalised (periods under rr 6.12(3), 6.37(5) and PD 6B taken as inputs) |
| r 59.6 | Part 11: application within 28 days after AoS; particulars not needed before the hearing | formalised |
| r 59.7 | Default judgment: application where no particulars and no AoS; without notice unless the court directs service | formalised |
| r 59.8 | Part admission of a specified sum: application under Part 14; rr 14.2, 14.6(5)–(7) disapplied | formalised |
| r 59.9 | Reply 21 days after service of the defence; defence period out of the jurisdiction | formalised |
| r 59.10 | Court may order the claim to proceed without statements of case | formalised (power that always exists, compared with r 16.8) |
| r 59.11 | Multi-track; Part 26 disapplied; only rr 29.2(1A), 29.3(2), 29.5 (less 29.5(1)(c)) apply; CMC; directions | formalised ((3) structural) |
| r 59.12 | Judgments and orders drawn up by the parties; consent order drafts; r 40.6 disapplied | formalised |

Counts (12 rules): formalised 11, partial 0, structural 1 (r 59.2),
omitted/revoked 0.

## Rules modelled by the Part 58 definitions

This file imports `CPR.Part58.Main`. Where a Part 59 rule is in the same
words as a Part 58 rule (apart from "Circuit Commercial claims" for "claims in
the commercial list"), the Part 59 name is an `abbrev` for the Part 58
definition of the same name (`Part59.interestIncludable` is
`Part58.DJ.interestIncludable`), and the Part 59 theorems and examples are
stated against it:

| Part 59 rule | Part 58 rule | Part 58 definitions |
|---|---|---|
| r 59.4(1)(c)–(d) | r 58.5(1)(c)–(d) | `particularsLastDay`, `particularsInTime` |
| r 59.4(3) | r 58.8(2) | `DJ.interestIncludable` |
| r 59.5 | r 58.6 | `Service`, `aosPeriod`, `mustAcknowledge`, `aosDeadlineFor`, `aosDeadline` |
| r 59.6 | r 58.7 | `jurisdictionApplicationLastDay`, `jurisdictionApplicationInTime`, `particularsRequiredBeforeHearing` |
| r 59.8 | r 58.9 | `partAdmission`, `disappliedPart14`, `requestAvailable`, `redeterminationAvailable` |
| r 59.9 | r 58.10 | `defencePeriod`, `defenceDeadline`, `Reply`, `replyLastDay`, `Reply.inTime` |
| r 59.10 | r 58.11 | `mayDispenseWithStatementsOfCase` |
| r 59.11(2), (4) | r 58.13(2), (4) | `part29Applied`, `part29Applies`, `protectedInList`, `requiresProtectedChange`, `permitted`, `mayGiveDirections` |
| r 59.12 | r 58.15 | `drafter`, `ConsentApplication`, `ConsentApplication.compliant`, `officerMayEnter` |

r 59.4(3) ("Rule 12.7(1)(a) applies with the modification that references to
the particulars of claim shall be read as if they referred to the claim form")
and r 58.8(2) ("Rule 12.7(1) applies with the modification that paragraph (a)
shall be read as if it referred to the claim form") differ in wording but
have the same effect. r 59.11(2)(a) describes r 29.3(2) as "appropriate legal
representative to attend", r 58.13(2)(a) as "legal representative to
attend"; both apply the same rule. r 59.12(1) ("of its own initiative ...
unless the court otherwise orders") and r 58.15(1) ("on its own initiative
... unless the court orders otherwise") have the same effect.

Part 59 has its own definitions where its text differs from Part 58:
r 59.1 (scope and definitions), r 59.2 (refers to Part 59), r 59.3
(transfer), r 59.4(1)–(2) (`ClaimForm`: not confined to Part 7 claims, no
statement-of-value provision), r 59.7 (`DJ.defaultOfAcknowledgment`,
`DJ.mayObtainDefaultJudgment`, `DJ.procedure`, `DJ.mustServeApplication`),
r 59.11(1) (`track`) and the list of Part 59 time limits (`ownTimeLimits`).
The default judgment conditions of r 59.7(1) coincide with those of
r 58.8(1) (`DJ.mayObtainDefaultJudgment_iff_part58`); r 59.7(2)–(3) adds the
application procedure, which Part 58 does not have.

Part 59 also differs from Part 58 as follows: r 59.4(1) is not confined to Part 7
claims; there is no statement-of-value exemption (contrast r 58.5(2)), no
Part 8 rule (r 58.12), no ships-papers rule (r 58.14) and no enforcement
rule (r 58.16); and r 59.7 requires an *application* for default judgment
where particulars have not been served and no acknowledgment filed.
-/

namespace CPR
namespace Part59

open Date Part02

/-! ## r 59.1: scope -/

/-- r 59.1(1): Part 59 applies to claims in the Circuit Commercial Courts. -/
abbrev partApplies (inCircuitCommercialCourt : Bool) : Prop := inCircuitCommercialCourt = true

/-- The facts for r 59.1(2). -/
structure ClaimFacts where
  /-- (2)(a) the claim relates to a commercial or business matter in a broad
  sense. -/
  commercialOrBusiness : Bool
  /-- (2)(b) the claim is required to proceed in another specialist list of
  the Business and Property Division. -/
  requiredInOtherBPDList : Bool
  deriving Repr

/-- r 59.1(2): a claim may *only* be started in a Circuit Commercial Court
if both conditions hold. -/
abbrev mayStart (c : ClaimFacts) : Prop :=
  c.commercialOrBusiness = true ∧ c.requiredInOtherBPDList = false

theorem other_list_excludes (c : ClaimFacts) (h : c.requiredInOtherBPDList = true) :
    ¬ mayStart c := by
  rintro ⟨-, h'⟩; simp_all

/-- r 59.1(3): a Circuit Commercial Court is a specialist list established
within a court listed in PD 59; a Circuit Commercial claim is a claim
proceeding in one; a Circuit Commercial judge is a judge authorised to sit in
one. -/
structure Court where
  /-- The court within which the list is established (PD 59). -/
  name : String
  deriving DecidableEq, Repr

/-- r 59.1(3)(b): a Circuit Commercial claim, proceeding in `court`. -/
structure CircuitCommercialClaim where
  court : Court
  deriving Repr

/-- r 59.1(3)(c). -/
abbrev isCircuitCommercialJudge (authorisedFor : List Court) (c : Court) : Prop :=
  c ∈ authorisedFor

/-- r 59.2: a general rule or practice direction applies unless Part 59 or a
practice direction provides otherwise (structural). -/
abbrev generalRuleApplies (displacedByPart59OrPD : Bool) : Prop :=
  displacedByPart59OrPD = false

/-! ## r 59.3: transfer -/

/-- Who orders a transfer, and between which lists, for r 59.3. -/
inductive TransferKind
  /-- (a) by a Circuit Commercial judge, of a Circuit Commercial claim, to
  another Circuit Commercial Court. -/
  | betweenCircuitCommercialCourts (byCircuitCommercialJudge : Bool)
  /-- (b) from the Commercial Court to a Circuit Commercial Court. -/
  | fromCommercialCourt (byCommercialCourtJudge : Bool)
  /-- Any other transfer to or from a specialist list. -/
  | other
  deriving DecidableEq, Repr

structure Transfer where
  /-- The r 30.5 facts. -/
  general : Part30.ListTransfer
  kind : TransferKind

/-- r 59.3: r 30.5 applies, with the two additional powers.

Modelling choice: the modifications are read as free-standing powers, not
subject to the r 30.5(4) consent requirement. -/
abbrev Transfer.valid (t : Transfer) : Prop :=
  t.general.valid ∨
    t.kind = .betweenCircuitCommercialCourts true ∨ t.kind = .fromCommercialCourt true

theorem Transfer.valid_of_general (t : Transfer) (h : t.general.valid) : t.valid := .inl h

/-- A Commercial Court judge may send a claim to a Circuit Commercial Court
without the President's consent r 30.5(4) would otherwise require. -/
example : Transfer.valid ⟨⟨true, true, false⟩, .fromCommercialCourt true⟩ ∧
    ¬ Transfer.valid ⟨⟨true, true, false⟩, .fromCommercialCourt false⟩ := by decide

/-! ## r 59.4: claim form and particulars of claim -/

/-- The claim form, for r 59.4. Unlike r 58.5(1), r 59.4(1) is not confined
to Part 7 claims, and Part 59 has no counterpart to r 58.5(2) (statement of
value), so this is not `Part58.ClaimForm`. -/
structure ClaimForm where
  particularsWithClaimForm : Bool
  /-- r 59.4(1)(a): the claim form states that, if an acknowledgment
  indicating an intention to defend is filed, particulars will follow. -/
  statesParticularsWillFollow : Bool
  /-- r 59.4(1)(b): the forms that accompany the claim form on service. -/
  responsePack : Part07.ResponsePack
  claimsInterest : Bool
  /-- r 59.4(2)(a). -/
  interestStatement : Bool
  /-- r 59.4(2)(b): the r 16.4(2) details. -/
  interestDetails : Bool
  deriving Repr

/-- r 59.4(1)(a)–(b), (2) as they bear on the claim form.

Modelling choice: r 59.4(1)(b) refers to "the documents specified in
rule 7.8(1)", so the full Part 7 response pack is required. -/
abbrev ClaimForm.compliant (c : ClaimForm) : Prop :=
  (c.particularsWithClaimForm = false →
      c.statesParticularsWillFollow = true ∧ c.responsePack.complete false)
  ∧ (c.claimsInterest = true → c.interestStatement = true ∧ c.interestDetails = true)

/-- r 59.4(1)(c): last day for particulars: 28 days after the filing of an
acknowledgment indicating an intention to defend. r 59.4(1)(c) is in the
words of r 58.5(1)(c). -/
abbrev particularsLastDay (aosFiled : Date) : Date := Part58.particularsLastDay aosFiled

/-- r 59.4(1)(c), (d), in the words of r 58.5(1)(c), (d): "within 28 days of
the filing" is read as "within 28 days after" it (r 2.8); r 7.4(1)(b) is
displaced and r 7.4(2) disapplied. -/
abbrev particularsInTime (cal : Calendar) (aosFiled served : Date) : Prop :=
  Part58.particularsInTime cal aosFiled served

theorem particularsInTime_iff (cal : Calendar) (aos d : Date) :
    particularsInTime cal aos d ↔ aos.num ≤ d.num ∧ d.num ≤ (particularsLastDay aos).num :=
  Part58.particularsInTime_iff cal aos d

/-- r 59.4(1)(d): particulars may be served after the r 7.5 last day for the
claim form. A claim form issued on 2 January 2026 and served on 30 April,
with an acknowledgment filed on 14 May, allows particulars to be served on
11 June 2026, which r 7.4 would not allow. -/
example :
    particularsInTime Calendar.englandWales (ofYMD 2026 5 14) (ofYMD 2026 6 11) ∧
    ¬ Part07.particularsInTime Calendar.englandWales (ofYMD 2026 1 2) (ofYMD 2026 4 30)
      (.servedLater (ofYMD 2026 6 11)) := by
  decide

/-- r 59.4(3): r 12.7(1)(a) applies with references to the particulars
read as the claim form: interest may be included in a default judgment on
request if the claim form gives the r 16.4 details. r 58.8(2) has the same
effect. -/
abbrev interestIncludable (i : Part12.InterestClaim) (claimFormHas16_4Details : Bool) : Bool :=
  Part58.DJ.interestIncludable i claimFormHas16_4Details

theorem interest_from_compliant_claim_form (cf : ClaimForm) (i : Part12.InterestClaim)
    (hc : cf.compliant) (hi : cf.claimsInterest = true) :
    interestIncludable i cf.interestDetails =
      Part12.InterestClaim.includable { i with rule16_4Details := true } := by
  rw [(hc.2 hi).2]; rfl

/-! ## r 59.5: acknowledgment of service

r 59.5 is in the words of r 58.6. -/

/-- How the claim form was served, for rr 59.5 and 59.9(2): within the
jurisdiction, in Scotland or Northern Ireland under r 6.32 (r 6.35(2)), or
otherwise out of the jurisdiction or on an overseas defendant's agent (the
periods under r 6.12(3), r 6.35(3)–(5) or r 6.37(5)). -/
abbrev Service := Part58.Service

/-- r 59.5(2)–(3): the acknowledgment period in days after service of the
claim form. -/
abbrev aosPeriod (s : Service) : Nat := Part58.aosPeriod s

/-- r 59.5(1): acknowledgment of service in every case. -/
abbrev mustAcknowledge : Prop := Part58.mustAcknowledge

/-- r 59.5(2)–(3): the last day for the acknowledgment, running from service
of the claim form. -/
abbrev aosDeadlineFor (s : Service) (claimFormServed : Date) : Date :=
  Part58.aosDeadlineFor s claimFormServed

/-- r 59.5(2): the ordinary case. -/
abbrev aosDeadline (claimFormServed : Date) : Date := Part58.aosDeadline claimFormServed

/-- **r 59.5 against r 10.3**: the Part 59 acknowledgment deadline is never
later than the general one. -/
theorem aosDeadline_le_part10 (cf : Date) (p : Part07.Particulars)
    (hp : cf.num ≤ (Part10.periodStart cf p).num) :
    (aosDeadline cf).num ≤ (Part10.deadline cf p).num :=
  Part58.aosDeadline_le_part10 cf p hp

theorem aosDeadline_eq_part10 (cf : Date) :
    aosDeadline cf = Part10.deadline cf .withClaimForm := rfl

theorem aos_scotland (cf : Date) :
    (aosDeadlineFor .scotlandOrNI cf).num = (aosDeadline cf).num + 7 :=
  Part58.aos_scotland cf

/-! ## r 59.6: disputing the court's jurisdiction

r 59.6 is in the words of r 58.7. -/

/-- r 59.6(2): 28 days after filing the acknowledgment. -/
abbrev jurisdictionApplicationLastDay (aos : Date) : Date :=
  Part58.jurisdictionApplicationLastDay aos

/-- r 59.6(2). -/
abbrev jurisdictionApplicationInTime (cal : Calendar) (aos d : Date) : Prop :=
  Part58.jurisdictionApplicationInTime cal aos d

theorem jurisdictionApplicationInTime_iff (cal : Calendar) (aos d : Date) :
    jurisdictionApplicationInTime cal aos d ↔
      aos.num ≤ d.num ∧ d.num ≤ (jurisdictionApplicationLastDay aos).num :=
  Part58.jurisdictionApplicationInTime_iff cal aos d

/-- Every application in time under r 11(4)(a) is in time under r 59.6(2),
which gives 14 more days. -/
theorem jurisdiction_general_in_time (cal : Calendar) (aos d : Date)
    (h : Part11.applicationInTime cal aos d) : jurisdictionApplicationInTime cal aos d :=
  Part58.jurisdiction_general_in_time cal aos d h

/-- r 59.6(3): particulars need not be served before the hearing if the
acknowledgment indicates an intention to dispute jurisdiction. -/
abbrev particularsRequiredBeforeHearing (aosDisputesJurisdiction : Bool) : Bool :=
  Part58.particularsRequiredBeforeHearing aosDisputesJurisdiction

/-! ## r 59.7: default judgment -/

namespace DJ

open Part12

/-- r 12.3(1) with r 59.5(2): the acknowledgment period runs from service of
the claim form.

Modelling choice: unlike r 58.8(1), Part 59 does not say expressly that the
claimant need not serve particulars before obtaining judgment in default of
acknowledgment; r 59.7(2) presupposes it, and the rule is read on that basis. -/
abbrev defaultOfAcknowledgment (c : Claim) (t : Date) : Prop :=
  c.aosBy t = false ∧ c.defenceBy t = false ∧ (aosDeadline c.claimFormServed).num < t.num

/-- r 59.7(1): Part 12 applies (with the acknowledgment period of r 59.5). -/
abbrev mayObtainDefaultJudgment (c : Claim) (t : Date) : Prop :=
  c.exclusions.any = false
  ∧ (c.claimantServed = true → c.certificateOfServiceFiled = true)
  ∧ (defaultOfAcknowledgment c t ∨ c.defaultOfDefence t)
  ∧ c.bars.any c.moneyClaim = false

/-- Default judgment is available on the same conditions in a Circuit
Commercial Court (r 59.7(1)) as in the Commercial Court (r 58.8(1)). -/
theorem mayObtainDefaultJudgment_iff_part58 (c : Claim) (t : Date) :
    mayObtainDefaultJudgment c t ↔ Part58.DJ.mayObtainDefaultJudgment c t := Iff.rfl

theorem of_general (c : Claim) (t : Date)
    (hp : c.claimFormServed.num ≤ (Part10.periodStart c.claimFormServed c.particulars).num)
    (h : c.mayObtainDefaultJudgment t) : mayObtainDefaultJudgment c t :=
  (mayObtainDefaultJudgment_iff_part58 c t).2 (Part58.DJ.of_general c t hp h)

theorem diligent_defendant_safe (c : Claim) (a d : Date)
    (ha : c.aosFiledOn = some a) (ha' : a.num ≤ (aosDeadline c.claimFormServed).num)
    (hd : c.defenceFiledOn = some d) (hd' : d.num ≤ c.defenceDeadline.num) :
    ∀ t, ¬ mayObtainDefaultJudgment c t := fun t h =>
  Part58.DJ.diligent_defendant_safe c a d ha ha' hd hd' t
    ((mayObtainDefaultJudgment_iff_part58 c t).1 h)

/-- r 59.7(2): the procedure for default judgment. In a Part 7 claim where
the claim form has been served without particulars and the defendant has
failed to acknowledge, the claimant must apply; otherwise Part 12 decides
(r 12.4, r 12.10, r 12.11).

[QA r59-7-1] r 59.7(1) reads "Part 12 applies to [Circuit Commercial
claims], except that rules 12.10 and 12.11 apply as modified by paragraphs
(2) and (3) of this rule": the numbering before Part 12 was substituted
from 6 April 2022 by S.I. 2022/101, Sch 2. Rule 12.10 is now the procedure
for a default judgment for costs only; the rules meant are rr 12.11 and
12.12 (`r59_7_1_cites`).

Modelling choice: r 59.7(2) is read as adding a case to the current r 12.11
(cases needing an application). -/
def procedure (s : Sought) (part7 particularsServed : Bool) : Procedure :=
  if part7 && !particularsServed && s.kind == .inDefaultOfAcknowledgment then .application
  else s.procedure

/-- The subjects of the current rr 12.10–12.12. -/
inductive Part12Subject
  /-- r 12.10: default judgment for costs only. -/
  | costsOnly
  /-- r 12.11: cases in which an application is required. -/
  | applicationRequired
  /-- r 12.12: supplementary provisions on applications. -/
  | supplementaryOnApplications
  deriving DecidableEq, Repr

/-- The current Part 12 rule with number 12.n. -/
def part12Subject : Nat → Option Part12Subject
  | 10 => some .costsOnly
  | 11 => some .applicationRequired
  | 12 => some .supplementaryOnApplications
  | _ => none

/-- [QA r59-7-1] Read literally, r 59.7(1) modifies the costs-only rule and
the application rule; the rules it meant, the application rule and the
supplementary rule, are rr 12.11 and 12.12. -/
theorem r59_7_1_cites :
    [10, 11].map part12Subject = [some .costsOnly, some .applicationRequired] ∧
      [11, 12].map part12Subject =
        [some .applicationRequired, some .supplementaryOnApplications] := ⟨rfl, rfl⟩

theorem no_particulars_needs_application (s : Sought)
    (hk : s.kind = .inDefaultOfAcknowledgment) : procedure s true false = .application := by
  simp [procedure, hk]

/-- Where Part 12 would allow a simple request, r 59.7(2) may still require
an application. -/
example :
    let s : Sought := ⟨.inDefaultOfAcknowledgment, ⟨true, false, false, false⟩, false,
      .notCostsOnly, ⟨false, false, false, false, false, false, false⟩⟩
    s.procedure = .request ∧ procedure s true false = .application ∧
      procedure s true true = .request := by decide

/-- Part 59 never turns an application into a request. -/
theorem application_preserved (s : Sought) (p7 ps : Bool) (h : s.procedure = .application) :
    procedure s p7 ps = .application := by
  unfold procedure; split <;> simp_all

/-- r 59.7(3): the application may be made without notice, but the court may
direct it to be served on the defendant. -/
def mustServeApplication (courtDirectsService : Bool) : Bool := courtDirectsService

end DJ

/-! ## r 59.8: admissions

r 59.8 is in the words of r 58.9. -/

/-- r 59.8 applies where the claim is for a specified sum and the defendant
admits part of it (amounts in pence). -/
abbrev partAdmission (claimed admitted : Nat) : Prop := Part58.partAdmission claimed admitted

/-- r 59.8: rr 14.2 and 14.6(5)–(7) do not apply.

[QA r58-9-r59-8] As in r 58.9, the words disapply the whole of r 14.2,
r 14.2(11) included (`permissionToWithdrawRequired`). -/
abbrev disappliedPart14 : List String := Part58.disappliedPart14

/-- r 59.8 read as written [QA r58-9-r59-8]: r 14.2(11) does not apply to a
part admission of a specified sum. -/
abbrev permissionToWithdrawRequired (claimed admitted : Nat) : Bool :=
  Part58.permissionToWithdrawRequired claimed admitted

/-- r 59.8: on a part admission of a specified sum there is no request for
judgment (r 14.2(4)), and the claimant applies under Part 14.

Modelling choice: the disapplication is confined to that case
[QA r58-9-r59-8]. -/
abbrev requestAvailable (claimed admitted : Nat) : Bool :=
  Part58.requestAvailable claimed admitted

theorem part_admission_needs_application (claimed admitted : Nat)
    (h : partAdmission claimed admitted) :
    requestAvailable claimed admitted = false ∧
      (Part14.MoneyAdmission.specified claimed admitted).requestAvailable = true :=
  Part58.part_admission_needs_application claimed admitted h

/-- r 59.8 with r 14.6(5), (7) disapplied. -/
abbrev redeterminationAvailable (claimed admitted : Nat) : Bool :=
  Part58.redeterminationAvailable claimed admitted

/-! ## r 59.9: defence and reply

r 59.9 is in the words of r 58.10. -/

/-- r 59.9 with r 15.4(1)(b) and r 6.35: defence period in days after
service of the particulars (28 days where particulars follow the
acknowledgment, r 59.9(2)). -/
abbrev defencePeriod (s : Service) (particularsAfterAos : Bool) : Nat :=
  Part58.defencePeriod s particularsAfterAos

/-- The last day for the defence, with any r 15.5 agreed extension. -/
abbrev defenceDeadline (s : Service) (particularsServed : Date) (particularsAfterAos : Bool)
    (ext : Part15.Extension) : Date :=
  Part58.defenceDeadline s particularsServed particularsAfterAos ext

theorem defenceDeadline_within (cf : Date) (p : Part07.Particulars) (b : Bool)
    (ext : Part15.Extension) :
    defenceDeadline .withinJurisdiction (Part15.particularsServed cf p) b ext =
      Part15.deadline cf p true ext := rfl

/-- **r 59.9 against r 15.4**: the Part 59 defence deadline is never earlier
than the general one. -/
theorem defenceDeadline_ge_part15 (cf : Date) (p : Part07.Particulars) (aos b : Bool)
    (ext : Part15.Extension) :
    (Part15.deadline cf p aos ext).num ≤
      (defenceDeadline .withinJurisdiction (Part15.particularsServed cf p) b ext).num :=
  Part58.defenceDeadline_ge_part15 cf p aos b ext

theorem after_aos_uniform (s : Service) : defencePeriod s true = 28 :=
  Part58.after_aos_uniform s

theorem scotland_after_aos_shorter :
    defencePeriod .scotlandOrNI true + 7 = Part06.period635 true .defence := rfl

/-- The whole timetable where particulars follow: the defence is never due
more than 70 days after service of the claim form without an agreed
extension, 98 with the maximum r 15.5 extension. -/
theorem defence_due_within_98_days (cf a ps : Date) (ext : Part15.Extension)
    (ha : a.num ≤ (aosDeadline cf).num) (hps : ps.num ≤ (particularsLastDay a).num) :
    (defenceDeadline .withinJurisdiction ps true ext).num ≤ cf.num + 70 + ext.days ∧
      (defenceDeadline .withinJurisdiction ps true ext).num ≤ cf.num + 98 :=
  Part58.defence_due_within_98_days cf a ps ext ha hps

/-- A reply (r 59.9(1), modifying r 15.8(a)): the filing date and, for each
other party, the date (if any) it was served. -/
abbrev Reply := Part58.Reply

/-- r 59.9(1): 21 days after service of the defence. -/
abbrev replyLastDay (defenceServed : Date) : Date := Part58.replyLastDay defenceServed

/-- r 59.9(1): the reply is filed, and served on all other parties, within
21 days after service of the defence. -/
abbrev Reply.inTime (cal : Calendar) (defenceServed : Date) (r : Reply) : Prop :=
  Part58.Reply.inTime cal defenceServed r

theorem replyFiledInTime_iff (cal : Calendar) (ds d : Date) :
    withinDaysAfter cal 21 ds d ↔ ds.num ≤ d.num ∧ d.num ≤ (replyLastDay ds).num :=
  Part58.replyFiledInTime_iff cal ds d

/-- Defence served Wednesday 23 December 2026: the reply is due by Wednesday
13 January 2027 (Christmas and New Year count: the period exceeds 5 days). -/
example :
    Reply.inTime Calendar.englandWales (ofYMD 2026 12 23)
      ⟨ofYMD 2027 1 13, [("D1", some (ofYMD 2027 1 13)), ("D2", some (ofYMD 2027 1 4))]⟩ ∧
    ¬ Reply.inTime Calendar.englandWales (ofYMD 2026 12 23)
      ⟨ofYMD 2027 1 14, [("D1", some (ofYMD 2027 1 14))]⟩ ∧
    ¬ Reply.inTime Calendar.englandWales (ofYMD 2026 12 23)
      ⟨ofYMD 2027 1 13, [("D1", none)]⟩ := by
  decide

/-! ## r 59.10: statements of case -/

/-- r 59.10 (in the words of r 58.11): the power exists at any time before or
after issue. -/
abbrev mayDispenseWithStatementsOfCase (issued : Option Date) (today : Date) : Prop :=
  Part58.mayDispenseWithStatementsOfCase issued today

theorem dispense_extends_16_8 (b : Bool) (i s t : Date)
    (h : Part16.mayDispenseWithStatements b i s) : mayDispenseWithStatementsOfCase (some i) t :=
  Part58.dispense_extends_16_8 b i s t h

/-! ## r 59.11: case management -/

/-- r 59.11(1): every Circuit Commercial claim is treated as allocated to the
multi-track. -/
def track : Track := .multi

theorem part29_scope : Part29.partApplies track := rfl

/-- r 59.11(2) (as r 58.13(2)): the only provisions of Part 29 that apply. -/
abbrev part29Applied : List String := Part58.part29Applied

abbrev part29Applies (r : String) : Bool := Part58.part29Applies r

/-- r 59.11(2)(b): r 29.5 less (1)(c). -/
abbrev protectedInList (e : Part29.ProtectedEvent) : Bool := Part58.protectedInList e

abbrev requiresProtectedChange (tt : Part29.Timetable) (s : Part29.Step) (d : Date) : Bool :=
  Part58.requiresProtectedChange tt s d

/-- r 29.5 (less (1)(c)) with r 2.11, as applied by r 59.11(2)(b) in the
words of r 58.13(2)(b).

Modelling choice: a check-list return date falls under r 2.11 like any other
court-fixed date. -/
abbrev permitted (tt : Part29.Timetable) (v : Part29.AgreedVariation) : Prop :=
  Part58.permitted tt v

theorem permitted_of_general (tt : Part29.Timetable) (v : Part29.AgreedVariation)
    (h : v.permitted tt) : permitted tt v :=
  Part58.permitted_of_general tt v h

theorem trial_still_protected (tt : Part29.Timetable) (e : Part29.ProtectedEvent) (d : Date)
    (w : Bool) (he : e ≠ .checklistReturn) :
    ¬ permitted tt ⟨.protectedDate e, d, w⟩ :=
  Part58.trial_still_protected tt e d w he

/-- r 59.11(4). -/
abbrev mayGiveDirections (atCMC partiesRepresented : Bool) : Prop :=
  Part58.mayGiveDirections atCMC partiesRepresented

/-! ## r 2.11 and the Part 59 time limits -/

def ownTimeLimits : List TimeLimit :=
  [⟨.rule "59.4", false, false⟩, ⟨.rule "59.5", false, false⟩, ⟨.rule "59.6", false, false⟩,
    ⟨.rule "59.9", false, false⟩]

theorem own_limits_variable : ownTimeLimits.all (·.variableByAgreement) = true := by decide

theorem r29_5_not_variable :
    (TimeLimit.mk (.rule "29.5") false false).variableByAgreement = false := by decide

/-! ## r 59.12: judgments and orders

r 59.12 has the same effect as r 58.15. -/

/-- r 59.12(1): own-initiative orders and orders where the court has ordered
otherwise (including dispensing with drawing up) follow r 40.3; otherwise the parties draw
up. -/
abbrev drafter (x : Part40.DrawingUp) : Part40.Drafter := Part58.drafter x

theorem parties_draw_by_default (x : Part40.DrawingUp) (h1 : x.ownInitiative = false)
    (h2 : x.courtOrderedOtherwise = false) (h3 : x.dispensed = false) : drafter x = .party :=
  Part58.parties_draw_by_default x h1 h2 h3

/-- r 59.12(2): an application for a consent order. -/
abbrev ConsentApplication := Part58.ConsentApplication

abbrev ConsentApplication.compliant (a : ConsentApplication) : Prop :=
  Part58.ConsentApplication.compliant a

/-- r 59.12(3): r 40.6 does not apply. -/
abbrev officerMayEnter (c : Part40.ConsentOrder) : Prop := Part58.officerMayEnter c

theorem consent_needs_court (c : Part40.ConsentOrder) : ¬ officerMayEnter c :=
  Part58.consent_needs_court c

end Part59
end CPR
