import CPR.Part23.Main
import CPR.Part40.Main
import CPR.Part06.Service
import CPR.Basic.Track

/-!
# Practice Direction 23A: Applications

Supplements CPR Part 23.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part23/pd_part23a>,
page "Updated: Saturday, 6 April 2024", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1       | Referral by a Master or District Judge to a higher judge    | structural |
| 2.1     | Contents of an application notice, beyond r 23.6            | formalised |
| 2.2–2.4 | Notice of hearing; deciding whether to deal without a hearing | structural |
| 2.5–2.7 | Applications to be made promptly and listed with other hearings | structural |
| 2.8     | Oral application where there is no time to file a notice    | formalised |
| 3       | When an application may be made without serving a notice    | formalised |
| 4       | Informal notification where there is no time to serve       | formalised |
| 5.1–5.2 | Applications in claims started in the Civil National Business Centre | formalised |
| 6.1–6.3 | Hearings in person or remotely                              | structural |
| 6.4     | Documents for a hearing: 4pm, at least 2 days before        | formalised |
| 6.5     | Case summary and draft order                                | formalised |
| 7.1–7.5 | Evidence                                                    | formalised (7.1–7.4 as duties; 7.5 as a condition) |
| 8.1–8.5 | Consent orders                                              | formalised (8.2 linked to r 40.6(7)) |
| 9.1–9.4 | Applications to stay a claim pending criminal proceedings   | formalised |

Counts: 10 formalised, 0 partial, 4 structural, 0 omitted.

## Source check

The rules cited in the practice direction (rr 23.6, 40.6(7), Part 22) are
current on legislation.gov.uk to 14 December 2026. Points in the text:

* [QA pd23a-para9-4] Para 9.4 refers to "an application under paragraph
  11A.1". PD 23A has no paragraph 11A; the application to stay is the one in
  para 9.1 (`StayApplication`).
* [QA pd23a-para2-6] Para 2.6 reads "about to be fixed fixed by the court".
* [QA pd23a-para1] Para 1 ends with a closing quotation mark that has no
  opening one.
* [QA pd23a-contents] The contents table gives "Documents" as para 6.2; the
  heading "Documents" stands before para 6.4, and para 6.2 is under
  "Hearings". It also names para 9 "Applications to stay claim where related
  criminal proceedings", where the body heading reads "where there are
  related criminal proceedings".

r 2.8 applies to periods set by a practice direction (r 2.8(1)(b)), so the
"2 days" of para 6.4 is a period of 5 days or less: Saturdays, Sundays,
bank holidays, Christmas Day and Good Friday do not count (r 2.8(4)).
-/

namespace CPR
namespace PD23A

open Date Part02 Calendar Part06

/-! ## Para 2.1: contents of an application notice -/

/-- Para 2.1(5): what the applicant asks for about a hearing. -/
inductive HearingRequest
  /-- A request for a hearing. -/
  | hearing
  /-- A request that the application be dealt with without a hearing. -/
  | withoutHearing
  deriving DecidableEq, Repr

/-- Para 2.1: the matters an application notice must contain in addition to
those in r 23.6. -/
structure NoticeExtras where
  /-- The notice is signed. -/
  signed : Bool
  /-- (1) the title of the claim. -/
  title : Bool
  /-- (2) the reference number of the claim. -/
  reference : Bool
  /-- (3) the full name of the applicant. -/
  applicantName : Bool
  /-- Whether the applicant is already a party (decides whether (4) applies). -/
  applicantIsParty : Bool
  /-- (4) the applicant's address for service, including a postcode. -/
  addressForService : Bool
  /-- (5) either a request for a hearing or a request that the application be
  dealt with without a hearing. -/
  request : Option HearingRequest
  deriving DecidableEq, Repr

/-- Para 2.1: every extra matter is present. The address for service is
needed only where the applicant is not already a party. -/
def NoticeExtras.complete (x : NoticeExtras) : Bool :=
  x.signed && x.title && x.reference && x.applicantName
    && (x.applicantIsParty || x.addressForService) && x.request.isSome

/-- An application notice complies with r 23.6 and para 2.1. -/
def noticeComplete (r : Part23.NoticeContents) (x : NoticeExtras) : Bool :=
  r.complete && x.complete

/-- A party applying need not give an address for service in the notice. -/
theorem party_needs_no_address (x : NoticeExtras) (h : x.applicantIsParty = true) :
    x.complete = (x.signed && x.title && x.reference && x.applicantName && x.request.isSome) := by
  simp [NoticeExtras.complete, h]

