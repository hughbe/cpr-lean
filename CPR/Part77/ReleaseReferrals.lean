import CPR.Part01.Main
import CPR.Part02.Time

/-!
# CPR Part 77, Section 3: referral of release decisions (rr 77.16–77.33)

Inserted by the Civil Procedure (Amendment No. 3) Rules 2025 (S.I.
2025/1229), in force 31 December 2025. The definitive text is
<https://www.legislation.gov.uk/uksi/1998/3132/part/77> (current to
14 December 2026). The page
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part77>
agrees with it on Section 3 except in r 77.30(1) (see below). Sources,
prospective amendments and the table for Sections 1–2 are in
`CPR/Part77/Main.lean`; this file shares no definitions with it.

Where the Secretary of State directs the Parole Board to refer a release
decision to the High Court, the Secretary of State is claimant and the
prisoner defendant in Part 8 proceedings. Sub-section 2 provides a
non-disclosure procedure: the court may withhold "relevant material" from the
defendant where disclosure would harm the prevention of disorder or crime or
someone's health or welfare, with a special advocate if the court so
directs. Unlike Parts 76, 79 and 80 the grounds are not national security,
the overriding objective is not modified (Part 77 is not in r 1.2(b)), and
there is no mandatory oral hearing on the claimant's objection.

| Rule | Subject | Status |
|---|---|---|
| r 77.16 | Scope | structural |
| r 77.17 | Part 8 applies with modifications | structural |
| r 77.18 | Parties; rr 8.7, 8.8 disapplied | formalised (`isParty`, `part8RuleApplies`) |
| r 77.19 | Claim form; material within 2 days; reliance; continuing duty | formalised |
| r 77.20 | Personal service; certificate within 7 days | formalised (`ServiceFacts`) |
| r 77.21 | When a non-disclosure application is made | formalised (`applicationTimely`) |
| r 77.22 | Part 2 of the 2013 Act: Part 82 applies | formalised (`governingRegime`) |
| r 77.23 | Grounds for withholding; the four directions | formalised (`WithholdingTest`, `Direction`) |
| r 77.24 | Contents of the application; notification; SA submissions | formalised |
| r 77.25 | Consideration; undertakings; serve or not rely | formalised |
| r 77.26 | Private hearings; notice of hearing | formalised |
| r 77.27 | Special advocates: direction, functions, service, reliance | formalised |
| r 77.28 | Special advocate communications | formalised (`SACommunication.permitted`) |
| r 77.29 | Consideration of the claimant's objection | formalised (`mayDecideWithoutHearing`) |
| r 77.30 | Failure to comply with directions | formalised |
| r 77.31 | Withheld reasons; separate judgment | formalised (`reasonsMayBeWithheld`) |
| r 77.32 | rr 5.4B, 5.4C disapplied | formalised (`part5RuleApplies`) |
| r 77.33 | Appeals to the Court of Appeal | formalised (`AppealFacts`) |

Counts (18 rules): formalised 16, structural 2 (rr 77.16, 77.17), partial 0,
omitted 0.

## Points in the official text

* [QA r77-30-1] r 77.30(1) reads "Where the clamant or special advocate fails
  to comply with a direction of the court, the court may serve on the
  claimant or the special advocate a notice", as in S.I. 2025/1229 as made.
  "clamant" is a typing error for "claimant". justice.gov.uk prints
  "claimant". The model reads "claimant" (`NonCompliance`).
* [QA part77-contents-r77-29] The contents entry for r 77.29 reads
  "Consideration of the claimant’s objection under rule 77.27(7)(b)" on both
  sites. Rule 77.27 has paragraphs (1) to (3) only; the objection procedure is
  in r 77.28(7)(b), which the heading over the rule and r 77.29(1) cite.
* [QA r77-27-2-a-r77-28] r 77.27(2)(a) speaks of "the party", which has no
  antecedent; r 77.28(3) has no "or" before (d); r 77.28(5)(b) repeats the
  lead-in's "with". See `SAFunction` and `SACommunication.permitted`.
-/

namespace CPR
namespace Part77
namespace ReleaseReferrals

open Date Part02

/-! ## Sub-section 1: general (rr 77.16–77.20) -/

/-- r 77.16: the two statutory bases for a referral. -/
inductive Basis
  /-- Crime (Sentences) Act 1997 s 32ZAA. -/
  | s32ZAA_1997
  /-- Criminal Justice Act 2003 s 256AZBA. -/
  | s256AZBA_2003
  deriving DecidableEq, Repr

