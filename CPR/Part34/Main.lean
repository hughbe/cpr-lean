import CPR.Part02.Time

/-!
# CPR Part 34: witnesses, depositions and evidence for foreign courts

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/34>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part34>
(page "Updated: Sunday, 1 October 2023").

## Section I: witnesses and depositions

| Rule | Subject | Status |
|---|---|---|
| r 34.1 | Scope of this Section | structural ("hearing" includes the trial) |
| r 34.2 | Witness summonses | formalised (kinds; one witness per summons; production dates; (5) limit on early production); (2) practice form as a flag |
| r 34.3 | Issue of a witness summons | formalised (issue date; the three permission cases incl. the 7-day rule; issuing court); (4) structural |
| r 34.4 | Witness summons in aid of inferior court or tribunal | formalised |
| r 34.5 | Time for serving a witness summons | formalised (7-day binding rule; court direction; duration) |
| r 34.6 | Who is to serve a witness summons | formalised |
| r 34.7 | Travelling expenses and compensation for loss of time | formalised (in pence; the PD 34A sum is a parameter here, which `PD34A.compensation` in `CPR/PD/PD34A.lean` computes; `PD34A.offerSufficient` applies it) |
| r 34.7A | Fines under s 55 County Courts Act 1984 | formalised (when the power exists) |
| r 34.8 | Evidence by deposition | formalised (who may examine; contents of the order; conduct money); (4), (7) structural |
| r 34.9 | Conduct of examination | formalised (examining unnamed persons; record; distribution of copies); (3) structural |
| r 34.10 | Enforcing attendance of witness | formalised |
| r 34.11 | Use of deposition at a hearing | formalised (default admissibility; 21-day notice); (4) structural |
| r 34.12 | Restrictions on use of asset depositions | formalised |
| r 34.13 | Letter of request (deponent out of the jurisdiction) | formalised (power; filing package; translation exception) |
| r 34.13A | Letter of request: Proceeds of Crime Act 2002 | formalised |
| r 34.14 | Fees and expenses of examiner of the court | formalised |
| r 34.15 | Examiners of the court | formalised (qualification) |

## Section II: evidence for foreign courts

| Rule | Subject | Status |
|---|---|---|
| r 34.16 | Scope and interpretation | structural |
| r 34.17 | Application for order | formalised (court; without notice; the three routes) |
| r 34.18 | Examination | formalised (who may examine; default application of rr 34.9–34.10) |
| r 34.19 | Dealing with deposition | formalised (where it goes; certificate contents; onward transmission) |
| r 34.20 | Claim to privilege | formalised (who may compel; separation; destination after the foreign ruling) |
| r 34.21 | Order under 1975 Act as applied by Patents Act 1977 | formalised (what an EPO officer may be permitted to do) |

## Section III

Section III ("Taking of evidence—Member States of the European Union",
rr 34.22–34.24) was omitted on 31.12.2020 by S.I. 2019/521, reg 12(6) (as
amended by S.I. 2020/1493). legislation.gov.uk shows the Section heading and
the three rule headings with dotted lines. justice.gov.uk does not show the
Section. Status: revoked.

Counts: formalised 20 (34.2–34.15 incl. 34.7A and 34.13A, 34.17–34.21),
partial 0, structural 2 (34.1, 34.16), omitted 0; Section III revoked.

The facts needed from Part 23 (applications) and Part 32 (witness
statements) are plain fields: the r 34.17(2)(a) Part 23 application notice
with written evidence (`part23Supported`) and the r 34.8(7) order to serve a
witness statement or summary (`DepositionOrder.wsOrdered`).

## Source check

The legislation.gov.uk text,
<https://www.legislation.gov.uk/uksi/1998/3132/part/34>, is up to date with all
changes in force on or before 14 December 2026 (the "outstanding changes"
box lists only r 77.1A(c) and r 77.2A, S.I. 2026/97, outside Part 34).
rr 34.1–34.21, including r 34.7A and r 34.13A, are on both sites, and
r 34.13(1)(b) and the EU words in r 34.16(1), omitted by S.I. 2019/521, are
absent from both. Differences on justice.gov.uk:

