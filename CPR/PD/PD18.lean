import CPR.Part18.Main

/-!
# Practice Direction 18: Further information

Supplements CPR Part 18.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part18/pd_part18>,
page "Updated: Monday, 30 January 2017", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                     | Status |
|---------|-------------------------------------------------------------|--------|
| 1.1–1.4 | The preliminary Request                                      | formalised |
| 1.5–1.6 | Form of a Request                                            | formalised |
| 1.7     | Service by e-mail                                            | formalised |
| 2.1–2.4 | Responding to a Request                                      | formalised |
| 3       | Statement of truth                                           | formalised (linked to r 18.1 and Part 22) |
| 4.1–4.2 | Objections and inability to comply                           | formalised |
| 5.1–5.4 | Applications for an order                                    | formalised |
| 5.5–5.6 | Application without serving the second party                 | formalised |
| 5.7     | Service of the order                                         | structural |
| 5.8     | Costs                                                        | structural |

Counts: 8 formalised, 0 partial, 2 structural, 0 omitted.

## Source check

The rules cited (rr 6.23(5)–(6), 44.10(1); Parts 2, 18, 22, 23; PD 6A
paras 4.1–4.3; PD 23A; the costs practice directions, PD 44 paras 8–9 on
summary assessment) are current to 14 December 2026, and the references to
them are correct. No defects are recorded.
-/

namespace CPR
namespace PD18

open Date Part02 Part18

/-! ## Para 1: the preliminary Request -/

/-- Paras 1.1–1.6: a Request for clarification or information. -/
structure RequestDoc where
  /-- 1.1: the date stated for the response. -/
  responseDate : Date
  /-- 1.1: the day the Request is served. -/
  servedOn : Date
  /-- 1.1: the time allowed is reasonable (a matter of judgment). -/
  reasonableTime : Bool
  /-- 1.2: concise, and strictly confined to matters reasonably necessary and
  proportionate to enable the first party to prepare its own case or to
  understand the case it has to meet (a matter of judgment). -/
  conciseAndConfined : Bool
  /-- 1.3: made in a single comprehensive document, not piecemeal. -/
  single : Bool
  /-- 1.4: made by letter. -/
  byLetter : Bool
  /-- 1.4: the Request and the likely reply are brief. -/
  brief : Bool
  /-- 1.5(1): the letter states that it contains a Request under Part 18. -/
  letterStatesPart18 : Bool
  /-- 1.5(2): the letter deals with nothing else. -/
  letterOnlyRequest : Bool
  /-- 1.6(1)(a): headed with the court and the title and number of the
  claim. -/
  heading : Bool
  /-- 1.6(1)(b): the heading states it is a Part 18 Request, identifies the
  parties and gives the date. -/
  headingDetails : Bool
  /-- 1.6(1)(c): each request in a separate numbered paragraph. -/
  numberedParagraphs : Bool
  /-- 1.6(1)(d): any document referred to is identified. -/
  documentsIdentified : Bool
  deriving DecidableEq, Repr

/-- Paras 1.1–1.6: the Request is in proper form. Para 1.6(1)(e) (the date
for a response) is `responseDate`. -/
def RequestDoc.proper (r : RequestDoc) : Bool :=
  r.reasonableTime && r.conciseAndConfined && r.single
    && decide (r.servedOn.num < r.responseDate.num)
    && (!r.byLetter || (r.brief && r.letterStatesPart18 && r.letterOnlyRequest))
    && r.heading && r.headingDetails && r.numberedParagraphs && r.documentsIdentified

/-- Para 1.1: a Request whose response date is not after the day of service
never allows time to respond. -/
theorem response_date_after_service (r : RequestDoc) (h : r.responseDate.num ≤ r.servedOn.num) :
    r.proper = false := by
  have : decide (r.servedOn.num < r.responseDate.num) = false := by simp; omega
  simp [RequestDoc.proper, this]

/-- Para 1.6(2): a Request not in letter form may leave room for the response
on the same document; an extra copy is then served for the second party. -/
def extraCopyNeeded (sameDocumentFormat : Bool) : Bool := sameDocumentFormat

