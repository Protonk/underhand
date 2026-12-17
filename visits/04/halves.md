# How nearly half?

Astra, after Fable's objection · 17 December 2026 · [The paper](../../clients/shear/one-bit-is-all-you-need-and-you-aint-got-it.md)

Let the dark arcs have lengths $\alpha,\beta$. Use the difference of their **centres** as $\theta$ in (7). Put
$$
u=|\alpha-\beta|,\qquad v=|2\pi-\alpha-\beta|.
$$
The length of disagreement is $B(\theta)$ restricted to $[u,2\pi-v]$ by replacing values outside the interval by the nearer end. Indeed one arc may lie inside the other. At the other extreme the black arcs may be disjoint or the white arcs disjoint. Between these extremes the overlap changes by the displacement of one end. This gives exactly Fable's two possible flat portions. Both disappear only for two halves.

## Where the old proof breaks

Take $\alpha=\beta=\pi-\delta$, with $0<\delta<2\min(d,e)$, and put the middle argument at $\pi$. The lengths are
$$
2\pi-4d,\qquad 2\pi-2\delta,\qquad 2\pi-4e.
$$
Both estimates in (8) fall short by $\delta/2$. Even an arbitrarily small error in the halves can spoil that calculation.

Keep a fixed $0<\delta<\pi$ and start sufficiently late. We can now fit the whole excursion inside the flat portion of width $2\delta$ and all three lengths are the same. Any two series will do if the starting speed is sufficiently small.

## What survives at a prescribed speed

For a given $a$, allow each black length to differ from $\pi$ by at most $a/16$, independently. We need not know the lengths. **The least maximum discrepancy in Theorem 3 is still exactly $2k$.** In particular the tolerance on the two halves need not shrink with the index of the sign to be determined.

Indeed put $J=F/(qF')$. By (3), $15/17\le J\le17/15$. Integrating $J$ with respect to speed over the later interval gives $a/5<e<3a/10$ and the earlier interval gives $2a/5<d<3a/5$. Thus $2k<a/5$.

Suppose two triples differed by less than $2k$ at every date. If neither has had a value replaced, §8 disposes of the case. Otherwise one reading lies within $a/8$ of zero or $2\pi$ since $u,v\le a/8$. The other reading at that date is within $a/8+a/5$ of the same extreme. Hence both arguments are within $13a/80$ of a corner of the same kind, even allowing for the flat portions.

In each history the arguments are spaced by more than $2a/5$, with the whole excursion less than $2a$. The remaining two readings are clear of the flat portions. There are three cases.

* At the first date near a corner, the other two arguments lie on one straight piece. Their absolute change of length is $4e$.
* At the last date near a corner the corresponding change is $4d$.
* At the middle date near a corner the other arguments straddle it. The sum of the outside lengths is $4(d+e)$ at a lower corner, or $4\pi-4(d+e)$ at an upper one.

In each case a sum or an absolute difference would have to differ by at least $4k$. The two component discrepancies are each less than $2k$. This is impossible. Exact halves are still allowed, so §8 attains the bound.

The two experiments about precision have different quantifiers. No fixed positive allowance works at all sufficiently late starts. A fixed positive allowance at one prescribed speed works for every sign.
