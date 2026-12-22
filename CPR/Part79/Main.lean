import CPR.ClosedMaterial
import CPR.Part08.Main

/-!
# CPR Part 79: Proceedings under the Counter-Terrorism Act 2008, Part 1 of the Terrorist Asset-Freezing etc. Act 2010 and Part 1 of the Sanctions and Anti-Money Laundering Act 2018

Sources:
* <https://www.legislation.gov.uk/uksi/1998/3132/part/79>. **This file models the
  legislation.gov.uk text.** Note: unlike the other Parts, this page states
  that Part 79 is up to date with changes in force on or before
  **10 December 2026** (not 14 December);
* <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part79>
  (page "Updated: Monday, 6 September 2021").

## Files

* `Main.lean` (this file): Section 1 (rr 79.1–79.2), Section 2
  (rr 79.3–79.14: applications to set aside financial restrictions and
  sanctions decisions), Section 3 (rr 79.14A–79.14D: designation appeals) and
  Section 5 (r 79.31: notification orders).
* `General.lean`: Section 4 (rr 79.15–79.30), the closed material procedure
  common to Sections 2 and 3. It imports this file.
* Rules stated in the same terms in Parts 76, 80, 82 or 88 are modelled in
  `CPR.ClosedMaterial`; the table names the shared definition for each.

## Differences between the sources (the legislation.gov.uk text is modelled)

* [QA r79-11-4] r 79.11(4): justice.gov.uk reads "Where a special advocate
  has been appointed the appropriate Minister, the appropriate Minister must
  serve"; legislation.gov.uk has the words "the appropriate Minister" once.
* [QA r79-15] r 79.15: justice.gov.uk reads "specified in rule in Sections 2
  and 3"; legislation.gov.uk "specified in Sections 2 and 3".
* [QA b3-part79] Section 4 heading: "THAT APPLY TO" (justice.gov.uk) /
  "APPLICABLE TO" (legislation.gov.uk body; its contents table also says
  "THAT APPLY TO"); r 79.23: legislation.gov.uk shows the omitted (1)(b)(iii)
  and (1A) as dotted gaps, justice.gov.uk shows "(iii) omitted" only.
* [QA part79-contents-r79-31] Table of contents: legislation.gov.uk lists
  the notification order rule as "Rule 79.30". S.I. 2009/2092 r 18(a) as made
  reads "Rule 79.31", as do the rule itself and justice.gov.uk.
* [QA part79-contents-r79-26-r79-29] Table of contents on justice.gov.uk:
  the r 79.26 entry still reads "Consideration of the Treasury’s
  application" (superseded by S.I. 2019/147), and the r 79.29 entry reads
  "Application by appropriate Minister’s for reconsideration of order,
  direction or judgment". The body headings there are correct.
* [QA b3-part79] r 79.1(2)(aa): legislation.gov.uk omits the opening
  quotation mark before "the 2010 Act"; r 79.29 heading "by appropriate
  Minister" (legislation.gov.uk) / "by the appropriate Minister"
  (justice.gov.uk); rr 79.12(4) and 79.29(3) begin with a lower-case "the
  appropriate Minister" on legislation.gov.uk; r 79.22(4A) ends without a
  full stop on justice.gov.uk.
* [QA b3-part79] Further differences of form: justice.gov.uk numbers the
  Sections I–V (legislation.gov.uk 1–5), lists "Omitted | Rule 79.4" in the
  contents, omits the opening quotation mark before "appropriate Minister" in
  r 79.1(2)(ac), has no semicolon at the end of r 79.1(2)(c)(ii) and omits
  the ")" after "Practice Directions 52A to 52E" in r 79.14B(2);
  legislation.gov.uk ends the Section 2 heading with a full stop. No other
  wording differences.

## Points in the official text (both sources)

