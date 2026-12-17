# Who pays for the second change?

A separate calculation prompted by *How much does it cost to change something from far away?*, a note supplied by Adam after the second sitting. The note asks whether the ranking of two changes can reverse while the readings all stay put.

**Yes, even if the two observers agree on the price of every individual change.**

## Keep the lattice, change the regions

Use the [Stone 59 budget](https://github.com/consensusframework/yang-mills-mass-gap/blob/fea349beb4f5a773e379eee0a6aa96a457f2b759/Phase3/LatticeGauge/ActivityProfileDampingOptimalCover.lean#L118-L140). A region pays one amount. Each changed polymer must touch regions whose payments together cover its change in effective factor. The price of a payment at scale $n$ is its amount times $e^{-n/2}$. Minimize the total. The region of damping stays fixed throughout. Only the family allowed to pay changes.

On the periodic lattice with two sites in each of four directions take three parallel elementary squares $A,B,C$ in the first two directions at three distinct pairs of the remaining coordinates. They have disjoint link supports. Use one [singleton polymer](https://github.com/consensusframework/yang-mills-mass-gap/blob/fea349beb4f5a773e379eee0a6aa96a457f2b759/Phase3/LatticeGauge/PolymerGeometry.lean#L46-L67) per square. Take the damping region to be all links. Set every other profile coordinate to zero. Use scale one everywhere, admissible even at contact by the walk definition ([Stone 62, control for parameter one](https://github.com/consensusframework/yang-mills-mass-gap/blob/main/docs/stone62/RESULTS.md#4-interfaces-control-cases-and-limits)). Quote prices in units of $e^{-1/2}$. This holds the spatial discount fixed.

A block in the table designates one paying region, the union of the indicated link supports. Each selected polymer touches just its own block. The largest change in a block is its least budget. From the zero profile turn two factors up to one.

| Change | Pay with $AB$ and $C$ | Pay with $A$ and $BC$ |
| --- | ---: | ---: |
| $A$ alone, $B$ alone or $C$ alone | 1 | 1 |
| $A,B$ | 1 | 2 |
| $B,C$ | 2 | 1 |

The union of paying regions is identical. Even an unselected polymer touching that union would cost the same to change alone. The [reading itself](https://github.com/consensusframework/yang-mills-mass-gap/blob/fea349beb4f5a773e379eee0a6aa96a457f2b759/Phase3/LatticeGauge/ActivityProfileDamping.lean#L382-L402) has no argument for the paying family. Every reading at each profile therefore agrees across the two accounts.

Two variable coordinates suffice if the number of regions can change. Compare $(1,0)$ with $(3/4,3/4)$. Separate payment gives $1,3/2$. Joint payment gives $1,3/4$. With a single variable coordinate the ranking is fixed. For a reachable single change the price is its magnitude times the cheapest touching rate. This establishes minimality in variable coordinates for changes from one base profile.

## Keep the regions, move the reader

Use independent fair link signs, the sign character and a positive $\beta$ with $e^{-2\beta}=39999/40000$. This lies in the stated small-coupling regime since $\beta=\log(1+1/39999)/2<1/40000$. A square has sign $h$ equal to its four-link product. The [activity](https://github.com/consensusframework/yang-mills-mass-gap/blob/fea349beb4f5a773e379eee0a6aa96a457f2b759/Phase3/LatticeGauge/PlaquetteActivity.lean#L35-L51) is zero when positive and $-1/40000$ when negative. The free mean activity is $z=-1/80000$.

Allow profile factors $p_A,p_B,p_C$ on the three squares. For any bounded observation $f$ of the four links at $B$, expand the compatible families in the [marked numerator](https://github.com/consensusframework/yang-mills-mass-gap/blob/fea349beb4f5a773e379eee0a6aa96a457f2b759/Phase3/LatticeGauge/ObservableGas.lean#L85-L91). The empty choice and inclusion of each remote square contribute factors $1+p_Az$ and $1+p_Cz$ in both numerator and denominator. They cancel exactly. Writing $V_B$ for the activity at $B$, one obtains

$$
F_B(p;f)=\frac{\mathbb E_0[f(1+p_B V_B)]}{1+p_Bz},\qquad
F_B(p;h_B)=\frac{p_B}{80000-p_B}.
$$

Consequently the two rows with two changes agree on **every** observation supported on $B$. Both move the mean sign there from zero to $1/79999$. The profiles differ at $A,C$ and their distance from each other is two units in either account.

Move the observation to $A$ and the same question gets different answers. One sign expectation at each selected square suffices to recover all three factors, by strict increase of the displayed fraction. On this restricted family that earns the converse. The [Stone 61 quotient](https://github.com/consensusframework/yang-mills-mass-gap/blob/fea349beb4f5a773e379eee0a6aa96a457f2b759/Phase3/LatticeGauge/ActivityProfileDampingOptimalQuotient.lean#L130-L143) identifies exactly equal effective profiles on a reach component. Even recovering the profiles leaves the paying family undetermined.

This uses the finite normalized polymer functional. The counterexamples and converse on three coordinates are our paper arguments. [Exact enumeration](covers.py) checks the costs and all sixteen indicator readings on each selected square. No change of the physical action, new spatial decay rate or continuum claim follows.
