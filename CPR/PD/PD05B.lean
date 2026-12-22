import CPR.Part05.Main
import CPR.Part06.Service
import CPR.Part02.Time
import CPR.PD.PD02A

/-!
# Practice Direction 5B: Communication and filing of documents by e-mail

Supplements CPR r 5.5.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part05/pd_part05b>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| 1.1–1.3 | Scope and definitions; exclusions (Rolls Building, Money Claim Online) | formalised |
| 2.1     | A party may e-mail the court and attach specified documents   | formalised |
| 2.2     | High Court: no fee-bearing documents; size limit              | formalised |
| 2.3     | County Court: fees, 25 sheets, one e-mail per step, 10 MB      | formalised |
| 2.4     | When the court may refuse an e-mailed document                | formalised |
| 3.1–3.6 | Technical specifications                                       | formalised |
| 4.1     | No hard copy as well                                           | formalised |
| 4.2     | E-mails received from 4 pm: deemed received the next open day  | formalised |
| 4.3–4.5 | Responsibility for time limits; replies; urgent matters       | structural |
| 5.1–5.2 | Statements of truth                                            | formalised |
| 6       | E-mail addresses of bodies                                     | structural |

Counts: 9 formalised, 0 partial, 2 structural, 0 omitted.

## Source check

PD 5B is made under r 5.5, which lets a practice direction provide for
documents to be filed or sent by electronic means (`Part05.ElectronicFilingPD`).
It refers to Practice Direction 7C (Money Claim Online), which is the
number of the Money Claim Online practice direction on justice.gov.uk.

* [QA pd05b-quotes] Para 1.1 ends `by e-mail.”.` and para 2.4(c) ends
  `(d).”`. Each has a closing quotation mark with no opening mark, left
  from the amending text.
-/

namespace CPR
namespace PD05B

open Date Calendar Part02 Part06

/-! ## Para 1: scope -/

/-- Where the proceedings are. -/
inductive Venue
  /-- The Business and Property Division at the Rolls Building (para 1.2(a)). -/
  | rollsBuilding
  /-- The High Court elsewhere. -/
  | highCourt
  /-- The County Court. -/
  | countyCourt
  deriving DecidableEq, Repr

/-- Para 1.2: PD 5B does not apply in the Business and
Property Division at the Rolls Building, and applies to a Money Claim Online
claim (PD 7C) only once it has been sent to a County Court hearing centre. -/
def applies (v : Venue) (mcolClaim sentToHearingCentre : Bool) : Bool :=
  v != .rollsBuilding && (!mcolClaim || sentToHearingCentre)

theorem not_rolls_building (m s : Bool) : applies .rollsBuilding m s = false := rfl

/-! ## Paras 2–3: what may be e-mailed -/

/-- An e-mail to a court and its attachments. -/
structure Email where
  venue : Venue
  /-- Para 2.1, 1.3(a): every attachment is a specified document. -/
  specifiedDocuments : Bool
  /-- A fee is payable for filing a document in the e-mail. -/
  feePayable : Bool
  /-- Para 2.3(a)(i): a Fee Account number given and the court authorised to
  charge it. -/
  feeAccount : Bool
  /-- Para 2.3(a)(ii): a card payment method and a contact number given. -/
  cardDetails : Bool
  /-- Para 2.4(b)(ii): the court has been able to charge or take the fee. -/
  feeTaken : Bool
  /-- Pages, printed on one side, of each document: the e-mail, each
  attachment and each copy for service (para 2.3(b)). -/
  pages : List Nat
  /-- Para 2.3(c): the number of e-mails sent to take this step. -/
  emailsForStep : Nat
  /-- Para 2.2(b), 2.3(d): total size in tenths of a megabyte. -/
  sizeTenthsMB : Nat
  /-- Para 2.2(b): the maximum the High Court office has said it accepts, in
  tenths of a megabyte. -/
  officeLimitTenthsMB : Nat
  deriving DecidableEq, Repr

/-- Para 2.3(b): the number of sheets when each document is printed on both
sides of A4.

Modelling choice: each document starts on a new sheet, so a document of `p`
pages takes `(p + 1) / 2` sheets. -/
def sheets (pages : List Nat) : Nat := (pages.map fun p => (p + 1) / 2).sum

/-- Para 2.3(b): 25 sheets. -/
def maxSheets : Nat := 25

