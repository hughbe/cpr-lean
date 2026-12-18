/-!
# CPR Part 22: Statements of Truth

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/22>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part22>,
page "Updated: Sunday, 1 October 2023".

| Rule | Subject                                              | Status |
|------|------------------------------------------------------|--------|
| 22.1 | Documents to be verified; whose belief; who signs; separate statements; persons unable to read or sign | formalised |
| 22.2 | Failure to verify a statement of case                | formalised |
| 22.3 | Failure to verify a witness statement                | formalised |
| 22.4 | Power to require a document to be verified           | formalised |

Counts: 4 formalised, 0 partial, 0 structural, 0 omitted.

Practice Direction 22 (form of words, who signs for companies, etc.) is
modelled in `CPR/PD/PD22.lean`. Whether a party has a litigation friend (Part 21)
is a `Bool` input to `believer`.

## Source check

The definitive text is
<https://www.legislation.gov.uk/uksi/1998/3132/part/22> (up to date with all
changes in force on or before 14 December 2026; latest amendment shown
1 October 2023, S.I. 2023/788). The only outstanding changes listed are the
insertion of rr 77.1A(c) and 77.2A by S.I. 2026/97, which do not touch
Part 22. **No differences of substance** from the justice.gov.uk text. The
one verbal difference [QA r22-4-1] is in r 22.4(1): legislation.gov.uk reads
"order a person who has failed to verify a document in accordance with rule
22.1 to do so" where justice.gov.uk reads "order a person who has failed to
do so in accordance with rule 22.1 to verify the document"; the meaning is
the same. "do so" was substituted by S.I. 2023/788 r 13(4)(a) (1 October
2023), so the justice.gov.uk word order never was the law. Otherwise only
layout and footnote numbers differ [QA b3-part22].
-/

namespace CPR
namespace Part22

/-! ## r 22.1: which documents must be verified -/

/-- Kinds of document relevant to Part 22. -/
inductive DocKind
  /-- A statement of case (claim form, particulars, defence, Part 20 claim,
  reply). -/
  | statementOfCase
  | witnessStatement
  /-- An acknowledgment of service in a Part 8 claim. -/
  | part8Acknowledgment
  /-- Any other acknowledgment of service. -/
  | otherAcknowledgment
  | certificateOfService
  /-- A contempt application under Part 81. -/
  | contemptApplication
  /-- An application notice (Part 23). -/
  | applicationNotice
  /-- A notice of objections to an account being taken by the court. -/
  | noticeOfObjectionsToAccount
  | other
  deriving DecidableEq, Repr

/-- The facts about a document relevant to r 22.1. -/
structure Document where
  kind : DocKind
  /-- r 22.1(3): the applicant wishes to rely on matters in an application
  notice as evidence. -/
  reliedOnAsEvidence : Bool
  /-- r 22.1(1)(f): another rule or practice direction requires
  verification. -/
  otherRuleRequires : Bool
  deriving Repr

/-- r 22.1(1), (3): must the document be verified by a statement of truth? -/
def Document.mustBeVerified (d : Document) : Bool :=
  match d.kind with
  | .statementOfCase | .witnessStatement | .part8Acknowledgment
  | .certificateOfService | .contemptApplication => true
  | .applicationNotice => d.reliedOnAsEvidence || d.otherRuleRequires
  | _ => d.otherRuleRequires

/-- r 22.1(1)(a)–(b): every statement of case and every witness statement
must be verified. -/
theorem statementOfCase_must_be_verified (d : Document) (h : d.kind = .statementOfCase) :
    d.mustBeVerified = true := by
  simp [Document.mustBeVerified, h]

theorem witnessStatement_must_be_verified (d : Document) (h : d.kind = .witnessStatement) :
    d.mustBeVerified = true := by
  simp [Document.mustBeVerified, h]

/-- r 22.1(3): an application notice need be verified only if the applicant
relies on it as evidence (or another rule so requires). -/
theorem applicationNotice_verified_only_if_evidence (d : Document)
    (h : d.kind = .applicationNotice) (he : d.reliedOnAsEvidence = false)
    (ho : d.otherRuleRequires = false) : d.mustBeVerified = false := by
  simp [Document.mustBeVerified, h, he, ho]

/-- An ordinary (non-Part 8) acknowledgment of service needs no statement of
truth under r 22.1(1) unless some other rule requires one. -/
theorem otherAcknowledgment_not_required (d : Document)
    (h : d.kind = .otherAcknowledgment) (ho : d.otherRuleRequires = false) :
    d.mustBeVerified = false := by
  simp [Document.mustBeVerified, h, ho]

/-- r 22.1(2): amendments to a statement of case must be verified unless the
court orders otherwise. -/
def amendmentsMustBeVerified (courtOrdersOtherwise : Bool) : Bool := !courtOrdersOtherwise

