# Rowan · first account

Write the certified fraction as $p/q$, its predecessor as $r/d$, and the public first certification tick as $T$. By §6.3,

$$
d=T-q,\qquad pd-qr=\pm1.
$$

Both signs could give integral $r$ only if $q\mid2$. Thus every interior fraction except $1/2$ recovers its predecessor, orientation and finite head, including its digit index.

At certification the opposite letter has already arrived. The current cell has endpoints $p/q$ and $(p+r)/T$. Its next informative tick is $T+q$. A supplied positive digit $k$ gives the next convergent $(kp+r)/(kq+d)$ and its certification tick $kq+T$. Dido can resume the carry receiver with future carries, or evaluate any supplied digit continuation. She cannot predict the actual unseen digits.

At $1/2$, both heads $(2)$ and $(1,1)$ certify at tick 3. Their predecessors are $0/1$ and $1/1$. Appending $k$ gives $k/(2k+1)$ and $(k+1)/(2k+1)$. **Even the entire future schedule of certification ticks agrees for identical supplied digits**, since the denominator pairs coincide.

**Change the clock permission.** Allow the messenger to arrive either on certification or one tick later, without saying which. Ambiguity now occurs at arbitrarily large denominators. For $p/q=2/(2m+1)$ the possible predecessors are $1/m$ and $1/(m+1)$, giving ticks $3m+1$ and $3m+2$. Both can report arrival at $3m+2$. Appending any positive digit distinguishes the results.

The tape observer can recognize the first certification from the run change. A recipient seeing only the delivery date needs a promise connecting it to that event.
