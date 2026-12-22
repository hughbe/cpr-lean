import CPR.ClosedMaterial
import CPR.Part23.Main

/-!
# CPR Part 88: Proceedings under the Counter-Terrorism and Security Act 2015

Sources: <https://www.legislation.gov.uk/uksi/1998/3132/part/88> (up to date to
14 December 2026) and
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-88-proceedings-under-the-counter-terrorism-and-security-act-2015>
(page "Updated: Monday, 30 January 2017"). Part 88 was inserted from 27 February 2015 by S.I.
2015/406 and amended by S.I. 2015/877 and S.I. 2016/788. The
legislation.gov.uk text is modelled. The rule text is the same in both
(the justice.gov.uk page already carries all the amendments); the
differences are presentational only [QA b3-part88]:

* Section headings: justice.gov.uk "I APPLICATION OF THIS PART", "II …",
  "III …", "IV …"; legislation.gov.uk "SECTION I", "SECTION II", … in
  sentence case.
* r 88.33 ends with a stray closing quotation mark (".”") on justice.gov.uk.
* r 88.28(3)(a): legislation.gov.uk shows an ellipsis after "the date on
  which" for the words "the relevant person or", omitted by S.I. 2015/877
  r 9(d)(ii); justice.gov.uk prints the amended text without them.
* r 88.7(2)(b): justice.gov.uk runs a footnote marker into the text
  ("defendants)1").

Both sites share these points in the official text:
* [QA r88-7-2-a] r 88.7(2)(a) disapplies "rule 8.1(3) (court may order claim
  to continue as if claimant had not used Part 8 procedure)". Since
  1 October 2022 (S.I. 2022/783) that power is r 8.1(4); r 8.1(3) is about
  County Court hearing centres (see `part8Disapplied`).
* [QA r88-3-b] r 88.3(b) describes a reference under para 3(1) of Sch 2 to
  the Act as a "reference of the imposition of measures imposed without
  permission". Para 3(1) requires the Secretary of State to refer "the
  imposition of the order"; "measures" is the word of r 80.3(b) and the
  Terrorism Prevention and Investigation Measures Act 2011 (see
  `Section2Proceeding`).
* [QA r88-8-3-a-ii] r 88.8(3)(a)(ii) speaks of a notice under s 9 of the
  Act "imposing any or all of the permitted conditions". Section 11(2)(d) of
  the Act speaks of "the permitted obligations" imposed "by a notice under
  section 9" (see `ReviewClaimForm`).
* [QA r88-13-1] r 88.13(1) speaks of "the court’s powers under section
  11(3) or (5) of the Act". The court's powers on a review are in s 11(4)
  and (6); s 11(3) requires the court to apply judicial review principles
  and s 11(5) requires it, if it exercises neither power under s 11(4), to
  decide that the TEO continues in force (see `Response`).
* [QA r88-15-3] r 88.15(3) excuses the parties to an appeal to the Court of
  Appeal from "paragraphs 3(3), 7.2 and 27 of Practice Direction 52C".
  Para 3(3) of that practice direction provides for filing by an appellant
  who is not legally represented; the list of documents to be provided with
  the appellant's notice is para 3(4) (see `pd52CParagraphsDisapplied`).
* [QA r88-20-1-c] The bracket opened in r 88.20(1)(c) is not closed.
* [QA r88-28-6-8] r 88.28(6)–(8) speak of "sensitive material".
* [QA r88-32-5-part88-contents] r 88.32(5) and the contents entry for
  r 88.32 speak of the "Secretary of State or relevant person". The contents
  entry for r 88.8 reads "Review applications"; the heading over the rule
  reads "Review application".

"TEO" is a temporary exclusion order under the Counter-Terrorism and
Security Act 2015 ("the Act").

