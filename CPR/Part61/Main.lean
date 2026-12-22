import CPR.Part02.Time
import CPR.Part07.ClaimForm
import CPR.Part12.DefaultJudgment
import CPR.Part58.Main

/-!
# CPR Part 61: Admiralty Claims

Source text: legislation.gov.uk, *The Civil Procedure Rules 1998*, Part 61
(<https://www.legislation.gov.uk/uksi/1998/3132/part/61>, stated to be up to
date with all changes in force on or before 14 December 2026, including the
amendments of 1 October 2026 made by S.I. 2026/817: "Business and Property
Division" in r 61.1(2)(b) and the new r 61.14). Compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part61>
("Updated: Wednesday, 12 April 2023", although the page already shows the
2026 text of r 61.1(2)(b) and r 61.14). The two texts differ as follows; the
model follows legislation.gov.uk except where stated.

* r 61.1(2)(a), (d): justice.gov.uk reads "Senior Courts Act 1981", the
  legislation text "Supreme Court Act 1981" (the same Act, renamed in 2009),
  although (bb), (bc) and (c) of the same paragraph, inserted or amended by
  S.I. 2019/342, read "Senior Courts Act 1981". Both sites keep "Supreme
  Court Act 1981" in r 61.4(7)(a) and r 61.11(5)(a). CRA 2005 Sch 11
  para 1(2) substitutes "Senior Courts Act 1981" for those words "wherever
  they occur in any enactment", and s 140(1)(c) makes "enactment" include
  subordinate legislation; the words were in the CPR on 1 October 2009, so
  the law already reads "Senior Courts Act 1981" and legislation.gov.uk has
  not applied the change [QA r61-1-2-r61-4-7-r61-11-5].
* r 61.1(2)(bb): "the Admiralty Registrar" is defined by reference to
  "s.91(1) of the Act", but Part 61 does not define "the Act"; the Senior
  Courts Act 1981, named earlier in the same sub-paragraph, is meant
  [QA r61-1-2-bb].
* r 61.10(1): justice.gov.uk reads "must set be made" (garbled); the
  legislation text reads "may be made". r 61.10(2): justice.gov.uk reads
  "it may –"; the legislation text (as amended 1.10.2021 by S.I. 2021/855,
  r 10) reads "it must set". justice.gov.uk has applied the change to the
  wrong paragraph [QA r61-10-1-2]. The model reads it as "must set"
  (`SaleOrder.compliant` in `CPR/Part61/Arrest.lean`).
* r 61.4(6): the legislation text reads "A collision statement case
  must—", missing "of", and sub-paragraph (a), "be in a form set out in
  Practice Direction 61", lacks its closing ";". Both slips are in
  S.I. 2023/105 as made [QA r61-4-6]. justice.gov.uk reads "collision
  statement of case" but also lacks the ";".
* r 61.4(7), r 61.11(5): justice.gov.uk puts "; or" after "unless" and keeps
  a full stop after "Part 6", leaving the r 6.33 limb unconnected
  [QA r61-4-7-r61-11-5].
* r 61.4(7)(b): legislation.gov.uk runs the closing words into
  sub-paragraph (b): "(b)the defendant has submitted to or agreed to submit
  to the jurisdiction; andthe court gives permission in accordance with
  [Section IV] of Part 6 [; or]". justice.gov.uk sets "the court gives
  permission ..." on a line of its own, and legislation.gov.uk does the same
  for the parallel words of r 61.11(5) [QA r61-4-7-b-layout]
  (`ServiceOut.allowed`).
* r 61.9(6) [QA r61-9-6]: both texts read "a party at whose instance a notice
  against arrest was entered". Part 61 defines "caution against arrest"
  (r 61.1(2)(g)) and provides for one in r 61.7; it has no notice against
  arrest. The words are in S.I. 2001/4015 Sch 5 as made. The model reads
  them as "caution against arrest" (`CautionUndertakingJudgment`).
* Two editorial points on legislation.gov.uk
  [QA part61-annotation-f9-r61-8-10]: annotation F9 reads "Rule 61.1(m)
  inserted (28.2.2017)" for r 61.1(2)(m), and r 61.8(10) is printed after
  the "Textual Amendments" block of r 61.8 instead of directly after
  r 61.8(9). In S.I. 2001/4015 Sch 5 as made, paragraph (10) follows
  paragraph (9).
* Typography only on justice.gov.uk: r 61.9(3)(b) "n a claim", a stray ")"
  in r 61.9(1)(a)(ii), "Omitted" where legislation.gov.uk shows dots, no
  body heading for r 61.14, and footnote numbers run into the text
  ("Act 19811") [QA b3-part61].

| Rule | Subject | Status |
|---|---|---|
| r 61.1 | Scope and interpretation | formalised ((1)–(2) as types; (3) Part 58 applies, used for the r 61.9(1) defence deadline (`DefaultState.inRem`); (4) Registrar's powers are structural) |
| r 61.2 | Claims that must / may / should be started in the Admiralty Court; transfer | formalised |
| r 61.3 | Claims in rem: 75-day particulars, 14-day AoS, 12-month service | formalised |
| r 61.4 | Collision claims: track data (21 / 7 days), Part 11 (2 months), collision statement of case (2 months), defence (28 days), reply (21 days), service out, stay for security, collision offers and costs | formalised (r 61.4(6) contents and r 61.4(8) are structural) |
| r 61.5 | Arrest: who may apply, search and declaration, State ships, consular notice (2 weeks), 12-month warrant, Marshal | formalised (r 61.5(2), (9) structural) |
| r 61.6 | Reducing / increasing security; value ceiling | formalised |
| r 61.7 | Cautions against arrest: entry, 12-month validity, renewal, no bar to arrest | formalised (r 61.7(5) discharge/compensation is structural) |
| r 61.8 | Release from arrest; cautions against release; damages for delay; cargo | formalised |
| r 61.9 | Judgment in default (AoS, defence, collision statement of case), application papers, cautioners, judgment on a caution undertaking | formalised (r 61.9(5) structural) |
| r 61.10 | Sale, time for claims, priorities and payment out | formalised (payment out by a court-determined ranking) |
| r 61.11 | Limitation claims: responses (28 / 14 days), decrees, fund, 75-day lapse, counterclaims | formalised (r 61.11(13)(a), (14) structural) |
| r 61.12 | Stay: arrest and security continue | formalised |
| r 61.13 | Assessors: no expert witnesses without order | formalised |
| r 61.14 | Enforcement by a Master of the King's Bench Division | structural |

Counts: 13 formalised, 0 partial, 1 structural, 0 omitted (sub-paragraphs
noted as structural in the table carry no deeper content).

Files: this file holds rr 61.1–61.4, 61.9 and 61.12–61.14;
`CPR/Part61/Arrest.lean` holds rr 61.5–61.8, 61.10 and 61.11. Each
type-checks on its own.

Time: every period in Part 61 exceeds 5 days, so r 2.8(4) never excludes
days; `Part02.withinDaysAfter` etc. are used and reduce by the `_long` lemmas
to arithmetic. "2 months" / "12 months" use `Date.addMonths` (r 2.10,
corresponding date rule). Money is in pence.

Part 58 (Commercial Court) applies to admiralty claims through r 61.1(3).
The "relevant time limits" of r 61.9(1) are inputs to `DefaultState`;
`DefaultState.inRem` fills them in for a claim in rem from r 61.3(4) and
r 58.10 (`Part58.defenceDeadline`).
-/

namespace CPR
namespace Part61

open Date Part02

/-- `o` happened on or before day `t`. -/
def byDate (o : Option Date) (t : Date) : Bool := o.any (·.num ≤ t.num)

/-! ## r 61.1: interpretation -/

/-- r 61.1(2)(c), (bc): an admiralty claim is either a claim in rem
(s 21(2)–(5) Senior Courts Act 1981) or a claim in personam (s 21(1)). -/
inductive Mode
  | inRem
  | inPersonam
  deriving DecidableEq, Repr

/-- r 61.1(2)(f): the four limbs of "salvage claim". -/
inductive SalvageKind
  | salvage
  /-- Special compensation under art 14, Sch 11 Merchant Shipping Act 1995. -/
  | specialCompensation
  | apportionment
  | salvageContract
  deriving DecidableEq, Repr

/-- r 61.1(4): the Registrar has all the powers of the Admiralty judge except
where a rule or practice direction provides otherwise. -/
abbrev registrarHasPower (otherwiseProvided : Bool) : Prop := otherwiseProvided = false

/-! ## r 61.2: where admiralty claims are started -/

/-- The features of an admiralty claim relevant to r 61.2. -/
structure ClaimFeatures where
  mode : Mode
  /-- r 61.2(1)(a)(ii). -/
  damageByShip : Bool
  /-- r 61.2(1)(a)(iii). -/
  ownershipOfShip : Bool
  /-- r 61.2(1)(a)(iv). -/
  underMSA1995 : Bool
  /-- r 61.2(1)(a)(vi): by a master or member of a crew for wages. -/
  crewWages : Bool
  /-- r 61.2(1)(a)(vii). -/
  towage : Bool
  /-- r 61.2(1)(a)(viii). -/
  pilotage : Bool
  /-- r 61.2(1)(b), r 61.1(2)(d). -/
  collision : Bool
  /-- r 61.2(1)(c), r 61.1(2)(e). -/
  limitation : Bool
  /-- r 61.2(1)(d), r 61.1(2)(f). -/
  salvage : Bool
  /-- r 61.2(2): a claim for loss of life or personal injury within
  s 20(2)(f) Senior Courts Act 1981. -/
  lifeOrPersonalInjury : Bool
  deriving Repr

/-- r 61.2: what the rule says about starting in the Admiralty Court. -/
inductive Venue
  /-- r 61.2(1): must be started in the Admiralty Court. -/
  | must
  /-- r 61.2(2), second limb: should be started there in the circumstances
  set out in PD 61. -/
  | shouldWherePD
  /-- r 61.2(2), first limb: may be started there. -/
  | may
  deriving DecidableEq, Repr

/-- r 61.2(1): the claim must be started in the Admiralty Court. -/
def ClaimFeatures.mustStartInAdmiraltyCourt (c : ClaimFeatures) : Bool :=
  c.mode == .inRem || c.damageByShip || c.ownershipOfShip || c.underMSA1995
    || c.crewWages || c.towage || c.pilotage || c.collision || c.limitation || c.salvage

/-- r 61.2(1)–(2).

Modelling choice: r 61.2(2)'s "should be started ... in the circumstances
set out in Practice Direction 61" is recorded as `shouldWherePD`; the PD's
circumstances are out of scope. -/
def ClaimFeatures.venue (c : ClaimFeatures) : Venue :=
  if c.mustStartInAdmiraltyCourt then .must
  else if c.lifeOrPersonalInjury then .shouldWherePD
  else .may

/-- Every claim in rem must be started in the Admiralty Court. -/
theorem inRem_must (c : ClaimFeatures) (h : c.mode = .inRem) : c.venue = .must := by
  simp [ClaimFeatures.venue, ClaimFeatures.mustStartInAdmiraltyCourt, h]

/-- r 61.2(3): the courts to which the Admiralty Court may transfer a claim
(in addition to r 30.5). r 61.2(3)(c) was omitted on 6 April 2019. -/
inductive TransferTarget
  | commercialCourt
  | circuitCommercialCourt
  | otherAppropriateCourt
  deriving DecidableEq, Repr

/-! ## r 61.3: claims in rem -/

/-- r 61.3(3)(b): last day to serve separate particulars: 75 days after
service of the claim form. -/
def particularsLastDay (claimFormServed : Date) : Date := claimFormServed + 75

/-- r 61.3(3): the particulars are in time if served with the claim form, or
within 75 days after service of the claim form. -/
abbrev particularsInTime (cal : Calendar) (claimFormServed : Date) :
    Part07.Particulars → Prop
  | .withClaimForm => True
  | .servedLater d => withinDaysAfter cal 75 claimFormServed d

theorem particularsInTime_later_iff (cal : Calendar) (cf d : Date) :
    particularsInTime cal cf (.servedLater d) ↔
      cf.num ≤ d.num ∧ d.num ≤ (particularsLastDay cf).num := by
  simp only [particularsInTime, withinDaysAfter_long cal (by decide : 5 < 75)]
  simp [particularsLastDay]

/-- r 61.3(4): last day to file the acknowledgment of service in a claim in
rem: 14 days after service of the claim form. -/
def aosLastDay (claimFormServed : Date) : Date := claimFormServed + 14

/-- r 61.3(5)(b): the claim form must be served within 12 months after the
date of issue (r 7.5 modified accordingly).

Modelling choice: as for r 7.5 (`Part07.lastDayForStep`), the last day is the
corresponding date 12 months later (r 2.10). -/
def serviceLastDay (issued : Date) : Date := issued.addMonths 12

abbrev serviceInTime (issued step : Date) : Prop :=
  issued.num ≤ step.num ∧ step.num ≤ (serviceLastDay issued).num

/-- r 61.3(6): once a claim form in rem is issued (served or not), any person
who wishes to defend may file an acknowledgment of service. -/
abbrev mayFileAoS (claimFormIssued : Bool) : Prop := claimFormIssued = true

example : particularsLastDay (ofYMD 2027 1 11) = ofYMD 2027 3 27 := by decide
example : aosLastDay (ofYMD 2027 1 11) = ofYMD 2027 1 25 := by decide
/-- A claim form in rem issued on 29 February 2028 may be served up to
28 February 2029, whereas an ordinary claim form (r 7.5) must be served by
29 June 2028. -/
example : serviceLastDay (ofYMD 2028 2 29) = ofYMD 2029 2 28 := by decide
example : Part07.lastDayForStep (ofYMD 2028 2 29) = ofYMD 2028 6 29 := by decide
example : serviceInTime (ofYMD 2028 2 29) (ofYMD 2028 12 1) ∧
    ¬ Part07.stepInTime (ofYMD 2028 2 29) (ofYMD 2028 12 1) := by decide

/-! ## r 61.4: collision claims -/

/-- The trigger dates in a collision claim. -/
structure Collision where
  cal : Calendar
  /-- r 61.4(3): the defendant's acknowledgment of service (which must be
  filed). -/
  aosFiled : Date
  /-- r 61.4(4A)(b), (5)(b): whether the defendant applies under Part 11. -/
  part11Applied : Bool
  /-- The further acknowledgment of service after a Part 11 application
  (r 11(7)(b)), if filed. -/
  furtherAosFiled : Option Date

namespace Collision

/-- r 61.4(4A), (5): the date from which the track-data and collision
statement of case periods run: the acknowledgment of service, or the further
acknowledgment if the defendant applies under Part 11.

Modelling choice: where a Part 11 application is made but no further
acknowledgment has yet been filed, time has not started (`none`). -/
def trigger (c : Collision) : Option Date :=
  if c.part11Applied then c.furtherAosFiled else some c.aosFiled

/-- r 61.4(4): last day for a Part 11 application: 2 months after filing the
acknowledgment of service (in place of the 14 days of r 11(4)). -/
def part11LastDay (c : Collision) : Date := c.aosFiled.addMonths 2

/-- r 61.4(4A): last day to disclose electronic track data: 21 days after the
(further) acknowledgment of service. -/
def trackDataLastDay (c : Collision) : Option Date := c.trigger.map (· + 21)

/-- r 61.4(5): last day for every party to file its collision statement of
case: 2 months after the (further) acknowledgment of service. -/
def statementLastDay (c : Collision) : Option Date := c.trigger.map (·.addMonths 2)

end Collision

/-- r 61.4(4A): copies of, or inspection of, track data must be provided
within 7 days of another party's request. -/
abbrev trackDataCopiesInTime (cal : Calendar) (request provided : Date) : Prop :=
  withinDaysAfter cal 7 request provided

/-- r 61.4(6B)(a): a collision defence is due within 28 days of service of
the collision statement of case to which it responds. -/
def collisionDefenceLastDay (statementServed : Date) : Date := statementServed + 28

/-- r 61.4(6D)(a): a collision reply is due within 21 days of service of the
collision defence. -/
def collisionReplyLastDay (defenceServed : Date) : Date := defenceServed + 21

abbrev collisionDefenceInTime (cal : Calendar) (served filed : Date) : Prop :=
  withinDaysAfter cal 28 served filed

theorem collisionDefenceInTime_iff (cal : Calendar) (served filed : Date) :
    collisionDefenceInTime cal served filed ↔
      served.num ≤ filed.num ∧ filed.num ≤ (collisionDefenceLastDay served).num := by
  simp only [collisionDefenceInTime, withinDaysAfter_long cal (by decide : 5 < 28)]
  simp [collisionDefenceLastDay]

/-- r 61.4(6): a collision statement of case must be in the PD 61 form,
contain the PD 61 matters, and be verified by a statement of truth.
The paragraph is printed "A collision statement case must—", and (a) has no
closing ";" [QA r61-4-6]. -/
structure StatementContents where
  pdForm : Bool
  pdMatters : Bool
  statementOfTruth : Bool
  deriving Repr

def StatementContents.complete (s : StatementContents) : Bool :=
  s.pdForm && s.pdMatters && s.statementOfTruth

/-- r 61.4(7): when a collision claim form in personam may be served out of
the jurisdiction. -/
structure ServiceOut where
  /-- r 61.4(7)(a): within s 22(2)(a), (b) or (c) Senior Courts Act 1981. -/
  withinS22_2 : Bool
  /-- r 61.4(7)(b): the defendant has submitted or agreed to submit. -/
  submitted : Bool
  /-- Permission under Section IV of Part 6. -/
  permission : Bool
  /-- r 61.4(7)(c): r 6.33 (service out without permission) applies. -/
  rule6_33 : Bool
  deriving Repr

/-- r 61.4(7): "A claim form in a collision claim in personam may not be
served out of the jurisdiction unless— (a) ...; or (b) ...; and the court
gives permission in accordance with Section IV of Part 6; or (c) rule 6.33
applies."

Source check: legislation.gov.uk prints the closing words run into (b)
("; andthe court gives permission"), which makes permission look like a
condition of (b) alone [QA r61-4-7-b-layout]; justice.gov.uk puts "; or"
after "unless" and a full stop after "Part 6" [QA r61-4-7-r61-11-5].

Modelling choice: r 61.4(7) is read as "((a) or (b)) and permission, or
(c)", the structure of the parallel r 61.11(5). -/
abbrev ServiceOut.allowed (s : ServiceOut) : Prop :=
  ((s.withinS22_2 = true ∨ s.submitted = true) ∧ s.permission = true) ∨ s.rule6_33 = true

/-- r 61.4(9): when a counterclaiming or cross-claiming party may apply to
stay the original collision claim in rem until security is given. -/
structure StayForSecurity where
  /-- (a): a counterclaim or cross claim in rem out of the same collision. -/
  counterOrCrossClaim : Bool
  /-- (b)(i): the original claimant has arrested a ship or obtained security
  to prevent arrest. -/
  originalClaimantSecured : Bool
  /-- (b)(ii): the counterclaimant cannot arrest a ship or obtain security. -/
  counterclaimantUnableToSecure : Bool
  deriving Repr

abbrev StayForSecurity.mayApply (s : StayForSecurity) : Prop :=
  s.counterOrCrossClaim = true ∧ s.originalClaimantSecured = true
    ∧ s.counterclaimantUnableToSecure = true

/-- A worked collision timetable: acknowledgment filed Wednesday 13 January
2027, no Part 11 application. -/
def exCollision : Collision := ⟨Calendar.englandWales, ofYMD 2027 1 13, false, none⟩

example : exCollision.trackDataLastDay = some (ofYMD 2027 2 3) := by decide
example : exCollision.statementLastDay = some (ofYMD 2027 3 13) := by decide
example : exCollision.part11LastDay = ofYMD 2027 3 13 := by decide
/-- Collision statement of case served 15 March 2027: the defence is due by
12 April, and if the defence is served on 12 April the reply is due by 3 May. -/
example : collisionDefenceLastDay (ofYMD 2027 3 15) = ofYMD 2027 4 12 := by decide
example : collisionReplyLastDay (ofYMD 2027 4 12) = ofYMD 2027 5 3 := by decide
/-- With a Part 11 application, the periods run instead from the further
acknowledgment (filed 30 April 2027). -/
example : { exCollision with part11Applied := true, furtherAosFiled := some (ofYMD 2027 4 30) }.statementLastDay
    = some (ofYMD 2027 6 30) := by decide

/-! ### r 61.4(10)–(12): collision offers to settle

Modelling choice: the rule addresses "all other parties to whom the offer
was made"; this model has two parties, the offeror and one offeree, with
liability split as percentages summing to 100. "Costs ... in accordance with
the apportionment found at trial" is read in the usual Admiralty way: each
party recovers the proportion of its own costs equal to the other party's
share of liability. Costs are in pence, divided at the date 21 days after
the offer (`relevantDate`). The baseline with no effective offer is the same
apportionment applied to all costs; the CPR do not state that baseline. -/

structure CollisionOffer where
  cal : Calendar
  madeOn : Date
  trialStart : Date
  /-- r 61.4(10): the consequences are not available in a claim for loss of
  life or personal injury. -/
  lifeOrPersonalInjury : Bool
  /-- r 61.4(12)(a): the offeror's offered share of liability, in percent. -/
  offeredShare : Nat
  /-- r 61.4(12): in writing. -/
  inWriting : Bool
  /-- r 61.4(12)(b): offers to pay costs in the same percentages. -/
  costsSamePercentages : Bool
  /-- r 61.4(12)(c): open for 21 days after it is made. -/
  open21Days : Bool
  /-- r 61.4(12)(d): after expiry, open on the same terms save that the
  offeree pays all costs from that date to acceptance. -/
  expiryTerm : Bool
  /-- r 61.4(10)(b). -/
  accepted : Bool
  /-- The offeror's share of liability found at trial, in percent. -/
  trialShare : Nat
  /-- r 61.4(11): "unless the court considers it unjust". -/
  courtConsidersUnjust : Bool

namespace CollisionOffer

/-- r 61.4(12): form of the offer. -/
abbrev formValid (o : CollisionOffer) : Prop :=
  o.inWriting = true ∧ o.offeredShare ≤ 100 ∧ o.costsSamePercentages = true
    ∧ o.open21Days = true ∧ o.expiryTerm = true

/-- r 61.4(10)–(11): when the costs consequences apply. "Equal to or more
favourable than his offer" means a trial share of liability no greater than
the share offered. -/
abbrev consequencesApply (o : CollisionOffer) : Prop :=
  o.lifeOrPersonalInjury = false ∧ o.formValid
    ∧ atLeastDaysBefore o.cal 21 o.trialStart o.madeOn      -- (10)(a)
    ∧ o.accepted = false                                    -- (10)(b)
    ∧ o.trialShare ≤ o.offeredShare                         -- (10)(c)
    ∧ o.trialShare ≤ 100
    ∧ o.courtConsidersUnjust = false                        -- (11)

/-- r 61.4(11): the date dividing the two costs periods. -/
def relevantDate (o : CollisionOffer) : Date := o.madeOn + 21

/-- `x` percent of `amount` (rounded down). -/
def pct (amount x : Nat) : Nat := amount * x / 100

/-- A party's costs, split at the `relevantDate`. -/
structure Costs where
  before : Nat
  after : Nat
  deriving Repr

/-- r 61.4(11)(a): the offeror's recovery: all its costs from the relevant
date, and its earlier costs in accordance with the trial apportionment. -/
def offerorRecovers (o : CollisionOffer) (c : Costs) : Nat :=
  if o.consequencesApply then c.after + pct c.before (100 - o.trialShare)
  else pct (c.before + c.after) (100 - o.trialShare)

/-- r 61.4(11)(b): the offeree's recovery: its costs up to the relevant date
in accordance with the trial apportionment, and none thereafter. -/
def offereeRecovers (o : CollisionOffer) (c : Costs) : Nat :=
  if o.consequencesApply then pct c.before o.trialShare
  else pct (c.before + c.after) o.trialShare

/-- An offer made fewer than 21 clear days before trial never triggers
r 61.4(11). -/
theorem late_offer_no_consequences (o : CollisionOffer)
    (h : o.trialStart.num < o.madeOn.num + 22) : ¬ o.consequencesApply := by
  rintro ⟨-, -, hb, -⟩
  rw [atLeastDaysBefore_long o.cal (by decide)] at hb
  omega

/-- If the offeror does worse at trial than its offer, r 61.4(11) does not
apply. -/
theorem worse_result_no_consequences (o : CollisionOffer)
    (h : o.offeredShare < o.trialShare) : ¬ o.consequencesApply := by
  rintro ⟨-, -, -, -, h', -⟩
  omega

/-- An effective collision offer never leaves the offeror worse off than the
plain apportionment. -/
theorem offeror_not_worse (o : CollisionOffer) (c : Costs) :
    pct (c.before + c.after) (100 - o.trialShare) ≤ o.offerorRecovers c := by
  unfold offerorRecovers
  split
  · unfold pct
    have h1 : c.after * (100 - o.trialShare) ≤ c.after * 100 :=
      Nat.mul_le_mul_left _ (Nat.sub_le _ _)
    calc (c.before + c.after) * (100 - o.trialShare) / 100
        = (c.before * (100 - o.trialShare) + c.after * (100 - o.trialShare)) / 100 := by
          rw [Nat.add_mul]
      _ ≤ (c.before * (100 - o.trialShare) + c.after * 100) / 100 :=
          Nat.div_le_div_right (Nat.add_le_add_left h1 _)
      _ = c.before * (100 - o.trialShare) / 100 + c.after := by
          rw [Nat.add_mul_div_right _ _ (by decide)]
      _ = c.after + c.before * (100 - o.trialShare) / 100 := Nat.add_comm _ _
  · exact Nat.le_refl _

/-- ... and never leaves the offeree better off. -/
theorem offeree_not_better (o : CollisionOffer) (c : Costs) :
    o.offereeRecovers c ≤ pct (c.before + c.after) o.trialShare := by
  unfold offereeRecovers
  split
  · exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_add_right _ _))
  · exact Nat.le_refl _

