# The price of the missing digit

Retain both ends of a window and the excess modulo eight.

| First | Middle | Last | Excess | Stored | Paid at one half? |
| ---: | ---: | ---: | ---: | ---: | --- |
| 6 | 1 | 6 | 10 | 2 | Yes |
| 6 | 5 | 6 | 2 | 2 | No |

These are curvatures. Both triples come from reflected records of period four. For either middle $y$, take $0<t<1$ satisfying $t+1/t=12/y$. Use the five readings $g(t^i+t^{4-i})$ with $g=y/(2t(1-t)^2)$. Taking second differences gives $(6,y,6)$. The margin is $6-5y/4$. [Sheets.reflected](../Sheets.lean) proves the construction for every $0<y<6$.

## What the next reader needs

Let $0\le x,y,z<M$ and $W=x+z-2y\ge0$. The message consists of $x,z,W\bmod M$. Since $W<2M$, one additional bit saying whether $W\ge M$ always recovers $W$, hence $y$. The table requires that bit in the worst case even if the reader only owes a yes or a no. For $M=2^k$, $k\ge3$, scale the two rows by $M/8$.

For two different possible middles $y<y'$ we must have $2(y'-y)=M$. Thus an odd modulus suffices unaided. On an even modulus the two candidates differ by half a turn. For a power of two this is exactly the top bit of the middle register. The wrap bit and the top bit distinguish the same two rows once the rest of the message is known. They need not have the same value.

If the reader has the promise $z\le2y$, then $0\le W\le x<M$. The residue is already exact. The same holds with the ends exchanged. The promise has to come from somewhere. In the table only the lower row meets it. [two_lifts and triangle_lift](../../Underhand/Lift.lean) check the integer arguments. This modulus bounds the counts. The [word width](README.md) counts significant bits and lets the exponent vary. In the lower row, doubling five gives ten. Ten still fits three significant bits. Storing it modulo eight gives two.

## What the code costs

Here we use **all** modular words. Fix an offset $h$ and consider

$$
C_j(h)=\{(x,y,z)\in(\mathbb Z/M)^3:x+z-jy=h\},\qquad j=1,2.
$$

Each is a translate of a subgroup. Associate to it the tensor obtained by summing the basis triples for its words. Place the three registers at fixed points $A,B,C$ on a whole Euclidean flat, in that order. Use the same placement for both codes.

The input from [Arithmetic tensor geometry](https://github.com/openai/math/blob/main/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf) is Appendix A, Theorem A.1 and Lemma A.4 through Proposition A.5, pp. 92–96. The following application is ours.

Each code has $M^2$ words. Each single register ranges over $M$ values. Either pair containing the middle has $M^2$ possibilities. For the outside pair there are $M^2/d$ possibilities, where $d=\gcd(j,M)$, since the image of multiplication by $j$ has size $M/d$.

Read the registers in any order. If the middle is last, the successive numbers of choices are

$$
M,\quad M/d,\quad d.
$$

In either other position of the middle they are $M,M,1$. For $j=2$ and $M$ a power of two, the middle, read last, can supply its high bit locally. The two previous symbols are needed to decode the rest of it. Changing the order moves a bit from one read to another. The high bit remains a free local choice at the middle. What disappears is its binding to the ends.

Put $l=\log_2 M$, $e=\log_2 d$. The cut ranks from (A.7), in bits, are $l,l-e,l$ for isolating $A,B,C$ respectively. Compare a product of a common label of size $M/d$ at all three sites and a label of size $d$ shared only by the ends. Its three cut ranks are identical. Both are code tensors, so (A.6) prices them equally. Write $s=(AB+BC+AC)/2$. Then

$$
H(C_j)=(l-e)s+e\,AC,\qquad
H(C_1)-H(C_2)=\log_2\gcd(2,M)\,(s-AC).
$$

One can see the increment directly in A.5. In a Gaussian projection where $B$ comes last, $e$ bits move from the second projection to the last. The price reduction is their projected separation times $e$. In every other order the reduction is zero. Averaging with the paper's normalization gives the same formula. Ties in projection contribute no extra length.

For even $M$ the reduction is **half the excess of the detour over the chord**. At a fixed placement with $AB=BC=6$ and $AC=10$, the two prices for $M=8$ are 33 and 32. More generally, when $X,2Y,Z$ form the triangle of the window, choose $AB=X$, $AC=2Y$, $BC=Z$. The price difference is exactly $W/2$, the quantity computed in half units by [Word.detour](../../Underhand/Arithmetic.lean).

This last substitution compares two full codes at one chosen placement. The quotation applies to every offset. It cannot identify the row that sent the message. In fact the two rows above lie in the **same** coset. A promise cutting down the permitted histories can destroy the subgroup hypothesis. The recovery proof still applies.

[Finite check](windows.py) groups rows by their continuation sets, checks disjointness of distinct sets and counts them across all three cuts, for every offset and every modulus from 2 through 32.
