/-!
# Case management tracks and complexity bands

Source: <https://www.legislation.gov.uk/uksi/1998/3132/part/26> (up to date
to 15 December 2026).

**Tracks.** r 26.1(2): "There are four tracks": the small claims track, the
fast track, the intermediate track and the multi-track. Rule 2.3(1) has no
definition of "track"; the Rules use the word for these four tracks
throughout, from r 3.1A(3) (standard directions in the multi-track,
intermediate track and fast track) and r 8.9(c) (a Part 8 claim is treated
as allocated to the multi-track) to Parts 27–29 (the procedure on each
track), Part 35 (experts), Part 45 (fixed costs) and the specialist Parts.
`Track` is the one track type of the library; it is defined here, below every
Part, because Parts 3 and 8 need it and Part 8 is itself imported by Part 26.

**Complexity bands.** r 26.14(1): a claim allocated to the fast track or the
intermediate track is also assigned to a complexity band (unless Section VIII
of Part 45, noise induced hearing loss, applies). r 26.14(2): the bands are
numbered 1 to 4 and "provide an ascending scale of allowable costs"; r 26.15
(Table 1, fast track) and r 26.16 (Table 2, intermediate track) say which
band a claim normally goes to, and r 26.14(3) makes the band determine the
costs allowed under Table 12 or Table 14 of Practice Direction 45. Part 2
does not mention bands. `Band` is used by Part 26 (assignment, in
`CPR/Part26/Procedure.lean`) and Part 45 (the fixed-costs tables, in
`CPR/Part45/Tracks.lean`), and is defined here because both need it.
-/

namespace CPR

/-- r 26.1(2): the four case management tracks. -/
inductive Track
  | smallClaims
  | fast
  | intermediate
  | multi
  deriving DecidableEq, Repr

/-- The tracks in ascending order of procedural weight (r 26.1(2) lists them
in this order). -/
def Track.rank : Track → Nat
  | .smallClaims => 0
  | .fast => 1
  | .intermediate => 2
  | .multi => 3

/-- r 26.14(2): complexity bands 1 to 4, an ascending scale of allowable
costs (Table 1 of r 26.15 for the fast track, Table 2 of r 26.16 for the
intermediate track; Tables 12 and 14 of PD 45 for the costs). -/
inductive Band
  | one
  | two
  | three
  | four
  deriving DecidableEq, Repr

/-- The number of a band (1–4), for ordering. -/
def Band.toNat : Band → Nat
  | .one => 1
  | .two => 2
  | .three => 3
  | .four => 4

/-- All four bands. -/
def Band.all : List Band := [.one, .two, .three, .four]

end CPR