end CollisionOffer

/-- Offer of 50/50 made Monday 1 February 2027 for a trial starting Monday
1 March 2027 (27 clear days); the offeror is found 40% to blame. -/
def exOffer : CollisionOffer :=
  { cal := Calendar.englandWales, madeOn := ofYMD 2027 2 1, trialStart := ofYMD 2027 3 1,
    lifeOrPersonalInjury := false, offeredShare := 50, inWriting := true,
    costsSamePercentages := true, open21Days := true, expiryTerm := true,
    accepted := false, trialShare := 40, courtConsidersUnjust := false }

example : exOffer.consequencesApply := by decide
example : exOffer.relevantDate = ofYMD 2027 2 22 := by decide
/-- The offeror's costs are £100,000 before 22 February and £50,000 after: it
recovers £110,000 (not the £90,000 of a plain 60% apportionment). The
offeree's costs are £80,000 before and £40,000 after: it recovers only
£32,000 (not £48,000). -/
example : exOffer.offerorRecovers ⟨10000000, 5000000⟩ = 11000000 := by decide
example : CollisionOffer.pct (10000000 + 5000000) 60 = 9000000 := by decide
example : exOffer.offereeRecovers ⟨8000000, 4000000⟩ = 3200000 := by decide
/-- The same offer made on 8 February leaves only 20 clear days. -/
example : ¬ { exOffer with madeOn := ofYMD 2027 2 8 }.consequencesApply := by decide