/-- Persons concerned in a referral. -/
inductive Person
  | secretaryOfState
  | prisoner
  | paroleBoard
  /-- A victim as defined in s 1 of the Victims and Prisoners Act 2024. -/
  | victim
  | specialAdvocate
  | defendantLawyer
  | attorneyGeneral
  | court
  | other
  deriving DecidableEq, Repr

/-- r 77.18(a)–(d): the referral is treated as the Secretary of State's
application; the Secretary of State is claimant, the prisoner defendant;
the Parole Board and victims are not parties. -/
def isParty : Person → Bool
  | .secretaryOfState | .prisoner => true
  | _ => false

theorem parole_board_not_party : isParty .paroleBoard = false ∧ isParty .victim = false :=
  ⟨rfl, rfl⟩

/-- r 77.18(e): rr 8.7 (Part 20 claims) and 8.8 (objection to Part 8) do not
apply; r 77.19(2) also modifies r 8.5(1). -/
def part8RuleApplies (rule : String) : Bool := !(rule == "8.7" || rule == "8.8")

/-- r 77.19(1): what the claim form must state. -/
structure ClaimForm where
  /-- (a): the Parole Board has been directed to refer because the claimant
  considers (i) release would be likely to undermine public confidence in
  the parole system ... -/
  publicConfidenceGround : Bool
  /-- ... and (ii) the High Court might not be satisfied that confinement is
  no longer necessary for the protection of the public. -/
  publicProtectionGround : Bool
  /-- (b) the statutory provisions under which the direction was made. -/
  identifiesProvisions : Bool
  /-- (c) that further material will be filed and served under (2). -/
  undertakesFurtherMaterial : Bool
  deriving DecidableEq, Repr

/-- Both limbs of r 77.19(1)(a) must be stated ("and"). -/
abbrev ClaimForm.complete (c : ClaimForm) : Prop :=
  c.publicConfidenceGround = true ∧ c.publicProtectionGround = true ∧
    c.identifiesProvisions = true ∧ c.undertakesFurtherMaterial = true

/-- r 77.19(2): the claimant's material, filed and served "not later than
two days after the date on which the claim form is filed" (a modification
of r 8.5(1)). Two days is within r 2.8(4), so weekends and bank holidays do
not count. Subject to r 77.21 (non-disclosure). -/
abbrev materialInTime (cal : Calendar) (claimFiled d : Date) : Prop :=
  withinDaysAfter cal 2 claimFiled d

/-- r 77.19(2)(a)–(e): the material. -/
structure ClaimantMaterial where
  reasons : Bool
  licenceConditionRepresentations : Bool
  paroleBoardDecisionLetter : Bool
  allParoleBoardInformationAndReports : Bool
  furtherRelevantInformation : Bool
  deriving DecidableEq, Repr

/-- r 77.19(4): the claimant may not rely on written evidence or
information unless it has been served under a rule, practice direction or
direction of the court, or the court gives permission. -/
structure Reliance where
  servedUnderRuleOrPD : Bool
  servedUnderDirection : Bool
  courtPermission : Bool
  deriving DecidableEq, Repr

abbrev Reliance.mayRely (r : Reliance) : Prop :=
  r.servedUnderRuleOrPD = true ∨ r.servedUnderDirection = true ∨ r.courtPermission = true

/-- r 77.19(5): until the proceedings end, the claimant must file and serve
material that adversely affects its case or supports the defendant's. The
paragraph begins "Without prejudice to Sub-section 2". -/
def mustDiscloseOnContinuingDuty (adverseToClaimant supportsDefendant : Bool) : Bool :=
  adverseToClaimant || supportsDefendant

/-- r 77.20: service on the prisoner. -/
structure ServiceFacts where
  /-- r 6.7 (service on a solicitor) applies. -/
  r6_7Applies : Bool
  /-- (1)(a): the claim form is served personally under r 6.5. -/
  claimFormPersonal : Bool
  /-- (2): the defendant has given an address for service under
  r 6.23(2)(a). -/
  addressForServiceGiven : Bool
  /-- (2): other documents are served personally under r 6.22. -/
  otherDocumentsPersonal : Bool
  deriving DecidableEq, Repr

abbrev ServiceFacts.compliant (s : ServiceFacts) : Prop :=
  (s.r6_7Applies = false → s.claimFormPersonal = true) ∧
    (s.addressForServiceGiven = false → s.otherDocumentsPersonal = true)

