import CPR.Part53.Main

/-!
# Practice Direction 53B: Media and Communications Claims

Supplements CPR Part 53.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part53/practice-direction-53b-media-and-communications-claims>,
page "Updated: Wednesday, 19 February 2020", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                        | Status |
|---------|----------------------------------------------------------------|--------|
| 1       | Application to media and communications claims                 | formalised (linked to r 53.1) |
| 2.1     | Statements of case concise and proportionate                   | structural |
| 2.2–2.3 | Particulars of damages; reply to advance a positive case       | formalised |
| 3.1–3.4 | Statements in open court                                       | formalised |
| 4.1–4.2 | Defamation: claim form and particulars of claim                | formalised |
| 4.3–4.6 | Defamation: contents of defences                               | formalised |
| 4.7–4.8 | Defamation: when a reply is required                           | formalised |
| 4.9     | Defence relying on an offer to make amends                     | formalised |
| 5.1     | Sections 2 to 4 Defamation Act 1996                            | structural |
| 5.2–5.3 | Claims and applications under s 3 Defamation Act 1996          | formalised |
| 6.1–6.4 | Determination of meaning                                       | formalised |
| 7.1–7.2 | Summary disposal: application notice and timing                | formalised |
| 7.3     | Settling a correction and apology: 3-day periods               | formalised |
| 8.1–8.2 | Misuse of private or confidential information: particulars     | formalised |
| 9       | Data protection: particulars                                   | formalised |
| 10.1–10.4 | Harassment by publication                                    | formalised |

Counts: 14 formalised, 0 partial, 2 structural, 0 omitted.

## Source check

The rules cited (rr 3.3, 3.4, 15.8, 16.4(1)(c), 16.5, 24.4, 53.1, 65.28(1)(a),
Parts 7, 8, 23 and 36) are read from legislation.gov.uk, up to date to
14 December 2026, and say what the practice direction says of them.
r 65.28(1)(a) requires a claim under s 3 Protection from Harassment Act 1997
to be made under Part 8; para 10.2 displaces it for harassment by
publication. Para 7.2 disapplies the timing restriction of r 24.4 (as
substituted on 1 October 2023, "Timing of applications and hearing").
Points in the text:

* [QA pd53b-para4-4] Para 4.4(2) letters its second item "(b0", with a
  zero in place of the closing bracket (`HonestOpinionDefence`).
* [QA pd53b-para7-1-pd24] Para 7.1(2) requires an application for summary
  disposal to state "the matters set out in paragraph 2(3) of Practice
  Direction 24". The civil rules index on justice.gov.uk lists PD 24 as
  revoked, so the paragraph refers to a provision that no longer exists.

r 2.8 applies to periods in a practice direction (r 2.8(1)(b)). The 3 days
of para 7.3(3) and (4) are periods of 5 days or less, so Saturdays,
Sundays, bank holidays, Christmas Day and Good Friday do not count
(r 2.8(4)).
-/

namespace CPR
namespace PD53B

open Date Part02

/-! ## Para 1: scope -/

/-- Para 1: the practice direction applies to media and communications
claims as defined in r 53.1. -/
abbrev applies (c : Part53.Claim) : Prop := c.isMediaAndCommunicationsClaim

/-- A claim not issued in or transferred into the list is outside the
practice direction (r 53.1(2)(b)). -/
theorem not_in_list_outside (c : Part53.Claim) (h : c.inList = false) : ¬ applies c :=
  Part53.Claim.not_in_list_not_mc c h

/-! ## Para 2: statements of case generally -/

/-- Paras 2.2–2.3: a claimant's general duties in statements of case. -/
structure ClaimantPleading where
  claimsDamages : Bool
  /-- 2.2: full details of the facts relied on for damages. -/
  damagesDetails : Bool
  /-- 2.3: the claimant wishes to advance a positive case in response to the
  defence. -/
  positiveCaseInResponse : Bool
  /-- 2.3: a reply has been filed and served. -/
  replyServed : Bool
  deriving DecidableEq, Repr

def ClaimantPleading.complies (p : ClaimantPleading) : Bool :=
  (!p.claimsDamages || p.damagesDetails) && (!p.positiveCaseInResponse || p.replyServed)

/-! ## Para 3: statements in open court -/