| Rule | Subject | Status |
|---|---|---|
| r 88.1 | Scope; definitions; "contrary to the public interest" | formalised (`objectionTest`, `ClosedMaterial.Material`, `ClosedMaterial.PublicInterestGround`) |
| r 88.2 | Modified overriding objective | formalised (`governs_88`, `ClosedMaterial.Step.dutiesMet`, `nondisclosure_prevails`) |
| r 88.3 | Scope of Section II | formalised (`Section2Proceeding`) |
| r 88.4 | Application for permission to impose a TEO: what to file | formalised (`SoSFiling`) |
| r 88.5 | Reference of a TEO imposed without permission: what to file | formalised (`SoSFiling`) |
| r 88.6 | rr 88.7–88.14 apply to s 11 reviews | structural |
| r 88.7 | Review applications under Part 8; Part 8 rules disapplied | formalised (`part8Disapplied`) |
| r 88.8 | Review claim form: contents and documents | formalised (`ReviewClaimForm`) |
| r 88.9 | Directions hearing 14–28 days after issue | formalised (`directionsHearingInWindow`) |
| r 88.10 | Court serves the claim form and notice of the hearing | structural (`courtServesClaimFormOn`) |
| r 88.11 | Acknowledgment of service copied to the special advocate | structural |
| r 88.12 | Case management directions at the directions hearing | structural (`DirectionTopic`) |
| r 88.13 | Secretary of State's response; further information | formalised (`Response`, `furtherInformationPower`) |
| r 88.14 | Filing and service of evidence | formalised (`EvidenceStep`) |
| r 88.15 | Appeals: Part 52 modified | formalised (`part52Disapplied`) |
| r 88.16 | Scope of Section IV | structural |
| r 88.17 | Address for filing | formalised (`filingAddress`) |
| r 88.18 | Anonymity applications | formalised (`AnonymityApplication`) |
| r 88.19 | Notification of hearings | formalised (`ClosedMaterial.mustNotify`) |
| r 88.20 | Proceedings that must be determined at a hearing | formalised (`mustBeDeterminedAtHearing`) |
| r 88.21 | Hearings in private; exclusion needs a special advocate | formalised (`ClosedMaterial.AttendedHearing`) |
| r 88.22 | Notice to the Attorney General; appointment of a special advocate | formalised (`AGTrigger`, `ClosedMaterial.AGNoticeFacts.mustNotifyAG`, `ClosedMaterial.mayRequestAppointment`) |
| r 88.23 | Functions of a special advocate | structural (`ClosedMaterial.SAFunction.fourLimbList`) |
| r 88.24 | Special advocate's communications | formalised (`ClosedMaterial.SACommunication.permitted`, `ClosedMaterial.PartyToSA`) |
| r 88.25 | Evidence: Parts 31–33 disapplied; who may cross-examine | formalised (`ClosedMaterial.generalPartApplies`, `ClosedMaterial.EvidenceForm`, `ClosedMaterial.advocateMayAdduce`) |
| r 88.26 | Reasonable search for relevant material | structural |
| r 88.27 | Closed material: application, filing, amendment | formalised (`ClosedMaterial.ClosedState`, `ClosedMaterial.ClosedFiling`, `ClosedMaterial.mayAmendClosed`) |
| r 88.28 | Consideration of objections and applications; 14 days; consequences | formalised (`ClosedMaterial.IssueFacts.mustFixHearing`, `ClosedMaterial.nonChallengeNoticeInTime`, `ClosedMaterial.permissionToWithhold`, `ClosedMaterial.SummaryDirection`, `availableConsequences`) |
| r 88.29 | Order of filing and service | formalised (`ClosedMaterial.FilingStep`, `ClosedMaterial.servedBySS`) |
| r 88.30 | Failure to comply with directions | formalised (`ClosedMaterial.NonCompliance.mayProceedOnMaterial`) |
| r 88.31 | Judgments: withheld reasons | formalised (`ClosedMaterial.Judgment`) |
| r 88.32 | Reconsideration before service on a relevant party; 5 days | formalised (`ClosedMaterial.reconsiderationInTime`, `ClosedMaterial.courtMayServeParty`) |
| r 88.33 | rr 5.4, 5.4B, 5.4C disapplied | formalised (`ClosedMaterial.part5RuleApplies`) |

