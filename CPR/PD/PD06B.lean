import CPR.Part06.OutOfJurisdiction

/-!
# Practice Direction 6B: Service out of the jurisdiction

Supplements Section IV of CPR Part 6 (rr 6.30–6.47).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part06/pd_part06b>,
page "Updated: Thursday, 8 June 2023", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para    | Subject                                                       | Status |
|---------|---------------------------------------------------------------|--------|
| 1.1     | Scope                                                         | structural |
| 2.1     | Form N510 with the r 6.34 notice                              | formalised |
| 3.1     | Grounds for permission under r 6.36 (the "gateways")          | partial (each gateway named; (4A), (6), (8), (9), (15B)–(15C) and (16A) given their conditions; the conditions of the other gateways not modelled) |
| 4.1     | Documents to be filed under r 6.43(2)(c)                      | formalised |
| 4.2     | Legalisation; letters of request                              | structural |
| 5.1     | Commonwealth States requiring service through judicial authorities | formalised (linked to r 6.42(3)) |
| 5.2     | British overseas territories                                  | formalised |
| 6.1–6.5 | Periods for responding to a claim form                        | formalised (linked to rr 6.35, 6.37(5)) |
| 6.6     | Statements of the period in the response forms                | formalised |
| 7.1     | Period for responding to an application notice                | formalised |
| 7.2     | Foreign Process Section                                       | structural |
| Table   | Number of days for each place or country (249 entries)       | formalised (`table`) |

Counts: 8 formalised, 1 partial, 3 structural, 0 omitted.

## Source check

The rules cited (rr 6.32, 6.33, 6.34, 6.35(5), 6.36, 6.37(5), 6.40, 6.42,
6.43(2)(c), 6.45, 7.8, 46.2) are current on legislation.gov.uk to 14 December 2026, and
the references to them are correct. Para 5.1 is the provision "otherwise"
that r 6.42(3) allows. Points in the text:

* [QA pd06b-para3-1-15c] Para 3.1(15C)(b) covers unlawfully causing or
  assisting in "a breach of fiduciary duty falling within paragraph
  (15A)(a) above". Para (15A)(a) concerns a breach of trust; the breach of
  fiduciary duty committed within the jurisdiction is para (15B)(a). The
  model reads (15B)(a) (`Fiduciary.para15C`); `para15C_readings_differ`
  shows the difference.
* [QA pd06b-para3-1-4a] In para 3.1(4A) the closing words "and a further
  claim is made against the same defendant which arises out of the same or
  closely connected facts" are printed as part of sub-paragraph (c), after
  "(19) to (23)," with no space. They state the further claim that the
  gateway is about, so they belong to (a), (b) and (c) alike
  (`FurtherClaim.holds`; `further_readings_differ`).
* [QA pd06b-para3-1-punctuation] Para 3.1(6)(b) ends "within the
  jurisdiction or", with no semicolon; (15C)(a) reads "falls within one of
  paragraph (15B)(b) or (c) above;" and has no "or" before (b); (19)(b)
  reads "section 153, 154,175 or 176A"; and (25)(b) has no full stop.
* [QA pd06b-para3-1-slips] Para 3.1(12E) reads "committed or likely to be
  within the jurisdiction", which omits "committed" after "likely to be";
  (20) has a sub-paragraph (a) and no (b); in (21) an "or" stands after
  (a) as well as after (c); and (23)(b) ends with a closing quotation mark
  that has no opening one.
* [QA pd06b-para5-2] Para 5.2 says the list of British overseas territories
  is in Schedule 6 to the British Nationality Act 1981, but three of its
  names differ from the Schedule: "St. Helena and Dependencies" (the
  Schedule has read "St Helena, Ascension and Tristan da Cunha" since
  14 November 2009, S.I. 2009/2744), "Pitcairn, Henderson, Ducie and Oeno"
  (the Schedule adds "Islands") and "British Virgin Islands" (the Schedule
  has "Virgin Islands").
* [QA pd06b-table-timor] The Table gives 25 days for "East Timor" and
  31 days for "Portuguese Timor". They are the same territory
  (Timor-Leste), so the Table gives two periods for one place.
* [QA pd06b-table-names] The Table has no entry for South Sudan
  (independent since 9 July 2011), and neither r 6.35 nor PD 6B gives a
  period for a place that is not listed. It uses names no longer in use
  ("Swaziland", "Macedonia", "Burma", "Western Samoa", "Zaire" next to
  "Congo (Democratic Republic)", "Antilles (Netherlands)", dissolved in 2010,
  "Falkland Islands and Dependencies").
* [QA pd06b-table-caroline] The Table gives 31 days for "Caroline Islands"
  and 23 days each for "Micronesia" and "Palau". The Caroline Islands are
  divided between the Federated States of Micronesia and Palau, so a place
  in the islands has two periods.
-/

namespace CPR
namespace PD06B

open Date Calendar Part02 Part06

/-! ## Para 2.1: form N510 -/