* [QA r76-12-3-r79-14b-2] r 79.14B(2) reads "Rule 52.2 (parties to comply
  with Practice Directions 52A to 52E) apply": the subject is one rule and
  the verb is plural. rr 76.12(3) and 76.16(3) have the same words.
* [QA r79-14c-note] The note after r 79.14C(2) reads "(Practice Direction 52
  contains details about the filing and service of the appellant’s notice for
  statutory appeals.)". No practice direction is numbered 52; statutory
  appeals are the subject of Practice Direction 52D. See `DesignationNotice`.
* [QA r79-5-2-a] r 79.5(2)(a) disapplies "rule 8.1(3)". Since 1 October 2022
  the power that paragraph used to contain is r 8.1(4), and r 8.1(3) concerns
  County Court hearing centres. See `disappliedPart8`,
  `continuation_power_not_disapplied`.

* [QA r79-11-7] r 79.11(7) reads "the information sought is— (a) necessary
  …; and (b) may be provided …": the "is" does not fit (b). r 88.13(7) has
  "the information sought— (a) is necessary …; and (b) may be provided". See
  `FurtherInfoApplication.mayOrder`.
* [QA r79-22-4] r 79.22(4) reads "A party is entitled to adduce evidence and
  to cross-examine witnesses during any part of a hearing from which a party
  and that party’s legal representative are not excluded". rr 76.26(5) and
  80.22(5) tie the entitlement to the party's own exclusion ("from which he
  and his legal representative", "from which that party and that party’s
  legal representative"). See `Part79.mayAdduceEvidence` in `General.lean`.

## Rule table

| Rule | Subject | Status | File |
|---|---|---|---|
| r 79.1 | Scope; definitions (appropriate Minister, closed material, ...) | formalised (`Decision`, `appropriateMinister`, `ClosedCategory`) | Main |
| r 79.2 | Modified overriding objective | formalised (`ClosedMaterial.Step`, `governing`) | Main |
| r 79.3 | Scope of Section 2 | formalised (`Decision.settableAside`) | Main |
| r 79.4 | (omitted 24 December 2010) | omitted (revoked) | Main |
| r 79.5 | Part 8 applies; rules disapplied | formalised (`part8RuleApplies`) | Main |
| r 79.6 | Claim form contents and filing | formalised (`ClaimForm`) | Main |
| r 79.7 | Directions hearing 14–28 days after issue | formalised (`directionsHearingOk`) | Main |
| r 79.8 | Court serves claim form; notice of directions hearing | formalised (`courtServes`) | Main |
| r 79.9 | Acknowledgment of service on special advocate | formalised (`aosServedOnSA`) | Main |
| r 79.10 | Directions hearing: case management directions | structural (`DirectionTopic`) | Main |
| r 79.11 | Minister's response; further information | formalised (`Response`, `FurtherInfoApplication.mayOrder`) | Main |
| r 79.12 | Filing and service of evidence | formalised (`evidenceRecipients`) | Main |
| r 79.13 | Part 52 for Court of Appeal appeals | structural | Main |
| r 79.14 | Appellant's notice on special advocate | formalised (`AppealService`) | Main |
| r 79.14A | Scope of Section 3 (s 26 2010 Act appeals) | structural | Main |
| r 79.14B | Part 52 modified | structural | Main |
| r 79.14C | Appellant's notice contents | formalised (`DesignationNotice`) | Main |
| r 79.14D | Court of Appeal appeals; serve special advocate | formalised (`AppealService`) | Main |
| r 79.15 | Scope of Section 4 | structural | General |
| r 79.15A | Administrative Court | formalised (`forum`) | General |
| r 79.16 | Notification of hearing | formalised (`mustNotify`) | General |
| r 79.17 | Hearing required; exclusion with special advocate present | formalised (`mustBeHeard`, `ClosedHearing`) | General |
| r 79.18 | Notice to the Attorney General | formalised (`AGTrigger`, `ClosedMaterial.AGNoticeFacts.mustNotifyAG`, `mayRequestAppointment`) | General |
| r 79.19 | Functions of special advocate | formalised (`ClosedMaterial.SAFunction.fourLimbList`) | General |
| r 79.20 | Special advocate communications | formalised (`SACommunication.permitted`, `ClosedMaterial.PartyToSA`) | General |
| r 79.21 | Consideration of Minister's objection | formalised (`ClosedMaterial.IssueFacts`, `ClosedMaterial.nonChallengeNoticeInTime`, `scheduleInTime`, `mayAttendObjectionHearing`) | General |
| r 79.22 | Evidence rules modified | formalised (`ClosedMaterial.generalPartApplies`, `WitnessEvidenceForm`, `mayAdduceEvidence`) | General |
| r 79.23 | Search, filing and service of material; continuing duty | formalised (`DisclosableItem.mustServe`, `SearchFactor`, `ClosedMaterial.dutyContinues`) | General |
| r 79.24 | Redacted material | formalised (`Redaction`) | General |
| r 79.25 | Application to withhold closed material | formalised (`ClosedState`, `ClosedMaterial.ClosedFiling`, `Redaction`, `ClosedMaterial.mayAmendClosed`) | General |
| r 79.26 | Consideration of the Minister's application | formalised (`ClosedMaterial.IssueFacts`, `ClosedMaterial.nonChallengeNoticeInTime`, `scheduleInTime`, `permissionToWithhold`, `ClosedMaterial.SummaryDirection`, `availableConsequence`) | General |
| r 79.27 | Failure to comply with directions | formalised (`ClosedMaterial.NonCompliance`) | General |
| r 79.28 | Judgments; special advocate's application to amend | formalised (`ClosedMaterial.Judgment`, `mayApplyToAmend`) | General |
| r 79.29 | Reconsideration on the Minister's application | formalised (`ClosedMaterial.reconsiderationInTime`, `ClosedMaterial.courtMayServeParty`, `ReconsiderationService`) | General |
| r 79.30 | rr 5.4, 5.4B, 5.4C disapplied | formalised (`ClosedMaterial.part5RuleApplies`) | General |
| r 79.31 | Notification orders: Part 8; 14-day notice | formalised (`notificationNoticeInTime`) | Main |

