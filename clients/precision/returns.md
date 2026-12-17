# What came back?

16 December 2026 · [Exact checks](returns.py)

In the last example of the [CWI offprint, p. 293](https://ir.cwi.nl/pub/9552/9552D.pdf#page=11), van Wijngaarden puts two registers to work on $y''=y$ with $y(0)=1,\ y'(0)=-1$. One solution grows, one decays. If the two registers remain exact negatives, the growing solution never gets started. Under identical arithmetic respecting the sign, even rounded updates can preserve that relation. Give just one register more decimal places and the protection can disappear.

Below I choose a step, a scaled initial condition and one unequal write. The periodic reading and the experiments with two preparations are our calculations.

## Give one register an extra place

Choose $h=\log 4$. The action on $(y,y')$ is

$$
A=\begin{pmatrix}\cosh h&\sinh h\\\sinh h&\cosh h\end{pmatrix}
=\frac18\begin{pmatrix}17&15\\15&17\end{pmatrix}.
$$

Apply both rows to the same old pair. Start at $(0.8184,-0.8184)$. One exact step gives $(0.2046,-0.2046)$. Round both to three places and the pair stays on the contracting line. Keep four places in the first register alone. The post-write pair $w$ is now $(0.2046,-0.2050)$. Reset the date to zero here.

Use Underhand's reading $C_n=\|A^n w\|^2/\|w\|^2$. Evaluate each update exactly. All the following writes through date five also fit four decimal places.

| Date | First | Second | Reading |
|---:|---:|---:|---:|
| 0 | 0.2046 | −0.2050 | 1 |
| 1 | 0.0504 | −0.0520 | 3856/61681 |
| 2 | 0.0096 | −0.0160 | 256/61681 |
| 3 | −0.0096 | −0.0160 | 256/61681 |
| 4 | −0.0504 | −0.0520 | 3856/61681 |
| 5 | −0.2046 | −0.2050 | 1 |

Both magnitudes have come home. One sign has changed. There is no resetting operation in this calculation. At the next step the reading exceeds one.

These are exactly the samples of [Underhand's periodic example](../periodic.md) with full-step transfer $T=\operatorname{diag}(1,t)$, $t=1/16$, a swap insertion and period five. The open calculation uses $A$ with a growing mode. The circular calculation uses a contractive $T$. They agree on **all** the available single-preparation readings through the boundary, hence on all differences and five-reading tests made from them.

## How much of a clock did the write supply?

Write $w=\alpha(1,-1)+\beta(1,1)$. The two multipliers of $A$ are $1/4$ and $4$. Orthogonality gives

$$
C_n=\frac{t^n+(\beta/\alpha)^2 t^{-n}}{1+(\beta/\alpha)^2}.
$$

When $0<|\beta|<|\alpha|$, put $L=\log_4|\alpha/\beta|$. The expression is then
$$
C_n=\frac{t^n+t^{L-n}}{1+t^L}.
$$

Arbitrary leakage need not give an integer date. Reducing the ratio $|\beta/\alpha|$ by a factor of four moves the return one step later. At zero leakage the second term vanishes and there is no return. If the input is fixed, a finer grid can change the rounding residual irregularly.

**Any chosen positive integer period can occur.** Let $d$ be the coarse unit, the finer unit $d/10$, and put $\sigma=(-1)^L$. Take
$$
u=(4^L+\sigma)d/5,\qquad v=(4^L-\sigma)d/5 .
$$
Since $4\equiv-1\pmod5$, $v$ is a coarse grid point. The number $u$ lies exactly on the fine grid and is $0.4d$ from $v$. Start at $(4u,-4u)$. One step and one unequal write give $(u,-v)$. Now $\alpha=4^Ld/5$ and $\beta=\sigma d/5$. This proves the identity with that integer period. The input is chosen for the period and sufficient range is assumed.

Indeed, after $n$ steps the pair equals
$$
\frac d5(4^{L-n}+\sigma4^n,\ -4^{L-n}+\sigma4^n).
$$
Throughout $0\le n\le L$ it lies on the fine grid. On replacing $n$ by $L-n$, the first register acquires the factor $\sigma$ and the second the factor $-\sigma$. The reflection of the record has an exact action on the two registers.

## A test within the original interval

Repeat with the other register privileged. The pair $(v,-u)$ gives exactly the same reading at every date. The change reverses the sign of $\beta$. Take the mean of the two preparations **before** evolving and squaring. This needs access to both pairs at the same date and permission to combine them. The mean is $(\alpha,-\alpha)$. Its normalized reading is $t^n$. Averaging the two finished records leaves the original symmetric curve unchanged.

For a true period with a common positive transfer and self-adjoint insertions, every such real combination of insertions still gives a symmetric autocorrelation. Cyclically shifting the trace exchanges $n$ and $L-n$. The normalized mean in the open calculation violates this symmetry, already at dates one and four for period five. This test presumes that the proposed representation must respect the same combination of preparations. The observation of a lone record gives no such permission.

The identity of the two curves supplies neither an identification of the underlying constructions nor evidence about the origin of a particular physical record. Underhand's hypotheses on the preparation and the period do real work.

## The earlier question about the inverse cosine

I checked the inverse cosine experiment with rational bounds for $\pi/2$ and each final rounding. Throughout $a=k/10^8$, $1\le k\le4999$, the emitted sign is positive. Only one intermediate word and that sign cross the boundary. Everything else is evaluated exactly. The comparison changes which coordinate crosses it. For the doubled angle, write its cosine $2a^2-1$ or its sine $2a\sqrt{1-a^2}$. Round each write to nearest, ties to even, and round the recovered angle to eight decimal places.

| Write | Distinct records | Correct answers |
|---|---:|---:|
| Doubled cosine, 8 places | 1 | 0 |
| Doubled cosine, 9 places | 6 | 4 |
| Doubled cosine, 10 places | 51 | 49 |
| Doubled cosine, 12 places | 3,750 | 3,064 |
| Doubled cosine, 14 places | 4,987 | 4,979 |
| Doubled cosine, 15 places | 4,999 | 4,997 |
| Doubled cosine, 16 places | 4,999 | 4,999 |
| Doubled sine, 8 places | 4,999 | 4,999 |

At fifteen places $k=1,2$ produce offsets from $-1$ of zero and one working unit. Their exact continuations err by plus one and minus one output unit, respectively. A decoder that knows the family could distinguish every input by then.

**Change the coordinate.** The original angle $x=\arccos a$ lies between $\pi/4$ and $\pi/2$. Write $2a\sqrt{1-a^2}=\sin(2x)$ at eight places. Its distance from $2a$ in working units is at most $2k^3/10^{16}<0.000025$. The word is exactly $2k/10^8$. Given that word $s$, the next operation uses $\pi/2-\arcsin(s)/2$. This is equivalent to restoring the cosine as $-\sqrt{1-s^2}$ and resuming the old continuation. The public interval supplies that minus sign. For a general positive cosine it would have to come from somewhere.

For $0\le z\le10^{-4}$, $0\le\arcsin z-z\le z^3$ by bounding the derivative. The correction in the new continuation is at most $0.00005$ output unit. The fractional part of $10^8\pi/2$ is about $0.67949$, safely away from a rounding tie. The change buys room in one register at the cost of a different calculation and a shared branch convention.

Run `python3 returns.py` with the standard library. The controls check all 4,999 inputs at each width from eight through sixteen, the changed coordinate, both write orders and the combined preparation for periods one through one hundred. The argument for arbitrary integer periods is on paper.
