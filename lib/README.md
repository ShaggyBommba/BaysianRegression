Bayes' theorem:

$$
P(x|y) = \frac{P(y|x)P(x)}{P(y)}
$$

where $P(y|x)$ is the likelihood, $P(x)$ is the prior, and $P(y)$ is the evidence.

This can also be written as:

$$
P(x|y) = \frac{P(x, y)}{P(y)}
$$

where $P(x, y)$ is the joint (or generative) model.

The identity $P(y|x)P(x) = P(x, y)$ is the product rule, and $P(y) = \int P(y|x)P(x)\,dx$ is the sum (or marginalization) rule.
