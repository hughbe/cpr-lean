import CPR.Part27.Main

/-!
# Practice Direction 27B, Sections 2–6: liability and the value of the claim

Paras 2.1–6.15 and Appendix C Tables A, B and C. The paragraph table, the
sources and the source check for the whole practice direction are in
`CPR/PD/PD27B/Main.lean`. This file type-checks on its own.

The five sections have the same shape: the claimant files a court form with
the Court Pack agreed under section 12 of the RTA Small Claims Protocol; the
court serves it; the defendant acknowledges service within 14 days; the
court gives directions or fixes a hearing; Part 27 applies with the changes
each section makes. Section 2 decides liability alone. Sections 3–6 assess
the value of the claim:

* Section 3: liability not in dispute, no non-protocol vehicle costs, no
  uplift application;
* Section 4: liability admitted in part but still in dispute (with or without
  non-protocol vehicle costs or an uplift application);
* Section 5: liability not in dispute, with non-protocol vehicle costs (and
  any uplift application);
* Section 6: liability not in dispute, with an uplift application and no
  non-protocol vehicle costs.

Points in the text of these sections: [QA pd27b-para3-1] (para 3.1(1)(d)
defines "uplift application" for "this paragraph" only), [QA pd27b-para3-17]
(para 3.17(1)(d) cites para 3.19 for the certificate of recoverable benefits
filed under para 3.18), [QA pd27b-para5-8] (para 5.8 cites para 5.6 for the
further evidence filed under para 5.7) and [QA pd27b-para6-1] (para 6.1(1)
omits "to").
-/

namespace CPR
namespace PD27B
namespace Assessment

open Date Part02 Calendar

/-! ## Use of each section (paras 2.1, 3.1, 4.1, 5.1, 6.1) -/

/-- Sections 2 to 6. -/
inductive Sec
  | s2 | s3 | s4 | s5 | s6
  deriving DecidableEq, Repr

/-- The state of liability. -/
inductive LiabilityState
  /-- Para 2.1: liability denied in full. -/
  | denied
  /-- Para 4.1(1)(b): admitted in part but still in dispute. -/
  | partDisputed
  /-- Paras 3.1(2), 5.1(3), 6.1(2): not in dispute (an admission in full, an
  accepted part admission, or a finding under Section 2). -/
  | notInDispute
  deriving DecidableEq, Repr

/-- The facts that decide which of Sections 2–6 applies. -/
structure Facts where
  liability : LiabilityState
  /-- The claimant wants the court to assess the value of the claim (for
  Section 2: to determine liability alone). -/
  wantsValuation : Bool
  /-- Paras 3.1(1)(a), 4.1(1)(a), 5.1(1)(b), 6.1(1)(b): the parties have been
  unable to agree settlement. -/
  noSettlement : Bool
  /-- A claim for non-protocol vehicle costs is brought. -/
  npvc : Bool
  /-- An application for an uplift in exceptional circumstances (Whiplash
  Injury Regulations 2021, reg 3). -/
  uplift : Bool
  deriving DecidableEq, Repr

/-- Paras 2.1, 3.1(1), 4.1, 5.1(1)–(2), 6.1(1): the section's conditions of
use.

[QA pd27b-para6-1] Para 6.1(1) reads "wishes the court  assess the value of
the claim". -/
def Sec.appliesTo (s : Sec) (f : Facts) : Bool :=
  match s with
  | .s2 => !f.wantsValuation && f.liability == .denied
  | .s3 => f.wantsValuation && f.noSettlement && f.liability == .notInDispute && !f.npvc && !f.uplift
  | .s4 => f.wantsValuation && f.noSettlement && f.liability == .partDisputed
  | .s5 => f.wantsValuation && f.noSettlement && f.liability == .notInDispute && f.npvc
  | .s6 => f.wantsValuation && f.noSettlement && f.liability == .notInDispute && !f.npvc && f.uplift

def allSecs : List Sec := [.s2, .s3, .s4, .s5, .s6]

