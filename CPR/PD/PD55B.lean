import CPR.Part55.Main
import CPR.Part06.Service

/-!
# Practice Direction 55B: Possession Claims Online

Supplements CPR r 55.10A (and, for Renting Homes (Wales) claims, r 55.38).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part55/pd_part55b>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para      | Subject                                                     | Status |
|-----------|-------------------------------------------------------------|--------|
| 1.1–1.2   | Scope; "PCOL website"                                       | structural |
| 2.1–2.3   | Information on the website; specified courts                | structural |
| 3.1       | Security                                                    | structural |
| 4.1–4.2   | Fees; fee exemption                                         | formalised |
| 5.1–5.2   | Claims that may be started online                           | formalised |
| 6.1–6.4   | Starting a claim; particulars; arrears history              | formalised |
| 6.5–6.11  | Receipt, issue, deemed service, defence on a closed day     | formalised (6.8 compared with r 6.14) |
| 7.1–7.5   | Online defence; when filed                                  | formalised |
| 8.1–8.3   | Statements of truth                                         | structural |
| 9.1       | Signature by typing a name                                  | formalised |
| 10.1–10.5 | Messaging service                                           | formalised |
| 11.1–11.5 | Online applications: 5 clear days; service 2 clear days     | formalised |
| 12.1–12.2 | Request for a warrant of possession                         | formalised |
| 13.1–13.5 | Online application to suspend a warrant                     | formalised |
| 14.1–14.2 | Viewing the case record                                     | structural |

Counts: 10 formalised, 0 partial, 5 structural, 0 omitted.

## Source check

The rules cited (rr 22.1(6), 30.2(1), 32.14, 55.8(4), 55.10A, 55.36(4),
83.2, Parts 22 and 55; PD 22 paras 2 and 3) exist on legislation.gov.uk to
14 December 2026 and in the PD 22 page. Points in the text:

* [QA pd55b-para1-2] Para 1.2 defines the "PCOL website" as the website
  "which may be accessed via the Business Link website". Business Link
  closed in 2012 and its content moved to GOV.UK. Para 1.2 has only a
  sub-paragraph (1), and "specified court", used in paras 2.2, 2.3 and 10.1,
  is not defined (`SpecifiedCourt`).
* [QA pd55b-para6-2] Paras 6.2, 6.3(1) and 6.3A(1) read "tenancy agreement
  occupation contract", without "or" or a comma between the two.
* [QA pd55b-para6-11] Para 6.11 gives the issuing court jurisdiction
  "irrespective of whether the property is within or outside the
  jurisdiction of that court", and its note says r 30.2(1) "authorises
  proceedings to be transferred from one County Court to another". Since
  22 April 2014 there has been a single County Court; r 30.2(1) provides
  for transfer between County Court hearing centres.
* [QA pd55b-para6-3c] Para 6.3C(2)(a) and (b) require the claimant to
  confirm compliance "with sub-paragraph (1) or (2) of paragraph 6.3A as
  appropriate". Para 6.3A(1) (the schedule of payments) and para 6.3A(2)
  (the running total) are joined by "and", so both must be met; the
  alternatives are heads (a) and (b) of para 6.3A(1). The note that follows
  reads "Rules 55.8(4) and 55.36(4) requires" (`ArrearsConfirmation`).
* [QA pd55b-para11-5] Para 11.2 lets "a party" make an online application.
  Para 11.5 has the court serve a copy of the application "on the claimant"
  and send "the defendant" notice of service and confirmation of the hearing
  date, in the words of para 13.5, where the applicant is always the
  defendant. Where the claimant applies, para 11.5 does not provide for the
  defendant to receive a copy (`receivesCopyOfApplication`).
* [QA pd55b-page] The page shows, under its heading, a link with the text
  "pd_part55a" to the PD 55A page.

r 2.8 applies to periods in a practice direction. "Five clear days" (paras
11.1, 13.1) and "two clear days" (paras 11.5, 13.5) are periods of 5 days or
less, so Saturdays, Sundays, bank holidays, Christmas Day and Good Friday do
not count (r 2.8(4)). Para 6.8 deems service on the fifth day after issue
"irrespective of whether that day is a business day", so that count is in
calendar days.
-/

namespace CPR
namespace PD55B

open Date Part02 Calendar Part06