Counts (36 rules): formalised 30, structural 5 (rr 79.10, 79.13, 79.14A,
79.14B, 79.15), partial 0, omitted 1 (r 79.4).
-/

namespace CPR
namespace Part79

open Date Part02

/-! ## Section 1: r 79.1, scope and interpretation -/

/-- The Acts under which decisions are challenged. -/
inductive Act
  /-- Counter-Terrorism Act 2008. -/
  | cta2008
  /-- Terrorist Asset-Freezing etc. Act 2010. -/
  | tafa2010
  /-- Sanctions and Anti-Money Laundering Act 2018. -/
  | samla2018
  deriving DecidableEq, Repr

/-- The decision-makers whose decisions may be challenged. -/
inductive Minister
  | secretaryOfState
  | treasury
  deriving DecidableEq, Repr

/-- A decision challenged under Section 2. -/
structure Decision where
  act : Act
  madeBy : Minister
  deriving DecidableEq, Repr

/-- r 79.1(2)(ac): the appropriate Minister is the maker of the decision
challenged (the Secretary of State or the Treasury). -/
def appropriateMinister (d : Decision) : Minister := d.madeBy

/-- r 79.1(2)(b), (ba): a financial restrictions decision (2008 Act s 63(1)
or 2010 Act s 27) or a sanctions decision (2018 Act s 38). -/
def Decision.isFinancialRestrictions (d : Decision) : Bool :=
  d.act == .cta2008 || d.act == .tafa2010

def Decision.isSanctions (d : Decision) : Bool := d.act == .samla2018

