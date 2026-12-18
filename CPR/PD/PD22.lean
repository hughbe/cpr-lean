import CPR.Part22.Main
import CPR.Basic.Date

/-!
# Practice Direction 22: Statements of truth

Supplements CPR Part 22.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part22/pd_part22>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para     | Subject                                                     | Status |
|----------|-------------------------------------------------------------|--------|
| 1.1      | Further documents to be verified                             | formalised (linked to r 22.1(1)) |
| 1.2      | Jurat: no statement of truth in addition                     | formalised |
| 2.1–2.3  | Forms of words                                               | formalised |
| 2.4      | Certificate where the person cannot read or sign             | formalised (linked to r 22.1(9)) |
| 2.5–2.7  | Separate document; language; date                            | formalised |
| 3.1–3.2  | Companies and corporations: senior position                  | formalised |
| 3.3      | Partnerships                                                 | formalised |
| 3.4–3.5  | Insurers and the Motor Insurers' Bureau                      | formalised |
| 3.6–3.9  | Legal representatives                                        | formalised (linked to r 22.1(6)) |
| 3.10     | Managers; employed and in-house representatives; agents       | formalised |

Counts: 10 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The rules cited (rr 2.3(1), 22.1(3), 22.1(9), 22.2(1), 32.14, 55.3(2),
55.32(2), 56.2(2), 72.3, 72.7, 73.3; Part 21; PD 6A para 6.2; PD 35) are
current on legislation.gov.uk to 14 December 2026, and the references to
them are correct. Points in the text:

* [QA pd22-para1-1] Para 1.1(1) lists "an application notice for – (a) a
  third party debt order ...; (b) a hardship payment order ...; or (c) a
  charging order ...; (d) a certificate of reasons for bringing a claim for
  possession or a landlord and tenant claim in the High Court". A certificate
  of reasons is not an application notice, so item (d) belongs at the level
  of (1)–(4); the "or" after (b) ends the list of application notices at (c).
  `Further.certificateOfReasons` models it as a separate document.
* [QA pd22-para3-5] Para 3.5(1) reads "the capacity in which they signs".
-/

namespace CPR
namespace PD22

open Date Part22

/-! ## Para 1: documents to be verified -/

/-- Para 1.1: documents that must be verified in addition to those named in a
rule or practice direction.

Modelling choice: [QA pd22-para1-1] item (1)(d), the certificate of reasons,
is a separate document, not a kind of application notice. -/
inductive Further
  /-- (1)(a) application notice for a third party debt order (r 72.3). -/
  | thirdPartyDebtOrder
  /-- (1)(b) application notice for a hardship payment order (r 72.7). -/
  | hardshipPaymentOrder
  /-- (1)(c) application notice for a charging order (r 73.3). -/
  | chargingOrder
  /-- (1)(d) certificate of reasons for a High Court possession or landlord
  and tenant claim (rr 55.3(2), 55.32(2), 56.2(2)). -/
  | certificateOfReasons
  /-- (2) notice of objections to an account, unless verified by affidavit
  or witness statement. -/
  | objectionsToAccount
  /-- (3) schedule or counter-schedule of expenses and losses in a personal
  injury claim, and amendments to it. -/
  | piSchedule
  /-- (4) an expert's report (in the form in PD 35). -/
  | expertReport
  deriving DecidableEq, Repr

/-- The Part 22 kind of each document. -/
def Further.kind : Further → DocKind
  | .thirdPartyDebtOrder | .hardshipPaymentOrder | .chargingOrder => .applicationNotice
  | .objectionsToAccount => .noticeOfObjectionsToAccount
  | _ => .other

/-- Para 1.1 is a practice direction requiring verification, so under
r 22.1(1) as modelled each document must be verified. -/
def Further.toDocument (f : Further) : Document := ⟨f.kind, false, true⟩

theorem further_verified (f : Further) : f.toDocument.mustBeVerified = true := by
  cases f <;> rfl

/-- Without para 1.1, an application notice for a charging order not relied on
as evidence would need no statement of truth under r 22.1(3). -/
theorem chargingOrder_needs_pd :
    Document.mustBeVerified ⟨.applicationNotice, false, false⟩ = false ∧
      Further.chargingOrder.toDocument.mustBeVerified = true := by decide

