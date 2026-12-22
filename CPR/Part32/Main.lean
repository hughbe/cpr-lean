import CPR.Part02.Time

/-!
# CPR Part 32: evidence

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/32>
(the definitive text, up to date to 14 Dec 2026), compared with
<https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part32>
(page "Updated: Wednesday, 14 April 2021").

| Rule | Subject | Status |
|---|---|---|
| r 32.1 | Power of court to control evidence | formalised (kinds of direction; exclusion of admissible evidence; limiting cross-examination) |
| r 32.2 | Evidence of witnesses: general rule | formalised (default mode by hearing; displacement by provision or order; directions as structure) |
| r 32.3 | Evidence by video link or other means | structural |
| r 32.4 | Requirement to serve witness statements for use at trial | formalised (definition of witness statement; what must be ordered to be served); (3) structural |
| r 32.5 | Use at trial of served witness statements | formalised (duty to call; evidence in chief; amplification permission test; other party's hearsay right) |
| r 32.6 | Evidence in proceedings other than at trial | formalised |
| r 32.7 | Order for cross-examination | formalised |
| r 32.8 | Form of witness statement | structural (requirements are in PD 32, which is modelled in `CPR/PD/PD32.lean`; `PD32.properFormPD` computes the flag from `PD32.StatementForm.complies`) |
| r 32.9 | Witness summaries | formalised (when one may be sought; contents; time; r 32.9(5) recorded as a list) |
| r 32.10 | Consequence of failure to serve witness statement or summary | formalised |
| r 32.11 | Cross-examination on a witness statement | formalised |
| r 32.12 | Use of witness statements for other purposes | formalised (incl. affidavits, r 32.12(3)) |
| r 32.13 | Availability of witness statements for inspection | formalised (default; grounds for a direction; (4) structural) |
| r 32.14 | False statements (contempt) | formalised (when proceedings may be brought; Part 81 procedure out of scope) |
| r 32.15 | Affidavit evidence | formalised (when an affidavit is required; costs of a voluntary affidavit) |
| r 32.16 | Form of affidavits | structural (requirements are in PD 32, which is modelled in `CPR/PD/PD32.lean`) |
| r 32.17 | Affidavit made outside the jurisdiction | formalised |
| r 32.18 | Notice to admit facts | formalised (21-day limit; limits on use of admissions); (4) structural |
| r 32.19 | Notice to admit or produce documents | formalised (deemed admission of authenticity; "whichever is later" deadline) |
| r 32.20 | Notarial acts and instruments | formalised |

Counts by rule number: formalised 17 (32.1, 32.2, 32.4–32.7, 32.9–32.15,
32.17–32.20), partial 0, structural 3 (32.3, 32.8, 32.16), omitted 0. The
directions-only paragraphs r 32.4(3), r 32.13(4) and r 32.18(4) are
structural within otherwise formalised rules.

The facts this Part needs from Part 22 (statements of truth) and Part 31
(disclosure) are plain fields: whether a document is verified by a statement
of truth (`Statement.verified`,
`FalseStatementFacts.verifiedByStatementOfTruth`), and whether, and when, a
document was disclosed under Part 31 (`DisclosedDoc.underPart31`,
`DisclosedDoc.disclosedOn`).

## Source check

The legislation.gov.uk text,
<https://www.legislation.gov.uk/uksi/1998/3132/part/32>, is up to date with all
changes in force on or before 14 December 2026 (the "outstanding changes"
box lists only r 77.1A(c) and r 77.2A, S.I. 2026/97, outside Part 32).
The two sites do not differ in substance. The closing words of r 32.7,
omitted by S.I. 2019/521, are absent from justice.gov.uk as well. The
Part 22 and Part 31 facts above are consistent with the current text of
those Parts. The r 81.3(5)(b) permission requirement for a r 32.14 contempt
application is Part 81 procedure and is not modelled here.

## Points in the official text

* [QA part32-contents] The contents table ends at r 32.19 and has no entry
  for r 32.20, "Notarial acts and instruments" (inserted by S.I. 2005/2292
  r 36, 1 October 2005); no amendment to the table is recorded. The r 32.16
  entry reads "Form of affidavit" where the body heading reads "Form of
  affidavits". justice.gov.uk lists r 32.20, and has "Form of affidavit" in
  both the table and the heading.
-/

namespace CPR
namespace Part32

open Date Part02

/-- Done on or before day `t` (`none`: not done at all). -/
def doneBy (o : Option Date) (t : Date) : Bool := o.any (·.num ≤ t.num)

theorem doneBy_none (t : Date) : doneBy none t = false := rfl

/-! ## r 32.1: power of court to control evidence -/

/-- r 32.1(1)–(3): the kinds of direction the court may give to control the
evidence. -/
inductive ControlDirection where
  /-- r 32.1(1)(a): the issues on which it requires evidence. -/
  | issues
  /-- r 32.1(1)(b): the nature of the evidence it requires to decide them. -/
  | nature
  /-- r 32.1(1)(c): the way the evidence is to be placed before the court. -/
  | presentation
  /-- r 32.1(2): excluding evidence that would otherwise be admissible. -/
  | exclude
  /-- r 32.1(3): limiting cross-examination. -/
  | limitCrossExamination
  deriving DecidableEq, Repr

/-- r 32.1: every kind of direction listed is within the court's power.
Structural: the rule confers an unqualified discretion, so the power exists
for every kind; what the court will direct is not modelled. -/
abbrev courtMayDirect (_d : ControlDirection) : Prop := True

/-- An item of evidence, for r 32.1(2). -/
structure Item where
  /-- Admissible under the general law of evidence. -/
  admissible : Bool
  /-- Excluded by a direction under r 32.1(2). -/
  excludedByDirection : Bool
  deriving DecidableEq, Repr

/-- r 32.1(2): evidence may be received only if admissible and not excluded
by a direction. -/
abbrev Item.receivable (e : Item) : Prop :=
  e.admissible = true ∧ e.excludedByDirection = false

/-- r 32.1(2): admissibility is not enough; an exclusion direction defeats
admissible evidence. -/
theorem excluded_not_receivable (e : Item) (h : e.excludedByDirection = true) :
    ¬ e.receivable := by
  rintro ⟨-, h'⟩; simp_all

/-! ## r 32.2: evidence of witnesses, the general rule -/

/-- The kind of hearing. Part 32 distinguishes only the trial from every
other hearing. -/
inductive Hearing where
  | trial
  | other
  deriving DecidableEq, Repr

/-- How a witness's evidence is given. -/
inductive Mode where
  /-- Orally, in public (r 32.2(1)(a)). -/
  | oralInPublic
  /-- In writing (r 32.2(1)(b)). -/
  | writing
  /-- Some other mode set by a provision or order (video link, deposition,
  affidavit, private hearing, ...). -/
  | otherwise
  deriving DecidableEq, Repr

/-- r 32.2(1): the general rule. -/
def generalRule : Hearing → Mode
  | .trial => .oralInPublic
  | .other => .writing

/-- r 32.2(2): the general rule is displaced by a contrary provision "in these
Rules or elsewhere" (r 32.2(2)(a)) or an order of the court (r 32.2(2)(b)),
either of which fixes its own mode. -/
def requiredMode (h : Hearing) (contraryProvision courtOrder : Option Mode) : Mode :=
  match courtOrder, contraryProvision with
  | some m, _ => m
  | none, some m => m
  | none, none => generalRule h

/-- Without any contrary provision or order, facts are proved at trial by
oral evidence in public. -/
theorem trial_oral_by_default : requiredMode .trial none none = .oralInPublic := rfl

/-- ... and at any other hearing in writing. -/
theorem other_writing_by_default : requiredMode .other none none = .writing := rfl

/-- Modelling choice: where both a provision and a court order prescribe a
mode, the order is taken to prevail. r 32.2(2) lists them as alternatives and
does not rank them; the ranking only matters where they conflict. -/
theorem order_prevails (h : Hearing) (p : Option Mode) (m : Mode) :
    requiredMode h p (some m) = m := rfl

/-- r 32.2(3): directions about factual evidence the court may give. -/
structure WitnessDirections where
  /-- (a) issues to which factual evidence may be directed (identified or limited). -/
  issues : Option (List String)
  /-- (b) witnesses who may be called or whose evidence may be read. -/
  witnesses : Option (List String)
  /-- (c) a limit on the length of witness statements (pages). r 32.2(3)(c)
  also covers their format, which is not modelled. -/
  maxPages : Option Nat
  deriving Repr

/-- A statement complies with a r 32.2(3)(c) length limit. -/
def WitnessDirections.lengthOk (d : WitnessDirections) (pages : Nat) : Bool :=
  d.maxPages.all (pages ≤ ·)

/-- r 32.2(3)(b): whether a witness may be called under the directions
(no direction: no restriction under this rule). -/
def WitnessDirections.mayCall (d : WitnessDirections) (w : String) : Bool :=
  d.witnesses.all (·.contains w)

/-! ## r 32.3: video link

Structural: the court may allow a witness to give evidence through a video
link or by other means. In the model this is one way of reaching
`Mode.otherwise` by a court order under r 32.2(2)(b). -/

/-- r 32.3: allowing video-link evidence is an order of the court that
displaces the general rule even at trial. -/
theorem videoLink_displaces : requiredMode .trial none (some .otherwise) = .otherwise := rfl

/-! ## r 32.4: witness statements -/

/-- A written statement, for r 32.4(1). -/
structure Statement where
  /-- It is in writing. -/
  written : Bool
  /-- It is signed by the person making it. -/
  signedByMaker : Bool
  /-- It contains the evidence the maker would be allowed to give orally. -/
  containsAdmissibleOralEvidence : Bool
  /-- Part 22: verified by a statement of truth. -/
  verified : Bool
  deriving DecidableEq, Repr

/-- r 32.4(1): definition of a witness statement. Verification (Part 22) is
not part of the definition. -/
abbrev Statement.isWitnessStatement (s : Statement) : Prop :=
  s.written = true ∧ s.signedByMaker = true ∧ s.containsAdmissibleOralEvidence = true

/-- An unsigned document is not a witness statement within r 32.4(1). -/
theorem unsigned_not_ws (s : Statement) (h : s.signedByMaker = false) :
    ¬ s.isWitnessStatement := by
  rintro ⟨-, h', -⟩; simp_all

/-- r 32.4(2): the statements the court "will order" a party to serve: those
of oral evidence the party intends to rely on as to issues of fact to be
decided at trial. -/
abbrev mustBeOrderedServed (intendsToRely issueOfFactAtTrial : Bool) : Prop :=
  intendsToRely = true ∧ issueOfFactAtTrial = true

/-- r 32.4(3): directions as to order of service and filing (structural). -/
structure ServiceDirections where
  /-- (a) Whether the statements are to be served sequentially (`true`) or
  simultaneously. -/
  sequential : Bool
  /-- (b) Whether the statements are to be filed. -/
  toBeFiled : Bool
  deriving DecidableEq, Repr

/-! ## r 32.5: use at trial of served witness statements -/

/-- The facts about one served witness statement at trial. -/
structure ServedStatement where
  /-- r 32.5(1)(a): the party has served the statement. -/
  served : Bool
  /-- r 32.5(1)(b): the party wishes to rely at trial on the witness's evidence. -/
  wishesToRely : Bool
  /-- The court has ordered otherwise (r 32.5(1)). -/
  courtOrdersOtherwise : Bool
  /-- The party puts the statement in as hearsay evidence (r 32.5(1)). -/
  putInAsHearsay : Bool
  deriving DecidableEq, Repr

/-- r 32.5(1): the party must call the witness to give oral evidence. -/
abbrev ServedStatement.mustCall (s : ServedStatement) : Prop :=
  s.served = true ∧ s.wishesToRely = true ∧
    s.courtOrdersOtherwise = false ∧ s.putInAsHearsay = false

/-- Putting the statement in as hearsay (Part 33) relieves the party of the
duty to call the witness. -/
theorem hearsay_relieves (s : ServedStatement) (h : s.putInAsHearsay = true) :
    ¬ s.mustCall := by
  rintro ⟨-, -, -, h'⟩; simp_all

/-- r 32.5(2): a called witness's statement stands as evidence in chief
unless the court orders otherwise. -/
def standsAsEvidenceInChief (called courtOrdersOtherwise : Bool) : Bool :=
  called && !courtOrdersOtherwise

/-- r 32.5(3): what a witness may do at trial with permission. -/
inductive Amplification where
  /-- (a) amplify the witness statement. -/
  | amplify
  /-- (b) give evidence on new matters arising since service. -/
  | newMatters
  deriving DecidableEq, Repr

/-- r 32.5(4): permission under r 32.5(3) may be given only if the court
considers there is good reason not to confine the witness to the
statement. -/
abbrev mayPermitAmplification (_a : Amplification) (goodReasonNotToConfine : Bool) : Prop :=
  goodReasonNotToConfine = true

/-- Without good reason, permission to amplify can never be given. -/
theorem no_amplification_without_good_reason (a : Amplification) :
    ¬ mayPermitAmplification a false := by
  simp [mayPermitAmplification]

/-- r 32.5(3)(b): "new matters" means matters arising after
service of the statement. -/
abbrev isNewMatter (statementServed matterArose : Date) : Prop :=
  statementServed.num < matterArose.num

/-- r 32.5(5): any other party may put the statement in as hearsay if the
serving party neither calls the witness nor puts the statement in as
hearsay. -/
abbrev otherPartyMayUseAsHearsay (s : ServedStatement) (witnessCalled : Bool) : Prop :=
  s.served = true ∧ witnessCalled = false ∧ s.putInAsHearsay = false

/-- The serving party cannot keep a served statement out of evidence: if
the serving party does nothing with it, another party may always put it in as
hearsay. -/
theorem served_statement_not_buried (s : ServedStatement) (h : s.served = true) :
    otherPartyMayUseAsHearsay { s with putInAsHearsay := false } false :=
  ⟨h, rfl, rfl⟩

/-! ## r 32.6: evidence at hearings other than the trial -/

/-- The kinds of written material a party may rely on at a non-trial hearing. -/
inductive WrittenSource where
  | witnessStatement
  /-- r 32.6(2)(a). -/
  | statementOfCase
  /-- r 32.6(2)(b). -/
  | applicationNotice
  /-- Anything else (e.g. an affidavit required under r 32.15). -/
  | other
  deriving DecidableEq, Repr

/-- r 32.6: at a hearing other than the trial, a party may rely on a witness
statement (the general rule, r 32.6(1)), or on its statement of case or
application notice if verified by a statement of truth (r 32.6(2)).

Modelling choice: whether the court, a practice direction or an enactment
"requires otherwise" (r 32.6(1)) is a single flag; when it does, the
model says only that a witness statement is no longer sufficient by default. -/
def mayRelyAtInterimHearing (requiredOtherwise : Bool) (verified : Bool) : WrittenSource → Bool
  | .witnessStatement => !requiredOtherwise
  | .statementOfCase => verified
  | .applicationNotice => verified
  | .other => false

/-- An unverified statement of case cannot be relied on as evidence under
r 32.6(2). -/
theorem unverified_statement_of_case (r : Bool) :
    mayRelyAtInterimHearing r false .statementOfCase = false := rfl

/-! ## r 32.7: order for cross-examination -/

/-- r 32.7(1): any party may apply for permission to cross-examine when, at a
hearing other than the trial, evidence is given in writing. -/
abbrev mayApplyToCrossExamine (h : Hearing) (m : Mode) : Prop :=
  h = .other ∧ m = .writing

/-- r 32.7(2): whether written evidence may be used, given whether
cross-examination was ordered, whether the deponent attended, and whether the
court gave permission to use it anyway. -/
def writtenEvidenceUsable (crossExaminationOrdered attended courtPermits : Bool) : Bool :=
  !crossExaminationOrdered || attended || courtPermits

/-- A witness ordered to attend for cross-examination who does not attend
cannot have their evidence used without the court's permission. -/
theorem nonattendance_excludes :
    writtenEvidenceUsable true false false = false := rfl

/-- There is no application for cross-examination at trial under r 32.7:
witnesses there give evidence orally by default. -/
theorem no_r32_7_at_trial (m : Mode) : ¬ mayApplyToCrossExamine .trial m := by
  rintro ⟨h, -⟩; cases h

/-! ## r 32.8: form of witness statement

Structural: a witness statement must comply with PD 32, which is modelled
in `CPR/PD/PD32.lean`. The Part 22 requirement of verification is
`Statement.verified`. -/

/-- r 32.8 with the Part 22 note: a statement in proper form. PD 32
compliance is a flag here; `PD32.properFormPD` in `CPR/PD/PD32.lean` sets it
to `PD32.StatementForm.complies`. -/
abbrev properForm (s : Statement) (compliesWithPD32 : Bool) : Prop :=
  s.isWitnessStatement ∧ compliesWithPD32 = true ∧ s.verified = true

/-! ## r 32.9: witness summaries -/

/-- r 32.9(1): a party may apply (without notice) for permission to serve a
witness summary instead of a statement. -/
abbrev mayApplyForSummary (requiredToServe unableToObtain : Bool) : Prop :=
  requiredToServe = true ∧ unableToObtain = true

/-- r 32.9(2): what a witness summary summarises. -/
inductive SummaryContent where
  /-- (a) the evidence, if known. -/
  | evidence
  /-- (b) if not known, the matters on which the witness will be questioned. -/
  | mattersForQuestioning
  deriving DecidableEq, Repr

/-- r 32.9(2): the right kind of content depends on whether the evidence is
known. -/
def summaryContentFor (evidenceKnown : Bool) : SummaryContent :=
  if evidenceKnown then .evidence else .mattersForQuestioning

/-- A witness summary. -/
structure Summary where
  content : SummaryContent
  /-- r 32.9(3): includes the witness's name. -/
  hasName : Bool
  /-- r 32.9(3): includes the witness's address. -/
  hasAddress : Bool
  /-- When it was served (if at all). -/
  servedOn : Option Date
  deriving Repr

/-- r 32.9(3)–(4): a summary is in order, given whether the evidence is known,
the last day for serving witness statements, and whether the court has
ordered otherwise as to (3) and (4). -/
abbrev Summary.compliant (s : Summary) (evidenceKnown : Bool) (wsDeadline : Date)
    (dispenseNameAddress dispenseTime : Bool) : Prop :=
  s.content = summaryContentFor evidenceKnown ∧
  (dispenseNameAddress = true ∨ (s.hasName = true ∧ s.hasAddress = true)) ∧
  (dispenseTime = true ∨ doneBy s.servedOn wsDeadline = true)

/-- r 32.9(5): the rules that apply to a summary "so far as practicable". -/
def rulesApplyingToSummary : List String := ["32.4", "32.5(3)", "32.8"]

/-! ## r 32.10: consequence of failure to serve -/

/-- What has happened about an intended trial witness. -/
structure IntendedWitness where
  /-- The last day for service fixed by the court. -/
  deadline : Date
  /-- When a statement or summary was served (if at all). -/
  servedOn : Option Date
  /-- The court has given permission to call the witness anyway. -/
  permission : Bool
  deriving Repr

/-- r 32.10: the witness may be called to give oral evidence. -/
abbrev IntendedWitness.mayBeCalled (w : IntendedWitness) : Prop :=
  doneBy w.servedOn w.deadline = true ∨ w.permission = true

/-- r 32.10: where the statement is served after the time specified by the
court, the witness may not be called without permission. -/
theorem late_service_bars (w : IntendedWitness) (d : Date) (hs : w.servedOn = some d)
    (hlate : w.deadline.num < d.num) (hp : w.permission = false) : ¬ w.mayBeCalled := by
  rintro (h | h)
  · simp [hs, doneBy] at h; omega
  · simp_all

/-- r 32.10: a witness with no statement or summary at all cannot be called
without permission. -/
theorem no_statement_bars (w : IntendedWitness) (hs : w.servedOn = none)
    (hp : w.permission = false) : ¬ w.mayBeCalled := by
  rintro (h | h) <;> simp_all [doneBy]

/-- r 32.10: timely service always entitles the party to call the witness. -/
theorem timely_service_suffices (w : IntendedWitness) (d : Date) (hs : w.servedOn = some d)
    (h : d.num ≤ w.deadline.num) : w.mayBeCalled :=
  Or.inl (by simp [hs, doneBy, h])

/-- r 32.10 where the court fixes the time as "within `n` days after" an
order (n > 5): the witness may be called if the statement was served within
that period. -/
theorem within_days_suffices (cal : Calendar) (n : Nat) (hn : 5 < n) (order d : Date)
    (h : withinDaysAfter cal n order d) (p : Bool) :
    IntendedWitness.mayBeCalled ⟨order + n, some d, p⟩ := by
  rw [withinDaysAfter_long cal hn] at h
  exact Or.inl (by simp only [doneBy, Option.any_some, decide_eq_true_eq]; exact h.2)

/-! ## r 32.11: cross-examination on a witness statement -/

/-- r 32.11: a witness called at trial may be cross-examined on the
statement whether or not it (or any part) was referred to in chief. -/
def mayCrossExamineOnStatement (calledAtTrial _referredToInChief : Bool) : Bool :=
  calledAtTrial

theorem cross_examination_regardless (b : Bool) :
    mayCrossExamineOnStatement true b = true := rfl

/-! ## r 32.12: use of witness statements for other purposes -/

/-- The document whose collateral use is in question. -/
inductive Evidence where
  | witnessStatement
  /-- r 32.12(3): affidavits are treated the same way. -/
  | affidavit
  deriving DecidableEq, Repr

/-- The facts relevant to collateral use. -/
structure CollateralUse where
  /-- Use for the proceedings in which the statement was served. -/
  sameProceedings : Bool
  /-- r 32.12(2)(a): the witness consents in writing to the other use. -/
  writtenConsent : Bool
  /-- r 32.12(2)(b): the court gives permission. -/
  courtPermission : Bool
  /-- r 32.12(2)(c): the statement has been put in evidence at a hearing held
  in public. -/
  putInEvidenceInPublic : Bool
  deriving DecidableEq, Repr

/-- r 32.12(1)–(3): the use is permitted. -/
def CollateralUse.permitted (_e : Evidence) (u : CollateralUse) : Bool :=
  u.sameProceedings || u.writtenConsent || u.courtPermission || u.putInEvidenceInPublic

/-- r 32.12(3): affidavits and witness statements are treated alike. -/
theorem affidavit_same (u : CollateralUse) :
    u.permitted .affidavit = u.permitted .witnessStatement := rfl

/-- Without consent, permission or public deployment, a statement cannot be
used outside the proceedings. -/
theorem no_collateral_use (e : Evidence) :
    CollateralUse.permitted e ⟨false, false, false, false⟩ = false := rfl

/-! ## r 32.13: availability of witness statements for inspection -/

/-- r 32.13(3)(a)–(e): the only grounds for a direction against inspection. -/
structure InspectionGrounds where
  /-- (a) the interests of justice. -/
  interestsOfJustice : Bool
  /-- (b) the public interest. -/
  publicInterest : Bool
  /-- (c) the nature of any expert medical evidence. -/
  expertMedicalEvidence : Bool
  /-- (d) the nature of confidential information (incl. personal financial
  matters). -/
  confidentialInformation : Bool
  /-- (e) the need to protect a child or protected party. -/
  protectChildOrProtectedParty : Bool
  deriving DecidableEq, Repr

def InspectionGrounds.any (g : InspectionGrounds) : Bool :=
  g.interestsOfJustice || g.publicInterest || g.expertMedicalEvidence ||
    g.confidentialInformation || g.protectChildOrProtectedParty

/-- r 32.13(2)–(3): the court may direct that a statement is not open to
inspection only if satisfied of one of the grounds. Anyone may ask
(r 32.13(2)), so the applicant's identity is irrelevant. -/
abbrev mayDirectNoInspection (g : InspectionGrounds) : Prop := g.any = true

/-- r 32.13(1): a statement standing as evidence in chief is open to
inspection during the trial unless the court otherwise directs. -/
def openToInspection (standsAsEvidenceInChief duringTrial directionMade : Bool) : Bool :=
  standsAsEvidenceInChief && duringTrial && !directionMade

/-- If none of the grounds in r 32.13(3) applies, the court may not direct
that the statement is not open to inspection. -/
theorem no_ground_no_direction : ¬ mayDirectNoInspection ⟨false, false, false, false, false⟩ := by
  decide

/-- r 32.13(4) is structural: the court may exclude passages instead of the
whole statement. -/
structure PartialExclusion where
  excludedPassages : List String
  deriving Repr

/-! ## r 32.14: false statements -/

/-- The facts about an allegedly false statement. -/
structure FalseStatementFacts where
  /-- The person made the statement or caused it to be made. -/
  madeOrCaused : Bool
  /-- The statement is false. -/
  false_ : Bool
  /-- It is in a document prepared in anticipation of or during proceedings. -/
  inProceedingsDocument : Bool
  /-- The document is verified by a statement of truth (Part 22). -/
  verifiedByStatementOfTruth : Bool
  /-- The person had an honest belief in its truth. -/
  honestBelief : Bool
  deriving DecidableEq, Repr

/-- r 32.14: proceedings for contempt may be brought (Part 81 governs how). -/
abbrev contemptMayBeBrought (f : FalseStatementFacts) : Prop :=
  f.madeOrCaused = true ∧ f.false_ = true ∧ f.inProceedingsDocument = true ∧
    f.verifiedByStatementOfTruth = true ∧ f.honestBelief = false

/-- An honest, even if mistaken, false statement is not contempt under
r 32.14. -/
theorem honest_belief_protects (f : FalseStatementFacts) (h : f.honestBelief = true) :
    ¬ contemptMayBeBrought f := by
  rintro ⟨-, -, -, -, h'⟩; simp_all

/-- r 32.14 applies only to documents verified by a statement of truth. -/
theorem unverified_outside_r32_14 (f : FalseStatementFacts)
    (h : f.verifiedByStatementOfTruth = false) : ¬ contemptMayBeBrought f := by
  rintro ⟨-, -, -, h', -⟩; simp_all

/-! ## r 32.15: affidavit evidence -/

/-- r 32.15(1): the sources that can require evidence by affidavit. -/
structure AffidavitRequirement where
  byCourt : Bool
  byOtherRule : Bool
  byPracticeDirection : Bool
  byEnactment : Bool
  deriving DecidableEq, Repr

/-- r 32.15(1): evidence must be given by affidavit (instead of or in
addition to a witness statement). -/
def AffidavitRequirement.required (r : AffidavitRequirement) : Bool :=
  r.byCourt || r.byOtherRule || r.byPracticeDirection || r.byEnactment

/-- r 32.15(2): a witness may choose to give evidence by affidavit at a
non-trial hearing where (1) does not apply. -/
abbrev mayVolunteerAffidavit (r : AffidavitRequirement) (h : Hearing) : Prop :=
  r.required = false ∧ h = .other

/-- r 32.15(2): whether the additional cost of an affidavit is recoverable
from another party. -/
def additionalCostRecoverable (r : AffidavitRequirement) (courtOrders : Bool) : Bool :=
  r.required || courtOrders

/-- A voluntary affidavit's extra cost is irrecoverable unless the court
orders otherwise. -/
theorem voluntary_affidavit_cost (r : AffidavitRequirement) (h : r.required = false) :
    additionalCostRecoverable r false = false := by
  simp [additionalCostRecoverable, h]

/-! ## rr 32.16–32.17: form of affidavit; affidavits made abroad -/

/-- rr 32.16–32.17: an affidavit made outside the jurisdiction is valid in
form if it complies with this Part (incl. PD 32 via r 32.16) or with the law
of the place where it is made. Within the jurisdiction only the first limb
is available. -/
def affidavitFormValid (madeAbroad compliesWithPart32 compliesWithLocalLaw : Bool) : Bool :=
  compliesWithPart32 || (madeAbroad && compliesWithLocalLaw)

theorem local_law_only_abroad :
    affidavitFormValid false false true = false ∧ affidavitFormValid true false true = true :=
  ⟨rfl, rfl⟩

/-! ## r 32.18: notice to admit facts -/

/-- r 32.18(2): a notice to admit facts served on day `d` is in time for a
trial on `trial`.

Modelling choice: "no later than 21 days before the trial" is read as "at
least 21 days before" in the clear-days sense of r 2.8(3), so 21 whole days
must lie between service and the first day of the trial. Where the trial is
fixed for a window rather than a date, `trial` is the first day of it. -/
abbrev noticeToAdmitInTime (cal : Calendar) (trial d : Date) : Prop :=
  atLeastDaysBefore cal 21 trial d

/-- The arithmetic form of r 32.18(2): the last day is 22 days before trial. -/
theorem noticeToAdmit_iff (cal : Calendar) (trial d : Date) :
    noticeToAdmitInTime cal trial d ↔ d.num + 22 ≤ trial.num := by
  rw [noticeToAdmitInTime, atLeastDaysBefore_long cal (by decide)]

/-- r 32.18(3): an admission made in response may be used only against the
admitting party, in the same proceedings, by the party who served the
notice. -/
def admissionUsable (sameProceedings byServingParty : Bool) : Bool :=
  sameProceedings && byServingParty

theorem co_party_cannot_use : admissionUsable true false = false := rfl

/-- r 32.18(4): the court may allow the admitting party to amend or withdraw
the admission on such terms as it thinks just (structural). -/
abbrev mayAllowWithdrawal (admissionMade : Bool) : Prop := admissionMade = true

/-! ## r 32.19: notice to prove documents -/

/-- A document disclosed to a party under Part 31. -/
structure DisclosedDoc where
  /-- Whether the document was disclosed under Part 31 (rather than, say,
  exhibited or produced informally). -/
  underPart31 : Bool
  /-- The day of disclosure. -/
  disclosedOn : Date
  /-- The latest date for serving witness statements. -/
  wsDeadline : Date
  /-- When (if ever) the receiving party served notice to prove it at trial. -/
  noticeToProveOn : Option Date
  deriving Repr

/-- r 32.19(2): the last day for a notice to prove: the later of the latest
date for serving witness statements (a) and the end of 7 days after
disclosure (b). -/
def DisclosedDoc.noticeDeadline (doc : DisclosedDoc) : Date :=
  if doc.wsDeadline.num ≤ doc.disclosedOn.num + 7 then doc.disclosedOn + 7 else doc.wsDeadline

/-- r 32.19(2): a notice served on `d` is in time. -/
abbrev DisclosedDoc.noticeInTime (doc : DisclosedDoc) (d : Date) : Prop :=
  d.num ≤ doc.noticeDeadline.num

/-- r 32.19(1): the receiving party is deemed to admit the document's
authenticity.

Modelling choice: a notice to prove served after the r 32.19(2) deadline
does not prevent the deemed admission (r 32.19(2) says the notice "must" be
served by then); relief from that is for the court, not modelled here. -/
abbrev DisclosedDoc.deemedAdmitted (doc : DisclosedDoc) : Prop :=
  doc.underPart31 = true ∧ doc.noticeToProveOn.all (fun d => decide (¬ doc.noticeInTime d)) = true

/-- The deadline is no earlier than either of the two dates. -/
theorem noticeDeadline_ge (doc : DisclosedDoc) :
    doc.wsDeadline.num ≤ doc.noticeDeadline.num ∧
      doc.disclosedOn.num + 7 ≤ doc.noticeDeadline.num := by
  unfold DisclosedDoc.noticeDeadline
  split <;> simp_all [HAdd.hAdd, Date.addDays] <;> omega

/-- r 32.19(2)(b) in Part 2 terms: a notice served within 7 days of
disclosure is always in time, however early the witness statement date. -/
theorem within_seven_days_in_time (cal : Calendar) (doc : DisclosedDoc) (d : Date)
    (h : withinDaysAfter cal 7 doc.disclosedOn d) : doc.noticeInTime d := by
  rw [withinDaysAfter_long cal (by decide)] at h
  have := (noticeDeadline_ge doc).2
  show d.num ≤ doc.noticeDeadline.num
  omega

/-- r 32.19(2)(a): a notice served by the witness statement date is always in
time, however long ago the document was disclosed. -/
theorem by_ws_deadline_in_time (doc : DisclosedDoc) (d : Date)
    (h : d.num ≤ doc.wsDeadline.num) : doc.noticeInTime d := by
  have := (noticeDeadline_ge doc).1
  show d.num ≤ doc.noticeDeadline.num
  omega

/-- Conversely, a notice in time satisfies one of the two limbs. -/
theorem noticeInTime_iff (cal : Calendar) (doc : DisclosedDoc) (d : Date)
    (hd : doc.disclosedOn.num ≤ d.num) :
    doc.noticeInTime d ↔ d.num ≤ doc.wsDeadline.num ∨ withinDaysAfter cal 7 doc.disclosedOn d := by
  rw [withinDaysAfter_long cal (by decide)]
  unfold DisclosedDoc.noticeInTime DisclosedDoc.noticeDeadline
  split <;> simp_all [HAdd.hAdd, Date.addDays] <;> omega

/-- r 32.19(1): with no notice to prove, authenticity of a Part 31 document is
deemed admitted. -/
theorem silence_admits (doc : DisclosedDoc) (h1 : doc.underPart31 = true)
    (h2 : doc.noticeToProveOn = none) : doc.deemedAdmitted := by
  simp [DisclosedDoc.deemedAdmitted, h1, h2]

/-- A timely notice to prove prevents the deemed admission. -/
theorem timely_notice_prevents (doc : DisclosedDoc) (d : Date)
    (h : doc.noticeToProveOn = some d) (ht : doc.noticeInTime d) : ¬ doc.deemedAdmitted := by
  rintro ⟨-, h'⟩
  simp [h] at h'
  exact absurd ht (Nat.not_le.mpr h')

/-- Documents not disclosed under Part 31 are never deemed authentic by
r 32.19. -/
theorem not_part31_no_deeming (doc : DisclosedDoc) (h : doc.underPart31 = false) :
    ¬ doc.deemedAdmitted := by
  rintro ⟨h', -⟩; simp_all

/-! ## r 32.20: notarial acts -/

/-- r 32.20: a notarial act or instrument is received as duly authenticated
without further proof unless the contrary is proved. -/
def notarialAuthenticated (contraryProved : Bool) : Bool := !contraryProved

/-! ## Examples -/

section Examples

local notation "ew" => Calendar.englandWales
local notation "ymd" => Date.ofYMD

/-- r 32.18(2): for a trial starting Monday 2 March 2026 the last day to
serve a notice to admit facts is Sunday 8 February 2026 (r 2.8(4) does not
apply to a 21-day period). -/
example : lastDayBefore ew 21 (ymd 2026 3 2) = some (ymd 2026 2 8) := by decide
example : noticeToAdmitInTime ew (ymd 2026 3 2) (ymd 2026 2 8) := by decide
example : ¬ noticeToAdmitInTime ew (ymd 2026 3 2) (ymd 2026 2 9) := by decide

/-- r 32.19(2): a document disclosed on 2 March 2026 with witness statements
due on 13 March 2026: the later date governs, so the deadline is 13 March. -/
def docA : DisclosedDoc :=
  ⟨true, ymd 2026 3 2, ymd 2026 3 13, none⟩

example : docA.noticeDeadline = ymd 2026 3 13 := by decide
example : docA.deemedAdmitted := by decide
example : ¬ { docA with noticeToProveOn := some (ymd 2026 3 13) }.deemedAdmitted := by decide
example : { docA with noticeToProveOn := some (ymd 2026 3 16) }.deemedAdmitted := by decide

/-- Late disclosure: a document disclosed on 10 March 2026 with the same
witness statement date: the 7-day limb governs and the deadline is
17 March. -/
example : { docA with disclosedOn := ymd 2026 3 10 }.noticeDeadline = ymd 2026 3 17 := by decide
example : ¬ { docA with disclosedOn := ymd 2026 3 10,
                        noticeToProveOn := some (ymd 2026 3 17) }.deemedAdmitted := by decide

/-- r 32.10: statements ordered to be served by 30 January 2026; one served on
2 February cannot be relied on to call the witness without permission. -/
example : ¬ IntendedWitness.mayBeCalled ⟨ymd 2026 1 30, some (ymd 2026 2 2), false⟩ := by decide
example : IntendedWitness.mayBeCalled ⟨ymd 2026 1 30, some (ymd 2026 2 2), true⟩ := by decide

example : contemptMayBeBrought ⟨true, true, true, true, false⟩ := by decide
example : mayDirectNoInspection ⟨false, false, false, true, false⟩ := by decide

end Examples

end Part32
end CPR
