# Reading the new paragraph

[Report](README.md) · The local path in the question has been replaced by a link.

> For a re-reading, open only [the passage](#passage-supplied) which has the revised §10 and the definition of B. Now the clerk saves the first and last lengths only. Both are the same positive number. Does that certify cancellation? Give an admissible example listing all three arguments and lengths, and say what equal readings on all three dates would certify. Use the paper’s d and e, with no need for numerical values. Finally in the tray case, both pair sums vanish and A(top,bottom)=(+3,−3), B(top,bottom)=(−3,+3). Using labels, was A top joined to B top or B bottom? Reply briefly for publication.

The readers’ public replies, with mathematical delimiters adapted for Markdown.

## Reed

Equal first and last lengths do not certify cancellation. With $d,e>0$, take the three arguments to be $-d,\ d,\ d+2e$. Their lengths are $2d,\ 2d,\ 2d+4e$: the first and last agree only if $e=0$, so this proposed example does not work. In fact, for both circles advancing, the revised section’s example has unequal first and last lengths.

For tray labels, the zero pair sums with $A=(+3,-3)$ and $B=(-3,+3)$ mean A top joined to B bottom, and A bottom to B top. Equal readings at all three dates certify cancellation in the prescribed comparison; the equal positive readings need not be zero.

## Bay

Equal first and last lengths do not certify cancellation. For a cancelling pair, take arguments $(-d,-d,-d)$: the lengths are $(2d,2d,2d)$. For two advancing circles, take $(-d,\ d,\ d+2e)$: the lengths are $(2d,2d,2d+4e)$. The first and last are not equal in this example, so instead compare the first and last under $B$: since $d+2e<\pi$ and $d+2e>d$, these lengths differ. I don’t see an admissible advancing example with equal first and last; the section’s claim that the first two lengths agree while the third changes suggests the saved first-and-last pair distinguishes these cases.

Equal readings on all three dates certify cancellation, under the section’s assumptions.

With labels, A top $+3$ must be joined to B bottom $+3$ for a zero sum? Actually $+3$ cancels $-3$, so A top is joined to B top. A bottom $-3$ joins B bottom $+3$.

## Elm

Equal first and last readings do not certify cancellation. For a noncancelling pair with both circles advancing, take the initial difference to be $-d$. The three arguments are $-d,\ d,\ d+2e$, giving lengths $2d,\ 2d,\ 2d+4e$. The first and last readings are both $2d$ only if $e=0$, so this example does not give equal endpoints. Since the paper’s $e>0$, equal endpoints alone can still occur by choosing a different initial offset, but I can’t establish that from this excerpt without working through the branches of $B$.

Equal readings at all three dates certify cancellation under the stated setup: a noncancelling pair has a nonzero change on at least one step.

In the tray case, zero sums with A $(+3,-3)$ and B $(-3,+3)$ mean A top was joined to B top, and A bottom to B bottom.

## Passage supplied

> From §7, Write $d=D_a$, $e=D_{a/2}$. Let the beginnings of the two black semicircles differ at first by $\theta$. The length of disagreement is
>
> $$
> B(\theta)=2\min_{j\in\mathbb Z}|\theta-2\pi j|.
> $$
>
> ## 10. The two additions
>
> We can do without a first circle if we can keep two circles together.
>
> Put beside (1) a second motion with all the signs reversed. For the moment we are given that the reversal was made at the same abscissae. Between the speeds $a$ and $a/2$ we have four displacements in the common sense of $y$,
> $$
> +d,\quad -d\qquad\hbox{and}\qquad +d,\quad -d.
> $$
> Their sum is zero. Add them in pairs, one from each motion. There are just two ways of doing this.
>
> | Circles put together | Sums, in either order |
> | --- | --- |
> | Those at equal abscissae | $0,\quad 0$ |
> | Those at unequal abscissae | $2d,\quad -2d$ |
>
> It will do to examine either sum, provided we do so before adding it to the other.
>
> We can make the trial with the colours of §7. Keep the partners together for the three readings. Compare the colour at $y$ on one circle with that at $b-y$ on its partner, keeping $b$ fixed. If the black begins at $y_0$ on the second circle, it begins at $b-y_0-\pi$ when read backwards. A displacement of $v$ therefore counts as $-v$, and the difference of the two beginnings changes by the *sum* of the displacements.
>
> If the sum vanishes, the three lengths of disagreement are equal. They need not be zero.
>
> Suppose that both circles advance. We have (7) again. The two steps $2d,2e$ together cover less than $\pi$, the distance between consecutive corners of the graph of $B$. On at least one step the graph is straight, of slope $2$ or $-2$. One of the changes of length is therefore $4d$ or $4e$ in absolute value. The same argument applies if both circles recede.
>
> Begin, for example, with a difference $-d$. For a cancelling pair it remains $-d$. For two advancing circles the three differences are
> $$
> -d,\qquad d,\qquad d+2e.
> $$
> The first two lengths are $2d$ in either experiment. The third is $2d$ in the one and $2d+4e$ in the other.
>
> Thus if our addition fails to give zero we obtain the whole series of relative signs, by Theorem 2. Compare $y$ with $b+y$ instead, and it is the cancelling pair which gives us this information.
>
> What have we learnt by obtaining two zeros? If we were given the reversal, we have established that equal abscissae were paired, without naming either of them. Withdraw the assurance of the reversal. Two copies of the very same motion with unequal abscissae paired will do as well. Interchange the circles of the second copy, taking their colours with them, and every comparison survives.
>
> Give us the reversal again. We know now who met. How were the meetings arranged? We may have joined the circles at equal abscissae before the signs were given. Or we may have tried the additions and kept the pairs which gave zero. We shall have secured precisely the same partners.
>
> It is one thing to find a friend for $-2$ by addition. It is another to find, on adding, that its friend is $2$.
