import CPR.Part34.Main

/-!
# Practice Direction 34A: Depositions and Court Attendance by Witnesses

Supplements CPR Part 34.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part34/pd_part34a>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1–1.4   | Issue of a witness summons; correction and re-sealing       | formalised (linked to r 34.2) |
| 2.1–2.4   | Summons in aid of an inferior court or tribunal; setting aside | formalised (linked to r 34.4; 2 days' notice) |
| 3.1–3.4   | Travelling expenses and compensation for loss of time       | formalised (linked to rr 34.6–34.7) |
| 4.1–4.2   | Deposition orders; duties of the party who obtains one      | formalised |
| 4.3–4.7   | Recording the deposition; objections; exhibits; questions   | formalised |
| 4.8–4.11  | Failure to attend or answer; certificate; enforcement       | formalised (linked to r 34.10) |
| 4.12–4.13 | Signing and sending the deposition; examiner's fees         | formalised |
| 5.1–5.9   | Letters of request for depositions abroad                   | formalised (linked to r 34.13) |
| 6.1–6.8   | Depositions in England and Wales for foreign courts         | formalised (linked to rr 34.17–34.19) |
| Annex A   | Draft letter of request                                     | formalised (as a list of contents) |

Counts: 10 formalised, 0 partial, 0 structural, 0 omitted.

## Source check

The rules cited in the practice direction (rr 2.3, 23.10, 34.2(4), 34.4,
34.6(1), 34.7, 34.8, 34.10, 34.13, 34.14, 34.15, 34.17) are current on
legislation.gov.uk to 14 December 2026. Points in the text:

* [QA pd34a-para4-9] Para 4.9 ends "may apply for an order that the deponent
  attend for examination or as may be". Words are missing: r 34.10(2) allows
  an order requiring the person "to attend or to be sworn or to answer any
  question or produce any document, as the case may be".
* [QA pd34a-para4-2] Para 4.2(1) allows the party to "engage a person who
  satisfies the criteria in CPR 34.8 (3) (a) or (c)". r 34.8(3)(a) is "a
  judge" and (c) is "such other person as the court appoints"; neither sets
  criteria that a person could be engaged to satisfy. Para 4.2(3) also has no
  closing full stop.
* [QA pd34a-para5-3] Para 5.3(5) opens a bracket "(see Form PF78 ..." that is
  never closed, and para 5.4 ends with two full stops.
* [QA pd34a-para6-3] Para 6.3(4) ends with a closing quotation mark that has
  no opening one: "a draft order.”".
* [QA pd34a-annex-a] Annex A is headed "Draft Letter of Request (where the
  Taking of Evidence Regulation does not apply)". Since 31 December 2020 the
  Taking of Evidence Regulation (Council Regulation (EC) No 1206/2001) has not
  applied in England and Wales, and Section III of Part 34 (rr 34.22–34.24)
  was omitted by S.I. 2019/521. The qualification has no remaining effect.
* [QA pd34a-annex-a-para2] Para 2 of Annex A, "The names and addresses of the
  representatives or agents of [set out names and addresses of
  representatives of the parties].", has no verb.
* [QA pd34a-fn6] Footnote 6 cites the "Costs in Criminal Cases General
  Regulations 1986"; the title is the Costs in Criminal Cases (General)
  Regulations 1986.
* [QA pd34a-footnotes] Footnotes 7, 9, 10 and 11 have no reference mark in
  the text of the page.
* [QA pd34a-page-link] Above the heading "This Practice Direction
  supplements CPR Part 34" the page shows a link whose text is "pd_part34b",
  pointing to the PD 34B page.
* [QA pd34a-para5-3-timing] Para 5.3 says that the documents a party "must
  file with their application notice are set out in rule 34.13(6)".
  r 34.13(6) requires those documents to be filed "If the High Court makes
  an order for the issue of a letter of request", by "the party who sought
  the order" (`LetterApplication`).
* [QA pd34a-fn18] Footnote 18, against the statement in para 5.1 that "the
  High Court may order the issue of a letter of request", cites "Rule
  34.13(1)". Since 1 January 2004 (S.I. 2003/2113 r 7) that power is in
  r 34.13(1A); r 34.13(1) says when the rule applies (`only_high_court`).