/-- r 79.3: Section 2 applies to an application to set aside either kind. -/
def Decision.settableAside (d : Decision) : Bool := d.isFinancialRestrictions || d.isSanctions

theorem every_decision_settable (d : Decision) : d.settableAside = true := by
  cases d with
  | mk a m => cases a <;> rfl

/-- r 79.1(2)(d)(i)–(iii): the three categories of material that, if the
Minister objects to disclosing them to another party and its legal
representative, are closed material. -/
inductive ClosedCategory
  /-- (i) material, evidence or submissions the Minister wishes to rely on. -/
  | reliedOn
  /-- (ii) material adverse to the Minister's case or supporting another
  party's case. -/
  | adverseOrSupportive
  /-- (iii) information required by an order under r 79.11(7). -/
  | furtherInformation
  deriving DecidableEq, Repr

/-- An item of material in Part 79 proceedings. -/
structure Material where
  /-- Its category, if it falls within r 79.1(2)(d)(i)–(iii). -/
  category : Option ClosedCategory
  /-- The appropriate Minister objects to disclosing it to the other party
  and that party's legal representative. -/
  ministerObjects : Bool
  /-- Whether disclosure would be contrary to the public interest. -/
  contraryToPublicInterest : Bool
  /-- r 79.26(7)(b)(i): whether it might adversely affect the Minister's case
  or support the specially represented party's case. -/
  helpsOtherSide : Bool
  deriving DecidableEq, Repr

/-- r 79.1(2)(d): closed material. -/
def Material.isClosed (m : Material) : Bool := m.category.isSome && m.ministerObjects

/-- Objection alone does not make material closed: it must be in one of the
three categories. -/
theorem closed_needs_category (m : Material) (h : m.category = none) : m.isClosed = false := by
  simp [Material.isClosed, h]

/-- r 79.1(2)(e): a "legal representative" of a party other than the Minister
does not include a special advocate. -/
def isLegalRepresentative (isSpecialAdvocate : Bool) : Bool := !isSpecialAdvocate

/-! ## r 79.2: modification to the overriding objective

r 79.2(1)–(3) are modelled by `ClosedMaterial.Step`,
`ClosedMaterial.Step.compatible`, `ClosedMaterial.Step.dutiesMet` and
`ClosedMaterial.qualifiedObjectiveMet` (shared with rr 76.2, 80.2 and 88.2).
r 79.2 says "will ensure" and "will satisfy itself" where the others say
"must", and r 79.2(3) begins "Without prejudice to paragraph (2)" where the
others say "Subject to paragraph (2)"; `ClosedMaterial.Step.dutiesMet`
records the modelling choice that reads both as leaving the non-disclosure
duty paramount (`ClosedMaterial.properDetermination_subordinate`). -/

/-- In Part 79 proceedings the qualified objective governs every court
function (same modelling choice as `Part76.governing`: r 79.2(1) says
"read and given effect"). -/
def governing (_ : Part01.CourtFunction) : Part01.GoverningObjective := .subjectTo "79.2"

theorem governing_agrees_part01 :
    governing (.interpretingRule 79) = Part01.governingObjective (.interpretingRule 79) := by
  decide

/-- Part 8 rules (interpreted under the ordinary objective by Part 1 alone)
are read under r 79.2 when applied in Part 79 proceedings. -/
theorem part8_read_under_79_2 :
    Part01.governingObjective (.interpretingRule 8) = .standard ∧
      governing (.interpretingRule 8) = .subjectTo "79.2" := by decide

/-! ## Section 2: applications to set aside (rr 79.3–79.14) -/

/-- r 79.5(2): the Part 8 rules that do not apply.