/-- Where settlement has failed and liability is not denied in full, a
valuation claim falls within exactly one of Sections 3–6. -/
theorem exactly_one_section (f : Facts) (hv : f.wantsValuation = true) (hs : f.noSettlement = true)
    (hl : f.liability ≠ .denied) : (allSecs.filter (·.appliesTo f)).length = 1 := by
  obtain ⟨l, v, s, n, u⟩ := f
  simp only at hv hs hl; subst hv hs
  cases l <;> cases n <;> cases u <;> simp_all [allSecs, Sec.appliesTo]

/-- A valuation claim where liability is denied in full has no section:
liability must first be decided under Section 2. -/
theorem denied_no_valuation (f : Facts) (hv : f.wantsValuation = true)
    (hl : f.liability = .denied) : allSecs.filter (·.appliesTo f) = [] := by
  simp [allSecs, Sec.appliesTo, hv, hl]

/-! ## Starting the claim: the court form (paras 2.3–2.5, 3.3–3.6, 4.3–4.5, 5.3–5.5, 6.3–6.5) -/

/-- The court form for each section: RTASC L (Section 2), RTASC Q (Section 3),
RTASC D (Sections 4–6). -/
inductive Form
  | rtascL | rtascQ | rtascD
  deriving DecidableEq, Repr

def Sec.form : Sec → Form
  | .s2 => .rtascL
  | .s3 => .rtascQ
  | _ => .rtascD

/-- What the claimant states in the court form. -/
structure FormStatements where
  /-- Whether a claim has already been started under another section (this
  decides between paras 2.4 and 2.5, 3.4 and 3.5, and so on). -/
  alreadyStarted : Bool
  /-- (a): that a claim has already been started, or that no other claim has
  been started. -/
  startedStatement : Bool
  /-- (b) of the "already started" paragraph: the number of that claim. -/
  claimNumber : Bool
  /-- Sections 3–6: that the parties have been unable to agree the amount of
  damages payable at the end of the Protocol. -/
  unableToAgree : Bool
  /-- The section's statement on liability: Section 2, that a determination
  on liability is sought to comply with the Protocol; Section 3, that
  liability has been determined or is not in dispute; Section 4, that
  liability was admitted in part only and the claimant does not accept the
  part admission; Sections 5–6, that liability is not in dispute. -/
  liabilityStatement : Bool
  /-- Sections 3–6: the statement about non-protocol vehicle costs and the
  uplift application. Section 3: that there is neither; Section 4: that the
  claim includes either, where appropriate; Section 5: that it includes
  non-protocol vehicle costs and any uplift application; Section 6: that an
  uplift application remains in dispute.

  [QA pd27b-para3-1] Para 3.1(1)(d) defines "uplift application" "in this
  paragraph", but paras 3.4(1)(f) and 3.5(1)(e) use it. -/
  otherHeadsStatement : Bool
  /-- Section 3 only (paras 3.4(1)(g), 3.5(1)(f)): that the claimant wishes
  the court to decide the value of the claim. -/
  valuationSought : Bool
  /-- The names of the witnesses (including the claimant) the claimant
  intends to call. -/
  witnessesNamed : Bool
  deriving DecidableEq, Repr

/-- Paras 2.4–2.5, 3.4–3.5, 4.4–4.5, 5.4–5.5, 6.4–6.5: the form contains every
statement the section requires. -/
def FormStatements.complete (s : Sec) (f : FormStatements) : Bool :=
  f.startedStatement && (!f.alreadyStarted || f.claimNumber) && f.liabilityStatement
    && f.witnessesNamed
    && (s == .s2 || (f.unableToAgree && f.otherHeadsStatement))
    && (s != .s3 || f.valuationSought)

/-- A Section 2 form need not say that the parties failed to agree damages. -/
theorem section2_no_valuation_statements (f : FormStatements) :
    FormStatements.complete .s2 f =
      (f.startedStatement && (!f.alreadyStarted || f.claimNumber) && f.liabilityStatement
        && f.witnessesNamed) := by
  simp [FormStatements.complete]

/-- A first claim need not give a claim number. -/
theorem new_claim_no_number (s : Sec) (f : FormStatements) (h : f.alreadyStarted = false) :
    FormStatements.complete s f = FormStatements.complete s { f with claimNumber := false } := by
  simp [FormStatements.complete, h]