/-- Para 2.1: where r 6.34 applies, the claimant must file practice form
N510 (the notice of the grounds for service without permission) when filing
the claim form. -/
def noticeComplies (n : GroundsNotice) (onFormN510 : Bool) : Bool :=
  n.filedWithClaimForm && onFormN510 && n.copyServedWithClaimForm

/-- A notice that meets para 2.1 also meets r 6.34(1). -/
theorem noticeComplies_rule (n : GroundsNotice) (f : Bool) (h : noticeComplies n f = true) :
    n.complied = true := by
  simp only [noticeComplies, Bool.and_eq_true] at h
  simp [GroundsNotice.complied, mayServeNow634, h.1.1, h.2]

/-! ## Para 3.1: grounds for permission under r 6.36 -/

/-- Para 3.1: the grounds ("gateways") on which permission to serve out of
the jurisdiction may be given under r 6.36.
[QA pd06b-para3-1-punctuation] Sub-paragraphs (6)(b), (15C)(a), (19)(b) and
(25)(b) have slips of punctuation or wording. -/
inductive Gateway
  /-- (1) remedy against a person domiciled within the jurisdiction (ss 41–42
  Civil Jurisdiction and Judgments Act 1982). -/
  | p1
  /-- (1A) dispute arising out of the operations of a branch, agency or other
  establishment within the jurisdiction, which cannot itself be served. -/
  | p1A
  /-- (2) injunction ordering the defendant to do or refrain from an act
  within the jurisdiction. -/
  | p2
  /-- (3) necessary or proper party to a claim against an anchor defendant. -/
  | p3
  /-- (4) additional claim under Part 20 against a necessary or proper party. -/
  | p4
  /-- (4A) further claim against a defendant already served or within
  certain gateways, arising out of the same or closely connected facts. -/
  | p4A
  /-- (5) interim remedy under s 25(1) of the 1982 Act. -/
  | p5
  /-- (6) contract made in the jurisdiction, made through an agent here, or
  governed by English law. -/
  | p6
  /-- (7) breach of contract committed in the jurisdiction. -/
  | p7
  /-- (8) declaration that no contract exists, where it would be within (6). -/
  | p8
  /-- (8A) unlawfully causing or assisting a breach of contract. -/
  | p8A
  /-- (9) tort: damage, act or governing law in the jurisdiction. -/
  | p9
  /-- (10) enforcement of a judgment or arbitral award. -/
  | p10
  /-- (11) property within the jurisdiction. -/
  | p11
  /-- (12) trust governed by English law. -/
  | p12
  /-- (12A) trust conferring jurisdiction on the English courts. -/
  | p12A
  /-- (12B) trust with England and Wales as principal place of
  administration. -/
  | p12B
  /-- (12C) trust created in the jurisdiction. -/
  | p12C
  /-- (12D) declaration that no trust has arisen. -/
  | p12D
  /-- (12E) breach of trust committed in the jurisdiction. -/
  | p12E
  /-- (13) administration of an estate. -/
  | p13
  /-- (14) probate claim or rectification of a will. -/
  | p14
  /-- (15) constructive or resulting trustee. -/
  | p15
  /-- (15A) unlawfully causing or assisting a breach of trust. -/
  | p15A
  /-- (15B) breach of fiduciary duty. -/
  | p15B
  /-- (15C) unlawfully causing or assisting a breach of fiduciary duty. -/
  | p15C
  /-- (15D) declaration that no fiduciary duty has arisen. -/
  | p15D
  /-- (16) restitution. -/
  | p16
  /-- (16A) declaration of non-liability. -/
  | p16A
  /-- (17) claims by HM Revenue and Customs. -/
  | p17
  /-- (18) costs order for or against a non-party (s 51 Senior Courts Act
  1981). -/
  | p18
  /-- (19) salvage; Merchant Shipping Act 1995 claims. -/
  | p19
  /-- (20) claims under an enactment. -/
  | p20
  /-- (21) breach of confidence or misuse of private information. -/
  | p21
  /-- (22) declaration that no duty of confidentiality or right to privacy
  has arisen. -/
  | p22
  /-- (23) unlawfully causing or assisting a breach of confidence or misuse
  of private information. -/
  | p23
  /-- (24) contempt applications. -/
  | p24
  /-- (25) information orders against non-parties. -/
  | p25
  deriving DecidableEq, Repr

/-- Every gateway, in the order of para 3.1. -/
def Gateway.all : List Gateway :=
  [.p1, .p1A, .p2, .p3, .p4, .p4A, .p5, .p6, .p7, .p8, .p8A, .p9, .p10, .p11, .p12, .p12A,
   .p12B, .p12C, .p12D, .p12E, .p13, .p14, .p15, .p15A, .p15B, .p15C, .p15D, .p16, .p16A,
   .p17, .p18, .p19, .p20, .p21, .p22, .p23, .p24, .p25]

/-- Para 3.1 has 38 gateways. -/
theorem gateway_count : Gateway.all.length = 38 := rfl

