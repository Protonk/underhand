# Forays

From the repository root, run `lake -d finite build` once. Change a line in any of these files and run its command again.

### [Cuts](Cuts.lean)

```sh
lake -d finite env lean forays/Cuts.lean
```

The last list in each answer names the switches free to change, counting from zero. An empty list means the join succeeded and the ring is still. `none` means we couldn’t make the cut. Try all three pieces at once. Then join the first two and see whether they will take the third.

### [Lengths](Lengths.lean)

```sh
lake -d finite env lean forays/Lengths.lean
```

The two circles have 64 cells apiece. Each pair of numbers says how far **one** circle travels on the first and second legs. Its companion travels just as far the other way. Can two different journeys leave the same three lengths of disagreement? Change `(4, 2)` to `(7, 5)`. Which sentence in [Two black semicircles](../paper/one-bit-is-all-you-need-and-you-aint-got-it.md#7-two-black-semicircles) would you have to give up?

### [Appointments](Appointments.lean)

```sh
lake -d finite env lean forays/Appointments.lean
```

Add a term that makes the motion faster at every date. Keep the dates of departure and arrival. Then keep the speeds of departure and arrival. Which journey is longer? The last three lines bound the distances in the same units. Change the second sign and try again.

### [Office](Office.lean)

```sh
lake -d finite env lean forays/Office.lean
```

One office, one opening letter. At two moves four copies are home. At four moves twenty are home. Change twenty to twenty-one. Could any street have issued the new account?
