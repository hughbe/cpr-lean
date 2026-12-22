import CPR.Part58.Main
import CPR.Part23.Main

/-!
# Practice Direction 58: Commercial Court

Supplements CPR Part 58.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part58/pd_part58>,
page "Updated: Thursday, 6 April 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026)
through `CPR/Part58/Main.lean` and the other Part files.

| Para      | Subject                                                        | Status |
|-----------|----------------------------------------------------------------|--------|
| 1.1       | Scope; earlier practice directions superseded                  | formalised |
| 1.2       | Who hears proceedings in the commercial list; urgent applications; enforcement | formalised (linked to r 58.16) |
| 1.3       | References to a master or district judge read as a Commercial Court judge | formalised |
| 1.4       | Administrative office: the Admiralty and Commercial Registry   | structural |
| 2.1, 2.3  | Issue in the Admiralty and Commercial Listing Office; marking of the claim form | formalised |
| 2.2       | Omitted                                                        | omitted (no text) |
| 2.4       | Practice forms N1(CC) and N208(CC)                             | formalised |
| 3.1–3.3   | Applications before issue                                      | formalised |
| 4.1–4.4   | Transfer to or from the commercial list                        | formalised (4.4 linked to r 30.5) |
| 5.1–5.2   | Acknowledgment of service forms N9(CC) and N210(CC)            | formalised |
| 6         | PD 12 and PD 14 read as referring to the claim form            | formalised (as a reading of the references) |
| 7.1–7.2   | Variation of time limits by agreement: notification, overriding order | formalised (linked to r 2.11) |
| 8         | Amendments show the original text                              | formalised (compared with PD 17 para 2.2) |
| 9         | Service by the parties                                         | formalised |
| 10.1      | Parts of PD 29 that apply                                      | formalised |
| 10.2–10.6 | Applying for a case management conference: 14 days; 7 days' notice | formalised |
| 10.7–10.9 | Documents for a case management conference: 7 days; case management bundle | formalised |
| 11.1–11.5 | Pre-trial review: advocates, draft trial timetable 2 days before | formalised (11.1, 11.2 structural) |
| 12        | Additional claims managed with the main claim                  | formalised |
| 13.1–13.4 | Evidence for applications: 14 and 7 days, or 28 and 14 days     | formalised |
| 14.1–14.2 | Consent orders; drawing up by the parties                      | formalised (linked to r 58.15) |

Counts (rows of the table): 19 formalised, 0 partial, 1 structural, 1
omitted (para 2.2).

## Source check

The rules cited (rr 2.11, 23.7(3), 58.15) are current on legislation.gov.uk
to 14 December 2026. The texts of PD 12 and PD 14 cited in para 6 are not
published as open pages on justice.gov.uk, so para 6 is modelled only as a
reading of the references it makes. Points in the text:

* [QA pd58-para12] Para 12 applies "Paragraph 5 of Practice Direction 20"
  to case management of additional claims. PD 20 para 5 is "Titles of
  proceedings where there are additional claims"; case management where
  there is a defence to an additional claim is PD 20 para 3
  (`additionalClaimsAtSameCMC`).
* [QA pd58-para14-1] Para 14.1 refers to "paragraph 10.4 of Practice
  Direction 23A". PD 23A has no paragraph 10; consent orders are in PD 23A
  para 8, and para 8.4 is the paragraph about evidence that all relevant
  parties consent (`ConsentApplication14_1`).
* [QA pd58-para2-3] Para 2.3 ends the required marking with a closing
  quotation mark that has no opening one (`claimFormMarking`).
* [QA pd58-pd59-pd12-pd14] Para 6 applies "the practice directions
  supplementing Parts 12 and 14" with modifications to PD 12 para 4.1(1) and
  PD 14 paras 2.1, 3.1 and 3.2. The civil rules index on justice.gov.uk lists
  PD 12 and PD 14 as omitted, so the modifications have nothing to act on.