/-- Para 2.3(d): 10.0 megabytes, in tenths of a megabyte. -/
def countyMaxTenthsMB : Nat := 100

/-- Para 2.2: High Court requirements. -/
def Email.para2_2 (e : Email) : Bool :=
  !e.feePayable && decide (e.sizeTenthsMB ≤ e.officeLimitTenthsMB)

/-- Para 2.3(a): the fee requirement. -/
def Email.para2_3a (e : Email) : Bool := !e.feePayable || e.feeAccount || e.cardDetails

/-- Para 2.3(b)–(d): the limits on sheets, on the number of e-mails and on
size. -/
def Email.para2_3bcd (e : Email) : Bool :=
  decide (sheets e.pages ≤ maxSheets) && decide (e.emailsForStep ≤ 1)
    && decide (e.sizeTenthsMB ≤ countyMaxTenthsMB)

/-- Para 2.4: the court may refuse to accept the e-mailed document.
[QA pd05b-quotes] Para 2.4(c) ends with a closing quotation mark that has
no opening mark.

Modelling choice: para 2.4(a)–(c) does not list a document that is not a
specified document. Para 2.1 permits a party to attach or include only
specified documents, and the model treats any other document as one the
court may refuse. -/
def Email.mayRefuse (e : Email) : Bool :=
  !e.specifiedDocuments ||
  match e.venue with
  | .countyCourt => (e.feePayable && (!e.para2_3a || !e.feeTaken)) || !e.para2_3bcd
  | _ => !e.para2_2

/-- A County Court e-mail of one page, with nothing payable, one attachment
of 48 pages and a total size of 9.9 MB takes 25 sheets and is acceptable. -/
def sample : Email :=
  { venue := .countyCourt, specifiedDocuments := true, feePayable := false, feeAccount := false,
    cardDetails := false, feeTaken := false, pages := [1, 48], emailsForStep := 1,
    sizeTenthsMB := 99, officeLimitTenthsMB := 0 }

example : sample.mayRefuse = false := by decide
/-- One more page in the attachment takes it to 26 sheets. -/
example : ({ sample with pages := [1, 49] } : Email).mayRefuse = true := by decide
/-- Sending the step in two e-mails allows refusal (para 2.3(c)). -/
example : ({ sample with emailsForStep := 2 } : Email).mayRefuse = true := by decide
/-- A fee-bearing application with a Fee Account number that the court
charges is acceptable; one the court could not charge may be refused
(para 2.4(b)(ii)). -/
example : ({ sample with feePayable := true, feeAccount := true, feeTaken := true } : Email).mayRefuse
    = false := by decide
example : ({ sample with feePayable := true, feeAccount := true } : Email).mayRefuse = true := by
  decide

/-- Para 2.2(a): in the High Court a fee-bearing document may always be
refused if e-mailed. -/
theorem high_court_fee_refused (e : Email) (hv : e.venue = .highCourt) (hf : e.feePayable = true) :
    e.mayRefuse = true := by
  simp [Email.mayRefuse, hv, Email.para2_2, hf]

/-- Para 3.1: contents and format of the e-mail; paras 3.3–3.4: forms and
their attachments go as attachments; para 3.6: the subject line. -/
structure Technical where
  /-- 3.1(a) name and telephone number of the sender and a contact address. -/
  senderDetails : Bool
  /-- 3.1(b) plain text or rich text, not HTML. -/
  notHtml : Bool
  /-- 3.3 completed prescribed forms sent as attachments. -/
  formsAttached : Bool
  /-- 3.4 documents required by a form attached to the same e-mail. -/
  formDocumentsAttached : Bool
  /-- 3.5 attachments in a format listed in the e-mail guidance. -/
  supportedFormat : Bool
  /-- Proceedings have been started (3.6 applies). -/
  proceedingsStarted : Bool
  /-- 3.6(a)–(c) case number, parties' names, hearing date and time in the
  subject line. -/
  subjectLine : Bool
  deriving DecidableEq, Repr

def Technical.complies (t : Technical) : Bool :=
  t.senderDetails && t.notHtml && t.formsAttached && t.formDocumentsAttached && t.supportedFormat
    && (!t.proceedingsStarted || t.subjectLine)

/-- Para 4.1: a party who e-mails the court must not also send a hard copy. -/
def hardCopyAllowed (emailed : Bool) : Bool := !emailed

/-! ## Para 4.2: time of receipt -/