/-- Para 3.1(4A)(c): the gateways listed in (4A)(c): "(1A), (2), (6) to
(16A) or (19) to (23)". -/
def Gateway.in4Ac : Gateway → Bool
  | .p1A | .p2 | .p6 | .p7 | .p8 | .p8A | .p9 | .p10 | .p11 | .p12 | .p12A | .p12B | .p12C
  | .p12D | .p12E | .p13 | .p14 | .p15 | .p15A | .p15B | .p15C | .p15D | .p16 | .p16A
  | .p19 | .p20 | .p21 | .p22 | .p23 => true
  | _ => false

/-- Para 3.1(16A): the gateways excluded as the basis of a declaration of
non-liability: "(1) to (5), (8), (12D), (15D), (17), (22) and (24) to (25)".
(16A) itself is excluded because it refers to "another paragraph". -/
def Gateway.excludedFrom16A : Gateway → Bool
  | .p1 | .p1A | .p2 | .p3 | .p4 | .p4A | .p5 | .p8 | .p12D | .p15D | .p16A | .p17 | .p22
  | .p24 | .p25 => true
  | _ => false

/-- Para 3.1(16A): a declaration of non-liability is within (16A) where the
mirror-image claim would fall within a gateway that is not excluded. -/
def para16A (mirror : List Gateway) : Bool :=
  mirror.any (fun g => !g.excludedFrom16A)

/-- A declaration of non-liability cannot rest on the necessary or proper
party gateway (3). -/
theorem nonLiability_not_via_3 : para16A [.p3] = false := rfl

/-- A declaration that the claimant is not liable in tort, where the
mirror-image tort claim would be within (9), is within (16A). -/
theorem nonLiability_tort : para16A [.p9] = true := rfl

/-- Para 3.1(4A): a further claim against the same defendant. -/
structure FurtherClaim where
  /-- (a) the first claim was served on the defendant within the
  jurisdiction without the need for the defendant's agreement to accept such
  service. -/
  servedWithinWithoutAgreement : Bool
  /-- (b) the first claim falls within r 6.33. -/
  withinR6_33 : Bool
  /-- (c) the gateways within which the first claim falls. -/
  firstClaimGateways : List Gateway
  /-- The further claim arises out of the same or closely connected facts. -/
  closelyConnected : Bool
  deriving DecidableEq, Repr

/-- Para 3.1(4A).

Modelling choice: [QA pd06b-para3-1-4a] the closing words about the further
claim are printed inside sub-paragraph (c). They are read as applying to
(a), (b) and (c), because without them (a) and (b) describe no further
claim. -/
def FurtherClaim.holds (f : FurtherClaim) : Bool :=
  (f.servedWithinWithoutAgreement || f.withinR6_33 || f.firstClaimGateways.any Gateway.in4Ac)
    && f.closelyConnected

/-- Para 3.1(4A) with the closing words read as part of sub-paragraph (c)
only, as printed. -/
def FurtherClaim.holdsAsPrinted (f : FurtherClaim) : Bool :=
  f.servedWithinWithoutAgreement || f.withinR6_33
    || (f.firstClaimGateways.any Gateway.in4Ac && f.closelyConnected)

/-- A defendant was served within the jurisdiction without agreeing to
accept service, and no further claim arises out of the same or closely
connected facts. As printed, (4A)(a) is met; on the model's reading the
gateway is not. -/
theorem further_readings_differ :
    FurtherClaim.holds ⟨true, false, [], false⟩ = false ∧
      FurtherClaim.holdsAsPrinted ⟨true, false, [], false⟩ = true := by decide

/-- Para 3.1(4A)(c) does not list (3): a claim against a defendant served
only as a necessary or proper party cannot carry further claims through
(4A). -/
theorem further_not_via_3 :
    FurtherClaim.holds ⟨false, false, [.p3], true⟩ = false := rfl

/-- A further contract claim alongside a tort claim within (9), on closely
connected facts, is within (4A). -/
example : FurtherClaim.holds ⟨false, false, [.p9], true⟩ = true := rfl

/-- Para 3.1(6): the facts about a contract. -/
structure ContractFacts where
  /-- (a)(i) made within the jurisdiction. -/
  madeWithin : Bool
  /-- (a)(ii) concluded by the acceptance of an offer received within the
  jurisdiction. -/
  offerReceivedWithin : Bool
  /-- (b) made by or through an agent trading or residing within the
  jurisdiction. -/
  agentWithin : Bool
  /-- (c) governed by the law of England and Wales. -/
  englishLaw : Bool
  deriving DecidableEq, Repr

/-- Para 3.1(6). -/
def ContractFacts.para6 (c : ContractFacts) : Bool :=
  c.madeWithin || c.offerReceivedWithin || c.agentWithin || c.englishLaw

/-- Para 3.1(8): a declaration that no contract exists, where the contract
would satisfy (6) if it existed. The test is the same as (6). -/
def ContractFacts.para8 (c : ContractFacts) : Bool := c.para6

/-- A choice of English law alone brings a contract claim within (6). -/
theorem english_law_enough (a b d : Bool) : ContractFacts.para6 ⟨a, b, d, true⟩ = true := by
  simp [ContractFacts.para6]