* [QA pd34a-model-form] r 34.17(2)(b)(i) refers to the Model Form published
  by the Permanent Bureau of the Hague Conference on Private International
  Law, "which is annexed to Practice Direction 34A". The page has one annex,
  Annex A, the draft letter of request for evidence to be taken abroad
  (`ForeignApplication`).

r 2.8 applies to the period in para 2.4: 2 days is a period of 5 days or
less, so Saturdays, Sundays, bank holidays, Christmas Day and Good Friday do
not count (r 2.8(4)).
-/

namespace CPR
namespace PD34A

open Date Part02 Part34

/-! ## Paras 1.1–1.4: witness summonses -/

/-- Para 1.1 (r 34.2(1), (4)): what a summons requires. A summons may require
attendance, production, or both, so the requirements are a list that must
not be empty and must not repeat. -/
abbrev requirementsValid (rs : List Requirement) : Prop := rs ≠ [] ∧ rs.Nodup

example : requirementsValid [.attend, .produce] := by decide
example : ¬ requirementsValid [] := by decide

/-- Para 1.2: the number of copies filed for sealing; one stays on the court
file. -/
def copiesForSealing : Nat := 2

/-- Para 1.3: a mistake in the name or address of the person named may be
corrected only before the summons is served. -/
def mayCorrect (served : Bool) : Bool := !served

/-- Para 1.4: the marking on a corrected summons, which the court re-seals. -/
def amendedMark : String := "Amended and Re-Sealed"

/-! ## Paras 2.1–2.4: summonses in aid of an inferior court or tribunal -/

/-- Para 2.1: where a summons in aid may be issued. -/
inductive Court
  | highCourt
  | countyCourt
  deriving DecidableEq, Repr

/-- Para 2.1 (r 34.4(1), (3)): a summons may be issued in either court in aid
of a body that has no power to issue its own. -/
abbrev mayIssueInAidIn (_c : Court) (hasOwnSummonsPower : Bool) : Prop :=
  mayIssueInAid hasOwnSummonsPower

/-- Para 2.3: who hears an application to set aside a summons in aid. -/
inductive Hearer
  | masterRCJ
  | districtJudgeDistrictRegistry
  | districtJudge
  deriving DecidableEq, Repr

/-- Para 2.3: the hearer, by court and (in the High Court) by venue. -/
def hearer : Court → (atRCJ : Bool) → Hearer
  | .highCourt, true => .masterRCJ
  | .highCourt, false => .districtJudgeDistrictRegistry
  | .countyCourt, _ => .districtJudge

/-- Para 2.4: unless the court otherwise directs, the applicant gives the
party who issued the summons at least 2 days' notice of the application to
set aside. Notice given on day `notice` is in time for a hearing on day
`hearing` if 2 clear days lie between them, not counting weekends and bank
holidays (r 2.8(4)).

Modelling choice: para 2.4 does not say from which event the 2 days are
counted back. The model counts them back from the hearing of the
application. -/
abbrev setAsideNoticeInTime (cal : Calendar) (hearing notice : Date) : Prop :=
  atLeastDaysBefore cal 2 hearing notice

/-- Para 2.2 (r 34.4(2)): only the issuing court sets aside a summons in aid. -/
theorem only_issuing_court : maySetAsideInAid false = false := rfl

/-! ## Paras 3.1–3.4: expenses and compensation -/

/-- Paras 3.2(2)–3.3: the compensation for loss of time. It is the sum for the
period of lost earnings or benefit, based on the sums payable to witnesses at
the Crown Court, or a lesser sum if it is proved that the witness will lose
less. Amounts in pence. -/
def compensation (crownCourtRate : Nat) (provedLoss : Option Nat) : Nat :=
  match provedLoss with
  | some l => min l crownCourtRate
  | none => crownCourtRate

/-- The compensation never exceeds the Crown Court figure. -/
theorem compensation_le (r : Nat) (p : Option Nat) : compensation r p ≤ r := by
  cases p <;> simp [compensation, Nat.min_le_right]