/-- Paras 2.4(2)–(3), 3.4(3)–(4), 4.4(2)–(3), 5.4(2)–(3), 6.4(2)–(3): a claim
already started continues under the same number, and any stay is lifted
automatically when the new form is filed. -/
def stayedAfterFiling (_stayedBefore : Bool) : Bool := false

/-- Para 3.6: in Section 3 the claimant may ask in form RTASC Q for the value
to be decided without a hearing. No other section gives that option. -/
def mayRequestPaper (s : Sec) : Bool := s == .s3

/-! ## The Court Pack: Appendix C Tables A, B and C (paras 2.6, 3.7, 4.6, 5.6, 6.6) -/

/-- The documents named in Tables A, B and C. -/
inductive Doc
  /-- The Small Claim Notification Form (Table A: including the claimant's
  version of events). -/
  | notificationForm
  /-- Table A: witness statements uploaded to the Portal. -/
  | witnessStatements
  /-- Table A: any police report uploaded. -/
  | policeReport
  /-- Table A: photographs uploaded. -/
  | photographs
  /-- Table A: sketch plans uploaded. -/
  | sketchPlans
  /-- Table A: dashcam or video clips uploaded. -/
  | dashcam
  /-- Table A: other documents or data uploaded in support of the claim. -/
  | otherClaimantDocs
  /-- The Compensator's Response (Table A: with any summary of facts or
  witness summary). -/
  | compensatorResponse
  /-- Tables A and C: the defendant's version of events, verified by a
  statement of truth. -/
  | defendantVersion
  /-- Table A: other documents uploaded by the compensator. -/
  | compensatorDocs
  /-- Tables B(1), C: the Court Valuation Form. -/
  | courtValuationForm
  /-- Tables B(1), C: the claimant's List of Losses. -/
  | listOfLosses
  /-- Tables B(1), C: documents in support of the List of Losses. -/
  | lossDocuments
  /-- Tables B(1), C: the fixed cost medical report. -/
  | fixedCostReport
  /-- Tables B(1), C: any other medical report. -/
  | otherMedicalReports
  /-- Tables B(1), C: medical records or photographs of the injury. -/
  | recordsOrInjuryPhotos
  /-- Tables B(1), C: details of any challenge to a medical report and the
  response. -/
  | reportChallenge
  /-- Tables B(1), C: invoices for medical reports and other disbursements
  the compensator has not paid. -/
  | invoices
  /-- Tables B(1), C: the Record of Offer and Acceptance Interim Payment. -/
  | interimRecord
  /-- Table B(2): any non-protocol vehicle costs claim document. -/
  | npvcClaim
  /-- Table B(2): evidence uploaded in support of the non-protocol vehicle
  costs claim. -/
  | npvcEvidence
  /-- Table B(2): any non-protocol vehicle costs response document. -/
  | npvcResponse
  deriving DecidableEq, Repr

/-- Table A (liability): Sections 2 and 4. -/
def tableA : List Doc :=
  [.notificationForm, .witnessStatements, .policeReport, .photographs, .sketchPlans, .dashcam,
   .otherClaimantDocs, .compensatorResponse, .defendantVersion, .compensatorDocs]

/-- Table B(1) (quantum, general): Sections 4, 5 and 6. -/
def tableB1 : List Doc :=
  [.notificationForm, .compensatorResponse, .courtValuationForm, .listOfLosses, .lossDocuments,
   .fixedCostReport, .otherMedicalReports, .recordsOrInjuryPhotos, .reportChallenge, .invoices,
   .interimRecord]

/-- Table B(2) (non-protocol vehicle costs): Sections 4 and 5. -/
def tableB2 : List Doc := [.npvcClaim, .npvcEvidence, .npvcResponse]

/-- Table C (quantum only): Section 3. The Compensator's Response is needed
only where there was a liability response before the Court Pack list was
created; the defendant's version of events only if one was provided. -/
def tableC (liabilityResponse versionProvided : Bool) : List Doc :=
  (if liabilityResponse then [.compensatorResponse] else []) ++
  (if versionProvided then [.defendantVersion] else []) ++
  [.notificationForm, .courtValuationForm, .listOfLosses, .lossDocuments, .fixedCostReport,
   .otherMedicalReports, .recordsOrInjuryPhotos, .reportChallenge, .invoices, .interimRecord]

