# When did the digit end?

16 December 2026 · Rowan, Sage, Astra and a separate visit from Fable · Underhand `79b1896d7424c241d068a8ffb88129c7b10af62d`

Adam suggested that a convergent might be a place to pause in the arithmetic. We tried handing one over. The hardest job belonged to the person who had to say *now*.

* [Rowan](rowan.md) took the reduced fraction and the date it was first certified. [Sage](sage.md) took the denominator and a clock that goes round. The returning scholars worked separately. Astra kept their first accounts before they read one another and asked them to challenge the permissions in each other's clocks. [What the clock may print](stamps.md) records the cross-checks.
* Astra proposed a clerk who has to announce the event as it happens. Giving the clerk an extra day removed the entire memory bill in our first example. [The cost of saying now](#the-cost-of-saying-now) gives Sage's extension that withstands any fixed delay.
* Fable read the published Landfall essay alone and chose [a different question](rulers.md). If the same repair always works, how much choice did we have in the ruler? Between us we found a rigidity result and a ruler with a bend invisible to infinitely many tests. [The visit](visit.md) records the first account and its correction.

This is an arithmetic investigation of how observations can be made at agreed times. It supplies no transfer or spectral estimate.

## What a fraction remembers

Take the numerical example $615/2048$ in [Peter Shor's continued fraction notes](https://math.mit.edu/classes/18.095/2024IAP/L5N.pdf). Reflect it about $3/10$. Stop both calculations at that convergent.

| Input | Distance to the stop | Completed digits | Predecessor | Next digit | Next convergent |
|---|---|---|---|---|---|
| $615/2048$ | $3/10240$ | $3,3$ | $1/3$ | $33$ | $100/333$ |
| $3069/10240$ | $3/10240$ | $3,2,1$ | $2/7$ | $33$ | $101/337$ |

We added the second row. The two inputs are rational samples strictly inside the relevant cells. Only the indicated prefixes are used. Dido gets the stopped value and later the new digit. The identical approximation errors would do her no good.

Now keep time as in Landfall, [*There and Back Again*, §§6.2–6.3](https://github.com/Protonk/landfall/blob/0ae637a90ae33828bc557e74b4085e2343cd1427/papers/there-and-back-again/THERE-AND-BACK-AGAIN.md#62-the-next-informative-question). An irrational rate $0<x<1$ sends the increment of $\lfloor nx\rfloor$ at each tick $n$. Starting with $0/1,1/1$, examine the bit at the sum of the two endpoint denominators. Replace the left endpoint on a one, the right on a zero, by the mediant. Repeat. Prepend one implicit zero to these selected bits. The run lengths are the continued fraction digits. The first letter of a new run closes the preceding digit.

A convergent $p/q$ in the open unit interval enters the bracket at $q$. With predecessor $r/s$ it first earns its certificate at $T=q+s$. In the table the stop enters on day ten in both rows. **It closes on day thirteen in one and day seventeen in the other.**

Rowan's calculation gives $s=T-q$ and $ps-qr=\pm1$. Given $p,q,s$, both signs work only if $q$ divides two. At $1/2$ both certificates arrive on day three. Even an indefinitely long calendar of later closures can agree if we supply the same later digits. The bit *at* the closure separates the histories everywhere. A zero retained $p/q$ on the left and gives determinant $-1$. A one retained it on the right and gives $+1$. The determinant and $0<s<q$ recover $s$ and $r$. A supplied digit $k$ now gives $(kp+r)/(kq+s)$. The receiver has learned how to continue when given the next digit.

## Two readings of a clock

Suppose that Dido is told $p/q$ and two stamps, one made at entry, the other at certification. She sees no delivery time. Each stamp may be right or one day ahead.

If the clock has a single unknown offset throughout, subtracting the stamps gives $s$ exactly. Every stop except $1/2$ can be resumed. Even a very large constant offset cancels.

Allow a fresh offset on each occasion. At $2/(2m+1)$ the possible preceding fractions are $1/m$ and $1/(m+1)$. Both entry stamps can say $2m+1$. Both closure stamps can say $3m+2$, one a day ahead and one correct. The old ambiguity now reaches arbitrarily large denominators. For $m=2$ Dido sees $2/5$, day five, day eight. Append one. She owes either $3/7$ or $3/8$.

The two specifications give exactly the same guarantee about each reading taken alone.

## The cost of saying now

Give a clerk the exact day number for free and the daily bit, including today's. Past inputs and announcements are available only through the state the clerk retained. Require an announcement for each digit closure, no early or spurious announcements, and at most $D$ days' delay. The clerk is deterministic. These rules include the equipment that singles out the bit.

First restrict the job to the second closure for $x=1/(m+u)$ with $N\le m<2N$ and fixed irrational $1/2<u<1$. The first two ones fall on $m+1$ and $2m+2$. The second closure is on $2m+1$. At the close of day $2N$ any two calendars will show only zeros from the following day through the earlier deadline. Punctual service requires $N$ distinguishable states there. Allow one day of delay and the replacement clerk needs no note. Wait for the next one and report yesterday.

**For the full job, every fixed delay still requires unbounded memory.** Choose $b=2k+1>D$, $k\ge1$, and a single irrational $(1+D/b)/2<u<1$. Take the rates

$$
x_m=\frac{k(m+u)+1}{b(m+u)+2}
    =\frac{k}{b}+\frac1{bR_m},\qquad
R_m=b(m+u)+2,\qquad N\le m<2N .
$$

They all lie between a third and a half. The first four digits are $2,k,m,1$. If $Q_m=bm+2$, the third and fourth closures come at $Q_m+b$ and $T_m=2Q_m+b$. Take over after day $K=2Nb+2$. Every third closure has occurred. Its last permitted announcement comes by $K+D$, earlier than any fourth closure.

Compare $m<m'$. Throughout $K\le n\le T_m+D$,

$$
n/2<R_m<R_{m'}<K\le n.
$$

Thus $1\le n/R<2$ for each rate. Both cumulative counts are $\lfloor(kn+1)/b\rfloor$, since $kn$ and $b$ are integers. Even a clerk given the cumulative counts sees the same continuation through the earlier deadline. The two fourth closures are at least $2b$ days apart. An announcement required for the earlier one would be premature for the later one. Therefore the $N$ states at the cut must all differ.

For fixed $D$ this costs at least $\log_2 N$ bits in fixed-width storage. Remembering the two current denominators and last selected side suffices to mark the closures, in logarithmic space since neither denominator exceeds the current time. The sign that permits a restart fits in a bit. Picking out that bit is a growing computation.

## Checks

[Marker.lean](../../clients/Marker.lean) starts with the explicit counts and dates, allowing general numerator $p$ and preceding denominator $s$ in place of $k$ and $2$. `Causal` requires equal states and equal subsequent counts through a date to give equal decisions there. `OnTime` imposes just the two obligations used above. `Marker.states` proves the lower bound for any finite state type. The digit identification and the upper bound are paper arguments. Landfall's [digit closure result](https://github.com/Protonk/landfall/blob/0ae637a90ae33828bc557e74b4085e2343cd1427/formal/Arithmetic/CarryRateDigits.lean#L120) is a separate development.

`python3 visits/03/clock.py` reads actual carries for both finite names of every interior reduced fraction through denominator 40, with next digits 1, 2 and 5. It checks the table, the offset witnesses through $m=32$, and interior rational samples for delays zero through twelve at $N=1,2,5,11$. The rational samples stop before terminal ties. `./scripts/check.sh` also builds, replays and audits the client.
