import CPR.Part02.Time
import CPR.Part12.DefaultJudgment
import CPR.PD.PD54C

/-!
# Practice Direction – Devolution Issues, paras 5 to 9 and 12 to 20: raising an issue, notice, particular proceedings and appeals

The module docstring of `CPR/PD/PDDevolutionIssues/Main.lean` has the source,
the paragraph status table and the source check for the whole practice
direction. This file type-checks on its own (it does not import `Main`) and
shares the namespace `CPR.PDDevolutionIssues`, using names that `Main` does
not use.
-/

namespace CPR
namespace PDDevolutionIssues

open Date Part02 Calendar

/-! ## Paras 5–6: whether a devolution issue arises -/

/-- Paras 5–6: how the question comes before the court. -/
structure Contention where
  /-- 5.1: a party wishes to raise an issue that may be a devolution issue. -/
  raisedByParty : Bool
  /-- 5.2: the materials before the court indicate that such an issue may
  arise, whether or not the parties use the term. -/
  materialsIndicate : Bool
  /-- 6.2: the party's contention appears to the court to be frivolous or
  vexatious. -/
  frivolousOrVexatious : Bool
  deriving DecidableEq, Repr

/-- Paras 5.1–5.2: the question is to be considered. -/
def Contention.toBeConsidered (c : Contention) : Bool := c.raisedByParty || c.materialsIndicate

/-- Para 6.2: the court "may decide that a devolution issue shall not be
taken to arise" where the contention appears frivolous or vexatious.

Modelling choice: para 6.2 states a power. Para 2 of each schedule states a
rule: a devolution issue "is not to be taken to arise" (Schedule 9 to the
2006 Act; "shall not be taken to arise" in the NIA and the SA) merely
because of such a contention. The power is modelled, as printed. -/
abbrev mayTreatAsNotArising (c : Contention) : Prop :=
  c.raisedByParty = true ∧ c.frivolousOrVexatious = true

/-- Para 6.3: a court that determines that a devolution issue arises "must
state what that devolution issue is clearly and concisely". -/
abbrev determinationComplies (issueStated : Bool) : Prop := issueStated = true

/-! ## Para 7: the devolution issue notice -/

/-- The facts that fix whether notice is given and what it contains. -/
structure NoticeFacts where
  /-- 7.2: the court is receiving a reference. -/
  receivingReference : Bool
  /-- 7.2: it finds a devolution issue that the referring court did not
  identify. -/
  furtherIssue : Bool
  /-- 7.3: the proceedings are criminal. -/
  criminal : Bool
  /-- 7.3(3): the defendant is remanded in custody. -/
  remandedInCustody : Bool
  /-- 7.3(3): the trial has commenced. -/
  trialCommenced : Bool
  /-- 7.4: the issue arises in an appeal. -/
  appeal : Bool
  /-- 7.4(3): the issue was raised in the court below. -/
  raisedBelow : Bool
  deriving DecidableEq, Repr

/-- Paras 7.1–7.2: the court must order a devolution issue notice, in form
DI 1, to each of the Attorney General and the Assembly who is not already a
party; a court receiving a reference need not, unless it finds a further
issue. -/
def NoticeFacts.noticeRequired (f : NoticeFacts) (alreadyParty : Bool) : Bool :=
  !alreadyParty && (!f.receivingReference || f.furtherIssue)

