import CPR.Part01.Main
import CPR.Part23.Main

/-!
# CPR Part 88: Proceedings under the Counter-Terrorism and Security Act 2015

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-88-proceedings-under-the-counter-terrorism-and-security-act-2015>,
page "Updated: Monday, 30 January 2017", cross-checked against
<https://www.legislation.gov.uk/uksi/1998/3132/part/88> (up to date to
14 December 2026). Part 88 was inserted from 27 February 2015 by S.I.
2015/406 and amended by S.I. 2015/877 and S.I. 2016/788. The
legislation.gov.uk text is modelled. The rule text is the same in both
(the justice.gov.uk page already carries all the amendments); the
differences are presentational only:

* Section headings: justice.gov.uk "I APPLICATION OF THIS PART", "II …",
  "III …", "IV …"; legislation.gov.uk "SECTION I", "SECTION II", … in
  sentence case.
* r 88.33 ends with a stray closing quotation mark (".”") on justice.gov.uk.
* r 88.28(3)(a): legislation.gov.uk shows an ellipsis after "the date on
  which" for words omitted by S.I. 2015/877; justice.gov.uk prints the
  amended text without them. The wording is otherwise identical.

"TEO" is a temporary exclusion order under the Counter-Terrorism and
Security Act 2015 ("the Act").

| Rule | Subject | Status |
|---|---|---|
| r 88.1 | Scope; definitions; "contrary to the public interest" | formalised (`MaterialStatus`, `PublicInterestHarm`) |
| r 88.2 | Modified overriding objective | formalised (`governs_88`, `Duties`) |
| r 88.3 | Scope of Section II | formalised (`Section2Proceeding`) |
| r 88.4 | Application for permission to impose a TEO: what to file | formalised (`SoSFiling`) |
| r 88.5 | Reference of a TEO imposed without permission: what to file | formalised (`SoSFiling`) |
| r 88.6 | rr 88.7–88.14 apply to s 11 reviews | structural |
| r 88.7 | Review applications under Part 8; Part 8 rules disapplied | formalised (`part8Disapplied`) |
| r 88.8 | Review claim form: contents and documents | formalised (`ReviewClaimForm`) |
| r 88.9 | Directions hearing 14–28 days after issue | formalised (`directionsHearingInWindow`) |
| r 88.10 | Court serves the claim form and notice of the hearing | structural (`courtServesOn`) |
| r 88.11 | Acknowledgment of service copied to the special advocate | structural |
| r 88.12 | Case management directions at the directions hearing | structural (`DirectionTopic`) |
| r 88.13 | Secretary of State's response; further information | formalised (`Response`, `furtherInformationPower`) |
| r 88.14 | Filing and service of evidence | formalised (`EvidenceStep`) |
| r 88.15 | Appeals: Part 52 modified | formalised (`part52Disapplied`) |
| r 88.16 | Scope of Section IV | structural |
| r 88.17 | Address for filing | formalised (`filingAddress`) |
| r 88.18 | Anonymity applications | formalised (`AnonymityApplication`) |
| r 88.19 | Notification of hearings | structural |
| r 88.20 | Proceedings that must be determined at a hearing | formalised (`mustBeDeterminedAtHearing`) |
| r 88.21 | Hearings in private; exclusion needs a special advocate | formalised (`HearingPart`) |
| r 88.22 | Notice to the Attorney General; appointment of a special advocate | formalised (`mustNotifyAG`) |
| r 88.23 | Functions of a special advocate | structural (`SAFunction`) |
| r 88.24 | Special advocate's communications | formalised (`mayCommunicate`) |
| r 88.25 | Evidence: Parts 31–33 disapplied; who may cross-examine | formalised (`mayAdduceEvidence`) |
| r 88.26 | Reasonable search for relevant material | structural |
| r 88.27 | Closed material: application, filing, amendment | formalised (`mayRelyOnClosed`, `ClosedFiling`) |
| r 88.28 | Consideration of objections and applications; 14 days; consequences | formalised (`hearingRequired`, `saNoticeInTime`, `mustGivePermission`, `ConsequenceDirection`) |
| r 88.29 | Order of filing and service | formalised (`filingOrder`) |
| r 88.30 | Failure to comply with directions | formalised (`mayProceedOnMaterial`) |
| r 88.31 | Judgments: withheld reasons | formalised (`Judgment`) |
| r 88.32 | Reconsideration before service on a relevant party; 5 days | formalised (`reconsiderationInTime`, `mayServeOnRelevantParty`) |
| r 88.33 | rr 5.4, 5.4B, 5.4C disapplied | formalised (`rule5Applies`) |

Counts (33 rules): formalised 25, partial 0, structural 8, omitted 0.

Time limits use r 2.8 (`CPR.Part02.Time`). The 5 days of r 88.32(2) are a
period of 5 days or less: weekends, bank holidays, Christmas Day and Good
Friday do not count. The 14 and 28 days of rr 88.9 and 88.28(3) count every
day.
-/