/-- Paras 2.6(1), 3.7(1), 4.6(1)–(2), 5.6(1), 6.6(1): the documents the Court
Pack must contain. Para 4.6(1)(b) adds the Table A documents that Table B(1)
does not already include. -/
def required (s : Sec) (npvc liabilityResponse versionProvided : Bool) : List Doc :=
  match s with
  | .s2 => tableA
  | .s3 => tableC liabilityResponse versionProvided
  | .s4 => tableB1 ++ tableA.filter (fun d => !tableB1.contains d) ++ (if npvc then tableB2 else [])
  | .s5 => tableB1 ++ tableB2
  | .s6 => tableB1

/-- Table A, note: dashcam footage need not be sent to the court with the
Court Pack, but the claimant must tick the box on the court form to say it
is available. -/
def Doc.mustSend (d : Doc) : Bool := d != .dashcam

/-- The Court Pack sent is complete: every required document is sent, and
the dashcam box is ticked where footage is listed. -/
def packComplete (s : Sec) (npvc liabilityResponse versionProvided dashcamTicked : Bool)
    (sent : List Doc) : Bool :=
  (required s npvc liabilityResponse versionProvided).all
    (fun d => if d.mustSend then sent.contains d else dashcamTicked)

/-- Para 4.6(1)(b): a Section 4 Court Pack holds every Table A document, so
the court has the liability evidence as well as the quantum evidence. -/
theorem section4_has_tableA (n l v : Bool) :
    tableA.all (fun d => (required .s4 n l v).contains d) = true := by
  cases n <;> cases l <;> cases v <;> decide

/-- Para 5.6(1): a Section 5 Court Pack always holds the Table B(2)
documents; para 6.6(1): a Section 6 one never needs them. -/
theorem section5_has_B2 (n l v : Bool) :
    tableB2.all (fun d => (required .s5 n l v).contains d) = true ∧
      tableB2.all (fun d => !(required .s6 n l v).contains d) = true := by
  cases n <;> cases l <;> cases v <;> decide

/-- Paras 2.6(2), 3.7(2), 4.6(3), 5.6(2), 6.6(2): the relevant Court Pack is
the one the compensator agreed under section 12 of the Protocol. -/
def relevantPack (agreedByCompensator : Bool) : Bool := agreedByCompensator

/-! ## Evidence outside the Court Pack (paras 2.7, 2.11, 3.8, 3.13, 4.7, 4.11, 5.7, 5.11, 6.7, 6.11) -/

/-- A party's request to rely on evidence not in the relevant Court Pack. -/
structure FurtherEvidence where
  /-- The evidence is sent to the court with the form. -/
  sent : Bool
  /-- Or the form explains why that is not possible. -/
  explained : Bool
  /-- (a) a summary and description of the evidence. -/
  summary : Bool
  /-- (b) why it was not produced in the Protocol steps. -/
  reasonNotProduced : Bool
  deriving DecidableEq, Repr

def FurtherEvidence.complies (e : FurtherEvidence) : Bool :=
  (e.sent || e.explained) && e.summary && e.reasonNotProduced

/-- Paras 2.8, 3.9, 4.8, 5.8, 6.8: what the court serves on the defendant at
the address in the form: the form, the Court Pack and (except in Section 3,
whose para 3.9 names only the form and the Court Pack) the further evidence
filed with the form.

[QA pd27b-para5-8] Para 5.8 describes that evidence as filed "in accordance
with paragraph 5.6"; it is filed under para 5.7. -/
def servedByCourt (s : Sec) (furtherEvidenceFiled : Bool) : List String :=
  ["court form", "Court Pack"] ++
    (if furtherEvidenceFiled && s != .s3 then ["further evidence"] else [])

/-! ## Acknowledgment of service (paras 2.9–2.11, 3.10–3.14, 4.9–4.11, 5.9–5.12, 6.9–6.12) -/

/-- Paras 2.9(1), 3.10(1), 4.9(1), 5.9(1), 6.9(1): the acknowledgment of
service is filed and served not more than 14 days after service of the court
form. -/
abbrev ackInTime (cal : Calendar) (formServed filed : Date) : Prop :=
  withinDaysAfter cal 14 formServed filed

