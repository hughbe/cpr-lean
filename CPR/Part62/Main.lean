import CPR.Part02.Time
import CPR.Part07.ClaimForm
import CPR.Part26.Main
import CPR.Part39.Main

/-!
# CPR Part 62: Arbitration Claims

Source text: legislation.gov.uk, *The Civil Procedure Rules 1998*, Part 62
(<https://www.legislation.gov.uk/uksi/1998/3132/part/62>, stated to be up to
date with all changes in force on or before 14 December 2026, including
r 62.10(4)(a) omitted on 1 October 2025 by S.I. 2025/893 and the new
r 62.10A inserted on 1 October 2026 by S.I. 2026/817). Compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part62>
("Updated: Saturday, 1 October 2022", although the page already shows
r 62.10A). The two texts differ as follows; the model follows
legislation.gov.uk in each case.

* r 62.10A: the legislation text has the heading "Decisions under the 1996
  Act where the permission of the court which made the decision is required
  for an appeal"; justice.gov.uk prints the rule without a heading
  [QA b3-part62].
* r 62.16(4) [QA r62-16-4]: justice.gov.uk prints the sentence "Rules 6.40
  to 6.46 apply to the service of an arbitration claim form under paragraph
  (1)." unnumbered and follows it with "(4) Omitted". legislation.gov.uk
  numbers that sentence (4); paragraph (4) has never been omitted (its words
  were substituted on 1 October 2008 by S.I. 2008/2178, r 34(b)). The text is
  all there, so the difference is one of numbering only.
* r 62.16(5) [QA r62-16-5]: legislation.gov.uk prints "out of the
  jursidiction", a misspelling present in S.I. 2001/4015 Sch 6 as made;
  justice.gov.uk has "jurisdiction". The meaning is not in doubt.
* Contents table [QA part62-contents-r62-12]: legislation.gov.uk lists
  r 62.12 as "Application to Judge"; the rule is headed "Applications to
  Judge". Both forms are in S.I. 2001/4015 Sch 6 as made. justice.gov.uk has
  "Applications to Judge" in both places.
* r 62.2(1)(b) [QA r62-2-1-b]: the third limb, "what matters have been
  submitted to arbitration in accordance with an arbitration agreement;",
  follows "(ii) … ; or" with no number of its own, on both sites and in
  Sch 6 as made (`SectionIClaim.mattersSubmitted`).
* r 62.9(1)(a)–(b) [QA r62-9-1-the-act]: both texts read "section 67 or 68
  of the Act" and "section 69 of the Act". Part 62 defines "the 1996 Act"
  (r 62.1(2)(d)) and does not define "the Act"; the opening words of
  r 62.9(1) name the 1996 Act, which is the Act meant (`Challenge`).
* r 62.1(2)(e) [QA pd62-para4-1-acas]: both texts name the ACAS Arbitration
  Scheme (England and Wales) Order 2001, which S.I. 2004/753 art 3 revoked
  on 6 April 2004.
* Punctuation and typography only elsewhere (e.g. "(2A)" printed "2A)" on
  justice.gov.uk, footnote numbers run into the text) [QA b3-part62].

The time limit for challenges and appeals is fixed by s 70(3) Arbitration Act
1996 (28 days), which r 62.9 lets the court vary. Words in s 70(3) were
substituted, and s 70(3A)–(3B) ("the applicable date") inserted, by
ss 12(2)–(3) and 17(2) of the Arbitration Act 2025 from 1 August 2025
(S.I. 2025/905 reg 2); the text is at
<https://www.legislation.gov.uk/ukpga/1996/23/section/70>.

Under s 17(4) of the 2025 Act the amendments do not apply to arbitral
proceedings commenced before 1 August 2025, or to court proceedings connected
with them. For those, the unamended s 70(3) runs the 28 days "of the date of
the award or, if there has been any arbitral process of appeal or review, of
the date when the applicant or appellant was notified of the result of that
process" (text in force on 31 July 2025, from
<https://www.legislation.gov.uk/ukpga/1996/23/section/70/2025-07-31>).
`s70Text` picks the text from the date the arbitral proceedings commenced.