* [QA r34-16-2] The page prints the r 34.16(2) definition of "the Hague
  Evidence Convention" without its letter "(b)", without the "and" at the
  end of (a), and with an unbalanced quotation mark ("the Hague Evidence
  Convention” means ..."); its footnote says that S.I. 2019/521 omitted that
  sub-paragraph. legislation.gov.uk shows it in force as r 34.16(2)(b), with
  "; and" and (b) inserted by S.I. 2020/747 r 9(3) (31.12.2020, immediately
  after the S.I. 2019/521 amendments). No effect on the model.
* [QA b3-part34] justice.gov.uk runs footnote numbers into the text
  ("20023", "Section5"), has "or to produce a document" in r 34.1(1)(a)
  where legislation.gov.uk has "or produce a document", and does not show
  the headings of the omitted Section III.

## Points in the official text

The same on both sites unless stated:

* [QA r34-17-2-b-ii] r 34.17(2)(b)(ii) provides for "a Letter of Request
  submitted via the Foreign and Commonwealth Office" (r 34.17 as substituted
  by S.I. 2020/747 r 9(4) from 31 December 2020). The department had become
  the Foreign, Commonwealth and Development Office in September 2020. See
  `ApplicationRoute`.
* [QA part34-contents] On legislation.gov.uk the contents table lists
  r 34.1 as "Scope of this Part", r 34.14 as "Fees and expenses of examiner"
  and r 34.16 as "Interpretation"; the body headings are "Scope of this
  Section", "Fees and expenses of examiner of the court" and "Scope and
  interpretation". The table has no entry for r 34.13A, "Letter of request –
  Proceeds of Crime Act 2002" (inserted by S.I. 2003/3361 r 6, 1 February
  2004), and no heading for Section I, although it has one for Section II.
  The contents table on justice.gov.uk has the Section I heading, the
  r 34.13A entry and the three body headings.
* [QA r34-19-2-b-ii] r 34.19(2)(b)(ii) refers to a request "sent to the
  Senior Master by another person in accordance with a Civil Procedure
  Convention". Part 34 does not define "Civil Procedure Convention".
  r 6.31(c) defines it "For the purposes of this Section" (Section IV of
  Part 6) as a Convention "regarding service out of the jurisdiction". See
  `Recipient`.
-/

namespace CPR
namespace Part34

open Date Part02

/-! ## r 34.1: scope -/

/-- r 34.1(2): in Section I "hearing" includes the trial. -/
inductive Hearing where
  | trial
  | other
  deriving DecidableEq, Repr

/-- r 34.1(1): what Section I provides for. -/
inductive Section1Purpose where
  /-- (a) requiring a person to attend court to give evidence or produce a
  document. -/
  | compelAttendance
  /-- (b) obtaining evidence before a hearing for use at the hearing. -/
  | depositionBeforeHearing
  deriving DecidableEq, Repr

/-! ## r 34.2: witness summonses -/

/-- r 34.2(1): what a summons requires. -/
inductive Requirement where
  /-- (a) attend court to give evidence. -/
  | attend
  /-- (b) produce documents to the court. -/
  | produce
  deriving DecidableEq, Repr

/-- r 34.2(4): when documents are to be produced. -/
inductive ProductionDate where
  /-- (a) on the date fixed for a hearing. -/
  | hearingDate
  /-- (b) on such date as the court may direct. -/
  | courtDirected (d : Date)
  deriving DecidableEq, Repr

/-- A witness summons. -/
structure Summons where
  /-- r 34.2(3): the witnesses named (there must be exactly one). -/
  witnesses : List String
  requirement : Requirement
  /-- r 34.2(4): for a production summons, when documents are to be
  produced. -/
  production : ProductionDate
  /-- r 34.2(2): in the relevant practice form. -/
  inPracticeForm : Bool
  /-- r 34.2(5): for documents to be produced before the hearing, whether
  every such document is one the witness could be required to produce at the
  hearing. -/
  earlyDocsProducibleAtHearing : Bool
  deriving DecidableEq, Repr

/-- r 34.2(2)–(5): the summons is in proper form.

Modelling choice: r 34.2(5) applies only where the court directs a production
date (r 34.2(4)(b)) before the hearing; production on the hearing date is
always within it. -/
abbrev Summons.wellFormed (s : Summons) (hearingDate : Date) : Prop :=
  s.witnesses.length = 1 ∧ s.inPracticeForm = true ∧
    match s.production with
    | .hearingDate => True
    | .courtDirected d => hearingDate.num ≤ d.num ∨ s.earlyDocsProducibleAtHearing = true

/-- r 34.2(3): a single summons cannot name two witnesses. -/
theorem one_witness_per_summons (s : Summons) (h : Date) (a b : String)
    (hw : s.witnesses = [a, b]) : ¬ s.wellFormed h := by
  rintro ⟨h1, -⟩; simp [hw] at h1

/-! ## r 34.3: issue of a witness summons -/

/-- The facts relevant to issue. -/
structure IssueFacts where
  /-- r 34.3(1): the date entered on the summons by the court (the issue
  date). -/
  issuedOn : Date
  /-- The date fixed for the trial, if one is fixed. -/
  trialDate : Option Date
  /-- The summons is for the trial (not another hearing). -/
  forTrial : Bool
  /-- The witness is required to attend (or produce) on the date fixed for the
  trial. -/
  onTrialDate : Bool
  deriving Repr

