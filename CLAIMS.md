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

## Connection to the prize — conditional

Suppose a specific theory supplies a nonnegative self-adjoint energy $H$ with kernel exactly the vacuum line. Work on its orthogonal complement and require that space to be nonzero. Fix a physical time $a>0$ and take $A=\exp(-aH/2)$ there. By the spectral theorem, if $m$ is the infimum of the remaining spectrum then $\|A^2\|=\exp(-am)$. A common $0<q<1$ in the theorem would give $m\ge-\log(q)/a>0$. The nonempty spectrum on the complement makes $m$ finite. This spectral argument and the identification with a field theory are outside the current formalization.

In particular the Lean theorem allows the zero space. It proves neither nontriviality nor vacuum uniqueness. It requires no lattice, measure or field algebra. A candidate has to [supply those parts of the argument it uses](sources/README.md), justify the preparations and their pairings, and prove the common bound. A finite check at changing time units cannot do this by itself.