/-- Para 1.1(2): verification by affidavit or witness statement instead. -/
def objectionsNeedStatement (verifiedByAffidavitOrStatement : Bool) : Bool :=
  !verifiedByAffidavitOrStatement

/-- Para 1.2: where the form has a jurat for verification by affidavit, a
statement of truth is not needed in addition. -/
def statementNeeded (requiredOtherwise formHasJurat : Bool) : Bool :=
  requiredOtherwise && !formHasJurat

/-! ## Para 2: forms of words -/

/-- The documents for which para 2 gives a form. -/
inductive FormKind
  /-- 2.1: statement of case, application notice, certificate of reasons or
  notice of objections. -/
  | general
  /-- 2.2: witness statement. -/
  | witnessStatement
  /-- 2.3: costs budget. -/
  | costsBudget
  deriving DecidableEq, Repr

/-- The elements of a statement of truth. -/
structure Wording where
  /-- A statement of belief that the facts stated are true. -/
  belief : Bool
  /-- A statement of understanding that contempt proceedings may be brought
  for a false statement without an honest belief in its truth. -/
  contemptWarning : Bool
  /-- 2.3: the costs budget statement (fair and accurate; reasonable and
  proportionate). -/
  budgetStatement : Bool
  deriving DecidableEq, Repr

/-- Paras 2.1–2.3: the elements each form requires. -/
def Wording.ok : FormKind → Wording → Bool
  | .general, w => w.belief && w.contemptWarning
  | .witnessStatement, w => w.belief && w.contemptWarning
  | .costsBudget, w => w.budgetStatement

/-- The costs budget form has no contempt warning. -/
example : Wording.ok .costsBudget ⟨false, false, true⟩ = true := rfl

/-- A statement of belief without the contempt warning is not in the
para 2.1 form. -/
theorem warning_required (b s : Bool) : Wording.ok .general ⟨b, false, s⟩ = false := by
  cases b <;> rfl

/-- Para 2.4: the certificate of the authorised person where the person
cannot read or sign. Its contents are those of r 22.1(9)(b). -/
def certificateFromPD (present authorised : Bool) : AuthorisedPersonCertificate :=
  ⟨present, authorised, present, present, present, present, present⟩

/-- A certificate in the para 2.4 form, by an authorised person, meets
r 22.1(9). -/
theorem pd_certificate_meets_rule (u : Bool) :
    certificateRequirementMet u (certificateFromPD true true) = true := by
  cases u <;> rfl

/-- Para 2.5: a statement of truth in a separate document. -/
structure SeparateStatement where
  /-- Headed with the title of the proceedings and the claim number. -/
  heading : Bool
  /-- The document is identified in the form para 2.5(1)–(5) gives. -/
  identifiesDocument : Bool
  deriving DecidableEq, Repr

/-- Para 2.5 supplies the detail of r 22.1(7): a separate statement in the para 2.5 form
identifies the document. -/
def SeparateStatement.toRule (s : SeparateStatement) : StatementOfTruth :=
  ⟨false, s.heading && s.identifiesDocument, false, false⟩

theorem separate_valid (s : SeparateStatement) (h1 : s.heading = true)
    (h2 : s.identifiesDocument = true) (soc : Bool) : s.toRule.formValid soc = true := by
  simp [SeparateStatement.toRule, StatementOfTruth.formValid, h1, h2]

/-- Paras 2.2 and 2.6: the statement of truth in a witness statement is in
the witness's own language, and that of the statement. -/
def languageOk (statementLanguage witnessLanguage truthLanguage : String) : Bool :=
  truthLanguage == witnessLanguage && truthLanguage == statementLanguage

/-- Para 2.7: the statement of truth is dated with the date it was signed. -/
def dateOk (signed dated : Date) : Bool := signed == dated

/-! ## Para 3: who may sign -/

/-- Para 3.2: the two kinds of body. -/
inductive Body
  | registered
  | unregisteredCorporation
  deriving DecidableEq, Repr

/-- The signatory's role. -/
inductive Role
  | director | treasurer | secretary | chiefExecutive | manager | otherOfficer
  | mayor | chair | president | townClerk | similarOfficer
  /-- 3.3(1): a partner. -/
  | partner
  /-- 3.3(2): a person controlling or managing the partnership business. -/
  | partnershipManager
  /-- 3.6: the party's legal representative (r 2.3(1)), including an
  in-house lawyer and a solicitor's employee (3.10(2)–(3)). -/
  | legalRepresentative
  /-- 3.10(2): an employee of the party managed by a legal representative but
  not one. -/
  | employeeManagedByLawyer
  /-- 3.10(4): an agent managing property or investments for the party. -/
  | propertyAgent
  /-- 3.4: an insurer or the Motor Insurers' Bureau with a financial
  interest. -/
  | insurer
  | other
  deriving DecidableEq, Repr

