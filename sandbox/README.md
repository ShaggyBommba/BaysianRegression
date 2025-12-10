## Bayes' Theorem

Bayes' theorem describes how to update the probability of a hypothesis $H$ given observed data $O$:

$$
P(H|O) = \frac{P(O|H)P(H)}{P(O)}
$$

- $P(H|O)$: Posterior probability of hypothesis $H$ given observation $O$
- $P(O|H)$: Likelihood of observing $O$ if $H$ is true
- $P(H)$: Prior probability of $H$
- $P(O)$: Marginal probability (evidence) of $O$

Alternatively, Bayes' theorem can be written using the joint probability:

$$
P(H|O) = \frac{P(H, O)}{P(O)}
$$

where $P(H, O)$ is the joint probability of $H$ and $O$.

**Key identities:**

- **Product rule:** $P(O|H)P(H) = P(H, O)$
- **Marginalization rule:** $P(O) = \int P(O|H)P(H)\,dH$

These rules form the foundation of probabilistic inference.

---

### Example: Reasoning About White Swans

Consider the hypothesis that all swans are white. We observe several swans and want to reason about this hypothesis using Bayes' theorem.

To systematically explore the possibilities, we can construct a truth table:

| Hypothesis                  | Observation            | Consistent? |
| :-------------------------- | :--------------------- | :---------- |
| **All swans are white**     | **Observe only white** | **Yes**     |
| All swans are white         | Observe a non-white    | **No**      |
| **Not all swans are white** | **Observe only white** | Yes         |
| Not all swans are white     | Observe a non-white    | Yes         |

If we observe a white swan, both hypotheses remain possible. Thus, a single observation does not allow us to conclusively determine whether all swans are white.

#### Bayesian Reasoning

We can use Bayes' theorem to update our belief as we make more observations. Suppose we make $n$ independent observations of white swans.

Let:

- $H$: All swans are white
- $\neg H$: Not all swans are white
- $O(n)$: $n$ independent observations of white swans

Assume that under $ \neg H$, the probability of observing a white swan is $1 - \epsilon$, where $\epsilon$ is the probability of seeing a non-white swan.

Then:

$$
P(O(n)|H) = 1
$$

$$
P(O(n)|-H) = (1 - \epsilon)^n
$$

Applying Bayes' theorem:

$$
P(H|O(n)) = \frac{P(O(n)|H)P(H)}{P(O(n)|H)P(H) + P(O(n)| \neg H)P( \neg H)}
$$

Substituting the likelihoods:

$$
P(H|O(n)) = \frac{P(H)}{P(H) + (1 - \epsilon)^n (1 - P(H))}
$$

As $n$ increases, $(1 - \epsilon)^n$ decreases, so our belief in $H$ increases with more consistent observations.
