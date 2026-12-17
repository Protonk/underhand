# The Road That Reports

*Working draft · 17 December 2026*

**Abstract.** The post sends a copy of a letter along every road. We give Dido two places in the street in which to write each answer. Two calendars call for the same number of reports in every eight places. With the same instructions for all the remaining places, one calendar gives a spectral gap and the other none. We determine which calendars guarantee a gap.

> Where does Dido put the answer when the question concerns the whole street?

## 1. The second road

Number the houses $0,1,2,\ldots$ and put the post office at 0. Between successive houses lay either one road or two. A letter at a house sends one copy along each road out of it, including the road by which the letter came. The old letter has done its work. The roads may be used in either direction.

Send one letter from the office. Let $R_n$ be the number there after $2n$ moves. Include letters which have been home before.

| Moves | 0 | 2 | 4 | 6 | 8 |
| --- | ---: | ---: | ---: | ---: | ---: |
| One road everywhere | 1 | 1 | 2 | 5 | 14 |
| One road twice, then two everywhere | 1 | 1 | 2 | 8 | 56 |

At six moves we have time to reach the third house and come back, provided we go straight out and straight home. One itinerary in the first line of the table has acquired four ways of being carried out in the second.

Let $w_i$ be the number of roads between houses $i-1$ and $i$. Supposing the first $n-1$ widths known, reckon the returns $K_n$ in $2n$ moves with the street stopped at house $n-1$. Then

$$
R_n-K_n=(w_1w_2\cdots w_n)^2.\quad (1)
$$

For the letters we have omitted there is no time for a second change of direction. On the way home the choice of roads is quite independent of that on the way out. This proves (1) and gives us $w_n$.

Every further reading discloses one further width. The post office need never move.

### Who closes the count?

We can obtain $R_n$ without an appointment for the last delivery. Send a request for $2n$ moves. A house with a positive allowance sends a request for one less along every road. It owes the sum of the replies. With no allowance left it replies one at the office and zero elsewhere.

A house knows its own roads. Give each request a place for each reply, including a zero. Return each reply to its own request, once, with arbitrary finite delay. The tree is finite. From the leaves upwards every account closes. One may amalgamate equal requests if one also restores their multiplicities. We pay for the places, the allowances and the additions.

<!-- page break -->

## 2. A comparison we may finish

Has the number of returns more than quadrupled? At the third comparison in the second street we have eight against four times two. At the next we have fifty-six against thirty-two.

Once the answer is yes, it will always be yes.

Write $B$ for the symmetric matrix with $w_i$ in the two places joining $i-1$ and $i$, and zeros elsewhere. Write $o$ for the unit vector at the office. Counting the two halves of a walk gives

$$
R_n=\langle o,B^{2n}o\rangle=\lVert B^n o\rVert^2.
$$

In particular, if $D_n=R_{n+1}-4R_n$, then

$$
D_{n+1}-4D_n=\lVert B^{n+2}o-4B^n o\rVert^2.\quad (2)
$$

Expand the square. Its middle term is $-8R_{n+1}$. This is the whole argument.[^defect]

A clerk charged solely with this comparison may replace the two counts by a single affirmative answer as soon as the excess is positive. The clerk of §1 would lose the street by doing so.

### A common unit

Four roads can leave a house. Put $A=B/4$ on the square-summable sequences, counting a move as a half-step. We use $T=A^2$ for a full step on every street. The new reading is

$$
c_n=\lVert A^n o\rVert^2=R_n/16^n.
$$

In these units the comparison asks whether $c_{n+1}>c_n/4$. A failure of the proposed factor $1/4$ leaves other factors below one to be tried.

In fact **the reading tends to zero on every street**. There are at most $\binom{2n}{n}$ ways to choose the outward moves and at most $2^{2n}$ ways to perform the moves once chosen. Thus

$$
c_n\le 4^{-n}\binom{2n}{n}
=\prod_{j=1}^{n}\left(1-\frac1{2j}\right)\longrightarrow0
$$

by the divergence of the harmonic series.

How much may we infer from the disappearance of the letter?