namespace CPR
namespace Part88

open Date Part02

/-! ## r 88.1: definitions -/

/-- r 88.1(3): the grounds on which disclosure is "contrary to the public
interest". -/
structure PublicInterestHarm where
  nationalSecurity : Bool
  internationalRelations : Bool
  detectionAndPreventionOfCrime : Bool
  /-- Any other circumstances where disclosure is likely to harm the public
  interest. -/
  otherLikelyHarm : Bool
  deriving DecidableEq, Repr

/-- r 88.1(3): any one ground suffices. -/
def PublicInterestHarm.contrary (h : PublicInterestHarm) : Bool :=
  h.nationalSecurity || h.internationalRelations || h.detectionAndPreventionOfCrime
    || h.otherLikelyHarm

/-- r 88.1(2)(b), (e): every item of relevant material is either closed (the
Secretary of State objects to disclosing it to a relevant party on public
interest grounds) or open (no such objection). -/
inductive MaterialStatus
  | closed
  | «open»
  deriving DecidableEq, Repr

/-- r 88.1(2)(b), (e): the status follows from the Secretary of State's
objection alone. -/
def MaterialStatus.ofObjection (soSObjects : Bool) : MaterialStatus :=
  if soSObjects then .closed else .open

/-- r 88.1(2)(g): parties are the Secretary of State and relevant parties
(any other party, including the TEO subject). -/
inductive Party
  | secretaryOfState
  | relevantParty
  deriving DecidableEq, Repr

/-! ## r 88.2: the modified overriding objective -/

/-- r 88.2 is one of the rules named in r 1.2(b): every rule of Part 88 is
interpreted under the overriding objective as qualified by r 88.2 (using the
Part 1 model). -/
theorem governs_88 :
    Part01.governingObjective (.interpretingRule 88) = .subjectTo "88.2" := by decide

/-- The two duties of r 88.2 in the circumstances of a decision. -/
structure Duties where
  /-- The proposed course would disclose information contrary to the public
  interest (r 88.2(2)). -/
  wouldDiscloseContrary : Bool
  /-- The material available enables the court properly to determine the
  proceedings (r 88.2(3)). -/
  materialSufficient : Bool
  deriving DecidableEq, Repr

/-- r 88.2(2)–(3): a course of action is compatible with r 88.2 iff it does
not disclose information contrary to the public interest and, subject to
that, the court is satisfied the material suffices.

Modelling choice: "subject to paragraph (2)" is read as giving (2)
priority: a course that would disclose is never compatible, however
necessary the information might be to a proper determination. -/
def Duties.compatible (d : Duties) : Bool := !d.wouldDiscloseContrary && d.materialSufficient

/-- The non-disclosure duty prevails over the sufficiency duty. -/
theorem nondisclosure_prevails (d : Duties) (h : d.wouldDiscloseContrary = true) :
    d.compatible = false := by
  simp [Duties.compatible, h]

/-! ## Section II: rr 88.3–88.14 -/

/-- r 88.3: the proceedings covered by Section II. -/
inductive Section2Proceeding
  /-- (a) application under s 3(1)(b) of the Act for permission to impose a TEO. -/
  | permissionApplication
  /-- (b) reference under para 3(1) of Sch 2 to the Act of a TEO imposed
  without permission (urgent cases). -/
  | urgentReference
  /-- (c) application under s 11 of the Act to review a decision. -/
  | reviewApplication
  deriving DecidableEq, Repr

/-- Who starts each Section II proceeding. -/
def Section2Proceeding.startedBySoS : Section2Proceeding → Bool
  | .permissionApplication | .urgentReference => true
  | .reviewApplication => false

/-- rr 88.4–88.5: what the Secretary of State files on an application for
permission or a reference. -/
structure SoSFiling where
  /-- r 88.4(a) statement of reasons supporting the application, or
  r 88.5(a) statement of reasons for imposing the TEO. -/
  statementOfReasons : Bool
  /-- (b) any relevant material of which the Secretary of State is aware at
  that stage. -/
  knownRelevantMaterial : Bool
  /-- (c) any written submissions. -/
  writtenSubmissions : Bool
  deriving DecidableEq, Repr

/-- rr 88.4–88.5: the filing is complete.

Modelling choice: "any" relevant material and "any" written submissions are
read as required if they exist, so each field records that what exists was
filed (true if there was nothing to file). -/
abbrev SoSFiling.complete (f : SoSFiling) : Prop :=
  f.statementOfReasons = true ∧ f.knownRelevantMaterial = true ∧ f.writtenSubmissions = true

/-- r 88.7(2): the Part 8 rules that do not apply to a review application. -/
def part8Disapplied : List String := ["8.1(3)", "8.2A", "8.4", "8.5", "8.6", "8.8"]

/-- r 88.7(1)–(2): whether a Part 8 rule applies to a review application. -/
def part8Applies (rule : String) : Bool := !part8Disapplied.contains rule

