import CPR.Part32.Main
import CPR.Part39.Main

/-!
# Practice Direction 32: Evidence

Supplements CPR Part 32.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part32/pd_part32>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026), and
s 58 of the County Courts Act 1984 from legislation.gov.uk (revised text).

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1–1.3   | Evidence by witness statement, affidavit, statement of case | formalised (linked to r 32.6, r 32.15) |
| 1.4–1.7   | When affidavits must be used; directions under r 32.15      | formalised |
| 2         | Meaning of deponent                                         | structural |
| 3.1–3.2   | Heading of an affidavit; marks on the first page            | formalised |
| 4.1–4.3   | Body of an affidavit                                        | formalised |
| 5.1–5.2   | Jurat                                                       | formalised |
| 6.1–6.2   | Format of affidavits                                        | formalised |
| 7.1–7.2   | Deponent unable to read or sign                             | formalised |
| 8.1–8.2   | Alterations to affidavits                                   | formalised |
| 9.1–9.2   | Who may administer oaths                                    | formalised |
| 10.1–10.2 | Filing; affidavits in a foreign language                    | formalised |
| 11.1–15.4 | Exhibits                                                    | formalised (11, 13, 15); 12, 14 structural |
| 16        | Affirmations                                                | formalised |
| 17.1–17.2 | Heading of a witness statement; marks on the first page     | formalised |
| 18.1–18.6 | Body of a witness statement                                 | formalised |
| 19.1–19.2 | Format of witness statements                                | formalised (linked to r 32.8) |
| 20.1–20.3 | Statement of truth                                          | formalised |
| 21        | (omitted)                                                   | omitted |
| 22.1–22.2 | Alterations to witness statements                           | formalised |
| 23.1–23.2 | Filing; statements in a foreign language                    | formalised |
| 24.1      | Certificate of court officer                                | formalised (linked to r 32.13) |
| 25.1–25.2 | Defects                                                     | formalised |
| 26.1–26.3 | Statements of case as evidence                              | formalised |
| 27.1–27.15 | Agreed bundles; trial bundles                              | formalised (linked to r 39.5) |
| 28        | (omitted)                                                   | omitted |
| 29.1, Annex 3 | Video conferencing guidance                             | formalised (paras 8, 9, 11, 15 of Annex 3); rest structural |
| Annex 1   | Certificates where a deponent cannot read or sign           | formalised (with para 7) |
| Annex 2   | (omitted)                                                   | omitted |

Counts: 24 formalised, 0 partial, 1 structural, 3 omitted (paras 21 and 28,
Annex 2).

## Source check

The rules cited in the practice direction (rr 2.3(1), 22.1(9), 32.1(3), 32.2,
32.4(3), 32.6, 32.13, 32.14, 32.15, 33.2, 33.6, 39.5 and 81.4(1)) are current on
legislation.gov.uk to 14 December 2026. Points in the text:

* [QA pd32-para9-1] Para 9.1(5) names "a circuit judge or district judge" and
  para 9.1(7) "certain officials of any county court appointed by the judge
  of that court", citing s 58 of the County Courts Act 1984. Since 22 April
  2014 there has been a single County Court, and s 58(1) (as substituted by
  the Crime and Courts Act 2013, Sch 9 para 10(14)) reads "a judge of the
  county court" and "an officer of the county court appointed by a judge of
  the county court". See `OathTaker`.
* [QA pd32-para9-1-fn6] Footnote 6 to para 9.1 cites the "Commissioner for
  Oaths Act 1889 and 1891"; the Acts are the Commissioners for Oaths Acts
  1889 and 1891, as footnote 8 and s 58 have it.
