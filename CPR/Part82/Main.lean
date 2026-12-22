import CPR.ClosedMaterial
import CPR.Part12.DefaultJudgment
import CPR.Part26.Main

/-!
# CPR Part 82: Closed Material Procedure

Sources: <https://www.legislation.gov.uk/uksi/1998/3132/part/82> (stated to be
up to date to 14 December 2026) and
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part-82-closed-material-procedure>
(footer "Updated: Monday, 30 January 2017", although its text already
includes the amendments of 6 April 2026, S.I. 2026/97).

Differences between the two texts (the model follows legislation.gov.uk):
* [QA r82-1-2-da] r 82.1(2)(da) ("“Secretary of State” is to be construed in
  accordance with section 14(1) of the Act", inserted 3 May 2023 by S.I.
  2023/424) is missing from justice.gov.uk, which goes from (d) to (e).
* [QA r82-23-1a-1c] r 82.23(1): the closing words "and must give directions
  for a directions hearing unless it considers that the application can be
  determined on the papers ..." follow sub-paragraph (1)(c) on
  justice.gov.uk, which is right: S.I. 2025/893 r 11(2) inserts (1A)–(1C)
  "after paragraph (1)". legislation.gov.uk puts (1A)–(1C) before those
  closing words, which splits paragraph (1). The model treats the closing
  words as part of paragraph (1) (`directionsHearingRequired`).
* [QA r82-23-annotations] On legislation.gov.uk the r 82.23 annotations read
  "F12 First occurrence of rule 83.23(3) renumbered as rule 83.23(2)" and
  "F14 Second occurrence of rule 83.23(3) omitted", for rule 82.23.
* [QA b3-part82] r 82.31(2)(a): "the High Court or the County Court"
  (justice.gov.uk) / "or County Court" (legislation.gov.uk).

