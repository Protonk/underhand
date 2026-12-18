# What the library establishes

## Delayed readings — Lean

Let $E$ be a complex inner product space and $A$ a bounded linear operator symmetric for its inner product. A full step is $T=A^2$. For $v\in E$ put

$$
c_n(v)=\|A^n v\|^2=\operatorname{Re}\langle v,T^n v\rangle.
$$

The second equality is [`Underhand.reading_eq_pair`](Underhand/Delay.lean). For **any dense subset** $D\subset E$ and **one fixed** real $q\ge0$, `Underhand.delayed_iff` proves

$$
\left[\forall v\in D\ \exists n\ge1,\quad c_{n+1}(v)\le q\,c_n(v)\right]
\quad\Longleftrightarrow\quad \|T\|\le q.
$$

The clock step, operator and $q$ are common. The date can depend on the vector. The theorem does not choose a date from measured data.

**Proof.** Symmetry moves one half-step across the inner product. Cauchy–Schwarz then gives $c_{n+1}^2\le c_n c_{n+2}$ (`reading_logConvex`). If $c_{n+2}\le q c_{n+1}$, cancel a positive $c_{n+1}$ to get $c_{n+1}\le q c_n$. If it is zero the conclusion already holds. Repeat back to $c_1\le q c_0$ (`first_of_later`). This last inequality extends by continuity to every vector. Applying it to $Av$ and then to $v$ bounds $\|Tv\|^2$ by $q^2\|v\|^2$. Conversely a norm bound gives every appointment by applying Cauchy–Schwarz to $A^n v$ and $T A^n v$ (`all_of_norm`).

[The downstream package](clients/Appointments.lean) proves two consequences for any preparation map of dense range.

* `Appointments.from_enclosures` accepts a lower bound $L$ for the earlier reading and an upper bound $U$ for the later one, with $U\le qL$. It presumes those enclosures for every label.
* `Appointments.witness` proves that if $q<\|T\|$, **one label fails at every positive date**. The witness may depend on $q$.

## Two readers — Lean control

[TwoReadings](clients/TwoReadings.lean) uses $A=\operatorname{diag}(1/2,3/4)$ on $\mathbb C^2$. The two vectors $u=(1,1)$ and $w=(1,-1)$ span the space. Test the price $q=1/2$ after one full step.

| Preparation | Earlier $c_1$ | Later $c_2$ | Allowed $c_1/2$ |
| --- | ---: | ---: | ---: |
| $u$ or $w$ | $13/16$ | $97/256$ | $104/256$ |
| $u-w$ | $9/4$ | $81/64$ | $72/64$ |

`span_formula`, `two_pass`, `difference_fails` and `full_bound_fails` check the span, both successes, the failed subtraction test and the strict norm violation. Testing the two names alone would certify a false bound. The linear combinations matter.

## The price cannot depend on the preparation — paper control

On $\ell^2(\mathbb N_{\ge1})$ use $A e_k=\frac{k}{k+1}e_k$. Every finite support vector with indices at most $N$ passes at every date with $q_N=(N/(N+1))^2<1$, by summing the inequalities coordinate by coordinate. Such vectors are dense. Yet $\|A^2\|=1$ by testing successive unit vectors and bounding all multipliers by one. No fixed $q<1$ works. This example is a derivation, outside the Lean exports.

## Cutoffs and the cost of waiting

Use the same full step in physical units throughout. At cutoff $j$ write $b_n=\|A_j^n v_j\|^2$ for a single label. The bounded symmetric half-steps may act on different complex inner product spaces. A statement about a fixed date means convergence as $j$ tends to infinity with that date held still. No identification of the cutoff spaces is required.

### Two dates in the limit — Lean

For any real $r$ write $d_n(r)=b_{n+1}-r b_n$. [Cutoffs](Underhand/Cutoffs.lean) starts with an exact identity.

$$
d_{n+1}(r)-r d_n(r)=\|A_j^{n+2}v_j-rA_j^nv_j\|^2.
$$

Symmetry makes the cross term $-2r b_{n+1}$. Thus for $0\le q\le r$, a successful comparison $d_{k+m}(q)\le\epsilon$ gives

$$
r^m d_k(r)\le d_{k+m}(r)\le d_{k+m}(q)\le\epsilon.
$$

No division by a reading occurs. Equality in the first inequality is possible on a full-step eigenvector with eigenvalue $r$. See `defect_eq_sq` and `timed_error`.