[QA r79-5-2-a] Sub-paragraph (a) reads "rule 8.1(3);". Until 30 September
2022, r 8.1(3) was the power to "order the claim to continue as if the
claimant had not used the Part 8 procedure". Rule 8.1 was substituted on
1 October 2022 by S.I. 2022/783 r 9(1): that power is r 8.1(4), and r 8.1(3)
says at which County Court hearing centre a Part 8 claim may be made. Rule
79.5(2)(a) was not amended. Modelling choice: the list is modelled as
written, so r 8.1(4) is not in it (`continuation_power_not_disapplied`). -/
def disappliedPart8 : List String := ["8.1(3)", "8.2A", "8.4", "8.5", "8.6", "8.8"]

def part8RuleApplies (rule : String) : Bool := !(disappliedPart8.contains rule)

/-- [QA r79-5-2-a] As r 79.5(2) is written, r 8.1(3) (County Court hearing
centres) is disapplied and r 8.1(4) (the power to order the claim to continue
as if the Part 8 procedure had not been used) is not. -/
theorem continuation_power_not_disapplied :
    part8RuleApplies "8.1(3)" = false ∧ part8RuleApplies "8.1(4)" = true := by
  decide

/-- r 79.5(2)(c): r 8.4 does not apply, so failing to acknowledge service
does not by itself restrict the Minister's participation. -/
theorem r8_4_disapplied : part8RuleApplies "8.4" = false := rfl

/-- r 79.6: the claim form. -/
structure ClaimForm where
  /-- (2)(a) details of the decision. -/
  decisionDetails : Bool
  /-- (2)(b) how the claimant is affected. -/
  howAffected : Bool
  /-- (2)(c) grounds. -/
  grounds : Bool
  /-- (3)(a)(i) copy of the written notice of the decision ... -/
  copyOfNotice : Bool
  /-- ... or (ii), where relevant, any Sch 7 2008 Act direction, order or
  licence, or ATCSA 2001 Part 2 freezing order. -/
  copyOfScheduleSevenOrFreezing : Bool
  /-- (3)(b) evidence relied on at that stage. -/
  evidence : Bool
  deriving DecidableEq, Repr

abbrev ClaimForm.complete (c : ClaimForm) : Prop :=
  c.decisionDetails = true ∧ c.howAffected = true ∧ c.grounds = true ∧
    (c.copyOfNotice = true ∨ c.copyOfScheduleSevenOrFreezing = true) ∧ c.evidence = true

/-- r 79.7(2): unless the court directs otherwise, the directions hearing is
"not less than 14 days but not more than 28 days after the date of issue".

Modelling choice: following r 2.8(3) and `Part02.atLeastDaysAfter`, "not less
than 14 days after" is 14 clear days, so the earliest date is the 15th day
after issue; "not more than 28 days after" allows the 28th day. -/
abbrev directionsHearingOk (cal : Calendar) (otherwiseDirected : Bool) (issued d : Date) : Prop :=
  otherwiseDirected = true ∨
    (atLeastDaysAfter cal 14 issued d ∧ withinDaysAfter cal 28 issued d)

theorem directionsHearingOk_iff (cal : Calendar) (issued d : Date) :
    directionsHearingOk cal false issued d ↔
      issued.num + 15 ≤ d.num ∧ d.num ≤ issued.num + 28 := by
  simp only [directionsHearingOk, atLeastDaysAfter_long cal (by decide : 5 < 14),
    withinDaysAfter_long cal (by decide : 5 < 28)]
  constructor
  · rintro (h | h)
    · cases h
    · omega
  · intro h
    exact Or.inr (by omega)

/-- Those who may receive documents in Part 79 proceedings. -/
inductive Person
  | court
  | minister
  | claimant
  | claimantLawyer
  /-- Another party (e.g. a further claimant). -/
  | otherParty
  | specialAdvocate
  | attorneyGeneral
  | other
  deriving DecidableEq, Repr

/-- r 79.8: the court serves the claim form and r 79.6(3) documents on the
Minister and any special advocate. -/
def courtServes (saAppointed : Bool) : Person → Bool
  | .minister => true
  | .specialAdvocate => saAppointed
  | _ => false

