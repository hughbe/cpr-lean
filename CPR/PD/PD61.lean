import CPR.Part61.Main
import CPR.Part61.Arrest

/-!
# Practice Direction 61: Admiralty Claims

Supplements CPR Part 61.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part61/pd_part61>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

The practice direction numbers its sections after the rules they supplement
("61.3 – Claims in rem") and its paragraphs from 1.1; there is no para 12.

| Para          | Subject                                                   | Status |
|---------------|-----------------------------------------------------------|--------|
| 1.1–1.2       | PD 58 and PD 57AC apply                                   | formalised (1.1 structural) |
| 2.1–2.5       | The Registrar's directions; appeals from the Registrar    | formalised (2.2 structural) |
| 2.6–2.9       | Personal injury and fatal accident claims                 | formalised (linked to `Part61.ClaimFeatures.venue`; 2.9 structural) |
| 3.1–3.12      | Claims in rem: forms, naming, service, 75 days, inspection | formalised (linked to `Part61.aosLastDay`, `Part61.particularsLastDay`; 3.11 structural) |
| 3A.1–3A.6     | Claims in personam                                        | formalised |
| 4.1–4.5       | Collision statements of case                              | formalised (4.5 structural) |
| 4.5A–4.5D     | Collision defences and replies                            | formalised |
| 4.6           | Case management conference in collision claims            | formalised |
| 4.7           | Fast track procedures where track data is disclosed       | formalised (when the duty arises; the directions as a list) |
| 4.8–4.9       | Shorter and Flexible Trial Schemes                        | formalised |
| 5.1–5.7       | Arrest                                                    | formalised (linked to `Part61.ArrestApplication`; 5.7 structural) |
| 6.1–6.4       | Cautions against arrest                                   | formalised |
| 7.1–7.5       | Release and cautions against release                      | formalised |
| 8.1           | Judgment in default: form ADM13                           | formalised |
| 9.1–9.8       | Sale, priorities, foreign currency                        | formalised |
| 10.1–10.9A    | Limitation claims: forms, CMC, decrees, constitution of a fund | formalised |
| 10.10–10.13   | Payment into court: sterling equivalent of SDRs, deficiency, notice | formalised |
| 10.13A–10.13J | Funds constituted by court-approved security              | formalised |
| 10.14–10.18   | Claims against the fund; CMC                              | formalised (10.18 structural) |
| 11.1–11.5     | The International Oil Pollution Compensation Funds        | formalised (11.1, 11.5 structural) |
| 13.1–13.3     | References to the Registrar                               | formalised |
| 14.1–14.2     | Undertakings to the Marshal                               | formalised |

Counts: 22 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The rules cited in the practice direction (rr 6.15, 10.1(3)(b), 26.13,
30.3, 61.1(2)(bc), 61.2(3), 61.3(4), 61.4(4A), 61.4(10)(a), 61.5(3)(b),
61.5(5)–(6), 61.8(4)(c)–(d), 61.11(12), (15) and (20)(a), Part 11) are
current on legislation.gov.uk to 14 December 2026. Points in the text:

* [QA pd61-para1-2] The bracketed note after para 1.2 ends with a closing
  quotation mark (")”") that has no opening mark.
* [QA pd61-para2-5] Para 2.5 cites "the Access to Justice 1999 (Destination
  of Appeals) Order 2016". The Order's title (art 1(1) of S.I. 2016/917) is
  "the Access to Justice Act 1999 (Destination of Appeals) Order 2016".
* [QA pd61-para2-6] Para 2.6 says a personal injury claim must be started in
  the Admiralty Court if it is made in rem "or if it arises out of a
  collision; see CPR rules 61.2(1)(a)(i) and (ii)". r 61.2(1)(a)(ii) is a
  claim "for damage done by a ship"; collision claims are r 61.2(1)(b)
  (`pi_collision_must`).
* [QA pd61-para4-8] Para 4.8 reads "suitable to tried", missing "be".
* [QA pd61-para4-9] Para 4.9(1) disapplies "paragraphs 2.09 to 2.34" of
  PD 57AB. PD 57AB numbers those paragraphs 2.9 to 2.34. The range takes in
  paras 2.9 to 2.15, on transfer into and out of the Shorter Trials Scheme,
  which paras 4.1 to 4.6 of PD 61 (put "instead") do not replace
  (`pd57abDisapplied`).
* [QA pd61-para10-8] Para 10.8(2) has sub-paragraphs (a) and (c) and no (b).
* [QA pd61-para10-13j] Para 10.13J ends with a closing quotation mark and a
  second full stop (".”.") that have no opening quotation.
* [QA pd61-slips] Square brackets stand in the text of para 10.10(1) ("[the
  claimant]"), para 10.17 ("[or declarations]") and para 14.1 ("[Part 61]").
  Para 10.13H(1) prints "all Interested Parties" where para 10.13G(1) has
  "all interested parties", and para 10.13D prints "payment in to court"
  where paras 10.9A to 10.13 have "payment into court".
