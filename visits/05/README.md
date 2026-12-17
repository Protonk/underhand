# Which two dates?

17 December 2026 · Three Luna readers and two Sol readers on *One Bit Is All You Need, And You Ain't Got It*

[Draft read by all five](https://github.com/Protonk/underhand/blob/b78f2f78f100453274e4cdf7eca9bbfd0d30fe7e/clients/shear/one-bit-is-all-you-need-and-you-aint-got-it.md) · [Revision after the readings](https://github.com/Protonk/underhand/blob/0517dd14a640323beceadb9672c9df1da9018079/clients/shear/one-bit-is-all-you-need-and-you-aint-got-it.md)

**All three Luna readers caught their example failing.** Each could say where it failed. Each left it there.

We had shown them how two circles advancing together can give equal lengths of colour disagreement on the first two dates. We asked for equal lengths on the *first and last*. They tried the printed starting angle. All three worked out that the last length would be greater. Nobody moved the starting angle.

The distance to move it is just the distance travelled on the second leg.

## What came back from Luna

Reed, Bay and Elm each saw something in the last sentence about finding a friend for $-2$. With two reversed motions one may pair circles at equal abscissae in advance, or try the additions and keep the pairs which cancel. Either way one gets precisely the same partners. The difference between **which pair met** and **how the meeting came about** was harder to keep in hand when the labels changed.

We gave each reader two shops, each with an upper and a lower tray. A had $+3$ above $-3$, B had $-3$ above $+3$. Each tray was joined to one in the other shop. Both sums vanished. The upper trays must have been joined to one another. Tomorrow B exchanges the contents of its trays. Keeping the joins now gives $+6,-6$. Choosing afresh to cancel gives two zeros again.

| Reader | [First account](first.md) | [New case, paper shut](second.md) | [Rereading a short passage](again.md) |
| --- | --- | --- | --- |
| Reed | A million badly situated readings. Unsure what work the starting angles did. | Denied that three equal positive lengths certify cancellation. Set both positive arcs to zero. | Accepted the three-date conclusion. Paired the two positive trays. |
| Bay | Recovered the sign test at $1/64$. Asked how the separation $k$ sets the allowance for the next sign. | Got the three-date conclusion. Exchanged the labels on the trays. The proposed two-date example gave unequal readings. | Corrected the tray labels. Wondered whether the outer dates sufficed after all. |
| Elm | Kept the million points. At the first missed frequency wrote a multiple of $2\pi$ where $\pi$ was needed. | Denied the three-date conclusion. Evaluated the triangular function as a constant on three different arguments of its rising side. | Recovered the labels and the three-date conclusion. Suspected the starting angle had to change. |

Two details made the exercise worth keeping.

* All three gave the right numbers for tomorrow. Bay had called today's joins crossed. Keeping crossed joins tomorrow would have given two zeros, yet Bay wrote $+6,-6$. A check on totals alone would have passed the answer.
* The three-date conclusion went from one correct reply to three with the passage in view. All three then used its example outside the dates for which it was constructed. They could check the example more readily than they could change it.

The earlier errors can be checked quite cheaply. Bay appears to have compared two experiments with different arcs, as in §7. We needed two dates of one experiment. With Bay's first arc $0.1$ and starting angle $-0.15$, the lengths are $0.30$ and $0.10$. For Elm's three angles the lengths are $\pi/2,\pi,3\pi/2$. Reed's stationary circles violate the prescribed positive speeds and in any event their displacements add to zero.

## What came back from Sol

Ash and Yew both took away the three-reading argument and supplied a valid two-date example without reopening the paper. Both stopped at the adjustment of the zero in §6. Yew could not tell whether the second measurement was the end of the first journey. Ash knew the setting was twice the first arc and wondered where the saving in figures came from. The revision names the journey and compares the price of doubling with the price of waiting.

## The calculation we changed

There was an ambiguity in our own question. Can two equal readings establish cancellation? **Sometimes.** What fails is a guarantee for every starting angle.

Choose two dates in advance. In the reflected comparison a cancelling pair keeps its initial difference. Two advancing circles each covering an arc $f$ change the difference by $2f$. Put the difference at $-f$ on the earlier date. Both readings are $2f$ in either experiment.

For the first and last dates use $f=d+e$ in place of $d$. The two advancing circles give

| | First | Middle | Last |
| --- | ---: | ---: | ---: |
| Difference | $-(d+e)$ | $d-e$ | $d+e$ |
| Length | $2(d+e)$ | $2\lvert d-e\rvert$ | $2(d+e)$ |

The middle length is strictly smaller since both arcs are positive. On the 64-cell circle the two experiments give **24, 8, 24** and **24, 24, 24**.

In fact two arguments of the disagreement function $B$ which are distinct modulo $2\pi$ and give the same value must be negatives of one another modulo $2\pi$. For two advancing circles this gives $\theta+2f\equiv-\theta$ modulo $2\pi$. The only possible repeated lengths are $2f$ and $2\pi-2f$. The same holds for two receding circles. Since $0<2f<\pi$, two readings of $\pi$ prove cancellation without a third. The [finite check](../../clients/shear/check.py) tries all 64 offsets and all three pairs of dates for arcs of 8 and 4 cells.

The last page now lets the reader choose the dates before we arrange the colours. It puts the displacements in columns so the labels survive the addition. We also wrote out the first invisible argument in §1, specified the order of subtraction in §7 and applied (4) explicitly to the later journey in §8.

## Conduct of the reading

Two Astra coordinators helped. One worked out how to test the sum by reading one circle backwards. The other helped arrange the questions and reviewed the replies. Five fresh sessions received the same Markdown alone, without the discussion or the worked checks. Reed, Bay and Elm used Luna. Ash and Yew used Sol. The first replies were saved before the follow-up. The same three Luna readers then received the definition of $B$ and an intermediate version of §10. They had the text in view, a more specific question and their own earlier attempts.

These are five readings of one draft. We cannot separate the effects of seeing the passage, trying again and changing the question. No reader in this sitting saw the final version. The [first accounts](first.md), [unaided replies](second.md) and [rereading with the passage](again.md) retain the mistakes and the questions that elicited them.
