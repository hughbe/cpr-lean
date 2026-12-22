import CPR.Part31.Applications

/-!
# Practice Direction 31C: Disclosure and Inspection in relation to Competition Claims

Supplements CPR Part 31.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part31/practice-direction-31c-disclosure-and-inspection-in-relation-to-competition-claims>,
page "Updated: Thursday, 8 June 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026), and
the Competition Act 1998 and the Digital Markets, Competition and Consumers
Act 2024 from legislation.gov.uk.

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1       | Definitions                                                 | formalised |
| 1.2–1.4   | Part 23 application; respondent; precise and narrow description | formalised |
| 1.5–1.6   | Only proportionate disclosure; factors                      | formalised |
| 1.7       | Part 31 applies so far as consistent                        | formalised (linked to r 31.17) |
| 2.1–2.3   | Competition authority evidence: definitions; scope          | formalised |
| 2.4–2.6   | Authority as respondent; late discovery; 7 days to serve    | formalised |
| 2.7       | Further proportionality factors                             | formalised |
| 2.8–2.9   | Evidence of closure; no one else able to provide            | formalised |
| 2.10–2.14 | Cartel leniency statements and settlement submissions       | formalised |

Counts: 9 formalised, 0 partial, 0 structural, 0 omitted.

r 2.8 applies to periods in practice directions (r 2.8(1)(b)), so the
7 days of para 2.5(b)(ii) is a period of more than 5 days in which every
day counts.

## Source check

The provisions of Schedule 8A to the Competition Act 1998 cited (paras 2(2),
3(1), 3(3), 4(4), 4(7), 4(8), 5(1), 5(3), 5(4) and 28) and s 116(4) of the
2024 Act exist and define the terms as the practice direction says. Para 28
of Schedule 8A forbids a disclosure order for a cartel leniency statement or
an unwithdrawn settlement submission, as the note after para 2.10 says
(`schedule8A_28_bar`). Points in the text:

* [QA pd31c-para2-12] Para 2.12 speaks of "the author of the alleged cartel
  leniency settlement or settlement submission", and para 2.14 of "cartel
  leniency settlements and settlement submissions". The term defined in
  para 2.1(a) and in para 4(4) of Schedule 8A is "cartel leniency
  statement" (`LeniencyHearing`).
-/

namespace CPR
namespace PD31C

open Date Part02

/-! ## Para 1: applications for disclosure or inspection -/

/-- Para 1.1(b), (ba): the proceedings to which the practice direction
applies. -/
inductive Proceedings
  /-- A competition claim (para 2(2) of Schedule 8A to the 1998 Act). -/
  | competitionClaim
  /-- Digital markets proceedings (s 116(4) of the 2024 Act). -/
  | digitalMarkets
  deriving DecidableEq, Repr

/-- Paras 1.2–1.4: an application for disclosure or inspection of relevant
evidence. -/
structure Application where
  /-- 1.2: made under Part 23. -/
  part23 : Bool
  /-- 1.3: the person in control of the evidence is a respondent and has been
  served with the application notice. -/
  controllerRespondentAndServed : Bool
  /-- 1.4: the evidence sought is described as precisely and narrowly as
  possible on the basis of the reasoned justification. -/
  preciseAndNarrow : Bool
  deriving DecidableEq, Repr

def Application.proper (a : Application) : Bool :=
  a.part23 && a.controllerRespondentAndServed && a.preciseAndNarrow

/-- Para 1.6: the factors the court must consider on proportionality. -/
structure Factors where
  /-- (a) how far the claim or defence is supported by available facts and
  evidence. -/
  support : Bool
  /-- (b) scope and cost, especially for third parties; no non-specific
  searches. -/
  scopeAndCost : Bool
  /-- (c) confidential information and the arrangements to protect it. -/
  confidentiality : Bool
  deriving DecidableEq, Repr

def Factors.considered (f : Factors) : Bool := f.support && f.scopeAndCost && f.confidentiality

