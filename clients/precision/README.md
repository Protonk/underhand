# When may we subtract?

The curvatures of five consecutive readings are **64, 34, 19**. At a price of one half, the outside two pay half their sum. The middle asks for five quarters of its value.

| Account | Outside | Middle | Paid? |
| --- | ---: | ---: | --- |
| Exact | 41½ | 42½ | No |
| Five significant bits | 42 | 42 | Yes |
| Six significant bits | 42 | 42 | Yes |

Round each bill to nearest, ties to even. Rounding either bill alone gives the right decision. Round both and the errors meet. Change 19 to 21. This time the bills really are equal. Both records are available on the same three multipliers below.

We could have kept five bits. Double 34. From 68 subtract 64. From 19 subtract the 4 left over. **15 falls short of half of 34.** All three writes fit.

## Where the triangle came from

Let $X,Y,Z$ be consecutive curvatures, measured exactly in a common positive unit. For an operator record $c_i=\|A^i v\|^2$ with $A$ bounded and symmetric, its curvature is another such record with preparation $(A^2-I)v$. Consequently $Y^2\le XZ$. This is [Cauchy–Schwarz](../../Underhand/Delay.lean) on the given problem. For a positive sum of powers and their reflections the same inequality follows by summing the individual inequalities and using Cauchy–Schwarz on the summands. The zero multiplier gives only endpoint contributions.

The [window test](../../Underhand/Windows.lean) at $q>0$ is equivalent to

$$
W=X+Z-2Y \ \ge\ \frac{(1-q)^2}{q}\,Y.
$$

Log convexity gives $2Y\le X+Z$. If both outside words are at most $2Y$, we have the triangle with longest side $2Y$. No points had to be placed. For the operator, $W$ in the common unit is precisely the reading of **the twice-differenced preparation** $(A^2-I)^2v$ at the same date. The [proof](../../Underhand/WindowWords.lean) recovers that square without forming a vector, squaring anything or adding the outside readings.

Write $a=2Y$, $b=\max(X,Z)$ and $c=\min(X,Z)$. Then $W=c-(a-b)$, twice the small factor $s-a$ in Heron's formula. Compare [Kahan's two arrangements, slides 27–28](https://cs.nyu.edu/~overton/book/docs/KahanTalk.pdf#page=27). At 24 bits even $a=b=2^{24}, c=1$ will do. The correctly rounded semiperimeter is $a$. Its difference from $a$ is zero. The two subtractions return one in half units.

**Why both subtractions fit.** A binary word of width $p$ is a nonnegative count on some grid of step $2^e$ with fewer than $2^p$ steps to its value. Choose the common unit small enough to use nonnegative exponents. An integer combination lies on the finest grid involved because all the other grid steps are multiples of it. If it is nonnegative and no bigger than each input, it fits by the bound for the input on that finest grid.

* $a-b\le b$ because $a\le b+c\le 2b$. Use the grids of $a,b$.
* $0\le c-(a-b)\le c\le b\le a$. Use all three original grids. The two operands of this last subtraction need not be close.

The sum $X+Z$ in the opening example needs seven bits. A permission for the difference need not extend to the sum.

**Outside.** If $X\ge 2Y>0$, then $X+Z\ge X+Y^2/X\ge 5Y/2$. Multiply through by $2X$ and use $(2X-Y)(X-2Y)\ge0$. Exchange the ends for the other case. Hence $W\ge Y/2$, sharp at $(2Y,Y,Y/2)$. A zero middle passes immediately. For $1/2\le q\le1$ the surcharge $(1-q)^2/q$ is at most one half. No outside subtraction is needed. The older [one-fifth handoff](../handoff.md) lies outside this price range.

**The remaining comparison.** Supply the surcharge as two words $u,v$ with $v>0$ and $2u\le v$. Compare $u/v$ with $W/Y$. Every Euclidean remainder fits the original width by the same common-grid argument. [Word.leRatio](../../Underhand/Arithmetic.lean) does even the intermediate writes with that width. Below one on both sides, invert and exchange. Above or at one on both sides, double the divisors together as far as both dividends allow. A mismatch at the next doubling decides. Otherwise subtract the enlarged divisors exactly and keep the original divisors. This removes a common power of two from the integer parts. It never needs to store a whole continued-fraction digit or either cross product.

The program takes exact curvature words, proof of log convexity and the price pair. The signed test can be applied in either time order. The relation of those words to the raw observations is a separate obligation. The proof counts significant bits per numerical write. It leaves exponent range, control, runtime and work to obtain the inputs unpriced. Lean executes on naturals.

## A failure at every width

Take $p\ge3$, $r=2^{p-1}$ and $4rb^2=1$ with $b>0$. Give the two multipliers $1/2-b$ and $1/2+b$ equal positive weight $g$ with $g(1/4-b^2)^2=4r$. At dates two through five the curvatures of their sum of powers are

$$
8r,\quad 4r,\quad 2r+2,\quad r+3.
$$

They all fit $p$ bits. At $q=1/2$ the two consecutive margins are $+1$ and $-1$. In the second window the **doubled** bills $5r+3$ and $5r+5$ both round to $5r+4$. At $p$ bits their grid step is four. At $p+1$ it is two and both halfway cases pick the even quotient. The detour gives $r-1$ against $r+1$. As the two multipliers draw together the common gain grows. Dividing out that gain shrinks the absolute margin to $1/g$.

There is a second way to make the last window for $p\ge5$. On the fixed multipliers $1/4,1/2,3/4$ prescribe the three contributions to curvature at date three as

$$
4+16d,\quad 4r-16-32d,\quad 12+16d.
$$

A contribution $a$ at multiplier $t$ needs raw weight $a/(t^3(1-t)^2)$. Both $d=0$ and $d=1$ give positive preparations. The three curvatures are $4r,2r+2,r+3+2d$. The margin is $d-1$. The rounded pair is identical. When that pair is all that survives, the reader owes the same evidence two different answers.

[Sheets.lean](../Sheets.lean) checks the identities, widths, rounding on the indicated grids and sample runs. [windows.py](windows.py) starts again from rational weights and checks the rounding and the residue codes. The passage from a single sign to an operator bound still needs [the family of appointments](../../CLAIMS.md#what-passes-to-the-limit--lean).

## Other places to stop

* [The last place](last-place.md) gives two clerks the same exact replacement. Kahan’s rule obliges them to write different numbers.
* [The price of the missing digit](codes.md) computes the change in a tensor price when the middle is doubled. The operational counterexample uses a four-step clock.
* [Reading the two tensor papers](tensor.md) follows the coefficient recovery in §16 and the reset in Figure 5.
* [What came back?](returns.md) follows one unequal write through an entire apparent period.
* [A sixteenth of a cell](alongside.md) gives two travellers individually better instructions and asks what it costs to stay together.