/-- Para 3.1(9): the facts about a tort claim. -/
structure TortFacts where
  /-- (a) damage sustained, or to be sustained, within the jurisdiction. -/
  damageWithin : Bool
  /-- (b) damage resulting from an act committed, or likely to be committed,
  within the jurisdiction. -/
  actWithin : Bool
  /-- (c) the claim is governed by the law of England and Wales. -/
  englishLaw : Bool
  deriving DecidableEq, Repr

/-- Para 3.1(9). -/
def TortFacts.para9 (t : TortFacts) : Bool := t.damageWithin || t.actWithin || t.englishLaw

/-- Paras 3.1(15B)–(15C): the facts about a fiduciary duty and its breach. -/
structure Fiduciary where
  /-- (15B)(a) the breach is committed, or likely to be committed, within
  the jurisdiction. -/
  breachWithin : Bool
  /-- (15B)(b) the fiduciary duty arose in the jurisdiction. -/
  aroseWithin : Bool
  /-- (15B)(c) the duty is governed by the law of England and Wales. -/
  englishLaw : Bool
  /-- (15A)(a): the duty is owed under a trust within (12) to (12C). -/
  trustWithin12to12C : Bool
  deriving DecidableEq, Repr

/-- Para 3.1(15B). -/
def Fiduciary.para15B (f : Fiduciary) : Bool := f.breachWithin || f.aroseWithin || f.englishLaw

/-- Para 3.1(15C): unlawfully causing or assisting in a breach of fiduciary
duty, where (a) the duty is within (15B)(b) or (c), or (b) the breach is
within (15B)(a).

Modelling choice: [QA pd06b-para3-1-15c] (15C)(b) says "(15A)(a)", which
concerns a breach of trust within (12) to (12C). It is read as "(15B)(a)",
the fiduciary counterpart of (12E) in (15A)(b). -/
def Fiduciary.para15C (f : Fiduciary) : Bool := f.aroseWithin || f.englishLaw || f.breachWithin

/-- Para 3.1(15C) with (b) read literally as a reference to (15A)(a). -/
def Fiduciary.para15CLiteral (f : Fiduciary) : Bool :=
  f.aroseWithin || f.englishLaw || f.trustWithin12to12C

/-- A fiduciary duty arose abroad, is governed by foreign law and is not a
trust duty, and it is breached in London. Assisting the breach is within
(15C) on the model's reading and outside it on the literal reading. -/
theorem para15C_readings_differ :
    Fiduciary.para15C ⟨true, false, false, false⟩ = true ∧
      Fiduciary.para15CLiteral ⟨true, false, false, false⟩ = false := by decide

/-- On the model's reading, (15C) covers exactly the cases in which the
underlying breach of fiduciary duty is itself within (15B). -/
theorem para15C_eq_para15B (f : Fiduciary) : f.para15C = f.para15B := by
  cases f with
  | mk b a e t => cases b <;> cases a <;> cases e <;> rfl

/-- r 6.36: permission may be given only on one of the gateways. -/
def permissionAvailable (grounds : List Gateway) : Bool := !grounds.isEmpty

/-! ## Para 4.1: documents to be filed under r 6.43(2)(c) -/

/-- Para 4.1: the documents to be provided for each party to be served out of
the jurisdiction through a foreign or consular authority. -/
structure Docs643 where
  /-- (1) a copy of the particulars of claim, if not in or with the claim
  form, and any other relevant documents. -/
  particulars : Bool
  /-- (2) duplicates of the claim form and particulars, and copies of the
  accompanying and other relevant documents. -/
  duplicates : Bool
  /-- (3) forms for responding to the claim. -/
  responseForms : Bool
  /-- (4) any translation required under r 6.45, in duplicate. -/
  translationsInDuplicate : Bool
  deriving DecidableEq, Repr

def Docs643.complete (d : Docs643) : Bool :=
  d.particulars && d.duplicates && d.responseForms && d.translationsInDuplicate

/-- r 6.43(2) with para 4.1: the request whose r 6.43(2)(c) documents are
those of para 4.1. -/
def withDocs (r : Request643) (d : Docs643) : Request643 := { r with pdDocuments := d.complete }

/-- Without the response forms of para 4.1(3), the filing does not meet
r 6.43(2)(c). -/
theorem no_forms_incomplete (r : Request643) (d : Docs643) (h : d.responseForms = false) :
    ¬ (withDocs r d).complete := by
  rintro ⟨-, -, h3, -⟩
  simp [withDocs, Docs643.complete, h] at h3

/-! ## Para 5.1: Commonwealth States requiring service through judicial
authorities -/

/-- Para 5.1 with r 6.42(3): the methods permitted where `listed` says that
the country is one of the Commonwealth States, not party to the Hague
Convention, whose judicial authorities require service under
r 6.42(1)(b)(i) and not r 6.42(3). For those States the practice direction
"provides otherwise" (r 6.42(3)): service through the judicial authorities
is available and direct service is not.