* [QA pd61-pd-titles] Para 1.2 cites "Practice Direction 57AC (Witness
  Evidence at Trial)" and para 4.8 "Practice Direction 57AB (Shorter and
  Flexible Trial Schemes)". The titles of those practice directions are
  "Trial Witness Statements in the Business and Property Division" and
  "Shorter and Flexible Trials Schemes".

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)). Every
period of days in the practice direction (7, 14, 21, 35 and 75 days) is
more than 5 days, so every day counts and the `_long` lemmas of `Part02`
reduce each to arithmetic. The "6 weeks" of para 4.6(3) is counted as 42
calendar days (`earliestNormalCMC`). Money is in pence.
-/

namespace CPR
namespace PD61

open Date Part02 Calendar

/-! ## Para 1: other practice directions -/

/-- Para 1.2: PD 57AC applies to trial witness statements in admiralty
claims in the Admiralty Court signed on or after 1 October 2021, in
proceedings whenever begun. -/
def pd57acStart : Date := Date.ofYMD 2021 10 1

def pd57acApplies (signed : Date) : Bool := decide (pd57acStart.num ≤ signed.num)

/-! ## Para 2: the Registrar's directions -/

/-- Para 2.1: the Registrar's written direction after issue. -/
inductive Direction
  /-- (1) transferred to another court. -/
  | transfer
  /-- (2) remaining in the Admiralty Court, dealt with by the Admiralty
  Judge or the Registrar (a), with trial in London or elsewhere (b). -/
  | remain (byRegistrar trialInLondon : Bool)
  deriving DecidableEq, Repr

/-- Paras 2.3–2.4: who gives directions, conducts any CMC and PTR, and tries
the claim. -/
inductive Judge
  | admiraltyJudge
  | registrar
  deriving DecidableEq, Repr

def Direction.manager : Direction → Option Judge
  | .transfer => none
  | .remain true _ => some .registrar
  | .remain false _ => some .admiraltyJudge

/-- Para 2.5: an appeal from the Registrar lies to the Admiralty Judge unless
otherwise ordered, subject to art 4(1)(a) of the Access to Justice Act 1999
(Destination of Appeals) Order 2016 ([QA pd61-para2-5]), under which an
appeal from the holder of an office in Part 2 of Sch 2 to the Senior Courts
Act 1981 lies to a High Court judge. -/
def appealFromRegistrar (otherwiseOrdered : Option Judge) : Judge :=
  otherwiseOrdered.getD .admiraltyJudge

/-! ## Paras 2.6–2.9: personal injury and fatal accident claims -/

/-- Para 2.6: a personal injury or fatal accident claim made in rem, or
arising out of a collision, must be started in the Admiralty Court. A claim
arising out of a collision between ships is a collision claim (r 61.1(2)(d),
s 20(3)(b) Senior Courts Act 1981), so r 61.2(1)(b) applies
([QA pd61-para2-6]). -/
theorem pi_collision_must (c : Part61.ClaimFeatures) (h : c.collision = true) :
    c.venue = .must := by
  simp [Part61.ClaimFeatures.venue, Part61.ClaimFeatures.mustStartInAdmiraltyCourt, h]

theorem pi_inRem_must (c : Part61.ClaimFeatures) (h : c.mode = .inRem) : c.venue = .must :=
  Part61.inRem_must c h

/-- Para 2.8: the features that are likely to make a personal injury claim
need the Admiralty Court's specialist knowledge. -/
structure SpecialistFeatures where
  /-- (a) navigation, seamanship, boat or ship-handling, or sea state. -/
  navigation : Bool
  /-- (b) shipwreck, capsizing, stranding, explosion or fire in the ship. -/
  casualty : Bool
  /-- (c) employer's liability for equipment or working practices peculiar
  to a ship. -/
  shipboardEmployment : Bool
  /-- (d) difficult or novel private international law or Athens Convention
  questions. -/
  conflictOrAthens : Bool
  deriving DecidableEq, Repr

def SpecialistFeatures.any (f : SpecialistFeatures) : Bool :=
  f.navigation || f.casualty || f.shipboardEmployment || f.conflictOrAthens

/-- Where an in personam personal injury claim within s 20(2)(f) should be
started (paras 2.7–2.8). -/
inductive PIVenue
  | admiraltyCourt
  /-- The County Court or the Central Office of the King's Bench Division. -/
  | countyCourtOrKBD
  deriving DecidableEq, Repr

/-- Para 2.8: the venue the practice direction points to. This is the PD 61
content of the r 61.2(2) "should" (`Part61.Venue.shouldWherePD`).

Modelling choice: "likely to include" is read as making any of the listed
features sufficient, and the claimant's own assessment of whether the claim
requires or would benefit from specialist knowledge (`benefits`) decisive
for other claims. -/
def piVenue (f : SpecialistFeatures) (benefits : Bool) : PIVenue :=
  if f.any || benefits then .admiraltyCourt else .countyCourtOrKBD

/-- A non-collision in personam personal injury claim is one where r 61.2(2)
defers to the practice direction. -/
theorem pi_in_personam_defers (c : Part61.ClaimFeatures) (h1 : c.mustStartInAdmiraltyCourt = false)
    (h2 : c.lifeOrPersonalInjury = true) : c.venue = .shouldWherePD := by
  simp [Part61.ClaimFeatures.venue, h1, h2]

