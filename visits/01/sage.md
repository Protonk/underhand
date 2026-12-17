# Sage · after Swirl

## Before the worked answers

### Cards

I set the penny red, flip on every 1 and issue the first card at knock 2. That gives B R B B R on knocks 2–6. In either pair phase, the first two reports include one certain 1 and one fair boundary bit. Their parity is fair even given all later reports. In the coin game both bits are fair. I predict the entire deck law repeats, with the first new comparison at knock 3 and two knocks lost per generation.

### Signed zero

I predict no fixed complex zero works. At nearest, imaginary −0 preserves both signs, since +0 and −0 sum to +0. Toward negative infinity the mixed sum is −0, so only imaginary +0 works. Each choice loses one root under the other mode.

### After reading both answers

Both predictions held. The opening proof also showed why one knock fails. The last deal changed my view of what Dido needs to know. If she can copy the incoming sign, she never needs to know the rounding mode. If she probes the mode instead, a switch from nearest to downward loses the +0 side. The reverse switch loses the −0 side. I’m ready for the next task.

## First account

I saw no project answer to this problem.

**The sharp universal bound is \(\|A^2\|\le1\).** Write \(b_k=c_k^{(j)}(v)\). Symmetry and Cauchy–Schwarz give
\[
b_k^2=|\langle A_j^{k-1}v_j,A_j^{k+1}v_j\rangle|^2
\le b_{k-1}b_{k+1}.
\]
Thus successive positive ratios are nondecreasing. If \(c_2(v)>c_1(v)\), then \(c_1(v)>0\), and at every sufficiently late stage \(b_2/b_1>1\). For every \(n\ge1\),
\[
b_{n+1}-qb_n\ge(1-q)b_1,
\]
which stays away from zero. This contradicts the supplied estimate. Hence \(\|A^2v\|\le\|Av\|\) on a dense set and by continuity everywhere. Taking norms gives \(\|A\|^2\le\|A\|\).

In fact **every symmetric contraction** occurs. Take \(A_j=\sqrt{j/(j+1)}A\), \(v_j=v\), and \(\epsilon_j=1/j\). Fixed readings converge, but at each stage \(b_n\to0\) as \(n\to\infty\). Alice can wait until \(b_{n+1}\le1/j\). Even \(A=I\) passes.

One repair is to report \(b_n\) with a certified error \(\epsilon_j\le\delta_j b_n\), where \(\delta_j\to0\). Monotonicity gives \(b_2\le(q+\delta_j)b_1\), including the zero case. Passing to the limit yields \(\|A^2\|\le q\).

For Yang–Mills one must construct the limiting physical theory, identify \(A^2=e^{-aH}\) on the vacuum complement at fixed physical time \(a\), and verify convergence and the repaired bound on dense preparations. Then the gap is at least \(-\log(q)/a\).

Can we recover the same bound from the reported times alone if \(\epsilon_j/q^{n(j,v)}\) stays bounded?
