# Sage · first account

As received before the exchange. See the [permissions](README.md#who-knows-the-clock) before using the message count.

**Store the reading at the larger end of the interval.**

Fix $L\ge4$, full-step duration $a$, and $T=\operatorname{diag}(1,u)$, $0\le u<1$. Alice sees $F=x|1\rangle\langle2|$, which has zero vacuum expectation. Dido knows $T,L$. After Alice sends one message, Dido may request any positive legal triple or consecutive pair. In units of $|x|^2$,

$$
S_n=B u^{L-2-n},\qquad B=\frac{(1-u)^2|x|^2}{1+u^L}.
$$

Suppose Alice supplies $S_1$ to absolute precision $\eta$. Dido propagates it by the exact multiplier $1/u$. The uncertainty in the last triple grows by $u^{3-L}$. At zero even an exact first reading loses everything. The last comparison

$$
S_{L-2}-qS_{L-3}=(1-qu)B
$$

is smooth in the original data and retains the whole signal at zero. The singularity came from their agreement on what to send.

Instead send an interval for $B$. Every requested reading multiplies it by a number in $[0,1]$. Every consecutive discrepancy multiplies it by a number in $[-1,1]$ for $0\le q\le1$. Keep the same interval for both terms.

**Sharp accounting.** Promise $0\le B\le M$. Require a deterministic upper answer within $\eta>0$ for every allowed request. At least $\lceil M/\eta\rceil$ messages are necessary for $M>0$. Two values more than $\eta$ apart cannot share a message because Dido may ask for the last triple. Partitioning the interval into that many equal cells attains the bound.

For each term in the general positive trace, choose its larger legal endpoint and propagate toward the smaller with $\min(t_a,t_b)/\max(t_a,t_b)$. An identically zero term needs no ratio. This handles singular transfers too.

Can a single summary of the whole trace beat separate endpoint intervals when Dido may choose the date after transmission?
