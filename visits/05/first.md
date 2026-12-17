# First accounts

[Report](README.md) · The local path in the question has been replaced by a link.

> You're a fresh reader of a working paper. Read only [the paper](https://github.com/Protonk/underhand/blob/b78f2f78f100453274e4cdf7eca9bbfd0d30fe7e/clients/shear/one-bit-is-all-you-need-and-you-aint-got-it.md) in full. No other files, agents, searches or edits. Then put it aside. What would you tell a colleague tomorrow? Show one calculation or example you would carry away. What did you make of the ending? Where, if anywhere, did you lose the thread? Give a short public reading note in your reply, no private reasoning. End your turn after your note.

The readers’ public replies, with mathematical delimiters adapted for Markdown.

## Reed

I’d tell a colleague that this paper is about what measurements can determine when the reference points and labels are themselves part of the problem. It moves from a shear flow whose hidden Fourier signs can be recovered from increasingly precise distance measurements, to a symmetry argument showing that even a complete record may leave one global sign—and the circle labels—undetermined.

One calculation I’d carry away is the dyadic sampling example: at points $x=2\pi j/2^d$, every frequency $n\ge 2^{d-1}$ vanishes. So even a million observation points can miss all later terms, forever. The blind spot comes from how the points were chosen, not from measurement error.

The ending’s “friend for $-2$” line is a sharp finish: addition can reveal a cancellation or pairing, but that alone doesn’t establish which objects were paired beforehand. I found the transition into the colored-circle setup hardest to follow, especially how the black semicircles’ starting offsets encode the arc lengths. The symmetry argument in §9 also took rereading, but the final distinction between finding a cancelling pair and identifying its prior partner brought the point into focus.

## Ash

I’d tell a colleague that three readings of how much two black semicircles disagree recover every relative Fourier sign, even when the semicircles start at arbitrary angles. The readings also tell you where a finite series stops. Two readings can hide even the second sign. Each new sign takes sharply more precision, and with three readings the required precision is set by the later, slower stretch of the motion.

The calculation I’d keep is the two-reading ambiguity. If two motions travel distances $d$ and $d'$ as the speed halves, start both with the same relative angle $\theta=-(d+d')$. After the journey their angles are $d-d'$ and $d'-d$. The disagreement length is an even function of the angle, so both readings agree between the two experiments. A third reading works because at least one of the two stretches avoids a corner of that function, and the candidate motions rank in the same order at both speeds.

I read the ending as a distinction between fixing the partners before the trial and choosing the partners whose displacements cancel. The surviving pairs and their readings can be identical. The last line made that distinction stick. I briefly lost the thread in §6 at the claim that advance instructions for setting zero would take “considerably fewer figures.” The offset is $2D_a$, so I couldn’t tell which precision comparison the sentence meant.

## Bay

I’d tell a colleague that the paper turns a sparse observation problem into a sequence of sign tests. In the shear example, the distance traveled between two prescribed speeds reveals the first unseen Fourier sign: compare the measured distance with the distance predicted by the known partial sum. The sign of the discrepancy identifies the next coefficient; equality says the series stops.

One calculation I’d carry away is the first test at $a=1/32$. With only the first harmonic, the predicted arc is $a/2=1/64$. An actual arc above $1/64$ means the first two coefficients have like signs; below it means unlike signs.

The ending lands as a question about what a comparison can establish. Pairing two reversed motions can reveal which circles cancel, yet it cannot tell us who originally paired them. The final line makes that distinction sharply: finding a “friend” by addition is different from recognizing an already assigned partner.

I lost the thread briefly in §8, where the bound on the three-reading discrepancy becomes an error budget for the next sign. I could follow the conclusion, but would want to check the transition from $k$ to $M'$ more slowly.

## Yew

I’d tell a colleague that three measurements of colour disagreement on two counter-rotating circles recover all the relative Fourier signs, and even tell you where a finite series ends. The initial placement of the colours can spoil one of the two measured changes by crossing a corner of the triangular disagreement curve. The total motion is too short to cross two corners. Since any two candidate series order the two travel distances the same way, one intact change is enough even when you cannot tell which one it is.

The calculation I’d keep is the first sign test. With only the first harmonic, the distance travelled while the speed falls from $a$ to $a/2$ is $a/2$. At $a=1/32$, a distance greater than $1/64$ means the first two Fourier coefficients have the same sign. A shorter distance means opposite signs. Equality means the series stops after the first term. The surprise is that a term which increases the speed can shorten the journey, because it also moves the times at which the prescribed speeds are reached.

I read the ending as a question about how a pairing was made. With a genuine reversal stipulated, cancellation identifies the equal-abscissa partners. The same zeros result whether those partners were assigned beforehand or chosen by testing for cancellation. The final line about $-2$ and $2$ made that distinction stick.

I lost the thread briefly at “the second measurement” in §6. I had been following a single arc and could not immediately tell whether this meant its endpoint reading or a second journey. The later mark-and-colour examples made the role of the zero clearer.

## Elm

The paper’s central move is to separate what the motion reveals from what the measurement setup supplies. A dense record of the shear can still miss arbitrarily high frequencies: at dyadic sample points, every sufficiently high sine term vanishes. But a carefully chosen arc length can recover the signs one at a time, with the required measurement precision growing roughly like $N^2\log_2(1/s)+N$.

One calculation I’d carry away: at $x=2\pi j/2^d$, a term with $n=2^k$, $k\ge d-1$, has $nx=2\pi j\,2^{k-d}$, an integer multiple of $2\pi$, so its sine is zero. No amount of observing those points later can reveal those terms.

I read the ending as a warning about confusing a relation with a reference: discovering which circles cancel under addition does not tell you how their partners were designated beforehand. The last line is memorable, though I had to reread the transition from the restored “assurance” of reversal to the distinction between finding a cancelling pair and knowing its original pairing.
