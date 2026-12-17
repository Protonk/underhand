# Sage · first account

**Two hidden ones can erase a bit.**

Pause just as a digit closes. Dido keeps the convergent denominator $q\ge2$ and the parity of the digit index, but neither numerator nor earlier calendar. The public clock shows ticks modulo $q$. During the pause the carry reader certifies two further digits $a,b$, fixed in advance. Dido sees the clock only on return. She must recover the original head and resume the exact calculation. Alice may leave a fixed-length message before the pause.

Write $r$ for the preceding denominator. It ranges over all units modulo $q$. The determinant gives $pr\equiv(-1)^{i-1}\pmod q$, and parity selects one of the two finite names for $p/q$. Thus recovering $r$ suffices and is necessary.

At the original closure the clock displays $r$. After one digit it still displays $r$. After two it displays

$$
q+(b+1)(aq+r)\equiv(b+1)r\pmod q.
$$

Put $g=\gcd(q,b+1)$. The clock now specifies precisely $r\bmod(q/g)$. Each fiber has $\varphi(q)/\varphi(q/g)$ elements by reduction of units and the Chinese remainder theorem. Exactly that many messages are needed. Send the rank of $r$ within its fiber.

For $a=b=1$ the cost is **one bit exactly when $4\mid q$**, otherwise zero. At $q=4$ the odd heads $(4)$ and $(1,2,1)$ have preceding denominators 1 and 3. Their return dates are 14 and 18. Both clocks show 2, yet the old convergents are $1/4$ and $3/4$.

Restore the whole return date $N$ and no message is needed. The lost denominator is $(N-q)/(b+1)\bmod q$.

What if Alice has to write before Dido chooses which block to insert?