/-! ## Para 3: claims in rem -/

/-- Paras 3.1–3.4, 3.9: the forms and naming rules in a claim in rem. -/
structure InRemPapers where
  /-- 3.1: the claim form is in Form ADM1. -/
  adm1 : Bool
  /-- 3.3: the defendant is described. -/
  defendantDescribed : Bool
  /-- 3.4: the acknowledgment of service is in Form ADM2. -/
  adm2 : Bool
  /-- 3.4, 3.9: the person acknowledging is named; if the defendants are
  described (e.g. "the Owners of the Ship X"), the acknowledgment gives the
  description, the full names and the nature of their ownership. -/
  acknowledgerNamed : Bool
  deriving DecidableEq, Repr

def InRemPapers.complies (p : InRemPapers) : Bool :=
  p.adm1 && p.defendantDescribed && p.adm2 && p.acknowledgerNamed

/-- Para 3.5: the r 61.3(4) period for acknowledging service runs from
service of the claim form whether or not it contains particulars of claim. -/
def inRemAosLastDay (claimFormServed : Date) (_particulars : Part07.Particulars) : Date :=
  Part61.aosLastDay claimFormServed

theorem aos_ignores_particulars (cf : Date) (p q : Part07.Particulars) :
    inRemAosLastDay cf p = inRemAosLastDay cf q := rfl

/-- Para 3.6: the ways a claim form in rem may be served. -/
inductive InRemService
  /-- (1)(a) fixed on the outside of the property where it may be seen. -/
  | fixedOnProperty
  /-- (1)(b) for freight: on the cargo, or on the ship that carried it. -/
  | freightCargoOrShip
  /-- (2) left with a custodian who will not permit access. -/
  | leftWithCustodian
  /-- (3) filed at court, where the Marshal has sold the property. -/
  | filedAfterSale
  /-- (4) on the person named in a notice against arrest as authorised to
  accept service. -/
  | onPersonNamedInNotice
  /-- (5) on a solicitor authorised to accept service. -/
  | onSolicitor
  /-- (6) under an agreement providing for service. -/
  | byAgreement
  /-- (7) as the court directs under r 6.15, the property (or part) being
  within the jurisdiction. -/
  | courtDirected
  deriving DecidableEq, Repr

/-- The facts that make each method of para 3.6 available. -/
structure InRemServiceFacts where
  propertyIsFreight : Bool
  custodianRefusesAccess : Bool
  soldByMarshal : Bool
  noticeAgainstArrest : Bool
  solicitorAuthorised : Bool
  agreementForService : Bool
  courtDirects : Bool
  propertyWithinJurisdiction : Bool
  deriving DecidableEq, Repr

def InRemService.available (f : InRemServiceFacts) : InRemService → Bool
  | .fixedOnProperty => !f.propertyIsFreight
  | .freightCargoOrShip => f.propertyIsFreight
  | .leftWithCustodian => f.custodianRefusesAccess
  | .filedAfterSale => f.soldByMarshal
  | .onPersonNamedInNotice => f.noticeAgainstArrest
  | .onSolicitor => f.solicitorAuthorised
  | .byAgreement => f.agreementForService
  | .courtDirected => f.courtDirects && f.propertyWithinJurisdiction

/-- Para 3.6(7): a r 6.15 direction is not available where no part of the
property is within the jurisdiction. -/
theorem court_direction_needs_property (f : InRemServiceFacts)
    (h : f.propertyWithinJurisdiction = false) : InRemService.courtDirected.available f = false := by
  simp [InRemService.available, h]

/-- Paras 3.7–3.8: the Marshal serves where the property is to be arrested
or is already under arrest and the claimant asks; otherwise the claimant
serves. -/
inductive Server
  | marshal
  | claimant
  deriving DecidableEq, Repr

def inRemServer (arrestedOrToBe claimantRequests : Bool) : Server :=
  if arrestedOrToBe && claimantRequests then .marshal else .claimant

/-- Para 3.10: after acknowledgment the claim proceeds as in the Commercial
list, except that the claimant has 75 days to serve particulars (r 61.3(3)(b),
`Part61.particularsLastDay`). -/
theorem particulars_75 (cf : Date) : (Part61.particularsLastDay cf).num = cf.num + 75 := rfl

/-- Para 3.12: any person who pays the prescribed fee may, during office
hours, search for, inspect and copy a claim form in rem, served or not. -/
abbrev mayInspectInRem (feePaid duringOfficeHours : Bool) : Prop :=
  feePaid = true ∧ duringOfficeHours = true

/-! ## Para 3A: claims in personam -/

/-- Paras 3A.3–3A.6: an admiralty claim in personam. -/
structure InPersonamPapers where
  /-- 3A.3: the claim form is in Form ADM1A. -/
  adm1a : Bool
  /-- 3A.3: served by the claimant. -/
  servedByClaimant : Bool
  /-- 3A.5: the defendant is named. -/
  defendantNamed : Bool
  /-- 3A.6: any person filing a defence is named in it. -/
  defenderNamed : Bool
  deriving DecidableEq, Repr