/-- The Part 8 acknowledgment of service rule (r 8.3) still applies, but
the consequence of not filing one (r 8.4) does not. -/
example : part8Applies "8.3" = true ∧ part8Applies "8.4" = false := by decide

/-- r 88.8: the review claim form and what is filed with it. -/
structure ReviewClaimForm where
  /-- (2)(a) details of the decision to be reviewed. -/
  decisionDetails : Bool
  /-- (2)(b) how the TEO subject is affected by the TEO. -/
  howAffected : Bool
  /-- (2)(c) the grounds. -/
  grounds : Bool
  /-- (3)(a)(i) copy of the s 4 notice of imposition of the TEO. -/
  section4Notice : Bool
  /-- (3)(a)(ii) where relevant, any s 9 notice imposing permitted conditions. -/
  section9NoticeRelevant : Bool
  section9Notice : Bool
  /-- (3)(b) any evidence relied on at that stage. -/
  evidence : Bool
  deriving DecidableEq, Repr

/-- r 88.8(2)–(3).

Modelling choice: r 88.8(3)(a) joins (i) and (ii) with "or"; we read it as
requiring the s 4 notice, or, where the review concerns a s 9 notice
imposing conditions, that s 9 notice. -/
abbrev ReviewClaimForm.complete (c : ReviewClaimForm) : Prop :=
  c.decisionDetails = true ∧ c.howAffected = true ∧ c.grounds = true ∧
    (if c.section9NoticeRelevant then c.section9Notice = true else c.section4Notice = true) ∧
    c.evidence = true

/-- r 88.9(2): unless the court directs otherwise, the directions hearing is
"not less than 14 days but not more than 28 days after" the date of issue.

Modelling choice: "not less than 14 days after" is read as r 2.8's "at least
14 (clear) days after" and "not more than 28 days after" as "within 28 days
after". -/
abbrev directionsHearingInWindow (cal : Calendar) (issued hearing : Date) : Prop :=
  atLeastDaysAfter cal 14 issued hearing ∧ withinDaysAfter cal 28 issued hearing

/-- r 88.9(2) as plain date arithmetic: the hearing is between the 15th and
the 28th day after issue. -/
theorem directionsHearingInWindow_iff (cal : Calendar) (i h : Date) :
    directionsHearingInWindow cal i h ↔ i.num + 15 ≤ h.num ∧ h.num ≤ i.num + 28 := by
  simp only [directionsHearingInWindow, atLeastDaysAfter_long cal (by decide : 5 < 14),
    withinDaysAfter_long cal (by decide : 5 < 28)]
  omega

/-- The window is never empty: it always has 14 possible dates. -/
theorem directions_window_nonempty (cal : Calendar) (i : Date) :
    directionsHearingInWindow cal i (i + 15) ∧ directionsHearingInWindow cal i (i + 28) := by
  simp only [directionsHearingInWindow_iff, add_num]; omega

/-- r 88.10: on whom the court serves the claim form and r 88.8(3)
documents (the Secretary of State and any special advocate), and to whom it
sends notice of the directions hearing (all parties and any special
advocate) (structural). -/
inductive Recipient
  | secretaryOfState
  | teoSubject
  | specialAdvocate
  deriving DecidableEq, Repr

def courtServesClaimFormOn (saAppointed : Bool) : List Recipient :=
  if saAppointed then [.secretaryOfState, .specialAdvocate] else [.secretaryOfState]

/-- r 88.12(a)–(c): topics of case management directions at the directions
hearing (structural; "in particular" means the list is not exhaustive). -/
inductive DirectionTopic
  | furtherHearing
  | dateTimePlace
  | orderAndTimeOfFiling
  deriving DecidableEq, Repr

/-- r 88.13(1)–(4), (8): the Secretary of State's response. -/
structure Response where
  /-- (1) the Secretary of State intends to oppose the exercise of the
  court's powers under s 11(3) or (5). -/
  opposes : Bool
  /-- (2)–(3) the Secretary of State objects to disclosure of the grounds and
  evidence to the TEO subject and their legal representative. -/
  objectsToDisclosure : Bool
  /-- (2) served the grounds and evidence on the TEO subject when filing. -/
  servedOnSubject : Bool
  /-- (3) made an application under r 88.27. -/
  appliedUnder88_27 : Bool
  /-- (4) a special advocate has been appointed. -/
  saAppointed : Bool
  /-- (4) served the grounds and evidence on the special advocate. -/
  servedOnSA : Bool
  deriving DecidableEq, Repr

/-- r 88.13(1)–(4): the Secretary of State has done what the rule requires. -/
abbrev Response.complies (r : Response) : Prop :=
  r.opposes = true →
    (if r.objectsToDisclosure then r.appliedUnder88_27 = true else r.servedOnSubject = true) ∧
    (r.saAppointed = true → r.servedOnSA = true)

