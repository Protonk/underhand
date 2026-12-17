# Where to round

Reading note, 16 December 2026. The outside results below are inputs from the two preprints. The short calculations with the moment matrix, the reset and the [window code](codes.md) are ours. No tensor theorem is assumed by the Lean library.

## Which price?

[Euclidean geometry in the asymptotic spectrum of tensors](https://github.com/openai/math/blob/main/preprints/Euclidean-geometry-in-the-asymptotic-spectrum-of-tensors-November-24-2026/paper.pdf), Theorems 1.1 and 5.3 and Proposition 5.2, especially pp. 23–26. A bit shared by two sites on a Euclidean flat has the price of the segment. Extend this pure shared label to three sites and the price becomes half the perimeter. For a label carried by a larger tensor the copying argument gives an upper bound on the increment. One must establish equality separately.

[Arithmetic tensor geometry](https://github.com/openai/math/blob/main/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf), §1.1–1.2. The new obstruction survives a specific combination of a small error in norm and a divisible integer error. In Corollary 1.2 the ratio of denominator bits to congruence bits must vanish, as must the relative norm error. Page 3 compares a diagonal and a sum of three terms with the same ranks across every cut and an unbounded separation in price. Appendix A identifies a class where the cut ranks **do** suffice. [We used it here.](codes.md)

[What has to stay the same?](rails.md) follows Figure 4 through the controller’s self-application, checks ChatGPT’s rank-five example and returns to the instrument question.

## The inventory of permissions in §16

**Changing the parameters.** Definition 16.1, p. 76, requires a value bound at every complex assignment. The parameter size restriction concerns the given assignment. These quantifiers have different jobs. At the end of §17.3, pp. 91–92, repeated read blocks use tied variables. Varying them independently would grant a different circuit.

**Changing the radix.** Lemma 16.2, pp. 77–78, rounds parameters very finely, keeps conjugates paired and replaces the radix in all their signed expansions by one variable. It truncates the resulting Laurent polynomial. The shorter output may have left the certified family. Interpolation expresses it as a sum of evaluations of that family. The number of terms costs something under (16.2). Taking powers makes the accumulated gap large enough to pay for the sum. This uses uniform bounds as the exponent defining the power varies.

Here is a finite version of the danger. Put

$$
V(t)=\begin{pmatrix}1&t\\t&t^2\end{pmatrix}.
$$

It has rank one at every complex assignment. Choose $t=2^{-m}$ for a positive integer $m$. Retain $m$ fractional bits in each entry by truncation. The bottom right entry becomes zero. The determinant is now $-t^2$. However small the change, the three readings $1,t,0$ violate the log convexity required of **every** symmetric half-step. [Sheets.erased](../Sheets.lean) checks the exclusion. Before truncation the scalar full step $t$ and unit preparation give the three readings exactly.

The shortened matrix is $V(0)+(V(t)-V(-t))/2$. Three evaluations of rank one recover something of rank two. Recovering a bound for a sum and recovering one admissible history are distinct tasks. In particular, testing log convexity after a write cannot justify the accuracy of the write itself.

**Choosing a common multiplier.** Lemma 16.3 and Theorem 16.4, pp. 78–81, trade freedom at selected places for tight constraints elsewhere. The joint denominator is counted once. The trace multiplier must meet the constraints simultaneously. The special embedding survives, its conjugate shares the work at a complex place, and the selected approximations must survive magnification by the multiplier. The proof spends accuracy on that last operation. A place here is an absolute value of a number field.

**Keeping the coefficients.** Theorem 16.7, pp. 81–85. The finite-place correction keeps the coefficient tensors in (16.11) fixed while lifting the scalars. The same coefficients have to be recovered by complex interpolation. In the example $b^2=a$ the two readings $U+bV$ and $U-bV$ give $U$ by averaging and $V$ by subtracting and dividing by $2b$. If each reading has absolute error at most $\epsilon$, the second answer can err by $\epsilon/|b|$, attained with opposite errors. The fixed chart stays off the discriminant. Its compact polydisc keeps the roots uniformly separated.

The base subset may depend on the requested precision. The bound on **all sheets** over that subset, the fixed family for that stage, and the bounds independent of the precision exponent permit the coefficient recovery. The [nearby multipliers](README.md#a-failure-at-every-width) deliberately approach one another. They test the expense of giving up separation. They are outside this use of a fixed chart.

## The last use of D

Figure 5 and §17.2–17.3, pp. 87–91. Moving the reset to $R$ lets the detouring part of $D$ leave for $T$ early. It still has to be there when the translation of $F$ is undone. A read along the detour sees a changing digit $z=u+\ell v$. A proposed next digit $w'$ implies a proposal $j=w'-z$. After both changes of basis the exponent is $(j-v)^2$. Only the right proposal survives the limit. The carry exceptions need their own corrections. This is an algebraic selection in a sum of transitions. It does not supply a causal observer with the next digit.

Here is a check of the advantage with **finite lengths**. Use the cluster starts in the drawing. Keep $O=(0,0)$, $T=(1,0)$, $P_A=(1/3,2\eta/3)$, $P_B=(2/3,\eta/3)$ and $R=(2/3-\delta,\eta(2/3-\delta)/2)$. Assume $0<\eta\le1/2$, $0<\delta\le1/6$. For successive displacements $u,v$ let $a=\|u\|$, $b=\|v\|$, $c=\|u+v\|$. Rationalizing twice gives

$$
D(u,v)=\frac{a+b-c}{2}
=\frac{\det(u,v)^2}{(ab+u\cdot v)(a+b+c)}.
$$

All denominators below are positive. Since $R$ lies on $OP_B$ and $P_B$ lies on $P_A T$, for an exact half split the saving per bit of $D$ and the extra charge per bit of $F$ are each one such half excess.

* For $R\to P_B\to T$, the absolute determinant is $\eta\delta/2$. We have $a\le5\delta/4$, $b\le5/12$, so the denominator is at most $4ab(a+b)<2\delta$. The saving exceeds $\eta^2\delta/8$.
* For $P_A\to R\to T$, the absolute determinant is $\eta\delta$. The first denominator factor is at least twice the product of the horizontal spans, hence at least $1/6$. The second is at least $4/3$. The charge is at most $9\eta^2\delta^2/2$.

The ratio of the added charge to the saving is less than $36\delta$. With at most $M$ bits of $F$ per bit of $D$, choose $36M\delta<1$. This verifies just the two affected routes at cluster starts. Lemma 17.1 also accounts for cluster widths, the auxiliary factor, uneven splits and corrections. The spectral price of the network, the number of significant bits to compute a price, and the number of states to continue a particular calculation each have their own hypotheses.

## Editions

The November PDF is dated 24 November. The December PDF is dated 9 December in the 11 December directory. SHA-256 in that order.

~~~text
7800f8d812fefb03a080baf10662fa905cb932aaa3da94c8897eb8477fc385e5
532b755b3da3966c6bcca40d8fc0ecbace19c87170c0ee0eb41456185f763a68
~~~