def InPersonamPapers.complies (p : InPersonamPapers) : Bool :=
  p.adm1a && p.servedByClaimant && p.defendantNamed && p.defenderNamed

/-- Paras 3.2, 3A.4: a claimant who is described, not named, must identify
itself by name if another party asks. -/
def claimantMustIdentify (named requested : Bool) : Bool := !named && requested

/-! ## Para 4: collision claims -/

/-- Para 4.2: the collision statement of case (form ADM3). -/
structure CollisionStatement where
  /-- 4.1: in form ADM3. -/
  adm3 : Bool
  /-- 4.2(1): Part 1 answers. -/
  part1Answers : Bool
  /-- 4.2(2)(a)(i): the sequence of material events. -/
  sequence : Bool
  /-- 4.2(2)(a)(ii): all allegations of causative negligence or fault. -/
  allegations : Bool
  /-- 4.2(2)(a)(iii): other material facts relied on. -/
  otherFacts : Bool
  /-- 4.2(2)(b): the relief or remedy claimed. -/
  relief : Bool
  deriving DecidableEq, Repr

def CollisionStatement.complete (s : CollisionStatement) : Bool :=
  s.adm3 && s.part1Answers && s.sequence && s.allegations && s.otherFacts && s.relief

/-- r 61.4(6)(a)–(b) are the form and matters that paras 4.1–4.2 set out. -/
def toR61_4_6 (s : CollisionStatement) (verified : Bool) : Part61.StatementContents :=
  ⟨s.adm3, s.part1Answers && s.sequence && s.allegations && s.otherFacts && s.relief, verified⟩

theorem para4_meets_r61_4_6 (s : CollisionStatement) :
    (toR61_4_6 s true).complete = s.complete := by
  simp [toR61_4_6, Part61.StatementContents.complete, CollisionStatement.complete,
    Bool.and_assoc]

/-- Paras 4.4, 4.5C: copies of collision statements of case (or defences)
are served within 14 days after the last one is filed. -/
def serviceLastDay (lastFiled : Date) : Date := lastFiled + 14

/-- Para 4.5A: how a collision defence treats an allegation in Part 2 of
another party's collision statement of case. -/
inductive Response
  | denied
  | notAdmittedProofRequired
  | admitted
  deriving DecidableEq, Repr

/-- Para 4.5A(3)–(4): the treatment of an allegation the defence responds to
(`some r`) or fails to deal with (`none`). An allegation not dealt with is
taken as requiring proof if the defence sets out a case on the issue to
which it is relevant, and otherwise as admitted. -/
def treatment (response : Option Response) (caseOnIssue : Bool) : Response :=
  match response with
  | some r => r
  | none => if caseOnIssue then .notAdmittedProofRequired else .admitted

theorem silence_admits : treatment none false = .admitted := rfl
theorem silence_with_case_requires_proof : treatment none true = .notAdmittedProofRequired := rfl