/-- The contents of a devolution issue notice. -/
structure Notice where
  /-- Form DI 1: details of the devolution issue. -/
  issueStated : Bool
  /-- 7.5: the date by which the recipient must notify the court. -/
  replyDateGiven : Bool
  /-- 7.2(1): what issue has been referred. -/
  referredIssue : Bool
  /-- 7.2(2): what further issue has arisen. -/
  furtherIssue : Bool
  /-- 7.2(3): the referring court. -/
  referringCourt : Bool
  /-- 7.3(1): whether the proceedings have been adjourned. -/
  adjourned : Bool
  /-- 7.3(2): whether the defendant is remanded in custody. -/
  custody : Bool
  /-- 7.3(3): when the custody time limit expires. -/
  custodyTimeLimit : Bool
  /-- 7.4(1): that the issue arises in an appeal. -/
  inAppeal : Bool
  /-- 7.4(2): the court whose decision is appealed. -/
  courtBelow : Bool
  /-- 7.4(3): that the issue is raised for the first time on appeal. -/
  firstRaisedOnAppeal : Bool
  /-- 7.4(3): that it was raised below, the decision reached, and the date of
  the previous notice. -/
  historyBelow : Bool
  deriving DecidableEq, Repr

/-- Paras 7.2–7.5: the notice has every statement the facts call for. -/
def Notice.complete (f : NoticeFacts) (n : Notice) : Bool :=
  n.issueStated && n.replyDateGiven
    && (!(f.receivingReference && f.furtherIssue)
        || (n.referredIssue && n.furtherIssue && n.referringCourt))
    && (!f.criminal
        || (n.adjourned && n.custody
            && (!(f.remandedInCustody && !f.trialCommenced) || n.custodyTimeLimit)))
    && (!f.appeal
        || (n.inAppeal && n.courtBelow
            && (if f.raisedBelow then n.historyBelow else n.firstRaisedOnAppeal)))

/-- Para 7.3(3): where the defendant is in custody awaiting trial, a notice
that does not give the expiry of the custody time limit is incomplete. -/
theorem custody_time_limit_needed (f : NoticeFacts) (n : Notice) (hc : f.criminal = true)
    (hr : f.remandedInCustody = true) (ht : f.trialCommenced = false)
    (h : n.custodyTimeLimit = false) : n.complete f = false := by
  simp [Notice.complete, hc, hr, ht, h]

/-- Para 7.5: the date in the notice is "14 days ... after the date of the
notice", unless the court directs a longer period. -/
def defaultReplyDate (notice : Date) : Date := notice + 14

/-- Para 7.6: a direction for a longer period. The court may give it before
the notice is given, or before or after the period in the notice expires, so
the direction has no time condition. -/
structure Extension where
  /-- The circumstances are exceptional. -/
  exceptional : Bool
  /-- The date specified. -/
  date : Date
  deriving DecidableEq, Repr

/-- Para 7.6: the power exists in exceptional circumstances, and the date
specified is "longer than 14 days after the date of the notice". -/
abbrev Extension.valid (notice : Date) (e : Extension) : Prop :=
  e.exceptional = true ∧ (defaultReplyDate notice).num < e.date.num

/-- Paras 7.5–7.6: the date by which the Attorney General or the Assembly
must notify the court of an intention to take part. -/
def replyDate (notice : Date) : Option Extension → Date
  | none => defaultReplyDate notice
  | some e => e.date

/-- Paras 7.5 and 8.1: the notice in form DI 2 is in time on day `d`.

Modelling choice: para 7.5 gives the date by which the Attorney General or
the Assembly "must notify the court", and para 8.1 requires the notice to
be sent "within the time specified". `d` is taken to be the day the notice
reaches the court. On the other reading it is enough that the notice is
sent on or before the date specified, so `d` is the day of sending. The
readings differ for a notice sent on or before the date specified that
reaches the court after it. -/
abbrev repliedInTime (notice : Date) (ext : Option Extension) (d : Date) : Prop :=
  d.num ≤ (replyDate notice ext).num

/-- Modelling choice: in proceedings governed by the CPR the reply is an act
done at the court office within a period specified under a practice
direction, so r 2.8(5) is taken to apply: if the office is closed on the
date specified, the next day on which it is open is in time. On the other
reading the date in the notice is fixed and r 2.8(5) has no part. The two
readings differ only when the date specified is a day on which the office
is closed. -/
abbrev repliedInTimeCivil (isOpen : Date → Bool) (notice : Date) (ext : Option Extension)
    (d : Date) : Prop :=
  inTimeAtCourtOffice isOpen (replyDate notice ext) d

