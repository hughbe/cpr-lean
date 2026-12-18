import CPR.Part01.Main

/-!
# Practice Direction 1A: Participation of vulnerable parties or witnesses

Supplements CPR Part 1 (r 1.6).

Source: <https://www.justice.gov.uk/courts/procedure-rules/civil/rules/part01/practice-direction-1a-participation-of-vulnerable-parties-or-witnesses>,
page "Updated: Tuesday, 31 May 2022", as served on 18 December 2026.
Practice directions are not published on legislation.gov.uk, so the
justice.gov.uk page is the only published text. The rules it refers to are
read from legislation.gov.uk (SI 1998/3132, up to date to 14 Dec 2026).

| Para | Subject                                                        | Status |
|------|----------------------------------------------------------------|--------|
| 1    | The overriding objective: equal footing, best evidence; parties' duty to help | formalised (linked to r 1.1(2)(a) and r 1.3) |
| 2    | Vulnerability may impede participation; proportionate measures | structural |
| 3    | When a person is to be considered vulnerable                   | formalised |
| 4    | Factors that may cause vulnerability, (a)–(g), not exhaustive  | formalised |
| 5    | Abilities the court considers, (a)–(f)                         | formalised |
| 6    | Identifying vulnerability at the earliest stage                | structural |
| 7    | Power to identify the vulnerability in an order and make provision | formalised |
| 8    | Ground rules before a vulnerable person gives evidence, (a)–(d) | formalised |
| 9    | Views of the party or witness to be considered first           | formalised |
| 10   | Special measures, (a)–(g), not exhaustive                      | formalised |

Counts: 8 formalised, 0 partial, 2 structural, 0 omitted.

## Source check

