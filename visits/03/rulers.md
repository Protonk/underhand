# The square that hides a quarter turn

Fable read [*What Must Be Put Right*](https://github.com/Protonk/landfall/blob/0ae637a90ae33828bc557e74b4085e2343cd1427/papers/what-must-be-put-right/WHAT-MUST-BE-PUT-RIGHT.md) and proposed pausing one square earlier. At a fixed total the stopped slip determines every gap except the last. Take away the last square and the preceding list is certain. Put it back and one can finish a division or begin another.

At $1/2$ the heads $(2)$ and $(1,1)$ give, on appending 2, the ordinary fractions $2/5$ and $3/5$. Remove the first square from the corresponding five-by-two and five-by-three rectangles. Both leave a three-by-two rectangle, turned a quarter turn between them. Fable pointed out that the stopped square could hide that turn. The ordinary ruler already prices both changes at $1/10$. At $1/3$, appending 2 gives $2/7$ and $3/8$. Now the distances are $1/21$ and $1/24$.

**Fable's question.** Which rulers let Dido enter the magnitude of the change at every stop, without knowing the last gap? The answer may depend on the stop and the digit. It must work for both histories.

## A short list of permitted operations

Take a continuous nondecreasing ruler from $[0,1]$ onto itself. Write it as $G\circ Q$ where $Q$ is Minkowski's question-mark function. We work in the $Q$ coordinate. At total $S\ge2$, the stops are precisely the odd multiples of $2^{1-S}$ in the unit interval. They are the midpoints of dyadic intervals of length $2^{2-S}$. Appending a single digit $a$ moves the reading by $\pm 2^{1-S-a}$, by the two-head formula in Landfall.

Write $M(w)$ for the increase of $G$ over the dyadic interval with binary address $w$, allowing the empty address. The two intervals on either side of the stop have addresses $w0\,1^a$ and $w1\,0^a$. Their increases must agree. This condition is necessary and sufficient.

**A set of permitted single digits forces the ruler to be $Q$ exactly when the set contains 1 and at least one other digit.** This assumes that Dido can make the common repair for each permitted digit at every stop, with a single ruler throughout. On $Q$ all digits work by the formula above.

* Give the left child of every interval a fixed share $p$ of its mass and the right child $1-p$, where $0<p<1$, $p\ne1/2$. Both $w01$ and $w10$ get the same share $p(1-p)$. The largest mass at depth $n$ is at most $\max(p,1-p)^n$. Hence accumulated mass gives a continuous strictly increasing ruler. But $w011$ and $w100$ get different shares.
* Put a single bend in $G$ at $1/3$. For instance use straight segments through $(0,0),(1/3,1/2),(1,1)$. Within any dyadic interval containing the bend its relative position is $1/3$ or $2/3$, since doubling interchanges them modulo one. The largest region examined by any digit $a\ge2$ runs from $3/8$ to $5/8$ of the parent. Every comparison falls on a straight piece. Reflect the example to put the bend at $2/3$. In the original coordinate those two bends are at $[0;2,1,1,1,\ldots]$ and $[0;1,1,1,\ldots]$, the complement of the golden section and the golden section, respectively. Their binary readings are $.010101\ldots$ and $.101010\ldots$.

## One and any other digit

Fix $a\ge2$. At every prefix, including the empty one,

$$
M(w01)=M(w10),\qquad M(w0\,1^a)=M(w1\,0^a).
$$

Here $1^a$ means a string of $a$ ones. We give Fable's tail estimate and a finite-depth version of the last step.

**Bound the ratios before dividing.** For fixed $w$ put $u=w1^j$ and $x_j=M(u10)=M(u01)$. Thus $x_{j+1}=M(u101)=M(u110)$ and $x_j-x_{j+1}=M(u100)$. Partition $u101$ into

$$
u10\,1^\ell 0\quad(1\le\ell<a),\qquad u10\,1^a .
$$

Each of the first pieces has mass at most $M(u100)$. Indeed the first has mass $M(u1001)$ by the short rule. Swapping the final $10$ for $01$ in each subsequent address puts it inside the preceding piece without changing the mass. The last piece has the same mass as $u11\,0^a$ by the long rule at $u1$. The latter interval lies in $u110$ and its interior misses $u1101$, of mass $x_{j+2}$. Hence

$$
x_{j+1}\le(a-1)(x_j-x_{j+1})+x_{j+1}-x_{j+2}.
$$

Sum $x_{j+2}\le(a-1)(x_j-x_{j+1})$ from $j=0$ onwards. The intervals $w1^{j+1}0$ for $j\ge1$ exhaust $w11$ up to its right endpoint. Continuity sets the remaining increment to zero. Therefore

$$
M(w11)=\sum_{j\ge1}x_j\le x_1+(a-1)x_0\le a M(w10).
$$

By reflection $M(w00)\le aM(w01)$. Put $X=M(w01)=M(w10)$. Both children of $w$ have mass between $X$ and $(a+1)X$. Starting at the root of mass one, every child has positive mass, and sibling ratios in either direction are bounded by $a+1$.

**Follow a nearly maximal ratio.** Write $R(w)=M(w1)/M(w0)$ and $B=\sup_w R(w)$. The short rule gives
$$
R(w)=\frac{R(w0)(1+R(w1))}{1+R(w0)}.
$$
On the square $[0,B]^2$ the expression on the right attains its maximum $B$ only at $(B,B)$. Along any sequence with $R(w)\to B$, both child ratios must tend to $B$. Induct down to depth $a$.

Divide each mass in that subtree by $M(w)$. The left and right shares at every split needed for the long rule now tend to $p=1/(1+B)$ and $1-p$. Applying that rule at the chosen prefixes and taking limits gives

$$
p(1-p)^a=(1-p)p^a .
$$

Thus $p=1/2$ and $B=1$. Reflection bounds the reciprocal ratios by one too. The root and every descendant split equally. The readings agree at every dyadic point and hence everywhere.

## What a finite ledger permits

For digits 1 and 2 alone a finite ledger satisfying both tests wherever they fit can always be refined one level. Within each last block of four masses $x,y,y,z$, choose any $0<t<\min(x,y,z)$, assuming the masses are positive. The eight new masses

$$
x-t,\ t,\ t,\ y-t,\ y-t,\ t,\ t,\ z-t
$$

satisfy every new test. Blocks being refined are disjoint. Start with $3/8,1/8,1/8,3/8$. Continue for as many levels as requested and interpolate linearly. Every finite examination can accept that same unequal first block. Keeping the choices forever would leave a nonvanishing increment at a dyadic endpoint somewhere, since vanishing there was the only use of continuity in the ratio bound.

There is a particularly simple extension. Always take $t=y/2$ in this example. At depth $n\ge2$, all interior cells have mass $2^{-n-1}$ and the two outside cells each have an additional quarter. Thus every interior mark reads $G(x)=1/4+x/2$. In fact **every single digit** passes wherever it fits. The tests never touch either endpoint. At any finite depth one can join the outermost marks to zero and one by straight lines. The limiting assignment has jumps at both ends.

[Exact examples](rulers.py) check the unequal shares, the bend at two thirds and this ledger through depth twelve. Run `python3 visits/03/rulers.py`.