/-! ## Paras 1–4: the scheme -/

/-- Para 2.2: a court in which Possession Claims Online is available, as set
out on the PCOL website, and from what date.

[QA pd55b-para1-2] The practice direction uses "specified court" without
defining it. -/
structure SpecifiedCourt where
  availableFrom : Date
  /-- Para 2.3: the steps available may be restricted. -/
  allStepsAvailable : Bool
  deriving DecidableEq, Repr

/-- Para 4.1: the means of paying a fee electronically. -/
inductive FeePayment
  | creditCard
  | debitCard
  | otherPermitted
  deriving DecidableEq, Repr

/-- Para 4.1: a step that attracts a fee may be taken online only on payment
of it. Para 4.2: a defendant claiming fee exemption does so through an
approved organisation before the step. -/
def mayTakeStep (feePayable paid exemptionSubmitted : Bool) : Bool :=
  !feePayable || paid || exemptionSubmitted

/-! ## Para 5: which claims may be started online -/

/-- The kind of possession claim (para 5.1(2)). -/
inductive Kind
  /-- (a) a landlord against a tenant or contract-holder, solely for rent
  arrears (not forfeiture). -/
  | rentArrears
  /-- (b) a mortgagee against a mortgagor, solely for default in payments. -/
  | mortgageArrears
  /-- Any other possession claim. -/
  | other
  deriving DecidableEq, Repr

/-- Para 5.1–5.2: the facts that decide whether a claim may be started
online. -/
structure Eligibility where
  /-- (1) brought under Section I or Section IV of Part 55. -/
  sectionIorIV : Bool
  kind : Kind
  /-- (2) residential property or a Renting Homes possession claim. -/
  residentialOrRH : Bool
  /-- (2) the address is served by a County Court hearing centre. -/
  servedByHearingCentre : Bool
  /-- (3) no other remedy than arrears or mortgage money, interest and
  costs. -/
  onlyPermittedRemedies : Bool
  /-- (3A) the claimant has an address for service in the United Kingdom. -/
  claimantUKAddress : Bool
  /-- (4) the defendant has an address for service in England and Wales. -/
  defendantEWAddress : Bool
  /-- (5) the claimant can give a postcode for the property. -/
  postcode : Bool
  /-- 5.2: a defendant is known to be a child or protected party. -/
  childOrProtectedParty : Bool
  deriving DecidableEq, Repr

def Eligibility.mayStartOnline (e : Eligibility) : Bool :=
  e.sectionIorIV && e.kind != .other && e.residentialOrRH && e.servedByHearingCentre
    && e.onlyPermittedRemedies && e.claimantUKAddress && e.defendantEWAddress && e.postcode
    && !e.childOrProtectedParty

/-- Para 5.2: never online against a known child or protected party. -/
theorem child_excluded (e : Eligibility) (h : e.childOrProtectedParty = true) :
    e.mayStartOnline = false := by
  simp [Eligibility.mayStartOnline, h]

/-- Para 5.1(2)(a): a claim for forfeiture or on any ground other than
arrears is not eligible. -/
theorem other_ground_excluded (e : Eligibility) (h : e.kind = .other) :
    e.mayStartOnline = false := by
  simp [Eligibility.mayStartOnline, h]

/-! ## Para 6: starting a claim -/

/-- Paras 6.3–6.3B: how the particulars give the arrears history. -/
inductive ArrearsHistory
  /-- 6.3: a full schedule (two years before issue, or from first default) and
  a running total. -/
  | full
  /-- 6.3B: a summary, allowed only where para 6.3A applies. -/
  | summary
  deriving DecidableEq, Repr

/-- Para 6.3B(1)(a): the notices whose stated arrears a summary may use. -/
inductive ArrearsNotice
  /-- s 83 Housing Act 1985. -/
  | ha1985s83
  /-- s 8 Housing Act 1988. -/
  | ha1988s8
  /-- s 159, 182 or 188 Renting Homes (Wales) Act 2016. -/
  | rhw2016 (sec : Nat)
  deriving DecidableEq, Repr