/-! ## r 22.1(4)–(5): whose belief -/

/-- Whose belief the statement of truth expresses. -/
inductive Believer
  | maker
  | litigationFriend
  deriving DecidableEq, Repr

/-- r 22.1(4)–(5): the statement of truth is a statement of the maker's
belief, except that where the party has a litigation friend, the statement
of truth in a statement of case or application notice is the litigation
friend's. -/
def believer (k : DocKind) (partyHasLitigationFriend : Bool) : Believer :=
  if partyHasLitigationFriend && (k == .statementOfCase || k == .applicationNotice)
  then .litigationFriend else .maker

theorem litigationFriend_believes_statementOfCase :
    believer .statementOfCase true = .litigationFriend := rfl

/-- A witness statement is always the maker's own belief, litigation friend
or not. -/
theorem witness_belief_own (lf : Bool) : believer .witnessStatement lf = .maker := by
  cases lf <;> rfl

/-! ## r 22.1(6): who signs -/

/-- Possible signatories. -/
inductive Signer
  | party
  | litigationFriend
  /-- The legal representative, on behalf of the party or litigation friend. -/
  | legalRepresentative
  /-- The maker of a witness statement. -/
  | maker
  | other
  deriving DecidableEq, Repr

/-- The answer r 22.1(6) gives about a signatory. -/
inductive SignVerdict
  | permitted
  | notPermitted
  /-- r 22.1(6) says nothing about this kind of document (the practice
  direction governs). -/
  | notRegulated
  deriving DecidableEq, Repr

/-- r 22.1(6): who may sign the statement of truth.