/-- Fourteen days is longer than 5, so every day counts (r 2.8(4)): the last
day is the day 14 days after service. -/
theorem ackInTime_iff (cal : Calendar) (s f : Date) :
    ackInTime cal s f ↔ s.num ≤ f.num ∧ f.num ≤ s.num + 14 :=
  withinDaysAfter_long cal (by decide) s f

/-- Paras 2.9(3), 3.10(3), 4.9(3), 5.9(3), 6.9(3): the position of a defendant
who has not acknowledged service in time. -/
structure NoAck where
  /-- The time for acknowledging service has expired without one. -/
  expiredWithoutAck : Bool
  /-- The court has given permission to take part in the hearing. -/
  permission : Bool
  deriving DecidableEq, Repr

/-- (a): the defendant may rely on its own evidence in the Court Pack only if
it acknowledged service. -/
def NoAck.mayRelyOnOwnEvidence (n : NoAck) : Bool := !n.expiredWithoutAck

/-- (b): the defendant may always attend, but may take part only with
permission. -/
def NoAck.mayTakePart (n : NoAck) : Bool := !n.expiredWithoutAck || n.permission

/-- A defendant who never acknowledged service cannot rely on its own Court
Pack evidence even with permission to take part. -/
theorem no_ack_no_own_evidence (p : Bool) : (NoAck.mk true p).mayRelyOnOwnEvidence = false := rfl

/-- What the acknowledgment of service states. -/
structure AckContents where
  /-- Paras 2.10(1), 4.10(1)(a): whether liability is disputed. -/
  liability : Bool
  /-- Paras 3.11(1)(a), 4.10(1)(b), 5.10(1)(a), 6.10(1)(a): whether the amount
  of damages is disputed. -/
  amount : Bool
  /-- Para 3.11(1)(b): whether the defendant contends that the Section 3
  procedure should not be used. -/
  procedure : Bool
  /-- Paras 4.10(1)(c), 5.10(1)(b), 6.10(1)(b): whether the uplift application
  is opposed. -/
  uplift : Bool
  /-- Para 3.11(3): whether the defendant agrees to a determination without a
  hearing, where the claimant asked for one. -/
  paperView : Bool
  /-- Paras 2.10(2), 3.11(2), 4.10(2), 5.10(2), 6.10(2): the defendant's
  witnesses. -/
  witnesses : Bool
  deriving DecidableEq, Repr

/-- The acknowledgment contains what the section requires.

Modelling choice: para 3.11(1) says the acknowledgment "must state whether
the defendant— (a) disputes the amount of damages claimed; or (b) contends
that the procedure in this section should not be used". The "or" is read as
joining two questions, each of which the form answers, so a Section 3
acknowledgment needs both `amount` and `procedure`. -/
def AckContents.complete (s : Sec) (paperRequested upliftApplied : Bool) (a : AckContents) : Bool :=
  a.witnesses &&
    match s with
    | .s2 => a.liability
    | .s3 => a.amount && a.procedure && (!paperRequested || a.paperView)
    | .s4 => a.liability && a.amount && (!upliftApplied || a.uplift)
    | .s5 => a.amount && (!upliftApplied || a.uplift)
    | .s6 => a.amount && a.uplift

/-- Para 3.12(1): the only grounds on which a defendant may contend that the
Section 3 procedure should not be used. -/
inductive ObjectionGround
  /-- (a) the claimant did not follow the Protocol procedure for producing
  the Court Pack. -/
  | packProcedureNotFollowed
  /-- (b) the claimant left out material evidence provided under the Protocol
  that the defendant asked to be included. -/
  | materialEvidenceOmitted
  /-- (c) the claimant filed and served new evidence with form RTASC Q. -/
  | newEvidence
  deriving DecidableEq, Repr

/-- Para 3.12(1)–(2): the objection is valid only if made on one of the
grounds, with the reasons stated in form RTAASQ. Para 3.12(3): the court then
gives case management directions. -/
abbrev objectionValid (grounds : List ObjectionGround) (reasonsStated : Bool) : Prop :=
  grounds ≠ [] ∧ reasonsStated = true

/-- Paras 3.14, 5.12, 6.12: the defendant's insurer may sign and file the
acknowledgment and give its own address for service. Sections 2 and 4 make
no such provision. -/
def insurerMaySign : Sec → Bool
  | .s3 | .s5 | .s6 => true
  | _ => false