Modelling choice: para 5.1 says only that those authorities "require service
to be in accordance with rule 6.42(1)(b)(i) and not 6.42(3)". The model
removes direct service and restores r 6.42(1)(b)(i); it leaves the other
methods as r 6.42 gives them. -/
def methodPermittedPD (c : Country) (p : OutParty) (listed : Bool) (m : OutMethod) : Bool :=
  if listed then
    match m with
    | .judicialAuthorities => methodPermitted { c with directServiceTerritory := false } p m
    | .localLawMethod => false
    | _ => methodPermitted c p m
  else methodPermitted c p m

/-- A Commonwealth State with a bilateral convention, whose law permits
service through its judicial authorities. -/
def commonwealthState : Country :=
  ⟨true, true, false, false, false, true, true, fun _ => false⟩

/-- Under r 6.42(3) alone, service through the judicial authorities of such a
State is not available; para 5.1 makes it available for the listed States
and rules out direct service. -/
theorem para5_1_effect :
    methodPermitted commonwealthState ⟨.outsideUK, false, false⟩ .judicialAuthorities = false ∧
      methodPermittedPD commonwealthState ⟨.outsideUK, false, false⟩ true .judicialAuthorities
        = true ∧
      methodPermitted commonwealthState ⟨.outsideUK, false, false⟩ .localLawMethod = true ∧
      methodPermittedPD commonwealthState ⟨.outsideUK, false, false⟩ true .localLawMethod
        = false := by
  decide

/-- Para 5.1 changes nothing for a State that is not on the list. -/
theorem unlisted_unchanged (c : Country) (p : OutParty) (m : OutMethod) :
    methodPermittedPD c p false m = methodPermitted c p m := rfl

/-! ## Para 5.2: British overseas territories -/

/-- Para 5.2: the British overseas territories, in the order of para 5.2. -/
inductive Territory
  | anguilla | bermuda | britishAntarctic | britishIndianOcean | britishVirginIslands
  | cayman | falklands | gibraltar | montserrat | pitcairn | stHelena | southGeorgia
  | sovereignBaseAreas | turksCaicos
  deriving DecidableEq, Repr

def Territory.all : List Territory :=
  [.anguilla, .bermuda, .britishAntarctic, .britishIndianOcean, .britishVirginIslands, .cayman,
   .falklands, .gibraltar, .montserrat, .pitcairn, .stHelena, .southGeorgia,
   .sovereignBaseAreas, .turksCaicos]

/-- Para 5.2: the name printed in the practice direction. -/
def Territory.pdName : Territory → String
  | .anguilla => "Anguilla"
  | .bermuda => "Bermuda"
  | .britishAntarctic => "British Antarctic Territory"
  | .britishIndianOcean => "British Indian Ocean Territory"
  | .britishVirginIslands => "British Virgin Islands"
  | .cayman => "Cayman Islands"
  | .falklands => "Falkland Islands"
  | .gibraltar => "Gibraltar"
  | .montserrat => "Montserrat"
  | .pitcairn => "Pitcairn, Henderson, Ducie and Oeno"
  | .stHelena => "St. Helena and Dependencies"
  | .southGeorgia => "South Georgia and the South Sandwich Islands"
  | .sovereignBaseAreas => "Sovereign Base Areas of Akrotiri and Dhekelia"
  | .turksCaicos => "Turks and Caicos Islands"

/-- The name in Schedule 6 to the British Nationality Act 1981 on
legislation.gov.uk (14 December 2026).

[QA pd06b-para5-2] Three names differ from those in para 5.2. -/
def Territory.scheduleName : Territory → String
  | .britishVirginIslands => "Virgin Islands"
  | .pitcairn => "Pitcairn, Henderson, Ducie and Oeno Islands"
  | .stHelena => "St Helena, Ascension and Tristan da Cunha"
  | .sovereignBaseAreas => "The Sovereign Base Areas of Akrotiri and Dhekelia"
  | t => t.pdName

/-- Para 5.2 lists 14 territories, as many as Schedule 6 has. -/
theorem territory_count : Territory.all.length = 14 := rfl

/-- Four names in para 5.2 differ from Schedule 6: three in substance and one
(the Sovereign Base Areas) by the definite article. The Schedule adds, after
that name, "(that is to say the areas mentioned in section 2(1) of the
Cyprus Act 1960)", which `scheduleName` leaves out. -/
theorem names_differ :
    (Territory.all.filter (fun t => t.pdName != t.scheduleName)).length = 4 := by decide

/-- A British overseas territory is a place to which r 6.42(3)(c) applies, so
service there is direct unless PD 6B provides otherwise. -/
def Territory.directService (_t : Territory) : Bool := true

/-! ## Paras 6.1–6.5 and 7.1: response periods -/

