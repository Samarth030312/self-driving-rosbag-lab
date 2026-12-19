# Rate and frequency math — work it out on paper

Every health number in this repo comes from one sequence: the sorted timestamps of a single topic's
messages. Call them $t_1 \le t_2 \le \dots \le t_N$ (in seconds). Everything below follows from them.
Nothing here is a black box — pick any run's CSV and reproduce it by hand.

## 1. Rate and period

The **mean publish rate** over a bag is the number of gaps divided by the time they span:

$$ f \;=\; \frac{N-1}{t_N - t_1} \quad\text{[Hz]} , \qquad T \;=\; \frac{1}{f} \quad\text{[s]} $$

$T$ is the nominal **period** — the expected spacing between messages. For `/microros/imu_raw` the
firmware targets $f = 100\ \text{Hz}$, i.e. $T = 10\ \text{ms}$.

> Why $N-1$ and not $N$? $N$ messages have $N-1$ gaps between them. For large $N$ it barely matters,
> but it is the honest count.

## 2. Inter-arrival times, mean and jitter

Define the gaps:

$$ \Delta t_i \;=\; t_{i+1} - t_i, \qquad i = 1 \dots N-1 $$

Their **mean** is just $\overline{\Delta t} = (t_N - t_1)/(N-1) = 1/f$. The spread around it is
**jitter**, the standard deviation:

$$ \sigma \;=\; \sqrt{\frac{1}{N-1}\sum_{i=1}^{N-1}\bigl(\Delta t_i - \overline{\Delta t}\bigr)^2} $$

A healthy sensor topic has $\sigma \ll T$. We report a dimensionless **regularity**:

$$ R \;=\; 1 - \frac{\sigma}{\tilde{T}} \in (-\infty, 1], \qquad \tilde{T} = \operatorname{median}_i \Delta t_i $$

$R \approx 1$ means clockwork; $R$ near 0 or below means the topic stutters. We use the **median**
$\tilde T$ as the nominal period because it ignores a few huge gaps and reflects the true cadence.

## 3. Percentiles beat averages

A mean hides stalls. If a camera runs at 24 Hz but freezes for 1 s once, the mean period barely
moves, yet one frame is 24× late. So we report **tail percentiles** of $\Delta t$:

$$ p_{95},\; p_{99},\; \Delta t_{\max} $$

$p_{99}$ is "the spacing you exceed 1 % of the time". For a 24 Hz topic, $T = 42\ \text{ms}$; a
$p_{99}$ of, say, 200 ms says the worst 1 % of frames arrive 5× late — invisible in the average,
obvious here.

## 4. What counts as a gap (and the deadman link)

We flag a **gap** when a spacing is far larger than the topic's own cadence:

$$ \Delta t_i > \max\!\bigl(5\,\tilde{T},\; \tilde{T} + 0.25\ \text{s}\bigr) $$

The $5\tilde T$ term scales with the topic (a dropout is relative to its normal rate); the $+0.25$ s
floor stops slow 1–2 Hz topics from being flagged for ordinary jitter. The **gap fraction** is the
share of the run lost to gaps:

$$ g \;=\; \frac{\sum_{i \in \text{gaps}} \Delta t_i}{t_N - t_1} $$

One threshold has physical meaning: the STM32 **deadman is 500 ms**. So on `/control/command`,

$$ \Delta t_i > 0.5\ \text{s} \;\Rightarrow\; \text{the car was forced to neutral at } t_i. $$

That is not a statistic — it is the car stopping. The per-run reports call these out specifically.

## 5. Coverage: did the topic last the whole run?

A topic can be perfectly regular yet only cover the first third of a bag (its node died early). Let
$W = t_N^{\text{(bag)}} - t_1^{\text{(bag)}}$ be the whole recording's wall span. For one topic,

$$ C \;=\; \frac{t_N - t_1}{W} \in [0, 1]. $$

$C \approx 1$ is full coverage; $C = 0.4$ means the topic was alive for only 40 % of the run. Low
coverage on a core topic is a node that crashed or was never (de)activated.

## 6. The slowest stage sets the pace (and the latency)

The autonomy chain is camera → perception → planning → control. If each stage $k$ publishes at rate
$f_k$, the **end-to-end update rate cannot exceed the slowest stage**:

$$ f_{\text{pipeline}} \;=\; \min_k f_k . $$

And a one-shot reaction has to wait, in the worst case, a full period at every stage, so the
worst-case sense-to-act latency is bounded by

$$ L_{\text{worst}} \;\lesssim\; \sum_k T_k \;=\; \sum_k \frac{1}{f_k}. $$

For our stack ($\approx$ 24 Hz camera, 20 Hz perception/planning, 50 Hz control) that is roughly
$42 + 50 + 50 + 20 \approx 160\ \text{ms}$ of worst-case reaction time — which, at even 2 m/s, is
~0.3 m of travel before the car responds. That single number is why raising the camera rate matters
more than raising the control rate: you speed up the pipeline by lifting its **minimum**, not its
maximum.

## 7. Sampling: why the camera rate caps what you can see

To reconstruct a motion of frequency $f_{\text{signal}}$ you must sample above the **Nyquist rate**:

$$ f_{\text{sample}} > 2\, f_{\text{signal}}. $$

A 24 Hz camera can only faithfully track visual changes slower than 12 Hz. A lane marking sweeping
through the frame faster than that will **alias** — appear to move the wrong way or jump. This is the
hard ceiling on how fast the car can safely drive on vision alone, and it is set by the slowest,
most expensive sensor.

---

Take any file in `runs/*/\*_topics.csv`, pull one topic's `count`, `dur_s`, `dt_med_ms`, `jitter_ms`,
`dt_p99_ms`, `n_gaps` and plug them into the formulas above. The CSV is just these equations applied
to the timestamps — nothing hidden.
