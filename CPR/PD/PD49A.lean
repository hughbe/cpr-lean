import CPR.Part49.Main

/-!
# Practice Direction 49A: Applications under the Companies Acts and related legislation

Supplements CPR Part 49.

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part49/pd_part49a>,
page "Updated: Sunday, 1 October 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para  | Subject                                                        | Status |
|-------|----------------------------------------------------------------|--------|
| 1     | Definitions                                                    | formalised (`Enactment`) |
| 2     | Proceedings to which the PD applies                            | formalised (`Proceedings.inScope`) |
| 3     | The 1985 and 2006 Acts as applied to limited liability partnerships | formalised (`Proceedings.appliedToLLP`) |
| 4     | Title of documents; change of company name                     | formalised (`title`, `titleAfterNameChange`) |
| 5     | Part 7 or Part 8 claim form; where issued; notification        | formalised |
| 6     | References to sections of the 2006 Act                         | structural |
| 7     | The company to be a defendant or respondent                    | formalised |
| 8–10  | Notification: ss 169(5), 244, 295 and 317                      | formalised (`personToNotify`) |
| 11    | s 370: Part 7 claim form                                       | formalised (`mustUsePart7`) |
| 12–14 | Notification: ss 456(1), 511(6), 514(7), 515(7), 518(9), 527(5) | formalised (`personToNotify`) |
| 15    | Compromises and arrangements under Parts 26 and 27              | formalised |
| 16–17 | ss 955 and 968(6): Part 7 claim form                           | formalised (`mustUsePart7`) |
| 18    | s 1132: no notice to the person against whom the order is sought | formalised |
| 19–25 | Omitted on the page                                            | omitted (no text) |
| 26    | Applications under s 59 of the Criminal Justice and Police Act 2001 | formalised |
| 27    | Reduction of capital: shares issued otherwise than for cash    | formalised |
| 28    | Parties responsible for service                                | structural |
| 29    | Transitional provision for claims started before 1 October 2007 | formalised |

Counts: 15 formalised, 0 partial, 2 structural, 1 omitted.

## Source check

The rules the practice direction cites (Parts 7, 8 and 19, PD 19C) are
current on legislation.gov.uk to 14 December 2026. The "Insolvency and
Companies List of the Business and Property Division" in para 5(2)(a) uses
the Division's name as defined in r 57A.1 (S.I. 2026/817, from 1 October
2026). Points in the text:

* [QA pd49a-para4-1] Para 4(1) refers to proceedings under "Part VII FSA",
  a term that para 1 does not define; the defined term is "Part VII FSMA".
  The list of relevant laws in para 4(1) also has no "or" before its last
  item, left over from the omission of the items that followed it.
* [QA pd49a-para2-bracket] The note at the end of para 2 opens a bracket
  before "Part 19" that is never closed.
* [QA pd49a-footnotes] The footnotes list six notes. Notes 4 (OJ L294,
  10.11.2001) and 6 (S.I. 2007/2974) are cited nowhere in the text; the
  definitions that cited them were removed with paras 2(d) and 2(f).
* [QA pd49a-para18] Para 18 numbers its two sub-paragraphs "(a)" and "(b)";
  paras 4, 5, 7 to 10, 12 to 15 and 26 number theirs "(1)", "(2)".
* [QA pd49a-para14-1] Para 14(1) has no full stop.
* [QA pd49a-para5-2-b] Para 5(2)(b) says a claim form issued in a County
  Court hearing centre is "issued out of a county court office". Since
  22 April 2014 there is a single County Court (`IssuingCourt.office`).
* [QA pd49a-para1-punctuation] The last definition in para 1 ends with a
  semicolon, and para 2(e), the last item of its list that is not omitted,
  has no punctuation.

Time: the only period in the practice direction is "as soon as reasonably
practicable" (para 5(3)), which has no fixed length.
-/

namespace CPR
namespace PD49A

open Date

/-- The practice direction in the Part 49 list (r 49.1). -/
def pd : Part49.SpecialistPD := .pd49A

/-! ## Para 1: definitions -/

