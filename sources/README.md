# The question we owe Clay

Arthur Jaffe and Edward Witten, [*Quantum Yang–Mills Theory*](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf), [official problem page](https://www.claymath.org/millennium/yang-mills-the-maths-gap/). Use the page numbers printed in the 14-page guide. [Page 6](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6) states the problem. The repository tracks the digest. To keep a local copy, run these commands from the repository root.

~~~sh
curl -fL https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf -o sources/yang-mills.pdf
shasum -a 256 -c sources/SHA256SUMS
~~~

## Obligations, all open in Underhand

* **Object.** For each compact simple gauge group give a nontrivial quantum Yang–Mills theory on $\mathbb R^4$. The construction must meet axioms at least as strong as the cited systems [45, 35]. Follow §3 on p. 5 into the references on p. 14. Account for the Hilbert space, vacuum, covariance, energy, locality and fields. A Euclidean route needs the hypotheses for reconstruction.
* **Identification.** Section 4, p. 6, requires an account of gauge-invariant local curvature polynomials and their covariant derivatives. Footnote 1 discusses the spaces through each dimension and warns against assuming a canonical label for each individual operator. Match the short-distance predictions, including the stress tensor and the local singularities of the operator product expansion. Give any needed renormalization prescription and check compatibility with subsequent operations.
* **Gap.** For that same theory exclude an open interval of positive energies above zero and show the bottom of the positive spectrum is finite. A common gap across different groups is not required. A unique infinite-volume limit, confinement and an isolated particle are distinct questions. See §§4–5, pp. 6–7.
* **Limits if used.** Record the volume, mesh, physical time unit, order of limits and estimates that survive. Explain which properties the resulting theory inherits. See pp. 11–12, especially footnote 2. A uniform finite-volume bound is one possible route.

The [first theorem](../CLAIMS.md) concerns Euclidean **time** on a proposed centered Hilbert space. Equation (2) on p. 6 describes a **spatial** clustering consequence. Keep track of the bridge whenever one is used to study the other.

An outside construction can supply a starting point. Record its precise version, theorem and hypotheses, verify the interface and mark the pieces still being assumed. No outside Yang–Mills construction has been imported here.