/-- r 77.20(1)(b): the certificate of service under r 6.17(2)(a) is filed
within 7 days of service of the claim form (unless r 6.7 applies). -/
abbrev certificateInTime (cal : Calendar) (served d : Date) : Prop :=
  withinDaysAfter cal 7 served d

/-! ## Sub-section 2: non-disclosure (rr 77.21–77.33) -/

/-- r 77.21: the moments at which a non-disclosure application (under s 6(2)
of the Justice and Security Act 2013 or r 77.23) must be made. -/
inductive ApplicationMoment
  /-- (a) when filing the r 77.19(2) material. -/
  | withInitialMaterial
  /-- (b) when filing additional material later. -/
  | withAdditionalMaterial
  /-- At any other time. -/
  | otherTime
  deriving DecidableEq, Repr

def applicationTimely : ApplicationMoment → Bool
  | .otherTime => false
  | _ => true

/-- r 77.22: which regime governs non-disclosure. -/
inductive Regime
  /-- Part 2 of the Justice and Security Act 2013 applies: Part 82 governs. -/
  | part82
  /-- Otherwise the r 77.23 procedure. -/
  | rule77_23
  deriving DecidableEq, Repr

def governingRegime (jsaPart2Applies : Bool) : Regime :=
  if jsaPart2Applies then .part82 else .rule77_23

/-- r 77.23(1): the court's assessment of the relevant material. -/
structure WithholdingTest where
  /-- (a)(i) disclosure would adversely affect the prevention of disorder or
  crime. -/
  harmsCrimePrevention : Bool
  /-- (a)(ii) ... or the health or welfare of the defendant or another. -/
  harmsHealthOrWelfare : Bool
  /-- (b) withholding is a necessary and proportionate measure. -/
  necessaryAndProportionate : Bool
  deriving DecidableEq, Repr

/-- r 77.23(1): when the rule applies. -/
abbrev WithholdingTest.applies (t : WithholdingTest) : Prop :=
  (t.harmsCrimePrevention = true ∨ t.harmsHealthOrWelfare = true) ∧
    t.necessaryAndProportionate = true

/-- Harm alone does not satisfy r 77.23(1); withholding must also be
necessary and proportionate. -/
theorem harm_alone_insufficient (t : WithholdingTest) (h : t.necessaryAndProportionate = false) :
    ¬ t.applies := by
  rintro ⟨-, h'⟩
  rw [h] at h'
  cases h'

/-- r 77.23(2)(a)–(d): the four directions, one of which the court *must*
give where the rule applies. -/
inductive Direction
  /-- (a) withheld from the defendant and their legal representative. -/
  | withheldFromBoth
  /-- (b) withheld from the defendant but disclosed (in full, summary or
  redacted form) to their legal representative on an undertaking. -/
  | lawyerOnlyOnUndertaking
  /-- (c) disclosed to both in summary or redacted form. -/
  | summaryToBoth
  /-- (d) withheld from both but disclosed to a special advocate. -/
  | specialAdvocateOnly
  deriving DecidableEq, Repr

/-- Whether the defendant personally sees the material (in some form) under
each direction. -/
def Direction.defendantSees : Direction → Bool
  | .summaryToBoth => true
  | _ => false

/-- Whether the defendant's legal representative sees it (in some form). -/
def Direction.lawyerSees : Direction → Bool
  | .lawyerOnlyOnUndertaking | .summaryToBoth => true
  | _ => false

/-- Under every r 77.23(2) direction the defendant sees at most a summary or
redacted version of the material, and never the full material. -/
theorem defendant_sees_at_most_summary (d : Direction) (h : d.defendantSees = true) :
    d = .summaryToBoth := by
  cases d <;> simp [Direction.defendantSees] at h ⊢

/-- r 77.23(2): a direction is open to the court only when r 77.23 applies.
r 77.23(3): the court may vary or set it aside on application or of its own
motion. -/
abbrev mayDirect (t : WithholdingTest) (_ : Direction) : Prop := t.applies

/-- r 77.24(1): the contents of a r 77.23 application. -/
structure Application where
  includesMaterial : Bool
  identifiesPersons : Bool
  reasonsNecessityProportionality : Bool
  proposesSummary : Bool
  draftSummary : Bool
  /-- (e) whether the claimant will withdraw and not rely on the material if
  the application is refused. -/
  statesWithdrawalIntention : Bool
  deriving DecidableEq, Repr