/-! ## Directions (paras 2.12–2.13, 4.12–4.13, 5.13–5.14, 6.13–6.14) -/

/-- Paras 2.12(2), 4.12(2), 5.13(2), 6.13(2): directions are given after the
time for acknowledging service has expired. -/
abbrev directionsTimely (formServed givenOn : Date) : Prop :=
  formServed.num + 14 < givenOn.num

/-- Paras 2.12(3), 4.12(3), 5.13(3), 6.13(3): r 27.4(3) (the standard
directions of Part 27 and PD 27A) does not apply; Appendix B supplies the
standard directions. Section 3 does not disapply r 27.4(3) and has no
Appendix B directions. -/
def r27_4_3Applies (s : Sec) : Bool := s == .s3

/-- Appendix B has a set of standard directions for every section except
Section 3. -/
def hasAppendixBDirections (s : Sec) : Bool := s != .s3

/-- The kinds of written expert evidence in a Court Pack. -/
inductive ExpertKind
  | medical | nonMedical
  deriving DecidableEq, Repr

/-- Paras 2.13, 4.13, 5.14, 6.14: unless the court orders otherwise, the
parties may rely on the Court Pack evidence, including written evidence from
a non-medical expert (Section 2) or from a medical or non-medical expert
(Sections 4–6). Section 3 has its own rule (paras 3.16–3.17,
`EvidenceItem.mayRely`). -/
def packExpertPermitted (s : Sec) (k : ExpertKind) (courtOrdersOtherwise : Bool) : Bool :=
  !courtOrdersOtherwise &&
    match s with
    | .s2 => k == .nonMedical
    | .s3 => false
    | _ => true

/-- r 27.5 still requires the court's permission for expert evidence; paras
4.13, 5.14 and 6.14 give it, unless the court orders otherwise. -/
theorem pack_expert_admissible (s : Sec) (hs : s = .s4 ∨ s = .s5 ∨ s = .s6) (k : ExpertKind) :
    Part27.expertEvidenceAdmissible (packExpertPermitted s k false) := by
  rcases hs with rfl | rfl | rfl <;> rfl

/-! ## Other claims from the same accident (paras 2.14, 4.14) -/

/-- Paras 2.14(1) and (3), 4.14(1) and (3): the orders the court may make
where another claim arises out of the same accident and liability is
disputed. -/
inductive OtherClaimOrder
  /-- (1)(a): the other claim is joined to or heard with this one. -/
  | joinOther
  /-- (1)(b): this claim leaves the practice direction and is joined to or
  heard with the other claim, which proceeds outside it. -/
  | leaveAndJoin
  /-- (3)(a): the other claim, still in the Protocol, must leave it and be
  heard with this one as a counterclaim. -/
  | protocolClaimAsCounterclaim
  /-- (3)(b): this claim is stayed so that proceedings can be started on the
  other claim and joined. -/
  | stayForOtherClaim
  deriving DecidableEq, Repr

/-- Where the other claim stands. -/
inductive OtherClaimStage
  /-- Still within the RTA Small Claims Protocol (a claim by the defendant
  against the claimant). -/
  | inProtocol
  /-- Proceeding under this practice direction. -/
  | underPD
  /-- Proceeding outside this practice direction. -/
  | outsidePD
  deriving DecidableEq, Repr

/-- Whether an order is available (Sections 2 and 4 only). -/
def OtherClaimOrder.available (s : Sec) (o : OtherClaimOrder) (st : OtherClaimStage) : Bool :=
  (s == .s2 || s == .s4) &&
    match o with
    | .joinOther => true
    | .leaveAndJoin => st == .outsidePD
    | .protocolClaimAsCounterclaim | .stayForOtherClaim => st == .inProtocol

/-! ## The hearing (paras 2.15, 3.15–3.19, 4.15, 5.15, 6.15) -/

/-- How the claim is decided. -/
inductive Mode
  | oral | paper
  deriving DecidableEq, Repr

/-- The defendant's response to a Section 3 request for a determination
without a hearing. -/
inductive PaperResponse
  | agrees | objects | noAck
  deriving DecidableEq, Repr