/-! ## r 61.9: judgment in default -/

/-- r 61.9(1): the state of an admiralty claim on the question of default of
acknowledgment or defence. The "relevant time limits" are inputs: in a claim
in rem the acknowledgment deadline is r 61.3(4) (`aosLastDay`) and the
defence deadline is r 58.10, applied by r 61.1(3) (see `DefaultState.inRem`). -/
structure DefaultState where
  aosFiledOn : Option Date
  aosDeadline : Date
  defenceFiledOn : Option Date
  defenceDeadline : Date
  deriving Repr

namespace DefaultState

/-- r 61.9(1)(a). Modelling choice: unlike r 12.3(1), r 61.9(1)(a) does not
require that no defence has been filed; the text is followed literally. -/
abbrev defaultOfAos (s : DefaultState) (t : Date) : Prop :=
  byDate s.aosFiledOn t = false ∧ s.aosDeadline.num < t.num

/-- r 61.9(1)(b). -/
abbrev defaultOfDefence (s : DefaultState) (t : Date) : Prop :=
  byDate s.defenceFiledOn t = false ∧ s.defenceDeadline.num < t.num

/-- A defence filed at any time before judgment is entered, even late,
prevents judgment in default of defence. -/
theorem defence_before_judgment (s : DefaultState) (t d : Date)
    (h : s.defenceFiledOn = some d) (hd : d.num ≤ t.num) : ¬ s.defaultOfDefence t := by
  rintro ⟨h1, -⟩; simp [byDate, h, hd] at h1

