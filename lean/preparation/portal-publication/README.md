# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximal input entropy for binary two-deletion and two-insertion channels (Singhvi et al.)

## Original statement

    Determine the sequences attaining maximum input entropy and the corresponding values for the binary two-deletion and two-insertion channels. Define the posterior entropies of the received word $y$ by
    $$
    D_m(y)=H\left(x\mapsto\frac{N(y,x)}{\sum_{z\in\{0,1\}^{m+2}}N(y,z)}\right),\qquad y\in\{0,1\}^m,
    $$
    where $x$ ranges over $\{0,1\}^{m+2}$, and
    $$
    I_m(y)=H\left(x\mapsto\frac{N(x,y)}{\sum_{z\in\{0,1\}^{m}}N(z,y)}\right),\qquad y\in\{0,1\}^{m+2},
    $$
    where $x$ ranges over $\{0,1\}^m$. Here $m$ is the received length for deletion and the transmitted length for insertion.
    
    Establish the following precise characterization.
    
    - For every $m\ge 1$, $D_m(y)\le D_m(a_m)$, with equality exactly for $y=a_m$ or $y=\bar a_m$. The maximum is
    $$
    D_m(a_m)=\log_2\left(4\binom{m+2}{2}\right)
    -\frac{4m^2+3m\log_2 3+(m+1)\log_2(m+1)}{4\binom{m+2}{2}}.
    $$
    - For every $m\ge 3$, $I_m(y)\le I_m(a_{m+2})$, with equality exactly for $y=a_{m+2}$ or $y=\bar a_{m+2}$. The maximum is
    $$
    I_m(a_{m+2})=\log_2\binom{m+2}{2}
    -\frac{(m+1)\log_2(m+1)}{\binom{m+2}{2}}.
    $$
    - For $m=0$, every received word of length $2$ has entropy $I_0(y)=0$.
    - For $m=1$, the maximum is $I_1(010)$ and is attained exactly by the nonconstant words of length $3$.
    - For $m=2$, the maximum is $I_2(0110)$ and is attained exactly by $0110$ and $1001$.

## Source or original work

    Shubhransh Singhvi, Omer Sabary, Daniella Bar-Lev and Eitan Yaakobi, Conditional Entropies of k-Deletion/Insertion Channels, arXiv:2407.10026v2 (2 June 2025), DOI 10.1109/TIT.2025.3581849. §VII-A, first bullet, “Maximal Input Entropy for k = 2”, PDF p. 16. The embedding numbers and conditional channel probabilities are defined in §III, PDF p. 3; uniform transmission and the two posterior entropy expressions are in §III–IV, PDF pp. 4–5 (Lemma 1, Remark 2, Lemmas 2–3).

## Definitions and assumptions

    All words are binary. Transmitted words of each fixed input length are uniformly distributed. The two deletion positions are uniformly chosen, and in the insertion channel the two inserted positions and bit values are uniformly chosen. For binary words $u,v$ let $N(u,v)$ count all increasing position masks in $v$ that realize $u$ as a subsequence, with multiplicity even if different masks give the same word. Write $H(p)=-\sum_x p(x)\log_2 p(x)$ with $0\log_2 0=0$. Let $a_m=0101\ldots$ truncated to length $m$, and let $\bar a_m$ be its bitwise complement.