`TestsFrom` at $k$ means that for every $r>q$ and $\delta>0$, arbitrarily late stages admit some $m\ge0$ with $d_{k+m}(q)\le\delta r^m$. The two fixed readings at $k,k+1$ suffice to pass this inequality back to the limit. A strict limiting failure at $q$ persists at some $r>q$ and by a fixed positive amount, contradicting the estimate. For a **dense set** of limiting preparations take $k=1$. This test is equivalent to $\|A^2\|\le q$ given convergence at dates one and two. Necessity follows at $m=0$. See `comparison_of_cutoffs`, `norm_le_of_cutoffs` and [Deadlines](clients/Deadlines.lean).

For the [opening calculation](visits/brief.md), vanishing absolute errors at unrestricted dates give $\|A^2\|\le1$. A ceiling on the dates for each label gives $\|A^2\|\le q$, even with different ceilings. The client checks both conclusions.

### A common deadline — Lean upper bound and paper sharpness

Let $0<q<1$. Suppose each label eventually passes by date $N_j\ge1$ with common nonnegative absolute errors $\epsilon_j\to0$. The best universal upper bound for a dense set with convergence at dates one and two is

$$
\|A^2\|\le p=\max\{q,\liminf_j\epsilon_j^{1/N_j}\}.
$$

`TestsFrom.of_deadlines` and `Deadlines.norm_of_deadlines` take the upper bound on the lower limit in its power form. For each $t>p$ there are arbitrarily late $j$ with $\epsilon_j\le t^{N_j}$. To test a relaxed rate $p<r<1$, choose $p<t<r$. At those stages, an extra wait $m$ with $1+m\le N_j$ leaves transported error at most $(t/r)^m$. This suffices for large $m$. At bounded $m$ use $\epsilon_j\to0$. For $r\ge1$ vanishing errors suffice directly. For instance, $\epsilon_j=O(q^{N_j})$ with vanishing errors pays for the target $q$. If $\epsilon_j=O(h_j^\alpha)$ and $N_j\sim\kappa\log(1/h_j)$ with $h_j\downarrow0$ and $\alpha,\kappa>0$, the guaranteed upper bound is $\max(q,e^{-\alpha/\kappa})$.

**Sharpness.** For $p=q$, use the constant full step $qI$. For $p>q$, $N_j\to\infty$ because any bounded subsequence of deadlines would drive the lower limit of the error roots to zero. On the centered space with orthonormal basis $e_k$, $k\ge1$, take

$$
T e_k=p\,e^{-1/k}e_k.
$$

Keep the first $j$ modes at stage $j$, take the positive square root as half-step and truncate each finite-support label. For a label supported through $K$ choose $p e^{-1/K}<t<p$. Eventually
$b_{N_j}\le\|v\|^2(p e^{-1/K})^{N_j}\le t^{N_j}\le\epsilon_j$.
The next reading is smaller or equal. Fixed readings stabilize. The limiting norm is $p$.

At $p=1$ append a single fixed vacuum at every stage and in the limit. The other energies are $1/(ak)$ at full-step duration $a>0$. Every finite gap is positive. The limit has a unique vacuum and no gap. For a particular schedule use $N_j=j$, $\epsilon_j=e^{-\sqrt j}$. These are Hilbert space examples.

### When a dense span suffices — Lean

Assume now convergence for every fixed positive date. Require tests from **every** positive $k$ for each label. Then every limiting generator obeys $c_{n+1}\le c_1 q^n$. Arbitrary finite linear combinations inherit a bound $Cq^n$ by the triangle inequality. To recover the comparison at one on each combination, use the defect inequality with $r>q$ and let $m$ increase. The upper bound after transport is $Cq(q/r)^m$. A **dense span** now suffices. See [Span](Underhand/Span.lean), `decay_on_span` and `norm_le_of_late_tests`.

There is an equivalent test using one upper reading at a time. Under the same convergence and dense-span assumptions, `lateUpper_iff` proves

$$
\|A^2\|\le q\quad\Longleftrightarrow\quad
\forall v\text{ in the generating family},\ \forall r>q,\ \forall N,\quad
\exists j,n\ge N,\quad b_n\le r^n.
$$

Each label may use different stages and dates. For sufficiency choose an intermediate rate between $q$ and $r$ to pay for the wait from any fixed date. Conversely, first choose a sufficiently late fixed date with strict slack in the limit, then choose the stage using convergence at that date. This supplies no algorithm for finding the stage.

### Leaving the vacuum in the reading — Lean

On the **raw** spaces put $T=A^2$, $D_n=C_n-C_{n+1}$ where $C_n=\|A^nv\|^2$. Define the analogous cutoff differences. Suppose the limiting space is complete, the raw labels span densely, every cutoff full step is contractive, and each fixed positive difference converges. For each label, $r>q$ and $N$, require a pair $j,n\ge N$ where $D_n^{(j)}\le r^n$. Then

$$
x\perp\ker(T-I)\quad\Longrightarrow\quad\|Tx\|\le q\|x\|.
$$