[^defect]: The general square identity is [Underhand, *Cutoffs*, theorem defect_eq_sq](https://github.com/Protonk/underhand/blob/b486c6011ff0a5b7e6b8e5c2ddc42c00ee08aaef/Underhand/Cutoffs.lean#L20). Here we have used it before the change of unit.

<!-- page break -->

## 3. The length of an uninterrupted run

Call $1-\lVert T\rVert$ the gap. We ask for a positive margin below one, on this street, common to all preparations. The origin and the unit are fixed. No vacuum vector is removed.

**Theorem.** *There is a gap if and only if the runs of double roads have bounded length. In the absence of a gap, even at the office* $\lim c_n^{1/n}=1$.

The two weighted shifts making up $B$ each have norm at most two. Thus $B$ is bounded and self-adjoint, $\lVert B\rVert\le4$ and $\lVert T\rVert=\lVert B\rVert^2/16$.

Suppose first that no more than $L$ consecutive widths are two. Put $w_0=0$. For any finitely supported $u$ we have

$$
\begin{array}{r}
\displaystyle 4\lVert u\rVert^2-\langle u,Bu\rangle=\sum_{i\ge1}w_i|u_i-u_{i-1}|^2\cr
\displaystyle {}+\sum_{i\ge0}(4-w_i-w_{i+1})|u_i|^2.\quad (3)
\end{array}
$$

Cut the single roads. Each remaining piece has at most $L+1$ houses, counting a solitary house as a piece. At its left end $j$ the last sum pays at least $|u_j|^2$. Write each entry in the piece as this first entry plus the intervening differences. Cauchy’s inequality bounds its squared modulus by $L+1$ times the sum of the squares so used. Sum over at most $L+1$ entries. No two pieces charge the same square.

Thus (3) is at least $\lVert u\rVert^2/(L+1)^2$. Alternating the signs of $u$ reverses the sign of its pairing with $Bu$. By density and self-adjointness,

$$
\lVert B\rVert\le4-(L+1)^{-2}.
$$

Conversely take $l$ consecutive double roads beginning at house $j$. Restrict the walk to these $l+1$ houses. Their matrix has the eigenvector

$$
\sin\frac{(k+1)\pi}{l+2},\quad 0\le k\le l,\qquad
\lambda_l=4\cos\frac{\pi}{l+2},
$$

by addition of sines. Write $\alpha_l>0$ for the first coordinate after normalization. The number of restricted returns at the left end in $2n$ moves is at least $\alpha_l^2\lambda_l^{2n}$, by projecting the half-walk onto this vector.

Go straight there and back by one chosen road at each crossing. Hence $R_{n+j}\ge\alpha_l^2\lambda_l^{2n}$. With the piece held fixed let $n$ tend to infinity. The lower limit of $c_n^{1/n}$ is at least $\lambda_l^2/16$. Now take arbitrarily long pieces. Since $c_n\le\lVert T\rVert^n\le1$, both assertions follow.

<!-- page break -->

## 4. Where shall we put the answer?

Write 0 for a single road and 1 for a double road. Give Dido a group of widths, already laid. She must say whether the number of double roads from the office is odd. Write her answer as a further width. Count it too.

If the earlier parity is $p$ and the answer $b$, we require

$$
b=p+b\pmod2.
$$

There are two answers if $p=0$ and none if $p=1$.

Give her two consecutive places for the answer. Both must give the parity through the *end* of the pair. Now

$$
b=p+b+b\pmod2,\qquad b=p.
$$

There is exactly one way to finish the group. Every letter can use the two widths just laid. We may supply another group and ask again, counting from the office as before.

### The receipt

Dido can lay them without seeing the street. From the start of the new group send a letter out to its far end and straight back. Allow every choice of road in both directions. If the group contains $h$ double roads, there are $4^h$ returns. The remainder on division by five is 1 or 4 according as $h$ is even or odd.

The group and its ends are supplied. Each request carries its direction and the number of crossings still owed in that direction. At the turn it reverses once. At home each completed trip contributes one. Close the sums as in §1, keeping only remainders. An account amounting to zero still owes a reply.

Read the last width of the previous pair, using zero for the opening at the office. Keep this answer on receipt of 1 and reverse it on receipt of 4. Dido walks to the far end of the group carrying this one bit and there lays the two widths accordingly. They contribute either no double roads or two. Thus the receipt remains right after the roads are laid. At the next departure the last road beside her gives the old answer. Although the two copies together add nothing to the parity, either copy by itself tells her where to begin.

Here is a test of what we have undertaken. Change one of the supplied bits, keeping the grouping and all the other supplied bits fixed. The answers from its group onwards must all reverse. We have changed one instruction. We have altered infinitely many roads.

Of course a change in finitely many roads leaves boundedness of the runs unaltered. A longest new run could only be made by joining finitely many old ones. The converse follows by undoing the change.

<!-- page break -->

## 5. Two appointments in eight places

Give Dido a single road and then double roads for ever. She is to enter two reports, each a pair, for every four widths supplied. Let her take the widths in groups of two and two, or one and three, repeated. Parentheses enclose the two places in which she writes.

| Groups | First four widths supplied | Next four | Thereafter |
| --- | --- | --- | --- |
| Two and two | $01(11)\ 11(11)$ | $11(11)\ 11(11)$ | As in the second block |
| One and three | $0(00)\ 111(11)$ | $1(00)\ 111(11)$ | As in the second block |

The first street has no gap. After the single road every width is two.

The second street has a gap for **every** choice of the supplied widths. A run of double roads cannot take in two successive pairs of answers. If it did, the intervening group, wholly double and of odd length, would have reversed the answer. The run can therefore contain at most the two places of one pair and the free places on either side. There are at most six double roads together. Six occur in the table, across the division between columns.

Change the first instruction on the first street. All the supplied widths are now double. Every pair of answers is $00$. There is a gap.

### Start afresh

Let Dido forget the answer just behind her. She writes the parity of the new group alone. She still writes twice. Use the same input as in the table.

With two and two she begins $01(11)$. Every later group is $11(00)$. With one and three she begins $0(00)$, and every subsequent group has an odd number of doubles. Every road after the first report is double.

**Both conclusions are reversed.** A Luna reader, trying §4 with groups of two and four against three and three, supplied the rule for this second experiment. The change consists in starting each journey with a clean account.

### How long must we listen?

Restore the reckoning from the office and return to groups of two. The listener at the office knows the grouping and receives the successive exact $R_n$ alone. She can discover each width in turn by (1). Give her any finite record from a legal street.

Keep enough complete groups to cover it. On one continuation supply only single roads. No run in the tail can exceed two. Or supply a group which makes the next answer 1 and thereafter supply only double roads. Every subsequent answer remains 1. In each case we have kept the entire finite record.

On the second continuation the gap is zero. On the first it is positive. This applies even if the record already contains a strict excess in (2).

The post can have finished one comparison for ever while it is still delivering the means of making another.

<!-- page break -->

## 6. Which calendars will do?

The dates in this question are places in the instructions. Our calendar gives the successive numbers of supplied widths between reports, beginning at the office. Each group is finite and nonempty. The list is infinite. There is no requirement of periodicity.

**Theorem.** *A calendar gives a gap for every input precisely when both of the following bounds exist.*

* *There is a bound on the size of a group.*
* *There is a bound on the number of consecutive groups of even size.*

Whenever every input has a gap, there is one positive lower bound for all their gaps on this calendar.

Suppose the bounds are $K,H$, respectively. Mark the pairs of answers entirely contained in a run of double roads. Any two consecutive marks have between them an even group, since the parity has remained odd. There are therefore at most $H+1$ marks.

A run which meets a double pair can be extended to include both places. At either end allow for a group of at most $K$ supplied widths. Thus

$$
L=2K+2+H(K+2)
$$

bounds every run, including one meeting no pair at all. Apply (3). The resulting common bound need not be the best one.

For the converse, if group sizes are unbounded give Dido nothing but doubles. If stretches of even groups are unbounded, arrange that **every answer is one**. In the first group supply one double and fill the remaining places with singles. From then on fill each even group with doubles and each odd group with one single and the remainder doubles. Each new group adds an even number of doubles. The answers remain one. An arbitrarily long stretch of even groups, omitting the first group if necessary, now gives an arbitrarily long piece without a single road. One input suffices.

### The same answers

Let every group have size two and let the first be $01$. In all later groups we may supply $00$ or $11$ as we please. Every answer on every such street is $11$.

With $00$ throughout the tail we have a gap. With $11$ throughout the tail we have none.

Even the receipts agree. The first is 4. Every later receipt is 1, for the double group gives sixteen returns and the single group one.

Give us every receipt Dido will ever get and every answer she will ever write. We still cannot say whether the street has a gap.