/-- Para 3.2(2): "such lesser sum" allows a reduction, never an increase,
even where the proved loss is greater. -/
example : compensation 9000 (some 12000) = 9000 := rfl
example : compensation 9000 (some 4000) = 4000 := rfl

/-- Paras 3.1–3.3 fill in r 34.7: the money offered at service is sufficient
where it covers reasonable travel and the para 3.2(2) compensation. -/
abbrev offerSufficient (m : ConductMoney) (reasonableTravel crownCourtRate : Nat)
    (provedLoss : Option Nat) : Prop :=
  m.sufficient reasonableTravel (compensation crownCourtRate provedLoss)

/-- Para 3.2: where the court serves, the issuing party deposits the sums with
the court (r 34.6(2)); para 3.4: where the party serves, it must first notify
the court in writing (r 34.6(1)) and offer the sums at service. -/
inductive MoneyRoute
  | depositWithCourt
  | offerAtService
  deriving DecidableEq, Repr

def moneyRoute (indicatedInWriting : Bool) : MoneyRoute :=
  match server indicatedInWriting with
  | .court => .depositWithCourt
  | .party => .offerAtService

/-- The para 3.2 deposit is needed exactly where r 34.6(2) requires one. -/
theorem deposit_iff (b : Bool) :
    (moneyRoute b = .depositWithCourt) ↔ depositRequired b = true := by
  cases b <;> decide

/-! ## Paras 4.1–4.13: depositions in England and Wales -/

/-- Para 4.2: what the party who obtains an order for examination before an
examiner of the court must do. -/
structure ObtainingPartyDuties where
  /-- 4.2(1): applied to the Foreign Process Section for an examiner, or
  engaged one ([QA pd34a-para4-2]). -/
  examinerArranged : Bool
  /-- 4.2(2): gave the examiner copies of the documents needed to inform the
  examiner of the issues. -/
  documentsProvided : Bool
  /-- 4.2(3): paid the deponent's travelling expenses and compensation. -/
  deponentPaid : Bool
  deriving DecidableEq, Repr

def ObtainingPartyDuties.complete (d : ObtainingPartyDuties) : Bool :=
  d.examinerArranged && d.documentsProvided && d.deponentPaid

/-- Para 4.2(1): an examiner allocated by the Foreign Process Section is an
examiner of the court (r 34.15), who must be a barrister or solicitor-advocate
of at least three years (r 34.15(2), `Part34.eligibleExaminer`).

[QA pd34a-para4-2] The para's alternative, a person "who satisfies the
criteria in CPR 34.8 (3) (a) or (c)", refers to "a judge" and to "such other
person as the court appoints", which are not criteria. -/
theorem allocated_examiner_qualified (p : Profession) (y : Nat) (h : eligibleExaminer p y) :
    3 ≤ y := h.2

/-- Para 4.3: how the deposition is recorded. -/
structure Recording where
  /-- The court or examiner permits audio or video recording. -/
  audioOrVideo : Bool
  /-- Recorded in writing by the examiner or a shorthand writer or
  stenographer. -/
  inWriting : Bool
  /-- 4.4: word for word. -/
  verbatim : Bool
  deriving DecidableEq, Repr

/-- Para 4.3: a written record is always needed; audio or video is extra. -/
def Recording.complies (r : Recording) : Bool := r.inWriting

theorem video_alone_not_enough : (Recording.mk true false true).complies = false := rfl

/-- Para 4.5: the record of an objection to a question. -/
structure ObjectionRecord where
  /-- 4.5(1)(a) the question. -/
  question : Bool
  /-- 4.5(1)(b) the nature of and grounds for the objection. -/
  grounds : Bool
  /-- 4.5(1)(c) any answer given. -/
  answer : Bool
  /-- 4.5(2) the examiner's opinion on validity, recorded. -/
  examinerOpinion : Bool
  deriving DecidableEq, Repr

def ObjectionRecord.complete (o : ObjectionRecord) : Bool :=
  o.question && o.grounds && o.answer && o.examinerOpinion