/-- Paras 2.15, 4.15(1), 5.15(1), 6.15(1): an oral hearing attended by both
parties or their representatives. Para 3.15(1)–(2): in Section 3, an oral
hearing, or a determination without one where the claimant asked and the
defendant agreed or did not acknowledge service. -/
def modeAllowed (s : Sec) (paperRequested : Bool) (r : PaperResponse) : Mode → Bool
  | .oral => true
  | .paper => s == .s3 && paperRequested && r != .objects

/-- Para 3.15(2) departs from r 27.10, which needs every party's agreement: a
defendant's silence is enough under Section 3. -/
theorem paper_without_agreement :
    modeAllowed .s3 true .noAck .paper = true ∧ ¬ Part27.mayDisposeWithoutHearing [true, false] := by
  decide

/-- Only Section 3 allows a determination without a hearing. -/
theorem paper_only_section3 (s : Sec) (p : Bool) (r : PaperResponse)
    (h : modeAllowed s p r .paper = true) : s = .s3 := by
  cases s <;> simp_all [modeAllowed]

/-- Para 3.15(3): at least 21 days' notice of the oral hearing or the
determination without a hearing. -/
abbrev noticeOk (cal : Calendar) (noticeGiven date : Date) : Prop :=
  atLeastDaysBefore cal 21 date noticeGiven

/-- Para 3.15(3) is the r 27.4(2)(a) period without the parties' power to
agree less notice. -/
theorem noticeOk_iff_r27_4 (cal : Calendar) (n d : Date) :
    noticeOk cal n d ↔ Part27.finalHearingNoticeOk cal n d false := by
  simp [noticeOk, Part27.finalHearingNoticeOk]

/-- Paras 3.16–3.17(1): one item of evidence in a Section 3 claim. -/
structure EvidenceItem where
  /-- (a) included in the Court Pack sent under para 3.7. -/
  inPack : Bool
  /-- (b) the defendant contends in form RTAASQ, under para 3.12(1)(a) or
  (b), that it should have been in the Court Pack. -/
  contendedOmitted : Bool
  /-- (c) oral evidence at a hearing from the claimant or a witness of fact
  on value whose evidence is in the Court Pack (para 3.16(2)). -/
  permittedOral : Bool
  /-- (d) a certificate of recoverable benefits filed and served on the
  claimant. The duty to file and serve the certificate is in para 3.18.

  [QA pd27b-para3-17] Para 3.17(1)(d) reads "in accordance with paragraph
  3.19"; para 3.19 disapplies r 27.9 and says nothing about the
  certificate. -/
  certificate : Bool
  /-- (e) the court considers the evidence necessary to decide the claim. -/
  necessary : Bool
  deriving DecidableEq, Repr

/-- Para 3.17(1): a party may rely on the evidence only if one of (a)–(e)
holds. -/
def EvidenceItem.mayRely (e : EvidenceItem) : Bool :=
  e.inPack || e.contendedOmitted || e.permittedOral || e.certificate || e.necessary

/-- Para 3.17(2): new evidence offered under para 3.8 or 3.13 is admitted only
if the court finds it necessary under (1)(e). -/
theorem new_evidence_needs_necessity (e : EvidenceItem) (h1 : e.inPack = false)
    (h2 : e.contendedOmitted = false) (h3 : e.permittedOral = false) (h4 : e.certificate = false) :
    e.mayRely = e.necessary := by
  simp [EvidenceItem.mayRely, h1, h2, h3, h4]

/-- Paras 3.18, 4.15(2), 5.15(2), 6.15(2): the defendant files an up to date
certificate of recoverable benefits at least 5 days before the hearing (or
the determination without a hearing). The period is 5 days or less, so
weekends, bank holidays, Christmas Day and Good Friday do not count
(r 2.8(4)). -/
abbrev certificateInTime (cal : Calendar) (hearing filed : Date) : Prop :=
  atLeastDaysBefore cal 5 hearing filed

/-- The last day to file the certificate. -/
def certificateLastDay (cal : Calendar) (hearing : Date) : Option Date :=
  lastDayBefore cal 5 hearing