/-- Para 3.1: the claims for which a statement in open court may be sought. -/
inductive OpenCourtClaim
  | libel
  | slander
  | maliciousFalsehood
  /-- (4) "misuse of private or confidential information". -/
  | misuseOfPrivateInformation
  /-- A claim of a kind para 3.1 does not list. -/
  | other
  deriving DecidableEq, Repr

/-- Para 3.1: para 3 applies only where a party wishes to accept a Part 36
offer or other offer of settlement in a claim of one of the listed kinds. -/
def OpenCourtClaim.para3Applies (k : OpenCourtClaim) (acceptingOffer : Bool) : Bool :=
  acceptingOffer && k != .other

/-- Paras 3.2–3.3: an application for permission to make a statement. -/
structure OpenCourtApplication where
  kind : OpenCourtClaim
  acceptingOffer : Bool
  /-- 3.3: the statement is submitted for approval with the notice. -/
  statementAccompaniesNotice : Bool
  deriving DecidableEq, Repr

/-- Para 3.2 permits the application before or after acceptance, so the
timing of acceptance is not a condition. -/
def OpenCourtApplication.complies (a : OpenCourtApplication) : Bool :=
  a.kind.para3Applies a.acceptingOffer && a.statementAccompaniesNotice

theorem data_protection_not_listed (b : Bool) :
    OpenCourtClaim.para3Applies .other b = false := by cases b <;> rfl

/-- Para 3.4: the court may postpone the time for making the statement if
other claims relating to its subject matter are still proceeding.

Modelling choice: the function records when the power that para 3.4 confers
exists. Para 3.4 does not say that the court has no other power to postpone
a statement. -/
def mayPostpone (otherClaimsProceeding : Bool) : Bool := otherClaimsProceeding

/-! ## Paras 4.1–4.2: defamation claims -/

inductive DefamationKind
  | libel
  | slander
  deriving DecidableEq, Repr

/-- Para 4.1: what the claim form must identify. -/
structure DefamationClaimForm where
  kind : DefamationKind
  /-- (1) libel: the publication complained of. -/
  publicationIdentified : Bool
  /-- (2) slander: so far as practicable, to whom and when the words were
  spoken. -/
  hearersAndTimeIdentified : Bool
  deriving DecidableEq, Repr

def DefamationClaimForm.complies (c : DefamationClaimForm) : Bool :=
  match c.kind with
  | .libel => c.publicationIdentified
  | .slander => c.hearersAndTimeIdentified

/-- Para 4.2: the contents of the particulars of claim. -/
structure DefamationParticulars where
  /-- (1) the precise words, or a schedule or other identification where
  setting them out is impracticable. -/
  words : Bool
  /-- (2) when, how and to whom the statement was published, or the facts
  showing publication and its extent. -/
  publication : Bool
  /-- (3) the facts relied on for serious harm (s 1 Defamation Act 2013),
  or serious financial loss for a body trading for profit. -/
  seriousHarm : Bool
  /-- (4)(a) the natural and ordinary meaning. -/
  naturalMeaning : Bool
  /-- (4)(b) whether an innuendo meaning is alleged. -/
  innuendoAlleged : Bool
  /-- (4)(b) the innuendo meaning and the extraneous facts. -/
  innuendoAndFacts : Bool
  /-- (5) full details in support of damages, and r 16.4(1)(c) where
  aggravated or exemplary damages are sought. -/
  damagesDetails : Bool
  deriving DecidableEq, Repr

def DefamationParticulars.complete (p : DefamationParticulars) : Bool :=
  p.words && p.publication && p.seriousHarm && p.naturalMeaning
    && (!p.innuendoAlleged || p.innuendoAndFacts) && p.damagesDetails

/-- Particulars that omit the facts relied on for serious harm are never
complete, however full the rest. -/
theorem serious_harm_needed (p : DefamationParticulars) (h : p.seriousHarm = false) :
    p.complete = false := by
  simp [DefamationParticulars.complete, h]

/-! ## Paras 4.3–4.6: defences -/

/-- Para 4.3: truth (s 2 Defamation Act 2013). -/
structure TruthDefence where
  imputationSpecified : Bool
  detailsGiven : Bool
  deriving DecidableEq, Repr

/-- Para 4.4: honest opinion (s 3 Defamation Act 2013).

[QA pd53b-para4-4] The second item of para 4.4(2) is printed "(b0". -/
structure HonestOpinionDefence where
  /-- (1) the imputation defended as honest opinion. -/
  imputationSpecified : Bool
  /-- (2)(a) facts showing the statement indicated the basis of the opinion. -/
  basisIndicated : Bool
  /-- (2)(b) facts showing an honest person could have held the opinion. -/
  honestPersonCouldHold : Bool
  deriving DecidableEq, Repr

