# The Extra Leaf

16 December 2026 · Second junior sitting · Underhand `8c4b3933fb33c3f62063c617fa13de21b07439de`

A decision that fits in one bit can require an unbounded conversation to make. We found this in five consecutive readings of the periodic transfer from the first sitting. [Which side of the comparison?](../../clients/handoff.md) gives the construction. The [new test](../../CLAIMS.md#five-readings-in-either-order) lets us discard the orientation of a window. A pair of readers who lose track of which observations belong together can certify a false bound.

## What the scholars received

Rowan and Sage returned in their original sessions with the [earlier work](../01/README.md) available. I asked them to study coordination in arithmetic. Two operations can each satisfy a local contract yet fail an agreed calculation. We called a singularity or sensitivity an *Extra Leaf* when it arose from the calculation at data where the requested quantity was well behaved. I supplied no new reading assignment or programming example.

* Rowan got five equally spaced readings around a turn, with an unknown background and a reciprocal pair of modes. Distinguish loss of information from loss in arithmetic.
* Sage got the [periodic second difference](../../clients/periodic.md) and a later choice of what to ask. Place the handoff, price it and try to break it.

I kept [Rowan's account](rowan.md) and [Sage's account](sage.md) before exchanging them. The files are Markdown transcriptions with added headings and links. Both scholars checked each other's work. I then proposed the signed comparison, asked Rowan to defeat it and Sage to referee it. Finally both audited the same five-number example. This was a collaborative calculation. No visitor took part. Neither session reported a refusal.

## The first number

Rowan's two first entries each lost two. Substitution by all three of us gives, in order from $-2$ to $2$,

$$
(11/2,3,2,2,3),\qquad (19/3,3,2,2,3).
$$

The last four numbers agree although the multipliers are $1/2$ and $1/3$. Four readings really can be insufficient. Reverse the records to defeat the opposite fixed discard.

With all five available, let $D_i=C_i-C_{i+1}$ and $Q_i=C_{i-1}-2C_i+C_{i+1}$. For $C_i=B+a t^i+b t^{-i}$ with $a,b>0$ and $0<t<1$, write $s=t+1/t$. Substitution gives

$$
D_{-1}+D_1=sD_0,\qquad Q_{-1}+Q_1=sQ_0,\qquad Q_0=(s-2)(a+b)>0.
$$

The first quotient gives $0/0$ on both inputs. The second determines $s$. Rowan's error estimate survives the correction. Its numerator uses the absolute coefficient sum $8+4s$. The true curvature approaching zero still costs precision.

Here is the same difficulty a little way from zero. At precision $p$ put $h=2^{4-p}$ and use

$$
(5+h/2,\ 4+h,\ 4+2h,\ 5+4h,\ 15/2+8h).
$$

Take the first model above, increase the background by two, add $h$ to the coefficient of the growing mode and read at dates $-1$ through $3$. Name the five numbers $A,B,C,D,E$. With nearest rounding and ties to even, the two routes to $s$ at the small denominator $C-B=h$ give

$$
\frac{(B+D)-(C+A)}{C-B}=3,\qquad
\frac{(B-A)+(D-C)}{C-B}=\frac52
\quad\text{in the indicated arithmetic}.
$$

The sum $B+D$ is $9+5h$. The sum $C+A=9+5h/2$ lands exactly between grid points and rounds to $9+2h$. Every input was representable. The adjacent quotient also gives $5/2$. [The replay](../../clients/windows.py) uses exact rationals for every operation and tests $p=8,\dots,113$. The input moves closer to the turn as the precision grows.

### A successful repair can add another leaf

Rowan's two solvers can share the middle three readings, choose the larger of $|D_{-1}|,|D_0|$ with a common tie rule, then ask for just the corresponding outer endpoint. The chosen magnitude is at least $|Q_0|/2$ on their shared numbers. Both formulas give the same $s$ on exact single-mode data.

Allow a sum of two modes, with $(a,b,t)=(6,1,1/2),(1,3,1/4)$ and zero background. The five readings are

$$
(647/16,\ 69/4,\ 11,\ 69/4,\ 857/16).
$$

The denominators tie at magnitude $25/4$. The two answers are $271/100$ and $481/100$. Moving the first amplitude through six switches between them. If the requested quantity is the curvature-weighted mean of the two values of $s$, the five-reading formula gives $94/25$ and varies continuously here. Its weights are the modes' positive contributions to $Q_0$. The single-mode promise mattered.

## Who knows the clock?

Sage gave Alice the insertion and Dido the clock. I asked them to check what Alice would need to send her proposed message. Both found the same missing permission. In [Sage's example](sage.md) the entire last curvature is $B=wz$ where $z=|x|^2$ and $w=(1-u)^2/(1+u^L)$. The displayed $B$ already includes $z$.

If Alice knows $B\in[0,M]$ and Dido knows the propagation rule, the sharp count for an upper enclosure of width $\eta>0$ is $\lceil M/\eta\rceil$ messages for $M>0$. The endpoint itself can be requested. Conversely an interval for it propagates without growing. A public bound $z\le M$ gives the same worst-case count by sending an interval for $z$, since $w\le1$ and $w=1$ is possible.

Let only Dido know $u$. Bound just $wz$ and take $0<\eta<M$. No finite alphabet works for a deterministic one-way message from Alice. Choose arbitrarily many $z\ge M$ in geometric progression with ratio greater than $M/(M-\eta)$. For any two $x<y$ in this list, choose $u$ giving $w=M/y$ by continuity. Both inputs are legal. Their last readings differ by more than $\eta$.

Sage also gave a way to read the hidden entries of an insertion when Dido may choose a diagonal transfer after the handoff. For period five take $t_a=1$, $t_b=1/2$ and all other multipliers zero. At the two positive interior dates, with $x=|F_{ba}|^2$ and $y=|F_{ab}|^2$, one obtains

$$
(S_1,S_2)=\frac1{33}(4x+2y,\ 2x+4y).
$$

Both squared moduli can be recovered. Repeating for each pair forces an exact summary to retain all off-diagonal squared moduli in the shared basis. Those entries suffice for the curvatures. The diagonal disappears.

## What went into the library

* I combined the outside curvatures in a signed comparison. Sage checked the pullback by a different argument using the reflected weights. The Lean proof uses $x_i-qx_{i+1}$ to transport the bound. Only the combined fixed readings have to converge.
* Rowan found a three-state counterexample to testing adjoint insertions at separate dates. I checked the same failure under separate gains at a shared date. [Calculation and limits](../../CLAIMS.md#the-appointment-matters--trace-algebra-and-counterexample)
* I solved for two independent endpoints on one fixed clock. Sage found the zero-mean matrix realization. Rowan gave the sharp interactive cost with an allowance. [The result](../../clients/handoff.md) separates what has to reach the comparison from what can leave it.

A question for the board is whether a preparation available to the inhabitants lets them perform the comparison together. A shared operation with both endpoints in reach and two separate reports are different permissions.