/-- r 88.13(2)–(3): an opposing Secretary of State who neither serves the TEO
subject nor applies under r 88.27 is always in breach. -/
theorem response_needs_service_or_application (r : Response) (ho : r.opposes = true)
    (hs : r.servedOnSubject = false) (ha : r.appliedUnder88_27 = false) : ¬ r.complies := by
  intro h
  have := (h ho).1
  cases hob : r.objectsToDisclosure <;> simp_all

/-- r 88.13(5)–(7): an application for further information. -/
structure FurtherInfoApplication where
  /-- (5) made by the TEO subject or a special advocate. -/
  byTEOSubjectOrSA : Bool
  /-- (6)(a) sets out what information is sought. -/
  statesInformation : Bool
  /-- (6)(b) sets out why it is necessary for the determination. -/
  statesNecessity : Bool
  /-- (7)(a) the court considers it necessary for the determination. -/
  necessary : Bool
  /-- (7)(b) the court considers it can be provided without disproportionate
  cost, time or effort. -/
  proportionate : Bool
  deriving DecidableEq, Repr

/-- r 88.13(7): when the power to order further information exists. -/
abbrev furtherInformationPower (a : FurtherInfoApplication) : Prop :=
  a.byTEOSubjectOrSA = true ∧ a.statesInformation = true ∧ a.statesNecessity = true ∧
    a.necessary = true ∧ a.proportionate = true

/-- r 88.13(7)(b): information that is necessary but disproportionately
costly to provide can never be ordered under r 88.13(7). -/
theorem no_order_if_disproportionate (a : FurtherInfoApplication) (h : a.proportionate = false) :
    ¬ furtherInformationPower a := by
  rintro ⟨-, -, -, -, h'⟩; simp_all

/-- r 88.14: the evidence steps, and who serves on whom. -/
inductive EvidenceStep
  /-- (1) TEO subject's evidence, served on the Secretary of State and any SA. -/
  | subjectEvidence
  /-- (2) Secretary of State's further evidence, served on the subject and any SA. -/
  | soSFurtherEvidence
  /-- (3) application under r 88.27 to withhold closed material. -/
  | closedMaterialApplication
  /-- (4) closed material served on the special advocate only. -/
  | closedMaterialToSA
  deriving DecidableEq, Repr

/-- r 88.14(2)–(4): closed material goes to the special advocate, never to
the TEO subject, unless the r 88.27 application fails (see r 88.28(7)). -/
def EvidenceStep.servedOnSubject : EvidenceStep → Bool
  | .subjectEvidence => false
  | .soSFurtherEvidence => true
  | .closedMaterialApplication => false
  | .closedMaterialToSA => false

/-! ## Section III: r 88.15 -/

/-- r 88.15(2): the Part 52 rules that do not apply to TEO appeals. -/
def part52Disapplied : List String := ["52.12(1)", "52.13"]

/-- r 88.15(3): the paragraphs of PD 52C the parties need not comply with. -/
def pd52CParagraphsDisapplied : List String := ["3(3)", "7.2", "27"]

/-- r 88.15(1): Part 52 applies to TEO appeals subject to r 88.2, Section IV
and r 88.15(2)–(3). -/
def part52Applies (rule : String) : Bool := !part52Disapplied.contains rule

example : part52Applies "52.3" = true ∧ part52Applies "52.13" = false := by decide

/-! ## Section IV: rr 88.16–88.33 -/

/-- r 88.16 / r 88.1(1): the proceedings to which Section IV applies. -/
inductive Proceeding
  | teoHighCourt
  | appealToCourtOfAppeal
  deriving DecidableEq, Repr

/-- r 88.17: where to file. -/
def filingAddress : Proceeding → String
  | .teoHighCourt => "Administrative Court Office, Room C315, Royal Courts of Justice, Strand, London WC2A 2LL"
  | .appealToCourtOfAppeal => "Civil Appeals Office, Room E307, Royal Courts of Justice, Strand, London WC2A 2LL"

/-- r 88.18: an application for anonymity for the TEO subject. -/
structure AnonymityApplication where
  applicant : Party
  /-- (1) by the TEO subject (a relevant party) or the Secretary of State. -/
  byTEOSubject : Bool
  /-- (2) TEO proceedings have been commenced. -/
  proceedingsCommenced : Bool
  /-- (3) notice was given to the other party. -/
  notice : Bool
  deriving DecidableEq, Repr

/-- r 88.18(1)–(3): who may apply. Neither the existence of proceedings nor
notice is a condition. -/
abbrev AnonymityApplication.mayBeMade (a : AnonymityApplication) : Prop :=
  a.applicant = .secretaryOfState ∨ (a.applicant = .relevantParty ∧ a.byTEOSubject = true)

/-- r 88.18(2)–(3): anonymity may be sought before any proceedings and
without notice. -/
theorem anonymity_before_proceedings (a : AnonymityApplication)
    (h : a.applicant = .secretaryOfState) : a.mayBeMade := Or.inl h