/-- r 34.3(2)(a): the summons is issued less than 7 days before the date of
the trial.

Modelling choice: "less than 7 days before" is the negation of "at least 7
days before" in the clear-days sense of r 2.8(3). -/
abbrev IssueFacts.late (cal : Calendar) (f : IssueFacts) : Prop :=
  match f.trialDate with
  | some t => ¬ atLeastDaysBefore cal 7 t f.issuedOn
  | none => False

/-- r 34.3(2): permission of the court is needed. -/
abbrev IssueFacts.permissionNeeded (cal : Calendar) (f : IssueFacts) : Prop :=
  f.late cal ∨ f.onTrialDate = false ∨ f.forTrial = false

/-- r 34.3(2)(a) in arithmetic form: a summons is "late" iff it is issued
later than 8 days before the trial date. -/
theorem late_iff (cal : Calendar) (i t : Date) (b c : Bool) :
    IssueFacts.late cal ⟨i, some t, b, c⟩ ↔ t.num < i.num + 8 := by
  simp only [IssueFacts.late, atLeastDaysBefore_long cal (by decide : 5 < 7)]
  omega

/-- A summons for the trial, on the trial date, issued with 7 clear days to
spare, needs no permission. -/
theorem no_permission_needed (cal : Calendar) (i t : Date) (h : i.num + 8 ≤ t.num) :
    ¬ IssueFacts.permissionNeeded cal ⟨i, some t, true, true⟩ := by
  rintro (h' | h' | h')
  · rw [late_iff] at h'; omega
  · cases h'
  · cases h'

/-- r 34.3(2)(c): a summons for any hearing other than the trial always needs
permission. -/
theorem nontrial_needs_permission (cal : Calendar) (f : IssueFacts) (h : f.forTrial = false) :
    f.permissionNeeded cal :=
  Or.inr (Or.inr h)

/-- r 34.3(3): the courts that may issue. -/
inductive IssuingCourt where
  /-- (a) the court where the case is proceeding. -/
  | caseCourt
  /-- (b) the court where the hearing in question will be held. -/
  | hearingCourt
  /-- Any other court. -/
  | other
  deriving DecidableEq, Repr

def IssuingCourt.mayIssue : IssuingCourt → Bool
  | .caseCourt | .hearingCourt => true
  | .other => false

/-! ## r 34.4: summons in aid of an inferior court or tribunal -/

/-- r 34.4(3): an inferior court or tribunal is one without power to issue a
witness summons in its own proceedings. -/
def isInferior (hasOwnSummonsPower : Bool) : Bool := !hasOwnSummonsPower

/-- r 34.4(1): the court may issue a summons in aid of the body. -/
abbrev mayIssueInAid (hasOwnSummonsPower : Bool) : Prop := isInferior hasOwnSummonsPower = true

/-- r 34.4 does not apply to a tribunal that can summon its own
witnesses. -/
theorem no_aid_if_own_power : ¬ mayIssueInAid true := by decide

/-- r 34.4(2): "The court which issued the witness summons under this rule
may set it aside."

Modelling choice: the rule gives the power to the issuing court and to no
other, so the function is false for any other court. -/
def maySetAsideInAid (isIssuingCourt : Bool) : Bool := isIssuingCourt

/-! ## r 34.5: time for serving a witness summons -/

/-- Service facts. -/
structure Service where
  servedOn : Date
  /-- The date on which the witness is required to attend. -/
  attendanceDate : Date
  /-- r 34.5(2): the court has directed the summons will bind despite short
  service. -/
  shortServiceDirection : Bool
  deriving Repr

/-- r 34.5(1)–(2): the summons is binding. -/
abbrev Service.binding (cal : Calendar) (s : Service) : Prop :=
  atLeastDaysBefore cal 7 s.attendanceDate s.servedOn ∨ s.shortServiceDirection = true

/-- r 34.5(1) in arithmetic form. -/
theorem binding_iff (cal : Calendar) (s : Service) :
    s.binding cal ↔ s.servedOn.num + 8 ≤ s.attendanceDate.num ∨ s.shortServiceDirection = true := by
  rw [Service.binding, atLeastDaysBefore_long cal (by decide)]

/-- Short service without a direction does not bind. -/
theorem short_service_not_binding (cal : Calendar) (s : Service)
    (h : s.attendanceDate.num < s.servedOn.num + 8) (hd : s.shortServiceDirection = false) :
    ¬ s.binding cal := by
  rw [binding_iff]; rintro (h' | h')
  · omega
  · simp_all

/-- r 34.5(3): a binding summons to give evidence binds on every day from the
attendance date until the conclusion of the hearing.

Modelling choice: r 34.5(3) does not cover a summons to produce documents.
The model treats one as binding on the date for production only. -/
abbrev Service.bindsOn (cal : Calendar) (s : Service) (r : Requirement) (hearingEnds day : Date) :
    Prop :=
  s.binding cal ∧
    match r with
    | .attend => s.attendanceDate.num ≤ day.num ∧ day.num ≤ hearingEnds.num
    | .produce => day = s.attendanceDate

/-- A binding attendance summons binds on the last day of a multi-day
hearing. -/
theorem binds_last_day (cal : Calendar) (s : Service) (e : Date) (hb : s.binding cal)
    (he : s.attendanceDate.num ≤ e.num) : s.bindsOn cal .attend e e :=
  ⟨hb, he, Nat.le_refl _⟩

/-! ## r 34.6: who serves -/

/-- r 34.6(1): who is to serve the summons. -/
inductive Server where
  | court
  | party
  deriving DecidableEq, Repr

/-- r 34.6(1): the court serves unless the party indicated in writing, when
asking for issue, that it wishes to serve. -/
def server (indicatedInWritingAtRequest : Bool) : Server :=
  if indicatedInWritingAtRequest then .party else .court

/-- r 34.6(2): where the court serves, the party must deposit the r 34.7
money in the court office. -/
def depositRequired (indicatedInWritingAtRequest : Bool) : Bool :=
  server indicatedInWritingAtRequest == .court

/-- An oral indication is not enough: the default is service by the court,
with the deposit. -/
theorem default_court_service : server false = .court ∧ depositRequired false = true :=
  ⟨rfl, rfl⟩

/-! ## r 34.7: travelling expenses and compensation for loss of time -/

/-- Money offered or paid to the witness at the time of service (pence). -/
structure ConductMoney where
  travel : Nat
  lossOfTime : Nat
  deriving DecidableEq, Repr

/-- r 34.7: the money offered or paid at service is enough. `reasonableTravel`
is the sum reasonably sufficient for travel to and from court;
`pdCompensation` is the sum specified in PD 34A, a parameter here.
PD 34A is modelled in `CPR/PD/PD34A.lean`, where `PD34A.compensation`
computes the sum and `PD34A.offerSufficient` supplies it to this predicate.

Modelling choice: "reasonably sufficient" is modelled as at least a figure
the court would treat as reasonable, supplied as a parameter. Rule 34.7 does
not say what happens if the money is not offered; the model keeps this
separate from the r 34.5 binding test (see `properlyServed`). -/
abbrev ConductMoney.sufficient (m : ConductMoney) (reasonableTravel pdCompensation : Nat) : Prop :=
  reasonableTravel ≤ m.travel ∧ pdCompensation ≤ m.lossOfTime

/-- Service that is both binding under r 34.5 and accompanied by the r 34.7
money. -/
abbrev properlyServed (cal : Calendar) (s : Service) (m : ConductMoney)
    (reasonableTravel pdCompensation : Nat) : Prop :=
  s.binding cal ∧ m.sufficient reasonableTravel pdCompensation

/-- Offering nothing is never sufficient where any travel cost arises. -/
theorem nothing_insufficient (t c : Nat) (h : 0 < t) : ¬ ConductMoney.sufficient ⟨0, c⟩ t 0 := by
  rintro ⟨h', -⟩; dsimp only at h'; omega

/-! ## r 34.7A: fines under s 55 County Courts Act 1984 -/

/-- r 34.7A: the court may direct evidence by witness statement, affidavit or
otherwise from a person who failed to comply with a s 55 order and can show
a reason why they should not be fined. -/
abbrev mayDirectEvidenceOnFine (failedToComply canShowReason : Bool) : Prop :=
  failedToComply = true ∧ canShowReason = true

/-! ## r 34.8: evidence by deposition -/

/-- r 34.8(3): before whom the deponent is examined. -/
inductive Examiner where
  /-- (a) a judge. -/
  | judge
  /-- (b) an examiner of the court (r 34.15). -/
  | examinerOfCourt
  /-- (c) such other person as the court appoints. -/
  | appointed
  deriving DecidableEq, Repr

/-- A deposition order. -/
structure DepositionOrder where
  examiner : Examiner
  /-- r 34.8(3): examination on oath. -/
  onOath : Bool
  /-- r 34.8(5): the order states the date, time and place. -/
  statesDate : Bool
  statesTime : Bool
  statesPlace : Bool
  /-- r 34.8(4): documents required to be produced. -/
  documents : List String
  /-- r 34.8(7): the obtaining party is ordered to serve a witness statement
  or summary. -/
  wsOrdered : Bool
  deriving DecidableEq, Repr

/-- r 34.8(3), (5): the order is in proper form. Every `Examiner` is a
permitted one, so the choice is not constrained. -/
abbrev DepositionOrder.valid (o : DepositionOrder) : Prop :=
  o.onOath = true ∧ o.statesDate = true ∧ o.statesTime = true ∧ o.statesPlace = true

/-- An order that does not fix the place of examination is defective. -/
theorem place_required (o : DepositionOrder) (h : o.statesPlace = false) : ¬ o.valid := by
  rintro ⟨-, -, -, h'⟩; simp_all

/-- r 34.8(6): the conduct money for a deponent is the same as for a witness
under r 34.7. -/
abbrev depositionMoneySufficient := ConductMoney.sufficient

/-! ## r 34.9: conduct of examination -/

/-- r 34.9(2): the examiner may examine a person not named in the order. -/
abbrev mayExamineUnnamed (allPartiesPresent allPartiesConsent personConsents : Bool) : Prop :=
  allPartiesPresent = true ∧ allPartiesConsent = true ∧ personConsents = true

/-- A single absent party prevents examination of an unnamed person. -/
theorem absent_party_blocks (b c : Bool) : ¬ mayExamineUnnamed false b c := by
  rintro ⟨h, -⟩; cases h

/-- r 34.9(4)–(6): the record and its distribution. -/
structure Record where
  /-- (4) evidence recorded in full. -/
  recordedInFull : Bool
  /-- (5)(a) copy sent by the examiner to the party who obtained the order. -/
  sentToObtainer : Bool
  /-- (5)(b) copy sent by the examiner to the court where the case is
  proceeding. -/
  sentToCourt : Bool
  /-- (6) the obtaining party has sent a copy to each other party. -/
  sentToOtherParties : Bool
  deriving DecidableEq, Repr

def Record.complete (r : Record) : Bool :=
  r.recordedInFull && r.sentToObtainer && r.sentToCourt && r.sentToOtherParties

/-! ## r 34.10: enforcing attendance -/

/-- r 34.10(1): the default by the person ordered to attend. -/
inductive Default where
  | failsToAttend
  | refusesOath
  | refusesQuestion
  | refusesDocument
  deriving DecidableEq, Repr

/-- r 34.10(1)–(3): once a certificate signed by the examiner is filed, the
party requiring the deposition may apply (without notice) for an order. -/
abbrev mayApplyToEnforce (_d : Default) (certificateSigned certificateFiled : Bool) : Prop :=
  certificateSigned = true ∧ certificateFiled = true

/-- No enforcement application before the certificate is filed. -/
theorem certificate_first (d : Default) (s : Bool) : ¬ mayApplyToEnforce d s false := by
  rintro ⟨-, h⟩; cases h

/-- r 34.10(3): such an application may be made without notice. -/
def enforcementWithoutNotice : Bool := true

/-- r 34.10(4): the court may order the defaulter to pay the resulting costs
(power exists once an order under r 34.10 is made). -/
abbrev mayOrderDefaulterCosts (orderMade : Bool) : Prop := orderMade = true

/-! ## r 34.11: use of deposition at a hearing -/

/-- r 34.11(1)–(3): a deposition may be given in evidence.

Modelling choice: r 34.11(2)–(3) require notice to every other party at least
21 days before the hearing but do not state the consequence of default; the
model treats timely notice as a condition of the default entitlement under
(1), which the court may override (`courtPermits`). -/
abbrev depositionUsable (cal : Calendar) (hearing : Date) (noticeServedOn : Option Date)
    (courtOrdersOtherwise courtPermits : Bool) : Prop :=
  courtPermits = true ∨
    (courtOrdersOtherwise = false ∧
      ∃ d, noticeServedOn = some d ∧ atLeastDaysBefore cal 21 hearing d)

/-- r 34.11(3) in arithmetic form: the last day is 22 days before the day
fixed for the hearing. -/
theorem depositionNotice_iff (cal : Calendar) (h d : Date) :
    atLeastDaysBefore cal 21 h d ↔ d.num + 22 ≤ h.num :=
  atLeastDaysBefore_long cal (by decide) h d

/-- r 34.11(5): a deposition given in evidence at trial is treated as a
witness statement for the inspection rule r 32.13. -/
def treatedAsWitnessStatementForInspection (h : Hearing) : Bool := h == .trial

/-! ## r 34.12: depositions about assets -/

/-- r 34.12: use of a deposition taken under an order to examine a party
about assets for a hearing other than the trial. -/
def assetDepositionUsable (sameProceedings byExaminedParty examinedPartyAgrees permission :
    Bool) : Bool :=
  sameProceedings || byExaminedParty || examinedPartyAgrees || permission

/-- The examined party may always use their own deposition elsewhere
(r 34.12(2)(a)). -/
theorem examined_party_free : assetDepositionUsable false true false false = true := rfl

/-! ## r 34.13: letters of request -/

/-- The court considering issuing a letter of request. -/
inductive Court where
  | highCourt
  | countyCourt
  | tribunal
  deriving DecidableEq, Repr

/-- r 34.13(1A), (3): only the High Court may order a letter of request,
including in county court and tribunal proceedings. -/
abbrev mayOrderLetterOfRequest (orderingCourt : Court) (deponentOutOfJurisdiction : Bool)
    (_proceedingsIn : Court) : Prop :=
  orderingCourt = .highCourt ∧ deponentOutOfJurisdiction = true

/-- The county court itself cannot issue a letter of request. -/
theorem county_court_cannot (b : Bool) (p : Court) : ¬ mayOrderLetterOfRequest .countyCourt b p := by
  rintro ⟨h, -⟩; cases h

/-- r 34.13(4): appointment of a special examiner where the foreign
government allows. -/
abbrev mayAppointSpecialExaminer (foreignGovernmentAllows : Bool) : Prop :=
  foreignGovernmentAllows = true

/-- r 34.13(6)–(7): what must be filed with the Foreign Process Section. -/
structure FilingPackage where
  /-- (6)(a)(i) -/
  draftLetter : Bool
  /-- (6)(a)(ii) -/
  statementOfIssues : Bool
  /-- (6)(a)(iii) -/
  questions : Bool
  /-- (6)(a): translations of (i)–(iii). -/
  translations : Bool
  /-- (6)(b): undertaking for the Secretary of State's expenses. -/
  undertaking : Bool
  deriving DecidableEq, Repr

/-- r 34.13(7): no translation is needed if English is an official language
of the country or a practice direction so specifies. -/
def translationNeeded (englishOfficial pdExempts : Bool) : Bool :=
  !englishOfficial && !pdExempts

/-- r 34.13(6)–(7): the filing is complete. -/
abbrev FilingPackage.complete (p : FilingPackage) (englishOfficial pdExempts : Bool) : Prop :=
  p.draftLetter = true ∧ p.statementOfIssues = true ∧ p.questions = true ∧
    p.undertaking = true ∧
    (translationNeeded englishOfficial pdExempts = false ∨ p.translations = true)

/-- No translation is required for an examination in an English-speaking
country. -/
theorem no_translation_english (p : FilingPackage) (pd : Bool)
    (h : p.draftLetter = true ∧ p.statementOfIssues = true ∧ p.questions = true ∧
      p.undertaking = true) : p.complete true pd :=
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2, Or.inl rfl⟩

/-- The undertaking as to expenses can never be dispensed with. -/
theorem undertaking_required (p : FilingPackage) (e pd : Bool) (h : p.undertaking = false) :
    ¬ p.complete e pd := by
  rintro ⟨-, -, -, h', -⟩; simp_all

/-! ## r 34.13A: Proceeds of Crime Act 2002 -/

/-- r 34.13A(1): civil recovery proceedings under Part 5 POCA 2002, existing
or contemplated, in the High Court or a magistrates' court. -/
inductive POCAForum where
  | highCourt
  | magistrates
  deriving DecidableEq, Repr

/-- r 34.13A(2): the High Court may order a letter of request on the
application of a party to such proceedings, whatever the forum. -/
abbrev pocaLetterAvailable (_forum : POCAForum) (deponentOutOfJurisdiction : Bool) : Prop :=
  deponentOutOfJurisdiction = true

/-- r 34.13A(3): r 34.13(4)–(7) apply irrespective of where the deponent is;
the filing package is the same. -/
abbrev pocaFilingComplete := FilingPackage.complete

/-! ## r 34.14: examiner's fees -/

/-- r 34.14: the facts about the examiner's fees. -/
structure ExaminerFees where
  /-- Fee paid. -/
  feePaid : Bool
  /-- r 34.14(5): the court ordered a deposit. -/
  depositOrdered : Bool
  /-- The deposit has been made. -/
  deposited : Bool
  deriving DecidableEq, Repr

/-- r 34.14(2): the examiner must send the deposition to the court only if
the fee is paid. -/
def mustSendDeposition (f : ExaminerFees) : Bool := f.feePaid

/-- r 34.14(5): the examiner may be asked to act. -/
def mayBeAskedToAct (f : ExaminerFees) : Bool := !f.depositOrdered || f.deposited

/-- r 34.14(3): who pays the examiner: the party who obtained the order.
(r 34.14(6): this does not settle who ultimately bears the costs.) -/
inductive Payer where
  | obtainingParty
  deriving DecidableEq, Repr

def examinerPaidBy : Payer := .obtainingParty

theorem no_act_before_deposit : mayBeAskedToAct ⟨false, true, false⟩ = false := rfl

/-! ## r 34.15: examiners of the court -/

/-- The profession of a candidate examiner. -/
inductive Profession where
  | barrister
  | solicitorAdvocate
  | solicitor
  | other
  deriving DecidableEq, Repr

/-- r 34.15(2): eligibility for appointment by the Lord Chancellor. -/
abbrev eligibleExaminer (p : Profession) (yearsPractising : Nat) : Prop :=
  (p = .barrister ∨ p = .solicitorAdvocate) ∧ 3 ≤ yearsPractising

/-- A solicitor without higher rights is not eligible, however
experienced. -/
theorem solicitor_ineligible (y : Nat) : ¬ eligibleExaminer .solicitor y := by
  rintro ⟨h | h, -⟩ <;> cases h

/-! ## Section II: evidence for foreign courts (rr 34.16–34.21) -/

/-- r 34.17(2): how an application under the 1975 Act is made. -/
inductive ApplicationRoute where
  /-- (a) Part 23 application notice, with written evidence and the request
  (translated where appropriate). -/
  | part23
  /-- (b)(i) Hague model-form letter of request. -/
  | hagueModelForm
  /-- (b)(ii) letter of request "submitted via the Foreign and Commonwealth
  Office".

  [QA r34-17-2-b-ii] The rule uses the department's former name; it has
  been the Foreign, Commonwealth and Development Office since September
  2020. Wording only. -/
  | viaFCO
  deriving DecidableEq, Repr

/-- r 34.17(2): whether a route is available, given whether the requesting
state is a party to the Hague Evidence Convention. -/
def routeAvailable (requestingStateHague : Bool) : ApplicationRoute → Bool
  | .part23 => true
  | .hagueModelForm => requestingStateHague
  | .viaFCO => !requestingStateHague

/-- r 34.17(1): the application must be made to the High Court. -/
abbrev properForum (c : Court) : Prop := c = .highCourt

/-- r 34.17(1): it may be made without notice. -/
def foreignApplicationWithoutNotice : Bool := true

/-- A Part 23 application is always available; of the two letter-of-request
routes exactly one is. -/
theorem exactly_one_letter_route (h : Bool) :
    routeAvailable h .part23 = true ∧
      (routeAvailable h .hagueModelForm != routeAvailable h .viaFCO) = true := by
  cases h <;> decide

/-- r 34.17(2)(a): the Part 23 application is properly supported. -/
abbrev part23Supported (writtenEvidence requestAttached translationNeeded translationAttached :
    Bool) : Prop :=
  writtenEvidence = true ∧ requestAttached = true ∧
    (translationNeeded = false ∨ translationAttached = true)

/-- r 34.18(1): who may take the examination. -/
inductive ForeignExaminer where
  /-- (a) a fit and proper person nominated by the applicant. -/
  | nominee (fitAndProper : Bool)
  /-- (b) an examiner of the court. -/
  | examinerOfCourt
  /-- (c) any other person the court considers suitable. -/
  | suitable (consideredSuitable : Bool)
  deriving DecidableEq, Repr

def ForeignExaminer.permitted : ForeignExaminer → Bool
  | .nominee b => b
  | .examinerOfCourt => true
  | .suitable b => b

/-- r 34.18(2): rr 34.9 and 34.10 apply unless the court orders
otherwise. -/
def section1RulesApply (courtOrdersOtherwise : Bool) : List String :=
  if courtOrdersOtherwise then [] else ["34.9", "34.10"]

/-- r 34.19(2)(b): to whom the Senior Master sends the certificate and
documents. -/
inductive Recipient where
  | secretaryOfState
  /-- The person who sent the request to the Senior Master "in accordance
  with a Civil Procedure Convention".

  [QA r34-19-2-b-ii] Part 34 does not define "Civil Procedure Convention".
  The definition in r 6.31(c) is for Section IV of Part 6 and covers
  conventions on service out of the jurisdiction. This affects the wording
  only. -/
  | conventionSender
  deriving DecidableEq, Repr

/-- r 34.19(1)–(2): the examiner sends the deposition to the Senior Master
(unless the court orders otherwise), who certifies it and sends it on. -/
def depositionRecipient (sentByConventionSender : Bool) : Recipient :=
  if sentByConventionSender then .conventionSender else .secretaryOfState

/-- r 34.19(2)(a): the documents identified in the Senior Master's
certificate. -/
def certifiedDocuments : List String := ["request", "order for examination", "deposition"]

/-- r 34.20: where the privileged evidence goes after the foreign court
decides. -/
inductive PrivilegeOutcome where
  | rejected
  | upheld
  deriving DecidableEq, Repr

inductive PrivilegedDocDestination where
  | foreignCourt
  | witness
  deriving DecidableEq, Repr

/-- r 34.20(7)(a)–(b). -/
def privilegedDocGoesTo : PrivilegeOutcome → PrivilegedDocDestination
  | .rejected => .foreignCourt
  | .upheld => .witness

/-- r 34.20(1)–(4): who may require the disputed evidence to be given. -/
structure PrivilegeClaim where
  /-- (1)(a) the claim is under s 3(1)(b) of the 1975 Act. -/
  underS3_1b : Bool
  /-- (1)(b) it is supported or conceded as referred to in s 3(2). -/
  supportedOrConceded : Bool
  /-- (2) the examiner has required the evidence. -/
  examinerRequired : Bool
  /-- (4) the applicant is the person who obtained the s 2 order. -/
  applicantObtainedOrder : Bool
  deriving DecidableEq, Repr

abbrev PrivilegeClaim.ruleApplies (c : PrivilegeClaim) : Prop :=
  c.underS3_1b = true ∧ c.supportedOrConceded = false

/-- r 34.20(3)–(4): the court may order the witness to give the evidence. -/
abbrev PrivilegeClaim.courtMayOrder (c : PrivilegeClaim) : Prop :=
  c.ruleApplies ∧ c.examinerRequired = false ∧ c.applicantObtainedOrder = true

/-- r 34.20(7)(b): if the claim to be exempt is upheld, the separated
evidence goes back to the witness, not to the foreign court. -/
theorem upheld_goes_to_witness : privilegedDocGoesTo .upheld = .witness := rfl

/-- r 34.21: what an EPO officer may be permitted to do at an examination
ordered under s 1 of the 1975 Act as applied by s 92 Patents Act 1977. -/
inductive EPOPermission where
  /-- (a) attend and examine the witnesses. -/
  | attendAndExamine
  /-- (b) ask the court or examiner to put specified questions. -/
  | requestQuestions
  deriving DecidableEq, Repr

abbrev mayPermitEPO (_p : EPOPermission) (orderUnderPatentsActS92 : Bool) : Prop :=
  orderUnderPatentsActS92 = true

/-! ## Examples -/

section Examples

local notation "ew" => Calendar.englandWales
local notation "ymd" => Date.ofYMD

/-- r 34.3(2)(a): for a trial on Monday 9 March 2026, the last day to issue a
summons without permission is Sunday 1 March 2026 (seven clear days, 2–8
March). Issue on Monday 2 March needs permission. -/
example : lastDayBefore ew 7 (ymd 2026 3 9) = some (ymd 2026 3 1) := by decide
example : ¬ IssueFacts.permissionNeeded ew ⟨ymd 2026 3 1, some (ymd 2026 3 9), true, true⟩ := by
  decide
example : IssueFacts.permissionNeeded ew ⟨ymd 2026 3 2, some (ymd 2026 3 9), true, true⟩ := by
  decide

/-- r 34.5: served on Monday 2 March 2026 for attendance on Monday 9 March:
not binding without a direction; served on Friday 27 February: binding. -/
example : ¬ Service.binding ew ⟨ymd 2026 3 2, ymd 2026 3 9, false⟩ := by decide
example : Service.binding ew ⟨ymd 2026 3 2, ymd 2026 3 9, true⟩ := by decide
example : Service.binding ew ⟨ymd 2026 2 27, ymd 2026 3 9, false⟩ := by decide

/-- Over Easter 2026 (Good Friday 3 April, Easter Monday 6 April) the 7-day
count still includes every day: a summons served on Tuesday 31 March binds
for Thursday 9 April. -/
example : Service.binding ew ⟨ymd 2026 3 31, ymd 2026 4 9, false⟩ := by decide

/-- r 34.11(3): deposition to be used at a hearing on Monday 2 March 2026:
notice by Sunday 8 February 2026. -/
example : depositionUsable ew (ymd 2026 3 2) (some (ymd 2026 2 8)) false false :=
  Or.inr ⟨rfl, _, rfl, by decide⟩

example : eligibleExaminer .barrister 3 := by decide
example : ¬ eligibleExaminer .solicitorAdvocate 2 := by decide
example : depositionRecipient false = .secretaryOfState := rfl

end Examples

end Part34
end CPR