[Differences](Underhand/Differences.lean) proves this as `bound_of_differences`. Apply the square identity at $r=1$ to get
$\|A^n(T-I)v\|^2=D_n-D_{n+1}$. At each cutoff this is at most $D_n$ by contractivity. The late tests give decay on the image of every generator. The closure of the range of $T-I$ is the orthogonal complement of its kernel by symmetry. The proof works directly on this closure. No vacuum expectation, convergence of individual $C_n$, or bounded inverse of $T-I$ is an input.

Every fixed vector disappears. To use this for the vacuum complement one still has to identify the fixed space. Independently enclosing $C_n$ and $C_{n+1}$ can cost the sum of their absolute errors in the difference. An upper bound on the difference needs its own justification.

### The third reading buys a different hypothesis — Lean and a finite application

Let $S_n=D_n-D_{n+1}=C_n-2C_{n+1}+C_{n+2}$. Supply convergence at fixed positive dates and the late upper bounds for $S_n$ itself. Then **the cutoff operators need no contractivity assumption**. They still have to be bounded and symmetric at each stage. The conclusion on the complement of the fixed space is the same. See `bound_of_second_differences`. This is the theorem used in the proof for first differences above.

[When the calendar supplies a zero](clients/periodic.md) gives the obstruction on an odd time circle and the finite-dimensional trace calculation that permits the three-reading test. For a singular transfer the last legal triple may overestimate the power reading. This application and its assumptions are separate from the Lean proof.

[Controls and the first two readings](visits/01/README.md) · [Exact finite checks](clients/controls.py)

## Five readings in either order

Let $C$ be a raw record at equally spaced dates, with one full step fixed in physical units. For $0<q<1$ take

$$
S_i=C_i-2C_{i+1}+C_{i+2},\qquad
H_i=q(S_i+S_{i+2})-(1+q^2)S_{i+1}.
$$

The reader can keep the bit $H_i\ge0$ at an agreed price and appointment. Reversal of the five samples preserves $H_i$. Adding an affine function of the date to all five preserves it too. A common positive gain multiplies it by that gain. See [five_reverse and five_calibration](Underhand/Windows.lean). The bit by itself gives no evidence that the readings are genuine, the dates are late or the limits exist.

### A reflected record — Lean

Put $K=L-4$ on a circle of length $L$. The legal window starts are $0,\ldots,K$. Write the finite curvatures as

$$
S_i=x_i+x_{K+2-i},\qquad 0\le i\le K+2.
$$

Write $h$ for the same margin as $H$ computed on $x$ alone. Require $x$ nonnegative and nonincreasing with $h_{i+1}\le q h_i$. These are the three conditions of `Forward`. For $x_i=\sum_a w_a t_a^i$ with $w_a\ge0$ and $0\le t_a\le1$, the last condition follows term by term from

$$
q h_i-h_{i+1}=\sum_a w_a t_a^i(q-t_a)^2(1-qt_a)\ge0 .
$$

[Periodic.tests_of_periodic](clients/Periodic.lean) starts one step earlier, with a finite raw sum of $u_a(t_a^i+t_a^{L-i})$ at each cutoff, $u_a\ge0$, $0\le t_a\le1$, and $L\to\infty$. The forward weights for $S$ are $u_a(1-t_a)^2$. A stationary background drops out. Zero multipliers are allowed, including $0^0=1$. The finite sum and both the weights and multipliers can change with the cutoff.

Suppose $K=n+m$ with $n\le m$. The two starts have the same margin $H_n=H_m=h_n+h_m$. Grant the small shortfall $H_n\ge-q^n\epsilon$, with $\epsilon\ge0$. Then $h_n\ge-q^n\epsilon$. Indeed if $h_n<0$, then $h_m\le q^{m-n}h_n<0$. Pulling back gives $h_i\ge-q^i\epsilon\ge-\epsilon$ for every $i\le n$.

Put $z_i=x_i-qx_{i+1}$. Then $h_i=qz_i-z_{i+1}$, so $z_{k+d}\le q^d z_k+d\epsilon$ for $k+d\le n$. Since $(1-q)x_i\le z_i\le x_i$ and the reflected term is at most the forward term on this half, [Forward.earlier](Underhand/Windows.lean) gives the finite estimate

$$
(1-q) S_{k+d}\le 2(q^d S_k+d\epsilon),\qquad k+d\le n.
$$

### What passes to the limit — Lean

`WindowTests q s` requires convergence of the folded values at each fixed positive date to $s_k$. For every $D$ require arbitrarily late stages with a successful window whose **nearer** start $n\ge D$. The errors $\epsilon_j$ above tend to zero. Exact signs mean $\epsilon_j=0$. Hold $k=1$ and $d$ fixed in the estimate, then pass to the limit along successes. This gives