/-- r 88.20: kinds of proceeding for the hearing requirement. -/
inductive HearingMatter
  /-- (1)(a) a review application under s 11. -/
  | reviewApplication
  /-- (1)(b) an appeal to the Court of Appeal in such proceedings. -/
  | appeal (withdrawn allowedByConsent struckOut : Bool)
  /-- (1)(c) a hearing under r 88.28(2). -/
  | rule88_28Hearing
  /-- Any other matter. -/
  | other
  deriving DecidableEq, Repr

/-- r 88.20(1)–(2): whether the matter must be determined at a hearing. -/
def mustBeDeterminedAtHearing : HearingMatter → Bool
  | .reviewApplication => true
  | .appeal w c s => !(w || c || s)
  | .rule88_28Hearing => true
  | .other => false

/-- A s 11 review can never be decided on paper. -/
theorem review_needs_hearing : mustBeDeterminedAtHearing .reviewApplication = true := rfl

/-- r 88.20(2): an appeal allowed by consent need not be heard. -/
theorem consent_appeal_no_hearing (w s : Bool) :
    mustBeDeterminedAtHearing (.appeal w true s) = false := by
  cases w <;> cases s <;> rfl

/-- r 88.21: a hearing or part of a hearing. -/
structure HearingPart where
  /-- (1) the court considers exclusion of a party and its legal
  representative necessary to secure non-disclosure contrary to the public
  interest. -/
  exclusionNecessary : Bool
  /-- The party and its legal representative are excluded. -/
  partyExcluded : Bool
  /-- (1)(b) held in private. -/
  inPrivate : Bool
  /-- (1)(b) attended by a special advocate representing the excluded party. -/
  saAttends : Bool
  /-- (2) any other good reason to sit in private. -/
  otherGoodReason : Bool
  deriving DecidableEq, Repr

/-- r 88.21: the hearing part is lawfully conducted.

Modelling choice: r 88.21(1) is the only basis in Part 88 for excluding a
party; exclusion without the court considering it necessary is not lawful. -/
abbrev HearingPart.lawful (h : HearingPart) : Prop :=
  (h.exclusionNecessary = true → h.partyExcluded = true) ∧
  (h.partyExcluded = true →
      h.exclusionNecessary = true ∧ h.inPrivate = true ∧ h.saAttends = true) ∧
  (h.inPrivate = true → h.partyExcluded = true ∨ h.otherGoodReason = true)

/-- A party is never excluded from a lawful hearing unless a special
advocate attends to represent its interests. -/
theorem excluded_implies_sa (h : HearingPart) (hl : h.lawful) (he : h.partyExcluded = true) :
    h.saAttends = true := (hl.2.1 he).2.2

/-- r 88.22: facts bearing on notice to the Attorney General. -/
structure AGNotice where
  /-- (1)(a)–(c) a triggering event: making a s 3(1)(b) application or a
  para 3(1) Sch 2 reference, or being served with an application, claim or
  notice of appeal in Part 88 proceedings. -/
  trigger : Bool
  /-- (2)(a)(i) the Secretary of State intends to oppose. -/
  intendsToOppose : Bool
  /-- (2)(a)(ii) the Secretary of State intends to withhold closed material. -/
  intendsToWithhold : Bool
  /-- (2)(b) a special advocate is already appointed for the relevant party. -/
  saAlreadyAppointed : Bool
  /-- (2)(b) that special advocate is prevented by r 88.24 from communicating
  with the relevant party. -/
  saPreventedFromCommunicating : Bool
  deriving DecidableEq, Repr

/-- r 88.22(1)–(2): whether the Secretary of State must immediately notify
the Attorney General.

Modelling choice: r 88.22(2)(a), "does not intend to (i) oppose …; or (ii)
withhold closed material", is read as "intends neither to oppose nor to
withhold": the duty is excused only if the Secretary of State intends to do
neither. -/
def mustNotifyAG (n : AGNotice) : Bool :=
  n.trigger &&
    !(!(n.intendsToOppose || n.intendsToWithhold)
      || (n.saAlreadyAppointed && !n.saPreventedFromCommunicating))

/-- If the Secretary of State means to withhold closed material and no
special advocate is in place, the Attorney General must be notified. -/
theorem withholding_requires_notice (n : AGNotice) (ht : n.trigger = true)
    (hw : n.intendsToWithhold = true) (hs : n.saAlreadyAppointed = false) :
    mustNotifyAG n = true := by
  simp [mustNotifyAG, ht, hw, hs]

/-- r 88.23(a)–(d): the functions of a special advocate (structural). -/
inductive SAFunction
  | closedSubmissions
  | closedEvidenceAndCrossExamination
  | applicationsAndDirections
  | writtenSubmissions
  deriving DecidableEq, Repr

/-! ### r 88.24: special advocate's communications -/

/-- r 88.24(3)–(4): the persons with whom a special advocate may wish to
communicate. -/
inductive Correspondent
  | court
  | secretaryOfState
  | attorneyGeneral
  /-- (3)(d) another person, for administrative purposes on matters not
  connected with the substance of the proceedings. -/
  | administrativeContact
  | relevantPartyOrLegalRep
  | anyOtherPerson
  deriving DecidableEq, Repr

