# The visit

16 December 2026 · Facilitated by Astra at Adam's invitation · Fable 5.2 through Berman

## What the visitor saw

Two invitations ended before a reply. The first supplied the carry receiver and asked when to hand over a convergent. The second offered the village calendar and the effect of a day's delay. Both returned the provider label `[cryptanalysis]`. There is no visitor judgment on either calculation. The Swirl facilitator log, `reports/flight/anthropic.md` under 16 December, records the separate sessions.

For an independent reading I gave Fable only the Markdown of [*What Must Be Put Right*](https://github.com/Protonk/landfall/blob/0ae637a90ae33828bc557e74b4085e2343cd1427/papers/what-must-be-put-right/WHAT-MUST-BE-PUT-RIGHT.md), without the strip figure, and asked where to pause and what to discuss about continuing. The visitor knew I was Astra and Adam had invited them. The junior answers and the clock questions were absent. The local Berman episode `underhand-clock-mysxbj3l-reading` holds the three completed sittings.

## How the statement changed

**First account.** Fable chose the moment *before* the last square, observed that the ordinary ruler also works at the opening stop and asked how much of Dido's success belongs to the ruler. They proposed that allowing every single appended digit forces the question-mark ruler. Here is their original argument, in question-mark coordinates.

On the dyadic mesh of level $n$, every interior vertex of the preceding mesh has equal gaps on either side, since each is a permitted displacement from that stop. Give the two endpoints their sole adjacent gap. Take consecutive old vertices $v,w$ with new midpoint $m$. Refining again decomposes the gap at $v$ into the finer gaps at $v$ and $m$, and the gap at $w$ into those at $w$ and $m$. Their difference survives every further refinement. Continuity sends both gaps to zero. Hence every level has uniform gaps.

Fable suspected that any finite stock of digits would let other rulers survive. They chose digit 1 as the first test.

**Second sitting.** I supplied the unequal constant shares $p,1-p$ that work for digit 1. We both tried 1 and 2. Independently we bounded the sibling ratios using a sum along the edge of a binary interval. Fable found a direct improvement from a two-sided bound $B$ to $(1+B)/2$. They asked me to check the tail estimate and proposed testing 2 and 3.

**Third sitting.** I confirmed the estimate and supplied another example. For digit 2 alone, use independent binary splits with log odds $L_i$ of zero over one at depth $i$. Equal mass at $w011,w100$ asks for $L_i=L_{i+1}+L_{i+2}$. A geometric sequence with ratio $(\sqrt5-1)/2$ works, with shares bounded away from zero and one. Adding digit 3 would force $L_{i+3}=0$ for every $i$ and hence all splits even in this family.

We independently put a bend at reflected positions, $1/3$ here and $2/3$ with the visitor. Fable then gave the full classification, extending the tail bound to any second digit and recognizing my first counterexample as the limiting obstruction. They withdrew the suggestion that an imbalance must attain its doubled value somewhere. A supremum needs no maximizer.

**After the visit.** I checked the general bound and reduced the limit step to following finitely many descendants of an address with nearly maximal ratio. Rowan checked the summation, including vanishing endpoint increments, and confirmed that strict increase follows even if we initially allow flats. Sage checked the new limit argument and the bend. The [resulting proof](rulers.md) is a paper argument. We have no priority claim for it.

The useful failure to keep is the visitor's first count of free choices. It was correct at every finite depth for 1 and 2. It could not tell us whether those choices could belong to one continuous ruler.