/-- Para 4.5: publication on a matter of public interest (s 4 Defamation Act
2013). -/
structure PublicInterestDefence where
  matterSpecified : Bool
  reasonableBeliefDetails : Bool
  deriving DecidableEq, Repr

/-- The defences the practice direction names. -/
inductive Defence
  | truth (d : TruthDefence)
  | honestOpinion (d : HonestOpinionDefence)
  | publicInterest (d : PublicInterestDefence)
  /-- Para 4.6: privileged occasion; the flag says whether the circumstances
  relied on are specified. -/
  | privilege (circumstancesSpecified : Bool)
  /-- Para 4.9: offer to make amends under s 2 Defamation Act 1996. -/
  | offerOfAmends (relianceStated notWithdrawnOrAccepted offerAttached : Bool)
  /-- Any other defence. -/
  | other
  deriving DecidableEq, Repr

/-- Paras 4.3–4.6 and 4.9: the defence is pleaded as required. -/
def Defence.complies : Defence → Bool
  | .truth d => d.imputationSpecified && d.detailsGiven
  | .honestOpinion d => d.imputationSpecified && d.basisIndicated && d.honestPersonCouldHold
  | .publicInterest d => d.matterSpecified && d.reasonableBeliefDetails
  | .privilege s => s
  | .offerOfAmends r n a => r && n && a
  | .other => true

/-- Para 4.7: a defence under s 2, 3 or 4 of the 2013 Act requires a reply
admitting, not admitting or denying it. -/
def Defence.statutory2013 : Defence → Bool
  | .truth _ | .honestOpinion _ | .publicInterest _ => true
  | _ => false

/-- Paras 4.7–4.8: whether the claimant must serve a reply.

Para 4.8(1) covers honest opinion and privilege where the claimant alleges
the opinion was not held or malice; para 4.8(2) covers any other defence the
claimant says fails because of the defendant's state of mind. -/
def replyRequired (d : Defence) (allegesStateOfMind : Bool) : Bool :=
  d.statutory2013 || allegesStateOfMind

/-- Every defence of truth needs a reply, whatever the claimant alleges. -/
theorem truth_needs_reply (d : TruthDefence) (b : Bool) :
    replyRequired (.truth d) b = true := rfl

/-- A privilege defence needs a reply only where malice is alleged. -/
theorem privilege_reply_iff_malice (s b : Bool) : replyRequired (.privilege s) b = b := by
  cases b <;> rfl

/-! ## Para 5: offer of amends under the Defamation Act 1996 -/

/-- Para 5.2: the matters on which a claim under s 3 Defamation Act 1996,
outside existing proceedings, may be brought under Part 8. -/
inductive Section3Purpose
  /-- (1) the parties agree the steps and seek an order under s 3(3). -/
  | enforceAgreedSteps
  /-- (2)(a) the parties do not agree correction, apology and publication. -/
  | disputedSteps
  /-- (2)(b) the parties do not agree compensation. -/
  | disputedCompensation
  /-- (2)(c) the parties do not agree costs. -/
  | disputedCosts
  deriving DecidableEq, Repr

/-- Para 5.2: the procedure for a s 3 claim or application. -/
inductive Section3Procedure
  | part8
  | part23
  deriving DecidableEq, Repr

/-- Para 5.2: outside existing proceedings a s 3 claim may be made under
Part 8; within existing proceedings it is made under Part 23. -/
def section3Procedure (inExistingProceedings : Bool) : Section3Procedure :=
  if inExistingProceedings then .part23 else .part8

/-- Para 5.3(2): the written evidence. -/
structure Section3Evidence where
  /-- (a) a copy of the offer of amends. -/
  offerCopy : Bool
  /-- (b) the steps taken to fulfil it. -/
  stepsTaken : Bool
  /-- (c) the text of any correction and apology. -/
  correctionText : Bool
  /-- (d) details of its publication. -/
  publicationDetails : Bool
  /-- (e) any sum paid as compensation. -/
  compensationStated : Bool
  /-- (f) any sum paid for costs. -/
  costsStated : Bool
  /-- (g) why the offer is unsatisfactory. -/
  whyUnsatisfactory : Bool
  /-- (3) some step in s 2(4) of the 1996 Act has not been taken. -/
  stepOutstanding : Bool
  /-- (3) the proposed steps and dates, or a statement that none is
  proposed. -/
  proposalsStated : Bool
  deriving DecidableEq, Repr