| Rule | Subject | Status |
|---|---|---|
| r 62.1 | Scope; the Acts; Parts 58–60 apply in specialist courts | formalised |
| r 62.2 | Section I "arbitration claim"; Section I yields to II and III | formalised |
| r 62.3 | Starting: Part 8 arbitration claim form; s 9 stay by application notice | formalised ((3) PD courts, (4) TCC transfer structural) |
| r 62.4 | Claim form contents; service within 1 month | formalised ((3) s 12 alternative declaration structural) |
| r 62.5 | Service out: permission grounds; (2A) without permission | formalised |
| r 62.6 | Arbitrators as defendants (ss 24, 28, 56); notice | formalised |
| r 62.7 | Case management: multi-track; Parts 26, 29 disapplied | formalised |
| r 62.8 | Stay under s 9: service of application notice; question of agreement | formalised ((3) structural) |
| r 62.9 | Variation of the s 70(3) 28 days; late extension in claim form; 7-day evidence; restart | formalised (s 70(2) exhaustion of arbitral remedies is statute, not modelled) |
| r 62.10 | Hearings: private by default; s 45 / s 69 in public; r 39.2 disapplied | formalised |
| r 62.10A | Permission to appeal from the court that decided: at hearing / 14 days; appellant's notice 21 days | formalised |
| r 62.11 | Section II scope ("old law") | formalised |
| r 62.12 | 1979 Act claims to a Commercial Court judge | formalised |
| r 62.13 | Section II: starting; service in s 1(5) claims | formalised |
| r 62.14 | Claims in District Registries (s 12(4) 1950 Act) | formalised |
| r 62.15 | Section II time limits (21 / 14 / 21 days; reasons); contents; 2 days before hearing | formalised |
| r 62.16 | Section II service out | formalised |
| r 62.17 | Section III scope | formalised |
| r 62.18 | Enforcement: without notice; evidence; service of order; 14 days to set aside; statements | formalised ((2), (4), (8) structural) |
| r 62.19 | Statement of interest on awards | formalised |
| r 62.20 | Registration of foreign awards (Part 74 applied) | formalised (conditions; r 74.4 evidence for a 1933 Act judgment plus the (2)(b) statement) |
| r 62.21 | ICSID awards: Part 74 applied; Part 8; evidence; stay | formalised (r 74.4(2)(a)–(d) matters from `Part74.Evidence`) |

Counts: 22 formalised, 0 partial, 0 structural, 0 omitted (sub-paragraphs
noted as structural carry no deeper content).

Files: this file holds r 62.1 and Section I (rr 62.2–62.10A);
`CPR/Part62/OtherAndEnforcement.lean` holds Sections II and III
(rr 62.11–62.21). Each type-checks on its own.

Time: r 62.15(7)–(8) ("not less than 2 days before the hearing") is the only
period of 5 days or less, so r 2.8(4) excludes weekends and bank holidays
there; all other periods count every day.
-/

namespace CPR
namespace Part62

open Date Part02

/-! ## r 62.1: scope and interpretation -/

/-- r 62.1(2)(a)–(d): the Arbitration Acts. References to the 1996 Act
include it as applied by the ACAS Arbitration Scheme (England and Wales)
Order 2001 (r 62.1(2)(e)).

[QA pd62-para4-1-acas] S.I. 2004/753 art 3 revoked the 2001 Order on
6 April 2004. -/
inductive Act
  | a1950
  | a1975
  | a1979
  | a1996
  deriving DecidableEq, Repr

/-- r 62.1(3): the specialist courts whose own Part applies to arbitration
claims in that court, except where Part 62 provides otherwise. -/
inductive Court
  | commercialCourt
  | circuitCommercialCourt
  | technologyAndConstructionCourt
  | other
  deriving DecidableEq, Repr

/-- r 62.1(3): the Part that applies alongside Part 62. -/
def Court.specialistPart : Court → Option Nat
  | .commercialCourt => some 58
  | .circuitCommercialCourt => some 59
  | .technologyAndConstructionCourt => some 60
  | .other => none

/-! ## Which Section applies (rr 62.2(2), 62.11, 62.17) -/

inductive Section
  | I
  | II
  | III
  deriving DecidableEq, Repr

/-- The facts deciding which Section of Part 62 governs a claim. -/
structure Classification where
  /-- r 62.17: arbitration enforcement proceedings. -/
  enforcement : Bool
  /-- r 62.11(3)(b), r 62.17: a claim on the award (an ordinary action). -/
  claimOnAward : Bool
  /-- r 62.11(1)–(2): the "old law" (the enactments in Schedules 3 and 4 to
  the 1996 Act as in force before amendment or repeal) applies. -/
  oldLaw : Bool
  deriving Repr