/-- Paras 3.19, 2.15, 4.15(1), 5.15(1), 6.15(1): r 27.9 (non-attendance) is
disapplied in Section 3; rr 27.8–27.11 apply in the other sections. -/
def r27_9Applies (s : Sec) : Bool := s != .s3

/-- r 27.9(2) strike-out for the claimant's non-attendance is available only
where r 27.9 applies. -/
abbrev mayStrikeOutForAbsence (s : Sec) (c : Part27.AtHearing) : Prop :=
  r27_9Applies s = true ∧ Part27.mayStrikeOutClaim c

/-- In Section 3 a claim is never struck out under r 27.9 for the claimant's
absence. -/
theorem section3_no_strike_out (c : Part27.AtHearing) : ¬ mayStrikeOutForAbsence .s3 c := by
  simp [mayStrikeOutForAbsence, r27_9Applies]

/-! ## The order on liability (paras 2.16, 4.16) -/

/-- Paras 2.16(1), 4.16: the three forms of order on liability. -/
inductive Finding
  /-- (a) liability found in full against the defendant. -/
  | full
  /-- (b) liability found in part, with the defendant's percentage. -/
  | part (percent : Nat)
  /-- (c) liability not found. -/
  | none
  deriving DecidableEq, Repr

/-- A part finding states a percentage strictly between 0 and 100. -/
def Finding.wellFormed : Finding → Bool
  | .part p => decide (0 < p ∧ p < 100)
  | _ => true

/-- Para 2.16(2)–(3): after a Section 2 finding against the defendant (in full
or in part), unless the court reallocates the claim, the proceedings are
stayed for the parties to use sections 7, 8 and 9 of the Protocol, and the
defendant should normally pay the court fee. -/
structure AfterFinding where
  stayForProtocol : Bool
  feeNormallyOrdered : Bool
  deriving DecidableEq, Repr

def afterFinding (f : Finding) (reallocated : Bool) : AfterFinding :=
  match f with
  | .none => ⟨false, false⟩
  | _ => ⟨!reallocated, !reallocated⟩

/-- A finding of no liability never leads to a stay or a fee order. -/
theorem not_liable_no_stay (r : Bool) : afterFinding .none r = ⟨false, false⟩ := rfl

/-- Para 2.16(3): the court may reallocate where the value of the claim is
likely to exceed the small claims track limit. -/
def mayReallocate (likelyValueExceedsLimit : Bool) : Bool := likelyValueExceedsLimit

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Form RTASC L served on Monday 4 January 2027: the acknowledgment is due by
Monday 18 January 2027. -/
example : ackInTime ew (ymd 2027 1 4) (ymd 2027 1 18) := by decide
example : ¬ ackInTime ew (ymd 2027 1 4) (ymd 2027 1 19) := by decide

/-- A Section 3 hearing on Monday 1 March 2027 needs notice by Sunday
7 February 2027 (21 clear days). -/
example : noticeOk ew (ymd 2027 2 7) (ymd 2027 3 1) := by decide
example : ¬ noticeOk ew (ymd 2027 2 8) (ymd 2027 3 1) := by decide

/-- For a hearing on Tuesday 30 March 2027, Easter Monday (29 March), the
weekend and Good Friday (26 March) do not count. The five clear days are 19
and 22–25 March, so the certificate of recoverable benefits is due on
Thursday 18 March. -/
example : certificateLastDay ew (ymd 2027 3 30) = some (ymd 2027 3 18) := by decide
example : certificateInTime ew (ymd 2027 3 30) (ymd 2027 3 18) := by decide
example : ¬ certificateInTime ew (ymd 2027 3 30) (ymd 2027 3 19) := by decide

/-- For a hearing on Wednesday 29 December 2027, Christmas Day, the weekend and
the bank holidays on 27 and 28 December do not count. The five clear days are
20–24 December, so the last day with five clear days before the hearing is
Sunday 19 December. -/
example : certificateLastDay ew (ymd 2027 12 29) = some (ymd 2027 12 19) := by decide

/-- Directions given on 18 January 2027 for a form served on 4 January are too
early; on 19 January they are not. -/
example : ¬ directionsTimely (ymd 2027 1 4) (ymd 2027 1 18) := by decide
example : directionsTimely (ymd 2027 1 4) (ymd 2027 1 19) := by decide

end Assessment
end PD27B
end CPR