/-- r 61.9(1) in a claim in rem other than a collision claim: the
acknowledgment deadline is r 61.3(4) (`aosLastDay`) and, Part 58 applying
through r 61.1(3), the defence deadline is r 58.10 with any r 15.5 agreed
extension (`Part58.defenceDeadline`). `particularsAfterAos` says whether the
particulars of claim were served after the acknowledgment (r 58.10(2)).

Modelling choice: for service within the jurisdiction
`Part58.defenceDeadline` gives the 28 days of r 15.4(1)(b), the period of a
defendant who has filed an acknowledgment of service. A defendant who files
no acknowledgment has the 14 days of r 15.4(1)(a), which end on the same day
as the r 61.3(4) period when the claim form and particulars are served
together; in that case the claimant may apply under r 61.9(1)(a) for
judgment in default of acknowledgment. -/
def inRem (s : Part58.Service) (claimFormServed particularsServed : Date)
    (particularsAfterAos : Bool) (ext : Part15.Extension)
    (aosFiledOn defenceFiledOn : Option Date) : DefaultState where
  aosFiledOn := aosFiledOn
  aosDeadline := aosLastDay claimFormServed
  defenceFiledOn := defenceFiledOn
  defenceDeadline := Part58.defenceDeadline s particularsServed particularsAfterAos ext

