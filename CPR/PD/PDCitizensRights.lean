import CPR.Basic.Date

/-!
# Practice Direction – Claims relating to EU and EEA EFTA citizens' rights under Part 2 of the Withdrawal Agreement and Part 2 of the EEA EFTA Separation Agreement

The practice direction has no number and supplements no CPR Part.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/practice-direction-claims-relating-to-eu-and-eea-efta-citizens-rights-under-part-2-of-the-withdrawal-agreement-and-part-2-of-the-eea-efta-separation-agreement>,
page "Updated: Sunday, 29 March 2026", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text.

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1.1     | The rights the agreements provide                           | structural |
| 1.2–1.3 | Scope: proceedings raising a citizens' rights issue         | formalised |
| 2.1–2.2 | Copy of the statement of case to the IMA, by email or post  | formalised |
| 2.3     | Non-compliance: no sanction or costs order                  | formalised |

Counts: 3 formalised, 0 partial, 1 structural, 0 omitted.

"IMA" is the Independent Monitoring Authority for the Citizens' Rights
Agreements, whose name appears only in the postal address in para 2.2(b).

## Source check

The practice direction cites no rule. Points in the text:

* [QA pdcitizensrights-para2] Para 2.1 requires a copy to be sent "to the
  IMA" without saying what "the IMA" is; the name appears only in the
  address in para 2.2(b). Para 2.2(a) allows notice "by email" but gives no
  email address (`NoticeMethod`).
* [QA pdcitizensrights-para2-3] Para 2.3 prints sub-paragraphs (a) and (b) as
  one paragraph, and (b) refers to "the relevant or other party", a term the
  practice direction does not otherwise use (`permitted`).
-/

namespace CPR
namespace PDCitizensRights

/-! ## Paras 1.2–1.3: scope -/

/-- Para 1.3: the sources of a citizens' rights issue. -/
inductive Source
  /-- Part 2 of the Withdrawal Agreement. -/
  | withdrawalAgreementPart2
  /-- Part 2 of the EEA EFTA Separation Agreement. -/
  | eeaEftaSeparationAgreementPart2
  deriving DecidableEq, Repr

/-- Para 1.2: the practice direction applies to any proceedings in which an
issue arises relating to rights under either source. -/
def applies (issues : List Source) : Bool := !issues.isEmpty

/-! ## Para 2: notice to the IMA -/

/-- Para 2.2: how the copy is sent.

[QA pdcitizensrights-para2] Para 2.2(a) gives no email address. -/
inductive NoticeMethod
  | email
  /-- (b) hard copy to the IMA at its Swansea address. -/
  | hardCopy
  deriving DecidableEq, Repr

/-- A statement of case served in the proceedings. -/
structure StatementOfCase where
  /-- It raises a citizens' rights issue. -/
  raisesIssue : Bool
  /-- The day it was served. -/
  servedOn : Date
  /-- The day a copy was sent to the IMA, and how, if at all. -/
  copySent : Option (Date × NoticeMethod)
  deriving DecidableEq, Repr

/-- Para 2.1: a party serving a statement of case that raises a citizens'
rights issue sends a copy to the IMA "at the same time".

Modelling choice: "at the same time" is read as on the day of service. -/
def StatementOfCase.complies (s : StatementOfCase) : Bool :=
  !s.raisesIssue || s.copySent.any (fun p => p.1 == s.servedOn)

/-! ## Para 2.3: non-compliance -/

/-- Para 2.3: what the court may do on non-compliance. -/
inductive Response
  /-- (a) an order or step, other than those in (b). -/
  | orderOrStep
  /-- (b) a sanction: stay, dismissal or striking out. -/
  | sanction
  /-- (b) a costs penalty or other costs order. -/
  | costsOrder
  deriving DecidableEq, Repr

/-- Para 2.3: the court considers whether an order should be made or a step
taken, but no order may be a sanction or a costs order against the party in
default or any other party.
[QA pdcitizensrights-para2-3] The text says "the relevant or other party";
"relevant" is read as the party who did not send the copy. -/
def permitted : Response → Bool
  | .orderOrStep => true
  | _ => false

/-- A failure to send the copy to the IMA can never lead to the claim being
struck out or to a costs order. -/
theorem no_sanction : permitted .sanction = false ∧ permitted .costsOrder = false :=
  ⟨rfl, rfl⟩

/-! ## Examples -/

/-- A defence raising residence rights served on 3 March 2027, with a copy
posted to the IMA the same day, complies; a copy sent on 5 March does not. -/
example : StatementOfCase.complies
    ⟨true, Date.ofYMD 2027 3 3, some (Date.ofYMD 2027 3 3, .hardCopy)⟩ = true := by decide
example : StatementOfCase.complies
    ⟨true, Date.ofYMD 2027 3 3, some (Date.ofYMD 2027 3 5, .hardCopy)⟩ = false := by decide

end PDCitizensRights
end CPR
