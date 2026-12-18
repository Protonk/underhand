# Three readings and a fourth

[§8b, How much simpler?](../../paper/one-bit-is-all-you-need-and-you-aint-got-it.md#8b-how-much-simpler) · [Exact checks](thirds.py)

Two circles are set once. They can be less than $10^{-18}$ radians out, and three **exact** readings can give the wrong third sign if we take the setting on trust. Here is a pair for which a fourth reading settles the matter.

Run at the root with Python 3.8 or later and the standard library.

```sh
python3 -m clients.shear.thirds
```

## The two accounts

Take the shear (1) through frequency four, time in units of the decay time of its first harmonic. Put $b=2\pi/3$. Use the relative signs of (2).

| Account | Abscissae | Signs at 1, 2, 4 |
| --- | --- | --- |
| I | $\pm b$ | $+,-,-$ |
| II | $\pm(b+\delta)$ | $+,-,+$ |

At each of the successive common speeds $1/32,1/64,1/128,1/256$ read the length on which two black semicircles disagree. Call the successive arcs of either circle in I $d,e,f$ and those in II $d',e',f'$. We may set the two initial colour differences separately. We leave them to the motion thereafter.

Write $u=\tan\delta/\sqrt3$. The following are strict bounds. A range in the first column means **every** setting in that interval.

| $10^{20}u$ | Difference | Lower bound | Upper bound |
| --- | --- | ---: | ---: |
| 54 | $e-e'$ | $2.50\times10^{-27}$ | $2.51\times10^{-27}$ |
| 55 | $e-e'$ | $-1.30\times10^{-26}$ | $-1.29\times10^{-26}$ |
| 54 to 55 | $d-d'$ | $5.51\times10^{-20}$ | $5.52\times10^{-20}$ |
| 54 to 55 | $f-f'$ | $-5.37\times10^{-26}$ | $-5.18\times10^{-26}$ |

Somewhere between the first two settings $e=e'$ by continuity. Here $0<\delta<\sqrt3\,u<10^{-18}$. Begin at differences $d'-d$ and $d-d'$. The first readings agree by reflection. At the second both arguments of $B$ are $d+d'$, at the third both are $d+d'+2e$. The fourth arguments differ by $2(f-f')$ and both lie between zero and $\pi$. The lengths differ by more than $2\times10^{-25}$ radians.

The example concerns two accounts. Theorem 4 in the paper is a uniform statement for sufficiently late signs.

## Reproducing the bounds

Put $c=\sqrt3/2$ and $z=q\sin(b+\delta)/c$. The double and quadruple angle formulae give the speed

$$
c\left(\frac z2-\gamma_2\frac{z^4}4\pm\gamma_4\frac{z^{16}}{16}\right),
\qquad
\gamma_2=\frac{(1+3u)(1+3u^2)}{(1-u)^3},
\qquad
\gamma_4=\frac{(1+3u)(1-6u-3u^2)(1+3u^2)^6}{(1-u)^{15}}.
$$

Use $u=0$ and the minus sign in I. In II bound each positive factor separately at the ends of the interval. Both weights lie between $1/2$ and $2$. On $0\le z\le1/4$ the derivative after removing $c$ is at least $1/2-2/64-2/4^{15}>0$, and the speed at the right end exceeds $1/32$. These facts hold also for the two bounding curves.

Bracket each root by 128 rational bisections, squaring positive quantities to compare with the target. The higher curve reaches a given speed at a smaller $z$. Integrate the lower curve over the inner interval of possible endpoints and the higher curve over the outer interval, with measure $dz/z$. Enclose $c$ by an integer square root. Only the intermediate value argument supplies the equality.

## Finite controls

* **Corners of the colour reading.** On 96 cells, try all 96 phases and all positive integral arc triples of sum below 12. The gain is twice the arc. Group the 15,840 histories by their four reports. In 2,640 pairs of distinct arc triples within the groups, at least one arc agrees. When only one agrees it is always the first or the last. Both cases occur.
* **Two placements.** Take all 364 unordered triples on twelve places, allowing repetition, and translate through one to five places. Integrate from $q=1/4$ to $1/8$. Use every initial segment through frequency eight and every sign list up to common reversal. Multiplying by $2^{207}$ puts the displacements in $\mathbb Z[\sqrt3]$. In all 27,300 trials both sums vanish exactly for the equal divisions.
* **The first impression.** Use a black strip $1/5 < x < 1/3$ and the address $(1,(\sqrt5-1)/2)/4$. All inverse addresses have $0 < x < 1/8$. For zero through 32 prior operations try a still sheet, one advance between looks, and the same advance with two steps of the address. Integer rows act on the original address. A rational enclosure of $\sqrt5$ settles every comparison. Reduction modulo three checks the exchange and restoration of the marks.