/-- Claim form in rem with particulars served within the jurisdiction on
Monday 11 January 2027. The acknowledgment is due by 25 January
(r 61.3(4)). With no acknowledgment, judgment in default of acknowledgment
is available from 26 January. -/
example :
    let st := inRem .withinJurisdiction (ofYMD 2027 1 11) (ofYMD 2027 1 11) false
      Part15.Extension.none none none
    ¬ st.defaultOfAos (ofYMD 2027 1 25) ∧ st.defaultOfAos (ofYMD 2027 1 26) := by
  decide

/-- The same claim, with an acknowledgment filed on 20 January and no
defence: the defence is due by 8 February (r 15.4(1)(b) with r 58.10,
28 days after the particulars), so judgment in default of defence is
available from 9 February and judgment in default of acknowledgment is not
available. -/
example :
    let st := inRem .withinJurisdiction (ofYMD 2027 1 11) (ofYMD 2027 1 11) false
      Part15.Extension.none (some (ofYMD 2027 1 20)) none
    ¬ st.defaultOfAos (ofYMD 2027 2 9) ∧
      ¬ st.defaultOfDefence (ofYMD 2027 2 8) ∧ st.defaultOfDefence (ofYMD 2027 2 9) := by
  decide

end DefaultState

/-- r 61.9(2): default of a collision statement of case. -/
structure StatementDefault where
  collision : Collision
  /-- When the applicant filed its own collision statement of case. -/
  applicantFiled : Option Date
  /-- When the party against whom judgment is sought filed its statement. -/
  respondentFiled : Option Date

