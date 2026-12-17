# A sixteenth of a cell

A proposed steering experiment for Swirl, 16 December 2026 · [Exact checks](alongside.py)

[The two travellers](https://github.com/Protonk/swirl/blob/0d086397563be13e75ff00ffa82da8578e8f1f69/growth/lens/README.md) 359 and 277 travel eight cells in 52 knocks at a constant separation of twelve cells. In the post the switches determine their motions. Here we borrow only their mean pace and their separation. The following commands are new. Each ship advances on its own parallel track. Alongside means a fixed offset of twelve cells along the track.

Use sixteenths of a cell throughout. B leads A. We want each to travel $32/13$ units per knock on average. Both get the same fresh uniform mark from 1 through 13. Each rounds the target to a neighboring grid point with probabilities chosen to give the right mean. The first marks select the higher point.

| Mark | Both on whole cells | A on eighths | B on sixteenths | Change in B's lead with finer commands |
|---|---:|---:|---:|---:|
| 1–2 | 16 | 4 | 3 | −1 |
| 3 | 0 | 4 | 3 | −1 |
| 4–6 | 0 | 2 | 3 | +1 |
| 7–13 | 0 | 2 | 2 | 0 |

Every column totals 32 over the thirteen marks. Both new commands are strictly closer to the target on **every** mark. The old lead was constant. Under the finer orders the change in lead is a random walk with independent increments. Its variance after $n$ knocks is $6n/13$ in these units, or $3n/1664$ in squared cells. Over an infinite continuation it leaves any fixed band almost surely. A sufficiently long run of plus ones would do so from anywhere in the band, and disjoint opportunities to get that run are independent.

Even another way of sharing the draws has a limit. Suppose each ship individually insists on keeping its entire new independent sequence law. Its single-step variance is $120/169$ for A and $42/169$ for B. By the triangle inequality for standard deviations, whatever the dependence between ships, the standard deviation of the change in lead after $n$ steps is at least $\sqrt n\,(\sqrt{120}-\sqrt{42})/13$. A uniform bound on the separation requires changing some part of the contract.

## Keep the one-knock contract

Each knock is active with probability $6/13$, independently. On an inactive knock issue $(2,2)$. On an active knock consult a penny. In state zero issue $(2,3)$ and turn it to one. In state one issue $(4,3)$ and turn it to zero. This schedule has to be available to the issuer of A's order. B can be given just its own order.

Start the penny fair. It stays fair. The ordered pair of commands has exactly the same one-knock distribution as the two fine columns above. Both command processes, fresh and alternating, are stationary. If each order is spent as issued, the change in B's lead is exactly the change in the penny. The lead stays within one unit of its launch value forever. If the initial lead is 192 plus the initial penny, the lead itself is stationary too. The fresh experiment has stationary **increments** and growing positional variance.

Use $d$ independent fair pennies in rotation and consult each again after $d$ knocks. The first $d$ pairs in any window involve distinct pennies. Even their entire ordered law agrees with fresh draws. The total change in lead is the change in the number of heads and never exceeds $d$ units in magnitude. The rotating store is borrowed from [Swirl's echo clock](https://github.com/Protonk/swirl/blob/0d086397563be13e75ff00ffa82da8578e8f1f69/NOTEBOOK.md#let-the-clock-keep-a-penny). Here the new rule changes the temporal law of A's orders. B still hears an independent sequence.

## Come alongside

For this maneuver initialize the penny deliberately to one. This part has a chosen starting phase. B starts 193 units ahead. Until the first active knock the ships advance equally. Then A advances four and B three, leaving exactly 192. The wait is finite almost surely. There is no guaranteed deadline.

From now on B may retain one unit of an order until the next active knock. Add any retained unit to the new order, spend the largest even amount available and keep the remainder. B sees only its order and the carry. On entering formation that carry is zero, just like the scheduling penny. They stay equal.

| B receives | B carried | B advances | B keeps | A advances |
|---|---:|---:|---:|---:|
| 2 | 0 | 2 | 0 | 2 |
| 2 | 1 | 2 | 1 | 2 |
| 3 | 0 | 2 | 1 | 2 |
| 3 | 1 | 4 | 0 | 4 |

The lead is now exactly twelve cells at every knock. If B had spent each order immediately, the lead would be twelve cells **plus precisely the amount in the register**. At the end of every pair of active knocks the account is settled. A demand to settle at arbitrary interruption would change the task. This price counts B's additional memory after capture. The schedule and the shared handoff have already been supplied.

## Which future?

Consider two histories immediately after capture.

| B's first two orders | Both ships' actual moves | B's next order | B must advance |
|---|---|---:|---:|
| 2, 2 | 2, 2 | 3 | 2 |
| 3, 2 | 2, 2 | 3 | 4 |

The date, both positions and both entire flight paths agree. Even the latest completed order agrees. The distinction lives in the old instruction that B partly deferred. With access to its current order and all public motion, with no archive of previous orders, clock phase of the penny or sight of A's next command, B needs at least two internal states. The table above supplies them.

Run `python3 alongside.py`. It checks each coarse and fine command, exact ordered laws with one through six pennies, the two-state transition rule, all 4,096 active/inactive paths through twelve knocks and the two histories.