$$
s_{d+1}\le\frac{2s_1}{1-q}q^d .
$$

No separate limits of the two halves enter. For each generator $v$ of a dense span on the limiting complex Hilbert space, let such an $s$ dominate the second differences of $\|A^k v\|^2$ at all fixed positive dates. Here $A$ is the bounded symmetric limiting half-step. The earlier square identity gives decay on $(A^2-I)v$. Hence [bound_of_windows](Underhand/Windows.lean) gives $\|A^2x\|\le q\|x\|$ off the full fixed space. The proof uses no prior contraction bound on $A^2$. The stages and dates may depend on the generator. [bound_of_relaxed_windows](Underhand/Windows.lean) also allows separate evidence at every price strictly between the target and one.

The verdict can be made in local units inside one exact window. The convergence and absolute error hypotheses refer to the underlying record in common units. Five separately bounded errors of size at most $\eta$ can change $H$ by $4(1+q)^2\eta$, the sum of the absolute coefficients times $\eta$. A vanishing absolute allowance alone can admit a pure slower mode $q<t<1$. At $n=m$ its margin is $2u(1-t)^2t^n(q-t)(1-qt)$, strictly negative and tending to zero. The comparison is sufficient. A mode with a vanishing weight can fail every exact comparison even when its limiting readings vanish.

### The appointment matters — trace algebra and counterexample

For a self-adjoint insertion the [periodic trace](clients/periodic.md) supplies reflected pairs. For eigenvalues $a>b\ge0$, pair the two ordered entries. They give $t=b/a$ and $u=a^L |F_{ba}|^2/Z$ in the raw sum. Equal-eigenvalue blocks contribute a constant. With a general insertion add the records for $F$ and $F^*$ at the **same** start on the same clock. The coefficient uses $|F_{ba}|^2+|F_{ab}|^2$. If the separate fixed-date limits are the respective power curvatures, their sum dominates each. This is why the theorem accepts a majorant. These finite trace identifications are paper arguments.

Rowan found that giving the two orientations separate appointments can count one success twice. Take

$$
T=\operatorname{diag}(1,2/3,1/3),\quad q=1/2,\quad
F=|1\rangle\langle0|+|0\rangle\langle2|.
$$

With $m=L-4-n$ the raw numerator is $(2/3)^n+(1/3)^{L-n}$. Thus

$$
81 Z H_F(n)=5(1/3)^m-(2/3)^n,\qquad H_{F^*}(m)=H_F(n).
$$

Set $L=4j+4$. Give $F$ date $3j$ and $F^*$ date $j$. Both pass for every $j\ge1$ because $8/27<1/3$. Both starts escape from both ends. The fixed-date limits are the actual vacuum readings. The identity and these two insertions prepare a spanning set. The full step off the vacuum has norm $2/3$.

At a shared date the sum is negative for every split with $n,m\ge3$, since each summand $(5-2^i)/3^i$ for $i=n,m$ is negative. Separate gains before adding can undo this repair. Multiplying the positive report at $3j$ by $2^j$ makes the sum there positive again. A common gain after pairing preserves the verdict.

[How much must the two readers communicate?](clients/handoff.md) · [First accounts and objections](visits/02/README.md) · [Finite checks](clients/windows.py)

### Working precision at the comparison — Lean

Let $X,Y,Z$ be three **exact** consecutive curvatures in one positive unit with $Y^2\le XZ$. Let $q>0$ and supply the surcharge $(1-q)^2/q=u/v$ with $v>0$ and $2u\le v$. In particular this covers $1/2\le q\le1$ when the surcharge has a representable ratio. If $X,Y,Z,u,v$ fit $p$ binary significant bits each, [Word.window_margin](Underhand/WindowWords.lean) certifies the exact sign decision with every numerical write fitting $p$ bits. Zero and equality are included. Range, memory for control, and the acquisition of exact inputs are separate.

When $2Y$ is longest, the triangle inequalities make two successive subtractions exact. For an operator record [Word.excess_reading](Underhand/WindowWords.lean) identifies their result in the common unit as $\|A^i(A^2-I)^2v_0\|^2$ for the original preparation $v_0$. Otherwise $X+Z-2Y\ge Y/2$ and the window passes. [The proof and the rounding counterexample](clients/precision/README.md) include two legal preparations indistinguishable from separately rounded bills. [Sheets](clients/Sheets.lean) checks the identities and the two nearest-even grids. Any inference at cutoffs still needs the hypotheses above.

