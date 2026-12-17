# What the clock may print

These two experiments change the [handoff](README.md). One gives the fraction to Dido and withholds it from the clock. The other gives Dido only a denominator and an orientation. The two message prices answer different questions.

## Can the date stamp have a fixed alphabet?

Dido has $p/q$ in lowest terms, $0<p<q$, $q>2$. The clerk knows the closure day $T$. No arrival time or other reading is available to Dido. If the clerk also sees $q$, one bit suffices. The two possible days are $q+d,2q-d$ for coprime $0<d<q/2$, so report which side of $3q/2$ the event falls on. Conversely every such pair occurs. Choose $p$ inverse to $d$ modulo $q$. Its two predecessors have denominators $d,q-d$ by the determinant calculation.

**With the day alone there is no bound on the alphabet.** Join two days by an edge if one fraction could call for either of them. The clerk must color adjacent days differently.

Given $k\ge2$, put $P=3k!$, $a_i=1+iP$ for $k<i\le2k$. The $k$ days $3a_i$ form a clique. Indeed $a_i<a_j<2a_i$ for $i<j$. A common prime factor would divide $j-i$ and hence $P$, impossible. Put $q=a_i+a_j$ and $d=2a_i-a_j$. Then $0<d<q/2$ and $\gcd(q,d)=\gcd(q,3a_i)=1$, since $q\equiv2\bmod3$. These yield precisely the two days. Multiplying $P$ by any fixed positive $M$ keeps all the witnesses at the same $q\bmod M$. Giving the clerk that residue still cannot bound the alphabet.

**How coarsely may the clerk know $q$?** Sage checked the graph and found a sharp change between two groupings. The clerk gets $\lfloor q/L\rfloor$ and the day. Dido can compute the group from her own $q$.

* Days outside multiples of three can be colored in two colors by residue. The endpoints sum to $3q$, so such an edge joins unlike residues. The other edges lie entirely among multiples of three. There $3\nmid q$ by coprimality.
* For $L=3$, at most two possible $q$ remain within a group on the latter component. Each gives a matching, since the partner of $T$ is $3q-T$. Paths and even cycles suffice. Two symbols work and one cannot.
* For $L=4$, the days $21,27,30$ form a triangle using $q=16,17,19$ in one group. Three symbols suffice. Among multiples of three there are at most three matchings. A nonempty finite subgraph of minimum degree three would be closed under all three reflections. Two distinct ones compose to a nonzero translation, impossible on a finite set. Delete a vertex of degree at most two, repeat and color in reverse order. Each group contains only finitely many relevant dates.

`clock.py` checks the triangle and examples of the cliques for $2\le k\le15$ with $M=7$. This clerk is told which day to stamp. [Recognizing it](README.md#the-cost-of-saying-now) is a different job.

## A clock that goes round

[Sage's first calculation](sage.md) keeps $q\ge2$ and the parity of the original digit index. The previous denominator $r$ is a unit modulo $q$. The parity selects the numerator and head once $r$ is known. Give the clerk two more known digits $a,b$ and show Dido only the return time modulo $q$. The time is $q+(b+1)(aq+r)$, so she learns exactly $r\bmod m$ for $m=q/\gcd(q,b+1)$. All divisors occur. A message with $\varphi(q)/\varphi(m)$ symbols suffices and is necessary. Every possible reading has that many preimages by reduction of units. With two successive ones the price is a bit just when four divides $q$.

Rowan considered choosing the block **after** Alice has written. Both know the menu. Dido will know the choice. Decompose the units using the Chinese remainder theorem and ordinary prime-power digits. An observed divisor reveals a prefix of each component. The first digit at an odd prime $p$ has $p-1$ choices. The first at two is fixed. Each further digit at $p$ has $p$ choices.

* For two possible observations, write $x,y$ for ranks of digits private to the respective observations and $z$ for what neither observes. Send $z$ and $x+y$ modulo the larger private alphabet size. Either observation decodes, at the exact price of the more expensive choice.
* For the menu of **all nonconstant** readings, take the first variable digit of each component, modulo four when present and modulo each odd prime. Sort these ranks $x_i$ by alphabet sizes $d_1\le\cdots\le d_k$. Send every higher digit and $(x_i-x_1)\bmod d_i$ for each $i>1$. Every allowed observation supplies some $x_i$. Recover $x_1$ since its rank is below $d_i$, then all the others. The price $\varphi(q)/d_1$ is forced by the reading that reveals just the smallest alphabet. At $q=2$ the unit is already known.

[Rowan's search](clock_menu.py) checks intermediate menus through $q=2159$. For each possible largest price it suffices to serve **all** readings at or below that price at once. Remove observations that reveal more than another remaining choice. Of those threshold menus, 1,572 had more than two incomparable choices. For those the script constructs a message and checks it against the actual residues. The others use the preceding argument. Run separately with `python3 visits/03/clock_menu.py`. The search tries only a bounded family of messages. Rowan reported a stalled search at $q=2160$. The separate call `check(2160, Counter())` succeeded on replay here. Failure to find a message in this family would give no lower bound.