/-- Para 4.5: the court, not the examiner, decides whether the objection is
valid and any question of costs arising. -/
inductive Decider
  | court
  | examiner
  deriving DecidableEq, Repr

def objectionDecidedBy : Decider := .court

/-- Para 4.6: what is done with a document or exhibit. -/
structure Exhibit where
  /-- (1) the examiner has marked it with an identifying number or letter. -/
  marked : Bool
  /-- (2) it is preserved by the party who obtained the order or that party's
  legal representative, or as the court or the examiner directs. -/
  preserved : Bool
  deriving DecidableEq, Repr

def Exhibit.complies (e : Exhibit) : Bool := e.marked && e.preserved

/-- Para 4.7: the matters on which the examiner may put a question to the
deponent. -/
inductive ExaminerQuestion
  /-- (1) the meaning of any of the deponent's answers. -/
  | meaningOfAnswer
  /-- (2) any matter arising in the course of the examination. -/
  | matterArising
  deriving DecidableEq, Repr

/-- Para 4.8 (r 34.10(1)): the defaults the examiner certifies. -/
def certifiable : Default → Bool := fun _ => true

/-- Paras 4.8–4.9 (r 34.10(1)–(3)): the obtaining party files the certificate
and may then apply, without notice, for an order.

[QA pd34a-para4-9] Para 4.9 breaks off after "or as may be"; the orders
available are those in r 34.10(2). -/
abbrev mayApplyAfterDefault (d : Default) (certificateFiled : Bool) : Prop :=
  mayApplyToEnforce d true certificateFiled

theorem para4_9_needs_filing (d : Default) : ¬ mayApplyAfterDefault d false :=
  certificate_first d true

/-- Para 4.9: the application may be made without notice (r 34.10(3)). -/
theorem para4_9_without_notice : enforcementWithoutNotice = true := rfl

/-- Para 4.12: the deposition as finished by the examiner. -/
structure Deposition where
  /-- (1) signed by the examiner. -/
  signedByExaminer : Bool
  /-- Whether the deposition has amendments. -/
  amended : Bool
  /-- (2) amendments initialled by the examiner and the deponent. -/
  amendmentsInitialled : Bool
  /-- (3)(a) endorsed with the time the examination took. -/
  timeEndorsed : Bool
  /-- Whether the deponent refused to sign. -/
  deponentRefusedToSign : Bool
  /-- (3)(b) endorsed with any refusal to sign and its reasons. -/
  refusalEndorsed : Bool
  /-- (4) sent by the examiner to the court where the proceedings are, for
  the court file. -/
  sentToCourt : Bool
  deriving DecidableEq, Repr

def Deposition.complete (d : Deposition) : Bool :=
  d.signedByExaminer && (!d.amended || d.amendmentsInitialled) && d.timeEndorsed
    && (!d.deponentRefusedToSign || d.refusalEndorsed) && d.sentToCourt

/-- Para 4.12(4) with r 34.14(2): the examiner sends the deposition to the court
only once the fee is paid. -/
def depositionSent (fees : ExaminerFees) : Bool := mustSendDeposition fees

/-- Para 4.12(4) needs the fee: an unpaid examiner need not send the deposition
(para 4.13, r 34.14). -/
theorem unpaid_not_sent : depositionSent ⟨false, false, false⟩ = false := rfl

/-! ## Paras 5.1–5.9: depositions abroad for use in England and Wales -/

/-- Para 5.3: the documents filed with the application notice, which are the
r 34.13(6) package and a draft order.

[QA pd34a-para5-3-timing] r 34.13(6) requires its documents to be filed once
the High Court has made the order; para 5.3 requires them with the
application notice. -/
structure LetterApplication where
  package : FilingPackage
  draftOrder : Bool
  deriving DecidableEq, Repr

/-- Para 5.3: the filing is complete. -/
abbrev LetterApplication.complete (a : LetterApplication) (englishOfficial pdExempts : Bool) :
    Prop :=
  a.package.complete englishOfficial pdExempts ∧ a.draftOrder = true