If instead one stores the ends and the excess modulo $M$ for counts below $M$, [two_lifts](Underhand/Lift.lean) shows exactly how two distinct admissible middles must differ. [triangle_lift](Underhand/Lift.lean) gives a sufficient promise for unique recovery. `Sheets.reflected` realizes the ambiguous pair used in [The price of the missing digit](clients/precision/codes.md). The calculation of the tensor price there is a paper consequence of an external theorem, independently of the Lean checks. [The reset estimate](clients/precision/tensor.md), [unequal registers](clients/precision/returns.md) and [two travellers](clients/precision/alongside.md) are separate calculations.

[What has to stay the same?](clients/precision/rails.md) records the reading of §§15–16, a five-evaluation reconstruction and a separate two-sign calculation. On a fixed clock, with only the product of the signs visible, even the complete law of reports identifies only the product of the two independent retention parameters. These are paper arguments.

## Which observations separate the profiles?

[Who pays for the second change?](clients/covers.md) is an independent paper calculation using a different project's finite polymer functional. The same observations and the same prices of individual changes permit opposite rankings for joint changes. On three disjoint squares we also give a family of readings sufficient to recover the effective profile. This is a separate question from the transfer estimates.

## Who announces the appointment?

[When did the digit end?](visits/03/README.md) describes an independent arithmetic model. Given count streams and specified event dates, [Marker.states](clients/Marker.lean) proves that any causal marker meeting the stated deadlines needs at least $N$ distinguishable states at a common cut, even with the date available. The reading of these events as digit closures is separate. In a [second paper argument](visits/03/rulers.md), the possibility of a common magnitude repair at every stop characterizes a continuous normalized ruler precisely when digit 1 and at least one other single digit are permitted. Neither argument supplies a bound on a field theory.

## Connection to the prize — conditional

Suppose a specific theory supplies a nonnegative self-adjoint energy $H$ with kernel exactly the vacuum line. Work on its orthogonal complement and require that space to be nonzero. Fix a physical time $a>0$ and take $A=\exp(-aH/2)$ there. By the spectral theorem, if $m$ is the infimum of the remaining spectrum then $\|A^2\|=\exp(-am)$. A common $0<q<1$ in the theorem would give $m\ge-\log(q)/a>0$. The nonempty spectrum on the complement makes $m$ finite. This spectral argument and the identification with a field theory are outside the current formalization.

In particular the Lean theorem allows the zero space. It proves neither nontriviality nor vacuum uniqueness. It requires no lattice, measure or field algebra. A candidate has to [supply those parts of the argument it uses](sources/README.md), justify the preparations and their pairings, and prove the common bound. A finite check at changing time units cannot do this by itself.

## What the clock kept

