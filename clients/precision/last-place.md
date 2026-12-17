# The last place

[One Bit, §12a](../../paper/one-bit-is-all-you-need-and-you-aint-got-it.md#12a-the-last-place) · [Exact replay](last_place.py)

How many ways are there for Kahan’s two clerks to go on exchanging their figures? At four places there are three hundred. Give them another place. There are still three hundred.

We use the example on p. 4.2 of W. Kahan, *Gauss-Seidel Methods of Solving Large Systems of Linear Equations* (Toronto, 1958). His equations are

$$
x=.01+.96y,\qquad y=.01+.96x.
$$

At the beginning of a sweep both entries are multiples of $h=10^{-p}$, with $p\ge4$. We allow any such pair, with no bound on its size. Calculate each proposal exactly. Only the write is subject to rounding. One sweep writes both entries once.

* **Gauss–Seidel.** Write the new $x$ and use it in calculating the new $y$.
* **Jacobi.** Calculate both proposals from the old pair.

See pp. 2.1–2.2 and 4.1–4.4 of the thesis. The Jacobi exchange at four places and the prescription for rounding are Kahan’s. The two starts, the changes in precision and the count below are our work with his example.

## The entry about to be rubbed out

Let $z$ be the exact proposal and $x$ the entry it is to replace. In Prescription 4.3 we drop the fraction of a unit in the change, keeping its sign. The write is

$$
x+h\operatorname{trunc}((z-x)/h).
$$

If $z$ is on the grid, write it. Otherwise it lies strictly between two adjacent grid points. Starting from below we reach the lower one. Starting from above we reach the upper one. Thus the answer to *was the old entry above the proposal?* suffices. Both answers can be required for the same proposal.

Take $y=.2490$ and use Gauss–Seidel. In exact arithmetic the first replacement of $x$ gives $.24904000$ and that of $y$ gives $.24907840$, whatever the old $x$. Here are two starts at four places.

| Old $x$ | Change in $x$ proposed | New $x$ | Change in $y$ proposed | New $y$ |
| ---: | ---: | ---: | ---: | ---: |
| .2510 | −.00196000 | .2491 | +.00013600 | .2491 |
| .2490 | +.00004000 | .2490 | +.00004000 | .2490 |

Neither pair will move again. Each component of the residual is $.000036$ in the first case and $.000040$ in the second. Both residuals round to zero to the nearest four places. The errors in the entries are nine and ten units respectively.

A clerk who still has the old entry can make the comparison himself. The bit is needed when handing him **only the exact replacement** and asking him to perform this particular write.

## Give the clerks another place

Measure displacements from the solution $.25$ in units of $h$. Write $a=(x-.25)/h$, $b=(y-.25)/h$ and $q=24/25$. The two proposals in these units are $qb$ and $qa$, using the appropriate value of $a$.

**Keep the starts.** At five places $.24904$ itself is on the grid. Both histories now agree at the first write and ever afterwards. For every $p\ge5$ the initial deficit in $y$ is $k=10^{p-3}$ units. The first deficit in $x$ is exactly $qk$. From then on each entry approaches the solution from below. Given the last deficit $j$, the next is $\lceil qj\rceil$, since the entry being replaced is at least as far below the solution as the last one. This preserves the ordering. The deficit decreases strictly for $j\ge25$ and cannot pass below 24. Both entries finish at $.25-24h$.

**Keep the distance in last places.** Start instead at $(10,-10)$ and $(-10,-10)$ on each grid. The proposed first entry is always $-9.6$. The two permanent pairs are $(-9,-9)$ and $(-10,-10)$. We can choose the precision to settle the original disagreement. At every precision there are two starts which disagree.

## The exchanges

Now use Jacobi and keep Kahan’s original start $(.2510,.2490)$. The entries begin on opposite sides of the solution at equal distances $k=10^{p-3}$. After one sweep their sides are exchanged unless they have met. The new distance in units is

* $\operatorname{nearest}(qk)$ on rounding the proposed entries to nearest,
* $\lfloor qk\rfloor$ on truncating the changes, since the alteration has magnitude $k+qk$.

The second rule brings them together in finitely many sweeps. The first keeps them apart indefinitely. For nearest rounding we count the sweeps **before entering** the exchange and give the final distance of either entry from the solution in last places. Zero sweeps means the initial pair is already on the cycle.

| Places | Sweeps to exchange | Distance | Sweeps to agreement by 4.3 |
| ---: | ---: | ---: | ---: |
| 4 | 0 | 10 | 10 |
| 5 | 48 | 12 | 51 |
| 6 | 105 | 12 | 105 |
| 8 | 218 | 12 | 218 |
| 13 | 500 | 12 | 500 |

At thirteen places, on the five hundredth sweep, one pair enters its two-cycle and the other agrees exactly.

## All starts

| Write | Order | Fixed pairs | Cycles of length two |
| --- | --- | ---: | ---: |
| Nearest | Gauss–Seidel | 25 | 0 |
| Nearest | Jacobi | 25 | 300 |
| Prescription 4.3 | Gauss–Seidel | 49 | 0 |
| Prescription 4.3 | Jacobi | 49 | 0 |

**Nearest.** Put $f(j)=\operatorname{nearest}(qj)$. No half ties are possible since 25 is odd. The integers from $-12$ to $12$ stay put. For $j\ge13$ we have $12\le f(j)\lt j$, and $f$ is odd. An integer outside the interval therefore reaches its nearer endpoint.

Jacobi sends $(a,b)$ to $(f(b),f(a))$. After finitely many sweeps the only remaining operation is exchange. Every pair in the interval occurs by starting there. This gives 25 fixed pairs and one cycle for each unordered pair of distinct integers, or $\binom{25}{2}=300$. Gauss–Seidel sends $(a,b)$ to $(f(b),f(f(b)))$. Both entries eventually equal the same fixed integer.

**Prescription 4.3.** Use the quadratic from Kahan’s (4.4), expressed as the deficit from its maximum and measured in squared grid units,

$$
Q(a,b)=a^2+b^2-2qab=(a-qb)^2+(1-q^2)b^2.
$$

Let $d$ and $e$ be the integer changes in a Jacobi sweep. Truncation towards zero gives $d(qb-a)\ge d^2$ and $e(qa-b)\ge e^2$. Hence

$$
\begin{aligned}
Q(a+d,b+e)-Q(a,b)
&=d^2+e^2-2qde-2d(qb-a)-2e(qa-b)\\
&\le -(1-q)(d^2+e^2).
\end{aligned}
$$

For Gauss–Seidel apply the same calculation one entry at a time with the other change zero, using the current pair each time. Every sweep which moves either entry lowers $Q$ by at least $1/25$. Since $Q\ge0$, every start comes to rest.

At rest $|a-qb|\lt1$ and $|b-qa|\lt1$. Subtraction gives $(1+q)|a-b|\lt2$, so the integers differ by at most one. If $a=b+1$, then $a-qb=1+b/25\lt1$ requires $b\lt0$, while $b-qa=a/25-1\gt-1$ requires $a\gt0$. Adjacent integers cannot do this. Interchanging them gives the other case. Thus $a=b$, and then precisely $|a|\lt25$ is allowed.

In these equations the rule that abolishes all three hundred exchanges gives the clerks twenty-four additional ways of coming to rest.

## Replay

From the root of Underhand run

~~~
python3 clients/precision/last_place.py
~~~

The program uses integers and rational arithmetic. It checks the two accounts and the ten successive distances, varies the precision from four through thirteen places, then starts with the whole square $-50\le a,b\le50$. It checks that each sweep stays in the square and checks the decrease of the quadratic for both orders under Prescription 4.3. Repeatedly taking the image of the square leaves exactly the periodic states. On a finite set the map permutes its eventual image, and no image can lose a point on a cycle. The proof above covers starts beyond the square.