/-- rr 62.2(2), 62.11(3), 62.17. A claim on the award falls under none of the
Sections. Modelling choice: a claim on the award is treated as outside
Section I too, since it is not within the r 62.2(1) definition. -/
def Classification.section (c : Classification) : Option Section :=
  if c.claimOnAward then none
  else if c.enforcement then some .III
  else if c.oldLaw then some .II
  else some .I

/-- Section III governs every enforcement proceeding except a claim on the
award, even under the old law (r 62.11(3)(a), r 62.17). -/
theorem enforcement_is_III (c : Classification) (he : c.enforcement = true)
    (hc : c.claimOnAward = false) : c.section = some .III := by
  simp [Classification.section, he, hc]

/-! ## r 62.2: Section I "arbitration claim" -/

/-- r 62.2(1). -/
inductive SectionIClaim
  /-- (a): any application to the court under the 1996 Act, by section. -/
  | application (s : Nat)
  /-- (b)(i). -/
  | validAgreement
  /-- (b)(ii). -/
  | tribunalConstitution
  /-- (b), third limb: what matters have been submitted to arbitration in
  accordance with an arbitration agreement. The limb has no number of its
  own after (i) and (ii) [QA r62-2-1-b]. -/
  | mattersSubmitted
  /-- (c). -/
  | awardNotBinding
  /-- (d): any other application affecting arbitration proceedings (started
  or not) or an arbitration agreement. -/
  | otherAffecting
  deriving DecidableEq, Repr

/-! ## r 62.3: starting the claim -/

inductive StartMethod
  /-- r 62.3(1), r 62.13(1): arbitration claim form under the Part 8
  procedure. -/
  | arbitrationClaimFormPart8
  /-- r 62.3(2) (s 9 stay, to the court dealing with the proceedings) and
  r 62.13(2) (Section II claims in existing proceedings). -/
  | applicationNotice
  deriving DecidableEq, Repr

/-- r 62.3(1)–(2). -/
def SectionIClaim.startMethod : SectionIClaim → StartMethod
  | .application 9 => .applicationNotice
  | _ => .arbitrationClaimFormPart8

example : (SectionIClaim.application 9).startMethod = .applicationNotice := rfl
example : (SectionIClaim.application 68).startMethod = .arbitrationClaimFormPart8 := rfl

/-! ## r 62.4: the arbitration claim form -/

/-- r 62.4(1)(f): the persons on whom the form is served, or a without-notice
claim under s 44(3). -/
inductive Addressees
  /-- (f)(i): the persons to be served, with their role and whether they are
  defendants. -/
  | persons (roleAndStatusGiven : Bool)
  /-- (f)(ii): without notice under s 44(3), with the grounds relied on. -/
  | withoutNoticeS44_3 (groundsGiven : Bool)
  deriving DecidableEq, Repr

/-- r 62.4(1): contents of the arbitration claim form. -/
structure ClaimFormContents where
  /-- (a)(i). -/
  remedy : Bool
  /-- (a)(ii). -/
  questions : Bool
  /-- (b): details of any award challenged, the parts challenged and the
  grounds. `true` if no award is challenged. -/
  awardDetails : Bool
  /-- (c). -/
  statutoryRequirementsShown : Bool
  /-- (d): the section of the 1996 Act under which the claim is made. -/
  sectionSpecified : Bool
  /-- (e): defendants (if any) against whom costs are sought. -/
  costsDefendantsIdentified : Bool
  /-- (f). -/
  addressees : Addressees
  deriving Repr

def Addressees.ok : Addressees → Bool
  | .persons b => b
  | .withoutNoticeS44_3 b => b

def ClaimFormContents.complete (c : ClaimFormContents) : Bool :=
  c.remedy && c.questions && c.awardDetails && c.statutoryRequirementsShown
    && c.sectionSpecified && c.costsDefendantsIdentified && c.addressees.ok

/-- r 62.4(2): unless the court orders otherwise, the arbitration claim form
must be served within 1 month from the date of issue (rr 7.5, 7.6 modified
accordingly). Modelling choice: as for r 7.5, the last day is the
corresponding date one month later (r 2.10). -/
def serviceLastDay (issued : Date) (courtOrdered : Option Date) : Date :=
  courtOrdered.getD (issued.addMonths 1)

/-- Issued Sunday 31 January 2027: the claim form must be served by
28 February 2027, not by 31 May 2027 as under r 7.5. -/
example : serviceLastDay (ofYMD 2027 1 31) none = ofYMD 2027 2 28 := by decide
example : Part07.lastDayForStep (ofYMD 2027 1 31) = ofYMD 2027 5 31 := by decide