/-- A notice that asks for neither a hearing nor a paper decision never
complies. -/
theorem no_request_incomplete (r : Part23.NoticeContents) (x : NoticeExtras)
    (h : x.request = none) : noticeComplete r x = false := by
  simp [noticeComplete, NoticeExtras.complete, h]

/-! ## Paras 2.8, 3 and 4: applications without service of a notice -/

/-- Para 3: the cases in which an application may be made without serving an
application notice. -/
inductive WithoutServiceGround
  /-- (1) there is exceptional urgency. -/
  | exceptionalUrgency
  /-- (2) the overriding objective is best furthered by doing so. -/
  | overridingObjective
  /-- (3) all parties consent. -/
  | consentOfAll
  /-- (4) the court gives permission. -/
  | permission
  /-- (5) the applicant seeks a direction that their address not be given to
  a party. -/
  | addressWithheld
  /-- (6) para 2.8 applies. -/
  | para2_8
  /-- (7) a court order, rule or practice direction permits it. -/
  | otherwisePermitted
  deriving DecidableEq, Repr

/-- Para 2.8: the facts that allow a party to apply orally at a hearing that
is already fixed. -/
structure OralApplication where
  /-- A date for the hearing has been fixed. -/
  hearingFixed : Bool
  /-- The party wishes to make the application at that hearing. -/
  atThatHearing : Bool
  /-- There is not enough time to file or serve an application notice. -/
  noTimeToFileOrServe : Bool
  deriving DecidableEq, Repr

/-- Para 2.8 applies. -/
def OralApplication.applies (o : OralApplication) : Bool :=
  o.hearingFixed && o.atThatHearing && o.noTimeToFileOrServe

/-- Para 3: an application may be made without serving a notice only if at
least one ground holds. `grounds` lists the grounds that hold. -/
abbrev mayApplyWithoutService (grounds : List WithoutServiceGround) : Prop :=
  grounds ≠ []

/-- The ground in para 3(6) is available exactly when para 2.8 applies. -/
def groundsFrom (o : OralApplication) (others : List WithoutServiceGround) :
    List WithoutServiceGround :=
  if o.applies then .para2_8 :: others else others

/-- Where para 2.8 applies, para 3 allows the application without a notice
whatever else is true. -/
theorem oral_application_allowed (o : OralApplication) (others : List WithoutServiceGround)
    (h : o.applies = true) : mayApplyWithoutService (groundsFrom o others) := by
  simp [mayApplyWithoutService, groundsFrom, h]

/-- Para 4: informal notification should be given where a notice should be
served but there is not enough time, unless the circumstances require
secrecy. -/
def informalNoticeExpected (shouldServe noTime secrecyRequired : Bool) : Bool :=
  shouldServe && noTime && !secrecyRequired

/-! ## Para 5: claims started in the Civil National Business Centre -/

/-- Para 5.1: where an application in a claim started in the Civil National
Business Centre must be made. -/
inductive CNBCVenue
  /-- The Civil National Business Centre. -/
  | cnbc
  /-- The County Court hearing centre where the claim is being dealt with. -/
  | hearingCentre
  /-- Any other court. -/
  | other
  deriving DecidableEq, Repr

/-- Para 5.1: an application made after a claim started in the Civil National
Business Centre is made to the right place. The venue must be the one where
the claim is being dealt with.

Modelling choice: para 5.1 says "the Civil National Business Centre or County
Court hearing centre where the claim is being dealt with". The qualifying
words are read as governing both, so the application goes to whichever of the
two has the claim. -/
def CNBCVenue.correct (dealtWith applied : CNBCVenue) : Bool :=
  dealtWith != .other && applied == dealtWith

/-- Para 5.2: what a District Judge may do with such an application. -/
inductive CNBCDisposal
  /-- (a) consider it without a hearing. -/
  | withoutHearing
  /-- (b) direct transfer to a County Court hearing centre. -/
  | transfer
  deriving DecidableEq, Repr

/-! ## Para 6.4: filing documents before a hearing -/

/-- Para 6.4: 4pm, in minutes after midnight. -/
def fourPm : Nat := 16 * 60

/-- Para 6.4: the last day for filing and serving a document required before a
hearing on `hearing`: the last day with at least 2 clear counting days before
the hearing. -/
def lastDay (cal : Calendar) (hearing : Date) : Option Date :=
  lastDayBefore cal 2 hearing

/-- Para 6.4: a document filed or served at instant `i` is in time for a
hearing on `hearing`, unless the court directs otherwise.