abbrev Application.complete (a : Application) : Prop :=
  a.includesMaterial = true ∧ a.identifiesPersons = true ∧
    a.reasonsNecessityProportionality = true ∧
    (a.proposesSummary = true → a.draftSummary = true) ∧
    a.statesWithdrawalIntention = true

/-- r 77.24(2): the application need not be served on the defendant, but the
defendant must be notified that it has been made (with any draft summary),
and an existing special advocate served. -/
structure ApplicationNotice where
  defendantNotified : Bool
  draftSummaryToDefendant : Bool
  servedOnExistingSA : Bool
  deriving DecidableEq, Repr

abbrev ApplicationNotice.compliant (a : Application) (n : ApplicationNotice)
    (saAlreadyAppointed : Bool) : Prop :=
  n.defendantNotified = true ∧
    (a.proposesSummary = true → n.draftSummaryToDefendant = true) ∧
    (saAlreadyAppointed = true → n.servedOnExistingSA = true)

/-- r 77.24(3): the special advocate's written submissions within 14 days of
service of the application. -/
abbrev saSubmissionsInTime (cal : Calendar) (served d : Date) : Prop :=
  withinDaysAfter cal 14 served d

/-- r 77.25(3): after a r 77.23(2)(b) direction the defendant's legal
representative must, within 7 days after the defendant is notified (or other
period), give the undertaking or say they will not. -/
abbrev undertakingInTime (cal : Calendar) (directed : Option Nat) (notified d : Date) : Prop :=
  withinDaysAfter cal (directed.getD 7) notified d

/-- r 77.25(4)(a): once the undertaking is served, the claimant has two days
to serve the material or say it will not rely on it. -/
abbrev claimantResponseToUndertakingInTime (cal : Calendar) (undertakingServed d : Date) : Prop :=
  withinDaysAfter cal 2 undertakingServed d

/-- r 77.25(5): where permission to withhold is refused, or a r 77.23(2)(c)
direction made, within 7 days (or other period) the claimant must serve the
material (in full or as directed) or say it will not rely on it. -/
abbrev claimantElectionInTime (cal : Calendar) (directed : Option Nat) (notified d : Date) : Prop :=
  withinDaysAfter cal (directed.getD 7) notified d

/-- The claimant's election under r 77.25(4)(a) or (5). -/
inductive Election
  | serve
  | notRely
  deriving DecidableEq, Repr

/-- r 77.25(6): after an election not to rely the claimant need not serve,
but at a hearing on notice the court may (if the material might adversely
affect the claimant's case or support the defendant's) direct that the
claimant not rely on such points, or make concessions or take other steps.

Returns whether the claimant must serve, and whether the court's further
power exists. -/
def afterElection (e : Election) (helpsDefendant : Bool) : Bool × Bool :=
  match e with
  | .serve => (true, false)
  | .notRely => (false, helpsDefendant)

/-- A claimant who will not serve is never compelled to; the protection for
the defendant is the court's power to direct concessions. -/
theorem notRely_never_compelled (h : Bool) : (afterElection .notRely h).1 = false := rfl

/-- r 77.26(1): the court *must* sit in private for any part of a hearing
from which the defendant is excluded to protect material subject to a
r 77.23(2) direction. -/
def mustSitInPrivate (defendantExcluded : Bool) : Bool := defendantExcluded

/-- r 77.26(2): unless the court directs otherwise, notice of a hearing goes
to every party and to any special advocate (or those instructing them). -/
def notifiedOfHearing (courtDirectsOtherwise saAppointed : Bool) : Person → Bool
  | .secretaryOfState | .prisoner => !courtDirectsOtherwise
  | .specialAdvocate => !courtDirectsOtherwise && saAppointed
  | _ => false

/-! ### r 77.27: special advocates -/

/-- r 77.27(2): the special advocate's functions ("for example").

[QA r77-27-2-a-r77-28] r 77.27(2)(a) reads "making submissions to the court
at any hearing from which the party and that party’s legal representative
are excluded". The lead-in names "the defendant", but "the party" has no
antecedent; the words are those of r 79.19(a), whose lead-in supplies one.
Modelling choice: "the party" is read as the defendant. -/
inductive SAFunction
  | closedSubmissions
  | evidenceAndCrossExamination
  | applicationsAndDirections
  /-- (d) including whether withheld material should be disclosed in full or
  in summary or redacted form. -/
  | writtenSubmissions
  deriving DecidableEq, Repr

/-- r 77.27(3)(a): after the court directs that a special advocate be
sought, the claimant serves the listed documents within seven days of
receiving notification of the appointment. -/
abbrev saServiceInTime (cal : Calendar) (notifiedOfAppointment d : Date) : Prop :=
  withinDaysAfter cal 7 notifiedOfAppointment d