/-! ## r 62.5: service out of the jurisdiction -/

structure ServiceOut where
  /-- (1)(a): a challenge to, or appeal on a question of law arising out of,
  an award. -/
  challengeOrAppeal : Bool
  /-- (1)(a): the award was made within the jurisdiction (s 53). -/
  awardMadeWithin : Bool
  /-- (1)(b): a claim for an order under s 44. -/
  s44Order : Bool
  /-- (1)(c)(i): some other remedy or question affecting an arbitration,
  arbitration agreement or award. -/
  otherRemedy : Bool
  /-- (1)(c)(ii): the seat is or will be within the jurisdiction, or the
  conditions in s 2(4) are satisfied. -/
  seatWithinOrS2_4 : Bool
  /-- (2A)(a): the seat is or will be in England and Wales. -/
  seatEnglandWales : Bool
  /-- (2A)(b): the respondent is party to the arbitration agreement. -/
  respondentPartyToAgreement : Bool
  /-- (2)(a)–(b): written evidence of the grounds and of where the person
  to be served is or probably may be found. -/
  evidenceFiled : Bool
  permissionGranted : Bool
  deriving Repr

namespace ServiceOut

/-- r 62.5(1)(a)–(c). -/
abbrev withinGrounds (s : ServiceOut) : Prop :=
  (s.challengeOrAppeal = true ∧ s.awardMadeWithin = true) ∨ s.s44Order = true
    ∨ (s.otherRemedy = true ∧ s.seatWithinOrS2_4 = true)

/-- r 62.5(2A): service out without permission. -/
abbrev withoutPermission (s : ServiceOut) : Prop :=
  s.withinGrounds ∧ s.seatEnglandWales = true ∧ s.respondentPartyToAgreement = true

/-- r 62.5(1)–(2): the court's power to give permission. -/
abbrev courtMayPermit (s : ServiceOut) : Prop :=
  s.withinGrounds ∧ s.evidenceFiled = true

/-- r 62.5: the claim form may be served out of the jurisdiction. -/
abbrev mayServe (s : ServiceOut) : Prop :=
  s.withoutPermission ∨ (s.courtMayPermit ∧ s.permissionGranted = true)

/-- With an English seat and a respondent who is party to the agreement, a
s 44 claim form may be served abroad without permission. -/
theorem s44_english_seat (s : ServiceOut) (h44 : s.s44Order = true)
    (hs : s.seatEnglandWales = true) (hr : s.respondentPartyToAgreement = true) :
    s.mayServe :=
  Or.inl ⟨Or.inr (Or.inl h44), hs, hr⟩

/-- Outside grounds (1)(a)–(c), the claim form cannot be served abroad under
r 62.5, whatever the seat or any permission. -/
theorem outside_grounds (s : ServiceOut) (h : ¬ s.withinGrounds) : ¬ s.mayServe := by
  rintro (⟨h', -⟩ | ⟨⟨h', -⟩, -⟩) <;> exact h h'

end ServiceOut

/-- r 62.5(4), r 62.16(5): an order permitting service out must specify the
period for acknowledging service. -/
abbrev permissionOrderCompliant (aosPeriodSpecified : Bool) : Prop := aosPeriodSpecified = true

/-! ## r 62.6: notice -/

/-- r 62.6(1): in claims under ss 24, 28 or 56 of the 1996 Act each
arbitrator must be a defendant. -/
def arbitratorsMustBeDefendants (s : Nat) : Bool := s == 24 || s == 28 || s == 56

/-- r 62.6(2): notice to an arbitrator or other person may be given by
sending a copy of the claim form and any written evidence. -/
abbrev noticeBySending (claimFormSent evidenceSent : Bool) : Prop :=
  claimFormSent = true ∧ evidenceSent = true

/-- r 62.6(3): where the 1996 Act requires notice to another party, notice
is given by making that party a defendant. -/
abbrev noticeToParty (madeDefendant : Bool) : Prop := madeDefendant = true

example : arbitratorsMustBeDefendants 24 = true ∧ arbitratorsMustBeDefendants 68 = false := by
  decide

/-! ## r 62.7: case management -/

/-- r 62.7(2): arbitration claims are allocated to the multi-track. -/
def allocatedTrack : Track := .multi

