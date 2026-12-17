# Rowan · first account

As received before the exchange. See the [correction](README.md#the-first-number) before using the first pair of inputs.

Take equally spaced readings $C_{-2},\ldots,C_2$ and request $s=t+t^{-1}$. Put $D_k=C_k-C_{k+1}$. Then

$$
D_{k-1}+D_{k+1}=sD_k.
$$

**The coordination failure.** A reader sees the five values and keeps the central three differences, correctly removing the unknown background. A solver receives only those differences and divides $D_{-1}+D_1$ by $D_0$ when possible. At a turn $C_0=C_1$, the reader has discarded the answer.

Here are two exact inputs, in date order

$$
(7/2,3,2,2,3),\qquad (13/3,3,2,2,3).
$$

Their respective $(B,a,b,t)$ are $(0,4/3,2/3,1/2)$ and $(5/4,9/16,3/16,1/3)$. Even the four surviving raw values agree. Both solvers see $(1,0,-1)$.

**A safe discard.** Form $Q_k=C_{k-1}-2C_k+C_{k+1}$. The reader may pass just $Q_0$ and $Q_{-1}+Q_1$, since

$$
Q_0=(s-2)(a+b)>0,\qquad Q_{-1}+Q_1=sQ_0.
$$

Recover $t=2/(s+\sqrt{s^2-4})$. No knowledge of the turn location is needed.

If each raw value changes by at most $\eta<Q_0/4$, the new quotient obeys

$$
|\widehat s-s|\le\frac{(8+4s)\eta}{Q_0-4\eta}.
$$

Thus the central division introduces an Extra Leaf at $D_0=0$ even for fixed positive curvature. Vanishing amplitude genuinely loses information, as all five readings approach the same constant for any fixed $t$.

**Chalkboard question.** If the reader must discard one endpoint before seeing the turn, can it guarantee recovery for every allowed input?
