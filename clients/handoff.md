# Which side of the comparison?

Alice sees the first four numbers. Dido sees the last four.

$$
5206+a,\quad 1084,\quad 250,\quad 76,\quad 46+b .
$$

Each knows the central three, the time step, the transfer and the agreed price $q=1/5$. The two private numbers $a,b$ independently range over $[-1/16,1/16]$. Neither reader has the preparation. These are five consecutive readings of one periodic system.

Take successive differences twice. The three curvatures are

$$
3288+a,\qquad 660,\qquad 144+b .
$$

The [comparison](../CLAIMS.md#five-readings-in-either-order) asks whether $q$ times the sum of the outside two covers $1+q^2$ times the middle one. The surplus is

$$
H=\frac{a+b}{5}.
$$

Dido is to report whether the bill is paid. A tie pays it.

## Where a bit will do

With both endpoints present, keep one bit. The comparison is over. The other data can go if this is the only question. The bit certifies this appointment at the agreed price. A transfer bound takes a family of such appointments and further hypotheses.

Let Alice clear her desk first. For any $a<a'$ Dido can hold $b=-(a+a')/2$. The two correct replies are strictly opposite. Alice's message has to distinguish every possible first endpoint. Exempting ties would leave this one-way obstruction intact.

Allow them to converse. Use deterministic binary protocols with a public rule for who speaks next and when to stop. The parties have no other channel. Dido gives the verdict locally. If two inputs produce the same transcript, crossing their two private parts preserves that transcript. Induct on the turns. Each speaker still has the same private data and the same conversation so far as in one of the two original plays.

Run the conversation on the ties $(a,-a)$ and $(a',-a')$. If they share a transcript, Dido also accepts $(a,-a')$. For $a<a'$ that is wrong. The transcripts on the entire diagonal have to be distinct.

On $N$ ordered levels for $a$ and the reflected levels for $b$, the exact worst-case cost is $\lceil\log_2 N\rceil$ bits. A binary tree of depth $d$ has at most $2^d$ leaves. Sending the index attains the bound. On the real interval there are more ties than finite bit strings. Even unbounded finite conversations cannot settle every input.

[Handoff.distinct_transcripts](Handoff.lean) checks injectivity given the rectangle property and exact replies. The protocol argument and bit counts here are paper proofs.

## What an allowance buys

Let either reply stand when $|H|\le\eta$, for $\eta>0$. Rowan obtained the exact deterministic worst-case cost

$$
\left\lceil\log_2 K\right\rceil,\qquad K=\left\lceil\frac{1}{80\eta}\right\rceil .
$$

Split Alice's interval of width $1/8$ into $K$ cells. Dido can use the midpoint of the reported cell. Its error in $a$ is at most $5\eta$.

For $K>1$ place $2K-1$ equally spaced points along the interval, including the ends. The spacing exceeds $5\eta$ since $K-1<1/(80\eta)$. Run the protocol on those ties. One transcript cannot contain three of them. Cross the two outer first arguments with the middle second argument. Dido now owes opposite answers outside the allowance on identical evidence. At least $K$ transcripts are required. For $K=1$ a constant reply works.

## Where the five numbers came from

Fix a circle of twelve full steps and take dates two through six. For $s=2,3,4,5,6$ choose $0<t_s\le1$ with $t_s+1/t_s=s$. Use the record

$$
C_k=\sum_{s=2}^6 w_s(t_s^{k-6}+t_s^{6-k}).
$$

At these five dates the column for $s$ is

$$
(s^4-4s^2+2,\ s^3-3s,\ s^2-2,\ s,\ 2).
$$

The columns are polynomials of successive degrees at distinct arguments. Solve once for a change to the first entry alone and once for the last. In increasing order of $s$ the weights are

$$
w=(10,4,3,4,2)
+\frac a{24}(1,-4,6,-4,1)
+\frac b{12}(151,-454,552,-310,67).
$$

Throughout the square every weight is at least $7/64$. [Lean](Handoff.lean) checks this bound, existence of common multipliers, the positive reflected representation, all five samples and the surplus for all real inputs in the stated domain.

Sage realized the same square in the [finite trace](periodic.md). Set

$$
T=\operatorname{diag}(1,t_3,t_3,t_4,t_5,t_6),\qquad Z=\operatorname{tr}T^{12}.
$$

Use a real symmetric insertion. Couple the first coordinate to one copy of each $t_s$ for $s=3,\ldots,6$ with entry $\sqrt{Zw_s}/t_s^3$. Couple the two copies of $t_3$ to each other with entry $\sqrt{Zw_2}/t_3^6$. Leave every other entry zero. Each of the first four pairs supplies its indicated column. The last contributes $2w_2$ at every date. The top eigenvector is unique up to scale. The insertion has zero vacuum expectation and zero periodic mean.

On this very clock $t_3=(3-\sqrt5)/2>1/5$. Some of the windows pass anyway. Even a perfectly computed bit at this date leaves the slow mode in place.

This realization is a paper calculation. The preparation varies with the endpoints. Anyone supplied its entries has additional evidence. The lower bound prices a division of access to the readings.

[First accounts and cross-checks](../visits/02/README.md) · [Exact replay](windows.py)