/-- r 62.7(1), (3): Part 26 (and any rule requiring a directions
questionnaire) and Part 29 do not apply. -/
def disappliedParts : List Nat := [26, 29]

/-- r 62.7(1): no directions questionnaire is required. -/
def directionsQuestionnaireRequired : Bool := false

/-- r 62.7(4): the PD 62 automatic directions apply unless the court orders
otherwise. -/
def automaticDirectionsApply (courtOrdersOtherwise : Bool) : Bool := !courtOrdersOtherwise

/-! ## r 62.8: stay of legal proceedings under s 9 -/

/-- A party to the legal proceedings in which a s 9 stay is sought. -/
structure StayParty where
  givenAddressForService : Bool
  /-- (1): served with the application notice. -/
  served : Bool
  /-- (2): a copy served at the last known address or a place where it is
  likely to come to the party's attention (within the jurisdiction or not). -/
  copyAtLastKnownOrLikelyPlace : Bool
  deriving Repr

/-- r 62.8(1)–(2): the application notice has been properly served. -/
def stayNoticeServed (ps : List StayParty) : Bool :=
  ps.all fun p => if p.givenAddressForService then p.served else p.copyAtLastKnownOrLikelyPlace

/-- r 62.8(3): where it is in question whether an arbitration agreement was
concluded or covers the dispute, the court may decide it or give directions,
and may stay the proceedings pending its decision. -/
abbrev mayDecideAgreementQuestion (agreementInQuestion : Bool) : Prop :=
  agreementInQuestion = true

/-! ## r 62.9: variation of the s 70(3) period -/

/-- The day ss 12 and 17 of the Arbitration Act 2025 came into force
(S.I. 2025/905 reg 2). -/
def arbitrationAct2025InForce : Date := ofYMD 2025 8 1

/-- Which text of s 70(3) governs. -/
inductive S70Text
  /-- s 70(3) as it stood before 1 August 2025. -/
  | unamended
  /-- s 70(3)–(3B) as amended by s 12 of the Arbitration Act 2025. -/
  | amended
  deriving DecidableEq, Repr

/-- Arbitration Act 2025 s 17(4): the amendments do not apply to arbitral
proceedings commenced before 1 August 2025, or to court proceedings in
connection with them.

Modelling choice: the date the arbitral proceedings commenced (s 14
Arbitration Act 1996) is an input. -/
def s70Text (arbitralCommenced : Date) : S70Text :=
  if arbitralCommenced.num < arbitrationAct2025InForce.num then .unamended else .amended

/-- s 70(3A) Arbitration Act 1996 (as inserted by the Arbitration Act 2025):
"the applicable date" from which the 28 days of s 70(3) run.

Modelling choice: the caller picks the limb that applies; s 70(3A) gives
them in order (a)–(d) and the model does not adjudicate between limbs. -/
inductive ApplicableDate
  /-- (a): notification of the result of an arbitral process of appeal or
  review. -/
  | reviewNotified (d : Date)
  /-- (b): a material correction or additional award under s 57. -/
  | materialCorrection (d : Date)
  /-- (c): notification that a material s 57 application was refused. -/
  | correctionRefusedNotified (d : Date)
  /-- (d): the date of the award. -/
  | award (d : Date)
  deriving DecidableEq, Repr

def ApplicableDate.date : ApplicableDate → Date
  | .reviewNotified d | .materialCorrection d | .correctionRefusedNotified d | .award d => d

/-- The dates each text of s 70(3) runs from. The unamended text names only
the date of the award and notification of the result of an arbitral process
of appeal or review; the limbs for s 57 corrections, s 70(3A)(b)–(c), exist
only in the amended text.

Modelling choice: the date of the award is an input. Whether a s 57
correction changes "the date of the award" under the unamended text is not
settled by its words and is not modelled. -/
def ApplicableDate.availableUnder : S70Text → ApplicableDate → Bool
  | .amended, _ => true
  | .unamended, .reviewNotified _ => true
  | .unamended, .award _ => true
  | .unamended, .materialCorrection _ => false
  | .unamended, .correctionRefusedNotified _ => false

/-- s 70(3): the last day of the 28 days. Modelling choice: "within 28 days
of" the applicable date is read like r 2.8 (the day itself excluded), so the
last day is the 28th day after it. Section 80(5) of the 1996 Act applies the
rules of court on the reckoning of periods to a requirement in Part I of the
Act that an application or appeal be made to the court within a specified
time. -/
def s70LastDay (a : ApplicableDate) : Date := a.date + 28