/-- r 79.9: the Minister serves a copy of the acknowledgment of service on
any appointed special advocate. -/
def aosServedOnSA (saAppointed : Bool) : Bool := saAppointed

/-- r 79.10: the topics on which directions may be given ("in particular"). -/
inductive DirectionTopic
  | furtherHearing
  | furtherHearingDate
  | timetable
  deriving DecidableEq, Repr

/-- r 79.11(1)–(4): the Minister's response when opposing. r 79.11(8)
imposes the same duty to apply under r 79.25 where the Minister objects to
serving the further information sought under paragraph (5); it has no
separate field. -/
structure Response where
  intendsToOppose : Bool
  /-- (1)(a)–(b): grounds and relevant evidence filed. -/
  groundsAndEvidenceFiled : Bool
  /-- (2)–(3): the Minister objects to disclosing them to the claimant. -/
  objects : Bool
  /-- (2): grounds and evidence served on the claimant with the filing. -/
  servedOnClaimant : Bool
  /-- (3): application made under r 79.25. -/
  r79_25Application : Bool
  /-- (4): served on the special advocate (if appointed). -/
  servedOnSA : Bool
  deriving DecidableEq, Repr

abbrev Response.compliant (r : Response) (saAppointed : Bool) : Prop :=
  r.intendsToOppose = true →
    r.groundsAndEvidenceFiled = true ∧
      (r.objects = false → r.servedOnClaimant = true) ∧
      (r.objects = true → r.r79_25Application = true) ∧
      (saAppointed = true → r.servedOnSA = true)

/-- The special advocate always gets the Minister's grounds and evidence,
whether or not the Minister objects to the claimant seeing them. -/
theorem sa_gets_grounds (r : Response) (h : r.compliant true) (ho : r.intendsToOppose = true) :
    r.servedOnSA = true :=
  (h ho).2.2.2 rfl

/-- r 79.11(5)–(7): an application for further information about the
Minister's grounds. -/
structure FurtherInfoApplication where
  /-- (5): by the claimant or a special advocate. -/
  byClaimantOrSA : Bool
  /-- (6)(a) what information is sought. -/
  statesInformation : Bool
  /-- (6)(b) why it is necessary for the determination. -/
  statesNecessity : Bool
  /-- (7)(a) the court considers it necessary for the determination. -/
  necessary : Bool
  /-- (7)(b) it may be provided without disproportionate cost, time or
  effort. -/
  proportionate : Bool
  deriving DecidableEq, Repr

/-- r 79.11(7): when the court may order further information.

[QA r79-11-7] The lead-in reads "where it considers that the information
sought is—", which fits (a) ("necessary for the determination …") but not
(b) ("may be provided without disproportionate cost, time or effort"). The
slip does not affect the conditions: both (a) and (b) must be met. -/
abbrev FurtherInfoApplication.mayOrder (a : FurtherInfoApplication) : Prop :=
  a.byClaimantOrSA = true ∧ a.statesInformation = true ∧ a.statesNecessity = true ∧
    a.necessary = true ∧ a.proportionate = true

/-- Necessity alone is not enough: the court may not order information that
cannot be provided without disproportionate cost, time or effort. -/
theorem disproportionate_refused (a : FurtherInfoApplication) (h : a.proportionate = false) :
    ¬ a.mayOrder := by
  rintro ⟨-, -, -, -, h'⟩
  rw [h] at h'
  cases h'

/-- r 79.12: who receives evidence. The claimant's evidence goes to the
Minister and any special advocate ((1)); the Minister's further evidence to
the claimant and any special advocate ((2)), subject to r 79.25 ((3));
closed material only to the special advocate ((4)). -/
def evidenceRecipients (fromMinister closed : Bool) : List Person :=
  if fromMinister then
    if closed then [.specialAdvocate] else [.claimant, .specialAdvocate]
  else [.minister, .specialAdvocate]