Counts (33 rules): formalised 26, partial 0, structural 7, omitted 0.

Rules stated in the same terms in Parts 76, 79, 80 or 82 are modelled in
`CPR.ClosedMaterial` (opened in this file); the table names the shared
definition for each.

Time limits use r 2.8 (`CPR.Part02.Time`). The 5 days of r 88.32(2) are a
period of 5 days or less: weekends, bank holidays, Christmas Day and Good
Friday do not count. The 14 and 28 days of rr 88.9 and 88.28(3) count every
day.
-/

namespace CPR
namespace Part88

open Date Part02 ClosedMaterial

/-! ## r 88.1: definitions -/

/-- r 88.1(2)(b), (e): closed material is relevant material the Secretary of
State objects to disclosing to a relevant party "on the grounds that
disclosure is contrary to the public interest"; open material is the rest.
r 88.1(3) (the meaning of "contrary to the public interest", in the same
terms as r 80.1(4)) is `ClosedMaterial.PublicInterestGround` with
`ClosedMaterial.Material.contraryToPublicInterest`. -/
abbrev objectionTest : ObjectionTest := .publicInterestObjection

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

/-- r 88.2(2)–(3) are in the same terms as r 76.2(2)–(3) and r 80.2(2)–(3)
and are modelled by `ClosedMaterial.Step.dutiesMet`. r 88.2(1) differs in
one word: the overriding objective "and so far as possible any other rule"
(rr 76.2(1), 80.2(1): "so far as relevant") must be read compatibly with the
non-disclosure duty.

Modelling choice: "subject to paragraph (2)" is read as giving (2)
priority: a course that would disclose is never compatible, however
necessary the information might be to a proper determination. -/
theorem nondisclosure_prevails (s : Step) (h : s.disclosesContrary = true) :
    ¬ s.dutiesMet :=
  properDetermination_subordinate s h

/-! ## Section II: rr 88.3–88.14 -/

/-- r 88.3: the proceedings covered by Section II.

[QA r88-3-b] r 88.3(b) describes the reference as a "reference of the
imposition of measures imposed without permission". What is referred under
para 3(1) of Sch 2 to the Act is "the imposition of the order", a TEO, as
the heading of r 88.5 ("Reference of TEO imposed without permission") and
r 88.22(1)(b) ("reference of urgent TEO imposed without permission") say. -/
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

/-- r 88.7(2): the Part 8 rules that do not apply to a review application,
as r 88.7(2) lists them.

[QA r88-7-2-a] r 88.7(2)(a) reads "rule 8.1(3) (court may order claim to
continue as if claimant had not used Part 8 procedure)". r 8.1 was
substituted from 1 October 2022 by S.I. 2022/783. The power the bracket
describes is r 8.1(4); r 8.1(3) provides that in the County Court a Part 8
claim "may be made at any County Court hearing centre". The list is modelled
as written, so it does not disapply r 8.1(4)
(`continuation_power_not_disapplied`). -/
def part8Disapplied : List String := ["8.1(3)", "8.2A", "8.4", "8.5", "8.6", "8.8"]

/-- r 88.7(1)–(2): whether a Part 8 rule applies to a review application. -/
def part8Applies (rule : String) : Bool := !part8Disapplied.contains rule

/-- The Part 8 acknowledgment of service rule (r 8.3) still applies, but
the consequence of not filing one (r 8.4) does not. -/
example : part8Applies "8.3" = true ∧ part8Applies "8.4" = false := by decide

/-- [QA r88-7-2-a] As written, r 88.7(2) disapplies r 8.1(3) (County Court
hearing centres) and leaves r 8.1(4), the power to order the claim to
continue as if the Part 8 procedure had not been used, applying to a review
application. -/
theorem continuation_power_not_disapplied :
    part8Applies "8.1(3)" = false ∧ part8Applies "8.1(4)" = true := by decide

/-- r 88.8: the review claim form and what is filed with it.

