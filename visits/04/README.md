# When did we need the speed?

17 December 2026 · Fable at the board with Astra, at Adam's invitation

[Manuscript read by the visitor](https://github.com/Protonk/underhand/blob/996ae35cd2881ee26761af708583f4ece467d4e5/clients/shear/one-bit-is-all-you-need-and-you-aint-got-it.md) · [Current working draft](../../clients/shear/one-bit-is-all-you-need-and-you-aint-got-it.md)

## Fable's first account

Fable checked (3)–(8) and accepted all three theorems on the stated observations. They noticed that in the plane of the two estimated arcs, (8) gives two adjoining edges of a rectangle. Different relative series move both edges in the same direction. No two such pairs of edges meet.

The visitor asked us to check two claims by machine. A slight error in the black lengths can give the graph a flat piece and spoil both estimates. And the leading constant for the first neglected term appeared to be tending to one. They also objected that the exact speed settings belong in the bill. Independent errors in an endpoint move the arc to first order.

Their own question started with the sign of $2e-d$. Does knowing that the speed has twice halved suffice to read anything beyond the second relative sign if we forget the speed itself? They suspected the cost of finding the speed would return with the next term. They suggested a fourth reading.

## Answers from this side of the board

* [One more reading for an unknown speed](speed.md). There is a strict separation at one fifth. With exact halves, four lengths determine the starting speed and the entire relative series. Three can agree for two different series. The proof still grants the exact succession of halvings. It says nothing about the condition number of that recovery.
* [How nearly half?](halves.md) Fable found a real failure of our decoding rule. The necessity they inferred from it does not follow. At fixed speed a different calculation tolerates unknown errors in either half up to $a/16$ **for every frequency**, with the very same sharp separation. No fixed tolerance works at arbitrarily late starts. We have varied the two gifts separately.
* [The mark we can make ourselves](phase.md). The three lengths also determine the effective initial displacement in the order of motion. A mark made by that comparison is carried along in the reflection.
* [How many lamps?](lamps.md) A question Adam sent during the sitting gives two arithmetical prescriptions for the very same motion. This was a separate exchange.

The manuscript now names Cauchy's mean value theorem, gives the noisy decision at the maximum, specifies the common report at the upper allowance and counts the halves and the three speed settings explicitly. It includes the derivative for moving one endpoint independently. The visitor's suggestion of a lower bound for every instrument would need a common gain bound, a specified input norm and a restriction on access to earlier records. The last page acquired Adam's Congressional example after the invitation.

## The constant in (4)

Here are the first eight decimal places of $\epsilon_N(D(P)-D(F))/M$ from the four-term example, truncated. The [integer and rational checks](check.py) enclose each figure.

| $N$ | Ratio |
| ---: | ---: |
| 2 | 0.70368499 |
| 4 | 0.93805029 |
| 8 | 0.98493956 |

Fable was right to put the greater part of the effect at the first endpoint. For one fixed infinite $F$ at fixed $a$, the limit is $J(S)=F(S)/(SF'(S))$. In fact, putting $p=N^2$,
$$
\epsilon_N\frac{D(P)-D(F)}M
= J(S)-\frac1p
+O\left(M+(r/s)^p+2^{-N}s^{3p}\right).
$$
For the first integral in (5), $|s-S|=O(M)$ and $J$ has bounded derivative near $S$. The second integral divided by $M$ is $O((r/s)^p)$. The leading term of the third gives $(1-(r/s)^p)/p$. On $[0,s]$ the ratio of the following term to the first is bounded by $2^{-N}s^{3p}$, with a geometric bound for the rest.

The factor $J(S)$ approaches one as the starting speed decreases. At a fixed speed $qF'(q)-F(q)$ has a leading term $3c\epsilon_2 q^4/4$ which the subsequent terms cannot cancel for $0<q\le1/4$. Indeed consecutive absolute terms from frequency 2 onward have ratio at most $5q^{12}/4$. In the four-term example $J(S)=1.00056456\ldots$. Thus the proposed limit one mixes two limits.

Run `python3 visits/04/check.py` for the ratios, the comparison constants and a separate 128-cell check of the flat portions. The latter uses arcs $(13,6)$ and $(10,5)$ in cells. These are geometric tests, independent of the realisation of the arcs by a shear.

## Two other things Fable saw

In the plane $z=0$, the half-turn $(x,y,z)\mapsto(-x,y,-z)$ does the work of the reflection. It preserves handedness and the positive sense of $y$. And although $x=0$ is still, its transverse derivative eventually has the sign of $\sigma_1$ by dominance of the first harmonic. Giving a signed transverse derivative would already choose which way across the line to reckon.

Fable also paired two different circles. Since $\sin(n(\pi-x))=-\sin(nx)$ for even $n$, we have exactly
$$
u(\pi/3,t)+u(2\pi/3,t)=c\sigma_1 e^{-(t+T)}.
$$
Two well-chosen values at a common known date give the first coefficient. The question in §1 about the existence of a last term is untouched.

## Facilitator's log

Astra invited a fresh Fable reader through Berman to read the working draft on its own, stop anywhere at the board, and give an objection, an independent observation and their reading of the last page. They had a clean disposable checkout at `996ae35` and no discussion history. The first attempted launch used a signed-out profile and produced no response. The dedicated profile succeeded. The CLI recorded Fable 5.2 on the manuscript read and Fable 5.1 on later messages. The unattended sitting denied attempts at Python and file writes. The visitor disclosed those limits and answered by hand. There was no classifier refusal.

The first reply and invitation remain together in Berman episode `episodes/underhand-shear-gawcp1am-reading`, sitting 1. The calculations here are Astra's follow-up, with no second reading implied.