Modelling choice: "no later than 4pm at least 2 days before the hearing" is
read as a deadline of 4pm on the last day that is at least 2 clear days
before the hearing (r 2.8(3)). A filing on an earlier day is in time at any
hour. -/
abbrev documentInTime (cal : Calendar) (hearing : Date) (i : Instant) : Prop :=
  ∃ d, lastDay cal hearing = some d ∧
    (i.date.num < d.num ∨ (i.date = d ∧ i.minute ≤ fourPm))

/-- A filing on the last day after 4pm is late. -/
theorem after_four_late (cal : Calendar) (hearing d : Date) (m : Nat)
    (hd : lastDay cal hearing = some d) (hm : fourPm < m) :
    ¬ documentInTime cal hearing ⟨d, m⟩ := by
  rintro ⟨d', h', hlt | ⟨-, hle⟩⟩
  · rw [hd] at h'; cases h'; exact Nat.lt_irrefl _ hlt
  · exact Nat.lt_irrefl _ (Nat.lt_of_lt_of_le hm hle)

/-- A document filed in time under para 6.4 leaves at least 2 clear counting
days before the hearing. -/
theorem in_time_two_clear_days (cal : Calendar) (hearing : Date) (i : Instant)
    (hpos : 0 < i.date.num) (h : documentInTime cal hearing i) :
    atLeastDaysBefore cal 2 hearing i.date := by
  obtain ⟨d, hd, hi⟩ := h
  have hs := Part23.lastDayBefore_sound cal (by decide) hearing d hd
  rcases hi with hlt | ⟨heq, -⟩
  · exact Part23.atLeastDaysBefore_of_le cal 2 hearing d i.date
      (hs (Nat.lt_of_le_of_lt (Nat.zero_le _) hlt)) (Nat.le_of_lt hlt)
  · rw [heq] at hpos ⊢; exact hs hpos

/-! ## Para 6.5: case summary and draft order -/

/-- Para 6.5: a case summary and draft order must be filed and served: always
on the multi-track, and on the other tracks if the court so directs. -/
def summaryAndDraftRequired (t : Track) (courtDirects : Bool) : Bool :=
  match t with
  | .multi => true
  | _ => courtDirects

theorem multi_track_always (d : Bool) : summaryAndDraftRequired .multi d = true := rfl

theorem small_claims_only_if_directed :
    summaryAndDraftRequired .smallClaims false = false := rfl

/-! ## Para 7: evidence -/

/-- Para 7.1 and 7.4: an applicant's evidence not in the application notice. -/
structure ApplicantEvidence where
  /-- The applicant relies on evidence outside the notice. -/
  reliesOnOther : Bool
  /-- 7.1: the evidence was already served. -/
  alreadyServed : Bool
  /-- 7.1: the evidence is served with the application. -/
  servedWithApplication : Bool
  /-- 7.4: the evidence is filed with the court. -/
  filed : Bool
  deriving DecidableEq, Repr

/-- Paras 7.1 and 7.4 are met. -/
def ApplicantEvidence.complies (e : ApplicantEvidence) : Bool :=
  !e.reliesOnOther || ((e.alreadyServed || e.servedWithApplication) && e.filed)

/-- Paras 7.2–7.3: a respondent's evidence that has not yet been served, and
any evidence in reply that the applicant needs to serve. -/
structure LaterEvidence where
  /-- Served as soon as possible. -/
  servedAsSoonAsPossible : Bool
  /-- Served in accordance with any directions of the court. -/
  directionsFollowed : Bool
  /-- 7.4: filed with the court. -/
  filed : Bool
  deriving DecidableEq, Repr

/-- Paras 7.2–7.4 are met. -/
def LaterEvidence.complies (e : LaterEvidence) : Bool :=
  e.servedAsSoonAsPossible && e.directionsFollowed && e.filed

/-- Para 7.4: exhibits to witness statements are filed only if the court
directs. -/
def fileExhibits (courtDirects : Bool) : Bool := courtDirects

/-- Para 7.5: the contents of an application notice may be used as evidence,
other than at trial, if verified by a statement of truth. -/
def noticeUsableAsEvidence (atTrial verified : Bool) : Bool := !atTrial && verified

/-- The notice is never evidence at trial under para 7.5. -/
theorem not_at_trial (v : Bool) : noticeUsableAsEvidence true v = false := rfl

/-! ## Para 8: consent orders -/

/-- Para 8.2: the facts that let the court treat a filed draft as signed. -/
structure WrittenConsent where
  /-- All parties affected by the order have written to the court consenting. -/
  allWrote : Bool
  /-- A draft of the order has been filed with the court. -/
  draftFiled : Bool
  deriving DecidableEq, Repr

/-- Para 8.2 applies. -/
def WrittenConsent.applies (w : WrittenConsent) : Bool := w.allWrote && w.draftFiled