/-- A challenge (s 67 or s 68) or appeal (s 69). r 62.9(1)(a)–(b) calls
these sections "of the Act"; they are sections of the 1996 Act
[QA r62-9-1-the-act]. -/
structure Challenge where
  cal : Calendar
  /-- When the arbitral proceedings commenced; this fixes which text of
  s 70(3) governs (`s70Text`). -/
  arbitralCommenced : Date
  applicable : ApplicableDate
  /-- The day the application or appeal is brought. Modelling choice: it is
  brought when the arbitration claim form is issued. -/
  issuedOn : Date
  /-- When an application under r 62.9(1) to vary the 28 days was made. -/
  extensionAppliedOn : Option Date
  /-- r 62.9(3)(a)(i)–(ii): a post-expiry extension application is in the
  claim form and states its grounds. -/
  extensionInClaimFormWithGrounds : Bool
  /-- The end of the period as extended by the court, if it extends. -/
  extendedTo : Option Date

namespace Challenge

/-- r 62.9(2)–(3)(a): the extension application is properly made: before
expiry it may be made without notice in any form; after expiry it must be
made in the arbitration claim form and state its grounds. -/
def extensionApplicationProper (c : Challenge) : Bool :=
  c.extensionAppliedOn.any fun d =>
    decide (d.num ≤ (s70LastDay c.applicable).num) || c.extensionInClaimFormWithGrounds

/-- The applicable date relied on is one the governing text of s 70(3)
provides. -/
def applicableAvailable (c : Challenge) : Bool :=
  c.applicable.availableUnder (s70Text c.arbitralCommenced)

/-- s 70(3) with r 62.9(1): the challenge is in time if the 28 days run from a
date the governing text provides and it is brought within them, or within
the period as extended on a properly made application. -/
abbrev inTime (c : Challenge) : Prop :=
  c.applicableAvailable = true
  ∧ (withinDaysAfter c.cal 28 c.applicable.date c.issuedOn
    ∨ (c.extensionApplicationProper = true
        ∧ c.extendedTo.any (fun e => decide (c.issuedOn.num ≤ e.num)) = true))

/-- Without an extension, in time means on or before the 28th day. -/
theorem inTime_no_extension (c : Challenge) (h : c.extendedTo = none) :
    c.inTime ↔ c.applicableAvailable = true
      ∧ c.applicable.date.num ≤ c.issuedOn.num
      ∧ c.issuedOn.num ≤ (s70LastDay c.applicable).num := by
  simp [inTime, h, withinDaysAfter_long c.cal (by decide : 5 < 28), s70LastDay]

/-- A late challenge whose extension application was made after expiry but
not in the claim form with grounds can never be in time. -/
theorem late_without_proper_application (c : Challenge)
    (hl : (s70LastDay c.applicable).num < c.issuedOn.num)
    (ha : ∀ d, c.extensionAppliedOn = some d → (s70LastDay c.applicable).num < d.num)
    (hf : c.extensionInClaimFormWithGrounds = false) : ¬ c.inTime := by
  rintro ⟨-, h | ⟨h, -⟩⟩
  · rw [withinDaysAfter_long c.cal (by decide : 5 < 28)] at h
    simp [s70LastDay] at hl; omega
  · cases he : c.extensionAppliedOn with
    | none => simp [extensionApplicationProper, he] at h
    | some d =>
      have := ha d he
      simp [extensionApplicationProper, he, hf] at h; omega

/-- Arbitral proceedings commenced on or after 1 August 2025: every limb of
s 70(3A) is available. -/
theorem amended_all_limbs (c : Challenge)
    (h : arbitrationAct2025InForce.num ≤ c.arbitralCommenced.num) :
    c.applicableAvailable = true := by
  have : ¬ c.arbitralCommenced.num < arbitrationAct2025InForce.num := by omega
  simp [applicableAvailable, s70Text, this, ApplicableDate.availableUnder]

/-- Arbitral proceedings commenced before 1 August 2025: a challenge cannot
rely on a s 57 correction, or the refusal of one, as the start of the
28 days, whatever the dates and whatever extension is granted. -/
theorem unamended_no_correction_limb (c : Challenge)
    (h : c.arbitralCommenced.num < arbitrationAct2025InForce.num)
    (hc : ∀ d, c.applicable ≠ .award d ∧ c.applicable ≠ .reviewNotified d) :
    ¬ c.inTime := by
  rintro ⟨ha, -⟩
  simp only [applicableAvailable, s70Text, h, ite_true] at ha
  cases hx : c.applicable with
  | award d => exact (hc d).1 hx
  | reviewNotified d => exact (hc d).2 hx
  | materialCorrection d => simp [hx, ApplicableDate.availableUnder] at ha
  | correctionRefusedNotified d => simp [hx, ApplicableDate.availableUnder] at ha