r 2.8 applies to periods in practice directions (r 2.8(1)(b)), so the "two
days" of para 11.4 is a period of 5 days or less: Saturdays, Sundays, bank
holidays, Christmas Day and Good Friday do not count (r 2.8(4)). The other
periods (7, 14 and 28 days) are longer than 5 days, so every day counts.

PD 59 has provisions corresponding to paras 6, 7, 10.1, 10.2, 10.4, 10.5
and 13 of this practice direction (PD 59 paras 5, 6, 7.1, 7.2, 7.4, 7.5 and
9). Two of them differ in substance. In PD 59 para 7.3 the 14 days run from
receipt of the acknowledgment of the transfer (para 10.3 here). PD 59
para 9.4 allows the parties to agree different periods "provided that the
agreement does not affect the ability to proceed on the date fixed for the
hearing of the application"; para 13.4 here has "provided that the
agreement does not affect the date fixed for the hearing of the
application".
-/

namespace CPR
namespace PD58

open Date Part02 Calendar

/-! ## Para 1: scope and judges -/

/-- Para 1.1: the practice direction applies to commercial claims
proceeding in the commercial list of the Business and Property Division
(compare r 58.1(1), `Part58.partApplies`). -/
abbrev applies (commercialClaim inCommercialList : Bool) : Prop :=
  commercialClaim = true ∧ inCommercialList = true

/-- The judges who may deal with proceedings in the commercial list. -/
inductive Judge
  /-- A Commercial Court judge. -/
  | commercialCourtJudge
  /-- Another judge of the King's Bench Division or the Business and
  Property Division. -/
  | otherKBDOrBPDJudge
  /-- A master of the King's Bench Division. -/
  | kbdMaster
  /-- A district judge. -/
  | districtJudge
  /-- Any other judge. -/
  | other
  deriving DecidableEq, Repr

/-- The judges of r 58.16, as `Part58.Judge`. -/
def Judge.toPart58 : Judge → Part58.Judge
  | .commercialCourtJudge => .commercialCourtJudge
  | .kbdMaster => .kbdMaster
  | .districtJudge => .districtJudge
  | _ => .other

/-- The kind of matter, for para 1.2. -/
structure Matter where
  /-- Para 1.2(1): the matter is an urgent application. -/
  urgentApplication : Bool
  /-- Para 1.2(1): no Commercial Court judge is available. -/
  noCommercialCourtJudgeAvailable : Bool
  /-- Para 1.2(2): an application relating to the enforcement of a
  Commercial Court judgment or order for the payment of money. -/
  moneyEnforcement : Bool
  /-- Para 1.2(2): the court has ordered otherwise. -/
  courtOrderedOtherwise : Bool
  deriving DecidableEq, Repr

/-- Para 1.2: whether judge `j` hears or determines matter `m`.

Modelling choice: a Commercial Court judge may always deal with the matter.
Para 1.2(2) says enforcement applications "will be dealt with by" a master
or district judge; it is read as adding those judges, not as taking the
power away from the Commercial Court judges, as in the modelling choice for
r 58.16 (`Part58.mayExerciseEnforcement`). -/
abbrev mayHear (j : Judge) (m : Matter) : Prop :=
  j = .commercialCourtJudge
    ∨ (j = .otherKBDOrBPDJudge ∧ m.urgentApplication = true ∧
        m.noCommercialCourtJudgeAvailable = true)
    ∨ ((j = .kbdMaster ∨ j = .districtJudge) ∧ m.moneyEnforcement = true ∧
        m.courtOrderedOtherwise = false)