/-- Para 1: the enactments the practice direction defines, and the relevant
laws for the title of documents in para 4(1). -/
inductive Enactment
  /-- "the 1985 Act": the Companies Act 1985. -/
  | ca1985
  /-- "the 2006 Act": the Companies Act 2006. -/
  | ca2006
  /-- "the CJPA": the Criminal Justice and Police Act 2001. -/
  | cjpa2001
  /-- "Part VII FSMA": Part VII of the Financial Services and Markets Act
  2000. -/
  | fsmaPartVII
  deriving DecidableEq, Repr

/-- Para 4(1): "[the relevant law]" in the title of documents. There is no
relevant law for proceedings under s 59 of the CJPA, which para 4(1) does not
mention.

[QA pd49a-para4-1] Para 4(1) names proceedings under "Part VII FSA", a term
the practice direction does not define. It is read as "Part VII FSMA", which
is the only reading that gives the third relevant law a subject. -/
def Enactment.relevantLaw : Enactment → Option String
  | .ca1985 => some "the Companies Act 1985"
  | .ca2006 => some "the Companies Act 2006"
  | .fsmaPartVII => some "Part VII of the Financial Services and Markets Act 2000"
  | .cjpa2001 => none

/-! ## Paras 2 and 3: scope -/

/-- Para 2(b): the parts of the 2006 Act excluded from the practice
direction. -/
inductive ExcludedPart2006
  /-- Chapter 1 of Part 11 (derivative claims), governed by Part 19 and
  PD 19C. -/
  | derivativeClaims
  /-- Part 30 (protection of members against unfair prejudice). -/
  | unfairPrejudice
  deriving DecidableEq, Repr

/-- Proceedings, described by the enactment under which they are brought. -/
structure Proceedings where
  enactment : Enactment
  /-- For the CJPA: the proceedings are under s 59 (para 2(c)). -/
  underCJPASection59 : Bool
  /-- For the 2006 Act: the proceedings are under an excluded part. -/
  excludedPart : Option ExcludedPart2006
  /-- Para 3: the 1985 or 2006 Act is applied to a limited liability
  partnership by regulations under the Limited Liability Partnerships Act
  2000. -/
  appliedToLLP : Bool
  deriving DecidableEq, Repr

/-- Paras 2 and 3: the practice direction applies. Para 3 extends it to the
1985 and 2006 Acts as applied to limited liability partnerships, so the
`appliedToLLP` flag does not take proceedings outside it. -/
def Proceedings.inScope (p : Proceedings) : Bool :=
  match p.enactment with
  | .ca1985 => true
  | .ca2006 => p.excludedPart.isNone
  | .cjpa2001 => p.underCJPASection59
  | .fsmaPartVII => true

/-- A derivative claim under Chapter 1 of Part 11 of the 2006 Act is outside
the practice direction (para 2(b)); Part 19 and PD 19C govern it. -/
theorem derivative_claim_outside (llp : Bool) :
    Proceedings.inScope ⟨.ca2006, false, some .derivativeClaims, llp⟩ = false := rfl

/-- An application under the 2006 Act as applied to a limited liability
partnership is within the practice direction (para 3). -/
theorem llp_within : Proceedings.inScope ⟨.ca2006, false, none, true⟩ = true := rfl

/-! ## Para 4: title of documents -/

/-- Para 4(1): the title of the claim form and of every document in the
proceedings, for a company named `company` and a relevant law `law`. -/
def title (company law : String) : String :=
  "In the matter of " ++ company ++ " and in the matter of " ++ law

/-- Para 4(2): where the company changes its name in the course of the
proceedings, the new name replaces the old and the old name is added in
brackets at the end of the title. -/
def titleAfterNameChange (newName oldName law : String) : String :=
  title newName law ++ " (" ++ oldName ++ ")"

example : title "Acme Ltd" "the Companies Act 2006"
    = "In the matter of Acme Ltd and in the matter of the Companies Act 2006" := rfl

example : titleAfterNameChange "Beta Ltd" "Acme Ltd" "the Companies Act 2006"
    = "In the matter of Beta Ltd and in the matter of the Companies Act 2006 (Acme Ltd)" := rfl

/-! ## Para 5: starting proceedings and notification -/