[Three knocks without a date](clients/tabanrng/README.md#three-knocks-without-a-date) is a paper derivation with [finite Python checks](clients/tabanrng/test_tabanrng.py). Its clock counts multiplications in a rooted circle walk. The observer gets consecutive knocks and an exact ratio of waits. A strict increase fixes the history through the middle knock up to complementation. Equal waits can hide the length. Losing a knock can give a legal history of another walk. The experiment concerns what the observer may conclude about the record. It supplies no operator bound and adds no Lean hypotheses.

## Checking the list of pairs

In [The near side](paper/one-bit-is-all-you-need-and-you-aint-got-it.md#the-near-side) assign one of two signs to each of 146 galaxies and list the unordered pairs with equal signs. Each of the $\binom{146}{3}=508{,}080$ triples contains either three such pairs or one. Omitting a single listed pair changes the parity in exactly the 144 triples containing it. Reversing one sign changes all 145 pairs incident to that galaxy. Each affected triple changes in two places and still passes. This is a check on the construction of the list. The paper makes no claim that the astronomers assigned a wrong sign.

## Adding zero before taking a square root

In [Now for something completely different](paper/one-bit-is-all-you-need-and-you-aint-got-it.md#now-for-something-completely-different) the input is $(-1,\pm0)$. Take the real and complex additions of C Annex G with signed zeros, then the principal complex square root. Under nearest rounding, unlike zeros sum to positive zero. Under downward rounding they sum to negative zero. Like signs persist. Negating the sum of unlike zeros therefore supplies the imaginary addend which preserves either bank, provided both additions use the same mode. A change between these two modes sends both inputs to one bank. The [replay](clients/shear/zero.c) checks all four schedules on the host. The paper makes no diagnosis of the Darmstadt data.

## Three lengths of disagreement — paper proof

[One Bit Is All You Need, And You Ain't Got It](paper/one-bit-is-all-you-need-and-you-aint-got-it.md) studies a periodic shear with prescribed moduli and signs free on successive powers of two. The time unit is the decay time of the first harmonic. In §§2–5 a speed halving determines an arc. At every sufficiently small prescribed starting speed the first differing term orders any two distinct relative sign sequences the same way, even when one sequence ends there.

[Footnote 20](paper/one-bit-is-all-you-need-and-you-aint-got-it.md#1-the-age-of-a-motion) places the same numbers on two scales. At $j/2^d$ turns all the sines from frequency $2^{d-1}$ onwards vanish. At $\log_2(1+j/2^d)$ turns with $0 < j < 2^d$ none vanishes, by the odd factor in $2^d+j$. This comparison changes the sampling positions. It concerns the individual terms, without assuming they can be separated from a single reading.

Sections 6–8 add two transported black semicircles, arbitrary starting phases, a fixed comparison of ordinates in the same sense and exact common speed levels $a,a/2,a/4$ for $0<a\le 1/32$. At most one interval loses distance on taking absolute changes of disagreement. The order of the two arcs gives identification. For two candidates, minimizing the largest discrepancy of the three lengths over their independent phases gives exactly twice the difference of their later arcs. Precision is charged only for the lengths.

[Section 8a](paper/one-bit-is-all-you-need-and-you-aint-got-it.md#8a-which-points-are-abreast) replaces the vertical period with a half-turn followed by a rise of $H$. The same shear descends. Compare each point with the nearest point on the other circle. Above $H=2\pi/3$ this gives the three original lengths. Below it the two shortest roads give the same constant disagreement. At equality we count each shortest road once, including coincident arrivals. The three totals differ from the original lengths by a common constant, so their successive differences recover the relative series.

[Section 8b](paper/one-bit-is-all-you-need-and-you-aint-got-it.md#8b-how-much-simpler) keeps the speeds and colour readings exact. The circles have one fixed unknown symmetric spacing error of at most $2^{-w}$ radians, with a free initial colour difference in each account. Fix $0 < a \le 1/32$ and give the terms preceding $N=2^k$, including the second. To decide between the two next relative signs and a stop, three readings require $w=N^2\log_2(1/r)+N+O_a(1)$, where the known polynomial has speed $a/2$ at $r$. With a fourth reading at $a/8$, the least integer $w$ is $k$ for all sufficiently large $k$. The proof separates every allowance below $\pi/(3N)$ from the setting at equality which suppresses the entire tail.

Two exact sums of signed displacements over late intervals test trisection for an arbitrary triple if the second placement is a common translation through $\phi$ with $|\sin\phi|\ge 1/2$. An arbitrarily small extra motion of one mark can defeat this test. The shear does not supply the translation. On a separate square torus the first black address counts Arnold operations from a known original. Two possible originals two steps apart, or four with lettered marks, can yield the same final inspection. [The finite checks](clients/shear/thirds.md) include rational bounds for opposite third signs with three equal reports and a separated fourth, all 15,840 short histories on 96 cells, 27,300 translated triples and three inspection schedules through 32 prior operations.

Section 9 compares reflecting a mark with holding its abscissa fixed. The shear alone supplies neither the comparison apparatus nor an independent reference. These are paper results for the specified family, with no transfer to the spectral bound above.

Section 10 pairs two copies of the same relative series over the same speed intervals. Compare the colours in opposite senses with a fixed offset. Three equal lengths of disagreement certify cancellation of the paired displacements. Given a reversal at equal abscissae this identifies the pairing. Reversing the second motion and interchanging its partners together preserves the comparisons. Even with the reversal given, the pairing does not identify the rule that chose it. Any two dates fixed in advance admit a misleading equality. Two readings of $\pi$ always certify cancellation under these same conditions.

[Replay the finite checks](clients/shear/check.py) with `python3 clients/shear/check.py`. Rational bounds after 320 bisections certify the printed digits in §4. With 384 bisections the checks cover the 15 normalized polynomials ending at 1, 2, 4 or 8, both intervals starting at speeds 1/32 and 1/64, and all 105 pairs. A separate 64-cell circle tests (7)–(8) and the sharp separation on arcs (8, 4) and (4, 2) in cells. The 4,096 pairs of initial positions give a least maximum discrepancy of four cells. For §8a the replay enumerates the shortest roads at all 64 cell centres for heights 63, 64 and 65 with horizontal periods 192. At the tie it checks both differences for all 4,096 pairs of starting cells on arcs (8, 4). For §10 the same circle checks both senses of comparison, both motions of the second copy, both pairings and both choices of the first circle at all 64 offsets, with arcs (8, 4). For each pair of dates it also checks all attainable repeated lengths without cancellation. These integer arcs test the colour comparison independently of any Fourier realization.

[After the visit](visits/04/README.md) we changed one permission at a time. With exact halves but an [unknown starting speed](visits/04/speed.md), four exact lengths at successive halvings determine that speed and the relative series. Three may fail. At a known speed $a$, [unknown errors in the sizes of the halves](visits/04/halves.md) up to $a/16$ leave the three-length separation unchanged. These are separate paper arguments. The [controls](visits/04/check.py) check the constants, three numerical ratios and an integer circle, independently of the Lean library. [Two coefficient prescriptions](visits/04/lamps.md) concern what PA can certify about their list under the assumption of consistency.

In §11 the last one or two signs of a finite shear must report the product of *all* its signs. With two equal copies, every preceding string admits a unique completion. With the three readings fixed, an even total length fixes the product and a promise of correct writing selects an orientation. At odd length we can instead check the writing, and a correct pair still admits both orientations. These are conditions on admissible motions. No writing mechanism is inferred from the shear. The replay enumerates 8,176 strings with one through nine prior signs and one through four identical copies.

### Calculating with a finite series

[Underhand.Finite.Shear](Underhand/Finite/Shear.lean) takes one sign per successive power of two. It encloses both speed appointments by bisection on $[0,1/4]$ using (3) and compares positive quantities by squaring. For the integral it reverses the endpoint bounds on each negative term, then encloses $c$ separately. [The controls](clients/OneBit.lean) reproduce the first 18 decimal places of the four-term arc after 72 bisections and bracket the one-term answer at depths 0 through 15. The infinite-tail estimate, the justification of bisection and the change of graduation are paper arguments.

[Underhand.Lengths](Underhand/Lengths.lean) proves (8) for real observations of the form $b\pm2|x|$ at $x,x+2d,x+2d+2e$ with nonnegative arcs. Either sign and any common offset are allowed. The paper puts the measured interval on one such fold by $2(d+e)<\pi$. The Lean comparison takes the strict common ordering of different proposals as a hypothesis. The analytic reason why the shear supplies it is in §§3 and 7.

For [64 cells](forays/Lengths.lean), the journey (8, 4) shares no triple with (4, 2) over all $64^2$ pairs of starting phases. It shares two with (7, 5), including (30, 2, 18) at phase 49 on both. The lengths obey (8) in this example. The two journeys are ordered oppositely on the two legs. These are freely chosen cell counts.

### Half a cell

[The first grid experiment](forays/HalfCell.lean) compares (8, 4) with (6, 3) on 64 cells. At phases −2 and 3 the records are (4, 28, 44) and (6, 30, 42). Over the 4,096 pairs of phases the least maximum discrepancy is 2. Insist on equal first readings and it is 4.

More generally let the journeys be $(d+h,e+k)$ and $(d,e)$ in whole cells on a circle of $2s$ cells, with $0<k\le h$ and $2(d+h+e+k)\le s$. [The fold calculation](Underhand/Finite/Lengths.lean) proves (8) from the cell readings at any integer phase. [The grid calculation](Underhand/Finite/Grid.lean) gives the two minima.

* With both phases free the answer is $2k$, as in §8. Round the two magnitudes $h+k/2$ in opposite directions, starting the longer journey on the negative side.
* With equal first readings the answer is $4\lceil k/2\rceil$. Each relative displacement is even. On an even circle every length in a single record therefore has the same residue modulo four. Equal first readings force all three discrepancies to be multiples of four. Round both magnitudes down to attain the resulting lower bound.

The first construction and the question about the second came from a reader of §8. The assumption about integer phases matters even when every reading is exact.

## The last place

In [One Bit, §12a](paper/one-bit-is-all-you-need-and-you-aint-got-it.md#12a-the-last-place) the exact first Gauss–Seidel replacement agrees for two starts. At four decimal places Kahan’s Prescription 4.3 gives different permanent pairs. Given the exact proposal between grid points, one bit specifying the side of the old entry is necessary in general and sufficient for that write.

The [calculation](clients/precision/last-place.md) treats Kahan’s two equations on an unbounded decimal grid, with exact proposals and one update of both entries per sweep. In units of the last place about the solution, nearest rounding admits 25 fixed pairs under either schedule and 300 proper two-cycles under Jacobi alone. Truncating the changes admits 49 fixed pairs and no other cycles under either schedule. The [rational replay](clients/precision/last_place.py) checks the examples at four through thirteen places and the classification for all 10,201 starts in the square of radius 50. The proof for all integer pairs is on paper.

[Underhand.Finite.LastPlace](Underhand/Finite/LastPlace.lean) proves by two old entries that the exact proposal alone cannot determine the write. [Finite checks](clients/OneBit.lean) compare the one-bit rule at the same proposal for all 21 old entries from 2490 to 2510 and run the ten simultaneous sweeps.

## The dissenting clerk and the two cuts

[One Bit, §§12–15](paper/one-bit-is-all-you-need-and-you-aint-got-it.md#12-the-vacant-place) uses the individual stage rule of Sutherland’s *Micropipelines*, Figs. 8 and 10, on a ring. One move is one change, with an arbitrary choice of enabled switch. In the three-place instance the six successive seatings reproduce [*When, Again?*](https://github.com/Protonk/widdershins/blob/main/papers/when-again/when-again.md). The argument starts with the signs in §11. The author of the machine has access to those signs. The clerk given the lengths does not.

[Underhand.Circuit](Underhand/Circuit.lean) proves the local exchange, recovery of a setting up to complementation, the inversion account at any cut, the two clock congruences, and the change of reading on shifting the cut. The time unit is an exchange, with no assumption on delays. For a fixed mixed row length and weight, any state reading advancing one place at each exchange has period dividing the length if it sees only occupations and dividing twice the length if it sees the initial switch too. The bound uses a return on a witness row at each weight. The paper also constructs such a return from every mixed row. The lemma `Walk.more` guarantees a further move after any finite continuation from a moving row. By `quiet_iff`, a particular door can be passed over for exactly as many moves as its current inversion count. The first door in the moving join can be passed over six times.

When two vacancies have separately returned, crosswise joining replaces them with two copies of the comparison of the exposed switches. One outcome stops and the other admits another move indefinitely. The separate observations are all occupations on each unjoined ring and their return counts. They omit the names of the guests and any common sign comparison between rings. At a single fixed door the separate reflection trial instead withholds the choice of predecessor. Marking the inside and recording its occupation immediately before one crossing suffices there.

In [§§16–17](paper/one-bit-is-all-you-need-and-you-aint-got-it.md#16-the-roads-at-the-join) we take the occupations **at the join** for the road widths, adding one to each bit. The operator is fixed thereafter. On the six-cycle and on the periodic half-line the two possible gaps in the convention below are $(15-\sqrt{33})/32$ and zero. Periodic positive vectors give the upper norm bounds and their long truncations on the street give the reverse bounds. Dido’s cumulative parity answers and every receipt agree on both streets. The origin return counts at four moves separate them. These are proofs on paper for the stated constructions.

Replay with `python3 -m clients.shear.circuit`. The [exact checks](clients/shear/circuit.py) enumerate all 4,088 settings of 3 through 11 switches, 10,238 single moves and 104,442 choices of cut on those moves. They exhaust the moves that keep each door still, checking the maximum delay independently of the inversion formula. They include the reflected clerk, the five-frame film, all four joins, the cyclic eigenvector equations in exact arithmetic, both periodic continuations in the existing street experiment, and the two counts of letters.

[The finite package](Underhand/Finite/Join.lean) checks the forced six frames, including the return, and proves equality of the occupation films under reversal of every setting. `two_need_comparison` rules out a function of the two repeating films. `three_need_no_comparison` checks the constant affirmative answer for the eight triples of pieces cut at B and joined simultaneously. Each piece has two occupied internal places. Some neighbouring ends on a circle of three must agree, giving a vacancy. The affirmative answer need inspect none of them. If instead we first join 101 to 010, every place is occupied and we cannot cut that pair at a vacancy.

[Another reader](forays/ThirdMove.lean) let the first clerk see his own setting and both neighbours as well as all three separate films and the number of legal first moves. Fix the outer pieces at 101 and 010. With middle piece 101 the first clerk can wait at most two moves. With middle piece 010 he can wait five. In either case just one switch can move at the outset. No function of the clerk’s record answers whether the first three moves can all pass him by.

[The Lean controls](clients/OneBit.lean) compare the list of possible changes with both clock readings on every setting of 3 through 9 switches. For the [office](Underhand/Finite/Office.lean) they recover the widths of all 511 streets of length 0 through 8 from counts at the office at 0, 2, …, twice the length. Section 17 gives the inductive recovery for any length. These counts include every itinerary with its multiplicity. Dido receives a residue on selected groups instead.

## The road that reports — paper proofs

On the half-line put one or two roads in each place, with symmetric adjacency $B$. The half-step is $B/4$, the full step $T=(B/4)^2$, and the origin is a single letter at 0. [The paper](clients/street/the-road-that-reports.md) derives the first difference of two return records, closure of finite requests, and the comparison from the square identity. Decay of the origin reading alone holds on every street. The gap $1-\|T\|$ is positive precisely when consecutive double widths have bounded run length. There is no projection off a vacuum.

Dido inserts two copies of cumulative parity as actual widths after each prescribed nonempty finite group of supplied bits. For an infinite fixed list of group lengths every input gives a gap exactly when the sizes and the lengths of runs of even groups are both bounded. The positive lower bound can then be chosen independently of the input. A different rule which forgets the previous report can reverse both verdicts on the same input. The [checks](clients/street/README.md) cover finite observations and specified periodic continuations. The spectral and calendar arguments are on paper, independent of the construction asked for in the prize guide.