[QA r88-8-3-a-ii] r 88.8(3)(a)(ii) calls what a s 9 notice imposes "the
permitted conditions"; s 11(2)(d) and (6) of the Act call them "permitted
obligations". The field `section9Notice` is the notice under s 9 either
way. -/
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

Modelling choice: r 88.8(3)(a) joins (i) and (ii) with "or"; it is read as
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

/-- The window is never empty: its first and last days, the 15th and the
28th day after issue, are always in it. -/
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

/-- r 88.13(1)–(4): the Secretary of State's response. r 88.13(8) (an
application under r 88.27 where the Secretary of State objects to serving
the further information sought under paragraph (5)) has no field here.

[QA r88-13-1] r 88.13(1) applies where the Secretary of State intends to
oppose the exercise of "the court’s powers under section 11(3) or (5) of the
Act". Neither subsection confers a power: the powers to quash, and to give
directions, are in s 11(4) (review of a decision within s 11(2)(a) to (c))
and s 11(6) (review of a decision within s 11(2)(d)).

Modelling choice: `opposes` records an intention to oppose the exercise of
the powers in s 11(4) or (6). -/
structure Response where
  /-- (1) the Secretary of State intends to oppose the exercise of the
  court's powers on the review (r 88.13(1) cites "section 11(3) or (5)"). -/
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

/-- r 88.13(7): when the power to order further information exists.

Modelling choice: r 88.13(7) gives the power "on an application under
paragraph (5)"; an application that does not set out the two matters
r 88.13(6) requires is treated as not founding the power. -/
abbrev furtherInformationPower (a : FurtherInfoApplication) : Prop :=
  a.byTEOSubjectOrSA = true ∧ a.statesInformation = true ∧ a.statesNecessity = true ∧
    a.necessary = true ∧ a.proportionate = true

/-- r 88.13(7)(b): information that is necessary but cannot be provided
without disproportionate cost, time or effort can never be ordered under
r 88.13(7). -/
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

/-- r 88.14(2)–(4): whether the step involves service on the TEO subject.
Closed material is served on the special advocate (r 88.14(4)) and not on
the TEO subject. Where the court does not give permission to withhold it,
r 88.28(7)(a) still does not require the Secretary of State to serve it; the
consequences of not serving are in r 88.28(7)(b). -/
def EvidenceStep.servedOnSubject : EvidenceStep → Bool
  | .subjectEvidence => false
  | .soSFurtherEvidence => true
  | .closedMaterialApplication => false
  | .closedMaterialToSA => false

/-! ## Section III: r 88.15 -/

/-- r 88.15(2): the Part 52 rules that do not apply to TEO appeals. -/
def part52Disapplied : List String := ["52.12(1)", "52.13"]

/-- r 88.15(3): the paragraphs of PD 52C the parties need not comply with.
The list records the rule as written.

[QA r88-15-3] Para 3(3) of Practice Direction 52C provides for how an
appellant who is not legally represented files the appellant's notice. The
documents that an appellant must provide with the appellant's notice are
listed in para 3(4). Para 28(1)(c) of the practice direction cites that list
as "paragraph 3(3)(a) to (e) and (g)". -/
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

/-- r 88.20(1)–(2): whether the matter must be determined at a hearing.

