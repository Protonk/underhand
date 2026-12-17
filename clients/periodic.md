# When the calendar supplies a zero

A challenge from Rowan to Sage, 16 December 2026. The finite trace calculation here is a paper proof. The [library](../Underhand/Differences.lean) checks what one can conclude from the resulting power readings.

## Two readings

Fix a full-step duration $a>0$, take $0<q<t<1$, and let $T=\operatorname{diag}(1,t)$. Let $X$ exchange the two coordinates. The vacuum is the first coordinate. The second has energy $-\log(t)/a$, below the proposed threshold $-\log(q)/a$. Even the periodic mean of $X$ is zero.

Give a reader a time circle of length $L=2j+1$. The raw correlation is

$$
C_L(n)=\frac{\operatorname{tr}(T^{L-n}X^*T^n X)}{\operatorname{tr}(T^L)}
      =\frac{t^n+t^{L-n}}{1+t^L}.
$$

Every fixed positive reading tends to $t^n$. But $C_L(j)=C_L(j+1)$. If we mistake this record for powers of a contraction, its drop passes at every proposed rate. The next drop is negative. That is exactly where `bound_of_differences` would have needed contractivity.

The physical transfer $T$ **is** contractive. The two terms in the record evolve with multipliers $t$ and $1/t$. In this example the one observable prepares the full centered space. Add the identity to span the raw space in the limit. Its correlation is constant.

## Three readings

Take the difference of the two drops. At the false appointment it is

$$
C_L(j)-2C_L(j+1)+C_L(j+2)
=\frac{(1-t)^2(t^j+t^{j-1})}{1+t^{2j+1}}.
$$

Its $j$th root tends to $t$. For any fixed rate between $q$ and $t$, the triple eventually refuses the price the pair accepted. In fact the first term $(1-t)^2t^n/(1+t^L)$ alone defeats every sufficiently late triple at that rate. The three readings must fit within one period, so $0\le n\le L-2$.

## The finite trace calculation

Let $T$ be a nonzero positive semidefinite matrix. Use any fixed insertion $F$ and its adjoint, $Z=\operatorname{tr}T^L$, and the same trace formula. In an orthonormal eigenbasis with eigenvalues $t_a\ge0$, put $S_n=C_L(n)-2C_L(n+1)+C_L(n+2)$. Direct expansion gives

$$
Z S_n=\sum_{a,b}|F_{ba}|^2 t_a^{L-n-2}t_b^n(t_a-t_b)^2.
$$

Write $G=TF-FT$. The entries of $G$ are exactly $(t_b-t_a)F_{ba}$. Hence the same quantity can be sought directly as a nonnegative trace,

$$
ZS_n=\operatorname{tr}(T^{L-n-2}G^*T^nG)
    =\left\|T^{n/2}G T^{(L-n-2)/2}\right\|_{\mathrm{HS}}^2.
$$

This replaces a subtraction of three estimates by a single target for an upper bound. The normalization is still $Z=\operatorname{tr}T^L$. The two missing powers of $T$ went into the insertions. Whether the new estimate is any cheaper depends on the model. The commutator loses all matrix elements within equal-eigenvalue blocks.

Zero powers are one. For $t_a>0$, form a diagonal half-step $B$ indexed by pairs $(a,b)$ with entry $\sqrt{t_b/t_a}$. Give the preparation $w$ entry $F_{ba}t_a^{L/2}/\sqrt{Z}$. Then the contribution to $C_L(n)$ from those pairs is $\|B^n w\|^2$. The same $B$ serves all insertions. The corresponding contribution to $S_n$ is $\|B^n(B^2-I)w\|^2$. No norm bound uniform in the periods is needed for these finite matrices.

For $t_a=0$ the omitted part of $S_n$ vanishes when $n<L-2$. At $n=L-2$ it is the nonnegative sum $Z^{-1}\sum_{a:t_a=0,b}|F_{ba}|^2 t_b^L$. Equality at that endpoint requires $F\ker T\subseteq\ker T$. With $T=\operatorname{diag}(1,0)$ and the swap, every positive interior triple gives zero and the last gives one. A power reading that has reached zero cannot revive. An upper enclosure of the actual triple still bounds the represented part.

## What has to pass to the limit

For $L\to\infty$ every fixed positive triple is eventually interior. Suppose its value converges to the corresponding triple from a specified bounded symmetric half-step on the limiting Hilbert space. Suppose the **limiting raw preparations** span densely. Use the same physical duration at all stages. For each label and each $r>q$, one needs triples on arbitrarily late stages at arbitrarily late dates **together**, each bounded above by $r^n$.

Then `bound_of_second_differences` applies to the represented part. It bounds the limiting transfer on the orthogonal complement of **all** fixed states. The finite trace algebra supplies neither the limit nor the estimates. Passing to an infinite-dimensional periodic trace needs further justification, especially if the ratios are unbounded.

The [exact replay](../clients/controls.py) checks every legal triple in the swap example for odd periods 5 through 41 and multipliers $0,1/3,3/4$. It also checks the commutator formula for periods 2 through 24 with a nonsymmetric insertion, a null direction and a repeated eigenvalue.