end Challenge

/-- r 62.9(3)(b): after expiry, a defendant may file evidence opposing the
extension within 7 days after service of the arbitration claim form. -/
abbrev oppositionEvidenceInTime (cal : Calendar) (claimFormServed filed : Date) : Prop :=
  withinDaysAfter cal 7 claimFormServed filed

/-- r 62.9(3)(c): if the court extends after expiry, the defendant's time for
acknowledging service and serving evidence runs as if the claim form had
been served when the court's order is served on that defendant. -/
def effectiveServiceDate (claimFormServed : Date) (orderServed : Option Date) : Date :=
  orderServed.getD claimFormServed

/-- Arbitration commenced 1 September 2025; award dated Friday 5 March 2027:
a s 68 challenge must be brought by Friday 2 April 2027 (Good Friday is
26 March 2027 and does not matter, the period being over 5 days). -/
def exChallenge : Challenge where
  cal := Calendar.englandWales
  arbitralCommenced := ofYMD 2025 9 1
  applicable := .award (ofYMD 2027 3 5)
  issuedOn := ofYMD 2027 4 2
  extensionAppliedOn := none
  extensionInClaimFormWithGrounds := false
  extendedTo := none

example : s70Text exChallenge.arbitralCommenced = .amended := by decide

example : s70LastDay exChallenge.applicable = ofYMD 2027 4 2 := by decide
example : exChallenge.inTime := by decide
example : ¬ { exChallenge with issuedOn := ofYMD 2027 4 5 }.inTime := by decide
/-- Issued on 5 April with an extension sought in the claim form (with
grounds) and granted to 9 April: the challenge is in time. -/
def exChallengeExtended : Challenge :=
  { exChallenge with
    issuedOn := ofYMD 2027 4 5
    extensionAppliedOn := some (ofYMD 2027 4 5)
    extensionInClaimFormWithGrounds := true
    extendedTo := some (ofYMD 2027 4 9) }

example : exChallengeExtended.inTime := by decide
/-- The same, but the extension was sought by separate application after
expiry rather than in the claim form: the court has no properly made
application before it. -/
example : ¬ { exChallengeExtended with extensionInClaimFormWithGrounds := false }.inTime := by
  decide
/-- Where the tribunal corrected the award on 19 March 2027 (s 70(3A)(b)),
time runs from the correction, to 16 April 2027. -/
example : s70LastDay (.materialCorrection (ofYMD 2027 3 19)) = ofYMD 2027 4 16 := by decide
example : { exChallenge with
    applicable := .materialCorrection (ofYMD 2027 3 19)
    issuedOn := ofYMD 2027 4 16 }.inTime := by decide

/-- The same challenge in an arbitration commenced on 31 July 2025: the
unamended s 70(3) governs, which has no limb for s 57 corrections. -/
def exChallengeOld : Challenge :=
  { exChallenge with arbitralCommenced := ofYMD 2025 7 31 }

example : s70Text exChallengeOld.arbitralCommenced = .unamended := by decide
/-- Running from the award, the challenge is in time on 2 April 2027 as before. -/
example : exChallengeOld.inTime := by decide
/-- It cannot rely on the 19 March 2027 correction to issue on 16 April. -/
example : ¬ { exChallengeOld with
    applicable := .materialCorrection (ofYMD 2027 3 19)
    issuedOn := ofYMD 2027 4 16 }.inTime := by decide
/-- Notification of the result of an arbitral appeal on 1 April 2027: time
runs to 29 April 2027 under either text. -/
example : { exChallengeOld with
    applicable := .reviewNotified (ofYMD 2027 4 1)
    issuedOn := ofYMD 2027 4 29 }.inTime := by decide

/-! ## r 62.10: hearings -/

/-- The arbitration claims distinguished by r 62.10(3)–(4). -/
inductive HearingKind
  /-- r 62.10(3)(a)(i): a preliminary point of law under s 45. -/
  | s45PreliminaryPoint
  /-- r 62.10(3)(a)(ii): an appeal under s 69 on a question of law. -/
  | s69Appeal
  /-- r 62.10(4)(b): an application for permission to appeal under
  s 69(2)(b). -/
  | s69Permission
  /-- r 62.10(3)(b): every other arbitration claim. -/
  | other
  deriving DecidableEq, Repr

