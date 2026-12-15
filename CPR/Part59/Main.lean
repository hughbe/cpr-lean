import CPR.Part15.Rest
import CPR.Part12.Rest
import CPR.Part06.OutOfJurisdiction
import CPR.Part11.Main
import CPR.Part14.Main
import CPR.Part16.Main
import CPR.Part29.Main
import CPR.Part30.Main
import CPR.Part40.Main
import CPR.Part07.Rest

/-!
# CPR Part 59: Circuit Commercial Courts

Sources: <https://www.legislation.gov.uk/uksi/1998/3132/part/59> (stated to be
up to date with all changes in force on or before 14 December 2026; this is
the text modelled) cross-checked against
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part59>
(page "Updated: Sunday, 1 October 2023").

Differences between the two texts:
* r 59.9(2) and r 59.10: justice.gov.uk still says "mercantile claims" /
  "a mercantile claim"; legislation.gov.uk has "Circuit Commercial claims" /
  "a Circuit Commercial claim" (substituted from 1 October 2017 by
  S.I. 2017/889). We model "Circuit Commercial claim".
* r 59.1(1): justice.gov.uk "claims in Circuit Commercial Court";
  legislation.gov.uk "claims in Circuit Commercial Courts".
* The legislation.gov.uk contents table gives r 59.6 as "Default judgment"
  and r 59.7 as "Disputing the court's jurisdiction"; the body (and the
  justice.gov.uk table) has them the other way round. We follow the body.
  The swap is in S.I. 2001/4015 Sch 3 as made, so it is a slip in the
  official text, not a legislation.gov.uk editorial point (QA note: A1).
* r 59.3: legislation.gov.uk reads "Rule 30.5 applies applies";
  justice.gov.uk "Rule 30.5 applies", which is the law (S.I. 2005/3515,
  r 15, substituted the whole phrase "Rule 30.5(3) applies"). A
  legislation.gov.uk editorial error, as in r 58.4(2) (QA note: A4).
* r 59.8: justice.gov.uk numbers the single paragraph "(1)".
* r 59.11(2)(a): legislation.gov.uk records the omission of the word "and"
  (2025); the justice.gov.uk text already reads that way.

Part 59 closely follows Part 58 (`CPR/Part58/Main.lean`), which is not yet a
built module, so the shared machinery is restated here in namespace
`CPR.Part59`; the coordinator may wish to prove the two Parts' timetables
equal once both are built. Practice Direction 59 is out of scope.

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

Differences from Part 58 worth noting: r 59.4(1) is not confined to Part 7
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
acknowledgment indicating an intention to defend. -/
def particularsLastDay (aosFiled : Date) : Date := aosFiled + 28

/-- r 59.4(1)(c), (d).

Modelling choice: "within 28 days of the filing" is read as "within 28 days
after" it (r 2.8). r 7.4(1)(b) is displaced and r 7.4(2) disapplied. -/
abbrev particularsInTime (cal : Calendar) (aosFiled served : Date) : Prop :=
  withinDaysAfter cal 28 aosFiled served

theorem particularsInTime_iff (cal : Calendar) (aos d : Date) :
    particularsInTime cal aos d ↔ aos.num ≤ d.num ∧ d.num ≤ (particularsLastDay aos).num := by
  rw [particularsInTime, withinDaysAfter_long cal (by decide)]
  simp [particularsLastDay]

/-- r 59.4(1)(d): particulars may be served after the r 7.5 last day for the
claim form. Issued 2 January 2026, served 30 April, acknowledgment 14 May,
particulars 11 June 2026. -/
example :
    particularsInTime Calendar.englandWales (ofYMD 2026 5 14) (ofYMD 2026 6 11) ∧
    ¬ Part07.particularsInTime Calendar.englandWales (ofYMD 2026 1 2) (ofYMD 2026 4 30)
      (.servedLater (ofYMD 2026 6 11)) := by
  decide