/-- Para 5(1): the claim form used. -/
inductive ClaimFormKind
  | part7
  | part8
  deriving DecidableEq, Repr

/-- Para 5(2): where the claim form is issued. -/
inductive IssuingCourt
  /-- High Court: the claim form is issued in an Insolvency and Companies List
  of the Business and Property Division (para 5(2)(a)). -/
  | highCourt
  /-- A County Court hearing centre: issued out of a county court office
  (para 5(2)(b)). [QA pd49a-para5-2-b] The words are "a county court
  office", in lower case. -/
  | countyCourt
  deriving DecidableEq, Repr

/-- Para 5(2): the office out of which the claim form is issued. -/
def IssuingCourt.office : IssuingCourt → String
  | .highCourt => "an Insolvency and Companies List of the Business and Property Division"
  | .countyCourt => "a county court office"

/-- Para 5(3): how notice of an application is given, where the practice
direction requires a party to notify another person. -/
structure Notification where
  /-- A copy of the claim form was sent to the person. -/
  copyOfClaimFormSent : Bool
  /-- It was sent as soon as reasonably practicable after issue. -/
  asSoonAsReasonablyPracticable : Bool
  /-- The court ordered otherwise. -/
  courtOrderedOtherwise : Bool
  deriving DecidableEq, Repr

/-- Para 5(3): the notification requirement is met. -/
def Notification.given (n : Notification) : Bool :=
  n.courtOrderedOtherwise || (n.copyOfClaimFormSent && n.asSoonAsReasonablyPracticable)

/-! ## Para 7: the company as a party -/

/-- Para 7: the facts deciding whether the company must be a party. -/
structure CompanyParty where
  /-- The company is the claimant. -/
  companyIsClaimant : Bool
  /-- Para 7(1)(a), (2)(a): another enactment, the CPR or a practice direction
  makes different provision. -/
  otherProvision : Bool
  /-- Para 7(1)(b), (2)(b): the court orders otherwise. -/
  courtOrdersOtherwise : Bool
  deriving DecidableEq, Repr

/-- Para 7(1): the company must be made a defendant to the claim. -/
def CompanyParty.mustBeDefendant (c : CompanyParty) : Bool :=
  !c.companyIsClaimant && !c.otherProvision && !c.courtOrdersOtherwise

/-- Para 7(2): the company must be made a respondent to an application in
proceedings to which it is, or must be, a defendant. -/
def CompanyParty.mustBeRespondent (c : CompanyParty) (companyIsOrMustBeDefendant : Bool) :
    Bool :=
  companyIsOrMustBeDefendant && !c.otherProvision && !c.courtOrdersOtherwise

/-- A company that is the claimant is never required to be a defendant. -/
theorem claimant_not_defendant (c : CompanyParty) (h : c.companyIsClaimant = true) :
    c.mustBeDefendant = false := by
  simp [CompanyParty.mustBeDefendant, h]

/-! ## Paras 8–14, 16–18: particular applications under the 2006 Act -/