/-- Para 1.7: the Request should be served by e-mail if reasonably
practicable, subject to r 6.23(5)–(6) and PD 6A paras 4.1–4.3 (the
recipient's written indication). -/
def emailExpected (reasonablyPracticable recipientAcceptsEmail : Bool) : Bool :=
  reasonablyPracticable && recipientAcceptsEmail

/-! ## Para 2: the response -/

/-- Paras 2.1–2.4: a response to a Request. -/
structure ResponseDoc where
  /-- 2.1: in writing, dated and signed by the second party or its legal
  representative. -/
  writtenDatedSigned : Bool
  /-- 2.2(1): the Request was made in a letter and the response is given in a
  letter. -/
  byLetter : Bool
  /-- 2.2(2): the letter identifies itself as a response to the Request and
  deals with no other matters. -/
  letterOnlyResponse : Bool
  /-- 2.3(1): the Request used the para 1.6(2) format and the response is
  given on that document. -/
  onRequestDocument : Bool
  /-- 2.3(1)(a)–(b): heading with court, title, number, and identifying it as
  a response. -/
  heading : Bool
  /-- 2.3(1)(c): each paragraph of the Request repeated, with the response
  under it. -/
  repeatsRequest : Bool
  /-- 2.3(1)(d): documents forming part of the response attached. -/
  documentsAttached : Bool
  /-- 2.4: served on every other party and filed with the Request. -/
  servedOnAllAndFiled : Bool
  /-- 3: verified by a statement of truth. -/
  verified : Bool
  deriving DecidableEq, Repr

/-- Paras 2.1–2.4 and 3. Para 2.2(2) applies to a response given in a
letter. Para 2.3(1) applies to every response except one given on the
document supplied under para 1.6(2). -/
def ResponseDoc.proper (r : ResponseDoc) : Bool :=
  r.writtenDatedSigned && (!r.byLetter || r.letterOnlyResponse)
    && (r.onRequestDocument || (r.heading && r.repeatsRequest && r.documentsAttached))
    && r.servedOnAllAndFiled && r.verified

/-- Para 3: a response is a statement of case (r 2.3(1) includes further
information given under r 18.1), so it is verified as one; in the Part 18
model this is `compliesAndVerified`. -/
theorem verified_needed (o : Part18.Order) (resp : Part18.Response) (h : resp.verified = false) :
    ¬ compliesAndVerified o resp := by
  rintro ⟨-, h'⟩; simp_all

/-! ## Para 4: objections -/

/-- Para 4.1: the second party objects to or cannot comply (fully or in time)
with the Request. -/
structure Objection where
  /-- The date the second party informs the first party. -/
  informedOn : Date
  /-- The time stated in the Request for the response. -/
  requestTime : Date
  /-- 4.1(2): reasons given. -/
  reasons : Bool
  /-- 4.1(2): where relevant, a date by which it expects to comply. -/
  expectedDateGiven : Bool
  /-- 4.2(2): the objection is disproportionate expense. -/
  disproportionateExpense : Bool
  /-- 4.2(2): the reply says so and explains briefly. -/
  explainsExpense : Bool
  deriving DecidableEq, Repr

/-- Paras 4.1–4.2: the second party informs the first promptly and in any
event within the time stated, with reasons. No application to the court is
needed (4.2(1)). -/
def Objection.proper (o : Objection) : Bool :=
  decide (o.informedOn.num ≤ o.requestTime.num) && o.reasons && o.expectedDateGiven
    && (!o.disproportionateExpense || o.explainsExpense)

/-! ## Para 5: applications for an order -/

/-- Paras 5.2–5.3: the application notice. -/
structure OrderApplication where
  /-- 5.2: sets out or attaches the order sought, specifying the matters. -/
  orderSought : Bool
  /-- 5.3(1): whether a para 1 Request was made. -/
  requestMade : Bool
  /-- 5.3(1): if not, why not. -/
  explainsNoRequest : Bool
  /-- 5.3(2): if so, the response, if any, is described. -/
  describesResponse : Bool
  deriving DecidableEq, Repr

def OrderApplication.complete (a : OrderApplication) : Bool :=
  a.orderSought && (if a.requestMade then a.describesResponse else a.explainsNoRequest)

/-- Para 5.5: the first party need not serve the application notice on the
second party, and the court may deal with it without a hearing, where no
response has been made, at least 14 days have passed since the Request was
served, and the time stated in it has expired.

Modelling choice: "at least 14 days have passed since the Request was
served" is computed as 14 clear days under r 2.8(2)–(3), which applies to a
period specified by a practice direction (r 2.8(1)(b)). The day of service
and the day of the application are both left out, so the first day for the
application is the 15th day after service. On the other reading the
application could be made on the 14th day after service. -/
def mayApplyWithoutService (cal : Calendar) (requestServed responseDate applied : Date)
    (responseMade : Bool) : Bool :=
  !responseMade && decide (atLeastDaysAfter cal 14 requestServed applied)
    && decide (responseDate.num < applied.num)

/-- Para 5.5(2): "at least 14 days have passed" is read with r 2.8, so there
must be at least 14 clear days between service and the application. -/
theorem without_service_iff (cal : Calendar) (s r a : Date) :
    mayApplyWithoutService cal s r a false = true ↔
      s.num + 15 ≤ a.num ∧ r.num < a.num := by
  simp only [mayApplyWithoutService, Bool.not_false, Bool.true_and, Bool.and_eq_true,
    decide_eq_true_eq, atLeastDaysAfter_long cal (by decide : 5 < 14)]

/-- A Request served on Monday 1 March 2027 asking for a response by
Wednesday 10 March: an application on Tuesday 16 March may be made without
service, one on Monday 15 March may not. Monday 15 March is the 14th day
after service, the day on which the two readings of para 5.5(2) differ. -/
example : mayApplyWithoutService Calendar.englandWales (ofYMD 2027 3 1) (ofYMD 2027 3 10)
    (ofYMD 2027 3 16) false = true ∧
    mayApplyWithoutService Calendar.englandWales (ofYMD 2027 3 1) (ofYMD 2027 3 10)
    (ofYMD 2027 3 15) false = false := by decide

/-- Para 5.6: otherwise the application notice is served on the second party
and all other parties. -/
def mustServeOnAll (cal : Calendar) (s r a : Date) (responseMade : Bool) : Bool :=
  !mayApplyWithoutService cal s r a responseMade

/-- Para 5.5: once the second party has responded, the application must be
served. -/
theorem response_needs_service (cal : Calendar) (s r a : Date) :
    mustServeOnAll cal s r a true = true := rfl

end PD18
end CPR