/-- Para 4.5A(2): a denial states its reasons and any different version of
events (which may be by reference to the party's own statement). -/
def denialComplies (reasons differentVersion versionStated : Bool) : Bool :=
  reasons && (!differentVersion || versionStated)

/-- Para 4.5D(b): the last day for serving a collision reply: 14 days after
the last reply is filed, or, where no other reply is filed, 35 days after the
last collision defence was filed. -/
def replyServiceLastDay (lastDefenceFiled : Date) (lastOtherReply : Option Date) (ownReply : Date) :
    Date :=
  match lastOtherReply with
  | some r => (if ownReply.num ≤ r.num then r else ownReply) + 14
  | none => lastDefenceFiled + 35

/-- The 35 days of para 4.5D(b)(ii) are the 14 days for serving defences
(para 4.5C) and the 21 days for a reply after service of a defence
(r 61.4(6D)(a), `Part61.collisionReplyLastDay`). -/
theorem thirty_five (d : Date) :
    (Part61.collisionReplyLastDay (serviceLastDay d)).num = d.num + 35 := by
  simp [Part61.collisionReplyLastDay, serviceLastDay]

/-- Para 4.6(2): the claimant applies for the mandatory CMC within 7 days
after the last collision defence is filed; failing that, any other party
may apply. -/
abbrev claimantCMCApplicationInTime (cal : Calendar) (lastDefence applied : Date) : Prop :=
  withinDaysAfter cal 7 lastDefence applied

/-- Para 4.6(3): the CMC normally takes place on the first available date
6 weeks after the last collision defence is filed. -/
def earliestNormalCMC (lastDefence : Date) : Date := lastDefence + 42

/-- Para 4.7: the directions the court may give to adopt fast track
procedures on liability. -/
inductive FastTrackDirection
  /-- (a) disclosure limited to contemporaneous documents. -/
  | limitDisclosure
  /-- (b) witnesses limited to those most closely involved. -/
  | limitWitnesses
  /-- (c) expert evidence excluded or limited. -/
  | limitExperts
  /-- (d) memorandum of agreement and dispute, with an agreed track plot. -/
  | memorandum
  /-- (e) no oral evidence. -/
  | noOralEvidence
  /-- (f) one assessor or none. -/
  | limitAssessors
  /-- (g) no oral hearing: decision on an agreed bundle and written
  submissions of at most 10 pages (or as approved). -/
  | paperDetermination
  /-- (h) allocation to a deputy High Court Judge or the Admiralty
  Registrar. -/
  | allocateToDeputyOrRegistrar
  /-- (i) a costs capping order. -/
  | costsCapping
  deriving DecidableEq, Repr

/-- Para 4.7: the court will seek to adopt fast track procedures where track
data has been disclosed under r 61.4(4A) as in a party's control. -/
def fastTrackDuty (trackDataDisclosed : Bool) : Bool := trackDataDisclosed

/-- Para 4.7(1)(g)(ii): the page limit for written submissions, unless the
court approves another length. -/
def submissionsWithinLimit (pages : Nat) (approvedLimit : Option Nat) : Bool :=
  decide (pages ≤ approvedLimit.getD 10)

/-- Para 4.8: parties are expected to consider PD 57AB only in collision
actions outside r 61.4(4A) and para 4.7. -/
def considerPD57AB (trackDataDisclosed : Bool) : Bool := !trackDataDisclosed

/-- Para 4.9(1): the paragraphs of PD 57AB's Section 2 that do not apply to
collision claims, read as 2.9 to 2.34 ([QA pd61-para4-9]). -/
def pd57abDisapplied (sub : Nat) : Bool := 9 ≤ sub && sub ≤ 34

/-- The range includes PD 57AB paras 2.9–2.15 (transfer into and out of the
Shorter Trials Scheme), which PD 61 paras 4.1–4.6 do not replace. -/
example : (List.range 7).all (fun i => pd57abDisapplied (9 + i)) = true := by decide

/-! ## Para 5: arrest -/

/-- Paras 5.1, 5.3: the arrest papers. -/
structure ArrestPapers where
  /-- 5.1(1): application in form ADM4, containing an undertaking. -/
  adm4WithUndertaking : Bool
  /-- 5.1(2): declaration in form ADM5. -/
  adm5 : Bool
  /-- 5.3: the declaration is verified by a statement of truth. -/
  verified : Bool
  /-- 5.3(1)(a)–(c): the claim (unsatisfied) and any ship, the property
  (with ship name and port of registry), and any security sought. -/
  everyClaimMatters : Bool
  /-- The claim is against a ship by virtue of s 21(4) Senior Courts Act
  1981. -/
  s21_4 : Bool
  /-- 5.3(2)(a)–(c): the person liable in personam, their relationship to
  the ship when the claim arose, and their ownership or demise charter at
  issue. -/
  s21_4Matters : Bool
  /-- r 61.5(5) or (6) applies. -/
  consularCase : Bool
  /-- 5.3(3): the notice has been sent or served. -/
  consularNoticeStated : Bool
  /-- The claim concerns liability under s 153 Merchant Shipping Act 1995. -/
  s153 : Bool
  /-- 5.3(4): the facts showing s 166(2) does not bar the claim. -/
  s166Facts : Bool
  deriving DecidableEq, Repr

/-- Paras 5.1 and 5.3: the declaration and application comply. -/
def ArrestPapers.complies (p : ArrestPapers) : Bool :=
  p.adm4WithUndertaking && p.adm5 && p.verified && p.everyClaimMatters
    && (!p.s21_4 || p.s21_4Matters) && (!p.consularCase || p.consularNoticeStated)
    && (!p.s153 || p.s166Facts)

/-- Para 5.2: the court issues a warrant when it receives an application
complying with the rules and the practice direction. The rules' conditions
are `Part61.ArrestApplication.mayIssue`; the declaration that r 61.5(3)(b)
requires is the ADM5 declaration of para 5.3. -/
abbrev warrantIssues (a : Part61.ArrestApplication) (p : ArrestPapers) : Prop :=
  a.mayIssue ∧ p.complies = true ∧ a.declarationFiled = p.adm5

/-- An application whose declaration does not state every matter in para
5.3(1)(a)–(c) (for example the ship's port of registry, para 5.3(1)(b)) does
not lead to a warrant. -/
theorem incomplete_declaration_no_warrant (a : Part61.ArrestApplication) (p : ArrestPapers)
    (h : p.everyClaimMatters = false) : ¬ warrantIssues a p := by
  rintro ⟨-, h2, -⟩
  simp [ArrestPapers.complies, h] at h2

/-- Para 5.5: how property is arrested. -/
inductive ArrestMethod
  /-- (1) service of the warrant (form ADM9) as in para 3.6(1). -/
  | serveWarrant
  /-- (2)(a) notice of issue of the warrant served on the property. -/
  | noticeOnProperty
  /-- (2)(b) notice given to those in charge of the property. -/
  | noticeToThoseInCharge
  deriving DecidableEq, Repr

def ArrestMethod.available (warrantServiceReasonablyPracticable : Bool) : ArrestMethod → Bool
  | .serveWarrant => true
  | _ => !warrantServiceReasonablyPracticable

/-! ## Paras 6–9: cautions, release, default, sale -/

/-- The Admiralty forms named in paras 3.1–10.14. -/
inductive Form
  | adm1 | adm1a | adm2 | adm3 | adm4 | adm5 | adm6 | adm7 | adm9 | adm10 | adm11 | adm12
  | adm12a | adm13 | adm14 | adm15 | adm16 | adm16a | adm16b | adm17 | adm17a | adm18 | adm20
  | adm21
  deriving DecidableEq, Repr

/-- The step each form is used for. -/
inductive Step
  | claimInRem | claimInPersonam | aosInRem | collisionStatement | arrestApplication
  | arrestDeclaration | consularNotice | cautionAgainstArrest | warrant | standardDirections
  | cautionAgainstRelease | releaseRequest | withdrawCautionAgainstRelease | defaultJudgment
  | saleOrder | limitationClaim | limitationAdmission | limitationDefence | limitationAos
  | restrictedDecreeApplication | generalDecreeApplication | restrictedDecree | claimAgainstFund
  | inabilityDeclaration
  deriving DecidableEq, Repr

/-- Paras 3.1, 3.4, 3A.3, 4.1, 5.1, 5.4–5.6, 6.2, 7.1, 7.4–7.5, 8.1, 9.2,
10.1–10.6, 10.14, 10.16: the form for each step. -/
def Step.form : Step → Form
  | .claimInRem => .adm1
  | .claimInPersonam => .adm1a
  | .aosInRem => .adm2
  | .collisionStatement => .adm3
  | .arrestApplication => .adm4
  | .arrestDeclaration => .adm5
  | .consularNotice => .adm6
  | .cautionAgainstArrest => .adm7
  | .warrant => .adm9
  | .standardDirections => .adm10
  | .cautionAgainstRelease => .adm11
  | .releaseRequest => .adm12
  | .withdrawCautionAgainstRelease => .adm12a
  | .defaultJudgment => .adm13
  | .saleOrder => .adm14
  | .limitationClaim => .adm15
  | .limitationAdmission => .adm16
  | .limitationDefence => .adm16a
  | .limitationAos => .adm16b
  | .restrictedDecreeApplication => .adm17
  | .generalDecreeApplication => .adm17a
  | .restrictedDecree => .adm18
  | .claimAgainstFund => .adm20
  | .inabilityDeclaration => .adm21

/-- No two steps share a form. -/
theorem form_injective (a b : Step) (h : a.form = b.form) : a = b := by
  cases a <;> cases b <;> first | rfl | (simp [Step.form] at h)

/-- Para 6.1: entering a caution against arrest is not a submission to the
jurisdiction. -/
def cautionIsSubmission : Bool := false

/-- Paras 6.4, 7.3: the Register is open for inspection when the Admiralty
and Commercial Registry is open. -/
def registerOpen (registryOpen : Bool) : Bool := registryOpen

/-- Para 9.1: those on whom an application about sale or proceeds is served
(the application is heard in public). -/
inductive SaleServee
  | party
  | cautionerAgainstRelease
  | marshal
  deriving DecidableEq, Repr

def saleServees : List SaleServee := [.party, .cautionerAgainstRelease, .marshal]

/-- Paras 9.3–9.4: who may order sale before judgment, or determine
priorities, unless the Admiralty Judge orders otherwise. -/
def mayDecideSaleOrPriorities (j : Judge) (admiraltyJudgeOrdersOtherwise : Bool) : Bool :=
  j == .admiraltyJudge || admiraltyJudgeOrdersOtherwise

/-- r 61.1(4) gives the Registrar the Admiralty Judge's powers "except where
a rule or practice direction provides otherwise"; paras 9.3–9.4 provide
otherwise for sale before judgment and priorities. -/
theorem registrar_excluded : mayDecideSaleOrPriorities .registrar false = false ∧
    ¬ Part61.registrarHasPower true := by decide

/-- Para 9.5: foreign currency proceeds paid in by the Marshal go on one-day
call interest-bearing account unless the court orders otherwise. -/
inductive Deposit
  | oneDayCall
  | longerTerm
  deriving DecidableEq, Repr

def foreignCurrencyDeposit (foreign courtOrdersLonger : Bool) : Option Deposit :=
  if foreign then some (if courtOrdersLonger then .longerTerm else .oneDayCall) else none

/-! ## Para 10: limitation claims -/

/-- Para 10.1(2): the declaration accompanying a limitation claim form. -/
structure LimitationDeclaration where
  /-- (a) the facts relied on. -/
  facts : Bool
  /-- (b) names and addresses (if known) of others with claims arising from
  the occurrence, other than named defendants and interested parties. -/
  otherClaimants : Bool
  verified : Bool
  deriving DecidableEq, Repr

def LimitationDeclaration.complete (d : LimitationDeclaration) : Bool :=
  d.facts && d.otherClaimants && d.verified

/-- Para 10.7: the claimant's application for a CMC where the right to limit
is not admitted and a general decree is sought: within 7 days after the last
defence was filed or the time for filing it expired. -/
abbrev limitationCMCApplicationInTime (cal : Calendar) (trigger applied : Date) : Prop :=
  withinDaysAfter cal 7 trigger applied

/-- Para 10.8: what the Registrar may do on an application under
r 61.11(12) ([QA pd61-para10-8]). -/
inductive Para10_8
  /-- (1) grant a general limitation decree. -/
  | grantDecree
  /-- (2)(a) order service of a defence (if no decree). -/
  | orderDefence
  /-- (2)(c) other case management directions (if no decree). -/
  | otherDirections
  deriving DecidableEq, Repr

/-- Paras 10.9A and r 61.11(18): how a limitation fund is constituted. -/
inductive Constitution
  | payment
  | security
  | combination
  deriving DecidableEq, Repr

/-- Para 10.9: a lapse under r 61.11(20)(a) does not prevent a new fund. -/
abbrev mayEstablishNewFund (_previousLapsed : Bool) : Prop := True

/-- Para 10.10: the sum paid in: the sterling equivalent of the special
drawing rights claimed, plus interest from the occurrence to payment in.
The rate is in pence per 1,000 SDR, so that the IMF's published sterling
value can be used to four decimal places of a pound. -/
def sterlingEquivalent (sdr pencePer1000SDR : Nat) : Nat := sdr * pencePer1000SDR / 1000

def requiredPayment (sdr pencePer1000SDR interest : Nat) : Nat :=
  sterlingEquivalent sdr pencePer1000SDR + interest

/-- Para 10.11(2): where the rate on the day of payment differs from the one
used, the claimant may pay in the deficiency (a) or apply for payment out of
the excess (b). -/
def deficiency (required paid : Nat) : Nat := required - paid
def excess (required paid : Nat) : Nat := paid - required

/-- At most one of a deficiency and an excess arises. -/
theorem deficiency_or_excess (r p : Nat) : deficiency r p = 0 ∨ excess r p = 0 := by
  unfold deficiency excess; omega

/-- Para 10.11(2)(a): a top-up paid in within 14 days after the original
payment is treated (except for interest on money in court) as made on the
date of that payment. -/
def topUpTreatedDate (cal : Calendar) (original topUp : Date) : Date :=
  if decide (withinDaysAfter cal 14 original topUp) then original else topUp

/-- Para 10.13: the notice of payment into court. -/
structure PaymentNotice where
  /-- (1)(a) the date of payment in. -/
  date : Bool
  /-- (1)(b) the amount and how it was calculated. -/
  amountAndCalculation : Bool
  /-- (1)(c) the amount and rate of interest. -/
  interest : Bool
  /-- (1)(d) the period it relates to. -/
  period : Bool
  deriving DecidableEq, Repr

def PaymentNotice.complete (n : PaymentNotice) : Bool :=
  n.date && n.amountAndCalculation && n.interest && n.period

/-- Paras 10.13A–10.13B: an application to approve security. -/
structure SecurityApplication where
  /-- 10.13B(1): accompanied by the security or a draft. -/
  securityOrDraft : Bool
  /-- 10.13B(2)(a): evidence of adequacy. -/
  adequacyEvidence : Bool
  /-- The security is expressed in sterling. -/
  inSterling : Bool
  /-- 10.13B(2)(b): evidence of the sterling equivalent of the SDRs on the
  date of the application. -/
  sterlingEvidence : Bool
  deriving DecidableEq, Repr

def SecurityApplication.complete (a : SecurityApplication) : Bool :=
  a.securityOrDraft && a.adequacyEvidence && (!a.inSterling || a.sterlingEvidence)

/-- Para 10.13C: the court shall approve the security if satisfied that it is
adequate in all the circumstances. -/
abbrev mustApprove (adequate : Bool) : Prop := adequate = true

/-- Para 10.13D: security expressed in sterling is in the amount of a payment
in under paras 10.10 and 10.11(1). -/
def securityAmount (sdr pencePer1000SDR interest : Nat) : Nat :=
  requiredPayment sdr pencePer1000SDR interest

/-- Para 10.13F: who may apply to set aside the approval of a security. -/
inductive SetAsideGround
  /-- (1) the applicant was not given notice of the application to approve. -/
  | noNotice
  /-- (2) circumstances relevant to adequacy have changed. -/
  | changedCircumstances
  deriving DecidableEq, Repr

/-- Paras 10.13G(3) and 10.13H(3): when a set-aside application is made in
time. Under ground (1) it must be made within 21 days of receipt of a
para 10.13E notice, if the applicant received one. Otherwise, and under
ground (2), it must be made as soon as reasonably practicable; whether it was
is supplied as an input. -/
abbrev setAsideInTime (cal : Calendar) (g : SetAsideGround) (noticeReceived : Option Date)
    (applied : Date) (asSoonAsPracticable : Bool) : Prop :=
  match g, noticeReceived with
  | .noNotice, some r => withinDaysAfter cal 21 r applied
  | _, _ => asSoonAsPracticable = true

/-- Para 10.13I: the orders on a set-aside application. -/
inductive SetAsideOrder
  | confirm
  | setAside
  | reconstitute
  deriving DecidableEq, Repr

/-- Para 10.13J: a fund constituted by payment may be reconstituted by
security under paras 10.13A–10.13E ([QA pd61-para10-13j]). -/
def mayReconstitute (c : Constitution) : Bool :=
  c == .payment || c == .combination

/-- Para 10.17: the Registrar fixes the CMC no later than 7 days after the
time for filing claims or declarations. -/
def limitationCMCFixedBy (claimsDeadline : Date) : Date := claimsDeadline + 7

/-! ## Para 11: the International Oil Pollution Compensation Funds -/

/-- The Fund (IOPC Fund 1992) and the Supplementary Fund. -/
inductive Fund
  | fund1992
  | supplementary
  deriving DecidableEq, Repr

/-- Para 11.2: notice given to the Fund under para 11.1 is deemed given to the
Supplementary Fund. -/
def noticeReaches (givenToFund : Bool) : Fund → Bool
  | .fund1992 => givenToFund
  | .supplementary => givenToFund

/-- Para 11.3: those on whom notice of intervention is served. -/
inductive InterventionServee
  | owner
  | guarantor
  | court
  deriving DecidableEq, Repr

/-- Para 11.3: either Fund may intervene, whether or not served with
notice. -/
abbrev mayIntervene (_f : Fund) (_served : Bool) : Prop := True

/-- Para 11.4: after judgment against a Fund (under s 175 or s 176A of the
Merchant Shipping Act 1995), the Registrar sends that Fund a stamped copy. -/
def judgmentCopyTo (f : Fund) : Fund := f

/-! ## Para 13: references to the Registrar -/

/-- Para 13.2: the timetable after a reference is ordered, unless the court
orders otherwise. -/
def referenceParticularsLastDay (order : Date) : Date := order + 14

def referenceDefenceLastDay (particularsServed : Date) : Date := particularsServed + 14

/-- Para 13.3: the claimant applies for a CMC within 7 days after the defence
is filed. -/
def referenceCMCApplicationLastDay (defenceFiled : Date) : Date := defenceFiled + 7

/-- Para 13.2(4): vouchers are appended to the first statement of case,
cross-referenced to the sums claimed, unless there is a compelling reason. -/
def vouchersComply (appended crossReferenced compellingReason : Bool) : Bool :=
  compellingReason || (appended && crossReferenced)

/-! ## Para 14: undertakings to the Marshal -/

/-- Para 14.1: an undertaking to the Marshal is given in writing to his
satisfaction, or under other arrangements he requires. -/
def undertakingGiven (inWritingSatisfactory otherArrangement : Bool) : Bool :=
  inWritingSatisfactory || otherArrangement

/-- Para 14.2: a party dissatisfied with the Marshal's direction may apply to
the Registrar for a ruling. -/
abbrev mayApplyForRuling (dissatisfied : Bool) : Prop := dissatisfied = true

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

example : pd57acApplies (ymd 2021 10 1) = true ∧ pd57acApplies (ymd 2021 9 30) = false := by decide

/-- A claim form in rem served on Monday 11 January 2027: acknowledgment by
Monday 25 January (whether or not particulars were included, para 3.5);
particulars by Saturday 27 March (para 3.10). -/
example : inRemAosLastDay (ymd 2027 1 11) .withClaimForm = ymd 2027 1 25 := by decide
example : Part61.particularsLastDay (ymd 2027 1 11) = ymd 2027 3 27 := by decide

/-- The last collision defence is filed on Monday 1 March 2027: copies are
served by Monday 15 March (para 4.5C); the claimant applies for a CMC by
Monday 8 March (para 4.6(2)); the CMC is normally on or after Monday
12 April (para 4.6(3)); with no other reply, a reply is served by Monday
5 April (para 4.5D(b)(ii)). -/
example : serviceLastDay (ymd 2027 3 1) = ymd 2027 3 15 := by decide
example : claimantCMCApplicationInTime ew (ymd 2027 3 1) (ymd 2027 3 8) := by decide
example : ¬ claimantCMCApplicationInTime ew (ymd 2027 3 1) (ymd 2027 3 9) := by decide
example : earliestNormalCMC (ymd 2027 3 1) = ymd 2027 4 12 := by decide
example : replyServiceLastDay (ymd 2027 3 1) none (ymd 2027 3 20) = ymd 2027 4 5 := by decide

/-- A limitation fund of 10,000,000 SDR at £1.0500 per SDR (105,000 pence per
1,000 SDR) with £250,000 interest: £10,750,000 is paid in. -/
example : requiredPayment 10000000 105000 25000000 = 1075000000 := by decide

/-- £10,500,000 paid in on Wednesday 22 December 2027, against £10,750,000
required at the rate of the day: the £250,000 deficiency paid on Wednesday
5 January 2028 is treated as paid on 22 December; one paid on Thursday
6 January is not. -/
example : deficiency 1075000000 1050000000 = 25000000 := by decide
example : topUpTreatedDate ew (ymd 2027 12 22) (ymd 2028 1 5) = ymd 2027 12 22 := by decide
example : topUpTreatedDate ew (ymd 2027 12 22) (ymd 2028 1 6) = ymd 2028 1 6 := by decide

/-- A defendant who received notice of an approved security on Friday
1 October 2027 must apply to set the approval aside by Friday 22 October. -/
example : setAsideInTime ew .noNotice (some (ymd 2027 10 1)) (ymd 2027 10 22) false := by decide
example : ¬ setAsideInTime ew .noNotice (some (ymd 2027 10 1)) (ymd 2027 10 23) false := by decide

end PD61
end CPR