Modelling choice: "an application" in r 22.1(6)(a) is read as covering an
application notice and a Part 81 contempt application. Modelling choice:
r 22.1(6)(a)(i) is read literally, so "the party" may sign even if they have
a litigation friend (though by r 22.1(5) the belief stated is then the
litigation friend's). -/
def maySign (k : DocKind) (s : Signer) : SignVerdict :=
  match k with
  | .statementOfCase | .noticeOfObjectionsToAccount | .applicationNotice
  | .contemptApplication =>
    match s with
    | .party | .litigationFriend | .legalRepresentative => .permitted
    | _ => .notPermitted
  | .witnessStatement =>
    match s with
    | .maker => .permitted
    | _ => .notPermitted
  | _ => .notRegulated

/-- r 22.1(6)(b): only the maker may sign the statement of truth in a
witness statement; in particular never the legal representative. -/
theorem witness_statement_only_maker (s : Signer) :
    maySign .witnessStatement s = .permitted ↔ s = .maker := by
  cases s <;> simp [maySign]

/-- r 22.1(6)(a)(ii): a legal representative may sign a statement of case. -/
example : maySign .statementOfCase .legalRepresentative = .permitted := rfl

/-- r 22.1(7)–(8): form of a statement of truth. -/
structure StatementOfTruth where
  /-- Contained in the document it verifies. -/
  containedInDocument : Bool
  /-- (7) if separate, clearly identifies the document. -/
  identifiesDocument : Bool
  /-- (8) made by a non-party or by two parties jointly. -/
  byNonPartyOrJointly : Bool
  /-- (8) a relevant practice direction permits that. -/
  practiceDirectionPermits : Bool

/-- r 22.1(7)–(8) satisfied (the (8) limb concerns statements of case). -/
def StatementOfTruth.formValid (isStatementOfCase : Bool) (s : StatementOfTruth) : Bool :=
  (s.containedInDocument || s.identifiesDocument)
    && (!(isStatementOfCase && s.byNonPartyOrJointly) || s.practiceDirectionPermits)

/-- r 22.1(9): the authorised person's certificate where the signatory
cannot read or sign the document other than by reason of language alone. -/
structure AuthorisedPersonCertificate where
  present : Bool
  /-- The certifier can administer oaths and take affidavits. -/
  certifierAuthorised : Bool
  readToPerson : Bool                    -- (b)(i)
  appearedToUnderstandAndApproved : Bool -- (b)(ii)
  declarationRead : Bool                 -- (b)(iii)
  understoodDeclaration : Bool           -- (b)(iv)
  signedInPresence : Bool                -- (b)(v)

/-- r 22.1(9): is the certificate requirement met? It applies only where the
signatory is unable to read or sign for a reason other than language alone. -/
def certificateRequirementMet (unableOtherThanLanguage : Bool) (c : AuthorisedPersonCertificate) :
    Bool :=
  !unableOtherThanLanguage ||
    (c.present && c.certifierAuthorised && c.readToPerson && c.appearedToUnderstandAndApproved
      && c.declarationRead && c.understoodDeclaration && c.signedInPresence)

/-! ## r 22.2: failure to verify a statement of case -/

/-- A statement of case at a given moment. -/
structure StatementOfCase where
  verified : Bool
  struckOut : Bool
  deriving Repr

namespace StatementOfCase

/-- r 22.2(1)(a): it remains effective unless struck out. -/
def effective (s : StatementOfCase) : Bool := !s.struckOut

/-- r 22.2(1)(b): an unverified statement of case cannot be relied on as
evidence of the matters in it.

Modelling choice: whether a verified statement of case *can* be evidence is
for Part 32 (r 32.6(2)); here "may rely" means only "not barred by
r 22.2(1)(b)". -/
def mayRelyOnAsEvidence (s : StatementOfCase) : Bool := s.verified && !s.struckOut

/-- r 22.2(2): the court's power to strike out for want of verification. -/
def strikeOutPower (s : StatementOfCase) : Bool := !s.verified

/-- r 22.2(3): any party may apply for such an order. -/
def mayApplyForStrikeOut (applicantIsParty : Bool) (s : StatementOfCase) : Bool :=
  applicantIsParty && s.strikeOutPower

end StatementOfCase

/-- r 22.2(1)(a): an unverified statement of case remains effective until
struck out. -/
theorem unverified_still_effective (s : StatementOfCase) (h : s.struckOut = false) :
    s.effective = true := by
  simp [StatementOfCase.effective, h]

/-- r 22.2(1)(b): an unverified statement of case can never be relied on as
evidence. -/
theorem unverified_not_evidence (s : StatementOfCase) (h : s.verified = false) :
    s.mayRelyOnAsEvidence = false := by
  simp [StatementOfCase.mayRelyOnAsEvidence, h]

/-- r 22.2(2): there is no power to strike out under r 22.2 once the
statement of case has been verified (e.g. after an r 22.4 order). -/
theorem verified_not_struck_out_under_22_2 (s : StatementOfCase) (h : s.verified = true) :
    s.strikeOutPower = false := by
  simp [StatementOfCase.strikeOutPower, h]

/-! ## r 22.3: failure to verify a witness statement -/

/-- A witness statement and any direction made under r 22.3. -/
structure WitnessStatement where
  verified : Bool
  /-- The court has directed under r 22.3 that it is not admissible. -/
  inadmissibilityDirection : Bool

/-- r 22.3: the power to direct inadmissibility exists only if the statement
is unverified. -/
def WitnessStatement.exclusionPower (w : WitnessStatement) : Bool := !w.verified

/-- A direction is valid only if the power existed. -/
def WitnessStatement.wellFormed (w : WitnessStatement) : Bool :=
  !w.inadmissibilityDirection || w.exclusionPower

/-- Admissibility so far as Part 22 is concerned: an unverified witness
statement is not automatically inadmissible; it is so only if the court
directs. -/
def WitnessStatement.admissibleUnder22 (w : WitnessStatement) : Bool := !w.inadmissibilityDirection

theorem unverified_witness_admissible_without_direction (w : WitnessStatement)
    (h : w.inadmissibilityDirection = false) : w.admissibleUnder22 = true := by
  simp [WitnessStatement.admissibleUnder22, h]

/-- A verified witness statement cannot (validly) be excluded under r 22.3. -/
theorem verified_witness_admissible (w : WitnessStatement) (hv : w.verified = true)
    (hw : w.wellFormed = true) : w.admissibleUnder22 = true := by
  simp [WitnessStatement.wellFormed, WitnessStatement.exclusionPower,
    WitnessStatement.admissibleUnder22, hv] at *
  exact hw

/-! ## r 22.4: power to require verification -/

/-- r 22.4(1): the court may order a person to verify a document which they
have failed to verify as r 22.1 requires; r 22.4(2): any party may apply.

[QA r22-4-1] justice.gov.uk rearranges the words of r 22.4(1) ("who has
failed to do so in accordance with rule 22.1 to verify the document"); the
meaning is the same. -/
def orderToVerifyPower (d : Document) (verified : Bool) : Bool :=
  d.mustBeVerified && !verified

/-- The r 22.4 power never extends to documents r 22.1 does not require to be
verified. -/
theorem no_order_for_unrequired (d : Document) (v : Bool) (h : d.mustBeVerified = false) :
    orderToVerifyPower d v = false := by
  simp [orderToVerifyPower, h]

/-- An unverified statement of case is always open both to an order to verify
(r 22.4) and to strike-out (r 22.2(2)). -/
theorem unverified_statementOfCase_exposed (d : Document) (s : StatementOfCase)
    (hk : d.kind = .statementOfCase) (hv : s.verified = false) :
    orderToVerifyPower d s.verified = true ∧ s.strikeOutPower = true := by
  simp [orderToVerifyPower, Document.mustBeVerified, StatementOfCase.strikeOutPower, hk, hv]

end Part22
end CPR