/-- The particulars of an online claim. -/
structure Particulars where
  history : ArrearsHistory
  /-- 6.3A: before proceedings, the defendant was given the full schedule
  and running total. -/
  scheduleGivenBefore : Bool
  /-- 6.3B(1)–(3): the summary has the arrears per notice or letter, the last
  three payments and the arrears at issue. -/
  summaryContents : Bool
  /-- 6.2A: the statutory grounds relied on are specified in section 4(a). -/
  groundsSpecified : Bool
  reliesOnStatutoryGround : Bool
  deriving DecidableEq, Repr

def Particulars.complies (p : Particulars) : Bool :=
  (!p.reliesOnStatutoryGround || p.groundsSpecified) &&
    match p.history with
    | .full => true
    | .summary => p.scheduleGivenBefore && p.summaryContents

/-- A summary is never enough unless the full schedule was given before
proceedings (para 6.3A). -/
theorem summary_needs_prior_schedule (p : Particulars) (h1 : p.history = .summary)
    (h2 : p.scheduleGivenBefore = false) : p.complies = false := by
  simp [Particulars.complies, h1, h2]

/-- Para 6.3C(1): after a summary, the full arrears history is served not
more than 7 days after issue. -/
abbrev fullHistoryInTime (cal : Calendar) (issued served : Date) : Prop :=
  withinDaysAfter cal 7 issued served

/-- Para 6.3C(2): how the claimant confirms that the schedule and running
total of para 6.3A were given before proceedings, and proves the full
arrears history.

[QA pd55b-para6-3c] Both heads speak of compliance "with sub-paragraph (1) or
(2) of paragraph 6.3A as appropriate". Sub-paragraphs (1) and (2) of
para 6.3A are both required; the model reads the confirmation as covering
both. -/
inductive ArrearsConfirmation
  /-- (a) a witness statement including or exhibiting the full arrears
  history. -/
  | witnessStatement
  /-- (b) oral evidence at the hearing, producing and verifying the full
  arrears history. -/
  | oralEvidence
  deriving DecidableEq, Repr

/-- Para 6.6: an online claim is "brought" (for the Limitation Act 1980 and
other enactments) on the day the court's system receives the online claim
form, not the day of issue. -/
def broughtOn (received _issued : Date) : Date := received

/-- Para 6.8: the claim is deemed served on the fifth day after issue,
whether or not that day is a business day. -/
def deemedServed (issued : Date) : Date := issued + 5

/-- Para 6.8 displaces r 6.14 (`Part06.deemedServiceClaimForm`: the second
business day after the step required by r 7.5(1)). -/
def deemedServedUnderR6_14 (cal : Calendar) (step : Date) : Option Date :=
  deemedServiceClaimForm cal step

/-- Para 6.9 with r 2.8(5): where the period for the defence ends on a day
the court is closed, the defence may be filed on the next open day. -/
abbrev defenceInTime (isOpen : Date → Bool) (deadline filed : Date) : Prop :=
  inTimeAtCourtOffice isOpen deadline filed

/-- Para 6.11: the claim is issued in the County Court hearing centre for the
postcode the claimant gives, which may hear and enforce it. The
`Part55.countyCourtCentres` pair has that centre in both places when the
claim is made there. -/
theorem issued_where_heard {α : Type} [DecidableEq α] (c : α) :
    Part55.countyCourtCentres c c = (c, c) := by
  simp [Part55.countyCourtCentres]

/-! ## Para 7: online defence -/

/-- Paras 7.4 and 12.2: an online form received at `t` is treated as filed
that day if received before 4 p.m. on a working day, and otherwise on the
next working day.

Modelling choice: "working day" is a business day (r 6.2(b)). -/
def treatedAsFiled (cal : Calendar) (t : Instant) : Option Date :=
  if cal.isBusinessDay t.date && decide (t.minute < 16 * 60) then some t.date
  else cal.nextBusinessDayAfter t.date

/-- Para 7.2: a defendant who files online must not also send a hard copy. -/
def hardCopyPermitted (filedOnline : Bool) : Bool := !filedOnline

/-! ## Para 9: signature -/

/-- Para 9.1: a requirement that a person sign a document is met by entering
the person's name on an online form. -/
def signed (handSigned nameEnteredOnline : Bool) : Bool := handSigned || nameEnteredOnline

/-! ## Para 10: messaging service -/

/-- Paras 10.3–10.4: a form or attachment sent by the messaging service is
treated as not filed or received. -/
def treatedAsFiledByMessage (isFormOrAttachment : Bool) : Bool := !isFormOrAttachment