/-- Para 1.2(2) assigns money enforcement to the same judges as r 58.16:
whoever may deal with it under the practice direction, on a matter that is
not an urgent application, may exercise the enforcement jurisdiction under
the rule. -/
theorem enforcement_within_r58_16 (j : Judge) (m : Matter) (_hm : m.moneyEnforcement = true)
    (hu : m.urgentApplication = false) (h : mayHear j m) :
    Part58.mayExerciseEnforcement j.toPart58 true m.courtOrderedOtherwise := by
  rcases h with rfl | ⟨-, h', -⟩ | ⟨rfl | rfl, -, ho⟩
  · exact .inl rfl
  · simp_all
  · exact .inr ⟨rfl, ho, .inl rfl⟩
  · exact .inr ⟨rfl, ho, .inr rfl⟩

/-- A master cannot deal with a non-urgent matter that is not money
enforcement. -/
theorem master_only_enforcement (m : Matter) (h : m.moneyEnforcement = false) :
    ¬ mayHear .kbdMaster m := by
  rintro (h' | ⟨h', -⟩ | ⟨-, h', -⟩) <;> simp_all

/-- Para 1.3: in relation to claims in the commercial list, a reference in
another practice direction to a master or district judge is read as a
reference to a Commercial Court judge. -/
def readReference : Judge → Judge
  | .kbdMaster | .districtJudge => .commercialCourtJudge
  | j => j

theorem readReference_master : readReference .kbdMaster = .commercialCourtJudge := rfl

/-! ## Para 2: starting proceedings -/

/-- Para 2.1: claims in the Commercial Court must be issued in the
Admiralty and Commercial Listing Office. Para 1.4: the Admiralty and
Commercial Registry is the administrative office of the court. -/
def issuingOffice : String := "Admiralty and Commercial Listing Office"

/-- Para 2.3: the words with which the claim form must be marked in the top
right hand corner.

[QA pd58-para2-3] The page prints the words with a closing quotation mark
and no opening one. -/
def claimFormMarking : String := "Business and Property Division, Commercial Court"

/-- The kind of claim, for paras 2.4 and 5. -/
inductive ClaimKind
  | part7
  | part8
  /-- An arbitration claim (Part 62). -/
  | arbitration
  deriving DecidableEq, Repr

/-- Para 2.4: the practice form a claimant must use to start proceedings in
the commercial list. Arbitration claims are outside para 2.4. -/
def claimFormRequired : ClaimKind → Option String
  | .part7 => some "N1(CC)"
  | .part8 => some "N208(CC)"
  | .arbitration => none

/-- Paras 5.1–5.2: the practice form for the acknowledgment of service. -/
def aosFormRequired : ClaimKind → Option String
  | .part7 => some "N9 (CC)"
  | .part8 => some "N210 (CC)"
  | .arbitration => none

/-! ## Para 3: applications before issue -/

/-- Para 3: an application made before the claim form is issued by a party
who intends to bring a claim in the commercial list. -/
structure PreIssueApplication where
  /-- Para 3.1: made to a Commercial Court judge. -/
  toCommercialCourtJudge : Bool
  /-- Para 3.2: the written evidence states that the claimant intends to
  bring proceedings in the commercial list. -/
  evidenceStatesIntention : Bool
  deriving DecidableEq, Repr

/-- Paras 3.1–3.2 are met. -/
def PreIssueApplication.complies (a : PreIssueApplication) : Bool :=
  a.toCommercialCourtJudge && a.evidenceStatesIntention

/-- Para 3.3: the Commercial Court judge may adjourn the application to a
master or a judge who is not a Commercial Court judge if the judge
considers that the proceedings should not be brought in the commercial
list. -/
abbrev mayAdjournToOtherJudge (shouldNotBeInList : Bool) : Prop := shouldNotBeInList = true

/-! ## Para 4: transfer -/

/-- Para 4.1: what another court may do with an application to transfer
proceedings to the commercial list. -/
inductive OtherCourtDisposal
  /-- (1) adjourn it to be heard by a Commercial Court judge. -/
  | adjourn
  /-- (2) dismiss it. -/
  | dismiss
  deriving DecidableEq, Repr

/-- Para 4.4: an application to the Commercial Court to transfer a claim
into the commercial list. -/
structure TransferIn where
  /-- The r 30.5 facts of the order sought. -/
  general : Part30.ListTransfer
  /-- Notice of the application has been given to the court in which the
  claim is proceeding, and the Commercial Court is satisfied of it. -/
  noticeToCurrentCourt : Bool

/-- Para 4.4 with r 30.5 (applied by r 58.4(2)): when the Commercial Court
may order the transfer. -/
abbrev TransferIn.mayOrder (t : TransferIn) : Prop :=
  t.general.valid ∧ t.noticeToCurrentCourt = true

/-- Without notice to the court where the claim is proceeding, no transfer
is ordered, whatever r 30.5 allows. -/
theorem TransferIn.needs_notice (t : TransferIn) (h : t.noticeToCurrentCourt = false) :
    ¬ t.mayOrder := by
  rintro ⟨-, h'⟩; simp_all

/-- Para 4.2: on transfer into the list the court orders the proceedings
to the Commercial Court, Rolls Building, unless the hearing is held outside
London. -/
def transferDestination (heldOutsideLondon : Bool) : Option String :=
  if heldOutsideLondon then none else some "Commercial Court, Rolls Building"

/-- Para 4.3: a defendant's application to transfer proceedings out of the
commercial list is made in the normal time if it is made no later than the
first case management conference. The paragraph also asks for promptness,
which is left as a matter for the court. -/
abbrev transferOutNormallyInTime (appliedOn firstCMC : Date) : Prop :=
  appliedOn.num ≤ firstCMC.num

/-! ## Para 6: PD 12 and PD 14 -/

/-- The document to whose service a provision refers. -/
inductive ServedDocument
  | particularsOfClaim
  | claimForm
  deriving DecidableEq, Repr

/-- Para 6: in the commercial list, a reference in PD 12 para 4.1(1), or in
PD 14 paras 2.1, 3.1 and 3.2, to the particulars of claim is read as a
reference to the claim form. -/
def readServed (inCommercialList : Bool) : ServedDocument → ServedDocument
  | .particularsOfClaim => if inCommercialList then .claimForm else .particularsOfClaim
  | .claimForm => .claimForm

/-- Para 6 matches r 58.8(2), under which r 12.7(1)(a) is read as referring
to the claim form, and r 58.5, under which particulars may follow the
acknowledgment of service. -/
theorem readServed_commercial (d : ServedDocument) : readServed true d = .claimForm := by
  cases d <;> rfl

/-! ## Para 7: variation of time limits by agreement -/

/-- Para 7.1: what the claimant must do after an agreement under r 2.11. -/
structure VariationNotice where
  /-- The court is notified in writing. -/
  courtNotifiedInWriting : Bool
  /-- Brief written reasons for the variation are given. -/
  briefReasons : Bool
  deriving DecidableEq, Repr

def VariationNotice.complies (n : VariationNotice) : Bool :=
  n.courtNotifiedInWriting && n.briefReasons

/-- Para 7.1: a written agreement varying a time limit that r 2.11 allows
triggers the claimant's duty to notify. -/
abbrev mustNotify (t : TimeLimit) (agreedInWriting : Bool) : Prop :=
  agreedInWriting = true ∧ t.variableByAgreement = true

/-- Para 7.2: the court may override the agreement; a time limit the court
has ordered otherwise is outside r 2.11. -/
theorem override_ends_variation (t : TimeLimit) (h : t.courtOrderedOtherwise = true) :
    ¬ mustNotify t true := by
  rintro ⟨-, h'⟩
  simp [TimeLimit.variableByAgreement, h] at h'

/-- Every Part 58 time limit (rr 58.5–58.12), varied by written agreement,
needs a para 7.1 notice. -/
theorem part58_limits_notify : ∀ t ∈ Part58.ownTimeLimits, mustNotify t true := by
  decide

/-! ## Paras 8 and 9: amendments and service -/

/-- Para 8: in the commercial list an amended statement of case must show
the original text, unless the court orders otherwise. -/
def mustShowOriginal (courtOrdersOtherwise : Bool) : Bool := !courtOrdersOtherwise

/-- PD 17 para 2.2: elsewhere the amended statement of case need not show
the original text unless the court directs it. -/
def pd17MustShowOriginal (courtDirects : Bool) : Bool := courtDirects

/-- Where the court makes no order, para 8 requires the original text to be
shown and PD 17 para 2.2 does not. -/
example : mustShowOriginal false = true ∧ pd17MustShowOriginal false = false := ⟨rfl, rfl⟩

/-- Para 9: the parties serve documents and orders, unless the court orders
otherwise. -/
def partiesServe (courtOrdersOtherwise : Bool) : Bool := !courtOrdersOtherwise

/-! ## Para 10: case management -/

/-- Para 10.1: the paragraphs of PD 29 that apply: para 5 (case management
conferences) other than para 5.9, and para 7 (failure to comply with case
management directions). -/
def pd29Applied : List String :=
  ["5.1", "5.2", "5.3", "5.4", "5.5", "5.6", "5.7", "5.8", "7.1", "7.2", "7.3", "7.4"]

def pd29Applies (p : String) : Bool := pd29Applied.contains p

example : pd29Applies "5.2" = true ∧ pd29Applies "5.9" = false ∧ pd29Applies "4.10" = false ∧
    pd29Applies "7.4" = true := by decide

/-- Paras 10.2–10.3: the event from which the claimant's 14 days to apply
for a case management conference run. -/
inductive CMCTrigger
  /-- 10.2(a): Part 7 claim started in the list: the date when all
  defendants who intend to file and serve a defence have done so. -/
  | part7DefencesServed (d : Date)
  /-- 10.2(b): Part 8 claim started in the list: the date when all
  defendants who intend to serve evidence have done so. -/
  | part8EvidenceServed (d : Date)
  /-- 10.3: proceedings transferred into the list: the date of the
  transfer order. -/
  | transferOrder (d : Date)
  deriving DecidableEq, Repr

def CMCTrigger.date : CMCTrigger → Date
  | .part7DefencesServed d | .part8EvidenceServed d | .transferOrder d => d

/-- Paras 10.2–10.3: the claimant applies for a case management conference
in time. Para 10.3 does not apply where the judge held, or gave directions
for, a case management conference when making the transfer order. -/
abbrev applicationInTime (cal : Calendar) (t : CMCTrigger) (appliedOn : Date) : Prop :=
  withinDaysAfter cal 14 t.date appliedOn

theorem applicationInTime_iff (cal : Calendar) (t : CMCTrigger) (d : Date) :
    applicationInTime cal t d ↔ t.date.num ≤ d.num ∧ d.num ≤ t.date.num + 14 :=
  withinDaysAfter_long cal (by decide) t.date d

/-- Paras 10.3–10.5: who may apply for a case management conference. -/
structure CMCApplicationFacts where
  /-- 10.3: the judge held, or gave directions for, a case management
  conference when transferring the proceedings. -/
  cmcDealtWithOnTransfer : Bool
  /-- 10.5: the claimant has not applied in accordance with 10.2 or 10.3. -/
  claimantDefaulted : Bool
  deriving DecidableEq, Repr

/-- Para 10.3: the claimant's duty to apply after a transfer exists unless
the transferring judge dealt with the case management conference. -/
def claimantMustApplyAfterTransfer (f : CMCApplicationFacts) : Bool := !f.cmcDealtWithOnTransfer

/-- Paras 10.4–10.5: any party may apply earlier in writing (10.4) and,
if the claimant has not applied, any other party may apply (10.5). -/
abbrev otherPartyMayApply (early : Bool) (f : CMCApplicationFacts) : Prop :=
  early = true ∨ f.claimantDefaulted = true

/-- Para 10.6: notice of a case management conference fixed by the court
on its own initiative is sufficient if given at least 7 days before it,
unless there are compelling reasons for shorter notice. -/
abbrev ownInitiativeNoticeSufficient (cal : Calendar) (cmc noticeGiven : Date)
    (compellingReasons : Bool) : Prop :=
  atLeastDaysBefore cal 7 cmc noticeGiven ∨ compellingReasons = true

/-- Para 10.7: the documents each party files and serves. -/
structure CMCDocuments where
  /-- (1) a completed case management information sheet. -/
  informationSheet : Bool
  /-- The party intends to seek an order at the conference other than
  directions referred to in the information sheet. -/
  seeksOtherOrder : Bool
  /-- (2) an application notice for that order. -/
  applicationNotice : Bool
  deriving DecidableEq, Repr

def CMCDocuments.complete (c : CMCDocuments) : Bool :=
  c.informationSheet && (!c.seeksOtherOrder || c.applicationNotice)

/-- Para 10.7: the documents are in time if filed and served not less than
7 days before the conference. -/
abbrev cmcDocumentsInTime (cal : Calendar) (cmc filed : Date) : Prop :=
  atLeastDaysBefore cal 7 cmc filed

/-- Seven days is longer than 5 days, so weekends count: the last day is
8 days before the conference. -/
theorem cmcDocumentsInTime_iff (cal : Calendar) (cmc d : Date) :
    cmcDocumentsInTime cal cmc d ↔ d.num + 8 ≤ cmc.num :=
  atLeastDaysBefore_long cal (by decide) cmc d

/-- Para 10.8(3): the contents of the case management bundle. -/
structure CMBundle where
  /-- (a) the claim form. -/
  claimForm : Bool
  /-- (b) all statements of case (excluding schedules). -/
  statementsOfCase : Bool
  /-- (b) a summary of a statement of case has been filed. -/
  summaryFiled : Bool
  /-- (b) the bundle contains that summary (and not the full statement). -/
  summaryIncluded : Bool
  /-- (c) the case memorandum (10.8(1)). -/
  caseMemorandum : Bool
  /-- (d) the list of issues (10.8(2)). -/
  listOfIssues : Bool
  /-- (e) the case management information sheets. -/
  informationSheets : Bool
  /-- (e) a pre-trial timetable has been agreed or ordered. -/
  timetableExists : Bool
  /-- (e) that timetable. -/
  timetable : Bool
  /-- (f) the principal orders of the court. -/
  principalOrders : Bool
  /-- (g) any written agreement of the parties as to disclosure. -/
  disclosureAgreement : Bool
  deriving DecidableEq, Repr

/-- Para 10.8(3): the bundle is complete. Where a summary of a statement of
case has been filed, the summary takes the place of the full statement. -/
def CMBundle.complete (b : CMBundle) : Bool :=
  b.claimForm && (if b.summaryFiled then b.summaryIncluded else b.statementsOfCase)
    && b.caseMemorandum && b.listOfIssues && b.informationSheets
    && (!b.timetableExists || b.timetable) && b.principalOrders && b.disclosureAgreement

/-- Para 10.8: copies of the bundle are provided at least 7 days before the
first case management conference (or any earlier hearing at which the court
may give case management directions); para 10.9: revisions at least 7 days
before any later such hearing. Both are the same test. -/
abbrev bundleInTime (cal : Calendar) (hearing provided : Date) : Prop :=
  atLeastDaysBefore cal 7 hearing provided

/-! ## Para 11: pre-trial review -/

/-- Para 11.4: the claimant files the draft trial timetable at least two
days before the hearing of the pre-trial review. Two days is a period of 5
days or less, so r 2.8(4) excludes weekends and bank holidays. -/
abbrev draftTimetableInTime (cal : Calendar) (ptr filed : Date) : Prop :=
  atLeastDaysBefore cal 2 ptr filed

/-- The last day for filing the draft trial timetable. -/
def draftTimetableLastDay (cal : Calendar) (ptr : Date) : Option Date :=
  lastDayBefore cal 2 ptr

theorem draftTimetableLastDay_sound (cal : Calendar) (ptr d : Date)
    (h : draftTimetableLastDay cal ptr = some d) (hd : 0 < d.num) :
    draftTimetableInTime cal ptr d :=
  Part23.lastDayBefore_sound cal (by decide) ptr d h hd

/-- Para 11.4: the draft timetable identifies the parts not agreed and
gives short explanations of the disagreement. -/
structure DraftTimetable where
  hasDisagreements : Bool
  disagreementsIdentified : Bool
  shortExplanations : Bool
  deriving DecidableEq, Repr

def DraftTimetable.complies (d : DraftTimetable) : Bool :=
  !d.hasDisagreements || (d.disagreementsIdentified && d.shortExplanations)

/-- Para 11.5: the court sets a timetable for the trial at the pre-trial
review unless one has been fixed already, or the court considers that it
would be inappropriate to do so or appropriate to do so later. -/
def setsTrialTimetable (alreadyFixed inappropriate later : Bool) : Bool :=
  !alreadyFixed && !inappropriate && !later

/-! ## Para 12: counterclaims and other additional claims -/

/-- Para 12: unless the court orders otherwise, case management directions
for an additional claim are given at the same case management conferences
as those for the main claim.

[QA pd58-para12] Para 12 applies "Paragraph 5 of Practice Direction 20";
the case management provisions are in PD 20 para 3 (para 3.1 says the
hearing for an additional claim will normally be at the same time as the
case management hearing for the original claim). -/
def additionalClaimsAtSameCMC (courtOrdersOtherwise : Bool) : Bool := !courtOrdersOtherwise

/-! ## Para 13: evidence for applications -/

/-- Para 13.1–13.2: the periods for evidence in answer and in reply, in
days. Para 13.2 applies where the application is likely to need an oral
hearing of more than half a day. -/
def answerDays (longHearing : Bool) : Nat := if longHearing then 28 else 14
def replyDays (longHearing : Bool) : Nat := if longHearing then 14 else 7

/-- Para 13.1(2): evidence in answer is in time if filed and served within
the period after the application is served. -/
abbrev answerInTime (cal : Calendar) (longHearing : Bool) (appServed d : Date) : Prop :=
  withinDaysAfter cal (answerDays longHearing) appServed d

/-- Para 13.1(3): evidence in reply is in time if filed and served within
the period after service of the evidence in answer. -/
abbrev replyInTime (cal : Calendar) (longHearing : Bool) (answerServed d : Date) : Prop :=
  withinDaysAfter cal (replyDays longHearing) answerServed d

/-- The periods are all longer than 5 days, so every day counts. -/
theorem answerInTime_iff (cal : Calendar) (b : Bool) (s d : Date) :
    answerInTime cal b s d ↔ s.num ≤ d.num ∧ d.num ≤ s.num + answerDays b := by
  cases b <;> exact withinDaysAfter_long cal (by decide) s d

theorem replyInTime_iff (cal : Calendar) (b : Bool) (s d : Date) :
    replyInTime cal b s d ↔ s.num ≤ d.num ∧ d.num ≤ s.num + replyDays b := by
  cases b <;> exact withinDaysAfter_long cal (by decide) s d

/-- Para 13.2 doubles both periods. -/
theorem long_hearing_doubles :
    answerDays true = 2 * answerDays false ∧ replyDays true = 2 * replyDays false := by
  simp [answerDays, replyDays]

/-- Paras 13.1–13.2: the number of days after service of the application
by which the evidence in reply is due, where the evidence in answer is
served on the last day for it. -/
def fullTimetableDays (longHearing : Bool) : Nat := answerDays longHearing + replyDays longHearing

/-- Para 13.3: the hearing date means that the periods for evidence in
answer and in reply cannot both be achieved. The evidence must then be
filed and served as soon as possible and in time for the application to
proceed fairly on the date fixed.

Modelling choice: the periods "cannot both be achieved" when the hearing
falls on or before the last day for evidence in reply, counted from service
of the application with each period used in full. -/
def para13_3Applies (appServed hearing : Date) (longHearing : Bool) : Bool :=
  hearing.num ≤ appServed.num + fullTimetableDays longHearing

/-- Para 13.4: the parties may agree different periods under r 2.11 only
if the agreement does not affect the hearing date. -/
abbrev agreedPeriodsPermitted (t : TimeLimit) (affectsHearingDate : Bool) : Prop :=
  t.variableByAgreement = true ∧ affectsHearingDate = false

/-! ## Para 14: judgments and orders -/

/-- Para 14.1: an application for a consent order includes a draft signed
on behalf of all parties to whom it relates. This is the requirement of
r 58.15(2), which the paragraph restates.

[QA pd58-para14-1] The paragraph's cross-reference to "paragraph 10.4 of
Practice Direction 23A" points to a paragraph that does not exist; the
consent order provisions of PD 23A are in para 8. -/
abbrev ConsentApplication14_1 := Part58.ConsentApplication

abbrev ConsentApplication14_1.complies (a : ConsentApplication14_1) : Prop :=
  a.draftIncluded = true ∧ ∀ p ∈ a.partiesConcerned, p ∈ a.signedOnBehalfOf

theorem para14_1_is_r58_15_2 (a : ConsentApplication14_1) :
    a.complies ↔ Part58.ConsentApplication.compliant a := Iff.rfl

/-- Para 14.2 (with r 58.15(1)): the parties draw up judgments and orders,
except orders made on the court's own initiative and where the court orders
otherwise. -/
theorem parties_draw_up (x : Part40.DrawingUp) (h1 : x.ownInitiative = false)
    (h2 : x.courtOrderedOtherwise = false) (h3 : x.dispensed = false) :
    Part58.drafter x = .party :=
  Part58.parties_draw_by_default x h1 h2 h3

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- The last defence is served on Monday 1 March 2027: the claimant must
apply for a case management conference by Monday 15 March 2027. -/
example : applicationInTime ew (.part7DefencesServed (ymd 2027 3 1)) (ymd 2027 3 15) ∧
    ¬ applicationInTime ew (.part7DefencesServed (ymd 2027 3 1)) (ymd 2027 3 16) := by decide

/-- For a case management conference on Tuesday 6 April 2027, the
information sheet must be filed and served by Monday 29 March 2027 (7 clear
days, Easter included, since the period is longer than 5 days). Monday
29 March 2027 is Easter Monday, so in practice the sheet is filed by
Thursday 25 March, the court office being closed from Good Friday to Easter
Monday. -/
example : cmcDocumentsInTime ew (ymd 2027 4 6) (ymd 2027 3 29) ∧
    ¬ cmcDocumentsInTime ew (ymd 2027 4 6) (ymd 2027 3 30) := by decide

/-- For a pre-trial review on Tuesday 30 March 2027, Good Friday, the weekend
and Easter Monday do not count, so the draft trial timetable must be filed
by Tuesday 23 March 2027. -/
example : draftTimetableLastDay ew (ymd 2027 3 30) = some (ymd 2027 3 23) := by decide

/-- An application served on Thursday 23 December 2027: evidence in answer
is due by Thursday 6 January 2028, or by Thursday 20 January 2028 if the
hearing is likely to take more than half a day. -/
example : answerInTime ew false (ymd 2027 12 23) (ymd 2028 1 6) ∧
    ¬ answerInTime ew false (ymd 2027 12 23) (ymd 2028 1 7) ∧
    answerInTime ew true (ymd 2027 12 23) (ymd 2028 1 20) := by decide

end PD58
end CPR