/-- A reply in time on the plain reading is in time under r 2.8(5). -/
theorem repliedInTimeCivil_of_plain (isOpen : Date → Bool) (notice : Date)
    (ext : Option Extension) (d : Date) (h : repliedInTime notice ext d) :
    repliedInTimeCivil isOpen notice ext d := Or.inl h

/-- A valid direction under para 7.6 always gives more than 14 days. -/
theorem extension_is_longer (notice : Date) (e : Extension) (h : e.valid notice) :
    (defaultReplyDate notice).num < (replyDate notice (some e)).num := h.2

/-- Para 7.7: how the court sends the notice. -/
structure Transmission where
  /-- 7.7(1): the day the notice is faxed to the Attorney General's Office
  and to the Counsel General for the Assembly. -/
  faxed : Date
  /-- 7.7(2): the day a copy is sent by first class post. -/
  posted : Date
  deriving DecidableEq, Repr

/-- Para 7.7: the fax is sent on the date of the notice and the copy is
posted "on the same day as a fax is sent". -/
abbrev Transmission.complies (notice : Date) (t : Transmission) : Prop :=
  t.faxed = notice ∧ t.posted = t.faxed

/-- Para 7.10(1): where neither the Attorney General nor the Assembly notifies
the court within the specified time, the proceedings "should immediately
continue on expiry of the period". -/
abbrev proceedingsContinue (notice : Date) (ext : Option Extension)
    (attorneyGeneralReplied assemblyReplied : Bool) (d : Date) : Prop :=
  attorneyGeneralReplied = false ∧ assemblyReplied = false
    ∧ (replyDate notice ext).num < d.num

/-! ## Para 8: taking part and requiring a reference -/

/-- Annex 1: the four forms. -/
inductive Form
  /-- Notice of devolution issue (para 7.1). -/
  | di1
  /-- Notice of intention to become a party (para 8.1). -/
  | di2
  /-- Notice requiring a reference to the Judicial Committee (para 8.3). -/
  | di3
  /-- Reference to another court (para 10.3(1)). -/
  | di4
  deriving DecidableEq, Repr

/-- Who completes each form. Each document need only be "substantially in
the form" (paras 7.1, 8.1, 8.3 and 10.3(1)). -/
inductive Author
  | court
  | attorneyGeneralOrAssembly
  deriving DecidableEq, Repr

def Form.author : Form → Author
  | .di1 | .di4 => .court
  | .di2 | .di3 => .attorneyGeneralOrAssembly

/-- A recipient of a notice in form DI 2 or DI 3. -/
inductive Recipient
  | court
  | otherParties
  /-- The other of the Attorney General and the Assembly. -/
  | otherOfTheTwo
  deriving DecidableEq, Repr

/-- Paras 8.1 and 8.3: the notice goes to the court and the other parties,
"and to each other if only one of them has become a party". -/
def noticeRecipients (bothAreParties : Bool) : List Recipient :=
  if bothAreParties then [.court, .otherParties] else [.court, .otherParties, .otherOfTheTwo]

/-- Para 8.3: only a person who is a party may give the notice in form DI 3;
it is given "as soon as practicable" and has no fixed period. -/
abbrev mayGiveDI3 (isParty : Bool) : Prop := isParty = true

/-! ## Para 9: whether to refer -/

/-- Para 9.1: the court decides whether to refer only if it is not required
to refer the issue to the Judicial Committee. -/
def courtDecidesWhetherToRefer (requiredToRefer : Bool) : Bool := !requiredToRefer

/-- Para 9.4: the circumstances to which the court has regard "in
particular". -/
inductive Factor
  /-- (1) the importance of the issue to the public in general. -/
  | publicImportance
  /-- (2) its importance to the original parties. -/
  | importanceToParties
  /-- (3) whether a decision on the reference will be decisive. -/
  | decisive
  /-- (4) whether all the relevant findings of fact have been made. -/
  | findingsOfFact
  /-- (5) the delay a reference would entail. -/
  | delay
  /-- (6) the additional costs. -/
  | costs
  deriving DecidableEq, Repr