structure SAState where
  /-- r 77.27(1): the court has directed the claimant to request an
  appointment. -/
  directed : Bool
  appointed : Bool
  /-- The relevant material has been served on the special advocate. -/
  materialServedOnSA : Bool
  deriving DecidableEq, Repr

/-- r 77.27(3)(b): where a special advocate has been directed, the claimant
may not rely on the relevant material unless one has been appointed and the
material served on them. -/
abbrev SAState.mayRely (s : SAState) : Prop :=
  s.directed = true → s.appointed = true ∧ s.materialServedOnSA = true

theorem no_reliance_without_service_on_sa (s : SAState) (hd : s.directed = true)
    (hs : s.materialServedOnSA = false) : ¬ s.mayRely := by
  intro h
  have := (h hd).2
  rw [hs] at this
  cases this

/-! ### r 77.28: special advocate communications -/

structure SACommunication where
  recipient : Person
  /-- (1)–(2): whether the relevant material has been served on the special
  advocate. -/
  afterMaterialServed : Bool
  /-- (4): the claimant has expressly agreed. -/
  claimantAgrees : Bool
  /-- (5): a court direction authorises it. -/
  courtDirection : Bool
  /-- (3)(d): administrative only, not about the substance. -/
  administrativeOnly : Bool
  /-- (8)(b): only a written acknowledgment of receipt. -/
  writtenAcknowledgment : Bool
  deriving DecidableEq, Repr

def freeRecipient : Person → Bool
  | .court | .secretaryOfState | .attorneyGeneral => true
  | _ => false

def isDefendantSide (p : Person) : Bool := p == .prisoner || p == .defendantLawyer