/-- Para 3.2: a person holding a senior position. -/
def seniorPosition : Body → Role → Bool
  | _, .director | _, .treasurer | _, .secretary | _, .chiefExecutive
  | _, .manager | _, .otherOfficer => true
  | .unregisteredCorporation, .mayor | .unregisteredCorporation, .chair
  | .unregisteredCorporation, .president | .unregisteredCorporation, .townClerk
  | .unregisteredCorporation, .similarOfficer => true
  | _, _ => false

/-- The party on whose behalf the document is verified. -/
inductive Party
  | individual
  | corporate (b : Body)
  | partnership
  deriving DecidableEq, Repr

/-- Paras 3.1–3.10: may a person in role `r` sign the statement of truth in a
statement of case for party `p`?

Modelling choice: para 3.10(1) (a manager should have personal knowledge of
the content or manage those who do) is a condition on `manager`, given as
`managerKnows`. -/
def maySign (p : Party) (r : Role) (managerKnows : Bool) : Bool :=
  match r with
  | .legalRepresentative => true
  | .insurer => true
  | .employeeManagedByLawyer | .propertyAgent | .other => false
  | _ =>
    match p with
    | .corporate b => seniorPosition b r && (r != .manager || managerKnows)
    | .partnership => r == .partner || r == .partnershipManager
    | .individual => false

/-- Para 3.6 agrees with r 22.1(6)(a)(ii): a legal representative may sign a
statement of case. -/
theorem legal_rep_agrees (p : Party) (k : Bool) :
    maySign p .legalRepresentative k = true ∧
      Part22.maySign .statementOfCase .legalRepresentative = .permitted := ⟨rfl, rfl⟩

/-- Para 3.10(4): a managing agent can never sign. -/
theorem agent_never (p : Party) (k : Bool) : maySign p .propertyAgent k = false := rfl

/-- Para 3.10(2): an employee who is not a legal representative may not sign,
even if managed by one. -/
theorem managed_employee_never (p : Party) (k : Bool) :
    maySign p .employeeManagedByLawyer k = false := rfl

/-- Para 3.2: a mayor may sign for a corporation that is not a registered
company, but not for a registered company. -/
example : maySign (.corporate .unregisteredCorporation) .mayor false = true ∧
    maySign (.corporate .registered) .mayor false = false := by decide

/-- Para 3.10(1): a manager without knowledge of the content, who does not
manage those who have it, may not sign. -/
example : maySign (.corporate .registered) .manager false = false := rfl

/-- Paras 3.1, 3.5, 3.6 and 3.8–3.9: what the signatory adds. -/
structure SignatureBlock where
  /-- 3.1: an officer states the office or position held. -/
  statesPosition : Bool
  /-- 3.5(1), 3.6: a lead insurer's signatory or legal representative states
  the capacity in which they sign (3.6: and the firm, where appropriate).

  [QA pd22-para3-5] Para 3.5(1) reads "the capacity in which they signs". -/
  statesCapacity : Bool
  /-- 3.8: the full name is printed beneath the signature. -/
  printedName : Bool
  /-- 3.9: a legal representative signs in their own name, not the firm's. -/
  ownName : Bool
  deriving DecidableEq, Repr

/-- Para 3.7: a legal representative's signature is taken as their statement
of three things. -/
structure RepresentativeStatement where
  /-- (1) the client authorised them to sign. -/
  authorised : Bool
  /-- (2) they explained that signing confirms the client's belief. -/
  explained : Bool
  /-- (3) they informed the client of the consequences (r 32.14). -/
  informedOfConsequences : Bool
  deriving DecidableEq, Repr

/-- Para 3.7: the signature is taken as stating all three. -/
def impliedBySignature : RepresentativeStatement := ⟨true, true, true⟩

/-- Para 3.6: the statement signed by a legal representative refers to the
client's belief, as r 22.1(4)–(5) provides. -/
theorem representative_states_client_belief :
    believer .statementOfCase false = .maker := rfl

end PD22
end CPR