theorem closed_evidence_only_sa (p : Person) (h : p ∈ evidenceRecipients true true) :
    p = .specialAdvocate := by
  simpa [evidenceRecipients] using h

/-- rr 79.14 and 79.14D(2): the appellant serves a copy of the appellant's
notice on any special advocate. -/
structure AppealService where
  saExists : Bool
  servedOnSA : Bool
  deriving DecidableEq, Repr

abbrev AppealService.compliant (a : AppealService) : Prop :=
  a.saExists = true → a.servedOnSA = true

/-! ## Section 3: designation appeals (rr 79.14A–79.14D) -/

/-- r 79.14C: the appellant's notice on an appeal under s 26 of the 2010
Act.

[QA r79-14c-note] The note after r 79.14C(2) refers to "Practice Direction
52" for the filing and service of the appellant's notice "for statutory
appeals". Part 52 is supplemented by Practice Directions 52A to 52E, which
r 79.14B(2) itself names; statutory appeals are in Practice Direction 52D.
The note does not affect what the notice must contain. -/
structure DesignationNotice where
  /-- (1)(a) details of the interim or final designation. -/
  designationDetails : Bool
  /-- (1)(b) how the appellant is affected. -/
  howAffected : Bool
  /-- (1)(c) grounds. -/
  grounds : Bool
  /-- (2)(a) copy of the written notice of the designation. -/
  copyOfNotice : Bool
  /-- (2)(b) evidence in support of the appeal. -/
  evidence : Bool
  deriving DecidableEq, Repr

abbrev DesignationNotice.complete (n : DesignationNotice) : Prop :=
  n.designationDetails = true ∧ n.howAffected = true ∧ n.grounds = true ∧
    n.copyOfNotice = true ∧ n.evidence = true

/-! ## Section 5: notification orders (r 79.31) -/

/-- r 79.31(1): a notification order application (Sch 4 to the 2008 Act) is
made under Part 8. r 79.31(2): a defendant who wishes to serve a notice
under para 2(4) of Sch 4 files and serves it with an acknowledgment of
service "not more than 14 days after service of the claim form". -/
abbrev notificationNoticeInTime (cal : Calendar) (claimFormServed d : Date) : Prop :=
  withinDaysAfter cal 14 claimFormServed d

/-- The r 79.31(2) deadline is exactly the Part 8 acknowledgment deadline
(r 8.3(1)(a)), because the notice is filed and served with the
acknowledgment. -/
theorem notification_matches_part8 (cal : Calendar) (s d : Date) :
    notificationNoticeInTime cal s d ↔ Part08.aosInTime cal s d := Iff.rfl

theorem notification_deadline (cal : Calendar) (s d : Date) :
    notificationNoticeInTime cal s d ↔ s.num ≤ d.num ∧ d.num ≤ (Part08.aosDeadline s).num :=
  Part08.aosInTime_iff cal s d

/-! ## Examples -/

section Examples

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- r 79.7(2): claim form issued Monday 2 November 2026: the directions
hearing may be fixed from Tuesday 17 November to Monday 30 November. -/
example : ¬ directionsHearingOk ew false (ymd 2026 11 2) (ymd 2026 11 16) := by decide
example : directionsHearingOk ew false (ymd 2026 11 2) (ymd 2026 11 17) := by decide
example : directionsHearingOk ew false (ymd 2026 11 2) (ymd 2026 11 30) := by decide
example : ¬ directionsHearingOk ew false (ymd 2026 11 2) (ymd 2026 12 1) := by decide

/-- r 79.31(2): claim form served 1 December 2026; the notice and
acknowledgment are due by 15 December. -/
example : notificationNoticeInTime ew (ymd 2026 12 1) (ymd 2026 12 15) := by decide
example : ¬ notificationNoticeInTime ew (ymd 2026 12 1) (ymd 2026 12 16) := by decide

end Examples

end Part79
end CPR