/-- Paras 1.5–1.6: the court may permit only proportionate disclosure,
judged after considering the para 1.6 factors. -/
abbrev mayPermit (a : Application) (f : Factors) (proportionate : Bool) : Prop :=
  a.proper = true ∧ f.considered = true ∧ proportionate = true

/-- Para 1.7: Part 31 applies so far as consistent with para 1.

Modelling choice: para 1 and r 31.17 are read as cumulative. Against a
person who is not a party, the court needs both the para 1 conditions and
the r 31.17(2)–(3) conditions, since nothing in para 1 is inconsistent with
r 31.17. -/
abbrev mayOrderAgainstNonParty (a : Application) (f : Factors) (proportionate : Bool)
    (r : Part31.NonPartyApplication) : Prop :=
  mayPermit a f proportionate ∧ r.courtMayOrder

/-- Disclosure that would be ordered under r 31.17 is still refused in a
competition claim if it is not proportionate. -/
theorem r31_17_not_enough (a : Application) (f : Factors) (r : Part31.NonPartyApplication) :
    ¬ mayOrderAgainstNonParty a f false r := by
  rintro ⟨⟨-, -, h⟩, -⟩; cases h

/-- Para 1 does not remove the r 31.17(3)(b) requirement that non-party
disclosure be necessary. -/
theorem necessity_still_needed (a : Application) (f : Factors) (p : Bool)
    (r : Part31.NonPartyApplication) (h : r.necessary = false) :
    ¬ mayOrderAgainstNonParty a f p r :=
  fun ⟨_, hr⟩ => Part31.nonparty_needs_necessity r h hr

/-! ## Para 2: competition authority evidence -/

/-- Para 2.1, 2.8–2.9: the kinds of competition authority evidence that call
for supporting evidence. -/
structure AuthorityEvidence where
  /-- The evidence sought includes the authority's investigation materials
  (para 3(3) of Schedule 8A). -/
  investigationMaterials : Bool
  /-- 2.8: evidence that the authority has closed the investigation. -/
  closureShown : Bool
  /-- The evidence includes digital markets investigation information
  (s 116(4) of the 2024 Act). -/
  digitalMarketsInformation : Bool
  /-- 2.8A: evidence that the authority has given notice of closure or
  outcome of each investigation concerned. -/
  noticeOfClosureShown : Bool
  /-- 2.9: the order is sought against the authority itself. -/
  againstAuthority : Bool
  /-- 2.9: evidence that no other person is reasonably able to provide it. -/
  noOtherSourceShown : Bool
  /-- 2.4: the authority is named as a respondent and served. -/
  authorityRespondent : Bool
  deriving DecidableEq, Repr

/-- Paras 2.4 and 2.8–2.9: the application is properly supported. -/
def AuthorityEvidence.supported (e : AuthorityEvidence) : Bool :=
  e.authorityRespondent
    && (!e.investigationMaterials || e.closureShown)
    && (!e.digitalMarketsInformation || e.noticeOfClosureShown)
    && (!e.againstAuthority || e.noOtherSourceShown)

/-- Para 2.9: an order against the authority itself always needs evidence that
no one else can reasonably provide the material. -/
theorem authority_last_resort (e : AuthorityEvidence) (h1 : e.againstAuthority = true)
    (h2 : e.noOtherSourceShown = false) : e.supported = false := by
  simp [AuthorityEvidence.supported, h1, h2]

/-- Para 2.5(b): where the applicant or respondent becomes aware, after the
application for disclosure has been made, that it relates to competition
authority evidence, and the authority is not already a respondent, that
party must (i) apply for the authority to be joined and (ii) serve the
authority with a copy of the application for disclosure "within 7 days after
the date of the application to the court".

Modelling choice: "the application to the court" is read as the application
under para 2.5(b)(i) to join the authority. The application for disclosure
was made before the party knew that authority evidence was involved, so
7 days from its date could have passed already. -/
abbrev authorityServedInTime (cal : Calendar) (applied served : Date) : Prop :=
  withinDaysAfter cal 7 applied served