/-- r 59.4(3): r 12.7(1)(a) applies with references to the particulars
read as the claim form: interest may be included in a default judgment on
request if the claim form gives the r 16.4 details. -/
def interestIncludable (i : Part12.InterestClaim) (claimFormHas16_4Details : Bool) : Bool :=
  Part12.InterestClaim.includable { i with rule16_4Details := claimFormHas16_4Details }

theorem interest_from_compliant_claim_form (cf : ClaimForm) (i : Part12.InterestClaim)
    (hc : cf.compliant) (hi : cf.claimsInterest = true) :
    interestIncludable i cf.interestDetails =
      Part12.InterestClaim.includable { i with rule16_4Details := true } := by
  rw [(hc.2 hi).2]; rfl

/-! ## r 59.5: acknowledgment of service -/

/-- How the claim form was served, for rr 59.5 and 59.9(2). -/
inductive Service
  | withinJurisdiction
  /-- r 6.32 service in Scotland or Northern Ireland: r 6.35(2). -/
  | scotlandOrNI
  /-- Other service out of the jurisdiction or on an overseas defendant's
  agent: the periods (days) under r 6.12(3), r 6.35(3)–(5) or r 6.37(5). -/
  | outOther (aosDays defenceDays : Nat)
  deriving DecidableEq, Repr

/-- r 59.5(2)–(3): the acknowledgment period in days after service of the
claim form. -/
def aosPeriod : Service → Nat
  | .withinJurisdiction => 14
  | .scotlandOrNI => Part06.period635 false .acknowledgment
  | .outOther a _ => a

/-- r 59.5(1): acknowledgment of service in every case. -/
abbrev mustAcknowledge : Prop := True

def aosDeadlineFor (s : Service) (claimFormServed : Date) : Date :=
  claimFormServed + aosPeriod s

def aosDeadline (claimFormServed : Date) : Date := aosDeadlineFor .withinJurisdiction claimFormServed

/-- **r 59.5 against r 10.3**: never later than the general deadline. -/
theorem aosDeadline_le_part10 (cf : Date) (p : Part07.Particulars)
    (hp : cf.num ≤ (Part10.periodStart cf p).num) :
    (aosDeadline cf).num ≤ (Part10.deadline cf p).num := by
  simp [aosDeadline, aosDeadlineFor, aosPeriod, Part10.deadline]; omega

theorem aosDeadline_eq_part10 (cf : Date) :
    aosDeadline cf = Part10.deadline cf .withClaimForm := rfl

theorem aos_scotland (cf : Date) :
    (aosDeadlineFor .scotlandOrNI cf).num = (aosDeadline cf).num + 7 := by
  simp [aosDeadline, aosDeadlineFor, aosPeriod, Part06.period635]

/-! ## r 59.6: disputing the court's jurisdiction -/

/-- r 59.6(2): 28 days after filing the acknowledgment. -/
def jurisdictionApplicationLastDay (aos : Date) : Date := aos + 28

abbrev jurisdictionApplicationInTime (cal : Calendar) (aos d : Date) : Prop :=
  withinDaysAfter cal 28 aos d

theorem jurisdictionApplicationInTime_iff (cal : Calendar) (aos d : Date) :
    jurisdictionApplicationInTime cal aos d ↔
      aos.num ≤ d.num ∧ d.num ≤ (jurisdictionApplicationLastDay aos).num := by
  rw [jurisdictionApplicationInTime, withinDaysAfter_long cal (by decide)]
  simp [jurisdictionApplicationLastDay]

/-- Every application in time under r 11(4)(a) is in time under r 59.6(2),
which gives 14 more days. -/
theorem jurisdiction_general_in_time (cal : Calendar) (aos d : Date)
    (h : Part11.applicationInTime cal aos d) : jurisdictionApplicationInTime cal aos d := by
  rw [Part11.applicationInTime_iff] at h
  rw [jurisdictionApplicationInTime_iff]
  simp [Part11.applicationLastDay, jurisdictionApplicationLastDay] at *
  omega

/-- r 59.6(3). -/
def particularsRequiredBeforeHearing (aosDisputesJurisdiction : Bool) : Bool :=
  !aosDisputesJurisdiction