/-- Para 9.4(4): an issue "will not, unless there are exceptional
circumstances, be suitable for a reference if it has to be referred on the
basis of assumed facts". -/
def suitableOnFacts (factsFound exceptional : Bool) : Bool := factsFound || exceptional

/-- Paras 9.5–9.6: the decision on whether to refer. -/
structure ReferenceDecision where
  /-- The court refers the issue. -/
  refers : Bool
  /-- 9.5: the court states its reasons. -/
  reasonsStated : Bool
  /-- 9.6: directions for the future conduct of the action, including the
  participation of the Attorney General and the Assembly if parties. -/
  directionsGiven : Bool
  deriving DecidableEq, Repr

/-- Paras 9.5–9.6: reasons in either case ("should"), and directions where
the court declines to refer. -/
def ReferenceDecision.complies (d : ReferenceDecision) : Bool :=
  d.reasonsStated && (d.refers || d.directionsGiven)

/-! ## Para 12.1: the Welsh language -/

/-- Legislation whose English and Welsh texts have equal standing under
s 156(1) of the Government of Wales Act 2006. -/
inductive BilingualLegislation
  /-- s 156(1)(a): an Assembly Measure in both languages when enacted. -/
  | assemblyMeasure
  /-- s 156(1)(a): an Act of the Senedd in both languages when enacted. -/
  | actOfTheSenedd
  /-- s 156(1)(b): subordinate legislation in both languages when made. -/
  | subordinateLegislation
  deriving DecidableEq, Repr

/-- Para 12.1, as printed: the legislation whose two texts the contention
compares is "any Assembly subordinate legislation".

[QA pddevolution-para12-1] An Assembly Measure and an Act of the Senedd are
not within those words. -/
def para12_1Covers : BilingualLegislation → Bool
  | .subordinateLegislation => true
  | _ => false

/-- Para 12.1: a party whose contention on a devolution issue "involves
comparison of the Welsh and English texts of any Assembly subordinate
legislation ... must give notice to the court as soon as possible".

[QA pddevolution-para12-3] Para 12.3 adds the practice directions "of 16
October 1998" and "of 26 April 1999" on the use of the Welsh language. They
are identified by date only and have no declaration. -/
abbrev languageNoticeRequired (l : BilingualLegislation) (comparesTexts : Bool) : Prop :=
  comparesTexts = true ∧ para12_1Covers l = true

/-- [QA pddevolution-para12-1] As printed, para 12.1 requires no notice
where the contention compares the two texts of an Act of the Senedd. -/
theorem no_notice_for_act_of_the_senedd (c : Bool) :
    ¬ languageNoticeRequired .actOfTheSenedd c := by
  simp [para12_1Covers]

/-! ## Para 13: consent of the Attorney General -/

/-- The day on which the repeal of s 19 of the Crown Proceedings Act 1947
took effect (S.I. 2005/2712, Sch 1 para 3). -/
def section19Repealed : Date := Date.ofYMD 2005 10 1

/-- [QA pddevolution-para13] Para 13 is headed "Crown Proceedings Act 1947
(Section 19)" and says that the Attorney General "will give any necessary
consent" to transfer to, and trial at, Cardiff. Whether s 19 is in force on
day `d`. -/
def section19InForce (d : Date) : Bool := decide (d.num < section19Repealed.num)

/-- [QA pddevolution-para13] Section 19 has not been in force on any day
since 1 October 2005, so no consent under it can be necessary. -/
theorem section19_not_in_force (d : Date) (h : section19Repealed.num ≤ d.num) :
    section19InForce d = false := by
  simp [section19InForce]; omega

