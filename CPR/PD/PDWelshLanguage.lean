import CPR.Basic.Date

/-!
# Practice Direction relating to the Use of the Welsh Language in Cases in the Civil Courts in or having a Connection with Wales

The practice direction has no number and supplements no CPR Part. The page
prints it in English and then in Welsh.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/welshpd>,
page "Updated: Thursday, 4 October 2018", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text.

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| Preamble | Purpose: equality of English and Welsh                     | structural |
| 1.1–1.7 | General: scope; hearings in Welsh; informing the court; documents; costs; juries | formalised |
| 2.1–2.2 | Details of Welsh use in the directions questionnaire        | formalised |
| 3.1–3.2 | Case management; pre-trial check list                       | formalised |
| 4.1     | Listing before a Welsh-speaking judge; translation facilities | formalised |
| 5.1     | Interpreters from the approved list                         | structural |
| 6.1–6.2 | Oaths and affirmations in Welsh or English                  | formalised |
| 7.1     | The Liaison Judge                                           | structural |

Counts: 5 formalised, 0 partial, 3 structural, 0 omitted.

## Source check

The only provision of the rules that the practice direction cites is
Part 31 (para 2.1, documents to be disclosed). Directions questionnaires are
dealt with in r 26.4 and the pre-trial check list in r 29.6. Points in the
text:

* [QA pdwelshlanguage-section2] The English heading of section 2, and its
  contents entry, read "THE ALLOCATION QUESTIONNAIRE", and para 3.2 refers
  to details "not set out in the allocation questionnaire". Paras 2.1 and
  2.2 speak of the directions questionnaire, which replaced the allocation
  questionnaire on 1 April 2013; the Welsh heading reads "YR HOLIADUR
  CYFARWYDDIADAU" (the directions questionnaire) (`QuestionnaireDetails`).
* [QA pdwelshlanguage-para1-3] Para 1.3 prints the words "[or in any
  document which may be placed before the court]" in square brackets, in
  the English and in the Welsh text; para 1.4 has its own duty to inform the
  court about documents in Welsh. In the English text "1.2The" has no space
  (`Notification`).
* [QA pdwelshlanguage-welsh-para7-1] The Welsh text of para 7.1 ends with a
  closing quotation mark that has no opening mark.
-/

namespace CPR
namespace PDWelshLanguage

/-! ## Para 1: general -/

/-- Para 1.1: the practice direction applies to civil proceedings in Wales or
having a connection with Wales. -/
def applies (inWales connectedWithWales : Bool) : Bool := inWales || connectedWithWales

/-- Para 1.2: a hearing in Wales may continue to be conducted entirely in
Welsh, ad hoc and without notice, only when all parties and witnesses
directly involved at the time consent. -/
abbrev adHocWelshHearing (consents : List Bool) : Prop := consents.all id = true

/-- One person directly involved who does not consent rules out an ad hoc
hearing in Welsh. -/
theorem one_objector (cs : List Bool) : ¬ adHocWelshHearing (false :: cs) := by
  simp [adHocWelshHearing]

/-- Paras 1.3–1.4: the parties' duty to inform the court of possible use of
Welsh by a party or witness, or in a document.

[QA pdwelshlanguage-para1-3] Para 1.3 prints its words about documents in
square brackets. The duty about documents modelled here is that of
para 1.4, which does not depend on those words. -/
structure Notification where
  /-- Welsh may be used by a party or witness. -/
  oralWelshPossible : Bool
  /-- A document in Welsh will or may be placed before the court. -/
  welshDocumentPossible : Bool
  /-- The court has been informed (as soon as practicable, para 1.4). -/
  courtInformed : Bool
  deriving DecidableEq, Repr

def Notification.complies (n : Notification) : Bool :=
  !(n.oralWelshPossible || n.welshDocumentPossible) || n.courtInformed

/-- Para 1.6: a costs order may be made against a party, or its legal
representative, whose failure to comply caused costs. -/
abbrev mayOrderCosts (failedToComply causedCosts : Bool) : Prop :=
  failedToComply = true ∧ causedCosts = true

/-- Para 1.7: jurors may not be selected so as to find out whether they speak
Welsh, or to secure a bilingual jury. -/
def mayPickJuryByLanguage : Bool := false

/-! ## Paras 2 and 3: questionnaires and case management -/

/-- Para 2.1: the details of possible Welsh use to be given in the directions
questionnaire.

[QA pdwelshlanguage-section2] The heading of section 2 says "allocation
questionnaire"; paras 2.1–2.2 say "directions questionnaire". -/
structure QuestionnaireDetails where
  /-- Persons wishing to give oral evidence in Welsh. -/
  welshWitnesses : Bool
  /-- Documents in Welsh the party expects to use (disclosure documents,
  witness statements). -/
  welshDocuments : Bool
  deriving DecidableEq, Repr

def QuestionnaireDetails.complete (d : QuestionnaireDetails) : Bool :=
  d.welshWitnesses && d.welshDocuments

/-- Para 2.2: the details are given in the directions questionnaire even if
the court has already been told under section 1. -/
def detailsRequired (_alreadyInformed : Bool) : Bool := true

/-- Para 3.2: a party who has already said it intends to use Welsh confirms
that in the pre-trial check list. -/
def confirmInChecklist (intentionIntimated : Bool) : Bool := intentionIntimated

/-! ## Para 4: listing -/

/-- Para 4.1: the listing requirements for a case in which Welsh is to be
used. -/
structure Listing where
  /-- (a) before a Welsh-speaking judge, wherever practicable. -/
  welshSpeakingJudge : Bool
  practicable : Bool
  /-- (b) at a court with simultaneous translation facilities, where
  translation is needed. -/
  translationNeeded : Bool
  simultaneousTranslation : Bool
  deriving DecidableEq, Repr

def Listing.proper (l : Listing) : Bool :=
  (!l.practicable || l.welshSpeakingJudge) && (!l.translationNeeded || l.simultaneousTranslation)

/-! ## Para 6: oaths -/

/-- Para 6: the language of an oath or affirmation, chosen by the witness or
juror. -/
inductive Language
  | welsh
  | english
  deriving DecidableEq, Repr

/-- Paras 6.1–6.2: each witness, and each juror, is told that the oath or
affirmation may be taken in either language. -/
def mayChoose (_ : Language) : Bool := true

/-! ## Examples -/

/-- A case in Cardiff where a witness will give evidence in Welsh and
translation is needed must be listed at a court with simultaneous
translation, before a Welsh-speaking judge if practicable. -/
example : Listing.proper ⟨true, true, true, true⟩ = true := rfl
example : Listing.proper ⟨true, true, true, false⟩ = false := rfl

end PDWelshLanguage
end CPR