Points in the official text (both sources):
* [QA r82-14-2] r 82.14(2) says the court must fix a hearing for "the
  relevant party, the Secretary of State and the special advocate"; Part 82
  defines no "relevant party" (r 82.14(1), (2)(d), (3) and (4) say "the
  relevant person"), and `Consideration` reads it as the relevant person.
* [QA r82-23-1a-b] r 82.23(1A) ends with a semicolon ("(“a draft closed
  defence”);") although (1B) is a new paragraph (see `Declarations.lean`).
* [QA r82-8-c] r 82.8(c) reads "a review of the court’s own motion under
  section 7 of a declaration made under section 6 of the Act", without "of
  the Act" after "section 7"; r 82.8(d) and (e) read "under section 7(3) of
  the Act" and "under section 7 of the Act". See `Matter.mustBeHeard`.
* [QA r82-31-6-a-i] r 82.31(6)(a)(i) provides for "a hearing to determine
  whether the certificate should be revoked"; the application under
  r 82.31(1) is "to have a certificate issued under section 17(3)(e) of the
  Act set aside", and r 82.31(4) and (5) speak of "the setting aside of the
  certificate". See `AfterResponses` in `Declarations.lean`.
* [QA r82-32-2-b] r 82.32(2)(b) makes the appeal subject to "Section 2 of
  this Part"; the Sections of Part 82 are numbered I to VI. See
  `AppealModification` in `Declarations.lean`.
* [QA part82-contents-r82-23-r82-30] The contents entries for rr 82.23 and
  82.30 read "Directions for hearing of application" and "Formal review of
  declaration". The headings over the rules read "Directions for hearing of
  an application" and "Review of declaration: formal review".
  justice.gov.uk has the same four wordings.

"The Act" is the Justice and Security Act 2013.

| Rule | Subject | Status |
|---|---|---|
| r 82.1 | Scope and interpretation; s 18 proceedings | formalised (`Matter`, `damagingInterest`) |
| r 82.2 | Modified overriding objective: no disclosure damaging to national security | formalised (`objective_is_modified` links `Part01.governingObjective`; `Disclosure`) |
| r 82.3 | Rules apply subject to Part 82; Part 31 and closed recipients | formalised (`Recipient`, `closedRecipient`) |
| r 82.4 | Scope of Section II | structural (`sectionIIApplies`) |
| r 82.5 | Multi-track; costs management disapplied after a s 6(2) declaration | formalised (`track`, `cmoCovers`) |
| r 82.6 | Exclusion of a party; private hearing attended by special advocate | formalised (`ClosedMaterial.AttendedHearing`) |
| r 82.7 | Notice of hearings to every party and the special advocate | formalised (`mustNotify`) |
| r 82.8 | Proceedings to be determined at a hearing | formalised (`Matter.mustBeHeard`) |
| r 82.9 | Notice to the Attorney General; request for appointment | formalised (`mustNotifyAttorneyGeneral`) |
| r 82.10 | Functions of a special advocate | structural (`ClosedMaterial.SAFunction.fourLimbList`) |
| r 82.11 | Special advocate's communications | formalised (`CommState.mayCommunicate`, `mayReply`, `ClosedMaterial.PartyToSA`) |
| r 82.12 | Evidence; who may adduce evidence and cross-examine when | formalised (`ClosedMaterial.EvidenceForm`, `ClosedMaterial.advocateMayAdduce`) |
| r 82.13 | Sensitive material: application to withhold; reliance; amendment | formalised (`SensitiveMaterial`, `ClosedMaterial.mayAmendClosed`) |
| r 82.14 | Consideration of closed material application or objection | formalised (`Consideration`, `ClosedMaterial.nonChallengeNoticeInTime`, `excludedFromConsiderationHearing`, `mayPermitWithoutHearing`, `SummaryDirection`, `mayDirectNoRelianceWithoutSummary`, `mustPermitWithholding`, `consequence`); (4) not modelled |
| r 82.15 | Failure to comply with directions | formalised (`ClosedMaterial.NonCompliance`) |
| r 82.16 | Judgments: withheld reasons, separate written judgment | formalised (`mayWithholdReasons`, `separateJudgmentTo`) |
| r 82.17 | Reconsideration by Secretary of State / relevant person (5 days) | formalised (`ClosedMaterial.reconsiderationInTime`, `ClosedMaterial.courtMayServeParty`, `ClosedMaterial.ReconsiderationService`, `considerationParagraphApplies`) |
| r 82.18 | rr 5.4, 5.4B, 5.4C disapplied | formalised (`ClosedMaterial.part5RuleApplies`) |
| r 82.19 | Scope of Section III | structural |
| r 82.20 | Notification to Secretary of State; 14-day response; stay | formalised (`SoSResponse`, `responseInTime`, `stay`) |
| r 82.21 | Notice of intention (14 days); stay; bar on default judgment (r 12.3(3)(d)) | formalised (`Intention`, `applicationInTime`, `pendingOn`, `withNotice`) |
| r 82.22 | Contents of an application for a declaration | formalised (`DeclarationApplication.complete`) |
| r 82.23 | Notice of application; draft closed summary/defence; directions | formalised (`DraftClosed`, `mayDirect`, `directionsHearingRequired`) |
| r 82.24 | Notice of outcome within 7 days, limited to granted/refused | formalised (`OutcomeNotice`) |
| r 82.25 | Secretary of State joined | formalised (`mustJoinSoS`) |
| r 82.26 | Directions following declaration | structural (`DirectionsAfterDeclaration`) |
| r 82.26A | Special advocate's position statement | formalised (`PositionStatement`) |
| r 82.27 | Scope of Section IV | structural |
| r 82.28 | Revocation on court's own motion; 28-day responses | formalised (`revocationResponseInTime`) |
| r 82.29 | Application for revocation | formalised (`RevocationApplication.complete`) |
| r 82.30 | Formal review once pre-trial disclosure is complete | formalised (`DisclosureState.complete`, `formalReviewDue`) |
| r 82.31 | Review of certification under s 18 | formalised (`certificateCourt`, `CertificateReview`) |
| r 82.32 | Appeals: Part 52 as modified; service on special advocate | formalised (`AppealModification`) |

Counts (33 rules, including r 82.26A): formalised 28, structural 5
(rr 82.4, 82.10, 82.19, 82.26, 82.27), partial 0, omitted 0.

Files: this file covers Sections I–II (rr 82.1–82.18);
`CPR/Part82/Declarations.lean` covers Sections III–VI (rr 82.19–82.32).
Rules of Section II stated in the same terms as rules of Parts 76, 79, 80 or
88 are modelled in `CPR.ClosedMaterial`; the table names the shared
definition for each. Because Part 82 has its own persons (the relevant
person, the Secretary of State and the specially represented party) and its
own national security test, most of Section II is modelled in this file.
-/

namespace CPR
namespace Part82

open Date Part02

/-! ## r 82.1: scope and interpretation -/

/-- r 82.1(1): the matters Part 82 governs. -/
inductive Matter
  /-- An application under s 6(2) for a declaration (r 82.8(a)). -/
  | declarationApplication
  /-- A closed material application in s 6 proceedings (r 82.8(b)). -/
  | closedMaterialApplication
  /-- A review on the court's own motion under s 7 (r 82.8(c)). -/
  | ownMotionReview
  /-- A formal review under s 7(3) (r 82.8(d)). -/
  | formalReview
  /-- An application under s 7 for revocation (r 82.8(e)). -/
  | revocationApplication
  /-- An application under s 18(1) to set aside a s 17(3)(e) certificate
  (r 82.8(f)). -/
  | certificateReview
  /-- An appeal to the Court of Appeal in any of the above (r 82.8(g)). -/
  | appeal
  /-- Any other step in s 6 proceedings. -/
  | otherStep
  deriving DecidableEq, Repr

/-- r 82.1(3)(b): in s 18 proceedings (review of certification), "the
interests of national security" include the international relations of the
United Kingdom. -/
def damagingInterest (section18 nationalSecurity internationalRelations : Bool) : Bool :=
  nationalSecurity || (section18 && internationalRelations)

/-- Outside s 18 proceedings, only national security counts. -/
theorem intl_relations_only_s18 (ns ir : Bool) : damagingInterest false ns ir = ns := by
  cases ns <;> rfl

/-! ## r 82.2: the modified overriding objective -/

/-- **r 1.2 / r 82.2(1)**: rules in Part 82 are interpreted under the
overriding objective as qualified by r 82.2. -/
theorem objective_is_modified :
    Part01.governingObjective (.interpretingRule 82) = .subjectTo "82.2" := by decide

/-- Part 82 is one of the five Parts whose own r N.2 qualifies the
objective. -/
theorem part82_modifies : 82 ∈ Part01.modifyingParts := by decide

/-- A proposed disclosure, described by the facts the court considers under
r 82.2. -/
structure Disclosure where
  /-- Disclosure in this way would be damaging to the interests of national
  security (r 82.2(2)). -/
  damagingToNationalSecurity : Bool
  /-- The material is needed for the court properly to determine the
  proceedings (r 82.2(3)). -/
  neededForProperDetermination : Bool
  deriving DecidableEq, Repr

/-- **r 82.2(2)**: the court may allow a disclosure only if it is not
damaging to national security. -/
abbrev Disclosure.courtMayAllow (d : Disclosure) : Prop :=
  d.damagingToNationalSecurity = false

/-- r 82.2(3) is "subject to paragraph (2)": however necessary the material
is to a proper determination, a disclosure damaging to national security is
never allowed. The overriding objective (r 1.1) yields to the same duty
(r 82.2(1)). -/
theorem national_security_overrides (d : Disclosure) (h : d.damagingToNationalSecurity = true) :
    ¬ d.courtMayAllow := by simp [Disclosure.courtMayAllow, h]

/-! ## r 82.3: rules apply subject to this Part; Part 31 -/

/-- Persons who may receive material. -/
inductive Recipient
  | court
  | specialAdvocate
  | secretaryOfState
  | relevantPerson
  | speciallyRepresentedParty
  | specialRepPartyLawyer
  | otherParty
  | publicOrNonParty
  deriving DecidableEq, Repr

/-- The Secretary of State's position in the proceedings. -/
structure SoSPosition where
  isRelevantPerson : Bool
  isParty : Bool
  deriving DecidableEq, Repr

/-- r 82.3(2): the persons to whom the court may permit material to be
disclosed and no-one else: the court, any special advocate, and the
Secretary of State where not the relevant person but a party. The same list
governs draft closed summaries and defences (r 82.23(1B)). -/
def closedRecipient (sos : SoSPosition) : Recipient → Bool
  | .court | .specialAdvocate => true
  | .secretaryOfState => !sos.isRelevantPerson && sos.isParty
  | _ => false

/-- The specially represented party and its lawyers are never closed
recipients. -/
theorem srp_never_closed (sos : SoSPosition) :
    closedRecipient sos .speciallyRepresentedParty = false ∧
      closedRecipient sos .specialRepPartyLawyer = false := ⟨rfl, rfl⟩

/-! ## rr 82.4–82.5: Section II; case management -/

/-- r 82.4: Section II applies to the proceedings in r 82.1 except where
otherwise indicated. Structural. -/
def sectionIIApplies (_ : Matter) (otherwiseIndicated : Bool) : Bool := !otherwiseIndicated

/-- r 82.5(1): proceedings to which Section II applies are treated as
allocated (or re-allocated) to the multi-track, whatever their value. -/
def track (_ : Matter) : Track := .multi

/-- r 82.5(2)–(3)(a): whether a costs management order covers costs incurred
on day `incurred`, given the date (if any) of a s 6(2) declaration.

Modelling choice: days are the unit; costs incurred on the day the
declaration is made are treated as incurred before it ("after the
declaration is made" in r 82.5(3)(a)). -/
def cmoCovers (declaredOn : Option Date) (incurred : Date) : Bool :=
  match declaredOn with
  | none => true
  | some d => incurred.num ≤ d.num

/-- No costs management order covers costs incurred after a declaration. -/
theorem post_declaration_costs_uncovered (d incurred : Date) (h : d.num < incurred.num) :
    cmoCovers (some d) incurred = false := by
  simp [cmoCovers]; omega

/-! ## r 82.6: hearings in private

r 82.6 is in the same terms as r 88.21, save that the ground for excluding a
party is that disclosure "would be damaging to the interests of national
security" (r 88.21(1): "contrary to the public interest"). Both are modelled
by `ClosedMaterial.AttendedHearing.complies`: if exclusion is necessary the
court must direct it and sit in private attended by a special advocate; a
party is excluded only on that ground; privacy needs that ground or another
good reason (r 82.6(2)). `ClosedMaterial.excluded_party_represented`: a
compliant hearing from which a party is excluded is always in private and
attended by a special advocate. -/

/-! ## rr 82.7–82.8: notice of hearings; matters requiring a hearing -/

/-- r 82.7: unless the court directs otherwise, notice of every hearing goes
to every party (whether or not entitled to attend) and to the special
advocate or those instructing them. The Secretary of State is served as a
party where the Secretary of State is the relevant person or has otherwise
become a party (for example by joinder under r 82.25).

Modelling choice: the relevant person is treated as a party (the person
who would be required to disclose the material in the proceedings). -/
def mustNotify (directedOtherwise : Bool) (sos : SoSPosition) (r : Recipient) : Bool :=
  !directedOtherwise && (r == .specialAdvocate || r == .speciallyRepresentedParty
    || r == .otherParty || r == .relevantPerson
    || (r == .secretaryOfState && (sos.isParty || sos.isRelevantPerson)))

/-- An excluded party is still notified of the hearing (r 82.7(a)). -/
theorem excluded_party_still_notified (sos : SoSPosition) :
    mustNotify false sos .speciallyRepresentedParty = true := rfl

/-- A Secretary of State who is a party is notified of every hearing; one who
is neither a party nor the relevant person is not within r 82.7. -/
example : mustNotify false ⟨false, true⟩ .secretaryOfState = true ∧
    mustNotify false ⟨false, false⟩ .secretaryOfState = false := by decide

/-- r 82.8: matters (a)–(g) must be determined at a hearing unless the court
directs otherwise.

[QA r82-8-c] r 82.8(c) reads "a review of the court’s own motion under
section 7 of a declaration made under section 6 of the Act": the words "of
the Act" are missing after "section 7". Section 7 of the Justice and
Security Act 2013 is meant, as in r 82.8(d) and (e). -/
def Matter.mustBeHeard (m : Matter) (directedOtherwise : Bool) : Bool :=
  !directedOtherwise && m != .otherStep

/-! ## rr 82.9–82.10: special advocates -/

/-- r 82.9(1)–(2): the facts relevant to the Secretary of State's duty to
notify the Attorney General. -/
structure AppointmentState where
  /-- (1)(a)–(c): the Secretary of State decides to apply for a
  declaration, receives r 82.21 notice of another's intended application,
  or receives r 82.31 notice of a s 18(1) application. -/
  trigger : Bool
  saAppointed : Bool
  /-- The appointed special advocate is prevented by r 82.11 from
  communicating with the specially represented party. -/
  saPrevented : Bool
  deriving DecidableEq, Repr

/-- **r 82.9(1)–(2)**: the Secretary of State must immediately notify the
Attorney General, unless an unrestricted special advocate is already
appointed. r 82.9(3): in the High Court or the Court of Appeal alike. -/
def mustNotifyAttorneyGeneral (s : AppointmentState) : Bool :=
  s.trigger && !(s.saAppointed && !s.saPrevented)

/-- A special advocate who has already received sensitive material (and so
is restricted by r 82.11(2)) does not relieve the Secretary of State of the
duty. -/
theorem restricted_sa_still_notify (s : AppointmentState) (ht : s.trigger = true)
    (hp : s.saPrevented = true) : mustNotifyAttorneyGeneral s = true := by
  simp [mustNotifyAttorneyGeneral, ht, hp]

/-- r 82.9(4): with proceedings pending and no special advocate, any party
or the Secretary of State may ask the Attorney General to appoint one. -/
def mayRequestAppointment (pending saAppointed : Bool) : Bool := pending && !saAppointed

/-! r 82.10(a)–(d): the functions of a special advocate (structural):
`ClosedMaterial.SAFunction.fourLimbList`, the same four functions as
r 79.19 and r 88.23. -/

/-! ## r 82.11: special advocate's communications -/

/-- Those with whom a special advocate might communicate. -/
inductive Counterparty
  | court
  | relevantPerson
  | secretaryOfState
  | attorneyGeneral
  /-- Another person, for administrative purposes not connected with the
  substance of the proceedings (r 82.11(3)(e)). -/
  | administrative
  /-- The specially represented party or its legal representative. -/
  | representedParty
  | other
  deriving DecidableEq, Repr

structure CommState where
  /-- The relevant person has served sensitive material on the special
  advocate. -/
  materialServed : Bool
  relevantPersonIsSoS : Bool
  /-- Express agreement of the relevant person (r 82.11(3A)). -/
  agreementOfRelevantPerson : Bool
  /-- Express agreement of the Secretary of State (r 82.11(3A)). -/
  agreementOfSoS : Bool
  /-- A court direction on a r 82.11(4) request authorising the
  communication. -/
  courtDirection : Bool
  deriving DecidableEq, Repr

namespace CommState

/-- r 82.11(3A): the agreement of the relevant person and, where that is not
the Secretary of State, of the Secretary of State. -/
def agreed (s : CommState) : Bool :=
  s.agreementOfRelevantPerson && (s.relevantPersonIsSoS || s.agreementOfSoS)

/-- **r 82.11(1)–(4)**: whether the special advocate may communicate. -/
def mayCommunicate (s : CommState) : Counterparty → Bool
  | c =>
    if !s.materialServed then true
    else match c with
      | .court | .relevantPerson | .secretaryOfState | .attorneyGeneral | .administrative => true
      | .representedParty => s.agreed || s.courtDirection
      | .other => s.courtDirection

/-- Once sensitive material is served, the special advocate may not communicate with
the represented party or its lawyers without the r 82.11(3A) agreement or a
court direction. -/
theorem no_contact_after_service (s : CommState) (hs : s.materialServed = true)
    (ha : s.agreed = false) (hd : s.courtDirection = false) :
    s.mayCommunicate .representedParty = false := by
  simp [mayCommunicate, hs, ha, hd]

/-- Before service, communication with the represented party is not restricted
(r 82.11(1)). -/
theorem free_before_service (s : CommState) (hs : s.materialServed = false) (c : Counterparty) :
    s.mayCommunicate c = true := by
  simp [mayCommunicate, hs]

/-- Where the Secretary of State is the relevant person, that person's
agreement alone suffices under r 82.11(3A). -/
theorem sos_agreement_suffices (s : CommState) (h1 : s.relevantPersonIsSoS = true)
    (h2 : s.agreementOfRelevantPerson = true) : s.agreed = true := by
  simp [agreed, h1, h2]

/-- r 82.11(6): after service, the special advocate may reply to a
communication from the represented party only under r 82.11(3A) or a court
direction, save for a written acknowledgment of receipt to its lawyer. -/
def mayReply (s : CommState) (acknowledgmentOnly : Bool) : Bool :=
  acknowledgmentOnly || s.agreed || s.courtDirection

end CommState

/-! r 82.11(6)(a): the represented party may communicate with the special
advocate only in writing through its legal representative:
`ClosedMaterial.PartyToSA`.

## r 82.12: evidence

r 82.12(1)–(3) (oral or written evidence as the court directs, documentary
or any other form, evidence otherwise inadmissible):
`ClosedMaterial.EvidenceForm`. r 82.12(4)–(5): a party may adduce evidence
and cross-examine in any part of a hearing from which it is not excluded; a
special advocate "only during" a part from which the represented party is
excluded: `ClosedMaterial.advocateMayAdduce` (shared with r 88.25(5)–(6)).
In every part of a hearing exactly one of them may do so
(`ClosedMaterial.exactly_one_adduces`). Unlike rr 76.26, 79.22, 80.22 and
88.25, r 82.12 does not disapply Parts 31–33 (r 82.3 deals with Part 31). -/

/-! ## r 82.13: sensitive material -/

structure SensitiveMaterial where
  /-- The relevant person has applied for permission to withhold (r 82.13(1)(a)). -/
  permissionApplied : Bool
  saAppointed : Bool
  /-- Filed with the court with a statement of reasons (r 82.13(2)). -/
  filedWithReasons : Bool
  deriving DecidableEq, Repr

/-- r 82.13(1)(b): sensitive material may be relied on at a hearing on
notice only once a special advocate is appointed.

Modelling choice: r 82.13(1)(b) states only the special advocate condition.
The application for permission (r 82.13(1)(a)) and the filing with reasons
(r 82.13(2)) are separate duties on the relevant person; they are treated
here as further conditions of reliance, since material relied on without
them would be neither disclosed nor before the court for permission. -/
def SensitiveMaterial.mayRelyAtHearingOnNotice (m : SensitiveMaterial) : Bool :=
  m.permissionApplied && m.filedWithReasons && m.saAppointed

theorem no_reliance_without_sa (m : SensitiveMaterial) (h : m.saAppointed = false) :
    m.mayRelyAtHearingOnNotice = false := by
  simp [SensitiveMaterial.mayRelyAtHearingOnNotice, h]

/-! r 82.13(3): filed material may be amended or supplemented only with the
special advocate's agreement or the court's permission:
`ClosedMaterial.mayAmendClosed`. -/

/-! ## r 82.14: consideration of closed material applications and objections -/

/-- r 82.14(1)–(2): the facts bearing on whether the court must fix a hearing
on a closed material application or an objection.

[QA r82-14-2] r 82.14(2) reads "The court must fix a hearing for the
relevant party, the Secretary of State and the special advocate to make oral
representations". Part 82 defines "relevant person" (r 82.1(2)(d)) but not
"relevant party", and the rest of r 82.14 names the relevant person, the
Secretary of State and the special advocate ((2)(d), (3), (4)). The Part 80
and Part 88 sense (a party other than the Secretary of State) cannot apply,
because r 82.14(5) holds the hearing in the absence of the specially
represented party. Modelling choice: the hearing is for the relevant person,
the Secretary of State and the special advocate. -/
structure Consideration where
  /-- (2)(a) the special advocate gives notice of no challenge. -/
  noChallenge : Bool
  /-- (2)(b) on the declaration application, the first s 6 condition was
  found met for substantially the same material, and it is just to proceed
  without a hearing. -/
  priorDeclarationFinding : Bool
  /-- (2)(c) the court previously considered substantially the same
  application or objection, and it is just to proceed without a hearing. -/
  priorConsideration : Bool
  /-- (2)(d) the relevant person, Secretary of State and special advocate
  consent. -/
  allConsent : Bool
  deriving DecidableEq, Repr

/-- **r 82.14(2)**: the court must fix a hearing unless one of (a)–(d)
applies. -/
def Consideration.hearingRequired (c : Consideration) : Bool :=
  !(c.noChallenge || c.priorDeclarationFinding || c.priorConsideration || c.allConsent)

/-- By default (nothing conceded or previously decided) there is a hearing. -/
theorem hearing_by_default : (Consideration.mk false false false false).hearingRequired = true :=
  rfl

/-! r 82.14(3): notice that the special advocate does not challenge must be
given no later than the end of 14 days after service of the material or
objection (or another period the court directs):
`ClosedMaterial.nonChallengeNoticeInTime`. -/

/-- r 82.14(5): a hearing under r 82.14 takes place "in the absence of the
specially represented party and the specially represented party’s legal
representative". -/
def excludedFromConsiderationHearing : Recipient → Bool
  | .speciallyRepresentedParty | .specialRepPartyLawyer => true
  | _ => false

/-- r 82.14(6): where, in determining the s 6(2) application, the court found
the first condition in s 6 met in relation to any material, it may give
permission to withhold that material without a hearing in relation to it,
whether or not a hearing is required in relation to other material. -/
def mayPermitWithoutHearing (firstConditionFoundForMaterial : Bool) : Bool :=
  firstConditionFoundForMaterial

/-- r 82.14(7): where the court gives permission to withhold sensitive
material it must consider whether to direct the relevant person to serve a
summary on the specially represented party and its legal representative, and
must ensure that any summary does not contain material the disclosure of
which would be damaging to the interests of national security. -/
structure SummaryDirection where
  /-- (7)(a): the court considered whether to direct a summary. -/
  considered : Bool
  directed : Bool
  /-- (7)(b): the summary contains material whose disclosure would be
  damaging to the interests of national security. -/
  containsDamaging : Bool
  deriving DecidableEq, Repr

abbrev SummaryDirection.lawful (s : SummaryDirection) : Prop :=
  s.considered = true ∧ (s.directed = true → s.containsDamaging = false)

/-- A summary containing material damaging to national security is never
lawfully directed (r 82.14(7)(b)). -/
theorem no_damaging_summary (s : SummaryDirection) (hd : s.directed = true)
    (hc : s.containsDamaging = true) : ¬ s.lawful := by
  rintro ⟨-, h⟩
  rw [h hd] at hc
  cases hc

/-- r 82.14(8): if the court is satisfied that (a) the relevant person does
not intend to rely on sensitive material and (b) the material does not
adversely affect the relevant person's case or support the case of another
party, it may direct that the relevant person must not rely on the material,
without first requiring a summary to be served. -/
def mayDirectNoRelianceWithoutSummary (intendsToRely adverseOrSupportive : Bool) : Bool :=
  !intendsToRely && !adverseOrSupportive

/-- **r 82.14(10)** with r 82.2(2): the court must give permission to
withhold material whose disclosure would damage national security. -/
def mustPermitWithholding (d : Disclosure) : Bool := d.damagingToNationalSecurity

/-- The duty to permit withholding and the power to allow disclosure never
coincide. -/
theorem withhold_or_allow (d : Disclosure) :
    mustPermitWithholding d = true ↔ ¬ d.courtMayAllow := by
  cases h : d.damagingToNationalSecurity <;> simp [mustPermitWithholding, h]

/-- r 82.14(9): what the court may direct where the relevant person declines
to serve material (or a summary) it was not permitted to withhold. -/
inductive Consequence
  /-- (9)(b)(i): not to rely on points, or make concessions or take other
  steps. -/
  | concessionsOrNoReliance
  /-- (9)(b)(ii): not to rely on the material (or what was to be
  summarised). -/
  | noRelianceOnMaterial
  deriving DecidableEq, Repr

/-- r 82.14(9)(b): the consequence depends on whether the material might
adversely affect the relevant person's case or support another party's. -/
def consequence (adverseOrSupportive : Bool) : Consequence :=
  if adverseOrSupportive then .concessionsOrNoReliance else .noRelianceOnMaterial

/-- r 82.14(9)(a): the relevant person is never compelled to serve. -/
def compelledToServe : Bool := false

/-! ## rr 82.15–82.16: non-compliance; judgments

r 82.15: the court may proceed to determine the proceedings on the material
before it only after serving a notice stating the failure, a time limit and
the consequence, and continued default after the time limit:
`ClosedMaterial.NonCompliance.mayProceedOnMaterial`. -/

/-- r 82.16(1): reasons may be withheld only to the extent they cannot be
given without disclosing information damaging to national security. -/
def mayWithholdReasons (cannotGiveWithoutDamage : Bool) : Bool := cannotGiveWithoutDamage

/-- r 82.16(2): the persons who receive a separate written judgment with the
full reasons: the relevant person, the Secretary of State (where not the
relevant person) and the special advocate. -/
def separateJudgmentTo (sos : SoSPosition) : Recipient → Bool
  | .relevantPerson | .specialAdvocate => true
  | .secretaryOfState => !sos.isRelevantPerson
  | _ => false

/-! ## r 82.17: reconsideration before service on the represented party -/

/-! r 82.17(2): the Secretary of State or relevant person may apply within
5 days of being served with the court's notice
(`ClosedMaterial.reconsiderationInTime`; five days or fewer, so r 2.8(4)
excludes weekends, bank holidays, Christmas Day and Good Friday).
**r 82.17(5)**: the court may serve the order, direction or judgment on the
represented party only once the time for applying has expired
(`ClosedMaterial.courtMayServeParty`). r 82.17(3):
`ClosedMaterial.ReconsiderationService`. -/

/-- r 82.17(4): r 82.14 applies, with any necessary modifications, to the
consideration of an application under r 82.17(2), "except for paragraphs (6)
to (8) of that rule". The argument is the paragraph number of r 82.14. -/
def considerationParagraphApplies (paragraph : Nat) : Bool :=
  1 ≤ paragraph && paragraph ≤ 10 && !(6 ≤ paragraph && paragraph ≤ 8)

/-- On a reconsideration application the duty to permit withholding
(r 82.14(10)) and the consequences of not serving (r 82.14(9)) apply; the
summary provisions of r 82.14(7) do not. -/
example : considerationParagraphApplies 10 = true ∧ considerationParagraphApplies 9 = true ∧
    considerationParagraphApplies 7 = false := by decide

/-- Notice served on Friday 18 December 2026: the two weekends, Christmas Day
and the substitute Boxing Day holiday (Monday 28 December) do not count, so
the last day to apply is Tuesday 29 December 2026... -/
example : lastDayWithin Calendar.englandWales 5 (ofYMD 2026 12 18) = some (ofYMD 2026 12 29) := by
  decide

example : ClosedMaterial.reconsiderationInTime Calendar.englandWales (ofYMD 2026 12 18)
    (ofYMD 2026 12 29) := by
  decide

/-- ...and the court may not serve the represented party until Wednesday
30 December. -/
example : ¬ ClosedMaterial.courtMayServeParty Calendar.englandWales (ofYMD 2026 12 18)
      (ofYMD 2026 12 29) ∧
    ClosedMaterial.courtMayServeParty Calendar.englandWales (ofYMD 2026 12 18)
      (ofYMD 2026 12 30) := by
  decide

/-! ## r 82.18: supply of court documents -/

/-! r 82.18: unless the court otherwise directs, rr 5.4, 5.4B and 5.4C (the
register of claims and supply of documents to parties and non-parties) do
not apply: `ClosedMaterial.part5RuleApplies`. -/

end Part82
end CPR