/-- The applications under the 2006 Act for which Section II makes special
provision (para 6: section numbers are of the 2006 Act). -/
inductive Application2006
  /-- Para 8: s 169(5) (director's right to protest against removal). -/
  | s169_5
  /-- Para 9: s 244 (disclosure of protected information). -/
  | s244
  /-- Para 10: s 295 or s 317 (application not to circulate members'
  statement). -/
  | s295or317
  /-- Para 11: s 370 (unauthorised donations: shareholder action). -/
  | s370
  /-- Para 12: s 456(1) (defective accounts or directors' report). -/
  | s456_1
  /-- Para 13: s 511(6), 514(7), 515(7) or 518(9) (auditor's statements). -/
  | auditorStatement
  /-- Para 14: s 527(5) (website publication of audit concerns). -/
  | s527_5
  /-- Para 15: Parts 26 and 27 (compromise or arrangement). -/
  | compromise
  /-- Para 16: s 955 (takeovers: enforcement by the court). -/
  | s955
  /-- Para 17: s 968(6) (takeovers: compensation). -/
  | s968_6
  /-- Para 18: s 1132 (production and inspection of documents). -/
  | s1132
  deriving DecidableEq, Repr

/-- Paras 8(2), 9(2), 10(2), 12(2), 13(2) and 14(2): the person the claimant
must notify of the application under para 5(3). Para 14(2) applies "unless the
court orders otherwise"; that is the general qualification in para 5(3) as
well. -/
def personToNotify : Application2006 → Option String
  | .s169_5 => some "the director concerned"
  | .s244 => some "the director concerned"
  | .s295or317 => some "each member who requested circulation of the statement"
  | .s456_1 => some "any former director who was a director when the accounts or report were approved"
  | .auditorStatement => some "the auditor"
  | .s527_5 => some "each member who requested a statement to be placed on the website"
  | _ => none

/-- Paras 11, 16 and 17: proceedings that must be started by a Part 7 claim
form. For every other application para 5(1) allows a Part 7 or Part 8 claim
form, as appropriate. -/
def mustUsePart7 : Application2006 → Bool
  | .s370 | .s955 | .s968_6 => true
  | _ => false

/-- Para 5(1) with paras 11, 16 and 17: the claim form is permitted. -/
def claimFormPermitted (a : Application2006) (k : ClaimFormKind) : Bool :=
  !mustUsePart7 a || k == .part7

/-- Para 18(b): an application under s 1132 needs no notice to the person
against whom the order is sought.

Modelling choice: the function returns `true` for every other application.
The practice direction does not itself say that notice is needed in those
cases. Paras 8 to 10 and 12 to 14 require named persons to be notified
(`personToNotify`), and the rules on service apply to the rest. -/
def noticeToRespondentNeeded : Application2006 → Bool
  | .s1132 => false
  | _ => true

/-- Takeover compensation under s 968(6) cannot be claimed by a Part 8 claim
form. -/
theorem s968_not_part8 : claimFormPermitted .s968_6 .part8 = false := rfl

/-- An auditor-statement application may be started by either claim form. -/
example : claimFormPermitted .auditorStatement .part8 = true := rfl

/-! ## Para 15: compromises and arrangements -/

/-- Para 15(2): who makes the application to sanction. -/
inductive CompromiseApplicant
  | company
  | liquidator
  | administrator
  | other
  deriving DecidableEq, Repr

/-- Para 15(2): no defendant is needed unless the court orders, where the
application is made by the company, its liquidator or its administrator. -/
def defendantNeeded (a : CompromiseApplicant) (courtOrders : Bool) : Bool :=
  match a with
  | .other => true
  | _ => courtOrders

/-- Paras 15(3)–(4): what the claim form and evidence must contain. -/
structure CompromiseClaim where
  /-- 15(3)(a): written evidence of statutory information about the company. -/
  statutoryInformation : Bool
  /-- 15(3)(b): written evidence of the terms of the proposed compromise or
  arrangement. -/
  terms : Bool
  /-- 15(4)(a): the claim form seeks directions for convening the meeting or
  meetings. -/
  seeksMeetingDirections : Bool
  /-- 15(4)(b): it seeks sanction if approved, and a direction for a further
  hearing. -/
  seeksSanctionAndFurtherHearing : Bool
  /-- 15(4)(c): it seeks a direction that the claimant file the chairman's
  report of each meeting. -/
  seeksChairmansReport : Bool
  deriving DecidableEq, Repr

def CompromiseClaim.complete (c : CompromiseClaim) : Bool :=
  c.statutoryInformation && c.terms && c.seeksMeetingDirections
    && c.seeksSanctionAndFurtherHearing && c.seeksChairmansReport

/-! ## Para 26: applications under s 59 of the CJPA -/

/-- Para 26(2): the seizure power by reference to which the property was
seized. -/
inductive SeizurePower
  /-- s 448(3) of the 1985 Act, including additional powers under s 50 of
  the CJPA exercisable by reference to it. -/
  | ca1985s448_3
  /-- Any other power. -/
  | other
  deriving DecidableEq, Repr

/-- Para 26(4)–(5): the claimant's position. -/
inductive CJPAClaimant
  /-- Para 26(4): the claimant has a relevant interest in the property. -/
  | hasRelevantInterest
  /-- Para 26(5): the claimant is in possession of the property. -/
  | inPossession
  deriving DecidableEq, Repr

/-- Para 26(4)–(5): who are to be the defendants. -/
def cjpaDefendants : CJPAClaimant → List String
  | .hasRelevantInterest =>
      ["the person in possession of the property",
       "any other person who appears to have a relevant interest in the property"]
  | .inPossession =>
      ["the person from whom the property was seized",
       "any other person who appears to have a relevant interest in the property"]

/-- Para 26(3): the evidence in support. -/
structure CJPAEvidence where
  /-- 26(3)(a): the claimant has a relevant interest in the property. -/
  relevantInterest : Bool
  /-- The application is under s 59(2). -/
  underS59_2 : Bool
  /-- 26(3)(b): one or more of the s 59(3) grounds is satisfied. -/
  s59_3Ground : Bool
  deriving DecidableEq, Repr

def CJPAEvidence.complete (e : CJPAEvidence) : Bool :=
  e.relevantInterest && (!e.underS59_2 || e.s59_3Ground)

/-- Para 26(2): the paragraph applies only to property seized under s 448(3)
of the 1985 Act. -/
def para26Applies : SeizurePower → Bool
  | .ca1985s448_3 => true
  | .other => false

/-- Para 26(6)–(7): the service and notification duties on an application
for the return of seized property. -/
structure ReturnApplication where
  /-- 26(6): claim form and evidence served on the person named in the s 52
  notice. -/
  servedOnS52Person : Bool
  /-- 26(7): the claimant knows who seized the property. -/
  knowsSeizer : Bool
  /-- 26(7): the claimant notified that person. -/
  notifiedSeizer : Bool
  deriving DecidableEq, Repr

def ReturnApplication.complies (r : ReturnApplication) : Bool :=
  r.servedOnS52Person && (!r.knowsSeizer || r.notifiedSeizer)

/-! ## Para 27: reduction of capital -/

/-- Para 27(a): from 1 January 1901 it is enough to state how far the shares
are paid up. -/
def statementSufficientFrom : Date := ofYMD 1901 1 1

/-- Para 27(b): the period in which the application must also show
compliance with s 25 of the Companies Act 1867. -/
def section25From : Date := ofYMD 1867 9 1
def section25To : Date := ofYMD 1900 12 31

/-- Para 27: what the application must show for shares issued otherwise than
for cash on `issued`. -/
inductive CapitalStatement
  /-- The extent to which the shares are, or are treated as, paid up. -/
  | paidUpOnly
  /-- That and compliance with the filing requirement in s 25 of the
  Companies Act 1867. -/
  | paidUpAndSection25
  /-- Para 27 makes no provision. -/
  | noProvision
  deriving DecidableEq, Repr

/-- Para 27: the statement required for shares issued on `issued`.

Modelling choice: para 27(b) says the application "must also show"
compliance with s 25; "also" is read as adding to the para 27(a) statement.
Para 27 says nothing about shares issued before 1 September 1867. -/
def capitalStatement (issued : Date) : CapitalStatement :=
  if statementSufficientFrom ≤ issued then .paidUpOnly
  else if section25From ≤ issued then .paidUpAndSection25
  else .noProvision

/-- The two periods in para 27 meet: 31 December 1900 is the day before
1 January 1901. -/
example : section25To.succ = statementSufficientFrom := by decide

example : capitalStatement (ofYMD 1900 12 31) = .paidUpAndSection25 := by decide
example : capitalStatement (ofYMD 1901 1 1) = .paidUpOnly := by decide
example : capitalStatement (ofYMD 1867 8 31) = .noProvision := by decide

/-! ## Para 29: transitional provision -/

/-- Para 29: the date before which a claim or application may continue under
the practice direction in force on 30 September 2007. -/
def transitionalCutOff : Date := ofYMD 2007 10 1

/-- Para 29: a claim started on `started` may continue under the former
practice direction. -/
def mayContinueUnderOldPD (started : Date) : Bool := decide (started < transitionalCutOff)

example : mayContinueUnderOldPD (ofYMD 2007 9 30) = true := by decide
example : mayContinueUnderOldPD (ofYMD 2007 10 1) = false := by decide

end PD49A
end CPR