/-! ## r 59.7: default judgment -/

namespace DJ

open Part12

/-- r 12.3(1) with r 59.5(2): the acknowledgment period runs from service of
the claim form.

Modelling choice: unlike r 58.8(1), Part 59 does not say expressly that the
claimant need not serve particulars before obtaining judgment in default of
acknowledgment; r 59.7(2) presupposes it, and we read it so. -/
abbrev defaultOfAcknowledgment (c : Claim) (t : Date) : Prop :=
  c.aosBy t = false ∧ c.defenceBy t = false ∧ (aosDeadline c.claimFormServed).num < t.num

/-- r 59.7(1): Part 12 applies (with the acknowledgment period of r 59.5). -/
abbrev mayObtainDefaultJudgment (c : Claim) (t : Date) : Prop :=
  c.exclusions.any = false
  ∧ (c.claimantServed = true → c.certificateOfServiceFiled = true)
  ∧ (defaultOfAcknowledgment c t ∨ c.defaultOfDefence t)
  ∧ c.bars.any c.moneyClaim = false

theorem of_general (c : Claim) (t : Date)
    (hp : c.claimFormServed.num ≤ (Part10.periodStart c.claimFormServed c.particulars).num)
    (h : c.mayObtainDefaultJudgment t) : mayObtainDefaultJudgment c t := by
  obtain ⟨h1, h2, h3, h4⟩ := h
  refine ⟨h1, h2, ?_, h4⟩
  rcases h3 with ⟨a, b, d⟩ | h3
  · have := aosDeadline_le_part10 c.claimFormServed c.particulars hp
    exact .inl ⟨a, b, by simp only [Claim.aosDeadline] at d; omega⟩
  · exact .inr h3

