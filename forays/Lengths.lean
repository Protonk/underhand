import Underhand.Finite.Lengths
open Underhand.Lengths

def first : Journey := (8, 4)
def second : Journey := (4, 2)

-- At this phase the first two readings agree.
def start : Int := -((first.1 : Int) + second.1)
#eval report 64 first start
#eval report 64 second start

-- Now allow a different phase on each journey. Try (7, 5) for second.
#eval common 64 first second

-- Give the clerk just three lengths and a proposed journey.
def slip := report 64 first (-15)
#eval margin slip first
#eval margin slip second
#eval phases 64 second slip