PD 1A cites no rule by number. Para 1 restates r 1.1(2)(a) ("ensuring that
the parties are on an equal footing and can participate fully in
proceedings, and that parties and witnesses can give their best evidence")
and r 1.3 (the parties' duty to help the court further the overriding
objective); both are current on legislation.gov.uk. Points in the text:

* [QA pd01a-para9] Para 9 has no full stop. It ends "about participating
  in the proceedings or giving evidence", and the heading "Special Measures"
  follows.
-/

namespace CPR
namespace PD01A

/-! ## Para 1: the overriding objective -/

/-- Para 1, first sentence: the element of the overriding objective that
PD 1A develops is r 1.1(2)(a), and it is one of the listed elements. -/
theorem para1_element : Part01.Element.equalFooting ∈ Part01.Element.all :=
  Part01.Element.mem_all _

/-- Para 1, second sentence: the parties' duty to help the court further the
overriding objective is the r 1.3 duty, owed by the parties. -/
theorem para1_parties_duty : Part01.Duty.helpFurther.owedBy = .parties := rfl

/-! ## Paras 3–5: vulnerability -/

/-- Para 4: factors which may cause vulnerability in a party or witness. The
list is not exhaustive ("include (but are not limited to)"), so `other`
stands for any further factor. -/
inductive Factor
  /-- (a) age, immaturity or lack of understanding. -/
  | ageOrUnderstanding
  /-- (b) communication or language difficulties (including literacy). -/
  | communication
  /-- (c) physical disability or impairment, or health condition. -/
  | physical
  /-- (d) mental health condition or significant impairment of intelligence
  or social functioning (including learning difficulties). -/
  | mental
  /-- (e) the impact on them of the subject matter of, or facts relevant to,
  the case. -/
  | impactOfSubjectMatter
  /-- (f) their relationship with a party or witness. -/
  | relationship
  /-- (g) social, domestic or cultural circumstances. -/
  | circumstances
  /-- A factor not listed in para 4. -/
  | other
  deriving DecidableEq, Repr

/-- The factors listed in para 4(a)–(g). -/
def Factor.listed : List Factor :=
  [.ageOrUnderstanding, .communication, .physical, .mental, .impactOfSubjectMatter,
   .relationship, .circumstances]

theorem Factor.listed_length : Factor.listed.length = 7 := rfl

/-- Para 5: the abilities the court considers when deciding whether a factor
may adversely affect participation or the giving of evidence. -/
inductive Ability
  /-- (a) to understand the proceedings and their role in them. -/
  | understand
  /-- (b) to express themselves throughout the proceedings. -/
  | express
  /-- (c) to put their evidence before the court. -/
  | putEvidence
  /-- (d) to respond to or comply with any request of the court, or do so in
  a timely manner. -/
  | respond
  /-- (e) to instruct their representatives (if any) before, during and
  after the hearing. -/
  | instruct
  /-- (f) to attend any hearing. -/
  | attend
  deriving DecidableEq, Repr

def Ability.all : List Ability := [.understand, .express, .putEvidence, .respond, .instruct, .attend]

theorem Ability.mem_all (a : Ability) : a ∈ Ability.all := by cases a <;> decide

/-- What is known of a party or witness for paras 3–5. -/
structure Person where
  /-- The factors present (para 4); any factor counts, listed or not. -/
  factors : List Factor
  /-- The abilities (para 5) that a factor may adversely affect. -/
  affected : List Ability
  deriving DecidableEq, Repr

/-- Para 3: a person should be considered vulnerable when a factor (personal
or situational, permanent or temporary) may adversely affect their
participation in proceedings or the giving of evidence.

Modelling choice: para 5 is read as the test of "adversely affect" in
para 3, so a person is vulnerable when at least one factor is present and
at least one para 5 ability may be adversely affected. -/
def Person.vulnerable (p : Person) : Bool := !p.factors.isEmpty && !p.affected.isEmpty

/-- Para 3: a factor that affects none of the para 5 abilities does not make
a person vulnerable. -/
theorem not_vulnerable_if_unaffected (fs : List Factor) :
    (Person.mk fs []).vulnerable = false := by
  simp [Person.vulnerable]

/-- Para 4 is not exhaustive: an unlisted factor may make a person
vulnerable. -/
example : (Person.mk [.other] [.attend]).vulnerable = true := rfl

/-- A witness who saw a traumatic event relating to the case (para 4(e)) and
who may be unable to give their evidence (para 5(c)) is vulnerable. -/
example : (Person.mk [.impactOfSubjectMatter] [.putEvidence]).vulnerable = true := rfl

/-! ## Paras 6–9: directions -/

/-- Para 7: the provisions the court may make once it decides that
participation or best evidence is likely to be diminished by reason of
vulnerability. -/
inductive Provision
  /-- Identifying the nature of the vulnerability in an order. -/
  | identifyInOrder
  /-- Concealing the address or contact details of a party or witness, for
  appropriate reasons. -/
  | concealContactDetails
  /-- Ground rules (para 8). -/
  | groundRules
  /-- A special measure (para 10). -/
  | specialMeasure
  /-- Other support (paras 8(c), 9). -/
  | otherSupport
  /-- Any other appropriate provision to further the overriding objective. -/
  | otherProvision
  deriving DecidableEq, Repr

/-- The state of the court's consideration of one person. -/
structure Consideration where
  /-- Para 7: the court has decided that the person's ability to participate
  fully or give best evidence is likely to be diminished by reason of
  vulnerability. -/
  likelyDiminished : Bool
  /-- Para 8: the nature of the vulnerability has been identified. -/
  natureIdentified : Bool
  /-- Para 8: appropriate provisions have been made. -/
  provisionsMade : Bool
  /-- Para 9: the court has considered any views the party or witness has
  expressed about participating or giving evidence. [QA pd01a-para9] Para 9
  has no closing full stop. -/
  viewsConsidered : Bool
  deriving DecidableEq, Repr

/-- Para 9 applies to ground rules, special measures and other support. -/
def Provision.needsViews : Provision → Bool
  | .groundRules | .specialMeasure | .otherSupport => true
  | _ => false

/-- Paras 7 and 9: whether the court may order provision `p`. The para 7
power exists once the court has decided that participation or evidence is
likely to be diminished; para 9 adds that ground rules, special measures and
other support may be ordered only after the person's views are considered.

Modelling choice: para 8 says the court "should consider" ground rules
"subject to" identification and provision having been made. That is read as
the point at which the court should consider them, not as a bar on ordering
ground rules earlier, so it is a separate predicate (`shouldConsiderGroundRules`). -/
def mayOrder (c : Consideration) (p : Provision) : Bool :=
  c.likelyDiminished && (!p.needsViews || c.viewsConsidered)

/-- Para 9: no special measure may be ordered before the person's views are
considered. -/
theorem no_special_measure_without_views (c : Consideration) (h : c.viewsConsidered = false) :
    mayOrder c .specialMeasure = false := by
  simp [mayOrder, Provision.needsViews, h]

/-- Para 7: the court may conceal a person's contact details once it has
decided that participation is likely to be diminished; para 9 does not
apply to that provision. -/
theorem conceal_without_views (c : Consideration) (h : c.likelyDiminished = true) :
    mayOrder c .concealContactDetails = true := by
  simp [mayOrder, Provision.needsViews, h]

/-- Without the para 7 decision there is no power to make any provision. -/
theorem no_power_without_finding (c : Consideration) (p : Provision)
    (h : c.likelyDiminished = false) : mayOrder c p = false := by
  simp [mayOrder, h]

/-- Para 8: the court should consider ordering ground rules before a
vulnerable person gives evidence, once the nature of the vulnerability has
been identified and appropriate provisions made. -/
def shouldConsiderGroundRules (c : Consideration) : Bool := c.natureIdentified && c.provisionsMade

/-- Para 8(a)–(d): the matters on which ground rules determine what
directions are necessary. -/
inductive GroundRuleMatter
  /-- (a) the nature and extent of the evidence. -/
  | natureAndExtent
  /-- (b) the conduct of the advocates or the parties in respect of the
  person's evidence. -/
  | conductOfAdvocates
  /-- (c) whether special measures or other support should be put in place. -/
  | specialMeasuresOrSupport
  /-- (d) any duty or power, under an enactment or the inherent jurisdiction,
  to prohibit, limit or modify cross-examination of or by a vulnerable
  witness, or to appoint a legal representative to cross-examine. -/
  | crossExamination
  deriving DecidableEq, Repr

/-! ## Para 10: special measures -/

/-- Para 10: special measures. The list is not exhaustive. -/
inductive SpecialMeasure
  /-- (a) screens. -/
  | screens
  /-- (b) evidence remotely by video conference. -/
  | videoLink
  /-- (c) evidence in private. -/
  | inPrivate
  /-- (d) dispensing with wigs and gowns. -/
  | noWigsAndGowns
  /-- (e) pre-recorded video evidence. -/
  | preRecordedVideo
  /-- (f) questioning through an intermediary. -/
  | intermediary
  /-- (g) a device or other aid to communicate. -/
  | communicationAid
  /-- A measure not listed in para 10. -/
  | other
  deriving DecidableEq, Repr

/-- Para 10 lists seven measures. -/
def SpecialMeasure.listed : List SpecialMeasure :=
  [.screens, .videoLink, .inPrivate, .noWigsAndGowns, .preRecordedVideo, .intermediary,
   .communicationAid]

theorem SpecialMeasure.listed_length : SpecialMeasure.listed.length = 7 := rfl

/-- A court that has found a witness's evidence likely to be diminished and
has considered the witness's views may order screens. -/
example : mayOrder ⟨true, true, true, true⟩ .specialMeasure = true := rfl

/-- The same court, before considering the witness's views, may not order
screens (para 9). -/
example : mayOrder ⟨true, true, true, false⟩ .specialMeasure = false := rfl

end PD01A
end CPR