[QA r88-20-1-c] r 88.20(1)(c) reads "a hearing under rule 88.28(2)
(consideration of the Secretary of State’s objection or application.": the
bracket opened before "consideration" is not closed. The slip does not affect
the rule's effect. -/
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

/-! r 88.19 (notification of hearings): `ClosedMaterial.mustNotify`, over
`ClosedMaterial.Person` (in the same terms as rr 76.20 and 80.16). -/

/-! r 88.21 (hearings in private, attended by a special advocate):
`ClosedMaterial.AttendedHearing.complies`, shared with r 82.6, which has the
same text save that its test is damage to the interests of national
security; `ClosedMaterial.excluded_party_represented` shows that a party is
never excluded unless a special advocate attends. -/

/-- r 88.22(1): the events on which the Attorney General must be
notified. -/
inductive AGTrigger
  /-- (a) making an application under s 3(1)(b) of the Act for permission to
  impose a TEO. -/
  | permissionApplication
  /-- (b) making a reference under para 3(1) of Sch 2 to the Act (urgent TEO
  imposed without permission). -/
  | urgentReference
  /-- (c) being served with a copy of any application, claim or notice of
  appeal in proceedings to which Part 88 applies. -/
  | servedWithProceedings
  deriving DecidableEq, Repr

/-- r 88.22(1)–(2): the facts bearing on the Secretary of State's duty to
notify the Attorney General. Paragraph (2) is in the same terms as
r 80.19(2), and r 76.23(2) differs only in (a)(i) ("oppose the appeal or
application"); the duty is
`ClosedMaterial.AGNoticeFacts.mustNotifyAG`, whose docstring records the
reading of (2)(a). r 88.22(3): `ClosedMaterial.mayRequestAppointment`. -/
abbrev AGNotice := AGNoticeFacts AGTrigger

/-- If the Secretary of State means to oppose and to withhold closed
material and no special advocate is in place, the Attorney General must be
notified. -/
theorem withholding_requires_notice (n : AGNotice) (ho : n.intendsToOppose = true)
    (hw : n.intendsToWithhold = true) (hs : n.saAlreadyAppointed = false) :
    n.mustNotifyAG = true :=
  mustNotifyAG_of n ho hw (Or.inl hs)

/-! r 88.23 (functions of a special advocate, including making applications
and seeking directions): `ClosedMaterial.SAFunction.fourLimbList`.

r 88.24 (special advocate's communications):
`ClosedMaterial.SACommunication.permitted`, in the same terms as r 76.25 and
r 80.21 save that r 88.24(5)(a) also requires the court to tell the
Secretary of State the content and form of the proposed communication;
`ClosedMaterial.free_before_service`, `ClosedMaterial.gagged_after_service`
and `ClosedMaterial.lawyer_only_acknowledgment` show that after service the
special advocate may not discuss the proceedings with the relevant party
(beyond acknowledging receipt) without a court direction. r 88.24(6)(a):
`ClosedMaterial.PartyToSA`.

r 88.25 (evidence): (1) `ClosedMaterial.generalPartApplies`; (2)–(4), (7)
`ClosedMaterial.EvidenceForm`; (5)–(6) `ClosedMaterial.advocateMayAdduce`: a
special advocate may adduce evidence and cross-examine "only during" a part
of a hearing from which the relevant party is excluded (shared with
r 82.12(4)–(5); contrast r 76.26(5A) and r 80.22(6)), so in every part
exactly one of them may (`ClosedMaterial.exactly_one_adduces`). -/

/-! ### rr 88.27–88.28: closed material

r 88.27(1): `ClosedMaterial.ClosedState.mayRely` ("at a hearing on notice")
and `ClosedMaterial.no_reliance_without_sa`; r 88.27(2):
`ClosedMaterial.ClosedFiling`; r 88.27(3): `ClosedMaterial.mayAmendClosed`.

r 88.28(1)–(2): `ClosedMaterial.IssueFacts.mustFixHearing`, with
`ClosedMaterial.sa_heard_orally` (a first, contested, non-consensual
objection is always heard); (3) `ClosedMaterial.nonChallengeNoticeInTime`
("no later than the end of— (a) 14 days after the date on which …"), with
`ClosedMaterial.nonChallengeNoticeInTime_default`; (5)
`ClosedMaterial.mayAttendObjectionHearing`; (6)
`ClosedMaterial.SummaryDirection`; (8)
`ClosedMaterial.permissionToWithhold`.

[QA r88-28-6-8] Modelling choice: r 88.28(6)–(8) speak of permission to
withhold "sensitive material". Part 88 does not define that term (it is the
term of Part 82 and the Justice and Security Act 2013); everywhere else,
including r 88.27 and r 88.28(1)(b), Part 88 speaks of closed material.
"Sensitive material" in r 88.28(6)–(8) is read as closed material. -/

/-- r 88.28(8) leaves no discretion: a national security ground alone
compels permission. -/
theorem national_security_compels (m : Material)
    (hn : PublicInterestGround.nationalSecurity ∈ m.harms) : permissionToWithhold m = true :=
  must_permit m (Material.contrary_of_mem m _ hn)

/-- r 88.28(7)(b): the directions available at a hearing on notice where the
Secretary of State elects not to serve material (or a summary) that the
court has not permitted to be withheld (or has directed to be summarised).
Limb (i), where the material might assist the relevant party, allows the
court to direct that the matter is withdrawn "or that the Secretary of State
makes such concessions or takes such other steps as the court may direct";
(ii) applies "in any other case". The Secretary of State is never required
to serve (r 88.28(7)(a)). -/
abbrev availableConsequences (m : Material) : List Consequence :=
  ClosedMaterial.availableConsequences true m

/-- When the Secretary of State does not serve material that the court has
not permitted to be withheld, the court always has some direction
available. -/
theorem some_consequence (m : Material) : availableConsequences m ≠ [] :=
  ClosedMaterial.some_consequence true m

/-! ### rr 88.29–88.33

r 88.29 (order of filing and service): `ClosedMaterial.FilingStep`,
`ClosedMaterial.servedBySS`, with
`ClosedMaterial.party_evidence_after_open_material` (the relevant party files
its evidence only after the open material is served, and written
submissions come last) and `ClosedMaterial.closed_only_to_sa`.

r 88.30 (failure to comply with directions):
`ClosedMaterial.NonCompliance.mayProceedOnMaterial`, with
`ClosedMaterial.no_proceeding_without_notice`.

r 88.31 (judgments): `ClosedMaterial.Judgment.lawful`.

r 88.32(2), (5) (reconsideration within 5 days; no service on the relevant
party before that time expires): `ClosedMaterial.reconsiderationInTime` and
`ClosedMaterial.courtMayServeParty`. `ClosedMaterial.no_service_in_window`
shows that no day is both one on which the Secretary of State may still
apply and one on which the court may serve; `ClosedMaterial.courtMayServe_late`
shows that, because the 5 days count business days only (r 2.8(4)), the
court cannot serve within 5 calendar days. [QA r88-32-5-part88-contents] r 88.32(5)
refers to the time for "the Secretary of State or relevant person" to apply,
and the contents entry for r 88.32 has the same words; Part 88 has no "relevant
person" (the term of Part 82), and only the Secretary of State may apply
under r 88.32(2). r 88.32(3): `ClosedMaterial.ReconsiderationService`.

r 88.33: `ClosedMaterial.part5RuleApplies`. -/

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
example : ¬ courtMayServeParty ew (ymd 2026 12 11) (ymd 2026 12 18) := by decide
example : courtMayServeParty ew (ymd 2026 12 11) (ymd 2026 12 19) := by decide

/-- Over Christmas: notice served on Tuesday 22 December 2026. Christmas Day,
the weekend and the substitute Boxing Day holiday (Monday 28 December) do not
count, so the 5 days are 23, 24, 29, 30 and 31 December: the application may
be made up to Thursday 31 December 2026. -/
example : lastDayWithin ew 5 (ymd 2026 12 22) = some (ymd 2026 12 31) := by decide
example : reconsiderationInTime ew (ymd 2026 12 22) (ymd 2026 12 31) := by decide
example : ¬ courtMayServeParty ew (ymd 2026 12 22) (ymd 2026 12 31) := by decide

/-- Closed material served on the special advocate on Thursday 3 December
2026: notice of non-challenge is due by Thursday 17 December 2026. -/
example : nonChallengeNoticeInTime ew none (ymd 2026 12 3) (ymd 2026 12 17) := by decide
example : ¬ nonChallengeNoticeInTime ew none (ymd 2026 12 3) (ymd 2026 12 18) := by decide

end Part88
end CPR