/-- r 61.9(2): judgment in default of a collision statement of case may be
obtained on day `t` only by a party who filed its own within the r 61.4(5)
time, against a party that has not filed by `t`, once that time has
expired. -/
def StatementDefault.mayObtain (s : StatementDefault) (t : Date) : Bool :=
  s.collision.statementLastDay.any fun dl =>
    byDate s.applicantFiled dl && !byDate s.respondentFiled t && decide (dl.num < t.num)

/-- A party that filed its own collision statement of case late can never
obtain judgment in default of its opponent's. -/
theorem late_applicant_no_default (s : StatementDefault) (dl : Date)
    (h : s.collision.statementLastDay = some dl) (ha : byDate s.applicantFiled dl = false)
    (t : Date) : s.mayObtain t = false := by
  simp [StatementDefault.mayObtain, h, ha]

/-- A party that files its collision statement of case before judgment is
entered (even late) cannot suffer judgment in default of it. -/
theorem filed_respondent_safe (s : StatementDefault) (t : Date)
    (h : byDate s.respondentFiled t = true) : s.mayObtain t = false := by
  simp [StatementDefault.mayObtain, h]

/-- r 61.9(3)(a): the papers for a default judgment application in a claim
in rem. -/
structure InRemPapers where
  applicationNotice : Bool
  certificateOfService : Bool
  /-- Evidence proving the claim to the satisfaction of the court. -/
  evidenceProvingClaim : Bool
  deriving Repr