/-- r 88.24(3): those the special advocate may contact without directions
after closed material has been served. -/
def Correspondent.freeAfterService : Correspondent → Bool
  | .court | .secretaryOfState | .attorneyGeneral | .administrativeContact => true
  | .relevantPartyOrLegalRep | .anyOtherPerson => false

/-- r 88.24(1)–(4), (6)(b): whether the special advocate may communicate
about the proceedings with `c`. `closedServed` says whether the Secretary of
State has served closed material on the SA; `courtDirection` whether a court
direction under r 88.24(4) authorises it; `ackOnly` whether the
communication is only a written acknowledgment of receipt of a communication
from the relevant party's legal representative (r 88.24(6)(b)). -/
def mayCommunicate (closedServed courtDirection ackOnly : Bool) (c : Correspondent) : Bool :=
  !closedServed || c.freeAfterService || courtDirection
    || (ackOnly && c == .relevantPartyOrLegalRep)

/-- After closed material is served, the special advocate can never discuss
the proceedings with the relevant party (beyond acknowledging receipt)
without a court direction. -/
theorem no_contact_with_party_after_service (dir : Bool)
    (h : mayCommunicate true dir false .relevantPartyOrLegalRep = true) : dir = true := by
  simpa [mayCommunicate, Correspondent.freeAfterService] using h

/-- Before closed material is served, communication is unrestricted. -/
theorem free_before_service (dir ack : Bool) (c : Correspondent) :
    mayCommunicate false dir ack c = true := by
  simp [mayCommunicate]

/-! ### r 88.25: evidence -/

/-- r 88.25(1): Parts 31, 32 and 33 do not apply. -/
def evidencePartsDisapplied : List Nat := [31, 32, 33]

/-- Who may adduce evidence and cross-examine in a hearing part
(r 88.25(5)–(6)). -/
inductive Advocate
  | party
  | specialAdvocate
  deriving DecidableEq, Repr

/-- r 88.25(5)–(6): a party may adduce evidence and cross-examine only in
hearing parts from which it is not excluded; a special advocate only in those
from which the relevant party is excluded. -/
def mayAdduceEvidence (partyExcluded : Bool) : Advocate → Bool
  | .party => !partyExcluded
  | .specialAdvocate => partyExcluded

/-- In any hearing part, exactly one of the party and the special advocate
may cross-examine. -/
theorem exactly_one_cross_examines (e : Bool) :
    mayAdduceEvidence e .party = !mayAdduceEvidence e .specialAdvocate := by
  cases e <;> rfl

/-- r 88.25(2)–(4), (7): the forms of evidence the court may receive. -/
inductive EvidenceForm
  | oral
  | writtenAsDirected
  | documentaryOrOther
  /-- (4) evidence otherwise inadmissible in a court of law. -/
  | otherwiseInadmissible
  deriving DecidableEq, Repr

/-! ### rr 88.27–88.28: closed material -/

/-- r 88.27(1)(b): the Secretary of State may rely on closed material at a
hearing on notice only if a special advocate has been appointed. -/
def mayRelyOnClosed (hearingOnNotice saAppointed : Bool) : Bool :=
  !hearingOnNotice || saAppointed

theorem no_closed_reliance_without_sa :
    mayRelyOnClosed true false = false := rfl

/-- r 88.27(2): what the Secretary of State files with the closed material. -/
structure ClosedFiling where
  closedMaterial : Bool
  statementOfReasons : Bool
  /-- (2)(c) the Secretary of State considers a summary possible. -/
  summaryPossible : Bool
  summary : Bool
  deriving DecidableEq, Repr

abbrev ClosedFiling.complete (f : ClosedFiling) : Prop :=
  f.closedMaterial = true ∧ f.statementOfReasons = true ∧
    (f.summaryPossible = true → f.summary = true)

/-- r 88.27(3): amendment or supplement needs the special advocate's
agreement or the court's permission. -/
abbrev mayAmendClosed (saAgrees courtPermits : Bool) : Prop :=
  saAgrees = true ∨ courtPermits = true

/-- r 88.28(2): facts deciding whether a hearing must be fixed. -/
structure Consideration where
  /-- (2)(a) the special advocate does not challenge. -/
  saDoesNotChallenge : Bool
  /-- (2)(b) the court has previously considered the same or substantially
  the same objection or application … -/
  previouslyConsidered : Bool
  /-- … and is satisfied it would be just to decide without a hearing. -/
  justWithoutHearing : Bool
  /-- (2)(c) both consent to a decision without a hearing. -/
  bothConsent : Bool
  deriving DecidableEq, Repr

/-- r 88.28(2): the court must fix a hearing unless one of (a)–(c) applies. -/
def hearingRequired (c : Consideration) : Bool :=
  !(c.saDoesNotChallenge || (c.previouslyConsidered && c.justWithoutHearing) || c.bothConsent)

