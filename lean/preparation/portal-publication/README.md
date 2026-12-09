# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Neighbourhood passivity in Glauber annealing on connected regular graphs

## Original statement

    For a simulated annealing run governed by Glauber dynamics and starting in a Gibbs distribution, define the neighbourhood passivity of state $i$ at step $k$ by Eq. (41).
    $$
    P_i(k)=\sum_{j\in N(i)}
      \frac{\gamma_i(k+1)-\gamma_j(k+1)}{\gamma_i(k+1)+\gamma_j(k+1)}
      \bigl(p_i(k)-p_j(k)\bigr).
    $$
    Must $P_i(k)\ge 0$ hold at every $k\ge 0$ and every state $i$ for every run under the assumptions below?

## Source or original work

    Yutong Luo, Yi-Zheng Zhen, Xiangjing Liu, Daniel Ebler and Oscar Dahlsten, Bound on annealing performance from stochastic thermodynamics, with application to simulated annealing, arXiv:2311.10424v1 (2023). Journal DOI 10.1103/PhysRevE.108.054119. arXiv:2311.10424v1, §IV.B, p. 6, Eq. (41) and the preservation paragraph beginning “This assumption can be justified”. The chain and prime convention are on p. 5, Eqs. (30)–(32) and the text after Eq. (35). Fig. 2 on p. 7 supplies numerical evidence.

## Definitions and assumptions

    Let $V$ be the vertex set of a finite connected undirected simple graph. Each state $i$ has exactly $n\ge 1$ neighbours $N(i)$. The real energies $E_i$ are pairwise distinct. The inverse temperatures satisfy $0<\beta(0)<\beta(1)<\cdots$. The Gibbs distribution at step $k$ is
    $$
    \gamma_i(k)=\frac{\exp(-\beta(k) E_i)}{\sum_{\ell\in V}\exp(-\beta(k) E_\ell)}.
    $$
    
    Each column $p(k)$ is a probability distribution and $p(0)=\gamma(0)$. For an edge from $j$ to $i$, the transition probability for the update from $k$ to $k+1$ is
    $$
    M_{ij}(k+1)=\frac{\gamma_i(k+1)}
      {n\bigl(\gamma_i(k+1)+\gamma_j(k+1)\bigr)}.
    $$
    For $i\ne j$ without an edge set $M_{ij}(k+1)=0$. Set $M_{jj}(k+1)=1-\sum_{\ell\ne j}M_{\ell j}(k+1)$ and evolve by $p_i(k+1)=\sum_{j\in V}M_{ij}(k+1)p_j(k)$.