/-- The Table: the number of days for each place or country, as printed. -/
def table : List (String × Nat) := [
  ("Afghanistan", 23),
  ("Albania", 25),
  ("Algeria", 22),
  ("Andorra", 21),
  ("Angola", 22),
  ("Anguilla", 31),
  ("Antigua and Barbuda", 23),
  ("Antilles (Netherlands)", 31),
  ("Argentina", 22),
  ("Armenia", 21),
  ("Ascension Island", 31),
  ("Australia", 25),
  ("Austria", 21),
  ("Azerbaijan", 22),
  ("Azores", 23),
  ("Bahamas", 22),
  ("Bahrain", 22),
  ("Balearic Islands", 21),
  ("Bangladesh", 23),
  ("Barbados", 23),
  ("Belarus", 21),
  ("Belgium", 21),
  ("Belize", 23),
  ("Benin", 25),
  ("Bermuda", 31),
  ("Bhutan", 28),
  ("Bolivia", 23),
  ("Bosnia and Herzegovina", 21),
  ("Botswana", 23),
  ("Brazil", 22),
  ("British Virgin Islands", 31),
  ("Brunei", 25),
  ("Bulgaria", 23),
  ("Burkina Faso", 23),
  ("Burma", 23),
  ("Burundi", 22),
  ("Cambodia", 28),
  ("Cameroon", 22),
  ("Canada", 22),
  ("Canary Islands", 22),
  ("Cape Verde", 25),
  ("Caroline Islands", 31),
  ("Cayman Islands", 31),
  ("Central African Republic", 25),
  ("Chad", 25),
  ("Chile", 22),
  ("China", 24),
  ("China (Hong Kong)", 31),
  ("China (Macau)", 31),
  ("China (Taiwan)", 23),
  ("China (Tibet)", 34),
  ("Christmas Island", 27),
  ("Cocos (Keeling) Islands", 41),
  ("Colombia", 22),
  ("Comoros", 23),
  ("Congo (formerly Congo Brazzaville or French Congo)", 25),
  ("Congo (Democratic Republic)", 25),
  ("Corsica", 21),
  ("Costa Rica", 23),
  ("Croatia", 21),
  ("Cuba", 24),
  ("Cyprus", 31),
  ("Czech Republic", 21),
  ("Denmark", 21),
  ("Djibouti", 22),
  ("Dominica", 23),
  ("Dominican Republic", 23),
  ("East Timor", 25),
  ("Ecuador", 22),
  ("Egypt", 22),
  ("El Salvador", 25),
  ("Equatorial Guinea", 23),
  ("Eritrea", 22),
  ("Estonia", 21),
  ("Ethiopia", 22),
  ("Falkland Islands and Dependencies", 31),
  ("Faroe Islands", 31),
  ("Fiji", 23),
  ("Finland", 24),
  ("France", 21),
  ("French Guyana", 31),
  ("French Polynesia", 31),
  ("French West Indies", 31),
  ("Gabon", 25),
  ("Gambia", 22),
  ("Georgia", 21),
  ("Germany", 21),
  ("Ghana", 22),
  ("Gibraltar", 31),
  ("Greece", 21),
  ("Greenland", 31),
  ("Grenada", 24),
  ("Guatemala", 24),
  ("Guernsey", 21),
  ("Guinea", 22),
  ("Guinea-Bissau", 22),
  ("Guyana", 22),
  ("Haiti", 23),
  ("Holland (Netherlands)", 21),
  ("Honduras", 24),
  ("Hungary", 22),
  ("Iceland", 22),
  ("India", 23),
  ("Indonesia", 22),
  ("Iran", 22),
  ("Iraq", 22),
  ("Ireland (Republic of)", 21),
  ("Ireland (Northern)", 21),
  ("Isle of Man", 21),
  ("Israel", 22),
  ("Italy", 21),
  ("Ivory Coast", 22),
  ("Jamaica", 22),
  ("Japan", 23),
  ("Jersey", 21),
  ("Jordan", 23),
  ("Kazakhstan", 21),
  ("Kenya", 22),
  ("Kiribati", 23),
  ("Korea (North)", 28),
  ("Korea (South)", 24),
  ("Kosovo", 21),
  ("Kuwait", 22),
  ("Kyrgyzstan", 21),
  ("Laos", 30),
  ("Latvia", 21),
  ("Lebanon", 22),
  ("Lesotho", 23),
  ("Liberia", 22),
  ("Libya", 21),
  ("Liechtenstein", 21),
  ("Lithuania", 21),
  ("Luxembourg", 21),
  ("Macedonia", 21),
  ("Madagascar", 23),
  ("Madeira", 31),
  ("Malawi", 23),
  ("Malaysia", 24),
  ("Maldives", 26),
  ("Mali", 25),
  ("Malta", 21),
  ("Mariana Islands", 26),
  ("Marshall Islands", 32),
  ("Mauritania", 23),
  ("Mauritius", 22),
  ("Mexico", 23),
  ("Micronesia", 23),
  ("Moldova", 21),
  ("Monaco", 21),
  ("Mongolia", 24),
  ("Montenegro", 21),
  ("Montserrat", 31),
  ("Morocco", 22),
  ("Mozambique", 23),
  ("Namibia", 23),
  ("Nauru", 36),
  ("Nepal", 23),
  ("Netherlands", 21),
  ("Nevis", 24),
  ("New Caledonia", 31),
  ("New Zealand", 26),
  ("New Zealand Island Territories", 50),
  ("Nicaragua", 24),
  ("Niger (Republic of)", 25),
  ("Nigeria", 22),
  ("Norfolk Island", 31),
  ("Norway", 21),
  ("Oman (Sultanate of)", 22),
  ("Pakistan", 23),
  ("Palau", 23),
  ("Panama", 26),
  ("Papua New Guinea", 26),
  ("Paraguay", 22),
  ("Peru", 22),
  ("Philippines", 23),
  ("Pitcairn, Henderson, Ducie and Oeno Islands", 31),
  ("Poland", 21),
  ("Portugal", 21),
  ("Portuguese Timor", 31),
  ("Puerto Rico", 23),
  ("Qatar", 23),
  ("Reunion", 31),
  ("Romania", 22),
  ("Russia", 21),
  ("Rwanda", 23),
  ("Sabah", 23),
  ("St. Helena", 31),
  ("St. Kitts and Nevis", 24),
  ("St. Lucia", 24),
  ("St. Pierre and Miquelon", 31),
  ("St. Vincent and the Grenadines", 24),
  ("Samoa (U.S.A. Territory) (See also Western Samoa)", 30),
  ("San Marino", 21),
  ("Sao Tome and Principe", 25),
  ("Sarawak", 28),
  ("Saudi Arabia", 24),
  ("Scotland", 21),
  ("Senegal", 22),
  ("Serbia", 21),
  ("Seychelles", 22),
  ("Sierra Leone", 22),
  ("Singapore", 22),
  ("Slovakia", 21),
  ("Slovenia", 21),
  ("Society Islands (French Polynesia)", 31),
  ("Solomon Islands", 29),
  ("Somalia", 22),
  ("South Africa", 22),
  ("South Georgia (Falkland Island Dependencies)", 31),
  ("South Orkneys", 21),
  ("South Shetlands", 21),
  ("Spain", 21),
  ("Spanish Territories of North Africa", 31),
  ("Sri Lanka", 23),
  ("Sudan", 22),
  ("Surinam", 22),
  ("Swaziland", 22),
  ("Sweden", 21),
  ("Switzerland", 21),
  ("Syria", 23),
  ("Tajikistan", 21),
  ("Tanzania", 22),
  ("Thailand", 23),
  ("Togo", 22),
  ("Tonga", 30),
  ("Trinidad and Tobago", 23),
  ("Tristan Da Cunha", 31),
  ("Tunisia", 22),
  ("Turkey", 21),
  ("Turkmenistan", 21),
  ("Turks & Caicos Islands", 31),
  ("Tuvalu", 23),
  ("Uganda", 22),
  ("Ukraine", 21),
  ("United Arab Emirates", 22),
  ("United States of America", 22),
  ("Uruguay", 22),
  ("Uzbekistan", 21),
  ("Vanuatu", 29),
  ("Vatican City State", 21),
  ("Venezuela", 22),
  ("Vietnam", 28),
  ("Virgin Islands – U.S.A", 24),
  ("Wake Island", 25),
  ("Western Samoa", 34),
  ("Yemen (Republic of)", 30),
  ("Zaire", 25),
  ("Zambia", 23),
  ("Zimbabwe", 22)]