/-- Para 13(1) and (2): the district registry to which the proceedings are
transferred, or the place of trial. -/
inductive Place
  /-- "The Law Courts, Cathays Park, Cardiff" (13(1)); "Cardiff" (13(2)). -/
  | cardiff
  /-- "such other district registry" or "such other trial location". -/
  | other
  deriving DecidableEq, Repr

/-- Para 13(1) and (2): the consent covers Cardiff, and another place only
where the court "(exceptionally)" directs it. -/
def consentCovers (p : Place) (exceptionallyDirected : Bool) : Bool :=
  match p with
  | .cardiff => true
  | .other => exceptionallyDirected

/-- Para 13: the Attorney General "will give any necessary consent" once the
court "has determined that a devolution issue arises". A consent is
necessary only while s 19 is in force. -/
def consentWillBeGiven (issueDetermined : Bool) (d : Date) (p : Place)
    (exceptionallyDirected : Bool) : Bool :=
  issueDetermined && section19InForce d && consentCovers p exceptionallyDirected

/-- [QA pddevolution-para13] On and after 1 October 2005 para 13 promises
nothing, whatever the place. -/
theorem no_consent_after_repeal (i : Bool) (d : Date) (p : Place) (e : Bool)
    (h : section19Repealed.num ≤ d.num) : consentWillBeGiven i d p e = false := by
  simp [consentWillBeGiven, section19_not_in_force d h]

/-! ## Para 14.1: judicial review -/

/-- The practice directions to Part 54 that para 14.1 concerns. -/
inductive Part54PD
  /-- PD 54C: Administrative Court (Venue). -/
  | pd54C
  /-- PD 54D: Planning Court claims and appeals to the Planning Court. -/
  | pd54D
  deriving DecidableEq, Repr

/-- Para 14.1, as printed: "Practice Direction 54D contains provisions about
where judicial review proceedings may be started in the Administrative
Court." -/
def para14_1Cites : Part54PD := .pd54D

/-- The practice direction whose para 2.1 says where proceedings in the
Administrative Court are started (`PD54C.Claim.properOffice`). -/
def whereStartedIsIn : Part54PD := .pd54C

/-- [QA pddevolution-para14-1] Para 14.1 names a practice direction other
than the one that has the provisions. -/
theorem para14_1_names_another_pd : para14_1Cites ≠ whereStartedIsIn := by decide

/-- Under PD 54C para 2.1, a claim that is most closely connected with Wales
and is not in an excepted class is started at the Cardiff office. -/
example : (PD54C.Claim.mk none .wales .cardiff).properOffice = .cardiff := rfl

/-! ## Paras 15–16: family and civil proceedings -/

/-- Paras 15.6–15.7, 16.4 and 19.4: a party who did not raise the devolution
issue in the document or at the hearing the paragraph names needs the
court's permission to raise it later. -/
def mayRaise (raisedWhereRequired permission : Bool) : Bool := raisedWhereRequired || permission

/-- A late issue cannot be raised without permission. -/
theorem late_issue_needs_permission : mayRaise false false = false := rfl

/-- A party to civil proceedings. -/
inductive Party
  | claimant
  | defendant
  deriving DecidableEq, Repr

/-- A document in civil proceedings. -/
inductive Document
  | claimForm
  | particularsOfClaim
  | defence
  /-- Written evidence filed with the acknowledgment of service in a Part 8
  claim (r 8.5(3)). -/
  | part8WrittenEvidence
  deriving DecidableEq, Repr

/-- Para 16.1: the document in which a party specifies that the claim raises a
devolution issue, and the relevant provisions of the GWA. -/
def specifyingDocument : Party → (part8 : Bool) → Document
  | .claimant, _ => .claimForm
  | .defendant, false => .defence
  | .defendant, true => .part8WrittenEvidence

/-- Para 16.2: the document that must contain the facts, circumstances and
points of law, "in sufficient detail to enable the court to determine
whether a devolution issue arises".