/-- r 61.9(4): the persons who have entered cautions against release and those
served with the application notice. -/
abbrev servedOnCautioners (cautioners served : List Nat) : Prop :=
  cautioners.all served.contains = true

/-- r 61.9(3)(a), (4): a default judgment application in a claim in rem is
properly made. Unlike Part 12, the claimant must prove the claim. -/
abbrev inRemApplicationProper (p : InRemPapers) (cautioners served : List Nat) : Prop :=
  p.applicationNotice = true ∧ p.certificateOfService = true ∧ p.evidenceProvingClaim = true
    ∧ servedOnCautioners cautioners served

/-- r 61.9(3)(b): in a claim in personam the application is made under
Part 12 with any necessary modifications; this model uses Part 12 unchanged. -/
abbrev inPersonamMayObtain (c : Part12.Claim) (t : Date) : Prop := c.mayObtainDefaultJudgment t

/-- Through r 61.9(3)(b), a defendant to an admiralty claim in personam who
acknowledges service and files a defence in time cannot have default
judgment entered against it, as under Part 12. -/
theorem inPersonam_diligent_safe (c : Part12.Claim) (a d : Date)
    (ha : c.aosFiledOn = some a) (ha' : a.num ≤ c.aosDeadline.num)
    (hd : c.defenceFiledOn = some d) (hd' : d.num ≤ c.defenceDeadline.num) (t : Date) :
    ¬ inPersonamMayObtain c t :=
  Part12.Claim.diligent_defendant_safe c a d ha ha' hd hd' t

/-- r 61.9(6): judgment against a person at whose instance a caution against
arrest was entered, for breach of the r 61.7(2)(a)(ii) undertaking.

[QA r61-9-6] The rule says "a notice against arrest". The undertaking it
refers to is the one given under r 61.7(2)(a)(ii) on a request for a caution
against arrest, so the words are read as "caution against arrest". -/
structure CautionUndertakingJudgment where
  claimFormServedOn : Option Date
  /-- Sum claimed in the claim form (pence). -/
  sumClaimed : Nat
  /-- Amount specified in the undertaking (pence). -/
  undertakingAmount : Nat
  /-- When the undertaking was fulfilled, if at all. -/
  fulfilledOn : Option Date
  deriving Repr

/-- r 61.9(6). Modelling choice: the application can be made only once the
14 days have passed without fulfilment. -/
def CautionUndertakingJudgment.mayApply (j : CautionUndertakingJudgment) (t : Date) : Bool :=
  j.claimFormServedOn.any fun s =>
    decide (j.sumClaimed ≤ j.undertakingAmount) && !byDate j.fulfilledOn (s + 14)
      && decide ((s + 14).num < t.num)

theorem caution_judgment_not_before_15_days (j : CautionUndertakingJudgment) (s t : Date)
    (hs : j.claimFormServedOn = some s) (ht : t.num ≤ s.num + 14) : j.mayApply t = false := by
  have : ¬ s.num + 14 < t.num := by omega
  simp [CautionUndertakingJudgment.mayApply, hs, this]

/-- Claim form served 4 January 2027 on a person who undertook security of
£500,000 against a claim of £450,000 and has not provided it: the application
may be made from 19 January 2027. -/
example : CautionUndertakingJudgment.mayApply ⟨some (ofYMD 2027 1 4), 45000000, 50000000, none⟩
    (ofYMD 2027 1 19) = true := by decide
example : CautionUndertakingJudgment.mayApply ⟨some (ofYMD 2027 1 4), 45000000, 50000000, none⟩
    (ofYMD 2027 1 18) = false := by decide

/-- A collision default timeline: the acknowledgment is filed on 13 January
2027, so collision statements of case are due by 13 March 2027. The claimant
files on 1 March and the defendant never files, so judgment in default is
available from 14 March. -/
def exStatementDefault : StatementDefault := ⟨exCollision, some (ofYMD 2027 3 1), none⟩
example : exStatementDefault.mayObtain (ofYMD 2027 3 13) = false := by decide
example : exStatementDefault.mayObtain (ofYMD 2027 3 14) = true := by decide

/-! ## r 61.12–61.14 -/

/-- r 61.12: on a stay of a claim in rem, property under arrest remains under
arrest and security remains in force unless the court orders otherwise.
Returns (still under arrest, security still in force).

Modelling choice: where the court orders otherwise, what happens to the
property and the security depends on the terms of the order; the function
then returns `(false, false)` (neither is preserved by r 61.12). -/
def afterStay (underArrest securityInForce courtOrdersOtherwise : Bool) : Bool × Bool :=
  if courtOrdersOtherwise then (false, false) else (underArrest, securityInForce)

theorem stay_preserves_arrest (a s : Bool) : afterStay a s false = (a, s) := rfl

/-- r 61.13: whether the parties may call expert witnesses. When the court
sits with assessors (collision, navigation/seamanship, or a PD 61 para 13.1
reference) they may not, unless the court orders otherwise. -/
def expertsPermitted (sittingWithAssessors courtOrders : Bool) : Bool :=
  !sittingWithAssessors || courtOrders

theorem assessors_exclude_experts : expertsPermitted true false = false := rfl

/-- r 61.14: unless the court otherwise orders, a Master of the King's Bench
Division may exercise jurisdiction relating to enforcement of an Admiralty
Court money judgment or order. -/
abbrev kbMasterMayEnforce (courtOrdersOtherwise : Bool) : Prop := courtOrdersOtherwise = false

end Part61
end CPR