def Section3Evidence.complete (e : Section3Evidence) : Bool :=
  e.offerCopy && e.stepsTaken && e.correctionText && e.publicationDetails
    && e.compensationStated && e.costsStated && e.whyUnsatisfactory
    && (!e.stepOutstanding || e.proposalsStated)

/-! ## Para 6: determination of meaning -/

/-- Para 6.1: the questions the court may determine. -/
inductive MeaningQuestion
  | meaning
  | defamatoryAtCommonLaw
  | factOrOpinion
  deriving DecidableEq, Repr

/-- Paras 6.2–6.4: an application for a determination of meaning. -/
structure MeaningApplication where
  /-- The date particulars of claim were served, if they have been. -/
  particularsServed : Option Date
  madeOn : Date
  /-- 6.3: the notice states it is an application for a determination of
  meaning under the practice direction. -/
  statesNature : Bool
  /-- 6.4: made to a Judge. -/
  toJudge : Bool
  deriving DecidableEq, Repr

/-- Paras 6.2–6.4: the application may be made. "Should be made promptly"
in para 6.2 is expected, not a condition. -/
abbrev MeaningApplication.valid (a : MeaningApplication) : Prop :=
  (∃ s, a.particularsServed = some s ∧ s.num ≤ a.madeOn.num)
    ∧ a.statesNature = true ∧ a.toJudge = true

/-- No application for a ruling on meaning before particulars of claim are
served. -/
theorem meaning_needs_particulars (a : MeaningApplication) (h : a.particularsServed = none) :
    ¬ a.valid := by
  rintro ⟨⟨s, hs, -⟩, -⟩; rw [h] at hs; cases hs

/-! ## Para 7: summary disposal -/

/-- Para 7.1: the contents of an application notice for summary disposal.

[QA pd53b-para7-1-pd24] Para 7.1(2) cites "paragraph 2(3) of Practice
Direction 24". The civil rules index on justice.gov.uk lists Practice
Direction 24 as revoked. -/
structure SummaryDisposalNotice where
  /-- (1) states it is an application under s 8 Defamation Act 1996. -/
  statesSection8 : Bool
  /-- (2) the matters in para 2(3) of Practice Direction 24. -/
  pd24Matters : Bool
  deriving DecidableEq, Repr

def SummaryDisposalNotice.complete (n : SummaryDisposalNotice) : Bool :=
  n.statesSection8 && n.pd24Matters

/-- Para 7.2: summary disposal may be applied for at any time after service
of the particulars of claim. -/
abbrev summaryDisposalTimingMet (particularsServed : Option Date) (madeOn : Date) : Prop :=
  ∃ s, particularsServed = some s ∧ s.num ≤ madeOn.num

/-- Para 7.2 disapplies r 24.4: the only timing condition is service of the
particulars, so an application on the day of service is in time whether or
not the defendant has acknowledged service or filed a defence. -/
theorem summary_disposal_same_day (d : Date) : summaryDisposalTimingMet (some d) d :=
  ⟨d, rfl, Nat.le_refl _⟩

/-- Para 7.3(3): where the parties have not agreed the correction and apology
by the date specified in the order, the claimant serves a summary of the
judgment within 3 days following that date. -/
abbrev summaryServedInTime (cal : Calendar) (specified served : Date) : Prop :=
  withinDaysAfter cal 3 specified served

/-- Para 7.3(4): a party who does not agree the summary files and serves its
revisions and applies to the court within 3 days of receiving it. -/
abbrev revisionsInTime (cal : Calendar) (received acted : Date) : Prop :=
  withinDaysAfter cal 3 received acted

/-- The last day under para 7.3(3). -/
def summaryLastDay (cal : Calendar) (specified : Date) : Option Date :=
  lastDayWithin cal 3 specified

/-- The 3 days never end before the 3rd calendar day (r 2.8(4) only adds
time). -/
theorem three_calendar_days_enough (cal : Calendar) (d : Date) :
    summaryServedInTime cal d (d + 3) := by
  refine ⟨by show d.num ≤ d.num + 3; omega, ?_⟩
  have h := clearDays_le cal 3 d (d + 3)
  have h2 : (d + 3).num = d.num + 3 := rfl
  rw [h2] at h; omega

/-! ## Paras 8–9: privacy, confidence and data protection -/

