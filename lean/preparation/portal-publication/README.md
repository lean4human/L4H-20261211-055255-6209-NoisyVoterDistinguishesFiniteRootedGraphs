# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does the noisy voter model distinguish finite rooted graphs other than centered stars?

## Original statement

    Let $(G_1,u_1)$ and $(G_2,u_2)$ be finite connected rooted simple graphs, with at least one neighbor at every vertex. Assume that the two rooted graphs are non-isomorphic and that they are not both stars rooted at their centers.
    
    The conjecture is that, for every common noise parameter $\varepsilon\in(0,1)$, these rooted graphs are distinguishable by the discrete-time noisy voter model defined below. In precise terms, writing $X_i^{(j)}(w)$ for the opinion at time $i$ and vertex $w$ of the model on $G_j$, there exists a sequence of classifiers
    $$c_t:\{0,1\}^{t+1}\longrightarrow\{0,1\},\qquad t\geq 0,$$
    such that
    $$\lim_{t\to\infty}\mathbb{P}_{G_1,\varepsilon}\bigl(c_t(X_0^{(1)}(u_1),\ldots,X_t^{(1)}(u_1))=1\bigr)=1,$$
    $$\lim_{t\to\infty}\mathbb{P}_{G_2,\varepsilon}\bigl(c_t(X_0^{(2)}(u_2),\ldots,X_t^{(2)}(u_2))=0\bigr)=1.$$
    The same classifier at each time is used for both graphs. It may depend on the pair of rooted graphs and their common noise parameter.

## Source or original work

    Itai Benjamini, Hagai Helman Tov and Maksim Zhukovskii, Global information from local observations of the noisy voter model on a graph, Annals of Probability 51(5), 1963–1992 (2023), DOI 10.1214/23-AOP1637. Locators follow the arXiv version 2207.01224v2 of 14 February 2023. Section One, pages two and three, for the model, distinguishability definition and conjecture. Section Seven, opening paragraph on page thirty-three, restates the conjecture. Theorem Six dot One, first part and its proof on pages twenty-seven through twenty-nine, establishes the centered-star exception. All pages refer to the arXiv version.

## Definitions and assumptions

    An isomorphism of rooted graphs is a bijection of their vertex sets preserving adjacency in both directions and taking the first root to the second. A star rooted at its center has as its edges exactly the unordered pairs consisting of the root and one other vertex. The one-edge graph qualifies with either vertex as its root. The nonempty-neighbor condition makes uniform copying well defined.
    
    On a graph $G$, the initial opinions $X_0(w)$ are independent fair bits. At each positive integer time and at every vertex, independently over vertices and times and of the initial opinions, the vertex refreshes with probability $\varepsilon$ to an independent fair bit, or with probability $1-\varepsilon$ copies the previous-time opinion of a uniformly chosen neighbor. All updates at a given time are synchronous. Let $N_G(v)$ be the set of neighbors of $v$. For a configuration $x:V(G)\to\{0,1\}$ and a bit $b$, the conditional probability of the next opinion at $v$ being $b$ is
    $$q_{G,\varepsilon}(x;v,b)=\frac{\varepsilon}{2}+(1-\varepsilon)\frac{\lvert\{w\in N_G(v):x(w)=b\}\rvert}{\lvert N_G(v)\rvert}.$$
    Writing $x_i$ for a full configuration at time $i$, independence and the synchronous rule give the history probability
    $$\mathbb{P}_{G,\varepsilon}(X_0=x_0,\ldots,X_t=x_t)=2^{-\lvert V(G)\rvert}\prod_{i=0}^{t-1}\prod_{v\in V(G)}q_{G,\varepsilon}(x_i;v,x_{i+1}(v)).$$
    The probability of a decision is the sum of this weight over the configuration histories producing that decision from the root observations.
    
    The classifier formulation is equivalent to the authors' distinguishability definition using real-valued statistics and two disjoint sets of real values. Given such a statistic, return one precisely when its value belongs to the first set. Given a binary classifier, take the two singleton sets for the two labels. Convergence of both success probabilities to one is equivalent to convergence of the joint success probability to one, by the union bound. The convention here includes the initial observation, as in the discussion of observation vectors in Theorem Six dot One.