* [QA pd32-para10-1-fn12] Footnote 12 to para 10.1 ("If the court directs
  that an affidavit is to be filed") cites "Rules 32.1(3) and 32.4(3)(b)".
  r 32.1(3) lets the court limit cross-examination, and r 32.4(3)(b) is about
  filing witness statements. Neither gives a power to direct that an
  affidavit be filed.
* [QA pd32-para22-1] Para 22.1 refers to "the authorised person where
  appropriate (see paragraph 21)". Para 21 is omitted. The authorised
  person is now in r 22.1(9) and the certificate in PD 22 para 2.4.
* [QA pd32-para26-2] Para 26.2 gives a statement of truth for a statement of
  case without the sentence about contempt of court. PD 22 para 2.1 requires
  that sentence in the statement of truth verifying a statement of case.
  See `StatementOfTruth`.
* [QA pd32-para26-3] Para 26.3, in the part on statements of case, draws
  attention to r 32.14 as setting out the consequences of "verifying a
  witness statement containing a false statement". r 32.14 applies to any
  document verified by a statement of truth, and the paragraph is about
  statements of case. The words repeat para 20.3.
* [QA pd32-para27-5] Para 27.5(f) refers to "notices of intention to rely on
  hearsay evidence under rule 32.2". Hearsay notices are given under r 33.2;
  r 32.2 is the general rule on how evidence of witnesses is given.
* [QA pd32-para27-15] Para 27.15 ends with a closing quotation mark that has
  no opening one: "copied double-sided.”.".
* [QA pd32-para28] Para 28 is headed "OMITTED" in the body and in the
  contents table, but the page still prints the former text of paras
  28.1–28.4 under that heading, including references to "Practice Direction
  RSC 52 and CCR 29" and the Attorney General's Office at 20 Victoria Street.

r 2.8 applies to periods in practice directions. The only period in PD 32 is
the one in para 27.4, which restates r 39.5(2) (`Part39.bundleInTime`).
-/

namespace CPR
namespace PD32

open Date Part02 Part32

/-! ## Paras 1.1–1.7: evidence in general -/

/-- Paras 1.2–1.3 (with r 32.6): the written evidence a party may use at a
hearing other than the trial. This is `Part32.mayRelyAtInterimHearing`. -/
abbrev mayUseAtInterimHearing := mayRelyAtInterimHearing

/-- Para 1.3: a statement of case or application notice is evidence only if
verified by a statement of truth. -/
theorem para1_3_needs_verification (r : Bool) :
    mayUseAtInterimHearing r false .applicationNotice = false := rfl

/-- Para 1.2: a witness may choose to give evidence by affidavit at a hearing
other than the trial (r 32.15(2)), where no affidavit is required. -/
theorem para1_2_voluntary_affidavit (r : AffidavitRequirement) (h : r.required = false) :
    mayVolunteerAffidavit r .other := ⟨h, rfl⟩

/-- Para 1.4: the cases in which an affidavit must be used. -/
inductive AffidavitCase
  /-- 1.4(1): sworn evidence is required by an enactment, rule, order or
  practice direction. -/
  | swornEvidenceRequired
  /-- 1.4(2): an application for a search order. -/
  | searchOrder
  /-- 1.4(2): an application for a freezing injunction. -/
  | freezingInjunction
  /-- 1.4(2): an application for an order requiring an occupier to permit
  another to enter land. -/
  | entryOrder
  deriving DecidableEq, Repr

/-- Para 1.4 is a practice direction requiring affidavit evidence, so in each
case r 32.15(1) applies through its "practice direction" limb. -/
def AffidavitCase.toRequirement (_c : AffidavitCase) : AffidavitRequirement :=
  ⟨false, false, true, false⟩

/-- In every para 1.4 case an affidavit is required under r 32.15(1), and the
witness has no choice. -/
theorem para1_4_required (c : AffidavitCase) :
    c.toRequirement.required = true ∧ ¬ mayVolunteerAffidavit c.toRequirement .other := by
  refine ⟨rfl, ?_⟩
  rintro ⟨h, -⟩; cases h

/-- The cost of an affidavit required by para 1.4 is not barred by r 32.15(2). -/
theorem para1_4_cost (c : AffidavitCase) (o : Bool) :
    additionalCostRecoverable c.toRequirement o = true := rfl

/-- Para 1.5: a party may apply for a direction that pre-trial evidence be by
affidavit only, where it believes a court in another jurisdiction requires
sworn evidence for a connected purpose. -/
abbrev mayApplyForAffidavitOnly (foreignCourtRequiresSworn : Bool) : Prop :=
  foreignCourtRequiresSworn = true

/-- Para 1.6: how a r 32.15 direction comes to be given. -/
inductive DirectionSource
  | ownInitiative
  | onApplication
  deriving DecidableEq, Repr

/-- Para 1.7: "affidavit" in the rules and practice directions includes an
affirmation unless the context requires otherwise. -/
inductive SwornKind
  | affidavit
  | affirmation
  deriving DecidableEq, Repr

/-- Para 1.7. -/
def countsAsAffidavit (_k : SwornKind) (contextRequiresOtherwise : Bool) : Bool :=
  !contextRequiresOtherwise

/-! ## Paras 3–6: form of an affidavit -/

/-- Paras 3.2 and 17.2: the matters written at the top right of the first
page. -/
structure CornerMarks where
  /-- (1) the party on whose behalf it is made. -/
  party : Bool
  /-- (2) the initials and surname of the deponent or witness. -/
  name : Bool
  /-- (3) the number of the affidavit or statement for that person. -/
  number : Bool
  /-- (4) the identifying initials and number of each exhibit. -/
  exhibits : Bool
  /-- 3.2(5) the date sworn; 17.2(5) the date the statement was made. -/
  date : Bool
  /-- 17.2(6): the date of any translation (witness statements only). -/
  translationDate : Bool
  deriving DecidableEq, Repr

/-- Para 3.2 (affidavits) and para 17.2 (witness statements). -/
def CornerMarks.complete (m : CornerMarks) (witnessStatement translated : Bool) : Bool :=
  m.party && m.name && m.number && m.exhibits && m.date
    && (!(witnessStatement && translated) || m.translationDate)

/-- An affidavit needs no translation date. -/
theorem affidavit_no_translation_date (m : CornerMarks) (t : Bool) :
    m.complete false t = (m.party && m.name && m.number && m.exhibits && m.date) := by
  simp [CornerMarks.complete]

/-- Para 4.1–4.2: the body of an affidavit. -/
structure AffidavitBody where
  /-- 4.1: in the first person. -/
  firstPerson : Bool
  /-- 4.1(1): opens with "I (full name) of (address) state on oath". -/
  openingWords : Bool
  /-- Whether the deponent gives evidence in a professional, business or
  occupational capacity. -/
  occupationalCapacity : Bool
  /-- 4.1(2): the work address, position and employer. -/
  workDetails : Bool
  /-- 4.1(3): occupation or description. -/
  occupation : Bool
  /-- 4.1(4): whether a party or employed by a party. -/
  partyStatus : Bool
  /-- 4.2(1): which statements are from own knowledge and which are
  information or belief. -/
  knowledgeDistinguished : Bool
  /-- 4.2(2): the source of any information or belief. -/
  sourcesGiven : Bool
  deriving DecidableEq, Repr

/-- Paras 4.1–4.2 are met. -/
def AffidavitBody.complete (b : AffidavitBody) : Bool :=
  b.firstPerson && b.openingWords && (!b.occupationalCapacity || b.workDetails)
    && b.occupation && b.partyStatus && b.knowledgeDistinguished && b.sourcesGiven

/-- Para 4.3(2), para 18.6: exhibit numbers run on across a person's
affidavits or statements. Given the number of exhibits so far, this is the
first exhibit number in the next affidavit or statement. -/
def nextExhibitNumber (exhibitsSoFar : Nat) : Nat := exhibitsSoFar + 1

/-- Para 5.2: the jurat. -/
structure Jurat where
  /-- (1) signed by all deponents. -/
  signedByAll : Bool
  /-- (2) completed and signed by the person before whom it was sworn, with
  name and qualification printed beneath. -/
  signedByTaker : Bool
  takerNamePrinted : Bool
  /-- (3) the taker's full address. -/
  takerAddress : Bool
  /-- (4) follows on from the text, not on a separate page. -/
  followsText : Bool
  deriving DecidableEq, Repr

def Jurat.complete (j : Jurat) : Bool :=
  j.signedByAll && j.signedByTaker && j.takerNamePrinted && j.takerAddress && j.followsText

/-- Paras 6.1 and 19.1: the physical format of an affidavit or witness
statement. -/
structure Layout where
  /-- (1) durable A4 paper. -/
  a4 : Bool
  /-- (1) the margin, in millimetres. -/
  marginMm : Nat
  /-- (2) legible, normally typed on one side. -/
  legible : Bool
  /-- (3) bound securely, or each page endorsed with the case number and
  initials. -/
  boundOrEndorsed : Bool
  /-- (4) pages numbered consecutively. -/
  pagesNumbered : Bool
  /-- (5) numbered paragraphs. -/
  numberedParagraphs : Bool
  /-- (6) numbers, including dates, in figures. -/
  numbersInFigures : Bool
  /-- (7) references to documents in the margin or in bold. -/
  documentReferences : Bool
  deriving DecidableEq, Repr

/-- Paras 6.1(1) and 19.1(1): the 3.5 cm margin. -/
def marginRequiredMm : Nat := 35

/-- Paras 6.1 and 19.1(1)–(7) are met.

Modelling choice: "with a 3.5cm margin" is read as a margin of at least
3.5 cm. -/
def Layout.complies (l : Layout) : Bool :=
  l.a4 && marginRequiredMm ≤ l.marginMm && l.legible && l.boundOrEndorsed && l.pagesNumbered
    && l.numberedParagraphs && l.numbersInFigures && l.documentReferences

/-- A 2.5 cm margin does not comply. -/
example : (Layout.mk true 25 true true true true true true).complies = false := rfl
example : (Layout.mk true 35 true true true true true true).complies = true := rfl

/-! ## Paras 7–8: inability to read or sign; alterations -/

/-- Paras 7.1–7.2 and Annex 1: an affidavit sworn by a person unable to read
or sign it may be used in evidence if the jurat has the certificate (the
taker read it to the deponent, who appeared to understand it and signed or
made a mark in the taker's presence), or the court is satisfied that it was
read to the deponent and that the deponent appeared to understand it. -/
def unableDeponentAffidavitUsable (certificateInJurat courtSatisfied : Bool) : Bool :=
  certificateInJurat || courtSatisfied

/-- Paras 8.1–8.2 and 22.1–22.2: an alteration not initialled may be used (or,
for an affidavit, filed) only with permission. -/
def alterationUsable (initialledByAllRequired courtPermission : Bool) : Bool :=
  initialledByAllRequired || courtPermission

/-- Para 8.1: an affidavit alteration must be initialled by both the deponent
and the person before whom it was sworn. -/
def affidavitAlterationInitialled (byDeponent byTaker : Bool) : Bool := byDeponent && byTaker

/-- An alteration initialled only by the deponent needs permission. -/
theorem half_initialled_needs_permission :
    alterationUsable (affidavitAlterationInitialled true false) false = false := rfl

/-! ## Para 9: who may administer oaths -/

/-- Para 9.1: the persons listed as able to administer oaths and take
affidavits (para 9.1(2) is omitted).

[QA pd32-para9-1] Items (5) and (7) follow the wording of s 58(1) of the
County Courts Act 1984 before 22 April 2014. -/
inductive OathTaker
  /-- (1) a commissioner for oaths (Commissioners for Oaths Acts 1889 and
  1891; [QA pd32-para9-1-fn6]). -/
  | commissionerForOaths
  /-- (3) other persons specified by statute (Legal Services Act 2007). -/
  | statutoryPerson
  /-- (4) certain officials of the Senior Courts. -/
  | seniorCourtsOfficial
  /-- (5) "a circuit judge or district judge". -/
  | circuitOrDistrictJudge
  /-- (6) any justice of the peace. -/
  | justiceOfThePeace
  /-- (7) "certain officials of any county court appointed by the judge of
  that court for the purpose". -/
  | countyCourtOfficial
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Para 9.1: the person is listed. -/
def OathTaker.listed : OathTaker → Bool
  | .other => false
  | _ => true

/-- Para 9.2: the oath must be taken before someone independent of the
parties and their representatives. -/
def affidavitProperlySworn (t : OathTaker) (independent : Bool) : Bool :=
  t.listed && independent

/-- A commissioner for oaths who acts for a party may not take the party's
affidavit. -/
theorem not_own_solicitor : affidavitProperlySworn .commissionerForOaths false = false := rfl

/-! ## Para 10 and para 23: filing and foreign language -/

/-- Para 10.2: the steps for an affidavit in a foreign language. -/
structure ForeignAffidavit where
  /-- 10.2(1)(a): the party has it translated. -/
  translated : Bool
  /-- 10.2(1)(b): the party files the foreign language affidavit. -/
  originalFiled : Bool
  /-- 10.2(2): the translator files an affidavit verifying the translation
  and exhibiting it and a copy of the original. -/
  translatorAffidavit : Bool
  deriving DecidableEq, Repr

def ForeignAffidavit.complete (f : ForeignAffidavit) : Bool :=
  f.translated && f.originalFiled && f.translatorAffidavit

/-- Para 23.2: the steps for a witness statement in a foreign language. The
translator signs the original and certifies the translation instead of
swearing an affidavit. -/
structure ForeignStatement where
  translated : Bool
  originalFiled : Bool
  translatorSignedOriginal : Bool
  translatorCertified : Bool
  deriving DecidableEq, Repr

def ForeignStatement.complete (f : ForeignStatement) : Bool :=
  f.translated && f.originalFiled && f.translatorSignedOriginal && f.translatorCertified

/-- Paras 10.1 and 23.1: filing happens only if the court directs it.

[QA pd32-para10-1-fn12] The footnote to para 10.1 cites r 32.1(3) and
r 32.4(3)(b); neither concerns filing affidavits. -/
def mustFile (courtDirects : Bool) : Bool := courtDirects

/-! ## Paras 11–15: exhibits -/

/-- Paras 11.1–11.3 and 15.1–15.3: how a documentary exhibit is prepared. -/
structure Exhibit where
  /-- 11.1(1): produced to and verified by the deponent, and kept separate. -/
  verifiedAndSeparate : Bool
  /-- 11.1(2), 11.2: identified by a declaration of the person before whom
  the affidavit was sworn, headed like the affidavit. -/
  declaration : Bool
  /-- 11.3: first page marked as in para 3.2 and with the exhibit mark. -/
  firstPageMarked : Bool
  /-- The number of documents in the exhibit. -/
  documents : Nat
  /-- 13.3: a front page listing the documents with their dates. -/
  frontPageList : Bool
  /-- 15.1(1): securely fastened, not stapled. -/
  fastenedNotStapled : Bool
  /-- 15.1(2): pages numbered consecutively at bottom centre. -/
  pagesNumbered : Bool
  /-- 13.2: no court documents included. -/
  noCourtDocuments : Bool
  deriving DecidableEq, Repr

/-- Paras 11, 13 and 15 are met. Paras 13.3 and 15.1 apply only to an exhibit
with more than one document. -/
def Exhibit.complies (e : Exhibit) : Bool :=
  e.verifiedAndSeparate && e.declaration && e.firstPageMarked && e.noCourtDocuments
    && (e.documents ≤ 1 || (e.frontPageList && e.fastenedNotStapled && e.pagesNumbered))

/-- A single-document exhibit needs no front page or numbering. -/
example : (Exhibit.mk true true true 1 false false false true).complies = true := rfl
example : (Exhibit.mk true true true 2 false true true true).complies = false := rfl

/-- Para 15.2: typed copies of illegible documents are "paginated with ‘a’
numbers".

Modelling choice: the "a" number of a typed copy is the number of the page
it copies followed by "a", so the copy of page 12 is page 12a. -/
def typedCopyPage (page : Nat) : String := toString page ++ "a"

example : typedCopyPage 12 = "12a" := by decide

/-- Para 13.1: a photocopy may be exhibited instead of an original if the
original is made available to the other parties before the hearing and to
the judge at the hearing. -/
def photocopyPermitted (toPartiesBefore toJudgeAt : Bool) : Bool := toPartiesBefore && toJudgeAt

/-- Para 18.5: paras 11.3 to 15.4 apply to exhibits to witness statements as
they do to affidavits. Paras 11.1(2) and 11.2 (the declaration) do not, since
a witness statement is not sworn: para 18.3 asks only that the witness verify
and identify the exhibit. -/
def Exhibit.compliesForStatement (e : Exhibit) : Bool :=
  e.verifiedAndSeparate && e.firstPageMarked && e.noCourtDocuments
    && (e.documents ≤ 1 || (e.frontPageList && e.fastenedNotStapled && e.pagesNumbered))

theorem affidavit_exhibit_ok_for_statement (e : Exhibit) (h : e.complies = true) :
    e.compliesForStatement = true := by
  simp only [Exhibit.complies, Exhibit.compliesForStatement, Bool.and_eq_true] at *
  exact ⟨⟨⟨h.1.1.1.1, h.1.1.2⟩, h.1.2⟩, h.2⟩

/-! ## Para 16: affirmations -/

/-- Para 16(2): the word used in the jurat. -/
def juratWord : SwornKind → String
  | .affidavit => "sworn"
  | .affirmation => "affirmed"

/-- Para 16(1) and para 4.1(1): the opening words. -/
def openingWords : SwornKind → String
  | .affidavit => "state on oath"
  | .affirmation => "do solemnly and sincerely affirm"

/-! ## Paras 17–20: witness statements -/

/-- Para 18.1–18.2: the body of a witness statement. -/
structure StatementBody where
  /-- 18.1: in the witness's own language, in the first person. -/
  ownLanguage : Bool
  firstPerson : Bool
  /-- 18.1(1): full name. -/
  fullName : Bool
  /-- 18.1(2): residence, or for a statement in an occupational capacity, work
  address, position and employer. -/
  addressDetails : Bool
  /-- 18.1(3): occupation or description. -/
  occupation : Bool
  /-- 18.1(4): whether a party or employee of a party. -/
  partyStatus : Bool
  /-- 18.1(5): the process by which it was prepared. -/
  processOfPreparation : Bool
  /-- 18.2(1): own knowledge distinguished from information or belief. -/
  knowledgeDistinguished : Bool
  /-- 18.2(2): sources of information or belief. -/
  sourcesGiven : Bool
  deriving DecidableEq, Repr

def StatementBody.complete (b : StatementBody) : Bool :=
  b.ownLanguage && b.firstPerson && b.fullName && b.addressDetails && b.occupation
    && b.partyStatus && b.processOfPreparation && b.knowledgeDistinguished && b.sourcesGiven

/-- Para 20.2: the statement of truth for a witness statement. -/
def wsStatementOfTruth : String :=
  "I believe that the facts stated in this witness statement are true. I understand that " ++
  "proceedings for contempt of court may be brought against anyone who makes, or causes to be " ++
  "made, a false statement in a document verified by a statement of truth without an honest " ++
  "belief in its truth."

/-- Paras 17–20: what PD 32 requires of a witness statement's form. -/
structure StatementForm where
  marks : CornerMarks
  translated : Bool
  body : StatementBody
  layout : Layout
  /-- 20.1–20.2: the statement of truth, in the witness's own language. -/
  statementOfTruth : Bool
  deriving DecidableEq, Repr

def StatementForm.complies (f : StatementForm) : Bool :=
  f.marks.complete true f.translated && f.body.complete && f.layout.complies && f.statementOfTruth

/-- r 32.8 requires a witness statement to comply with PD 32. Here the
`compliesWithPD32` argument of `properForm` is `StatementForm.complies`. -/
abbrev properFormPD (s : Statement) (f : StatementForm) : Prop :=
  properForm s f.complies

/-- A witness statement on paper with a 2 cm margin is not in proper form
under r 32.8, whatever its contents. -/
theorem narrow_margin_not_proper (s : Statement) (f : StatementForm)
    (h : f.layout.marginMm < 35) : ¬ properFormPD s f := by
  rintro ⟨-, hf, -⟩
  have hl : f.layout.complies = true := by
    simp only [StatementForm.complies, Bool.and_eq_true] at hf
    exact hf.1.2
  simp only [Layout.complies, Bool.and_eq_true, decide_eq_true_eq] at hl
  have := hl.1.1.1.1.1.1.2
  simp only [marginRequiredMm] at this; omega

/-! ## Paras 22–25: alterations, certificates, defects -/

/-- Para 22.1: an alteration to a witness statement must be initialled by the
maker or the authorised person.

[QA pd32-para22-1] Para 22.1 points to "paragraph 21" for the authorised
person; para 21 is omitted, and the authorised person is in r 22.1(9). -/
def wsAlterationInitialled (byMaker byAuthorisedPerson : Bool) : Bool :=
  byMaker || byAuthorisedPerson

/-- Para 24.1: the court officer certifies on the statement, and makes any
deletions, where the court has directed under r 32.13 that the statement or
passages in it are not open to inspection. That direction needs a r 32.13(3)
ground (`Part32.mayDirectNoInspection`). -/
def officerCertifies (directionMade : Bool) : Bool := directionMade

theorem certificate_needs_ground (g : InspectionGrounds) (h : g.any = false) :
    ¬ mayDirectNoInspection g := by
  intro h'; simp_all

/-- Para 25.1: the documents to which the defect rule applies. -/
inductive Evidence
  | affidavit
  | witnessStatement
  | exhibit
  deriving DecidableEq, Repr

/-- Para 25.1: the court's powers where the form does not comply. -/
structure DefectPowers where
  mayRefuseToAdmit : Bool
  mayRefuseCosts : Bool
  deriving DecidableEq, Repr

/-- Para 25.1: the powers exist exactly where the form does not comply with
Part 32 or PD 32. -/
def defectPowers (_e : Evidence) (formComplies : Bool) : DefectPowers :=
  ⟨!formComplies, !formComplies⟩

/-- Para 25.2: permission to file or use a defective document may be obtained
from a judge (r 2.3(1)) of the court where the case is proceeding. -/
def defectiveUsable (formComplies judgePermission : Bool) : Bool :=
  formComplies || judgePermission

/-! ## Para 26: statements of case -/

/-- The parts of a statement of truth. -/
structure StatementOfTruth where
  /-- The statement of belief that the facts are true. -/
  belief : Bool
  /-- The sentence on proceedings for contempt of court. -/
  contemptWarning : Bool
  deriving DecidableEq, Repr

/-- Para 26.2: the form PD 32 gives for a statement of case. -/
def pd32StatementOfCaseForm : StatementOfTruth := ⟨true, false⟩

/-- PD 22 para 2.1: the form for a statement of case (outside this file's
imports; recorded here as data). -/
def pd22StatementOfCaseForm : StatementOfTruth := ⟨true, true⟩

/-- Para 20.2: the form for a witness statement, which has both parts. -/
def wsForm : StatementOfTruth := ⟨true, true⟩

/-- [QA pd32-para26-2] The para 26.2 form lacks the contempt sentence that
PD 22 para 2.1 requires, and that para 20.2 gives for a witness statement. -/
theorem para26_2_short :
    pd32StatementOfCaseForm ≠ pd22StatementOfCaseForm ∧
      pd32StatementOfCaseForm.contemptWarning = false ∧ wsForm.contemptWarning = true := by
  decide

/-- Para 26.1: a verified statement of case may be used as evidence in an
interim application (r 32.6(2)(a)).

[QA pd32-para26-3] Para 26.3 describes r 32.14 as about "a witness
statement"; r 32.14 covers any document verified by a statement of truth,
statements of case included (`Part32.contemptMayBeBrought`). -/
theorem para26_1 (r : Bool) : mayUseAtInterimHearing r true .statementOfCase = true := rfl

/-! ## Para 27: bundles -/

/-- Para 27.2: a document in an agreed bundle is admissible as evidence of its
contents unless the court orders otherwise or a party has given written
notice of objection to it. -/
def agreedBundleDocAdmissible (courtOrdersOtherwise objectionNotice : Bool) : Bool :=
  !courtOrdersOtherwise && !objectionNotice

/-- Para 27.5: the contents of the trial bundle unless the court orders
otherwise. -/
structure TrialBundleContents where
  /-- (a) claim form and all statements of case. -/
  statementsOfCase : Bool
  /-- (b) case summary and/or chronology where appropriate. -/
  summaryOrChronology : Bool
  /-- (c) requests for further information and responses. -/
  furtherInformation : Bool
  /-- (d) witness statements relied on. -/
  witnessStatements : Bool
  /-- (e) witness summaries. -/
  witnessSummaries : Bool
  /-- (f) hearsay notices ([QA pd32-para27-5]: the PD says "under rule 32.2";
  they are given under r 33.2). -/
  hearsayNotices : Bool
  /-- (g) notices under r 33.6 for plans, photographs and the like. -/
  r33_6Notices : Bool
  /-- (h) medical reports and responses. -/
  medicalReports : Bool
  /-- (i) experts' reports and responses. -/
  expertReports : Bool
  /-- (j) any order giving directions on the conduct of the trial. -/
  trialDirections : Bool
  /-- (k) any other necessary documents. -/
  otherNecessary : Bool
  deriving DecidableEq, Repr

def TrialBundleContents.complete (b : TrialBundleContents) : Bool :=
  b.statementsOfCase && b.summaryOrChronology && b.furtherInformation && b.witnessStatements
    && b.witnessSummaries && b.hearsayNotices && b.r33_6Notices && b.medicalReports
    && b.expertReports && b.trialDirections && b.otherNecessary

/-- Paras 27.3 and 27.5: para 27.5 is the "relevant practice direction" of
r 39.5(1)(a). A bundle with every para 27.5 item, and the documents ordered
by the court, is complete under r 39.5(1). -/
def toRule (b : TrialBundleContents) (ordered : Bool) : Part39.TrialBundle :=
  ⟨b.complete, ordered⟩

theorem complete_meets_r39_5 (b : TrialBundleContents) (h : b.complete = true) :
    (toRule b true).complete = true := by
  simp [toRule, Part39.TrialBundle.complete, h]

/-- Para 27.4: the time for filing, as r 39.5(2). -/
abbrev bundleInTime := Part39.bundleInTime

/-- Para 27.8: numbered dividers are needed where the bundle has more than
100 pages. -/
def dividersNeeded (pages : Nat) : Bool := 100 < pages

example : dividersNeeded 100 = false := rfl
example : dividersNeeded 101 = true := rfl

/-- Para 27.13: the party filing the trial bundle supplies identical bundles
"to all the parties to the proceedings and for the use of the witnesses".

Modelling choice: this is counted as one bundle for each other party and one
bundle for the witnesses, besides the bundle filed. -/
def bundlesToSupply (otherParties : Nat) : Nat := otherParties + 1

/-- Para 27.7: who prepares the bundle. -/
inductive Preparer
  /-- The legal representative with conduct for the claimant. -/
  | claimantsRepresentative
  /-- Another party, where the claimant is unrepresented and the court so
  directs. -/
  | otherParty
  /-- The claimant in person. -/
  | claimantInPerson
  deriving DecidableEq, Repr

/-- Para 27.7. -/
def preparer (claimantRepresented courtDirectsOther : Bool) : Preparer :=
  if claimantRepresented then .claimantsRepresentative
  else if courtDirectsOther then .otherParty else .claimantInPerson

/-- Para 27.4A: in the Family Division, FPR PD 27A applies instead of paras
27.5–27.15. -/
def paras27_5to15Apply (familyDivision : Bool) : Bool := !familyDivision

/-! ## Para 29 and Annex 3: video conferencing -/

/-- Annex 3 para 8: the court's permission is needed for any part of the
proceedings to be dealt with by video conference; if all parties consent,
permission may be sought by letter, fax or e-mail. -/
inductive VCFRequest
  | application
  | byLetterOnConsent
  deriving DecidableEq, Repr

def VCFRequest.available (allConsent : Bool) : VCFRequest → Bool
  | .application => true
  | .byLetterOnConsent => allConsent

/-- Annex 3 para 9: the arranging party initially bears the transmission costs
unless the court orders otherwise; the costs are costs of the proceedings. -/
def initialCostBearer (orderOtherwise : Bool) : Option String :=
  if orderOtherwise then none else some "VCF arranging party"

/-- Annex 3 para 11: the recommended arrival time, in minutes after midnight,
20 minutes before the transmission starts. -/
def recommendedArrival (startMinute : Nat) : Nat := startMinute - 20

/-- For a 10:00 start, arrive at 09:40. -/
example : recommendedArrival (10 * 60) = 9 * 60 + 40 := rfl

/-- Annex 3 para 15: a back-up recording at the remote site may be made only
with a direction of the court. -/
def backUpRecordingAllowed (direction : Bool) : Bool := direction

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 27.4 (r 39.5(2)): for a trial starting Monday 15 March 2027 the
3 clear days are Wednesday 10, Thursday 11 and Friday 12 March (the weekend
does not count), so the bundle may be filed from Sunday 7 March to Tuesday
9 March. -/
example : bundleInTime ew (ymd 2027 3 15) (ymd 2027 3 9) := by decide
example : ¬ bundleInTime ew (ymd 2027 3 15) (ymd 2027 3 10) := by decide
example : bundleInTime ew (ymd 2027 3 15) (ymd 2027 3 7) := by decide
example : ¬ bundleInTime ew (ymd 2027 3 15) (ymd 2027 3 6) := by decide

/-- For a trial starting Tuesday 4 January 2028, the New Year bank holiday
(Monday 3 January) and the weekend do not count in the 3 days, so the last
day of the period is Tuesday 28 December 2027 (Wednesday 29 to Friday 31
December are the 3 clear days).

Modelling choice: Tuesday 28 December 2027 is itself a bank holiday (the
substitute day for Boxing Day), so the court office is closed. These examples
count days only. They do not decide whether r 2.8(5) then lets the bundle be
filed on Wednesday 29 December, which leaves only 2 clear days, or whether
the last day on which it can be filed is Friday 24 December. -/
example : bundleInTime ew (ymd 2028 1 4) (ymd 2027 12 28) := by decide
example : ¬ bundleInTime ew (ymd 2028 1 4) (ymd 2027 12 29) := by decide

end PD32
end CPR