[QA pddevolution-para16-2] Modelling choice: the paragraph names "the
particulars of claim" for a claimant and gives a Part 8 alternative for the
defendant only. Part 16 does not apply to a Part 8 claim (r 16.1), so a
Part 8 claimant has no particulars of claim; the function returns `none`
there. On the other reading the Part 8 claimant puts the matters in the
claim form or the written evidence filed with it (r 8.5(1)). -/
def factsDocument : Party → (part8 : Bool) → Option Document
  | .claimant, false => some .particularsOfClaim
  | .claimant, true => none
  | .defendant, false => some .defence
  | .defendant, true => some .part8WrittenEvidence

/-- [QA pddevolution-para16-2] As printed, para 16.2 names no document for a
claimant who uses the Part 8 procedure. -/
theorem part8_claimant_has_no_document : factsDocument .claimant true = none := rfl

/-- The civil courts of para 16. -/
inductive CivilCourt
  | countyCourt
  | highCourt
  deriving DecidableEq, Repr

/-- Judges of those courts. -/
inductive Judge
  | districtJudge
  | circuitJudge
  | master
  | highCourtJudge
  deriving DecidableEq, Repr

/-- Para 16.3: where a question that might be a devolution issue is raised
during the proceedings, a directions hearing "must take place" and the
matter is referred to "a circuit judge (in County Court actions) or a High
Court judge (in High Court actions)", whether or not the allocation rules
apply. -/
def determiningJudge : CivilCourt → Judge
  | .countyCourt => .circuitJudge
  | .highCourt => .highCourtJudge

/-- Para 16.3: a District Judge or Master does not decide whether a devolution
issue arises. -/
theorem not_for_district_judge_or_master (c : CivilCourt) :
    determiningJudge c ≠ .districtJudge ∧ determiningJudge c ≠ .master := by
  cases c <;> decide

/-- Para 16.5: "Where any party has specified that a devolution issue arises,
no default judgment can be obtained." -/
def defaultJudgmentBarred (claimantSpecified defendantSpecified : Bool) : Bool :=
  claimantSpecified || defendantSpecified

/-- Para 16.5 with r 12.2(c): the r 12.2 exclusions for a claim, given the
other exclusions. -/
def exclusions (claimantSpecified defendantSpecified : Bool) (base : Part12.Exclusions) :
    Part12.Exclusions :=
  { base with
    excludedByRuleOrPD :=
      base.excludedByRuleOrPD || defaultJudgmentBarred claimantSpecified defendantSpecified }

/-- Para 16.5: once a party has specified a devolution issue, the claimant can
never obtain default judgment, whatever the defendant's default. -/
theorem no_default_judgment (c : Part12.Claim) (t : Date) (cs ds : Bool)
    (base : Part12.Exclusions) (h : defaultJudgmentBarred cs ds = true)
    (hc : c.exclusions = exclusions cs ds base) : ¬ c.mayObtainDefaultJudgment t := by
  rintro ⟨h1, -⟩
  simp [hc, exclusions, Part12.Exclusions.any, h] at h1

/-- Para 16.5 says "any party": a claimant who specifies a devolution issue in
the claim form cannot obtain default judgment against a defendant who does
nothing. -/
theorem claimant_own_specification_bars : defaultJudgmentBarred true false = true := rfl

/-! ## Paras 17–18: criminal proceedings and magistrates' courts -/

/-- Para 18.1(3): the persons to whom written notice of the issue is given in
a magistrates' court, "as soon as practicable" after the not guilty plea,
complaint or application. -/
inductive MagistratesRecipient
  | prosecution
  | otherParty
  | court
  deriving DecidableEq, Repr

def magistratesNoticeTo (otherPartyExists : Bool) : List MagistratesRecipient :=
  if otherPartyExists then [.prosecution, .otherParty, .court] else [.prosecution, .court]

/-- A court dealing with criminal proceedings at first instance. -/
inductive CriminalCourt
  | magistrates
  | crownCourt
  deriving DecidableEq, Repr