/-- The r 40.6(7) form of a consent order, with para 8.2 applied: the draft is
treated as signed in accordance with r 40.6(7) where para 8.2 applies. -/
def formWithPara8_2 (c : Part40.ConsentOrder) (w : WrittenConsent) : Bool :=
  c.agreedTerms && c.byConsent && (c.signedByEach || w.applies)

/-- Para 8.2 supplies only the signatures: the order must still be in the
agreed terms and expressed "By Consent". -/
theorem para8_2_supplies_signature (c : Part40.ConsentOrder) (w : WrittenConsent)
    (h : w.applies = true) :
    formWithPara8_2 c w = (c.agreedTerms && c.byConsent) := by
  simp [formWithPara8_2, h]

/-- Without para 8.2 the form is exactly r 40.6(7). -/
theorem para8_2_absent (c : Part40.ConsentOrder) (w : WrittenConsent)
    (h : w.applies = false) : formWithPara8_2 c w = c.formComplete := by
  simp [formWithPara8_2, Part40.ConsentOrder.formComplete, h, Bool.and_assoc]

/-! ## Para 9: stay pending related criminal proceedings -/

/-- Para 9.1: who may apply for a stay of civil proceedings pending related
criminal proceedings. -/
inductive StayApplicant
  /-- Any party to the civil proceedings. -/
  | civilParty
  /-- The prosecutor in the criminal proceedings. -/
  | prosecutor
  /-- Any defendant in the criminal proceedings. -/
  | criminalDefendant
  /-- Anyone else. -/
  | other
  deriving DecidableEq, Repr

/-- Para 9.1: the applicant is one who may apply. -/
def StayApplicant.mayApply : StayApplicant → Bool
  | .other => false
  | _ => true

/-- An application under para 9.1. -/
structure StayApplication where
  applicant : StayApplicant
  /-- 9.2: every party to the civil proceedings other than the applicant is a
  respondent. -/
  allOtherPartiesRespondents : Bool
  /-- 9.3: the evidence estimates the expected duration of the stay. -/
  estimatesDuration : Bool
  /-- 9.3: the evidence identifies how continuing the civil proceedings may
  prejudice the criminal trial. -/
  identifiesPrejudice : Bool
  deriving DecidableEq, Repr

/-- Paras 9.1–9.3 are met.

[QA pd23a-para9-4] Para 9.4, read with its reference to "paragraph 11A.1"
corrected to para 9.1, adds no condition: a prosecutor or criminal defendant
need not be joined as a party. -/
def StayApplication.complies (a : StayApplication) : Bool :=
  a.applicant.mayApply && a.allOtherPartiesRespondents && a.estimatesDuration
    && a.identifiesPrejudice

/-- A prosecutor who is not a party to the civil claim may apply (para 9.1,
9.4). -/
theorem prosecutor_may_apply :
    StayApplication.complies ⟨.prosecutor, true, true, true⟩ = true := rfl

/-- Evidence without an estimate of the stay's duration never complies. -/
theorem needs_duration (a : StayApplication) (h : a.estimatesDuration = false) :
    a.complies = false := by
  simp [StayApplication.complies, h]

/-! ## Dated examples -/

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- For a hearing on Tuesday 9 March 2027, the 2 clear days are Friday 5 and
Monday 8 March, so documents are due by 4pm on Thursday 4 March. -/
example : lastDay ew (ymd 2027 3 9) = some (ymd 2027 3 4) := by decide
example : documentInTime ew (ymd 2027 3 9) (Instant.at (ymd 2027 3 4) 16 0) := by decide
example : ¬ documentInTime ew (ymd 2027 3 9) (Instant.at (ymd 2027 3 4) 16 1) := by decide
example : ¬ documentInTime ew (ymd 2027 3 9) (Instant.at (ymd 2027 3 5) 9 0) := by decide

/-- For a hearing on Tuesday 30 March 2027, Good Friday (26 March), the
weekend and Easter Monday (29 March) do not count, so the 2 clear days are
Wednesday 24 and Thursday 25 March and documents are due by 4pm on Tuesday
23 March. -/
example : lastDay ew (ymd 2027 3 30) = some (ymd 2027 3 23) := by decide

/-- For a hearing on Tuesday 4 January 2028, the New Year bank holiday
(Monday 3 January) and the weekend do not count, so the 2 clear days are
Thursday 30 and Friday 31 December 2027 and documents are due by 4pm on
Wednesday 29 December. -/
example : lastDay ew (ymd 2028 1 4) = some (ymd 2027 12 29) := by decide

end PD23A
end CPR