/-- 4 pm and 11.59 pm, in minutes after midnight. -/
def fourPm : Nat := 16 * 60
def elevenFiftyNine : Nat := 23 * 60 + 59

/-- Para 4.2: the date of receipt of an e-mail recorded as received at
`i`. An e-mail received at or after 4 pm and at or before 11.59 pm is deemed
received on the next day the court office is open; the date of issue of any
application is not before that day, and any attachment is filed on it.

Modelling choice: para 4.2 says nothing of an e-mail received before 4 pm on
a day the office is closed; its date of receipt is the day it arrives. -/
def receivedOn (isOpen : Date → Bool) (i : Instant) : Option Date :=
  if fourPm ≤ i.minute ∧ i.minute ≤ elevenFiftyNine then findAfter isOpen i.date 0 defaultFuel
  else some i.date

abbrev ew := Calendar.englandWales
abbrev ymd := Date.ofYMD

/-- The days on which a County Court office is open under PD 2A para 3.2
and its Annex, with no further closure directed by the Lord Chancellor. -/
abbrev officeOpen : Date → Bool := PD02A.countyCourtOfficeOpen ew PD02A.noDirections

/-- An e-mail at 3.59 pm on Wednesday 23 December 2026 is received that day.
One at 4 pm is deemed received on the next day the court office is open.
Under PD 2A para 3.2 the offices are closed on Thursday 24 December 2026
(the further day of the Annex), Christmas Day, the weekend and Monday
28 December (bank holiday), so that day is Tuesday 29 December. One at
4.15 pm on Thursday 24 December is also deemed received on Tuesday
29 December. -/
example : receivedOn officeOpen (Instant.at (ymd 2026 12 23) 15 59) = some (ymd 2026 12 23) := by
  decide
example : receivedOn officeOpen (Instant.at (ymd 2026 12 23) 16 0) = some (ymd 2026 12 29) := by
  decide
example : receivedOn officeOpen (Instant.at (ymd 2026 12 24) 16 15) = some (ymd 2026 12 29) := by
  decide

/-- Para 4.2 refers to "the next day the court office is open", which is not
always the next business day (r 6.2(b)): Thursday 24 December 2026 is a
business day on which the offices are closed, so counting business days
would give 24 December for the e-mail sent at 4 pm on 23 December. -/
example : receivedOn ew.isBusinessDay (Instant.at (ymd 2026 12 23) 16 0) = some (ymd 2026 12 24) := by
  decide

/-- An e-mail received from 4 pm is never filed on the day it arrives. -/
theorem after_four_later (isOpen : Date → Bool) (i : Instant) (d : Date)
    (h4 : fourPm ≤ i.minute) (hm : i.minute ≤ elevenFiftyNine) (h : receivedOn isOpen i = some d) :
    i.date.num < d.num := by
  simp only [receivedOn, h4, hm, and_self, ite_true] at h
  have := Part06.findAfter_ge isOpen defaultFuel 0 i.date d h; omega

/-- Para 4.3: the sender remains responsible for meeting time limits. With a
deadline on day `due`, an e-mail at `i` is in time only if its deemed date
of receipt is not after `due`. -/
abbrev emailInTime (isOpen : Date → Bool) (due : Date) (i : Instant) : Prop :=
  ∃ d, receivedOn isOpen i = some d ∧ d.num ≤ due.num

/-- So an e-mail at 4.30 pm on the last day is late. -/
example : ¬ emailInTime ew.isBusinessDay (ymd 2027 3 9) (Instant.at (ymd 2027 3 9) 16 30) := by
  decide

/-! ## Para 5: statements of truth -/

/-- Para 5.1: the version of a document containing a statement of truth
filed by e-mail. The party keeps the signed original (5.1), and the court
may require it (5.2). -/
inductive SignatureForm
  /-- (a) the signatory's name typed under the statement. -/
  | typedName
  /-- (b) a facsimile of the signature applied electronically. -/
  | electronicFacsimile
  /-- Neither. -/
  | none
  deriving DecidableEq, Repr

def SignatureForm.acceptable : SignatureForm → Bool
  | .none => false
  | _ => true

/-- An electronically applied signature is a signature "printed by computer"
for r 5.3. -/
example : Part05.SignatureMethod.satisfiesRequirement .computerPrinted = true ∧
    SignatureForm.electronicFacsimile.acceptable = true := by decide

end PD05B
end CPR