/-- Para 10.5: the court normally replies by the messaging service where the
message came that way and the sender gave an e-mail address. -/
def replyByMessage (viaMessaging emailGiven : Bool) : Bool := viaMessaging && emailGiven

/-! ## Paras 11–13: online applications and warrants -/

/-- Para 11.1: an online application may be made if a form is published and
the application is made at least five clear days before the hearing. -/
abbrev onlineApplicationAllowed (cal : Calendar) (formPublished : Bool) (hearing made : Date) :
    Prop :=
  formPublished = true ∧ atLeastDaysBefore cal 5 hearing made

/-- Paras 11.5(1) and 13.5(1): the court serves the application on the
claimant at least two clear days before the hearing. -/
abbrev courtServiceInTime (cal : Calendar) (hearing served : Date) : Prop :=
  atLeastDaysBefore cal 2 hearing served

/-- Paras 11.5(1)–(2) and 13.5(1)–(2): whether the court serves a party with
a copy of the online application. The claimant is served with a copy; the
defendant is sent notice of service and confirmation of the hearing date.

[QA pd55b-para11-5] Para 11.5 uses these words for every online application,
although para 11.2 lets either party apply. -/
def receivesCopyOfApplication (isClaimant : Bool) : Bool := isClaimant

/-- Under para 11.5 as printed, the defendant is not served with a copy of an
online application, whoever made it. -/
theorem defendant_not_served_with_copy : receivesCopyOfApplication false = false := rfl

/-- Paras 11.4 and 13.4: an online application is made when the court's
system receives it. -/
def applicationMadeOn (received : Date) : Date := received

/-- Para 12.1: a warrant may be requested online if an order for possession
was made in a claim started online and no permission is needed (r 83.2). -/
def mayRequestWarrantOnline (orderMade startedOnline permissionNeeded : Bool) : Bool :=
  orderMade && startedOnline && !permissionNeeded

/-- Para 13.1: an online application to suspend a warrant, at least five
clear days before the appointment for possession, by a defendant who does
not need permission. -/
abbrev suspensionOnlineAllowed (cal : Calendar) (appointment made : Date)
    (permissionNeeded : Bool) : Prop :=
  atLeastDaysBefore cal 5 appointment made ∧ permissionNeeded = false

/-! ## Dated examples -/

private abbrev ew := Calendar.englandWales
private abbrev ymd := Date.ofYMD

/-- Para 6.8: a claim issued on Wednesday 24 March 2027 is deemed served on
Monday 29 March 2027 (Easter Monday), the fifth day after issue, although
it is not a business day. Under r 6.14 a claim form posted on 24 March
would be deemed served on the second business day after posting. Friday
26 March is Good Friday and Monday 29 March is Easter Monday, so that day is
Tuesday 30 March. -/
example : deemedServed (ymd 2027 3 24) = ymd 2027 3 29 := by decide
example : deemedServedUnderR6_14 ew (ymd 2027 3 24) = some (ymd 2027 3 30) := by decide

/-- Para 7.4: a defence received at 3.59 p.m. on Friday 5 March 2027 is
treated as filed that day; one received at 4 p.m. is treated as filed on
Monday 8 March. -/
example : treatedAsFiled ew (Instant.at (ymd 2027 3 5) 15 59) = some (ymd 2027 3 5) := by decide
example : treatedAsFiled ew (Instant.at (ymd 2027 3 5) 16 0) = some (ymd 2027 3 8) := by decide

/-- Para 11.1: for a hearing on Monday 15 March 2027, five clear days are
Monday 8 to Friday 12 March, so the last day for an online application is
Friday 5 March 2027. -/
example : onlineApplicationAllowed ew true (ymd 2027 3 15) (ymd 2027 3 5) := by decide
example : ¬ onlineApplicationAllowed ew true (ymd 2027 3 15) (ymd 2027 3 8) := by decide

/-- Para 11.5: for the same hearing the court must serve the claimant by
Wednesday 10 March 2027. -/
example : courtServiceInTime ew (ymd 2027 3 15) (ymd 2027 3 10) := by decide
example : ¬ courtServiceInTime ew (ymd 2027 3 15) (ymd 2027 3 11) := by decide

end PD55B
end CPR
