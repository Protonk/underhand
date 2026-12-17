# How late is late enough?

16 December 2026 · First junior scholars · Underhand `481a193438439f10529e7cae86320257bbf9a568`

**Waiting can destroy the proposed estimate. With the right precision, it can also spare us measuring any linear combinations.** In the cross-reading a periodic clock manufactured a perfect false success. We can keep the clock and change the measurement.

[Opening brief](../brief.md) · [Rowan’s first account](rowan.md) · [Sage’s predictions and first account](sage.md) · [Proof ledger](../../CLAIMS.md#cutoffs-and-the-cost-of-waiting) · [The periodic calculation](../../clients/periodic.md)

## Two first answers

Two fresh agents worked independently, without the facilitator’s conversation. Rowan received the standalone brief directly. Sage first played [the card game](https://github.com/Protonk/swirl/blob/6e709f1/onboarding/README.md) and [the signed-zero deal](https://github.com/Protonk/swirl/blob/6e709f1/reports/signed-zero-01/README.md), reporting a prediction before each worked answer. The relevant Swirl files matched `6e709f1`. Both were asked for a short first calculation from the identical brief without consulting tools. Both reported no exposure to a worked answer to it. Those accounts were saved before either was directed to the checkout.

Both obtained the sharp bound one by monotonicity of successive positive ratios. Both suggested controlling error relative to the earlier reading. Sage observed that **every** symmetric contraction qualifies. Shrink the half-step by $\sqrt{j/(j+1)}$ at stage $j$. Each fixed reading converges. For each label the readings at stage $j$ eventually fall below $1/j$. A deadline matters.

Rowan asked about a deadline per label. Sage asked whether a bound on $\epsilon_j/q^{n(j,v)}$ could replace it. Both repairs work under the other hypotheses of the brief. These two accounts give us questions to investigate. They cannot establish an effect of onboarding.

## After the library was opened

Both had the same local revision, source guide, tools and initial five-minute allowance. Each was asked to pursue their own question. The facilitator allowed additional time for checks, asked Rowan to isolate the square and Sage to check the vacuum and the one-reading criterion. Both found the same square independently. The original accounts stand. The following are the facilitator’s summaries of the extensions.

* **Rowan** gave the deadline theorem, including the sharp lower limit of the error roots. For a scalar equality example when that lower limit $p$ exceeds $q$, choose full multipliers $\min(p,\epsilon_j^{1/N_j} e^{-1/\sqrt{N_j}})$. They tend to $p$ and pass by the deadline for each fixed vector. At $p=1$ this construction acquires a fixed direction.
* **Sage** kept a unique vacuum even at $p=1$ by using the growing diagonal family in the ledger. Sage also found that a single upper reading at each of a sequence of dates suffices on generators if all fixed positive readings converge. The crucial change is that the successful dates must escape to infinity along the good stages.
* **Astra** integrated their scratch proofs and checked the span argument, the one-reading equivalence and two tests using raw differences. The public names and hypotheses are in [the library guide](../../LIBRARY.md). The sharpness constructions and the trace expansion are paper arguments.

## Two attempts to break the transfer

### Late on the wrong days

Rowan’s estimate on a dense set uses convergence at times one and two. Give the same estimate only a spanning set. Can the dates be unbounded and still miss the slow mode?

Sage used the two unit vectors proportional to $(1,\pm1)$ from [TwoReadings](../../clients/TwoReadings.lean), with $q=1/2$ and full multipliers $1/4,9/16$. Give stage $j$ the deadline $j$. At even stages use date one and zero error. At odd stages use date $j$ and error $(9/16)^j$. The error roots have lower limit zero. The successful dates are unbounded. The norm is still $9/16$. The precision and the escape occur on opposite subsequences.

### A longer fixed prefix

Even requiring every member of an orthonormal basis to agree through an arbitrarily prescribed finite date $K\ge1$ can fail. Sage supplied this construction.

Use multipliers $t_i=(i+1)/(2(K+1))$ with multiplicities $\binom{K+1}{i}$ for $0\le i\le K+1$. Split them by parity of $K+1-i$. Use the odd list at every cutoff and the even list for the putative limit. Each has dimension $2^K$. The largest multipliers are respectively $1/2$ and $(K+2)/(2(K+1))$. Use the Fourier basis as preparations so that every coordinate has squared magnitude $2^{-K}$. The difference in readings at date $n$ is a constant times the $(K+1)$st finite difference of a polynomial of degree $n$. It vanishes through $K$.

For $K=2$ the same four preparations all report $5/12$ and $7/36$. One full step has norm $1/2$ and the other $2/3$. Every cutoff can supply excellent late readings. The missing assumption is convergence at further fixed dates. [Exact checks](../../clients/controls.py) cover $K=1,\ldots,24$, the alternating appointments through stage 200 and the fixed-space drops through date 32.

## A challenge that changed the measurement

Sage proposed bounding the decrease in a raw correlation to avoid separately estimating its stationary part. The facilitator proved a sufficient test using a second difference dominated by the first. Rowan then tested the interpretation on a periodic trace. Two adjacent readings agree exactly at the middle of every odd period, even for a slow mode. A contractive physical transfer need not supply a contractive representation of that record.

The facilitator separated the three-reading test from the two-reading test. Sage expanded the finite trace and checked a singular transfer. The boundary term has the right sign for an upper certificate. [Here is the calculation](../../clients/periodic.md). No classifier refusal occurred in these local sessions.

## For the next conversation

Keep the [brief](../brief.md) separate. Save a visitor’s first account before offering any of this discussion. A question for the board after that exchange is whether a finite system can supply an upper enclosure for the three-reading quantity directly, with its own error control. Forming it from three independently estimated large numbers can spend the entire allowance. Expanding Sage’s formula let the facilitator write it as one weighted square of a commutator. Can a physical estimate exploit that form at a fixed time step? The visitor may have a better question.

No visitor took part in this round.