/-- Para 18.2: where proceedings are "to be committed or transferred to the
Crown Court by the magistrates", whether a devolution issue arises is "a
matter for the Crown Court".

[QA pddevolution-para18-2] The paragraph does not use the word "send", the
word of s 51(1) of the Crime and Disorder Act 1998. The argument stands for
whichever of those steps takes the proceedings to the Crown Court. -/
def decidesWhetherIssueArises (committedOrTransferred : Bool) : CriminalCourt :=
  if committedOrTransferred then .crownCourt else .magistrates

/-- A pre-trial hearing in the Crown Court. -/
inductive CrownCourtHearing
  /-- Para 17, as printed: "the Plea and Directions Hearing". -/
  | pleaAndDirections
  /-- Criminal Procedure Rules 2025, r 3.21(1)(b): the "plea and trial
  preparation hearing". -/
  | pleaAndTrialPreparation
  deriving DecidableEq, Repr

/-- Para 17, as printed: the hearing at which a defendant in the Crown Court
"should" raise a devolution issue. -/
def para17Names : CrownCourtHearing := .pleaAndDirections

/-- The hearing that r 3.21(1)(b) of the Criminal Procedure Rules 2025
requires the Crown Court to conduct. -/
def rule3_21Requires : CrownCourtHearing := .pleaAndTrialPreparation

/-- [QA pddevolution-para17] Para 17 names a hearing other than the one the
Criminal Procedure Rules 2025 require. -/
theorem para17_names_another_hearing : para17Names ≠ rule3_21Requires := by decide

/-- Para 17: the defendant raises the issue at the hearing the paragraph
names. -/
abbrev raisedAtProperHearing (raisedAt : CrownCourtHearing) : Prop := raisedAt = para17Names

/-! ## Paras 19–20: appeals -/

/-- Paras 19.3 and 20: what a notice starting an appeal says about a
devolution issue.

[QA pddevolution-para19-3] Para 19.3 calls the document "the application
notice (or the notice of appeal or notice of motion as the case may be)".
In a civil appeal it is the appellant's notice (r 52.12(1)). -/
structure AppealNotice where
  /-- 19.3(1), 20(1): that the appeal raises a devolution issue, and the
  relevant provisions of the GWA. -/
  issueAndProvisions : Bool
  /-- 19.3(2), 20(2): the facts, circumstances and points of law, in
  sufficient detail. -/
  factsAndLaw : Bool
  /-- 19.3(3), 20: whether the issue was considered in the court below. -/
  statesWhetherConsideredBelow : Bool
  /-- 19.3(3), 20: details of the decision below. -/
  decisionDetails : Bool
  deriving DecidableEq, Repr

/-- Para 19.3: an application for permission to appeal to the Court of Appeal,
or an appeal brought without permission, specifies all three matters, with
details of the decision where the issue was considered below. -/
def AppealNotice.compliesPara19 (consideredBelow : Bool) (n : AppealNotice) : Bool :=
  n.issueAndProvisions && n.factsAndLaw && n.statesWhetherConsideredBelow
    && (!consideredBelow || n.decisionDetails)

/-- Para 20: a notice of appeal from a magistrates' court to the Crown Court
"must specify whether the devolution issue was considered in the court below
and if so, provide details of the decision. If it was not so considered, the
notice should specify" the matters in (1) and (2). -/
def AppealNotice.compliesPara20 (consideredBelow : Bool) (n : AppealNotice) : Bool :=
  n.statesWhetherConsideredBelow
    && (if consideredBelow then n.decisionDetails else n.issueAndProvisions && n.factsAndLaw)

/-- The two paragraphs ask for different things where the issue was considered
below: a notice that gives only the details of the decision satisfies para
20 and does not satisfy para 19.3. -/
theorem para20_asks_less_when_considered_below :
    AppealNotice.compliesPara20 true ⟨false, false, true, true⟩ = true
      ∧ AppealNotice.compliesPara19 true ⟨false, false, true, true⟩ = false := ⟨rfl, rfl⟩