/-- Para 5.3 adds only the draft order to r 34.13(6). -/
theorem para5_3_extends_rule (a : LetterApplication) (e p : Bool) (h : a.complete e p) :
    a.package.complete e p := h.1

/-- Para 5.3(4): no translation where the deponent is in a country of which
English is an official language (r 34.13(7)). -/
theorem para5_3_4 (p : Bool) : translationNeeded true p = false := rfl

/-- Para 5.5: the application is dealt with by the Senior Master of the King's
Bench Division, who signs the letter of request. The order can only come from
the High Court (r 34.13(1A)).

[QA pd34a-fn18] Footnote 18 to para 5.1 cites r 34.13(1) for this power. -/
theorem only_high_court (b : Bool) (p : Part34.Court) :
    ¬ mayOrderLetterOfRequest .countyCourt b p := county_court_cannot b p

/-- Para 5.8: who may be appointed as a special examiner under r 34.13(4). -/
inductive SpecialExaminer
  | britishConsul
  | consulGeneral
  | consulDeputy
  | other
  deriving DecidableEq, Repr

/-- Para 5.8: a consular officer may be the special examiner if there is a
Civil Procedure Convention with the country providing for taking evidence,
or with the consent of the Secretary of State. -/
def SpecialExaminer.allowed (convention consent : Bool) : SpecialExaminer → Bool
  | .other => true
  | _ => convention || consent

/-- Para 5.9: paras 4.1 to 4.12 apply to depositions taken abroad; para 6.8:
paras 4.2 to 4.12 apply to depositions for foreign courts. -/
def section4ParasApplied : Bool → List String
  | true => ["4.1", "4.2", "4.3", "4.4", "4.5", "4.6", "4.7", "4.8", "4.9", "4.10", "4.11", "4.12"]
  | false => ["4.2", "4.3", "4.4", "4.5", "4.6", "4.7", "4.8", "4.9", "4.10", "4.11", "4.12"]

theorem para4_1_only_abroad : "4.1" ∉ section4ParasApplied false := by decide

/-! ## Paras 6.1–6.8: depositions for foreign courts -/

/-- Para 6.3: what an application under r 34.17 must include or exhibit.

[QA pd34a-model-form] r 34.17(2)(b)(i) allows the application to be made by
a Letter of Request using the Hague Conference Model Form, "which is annexed
to Practice Direction 34A". The page has no such annex. -/
structure ForeignApplication where
  /-- (1) a statement of the issues. -/
  issues : Bool
  /-- (2) a list of questions or their subject matter. -/
  questions : Bool
  /-- Whether the documents in (1) and (2) are in a language other than
  English. -/
  notInEnglish : Bool
  /-- (3) a translation into English, if necessary. -/
  translation : Bool
  /-- Whether the application is by Part 23 notice under r 34.17(2)(a). -/
  byPart23 : Bool
  /-- (4) a draft order, for a Part 23 application. -/
  draftOrder : Bool
  deriving DecidableEq, Repr

def ForeignApplication.complete (a : ForeignApplication) : Bool :=
  a.issues && a.questions && (!a.notInEnglish || a.translation) && (!a.byPart23 || a.draftOrder)

/-- Para 6.3(4): a letter of request routed through r 34.17(2)(b) needs no draft
order. -/
example : (ForeignApplication.mk true true false false false false).complete = true := rfl

/-- Para 6.4: a request the Senior Master sends to the Treasury Solicitor. -/
inductive TreasurySolicitorRequest
  /-- (1)(a) forwarded by the Secretary of State with a recommendation that
  effect be given without an application. -/
  | recommended
  /-- (1)(b) received under a Civil Procedure Convention where no person is
  named as applicant. -/
  | conventionNoApplicant
  deriving DecidableEq, Repr

/-- Para 6.4(2): the Treasury Solicitor may apply for an order under the 1975
Act only with the consent of the Treasury. -/
def treasurySolicitorMayApply (_r : TreasurySolicitorRequest) (treasuryConsent : Bool) : Bool :=
  treasuryConsent

/-- Para 6.5: what must be served on the deponent. -/
structure DeponentService where
  /-- The order for the deponent to attend and be examined. -/
  order : Bool
  /-- The evidence on which the order was made. -/
  evidence : Bool
  deriving DecidableEq, Repr