/-- [QA r77-27-2-a-r77-28] The list in r 77.28(3) ("(a) the court; (b) the
claimant; (c) the Attorney General and any persons acting for the Attorney
General; (d) any other person, …") has no "or" before (d), and
r 77.28(5)(b) reads "with any other person" after a lead-in ending
"communicate with—". Neither slip affects the permission: each item in (3)
is a person with whom the special advocate may communicate.

r 77.28(1)–(4), (8): whether the communication is permitted. Unlike
Parts 76, 79 and 80, r 77.28(4) lets the special advocate speak to the
defendant's side with the claimant's express agreement, without the court.
r 77.28(3)(d) covers "any other person, except for the defendant or their
legal representative", so the administrative-purposes limb is open for every
recipient other than the prisoner and the prisoner's lawyer. -/
def SACommunication.permitted (c : SACommunication) : Bool :=
  !c.afterMaterialServed || c.courtDirection || freeRecipient c.recipient ||
    (!isDefendantSide c.recipient && c.administrativeOnly) ||
    (isDefendantSide c.recipient && (c.claimantAgrees || c.writtenAcknowledgment))

/-- After service, the special advocate may speak to the prisoner only with
the claimant's agreement or a court direction (or to acknowledge receipt). -/
theorem defendant_contact_after_service (c : SACommunication) (h : c.afterMaterialServed = true)
    (hr : c.recipient = .prisoner) (hp : c.permitted = true) :
    c.claimantAgrees = true ∨ c.courtDirection = true ∨ c.writtenAcknowledgment = true := by
  cases hc : c.claimantAgrees <;> cases hd : c.courtDirection <;>
    cases hw : c.writtenAcknowledgment <;>
    simp_all [SACommunication.permitted, freeRecipient, isDefendantSide]

/-- r 77.28(6): the special advocate may not, without good reason, ask the
court for directions to talk to the defendant's side unless the claimant
has refused a request under (4). -/
abbrev mayRequestDirectionsForDefendant (goodReason claimantRefused : Bool) : Prop :=
  goodReason = true ∨ claimantRefused = true

theorem must_ask_claimant_first :
    ¬ mayRequestDirectionsForDefendant false false := by
  rintro (h | h) <;> cases h

/-- r 77.28(7)(b): the claimant's objection to a proposed communication
within two days, or such other period as the court directs. -/
abbrev objectionInTime (cal : Calendar) (directed : Option Nat) (notified d : Date) : Prop :=
  withinDaysAfter cal (directed.getD 2) notified d

/-- r 77.29(3): the court may consider the claimant's objection without a
hearing, or direct a hearing if necessary before it can determine the
matter. There is no counterpart to r 76.29(2)'s mandatory oral hearing. -/
abbrev mayDecideWithoutHearing (_hearingNecessary : Bool) : Prop := True

abbrev mayDirectHearing (hearingNecessary : Bool) : Prop := hearingNecessary = true

/-- In Part 77 a paper decision on the claimant's objection is always
available. -/
theorem paper_decision_available (n : Bool) : mayDecideWithoutHearing n := trivial

/-- r 77.30: the court may proceed on the available material only after an
unanswered notice. [QA r77-30-1] r 77.30(1) begins "Where the clamant or
special advocate fails to comply"; the model reads "claimant". -/
structure NonCompliance where
  noticeServed : Bool
  noticeComplete : Bool
  compliedWithinLimit : Bool
  deriving DecidableEq, Repr

abbrev NonCompliance.mayProceed (n : NonCompliance) : Prop :=
  n.noticeServed = true ∧ n.noticeComplete = true ∧ n.compliedWithinLimit = false

/-- r 77.31(1): reasons may be withheld only so far as they cannot be given
without disclosing material harmful to (a) the prevention of disorder or
crime or (b) health or welfare. -/
abbrev reasonsMayBeWithheld (harmsCrimePrevention harmsHealthOrWelfare : Bool) : Prop :=
  harmsCrimePrevention = true ∨ harmsHealthOrWelfare = true

/-- r 77.31(2): recipients of the separate written judgment. -/
def receivesSeparateJudgment (lawyerAppropriate saAppointed : Bool) : Person → Bool
  | .secretaryOfState => true
  | .defendantLawyer => lawyerAppropriate
  | .specialAdvocate => saAppointed
  | _ => false

/-- The prisoner personally never receives the separate written judgment. -/
theorem prisoner_no_closed_judgment (l s : Bool) : receivesSeparateJudgment l s .prisoner = false :=
  rfl

/-- r 77.32: unless the court directs otherwise, rr 5.4B and 5.4C do not
apply. (Unlike r 76.34, the register of claims, r 5.4, is untouched.) -/
def part5RuleApplies (courtDirects : Bool) (rule : String) : Bool :=
  courtDirects || !(rule == "5.4B" || rule == "5.4C")

theorem register_still_applies : part5RuleApplies false "5.4" = true := rfl

/-- r 77.33: Part 52 applies to appeals concerning a r 77.23(1)
application, subject to Sub-section 2. r 77.33(3) and (4) apply only to those
appeals, which have `concernsWithholding` true: (3) through r 77.33(2)(b),
and (4) by its own words "in proceedings under paragraph (1)". -/
structure AppealFacts where
  /-- (1)(a)–(b): the appeal is against an order on or relating to a
  r 77.23(1) application, or involves such a matter. -/
  concernsWithholding : Bool
  /-- (3): appellant's notice served on any special advocate. -/
  servedOnSA : Bool
  /-- (4): the court has directed determination without a hearing. -/
  directedNoHearing : Bool
  deriving DecidableEq, Repr

/-- r 77.33(3): the appellant's notice is served on any special advocate. -/
abbrev AppealFacts.compliant (a : AppealFacts) (saExists : Bool) : Prop :=
  a.concernsWithholding = true → saExists = true → a.servedOnSA = true

/-- r 77.33(4): an appeal within r 77.33(1) must be determined at a hearing
unless the court directs otherwise. For other appeals r 77.33 imposes no
such requirement and Part 52 applies unmodified. -/
def AppealFacts.mustBeHeard (a : AppealFacts) : Bool :=
  a.concernsWithholding && !a.directedNoHearing

/-! ## Examples -/

section Examples

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- r 77.19(2): the claim form is filed on Thursday 10 December 2026. The
period is two days and weekends do not count, so the material is due by
Monday 14 December. -/
example : (ymd 2026 12 10).weekday = .thursday := by decide
example : materialInTime ew (ymd 2026 12 10) (ymd 2026 12 14) := by decide
example : ¬ materialInTime ew (ymd 2026 12 10) (ymd 2026 12 15) := by decide

/-- r 77.28(7)(b): a request is notified on Wednesday 23 December 2026. Christmas
Day and the substitute Boxing Day holiday (Monday 28) do not count; the
claimant's two days end on Tuesday 29 December. -/
example : objectionInTime ew none (ymd 2026 12 23) (ymd 2026 12 29) := by decide
example : ¬ objectionInTime ew none (ymd 2026 12 23) (ymd 2026 12 30) := by decide

end Examples

end ReleaseReferrals
end Part77
end CPR