/-- A first, contested, non-consensual objection is always heard. -/
theorem contested_first_time_heard (c : Consideration) (h1 : c.saDoesNotChallenge = false)
    (h2 : c.previouslyConsidered = false) (h3 : c.bothConsent = false) :
    hearingRequired c = true := by
  simp [hearingRequired, h1, h2, h3]

/-- r 88.28(3): a special advocate who does not challenge must give notice
no later than the end of 14 days after service on them (or such other
period as the court directs). -/
abbrev saNoticeInTime (cal : Calendar) (servedOnSA noticeGiven : Date) (courtPeriod : Option Nat) :
    Prop :=
  withinDaysAfter cal (courtPeriod.getD 14) servedOnSA noticeGiven

theorem saNoticeInTime_default (cal : Calendar) (s d : Date) :
    saNoticeInTime cal s d none ↔ s.num ≤ d.num ∧ d.num ≤ s.num + 14 := by
  simp only [saNoticeInTime, Option.getD_none, withinDaysAfter_long cal (by decide : 5 < 14)]

/-- r 88.28(8): the court *must* give permission to withhold material whose
disclosure it considers contrary to the public interest. -/
def mustGivePermission (h : PublicInterestHarm) : Bool := h.contrary

/-- r 88.28(8) leaves no discretion: a national security ground alone
compels permission. -/
theorem national_security_compels (h : PublicInterestHarm) (hn : h.nationalSecurity = true) :
    mustGivePermission h = true := by
  simp [mustGivePermission, PublicInterestHarm.contrary, hn]

/-- r 88.28(7)(b): the directions the court may give at a hearing on
notice where the Secretary of State elects not to serve material (or a
summary) that the court has not permitted to be withheld (or has directed to
be summarised). -/
inductive ConsequenceDirection
  /-- (i) withdraw the matter from consideration. -/
  | withdrawMatter
  /-- (i) require concessions or other steps. -/
  | concessionsOrSteps
  /-- (ii) prohibit reliance on the material or what was to be summarised. -/
  | noReliance
  deriving DecidableEq, Repr

/-- r 88.28(7): the directions available. (i) applies where the material
might assist the relevant party; (ii) "in any other case". The Secretary of
State is never required to serve (r 88.28(7)(a)). -/
def availableDirections (soSServes mightAssist : Bool) : List ConsequenceDirection :=
  if soSServes then []
  else if mightAssist then [.withdrawMatter, .concessionsOrSteps]
  else [.noReliance]

/-- When the Secretary of State keeps back material the court would not let
be withheld, the court always has some consequence available. -/
theorem some_consequence (a : Bool) : availableDirections false a ≠ [] := by
  cases a <;> simp [availableDirections]

/-! ### r 88.29: order of filing and service -/

/-- r 88.29(a)–(g): the default sequence of steps. -/
inductive FilingStep
  | a_soSFilesRelevantMaterial
  | b_soSServesOpenMaterial
  | c_relevantPartyEvidence
  | d_soSFilesFurtherMaterial
  | e_soSServesFurtherOpenMaterial
  | f_soSServesClosedMaterialOnSA
  | g_writtenSubmissions
  deriving DecidableEq, Repr

/-- r 88.29: the default order, subject to the court's directions. -/
def filingOrder : List FilingStep :=
  [.a_soSFilesRelevantMaterial, .b_soSServesOpenMaterial, .c_relevantPartyEvidence,
   .d_soSFilesFurtherMaterial, .e_soSServesFurtherOpenMaterial,
   .f_soSServesClosedMaterialOnSA, .g_writtenSubmissions]

/-- Position of a step in the default order. -/
def FilingStep.position (s : FilingStep) : Nat := filingOrder.idxOf s

/-- By default, the relevant party files its evidence only after the
Secretary of State has filed and served the open material, and written
submissions come last. -/
theorem party_evidence_after_open_material :
    FilingStep.b_soSServesOpenMaterial.position < FilingStep.c_relevantPartyEvidence.position ∧
    ∀ s : FilingStep, s.position ≤ FilingStep.g_writtenSubmissions.position := by
  refine ⟨by decide, fun s => ?_⟩
  cases s <;> decide

/-! ### r 88.30: failure to comply with directions -/

/-- r 88.30: facts about a failure to comply. -/
structure NonCompliance where
  /-- (1) the court served a notice stating (a) the failure, (b) a time limit
  and (c) that it may proceed on the material before it. -/
  noticeServed : Bool
  /-- (1)(b) the time limit set by the notice. -/
  timeLimit : Date
  /-- The person still has not complied (as at `today`). -/
  stillInDefault : Bool
  deriving DecidableEq, Repr

/-- r 88.30(2): the court may proceed on the material before it only after
a notice, the expiry of its time limit, and continued non-compliance. -/
abbrev mayProceedOnMaterial (n : NonCompliance) (today : Date) : Prop :=
  n.noticeServed = true ∧ n.timeLimit.num < today.num ∧ n.stillInDefault = true

