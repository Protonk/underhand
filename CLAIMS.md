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

## Connection to the prize — conditional

Suppose a specific theory supplies a nonnegative self-adjoint energy $H$ with kernel exactly the vacuum line. Work on its orthogonal complement and require that space to be nonzero. Fix a physical time $a>0$ and take $A=\exp(-aH/2)$ there. By the spectral theorem, if $m$ is the infimum of the remaining spectrum then $\|A^2\|=\exp(-am)$. A common $0<q<1$ in the theorem would give $m\ge-\log(q)/a>0$. The nonempty spectrum on the complement makes $m$ finite. This spectral argument and the identification with a field theory are outside the current formalization.

In particular the Lean theorem allows the zero space. It proves neither nontriviality nor vacuum uniqueness. It requires no lattice, measure or field algebra. A candidate has to [supply those parts of the argument it uses](sources/README.md), justify the preparations and their pairings, and prove the common bound. A finite check at changing time units cannot do this by itself.