theorem authorityServed_iff (cal : Calendar) (a s : Date) :
    authorityServedInTime cal a s ↔ a.num ≤ s.num ∧ s.num ≤ a.num + 7 :=
  withinDaysAfter_long cal (by decide) a s

/-- Para 2.7: the further factors when authority evidence is sought. -/
structure AuthorityFactors where
  /-- (a) the request is specific to the nature, subject or content of the
  documents, not a non-specific request. -/
  specific : Bool
  /-- (b) whether the request is in relation to an action for damages. -/
  damagesAction : Bool
  /-- (c) where the investigation is closed (or notice of closure or outcome
  given) and no one else can reasonably provide the documents: the need to
  safeguard public enforcement. -/
  publicEnforcementConsidered : Bool
  /-- (d) where the authority makes representations: the same need. -/
  representationsConsidered : Bool
  deriving DecidableEq, Repr

/-! ## Paras 2.10–2.14: cartel leniency statements and settlement submissions -/

/-- A document whose status is in issue. -/
inductive Protected
  /-- A cartel leniency statement (para 4(4) of Schedule 8A). -/
  | cartelLeniencyStatement
  /-- A settlement submission (para 5(1)), withdrawn or not. -/
  | settlementSubmission (withdrawn : Bool)
  deriving DecidableEq, Repr

/-- Note after para 2.10, restating para 28 of Schedule 8A: no disclosure
order may be made for a cartel leniency statement (withdrawn or not) or for
a settlement submission that has not been withdrawn. -/
def schedule8A_28_bar : Protected → Bool
  | .cartelLeniencyStatement => true
  | .settlementSubmission withdrawn => !withdrawn

/-- Who may attend a hearing under para 2.10, and who may be served with
the alleged statement or submission.

[QA pd31c-para2-12] Para 2.12 names "the author of the alleged cartel
leniency settlement or settlement submission"; the defined term is "cartel
leniency statement". -/
inductive Person
  | competitionAuthority
  | author
  | applicant
  | otherParty
  deriving DecidableEq, Repr

/-- Para 2.11: on an application under para 2.10 the competition authority and
the author of the alleged statement or submission, if not otherwise parties,
must be named as respondents and served with the application notice. -/
def mustBeRespondent : Person → Bool
  | .competitionAuthority | .author => true
  | _ => false

/-- Para 2.13: a hearing of an application under para 2.10 is in private and
may be attended only by the authority and the author. -/
def LeniencyHearing.mayAttend : Person → Bool
  | .competitionAuthority | .author => true
  | _ => false

/-- Para 2.12: copies and contents may be served only on the authority and
the author. -/
def LeniencyHearing.mayBeServed : Person → Bool := LeniencyHearing.mayAttend

/-- On the words of para 2.13, the party whose application is being heard
may not attend the hearing. -/
theorem applicant_excluded : LeniencyHearing.mayAttend .applicant = false := rfl

/-- Para 2.14: rr 5.4B and 5.4C (supply of court documents to parties and
non-parties) do not apply to these documents. -/
def rules5_4B_5_4C_apply (_ : Protected) : Bool := false

/-! ## Examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Where the application to join the CMA is made on Monday 1 March 2027, the
application for disclosure must be served on the CMA by Monday 8 March
2027. -/
example : authorityServedInTime ew (ymd 2027 3 1) (ymd 2027 3 8) := by decide
example : ¬ authorityServedInTime ew (ymd 2027 3 1) (ymd 2027 3 9) := by decide

/-- A withdrawn settlement submission is not barred by para 28 (it is then
investigation material, para 3(3)(c) of Schedule 8A); an unwithdrawn one
is. -/
example : schedule8A_28_bar (.settlementSubmission true) = false := rfl
example : schedule8A_28_bar (.settlementSubmission false) = true := rfl

end PD31C
end CPR