/-- Para 8.1: particulars in a claim for misuse of private information. -/
structure PrivacyParticulars where
  /-- (1) the information. -/
  information : Bool
  /-- (2) the facts supporting a reasonable expectation of privacy. -/
  expectationFacts : Bool
  /-- (3) the use or threatened use said to be a misuse. -/
  misuse : Bool
  /-- (4) any facts relied on in the balance against the defendant's rights. -/
  balanceFacts : Bool
  /-- The claimant relies on such facts. -/
  reliesOnBalanceFacts : Bool
  deriving DecidableEq, Repr

def PrivacyParticulars.complete (p : PrivacyParticulars) : Bool :=
  p.information && p.expectationFacts && p.misuse && (!p.reliesOnBalanceFacts || p.balanceFacts)

/-- Para 8.2: particulars in a claim for misuse of confidential information or
breach of confidence. -/
structure ConfidenceParticulars where
  information : Bool
  obligationFacts : Bool
  misuse : Bool
  deriving DecidableEq, Repr

def ConfidenceParticulars.complete (p : ConfidenceParticulars) : Bool :=
  p.information && p.obligationFacts && p.misuse

/-- Para 9: particulars in a data protection claim. -/
structure DataProtectionParticulars where
  /-- (1) the legislation and provision breached. -/
  provision : Bool
  /-- (2) the data or acts of processing concerned. -/
  dataOrProcessing : Bool
  /-- (3) the acts or omissions and the grounds for the allegation. -/
  actsAndGrounds : Bool
  /-- (4) the remedies sought. -/
  remedies : Bool
  deriving DecidableEq, Repr

def DataProtectionParticulars.complete (p : DataProtectionParticulars) : Bool :=
  p.provision && p.dataOrProcessing && p.actsAndGrounds && p.remedies

/-! ## Para 10: harassment by publication -/

/-- The procedure under which a claim is started. -/
inductive Procedure
  | part7
  | part8
  deriving DecidableEq, Repr

/-- r 65.28(1)(a) with para 10.2: a claim under s 3 Protection from
Harassment Act 1997 is made under Part 8, except that a harassment claim
arising from publication via the media, online or in speech (para 10.1) is
started under Part 7. -/
def harassmentProcedure (byPublication : Bool) : Procedure :=
  if byPublication then .part7 else .part8

theorem publication_claim_part7 : harassmentProcedure true = .part7 := rfl
theorem other_harassment_part8 : harassmentProcedure false = .part8 := rfl

/-- Paras 10.3–10.4: particulars of the course of conduct and the defence's
answer to each act. -/
structure HarassmentPleadings where
  /-- 10.3: the acts said to form the course of conduct, with details of
  communications. -/
  actsSpecified : Bool
  /-- 10.4: the number of acts alleged. -/
  actsAlleged : Nat
  /-- 10.4: the number of those acts the defence admits or denies
  specifically. -/
  actsAnswered : Nat
  deriving DecidableEq, Repr

def HarassmentPleadings.complies (h : HarassmentPleadings) : Bool :=
  h.actsSpecified && h.actsAlleged ≤ h.actsAnswered

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- Para 7.3(3): where the order specifies Thursday 4 March 2027, the
claimant's summary is due by Tuesday 9 March 2027; the weekend does not
count. -/
example : summaryLastDay ew (ymd 2027 3 4) = some (ymd 2027 3 9) := by decide
example : summaryServedInTime ew (ymd 2027 3 4) (ymd 2027 3 9) := by decide
example : ¬ summaryServedInTime ew (ymd 2027 3 4) (ymd 2027 3 10) := by decide

/-- Para 7.3(3) at Christmas: where the order specifies Thursday 23 December
2027, Christmas Day (Saturday), the weekend and the substitute bank holidays
on Monday 27 and Tuesday 28 December do not count, so the summary is due by
Thursday 30 December 2027. -/
example : summaryLastDay ew (ymd 2027 12 23) = some (ymd 2027 12 30) := by decide

/-- Para 7.3(4): a summary received on Wednesday 24 March 2027 must be
answered by Wednesday 31 March 2027, since Good Friday, the weekend and
Easter Monday do not count. -/
example : revisionsInTime ew (ymd 2027 3 24) (ymd 2027 3 31) := by decide
example : ¬ revisionsInTime ew (ymd 2027 3 24) (ymd 2027 4 1) := by decide

end PD53B
end CPR