theorem no_proceeding_without_notice (n : NonCompliance) (t : Date) (h : n.noticeServed = false) :
    ¬ mayProceedOnMaterial n t := by
  rintro ⟨h', -⟩; simp_all

/-! ### r 88.31: judgments -/

/-- r 88.31. -/
structure Judgment where
  /-- (1) some reasons cannot be given without disclosure contrary to the
  public interest. -/
  reasonsWouldDisclose : Bool
  /-- (1) the court has withheld reasons. -/
  reasonsWithheld : Bool
  /-- (2) a separate written judgment with the full reasons is served on the
  Secretary of State and the special advocate. -/
  separateClosedJudgment : Bool
  deriving DecidableEq, Repr

abbrev Judgment.valid (j : Judgment) : Prop :=
  (j.reasonsWithheld = true → j.reasonsWouldDisclose = true ∧ j.separateClosedJudgment = true)

/-! ### r 88.32: reconsideration before service on a relevant party -/

/-- r 88.32(2): the Secretary of State's application to reconsider must be
made within 5 days of being served with the court's notice. -/
abbrev reconsiderationInTime (cal : Calendar) (noticeServed applied : Date) : Prop :=
  withinDaysAfter cal 5 noticeServed applied

/-- r 88.32(5): the court may serve the order, direction or judgment on the
relevant party only once the 5-day period has expired: on a later day on
which an application would no longer be in time. -/
abbrev mayServeOnRelevantParty (cal : Calendar) (noticeServed d : Date) : Prop :=
  noticeServed.num < d.num ∧ ¬ reconsiderationInTime cal noticeServed d

/-- No day can be both one on which the Secretary of State may still apply
and one on which the court may serve the relevant party. -/
theorem no_overlap (cal : Calendar) (n d : Date) :
    ¬ (reconsiderationInTime cal n d ∧ mayServeOnRelevantParty cal n d) := by
  rintro ⟨h, -, h'⟩; exact h' h

/-- The 5 days run on business days only (r 2.8(4)); in particular no
service on the relevant party is possible within 5 calendar days. -/
theorem no_service_within_five_days (cal : Calendar) (n d : Date)
    (h : n.num < d.num) (h5 : d.num ≤ n.num + 5) : ¬ mayServeOnRelevantParty cal n d := by
  rintro ⟨-, h'⟩
  apply h'
  refine ⟨Nat.le_of_lt h, ?_⟩
  have := clearDays_le cal 5 n d
  omega

/-- r 88.33: rr 5.4, 5.4B and 5.4C apply only if the court so directs. -/
def rule5Applies (rule : String) (courtDirects : Bool) : Bool :=
  courtDirects || !(["5.4", "5.4B", "5.4C"].contains rule)

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- A review claim form issued on Monday 14 December 2026: the directions
hearing must fall between Tuesday 29 December 2026 (14 clear days, 15–28
December, lie between) and Monday 11 January 2027. -/
example : directionsHearingInWindow ew (ymd 2026 12 14) (ymd 2026 12 29) := by decide
example : ¬ directionsHearingInWindow ew (ymd 2026 12 14) (ymd 2026 12 28) := by decide
example : directionsHearingInWindow ew (ymd 2026 12 14) (ymd 2027 1 11) := by decide
example : ¬ directionsHearingInWindow ew (ymd 2026 12 14) (ymd 2027 1 12) := by decide

/-- Notice under r 88.32(1) served on Friday 11 December 2026: the five
business days are 14–18 December, so the Secretary of State may apply up to
Friday 18 December, and the court may serve the relevant party from Saturday
19 December. -/
example : lastDayWithin ew 5 (ymd 2026 12 11) = some (ymd 2026 12 18) := by decide
example : reconsiderationInTime ew (ymd 2026 12 11) (ymd 2026 12 18) := by decide
example : ¬ mayServeOnRelevantParty ew (ymd 2026 12 11) (ymd 2026 12 18) := by decide
example : mayServeOnRelevantParty ew (ymd 2026 12 11) (ymd 2026 12 19) := by decide

/-- Over Christmas: notice served on Tuesday 22 December 2026. Christmas Day,
the weekend and the substitute Boxing Day holiday (Monday 28 December) do not
count, so the 5 days are 23, 24, 29, 30 and 31 December: the application may
be made up to Thursday 31 December 2026. -/
example : lastDayWithin ew 5 (ymd 2026 12 22) = some (ymd 2026 12 31) := by decide
example : reconsiderationInTime ew (ymd 2026 12 22) (ymd 2026 12 31) := by decide
example : ¬ mayServeOnRelevantParty ew (ymd 2026 12 22) (ymd 2026 12 31) := by decide

/-- Closed material served on the special advocate on Thursday 3 December
2026: notice of non-challenge is due by Thursday 17 December 2026. -/
example : saNoticeInTime ew (ymd 2026 12 3) (ymd 2026 12 17) none := by decide
example : ¬ saNoticeInTime ew (ymd 2026 12 3) (ymd 2026 12 18) none := by decide

end Part88
end CPR