/-- A notice that satisfies para 19.3 satisfies para 20. -/
theorem para19_implies_para20 (b : Bool) (n : AppealNotice)
    (h : n.compliesPara19 b = true) : n.compliesPara20 b = true := by
  cases b <;> simp_all [AppealNotice.compliesPara19, AppealNotice.compliesPara20]

/-- Para 19.5: where permission to appeal is sought and a party wishes to
raise a devolution issue that was not raised in the lower court, the court
determines whether a devolution issue arises before it decides whether to
grant permission. -/
def issueDecidedBeforePermission (permissionSought raisedBelow : Bool) : Bool :=
  permissionSought && !raisedBelow

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- A devolution issue notice dated Friday 8 January 2027 specifies Friday
22 January 2027. A notice in form DI 2 received on that day is in time, and
one received on Saturday 23 January is not. -/
example : defaultReplyDate (ymd 2027 1 8) = ymd 2027 1 22 := by decide
example : (ymd 2027 1 8).weekday = .friday ∧ (ymd 2027 1 22).weekday = .friday := by decide
example : repliedInTime (ymd 2027 1 8) none (ymd 2027 1 22) := by decide
example : ¬ repliedInTime (ymd 2027 1 8) none (ymd 2027 1 23) := by decide
example : (ymd 2027 1 23).weekday = .saturday := by decide

/-- The same notice. A form DI 2 posted on Friday 22 January 2027 that
reaches the court on Monday 25 January is late on the reading modelled (the
court is notified after the date) and in time on the other reading (it is
sent within the time). -/
example : ¬ repliedInTime (ymd 2027 1 8) none (ymd 2027 1 25) := by decide
example : (ymd 2027 1 25).weekday = .monday := by decide

/-- A direction under para 7.6 specifying Friday 5 February 2027 is valid for
that notice if the circumstances are exceptional, and a direction specifying
22 January is not a direction for a longer period. -/
example : Extension.valid (ymd 2027 1 8) ⟨true, ymd 2027 2 5⟩ := by decide
example : ¬ Extension.valid (ymd 2027 1 8) ⟨true, ymd 2027 1 22⟩ := by decide
example : ¬ Extension.valid (ymd 2027 1 8) ⟨false, ymd 2027 2 5⟩ := by decide
example : (ymd 2027 2 5).weekday = .friday := by decide

/-- A notice dated Friday 11 December 2026 specifies Friday 25 December 2026,
Christmas Day. On the plain reading a reply on Tuesday 29 December is late.
Under r 2.8(5) it is in time: the office is closed on Christmas Day, on
Saturday 26 and Sunday 27 December and on Monday 28 December, the bank
holiday in place of Boxing Day. -/
example : defaultReplyDate (ymd 2026 12 11) = ymd 2026 12 25 := by decide
example : (ymd 2026 12 11).weekday = .friday ∧ (ymd 2026 12 25).weekday = .friday
    ∧ (ymd 2026 12 29).weekday = .tuesday := by decide
example : ew.isBusinessDay (ymd 2026 12 28) = false
    ∧ ew.isBusinessDay (ymd 2026 12 29) = true := by decide
example : ¬ repliedInTime (ymd 2026 12 11) none (ymd 2026 12 29) := by decide
example : repliedInTimeCivil ew.isBusinessDay (ymd 2026 12 11) none (ymd 2026 12 29) := by
  decide
example : ¬ repliedInTimeCivil ew.isBusinessDay (ymd 2026 12 11) none (ymd 2026 12 30) := by
  decide

/-- On 21 December 2017, the date in the page footer, s 19 of the Crown
Proceedings Act 1947 had been repealed for twelve years. -/
example : section19InForce (ymd 2017 12 21) = false := by decide
example : section19InForce (ymd 2005 9 30) = true := by decide

end PDDevolutionIssues
end CPR