set_option maxRecDepth 4000 in
/-- The number of entries in the Table. -/
theorem table_length : table.length = 249 := by decide

/-- The number of days the Table lists for `place`, if it lists it. -/
def daysFor (place : String) : Option Nat := (table.find? (·.1 == place)).map (·.2)

/-- Every entry in the Table is at least 21 days. -/
theorem table_min : table.all (fun p => decide (21 ≤ p.2)) = true := by decide

/-- The longest period in the Table is 50 days (New Zealand Island
Territories). -/
theorem table_max : table.all (fun p => decide (p.2 ≤ 50)) = true := by decide

/-- Paras 6.3–6.4: the period (in days after service of the particulars of
claim) for a response, given the Table number `t`. -/
def period (t : Nat) (aosFiled : Bool) : Response → Nat
  | .acknowledgment => t
  | .admission => t
  | .defence => if aosFiled then t + 14 else t

/-- Para 6.4(2): a defendant who acknowledges service has 14 days more to
file a defence, as in r 15.4(1)(b). -/
theorem defence_fourteen_more (t : Nat) :
    period t true .defence = period t false .defence + 14 := rfl

/-- Para 7.1: the period for responding to an application notice served out
of the jurisdiction: 7 days less than the Table number. -/
def applicationNoticePeriod (t : Nat) : Nat := t - 7

/-- Para 7.1: the period for an application notice is never less than 14
days, because no Table entry is less than 21. -/
theorem applicationNotice_at_least_14 (p : String × Nat) (h : p ∈ table) :
    14 ≤ applicationNoticePeriod p.2 := by
  have := List.all_eq_true.mp table_min p h
  simp only [decide_eq_true_eq] at this
  simp only [applicationNoticePeriod]; omega