def DeponentService.complete (s : DeponentService) : Bool := s.order && s.evidence

/-- Para 6.7: the applicant for the order makes the arrangements for the
examination (a specified time and place, before an examiner of the court or
such other person as the court may appoint), and the Senior Master approves
them. -/
def arrangementsSettled (madeByApplicant approvedBySeniorMaster : Bool) : Bool :=
  madeByApplicant && approvedBySeniorMaster

/-- Para 6.8 with r 34.19(1): the examiner sends the deposition to the Senior
Master, who sends it on under r 34.19(2) (`Part34.depositionRecipient`). -/
inductive DepositionHolder
  | seniorMaster
  | courtOfProceedings
  deriving DecidableEq, Repr

/-- Para 4.12(4) for domestic depositions; para 6.8 for foreign ones. -/
def firstRecipient (forForeignCourt : Bool) : DepositionHolder :=
  if forForeignCourt then .seniorMaster else .courtOfProceedings

/-! ## Annex A: draft letter of request -/

/-- Annex A: the contents of the draft letter of request. -/
structure LetterOfRequest where
  /-- 1: the claim, its title and number, and the parties. -/
  claimDetails : Bool
  /-- 2: the representatives or agents of the parties
  ([QA pd34a-annex-a-para2]). -/
  representatives : Bool
  /-- 3: the nature of the claim, relief sought and summary of facts. -/
  natureOfClaim : Bool
  /-- 4: the witnesses' names and addresses. -/
  witnesses : Bool
  /-- 5: examination on oath, or as local law provides. -/
  onOath : Bool
  /-- 6: either annexed questions or the details of evidence sought, with any
  documents identified. -/
  questionsOrSubject : Bool
  /-- 7: request to inform of the date and place. -/
  notification : Bool
  /-- 8: request to reduce evidence to writing and return it to the Senior
  Master. -/
  returnToSeniorMaster : Bool
  deriving DecidableEq, Repr

def LetterOfRequest.complete (l : LetterOfRequest) : Bool :=
  l.claimDetails && l.representatives && l.natureOfClaim && l.witnesses && l.onOath
    && l.questionsOrSubject && l.notification && l.returnToSeniorMaster

/-- Para 5.3(1): the draft letter filed under r 34.13(6)(a)(i) is in the
Annex A form. -/
def draftLetterFiled (l : LetterOfRequest) : Bool := l.complete

/-- [QA pd34a-annex-a] The heading's qualification refers to the Taking of
Evidence Regulation, which has not applied since 31 December 2020, so the
Annex A form is used for every country. -/
def annexAApplies (_country : String) : Bool := true

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 2.4: for a hearing on Friday 12 March 2027, notice given on Tuesday
9 March leaves Wednesday 10 and Thursday 11 as the 2 clear days. Notice on
Wednesday 10 March is too late. -/
example : setAsideNoticeInTime ew (ymd 2027 3 12) (ymd 2027 3 9) := by decide
example : ¬ setAsideNoticeInTime ew (ymd 2027 3 12) (ymd 2027 3 10) := by decide

/-- For a hearing on Tuesday 30 March 2027, Good Friday (26 March), the weekend
and Easter Monday (29 March) do not count, so notice must be given by
Tuesday 23 March. -/
example : setAsideNoticeInTime ew (ymd 2027 3 30) (ymd 2027 3 23) := by decide
example : ¬ setAsideNoticeInTime ew (ymd 2027 3 30) (ymd 2027 3 24) := by decide
example : lastDayBefore ew 2 (ymd 2027 3 30) = some (ymd 2027 3 23) := by decide

/-- For a hearing on Tuesday 4 January 2028, the New Year bank holiday (Monday
3 January) and the weekend do not count, so the 2 clear days are Thursday 30
and Friday 31 December 2027 and notice must be given by Wednesday 29
December. -/
example : lastDayBefore ew 2 (ymd 2028 1 4) = some (ymd 2027 12 29) := by decide

end PD34A
end CPR