theorem diligent_defendant_safe (c : Claim) (a d : Date)
    (ha : c.aosFiledOn = some a) (ha' : a.num ≤ (aosDeadline c.claimFormServed).num)
    (hd : c.defenceFiledOn = some d) (hd' : d.num ≤ c.defenceDeadline.num) :
    ∀ t, ¬ mayObtainDefaultJudgment c t := by
  rintro t ⟨-, -, (⟨h1, -, h3⟩ | ⟨-, h2, h3⟩), -⟩
  · simp [Claim.aosBy, Claim.filedBy, ha] at h1; omega
  · simp [Claim.defenceBy, Claim.filedBy, hd] at h2; omega

/-- r 59.7(2): the procedure for default judgment. In a Part 7 claim where
the claim form has been served without particulars and the defendant has
failed to acknowledge, the claimant must apply; otherwise Part 12 decides
(r 12.4, r 12.10, r 12.11).

Modelling choice: r 59.7(1) still cites "rules 12.10 and 12.11", the
numbering before Part 12 was substituted from 6 April 2022 by S.I. 2022/101,
Sch 2 (the rules meant are now rr 12.11 and 12.12; QA note: A2); r 59.7(2) is
read as adding a case to the current r 12.11 (cases needing an application). -/
def procedure (s : Sought) (part7 particularsServed : Bool) : Procedure :=
  if part7 && !particularsServed && s.kind == .inDefaultOfAcknowledgment then .application
  else s.procedure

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

/-! ## r 59.8: admissions -/

abbrev partAdmission (claimed admitted : Nat) : Prop := 0 < admitted ∧ admitted < claimed

def disappliedPart14 : List String := ["14.2", "14.6(5)", "14.6(6)", "14.6(7)"]

/-- r 59.8: no request for judgment (r 14.2(4)) on a part admission of a
specified sum: the claimant applies under Part 14.

Modelling choice: the disapplication is confined to that case. -/
def requestAvailable (claimed admitted : Nat) : Bool :=
  !(decide (0 < admitted ∧ admitted < claimed)) &&
    (Part14.MoneyAdmission.specified claimed admitted).requestAvailable

theorem part_admission_needs_application (claimed admitted : Nat)
    (h : partAdmission claimed admitted) :
    requestAvailable claimed admitted = false ∧
      (Part14.MoneyAdmission.specified claimed admitted).requestAvailable = true := by
  simp [requestAvailable, Part14.MoneyAdmission.requestAvailable, h]

/-- r 59.8 with r 14.6(5), (7) disapplied. -/
def redeterminationAvailable (claimed admitted : Nat) : Bool :=
  !(decide (0 < admitted ∧ admitted < claimed))

/-! ## r 59.9: defence and reply -/

/-- r 59.9 with r 15.4(1)(b) and r 6.35: defence period in days after
service of the particulars. -/
def defencePeriod : Service → (particularsAfterAos : Bool) → Nat
  | .withinJurisdiction, _ => Part15.period true
  | _, true => 28
  | .scotlandOrNI, false => Part06.period635 true .defence
  | .outOther _ d, false => d

def defenceDeadline (s : Service) (particularsServed : Date) (particularsAfterAos : Bool)
    (ext : Part15.Extension) : Date :=
  particularsServed + (defencePeriod s particularsAfterAos + ext.days)

theorem defenceDeadline_within (cf : Date) (p : Part07.Particulars) (b : Bool)
    (ext : Part15.Extension) :
    defenceDeadline .withinJurisdiction (Part15.particularsServed cf p) b ext =
      Part15.deadline cf p true ext := rfl

/-- **r 59.9 against r 15.4**: never earlier than the general deadline. -/
theorem defenceDeadline_ge_part15 (cf : Date) (p : Part07.Particulars) (aos b : Bool)
    (ext : Part15.Extension) :
    (Part15.deadline cf p aos ext).num ≤
      (defenceDeadline .withinJurisdiction (Part15.particularsServed cf p) b ext).num := by
  rw [defenceDeadline_within]
  cases aos
  · have := Part15.aos_adds_fourteen cf p ext; omega
  · exact Nat.le_refl _

theorem after_aos_uniform (s : Service) : defencePeriod s true = 28 := by
  cases s <;> rfl

theorem scotland_after_aos_shorter :
    defencePeriod .scotlandOrNI true + 7 = Part06.period635 true .defence := rfl

/-- The whole timetable where particulars follow: the defence is never due
more than 70 days after service of the claim form without an agreed
extension, 98 with the maximum r 15.5 extension. -/
theorem defence_due_within_98_days (cf a ps : Date) (ext : Part15.Extension)
    (ha : a.num ≤ (aosDeadline cf).num) (hps : ps.num ≤ (particularsLastDay a).num) :
    (defenceDeadline .withinJurisdiction ps true ext).num ≤ cf.num + 70 + ext.days ∧
      (defenceDeadline .withinJurisdiction ps true ext).num ≤ cf.num + 98 := by
  have := ext.le_28
  simp [defenceDeadline, defencePeriod, Part15.period, aosDeadline, aosDeadlineFor, aosPeriod,
    particularsLastDay] at *
  omega

structure Reply where
  filedOn : Date
  service : List (String × Option Date)
  deriving Repr

/-- r 59.9(1): 21 days after service of the defence. -/
def replyLastDay (defenceServed : Date) : Date := defenceServed + 21

abbrev Reply.inTime (cal : Calendar) (defenceServed : Date) (r : Reply) : Prop :=
  withinDaysAfter cal 21 defenceServed r.filedOn ∧
    ∀ s ∈ r.service, ∃ d, s.2 = some d ∧ withinDaysAfter cal 21 defenceServed d

theorem replyFiledInTime_iff (cal : Calendar) (ds d : Date) :
    withinDaysAfter cal 21 ds d ↔ ds.num ≤ d.num ∧ d.num ≤ (replyLastDay ds).num := by
  rw [withinDaysAfter_long cal (by decide)]
  simp [replyLastDay]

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

/-- r 59.10: the power exists at any time before or after issue. -/
abbrev mayDispenseWithStatementsOfCase (_issued : Option Date) (_today : Date) : Prop := True

theorem dispense_extends_16_8 (b : Bool) (i s t : Date)
    (_h : Part16.mayDispenseWithStatements b i s) : mayDispenseWithStatementsOfCase (some i) t :=
  trivial

/-! ## r 59.11: case management -/

/-- r 59.11(1): treated as allocated to the multi-track. -/
def track : Part03.Track := .multi

theorem part29_scope : Part29.partApplies track := rfl

/-- r 59.11(2): the only provisions of Part 29 that apply. -/
def part29Applied : List String := ["29.3(2)", "29.5", "29.2(1A)"]

def part29Applies (r : String) : Bool := part29Applied.contains r

/-- r 59.11(2)(b): r 29.5 less (1)(c). -/
def protectedInList (e : Part29.ProtectedEvent) : Bool := e != .checklistReturn

def requiresProtectedChange (tt : Part29.Timetable) (s : Part29.Step) (d : Date) : Bool :=
  s.mustPrecede.any (fun c => protectedInList c.1 && Part29.breaches tt d c)

/-- r 29.5 (less (1)(c)) with r 2.11.

Modelling choice: as for r 58.13, a check-list return date falls under
r 2.11 like any other court-fixed date. -/
abbrev permitted (tt : Part29.Timetable) (v : Part29.AgreedVariation) : Prop :=
  match v.target with
  | .protectedDate e => protectedInList e = false ∧ v.inWriting = true
  | .step s =>
    v.inWriting = true ∧ s.limit.variableByAgreement = true ∧
      requiresProtectedChange tt s v.newDate = false

instance (tt : Part29.Timetable) (v : Part29.AgreedVariation) : Decidable (permitted tt v) := by
  unfold permitted
  cases v.target <;> infer_instance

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

theorem trial_still_protected (tt : Part29.Timetable) (e : Part29.ProtectedEvent) (d : Date)
    (w : Bool) (he : e ≠ .checklistReturn) :
    ¬ permitted tt ⟨.protectedDate e, d, w⟩ := by
  rintro ⟨h, -⟩
  cases e <;> simp_all [protectedInList]

/-- r 59.11(4). -/
abbrev mayGiveDirections (atCMC partiesRepresented : Bool) : Prop :=
  atCMC = true ∨ partiesRepresented = true

/-! ## r 2.11 and the Part 59 time limits -/

def ownTimeLimits : List TimeLimit :=
  [⟨.rule "59.4", false, false⟩, ⟨.rule "59.5", false, false⟩, ⟨.rule "59.6", false, false⟩,
    ⟨.rule "59.9", false, false⟩]

theorem own_limits_variable : ownTimeLimits.all (·.variableByAgreement) = true := by decide

theorem r29_5_not_variable :
    (TimeLimit.mk (.rule "29.5") false false).variableByAgreement = false := by decide

/-! ## r 59.12: judgments and orders -/

/-- r 59.12(1).

Modelling choice: as for r 58.15, own-initiative orders and orders where
the court has ordered otherwise (including dispensing) follow r 40.3. -/
def drafter (x : Part40.DrawingUp) : Part40.Drafter :=
  if x.ownInitiative || x.courtOrderedOtherwise || x.dispensed then x.drafter else .party

theorem parties_draw_by_default (x : Part40.DrawingUp) (h1 : x.ownInitiative = false)
    (h2 : x.courtOrderedOtherwise = false) (h3 : x.dispensed = false) : drafter x = .party := by
  simp [drafter, h1, h2, h3]

/-- r 59.12(2). -/
structure ConsentApplication where
  draftIncluded : Bool
  partiesConcerned : List String
  signedOnBehalfOf : List String
  deriving Repr

abbrev ConsentApplication.compliant (a : ConsentApplication) : Prop :=
  a.draftIncluded = true ∧ ∀ p ∈ a.partiesConcerned, p ∈ a.signedOnBehalfOf

/-- r 59.12(3): r 40.6 does not apply. -/
abbrev officerMayEnter (_ : Part40.ConsentOrder) : Prop := False

theorem consent_needs_court (c : Part40.ConsentOrder) : ¬ officerMayEnter c := id

end Part59
end CPR