inductive Privacy
  | inPublic
  | inPrivate
  deriving DecidableEq, Repr

/-- r 62.10(3)–(4): the default. -/
def HearingKind.default : HearingKind → Privacy
  | .s45PreliminaryPoint => .inPublic
  | .s69Appeal => .inPublic
  | .s69Permission => .inPrivate
  | .other => .inPrivate

/-- r 62.10(1), (3): the court may order either; absent an order, the
default applies. -/
def hearingPrivacy (k : HearingKind) (order : Option Privacy) : Privacy :=
  order.getD k.default

/-- Absent an order, every arbitration claim other than a s 45 point or a s 69
appeal is heard in private. -/
theorem private_by_default (k : HearingKind) (h1 : k ≠ .s45PreliminaryPoint)
    (h2 : k ≠ .s69Appeal) : hearingPrivacy k none = .inPrivate := by
  cases k <;> simp_all [hearingPrivacy, HearingKind.default]

/-- An application for permission to appeal under s 69(2)(b) is heard in
private unless the court orders otherwise (r 62.10(4)(b)). -/
theorem permission_private : hearingPrivacy .s69Permission none = .inPrivate := rfl

/-- The court's order always prevails (r 62.10(1)). -/
theorem order_prevails (k : HearingKind) (p : Privacy) : hearingPrivacy k (some p) = p := rfl

/-- r 62.10(2): r 39.2 does not apply. A hearing with none of the r 39.2(3)
grounds would have to be in public under Part 39, yet an ordinary
arbitration claim is heard in private. -/
theorem r39_2_displaced (h : Part39.HearingPart) (hg : h.grounds = Part39.PrivacyGrounds.none) :
    h.inPublic ∧ hearingPrivacy .other none = .inPrivate :=
  ⟨Part39.HearingPart.no_ground_public h hg, rfl⟩

/-! ## r 62.10A: appeals needing the permission of the deciding court -/

structure PermissionToAppeal where
  cal : Calendar
  decisionOn : Date
  /-- Whether the decision was made at a hearing. -/
  madeAtHearing : Bool
  /-- (2)(a): permission sought at that hearing or an adjournment of it. -/
  soughtAtHearingOrAdjournment : Bool
  /-- (2)(b): when permission was sought, if the decision was on paper. -/
  soughtOn : Option Date

/-- r 62.10A(2): the application for permission is in time. -/
abbrev PermissionToAppeal.inTime (p : PermissionToAppeal) : Prop :=
  if p.madeAtHearing then p.soughtAtHearingOrAdjournment = true
  else p.soughtOn.any (fun d => decide (withinDaysAfter p.cal 14 p.decisionOn d)) = true

/-- r 62.10A(3): last day to file the appellant's notice: the period directed
by the court granting permission (modelled as its last day), or else 21 days
after the grant. -/
def appellantsNoticeLastDay (permissionGranted : Date) (directed : Option Date) : Date :=
  directed.getD (permissionGranted + 21)

/-- A decision made on paper cannot be appealed on an application made more
than 14 days later. -/
theorem paper_decision_late (p : PermissionToAppeal) (h : p.madeAtHearing = false) (d : Date)
    (hs : p.soughtOn = some d) (hl : p.decisionOn.num + 14 < d.num) : ¬ p.inTime := by
  simp only [PermissionToAppeal.inTime, h, hs, Bool.false_eq_true, ite_false, Option.any_some,
    decide_eq_true_eq, withinDaysAfter_long p.cal (by decide : 5 < 14)]
  omega

/-- Decision on paper Friday 1 October 2027: permission must be sought by
15 October; if granted on 1 November with no direction, the appellant's
notice is due by 22 November 2027. -/
example : (PermissionToAppeal.mk Calendar.englandWales (ofYMD 2027 10 1) false false
    (some (ofYMD 2027 10 15))).inTime := by decide
example : ¬ (PermissionToAppeal.mk Calendar.englandWales (ofYMD 2027 10 1) false false
    (some (ofYMD 2027 10 16))).inTime := by decide
example : appellantsNoticeLastDay (ofYMD 2027 11 1) none = ofYMD 2027 11 22 := by decide

end Part62
end CPR
