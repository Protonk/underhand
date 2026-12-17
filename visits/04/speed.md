# One more reading for an unknown speed

Astra, after Fable's question · 17 December 2026 · [The paper](../../clients/shear/one-bit-is-all-you-need-and-you-aint-got-it.md)

Give us the two arcs themselves. Fable asked how many signs we could find if we knew that the speed had twice halved, but had forgotten its original value. **All the relative signs, and the original speed as well.**

Give us instead the lengths of disagreement of the black semicircles. **Four readings suffice. Three can fail.** Here the two halves are exact, the comparison of ordinates is fixed, and all lengths are in the units of (1). The common speeds are $a,a/2,a/4,a/8$ with an unknown $0<a\le1/32$. We keep the time unit of (1) but take no times. We are asking about identification from exact data.

## Two rates of decrease

Use $D_F(b)$ for the arc of a series $F$ from speed $b$ to $b/2$. There are two ways of increasing an arc. We may change the series or we may start faster. The increases behave quite differently on repeating the operation at half speed.

**Change the series.** If $F$ gives longer arcs than $G$, put $h(b)=D_F(b)-D_G(b)$. Then
$$
0<h(b/2)<h(b)/5.
$$
Indeed, if the first difference occurs at $N\ge4$, §8 gives the upper ratio $8(17/30)^{16}<1/5$. If $N=2$, the common polynomial is linear and $r/s=1/2$. In the proof of (4) the first integral divided by $M$, with the proper sign, lies between $3/4$ and $51/40$. The other two together cost less than
$$
\frac{17}{16}\left(\frac{6}{5\cdot16}+\frac14\right).
$$
The remainder exceeds $2/5$. Since the new $M$ is the old one divided by 16, the ratio is less than $(51/40)/(16\cdot2/5)=51/256<1/5$. The same bounds hold when adding the discrepancies on either side of the common polynomial.

In particular compare with the linear polynomial. Fable's $2D_F(a/2)-D_F(a)$ has sign $\epsilon_2$, or is zero for the polynomial itself.

**Change the speed.** Write $J(q)=F(q)/(qF'(q))$. For the two roots $S,R$ belonging to $b,b/2$ we have
$$
D'_F(b)=J(S)-\tfrac12J(R),\qquad
\frac{161}{510}\le D'_F(b)\le\frac{353}{510}.
$$
These are (3) and differentiation at both ends. Hence if $b'>b$, the increase on changing $b/2$ to $b'/2$ is at least $161/706>1/5$ times the increase on changing $b$ to $b'$.

Consequently two different series made to agree on the first arc by varying the speed will disagree on the second. For a fixed series the first arc already determines the speed. This proves the assertion about the two arcs.

## Four dates

More generally compare the successive arcs of two proposals. If one series gives longer arcs at equal speeds, the only possible compensation is to give the other the higher speed. The advantage from the series falls to less than a fifth at each step. The compensation retains more than a fifth. Thus the differences of successive corresponding arcs can change sign at most once, with at most one zero at the change. This includes the simple cases of a common speed or a common series by strict ordering, unless the proposals agree.

Write out the four arguments of $B$ in (7), adding the third journey. Do this for both proposals. Both lists increase, each through less than $\pi$ by the bound on the arcs in §6. Equal readings say that at each date the two arguments are equal or opposite modulo $2\pi$. Their sum increases through less than $2\pi$. Hence at most one date can have opposite arguments.

At three dates, therefore, the arguments agree modulo $2\pi$. Between the first and second, and again between the second and third, the total arcs must agree, since there is no room for a whole turn. That gives two disjoint consecutive blocks of differences each summing to zero. A list with the sign property just proved cannot do this. The proposals agree.

**Three dates.** Pick two different relative series and make their *second* arcs equal to the same sufficiently small positive number. This is possible by continuity and strict increase from zero. Their first arcs $d,d'$ differ. Start the arguments at $d'-d$ and $d-d'$. The first readings agree. Both arguments then reach $d+d'$ and advance equally once more. The first three readings agree exactly.

This recovers the scale of the initial speed within the given law. It leaves the apparatus responsible for recognising a halving.