/-- The Table agrees with r 6.35(2) for Scotland and Northern Ireland: 21 days
to acknowledge or admit, and 21 or 35 days to defend. -/
theorem scotland_ni_agree (aos : Bool) (r : Response) :
    (daysFor "Scotland").map (fun t => period t aos r) = some (period635 aos r) ∧
      (daysFor "Ireland (Northern)").map (fun t => period t aos r) = some (period635 aos r) := by
  cases aos <;> cases r <;> decide

/-- [QA pd06b-table-timor] The Table gives two periods for Timor-Leste. -/
theorem timor_two_periods : daysFor "East Timor" = some 25 ∧ daysFor "Portuguese Timor" = some 31 := by
  decide

/-- [QA pd06b-table-caroline] The Table gives one period for the Caroline
Islands and another for Micronesia and for Palau. -/
theorem caroline_two_periods : daysFor "Caroline Islands" = some 31 ∧
    daysFor "Micronesia" = some 23 ∧ daysFor "Palau" = some 23 := by decide

/-- [QA pd06b-table-names] The Table has no entry for South Sudan, nor under
the current names of Eswatini or North Macedonia. -/
theorem table_gaps : daysFor "South Sudan" = none ∧ daysFor "Eswatini" = none ∧
    daysFor "North Macedonia" = none := by decide

/-- Para 6.5: where a State is served, the periods do not begin to run until
2 months after the State is served (s 12(2) State Immunity Act 1978).

Modelling choice: paras 6.3 and 6.4 count from service of the particulars of
claim, and para 6.5 postpones the start. The period is taken to start on the
later of the day the particulars are served and the day 2 months after the
State is served. -/
def periodStart (particularsServed : Date) (stateServed : Option Date) : Date :=
  match stateServed with
  | none => particularsServed
  | some s => if (s.addMonths 2).num ≤ particularsServed.num then particularsServed
              else s.addMonths 2

/-- Paras 6.3–6.5: the last day for a response. -/
def deadline (particularsServed : Date) (stateServed : Option Date) (t : Nat) (aos : Bool)
    (r : Response) : Date :=
  periodStart particularsServed stateServed + period t aos r

/-- Paras 6.3–6.5 with r 2.8: a response on day `d` is in time if and only if it is not
before the period starts and not after `deadline`. Every Table period is
more than 5 days, so r 2.8(4) does not apply. Rule 2.8(5), which allows an
act at a court office on the next day the office is open, is not applied
here. -/
theorem inTime_iff (cal : Calendar) (ps : Date) (st : Option Date) (t : Nat) (ht : 5 < t)
    (aos : Bool) (r : Response) (d : Date) :
    withinDaysAfter cal (period t aos r) (periodStart ps st) d ↔
      (periodStart ps st).num ≤ d.num ∧ d.num ≤ (deadline ps st t aos r).num := by
  have h : 5 < period t aos r := by cases r <;> cases aos <;> simp [period] <;> omega
  rw [withinDaysAfter_long cal h]
  simp [deadline]

/-- A State is never required to respond before 2 months after it is
served. -/
theorem state_two_months (ps s : Date) :
    (s.addMonths 2).num ≤ (periodStart ps (some s)).num := by
  simp only [periodStart]
  split <;> omega

/-- Para 6.6: the statement of the period in the forms served with
particulars of claim out of the jurisdiction (r 7.8) must specify the period
prescribed under r 6.35 or by the order under r 6.37(5). -/
def formStatementOk (stated prescribed : Nat) : Bool := stated == prescribed

/-- Para 6.2 with r 6.37(5)(a): an order giving permission that states the
three periods from the Table meets r 6.37(5)(a). The period stated for the
defence is the one in para 6.4(2), for a defendant who has filed an
acknowledgment of service. -/
def permissionOrderFromTable (t : Nat) (directions : Bool) : PermissionOrder :=
  ⟨some (period t false .acknowledgment), some (period t false .admission),
    some (period t true .defence), directions⟩

theorem permissionOrderFromTable_valid (t : Nat) (d : Bool) :
    (permissionOrderFromTable t d).valid := by
  simp [permissionOrderFromTable, PermissionOrder.valid]

/-! ## Dated examples -/

abbrev ymd := Date.ofYMD

/-- Particulars served in the United States (22 days) on Monday 1 February
2027: acknowledgment due by Tuesday 23 February; defence after an
acknowledgment due by Tuesday 9 March 2027. -/
example : daysFor "United States of America" = some 22 := by decide
example : deadline (ymd 2027 2 1) none 22 false .acknowledgment = ymd 2027 2 23 := by decide
example : deadline (ymd 2027 2 1) none 22 true .defence = ymd 2027 3 9 := by decide

/-- An application notice served in Australia (25 days) must be responded to
within 18 days. -/
example : (daysFor "Australia").map applicationNoticePeriod = some 18 := by decide

/-- A State (Japan, 23 days) served on Friday 15 January 2027: the period
starts on 15 March 2027, so the acknowledgment is due by 7 April 2027. -/
example : daysFor "Japan" = some 23 := by decide
example : deadline (ymd 2027 1 15) (some (ymd 2027 1 15)) 23 false .acknowledgment
    = ymd 2027 4 7 := by decide

end PD06B
end CPR
