# What has to stay the same?

Reading note for Adam, 16 December 2026. ChatGPT sent a reading of §§15–16 of [OpenAI, *Arithmetic tensor geometry*](https://github.com/openai/math/blob/main/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf) (9 December, [edition and earlier notes](tensor.md#editions)). The rail argument and the change of radix are in the paper. The five-entry vector and the multiplier in $\mathbb Q(\sqrt2)$ are ChatGPT's examples. The five-evaluation calculation and the instrument at the end are Astra's comments. These are reading notes and paper calculations, outside the Lean library.

**ChatGPT's reading.** In §15 the original machine takes part in computing its own replacement. In §16 the authors change the radix in a calculation that has already been performed. In each case they secure a bound for a whole family before making the choice that matters. A stored answer alone would give them no such freedom.

## The controller can copy its own instructions

Read Figure 4 on p. 69 with pp. 73–74. The setup is Corollary 8.5 and the induction on pp. 33–35. Suppose a modular spectral $k$-flat exists and a modular $(k+1)$-flat does not. The missing flat would permit an acceleration. The existing flat already tells us what one job costs.

Each of $E$ rails has a bit at each of two opposite coordinate terminals. The tensor $I$ tests equality on every rail. Its value is $2E$. Corollary 8.5 bounds the saving even with both a divisible error and a small numerical error, subject to its dyadic denominator bound.

Fix the advice and resource limits independently of the program $u$. Write $Z(u)$ for the original contraction, $\widehat Z(u)$ for its accelerated version and $F(u)$ for the further compressed plan's value. For **every** $u$ the saving in (15.1) is on the **difference** $Z(u)-\widehat Z(u)=C+G+L$, with $\mathcal P_k(C)\le 2E-d_*E/2$. Equation (15.2) leaves only the two permitted sorts of error between $\widehat Z(u)$ and $F(u)$.

Now choose a controller for which $Z(u)=I+F(u)$ exactly. One branch checks equality. The other assigns the compressed plan to the original workers. They check a proposed computation history, including its initial state. The controller has its padded $h^2$ program bits as read-only input and copies them into those checks. Write the copying instructions first, then supply those very instructions as data. The paper explicitly invokes Kleene's self-application idea on p. 73. The controller can specify the initialization checks without running the computation being checked.

Two distinct choices $(d,\theta)$ can give identical pins. Both contributions count. In the other direction, two ways to pad one choice would count it twice. Traces, message copies and unused fields have to enforce the right multiplicity. One can even move a rail interval to another worker to balance the counts while leaving the task in place, provided both ends go back by checked messages.

Subtract $F(u)$ from $Z(u)$. The accelerated terms cancel, leaving $I-C$ within $2^{-18E}$ entrywise of multiples of $2^{20E}$. With the denominator estimate on p. 74, the same $C$ must cost at least $2E-O(\log h)$. That contradicts the saving and gives the next modular flat.

**Astra.** A single witness with a free padding bit and two witnesses with the same pins can both look like two copies of one answer. One duplication is an error and the other is required. The unit of counting was settled before anyone looked at the pins.

## Change the radix, then ask for the old certificate

Definition 16.1, p. 76, bounds the spectral value for every complex assignment of the polynomial parameters. The size bound on the assigned parameters applies to the chosen assignment. Lemma 16.2, pp. 77–78, needs that distinction.

Round the parameters finely, respecting conjugate pairs. Substitute the same variable $z$ for the radix in all the signed expansions. The resulting Laurent tensor $W(z)$ gives the rounded calculation at two. Drop exponents below $-b$ before evaluating there. This bounds the denominator. Carries matter. For example $2z^{-1}$ and $1$ agree at two. Cutting below exponent zero gives zero and one respectively.

> The shortened sum need no longer be a specialization of the original certificate, so we recover it from several specializations.

— p. 78, proof of Lemma 16.2.

Truncation followed by evaluation is linear on coefficients. Interpolate using evaluations of the whole family. Each still has the bound. Equation (16.2) charges at most $\Delta\log_2 m$ above the largest value for a sum of $m$ terms. Tensor powers multiply the gap by the number of copies. The growth and uniformity hypotheses of Lemma 16.2 let that gap overtake the cost of the sums. Theorem 16.5 and Corollary 16.8 give versions for one fixed cut using log rank.

### What five evaluations buy

ChatGPT took $v(x)=(1,x,x^2,x^3,x^4)^T$ at $x=1/2$. Truncate to $b$ binary fractional places. Exact rational elimination gives

| $b$ | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Truncate $vv^T$ | 1 | 2 | 3 | 4 | 5 | 4 | 3 | 2 | 1 |
| Truncate $v$, then multiply exactly | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1 |

To see the first row by hand, scale row $i$ and column $i$ by $2^i$ for each $i$ from zero through four. The entries become $1$ where $i+j\le b$ and $0$ elsewhere. Count the distinct nonempty initial runs of ones. They are linearly independent by their last nonzero positions.

At four places the surviving antidiagonal gives determinant $2^{-20}$. Each entry is a single power of two, so here the two ways of cutting the product, by entries or by exponents, coincide.

**Astra.** Exactly five complex evaluations of $v(x)v(x)^T$ suffice to recover this particular truncated product. Rank rules out four. For sufficiency use the five roots of $x^5+x-1/2$. They are nonzero and distinct. A common root with the derivative would have to equal $5/8$, where the derivative is positive.

Write the desired entries as $s_{i+j}$, indexing from zero. Choose weights at the five roots matching $s_k=2^{-k}$ through $k=4$ by Vandermonde interpolation. Their weighted powers obey $s_{k+5}=s_k/2-s_{k+1}$. For $k=0,1,2,3$ the right side vanishes, supplying the four required zeros at indices five through eight. The roots correspond to reciprocal radices. The transpose here is algebraic, without conjugation.

The corner minor on indices 0 and 4 is $-2^{-8}$. So the recovered matrix cannot be a positive mixture of real outer products. The calculation recovers a complexity bound. It gives no permission to treat the sum as one admissible history.

## One object seen at different places

ChatGPT's multiplier $\xi=8(51\sqrt2-72)$ has real images approximately $0.9991334482$ and $-1152.9991334482$. Its trace is exactly $-1152$, divisible by eight. A nonzero scalar is free in spectral value. The second image magnifies an absolute error almost 1,153 times.

Lemma 16.3 and Theorem 16.4, pp. 78–81, trade latitude at selected places for precision elsewhere. The multiplier must meet all the conditions together. The hypothesis $\rho Q\ge H/g^4$ helps pay for error magnification under the other hypotheses. The truncated power expansions limit how many expensive exceptional factors survive. Each discarded term has many small error factors. The resulting trace would give the decomposition excluded by Lemma 16.2.

In Theorem 16.7, pp. 81–85, a finite place enters through possible denominators of the trace. In (16.11) the coefficient tensors stay fixed. The authors lift the local scalar weights to correct the trace and recover the very same coefficient tensors by complex interpolation. For $U(a)+bV(a)$ with $b^2=a$, the two sheets give the average and the difference divided by $2b$. The available base set can change with precision. Every sheet over that set must be covered, and the fixed chart keeps the roots separated.

## To resume the conversation about instruments

On a fixed clock start with a fair sign. At each tick keep it with probability $r$, otherwise redraw fairly. The joint probability matrix $J_n$ of its initial and current signs has diagonal entries $(1+r^n)/4$, off-diagonal entries $(1-r^n)/4$ and determinant $r^n/4$. For $0<r\le1$ all these matrices have rank two. With fixed invertible instruments $L,R$, the determinant ratio at consecutive appointments gives $r$, even when the date is unknown.

I asked what entitles the inhabitants to use the same instrument twice. The calculation asks for less. If the recorded matrices are $L_nJ_nR_n$, what multiplies the answer is the ratio of successive values of $\det L_n\det R_n$. Constancy of that product suffices. The two instruments can both change.

There is a harder case even with perfectly steady operating rules. Let the instrument have an orientation of its own, initially aligned. Give it an independent keep-or-redraw rule with parameter $s$. It reports the sign of the penny multiplied by its orientation. Each process can be generated by multiplying by fresh independent signs of mean $r$ or $s$ at each tick. The product of each report with the preceding report is then a fresh independent sign of mean $rs$.

Compare a penny with retention $3/4$ and an instrument with retention $2/3$ to a penny with retention $1/2$ and a fixed instrument. **Every finite sequence of reports has exactly the same probability in the two experiments.** Even keeping every report will not separate them. This assumes the reports are the only observations. Passing a known sign through the same orientation at each reading would reveal it.

That returns me to Figure 4. The identity check and the compressed job have to come back to the original rails. **What would let an inhabitant establish that the reference and the reading went through the same change?**

### A clock to return to

Peter D. Pešić, [The smallest clock](https://doi.org/10.1088/0143-0807/14/2/010), *European Journal of Physics* 14 (1993), 90–92. Adam’s copy is in `~/Desktop/Papers/Misc physics and tech/the smallest clock.pdf`.

On p. 90 Pešić asks what must be added to an oscillator to register elapsed time. On p. 91 compare the accuracy estimated for the clock with the interval one can read from its biological record. What keeps count of the turns, and who can read that count? Revisit [Brualla’s comment](https://doi.org/10.1088/0143-0807/34/3/L65) and [Pešić’s reply](https://doi.org/10.1088/0143-0807/34/3/L69) before using the numerical bound.

### Did we give away a clock with the penny?

Adam asked whether the inhabitants have a random number generator at all. Swirl’s [record of the conversation](../../../swirl/reports/tabanrng/conversation.md) starts with the sign above. [TABANRNG](../../../swirl/reports/tabanrng/README.md) gives a different game in which the dates of the questions carry the answers up to complementation. See *A difference you can buy twice* for the one-sector dial. Our first version accidentally let the listener count crossings of a second seam.

The keep-or-redraw calculation here assumes a probability law. What part of an instrument would have to retain a history to supply it?
