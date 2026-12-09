# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zhou–Wu–Chau Conjecture 3 on the endpoint lower bound for overall error (Eq. 52)

## Original statement

    For every integer $d\ge 2$ and every triple of rank-one projective measurements $A,A',B$ on $\mathbb C^d$, does the overall error obey the endpoint lower bound
    
    $$\Delta(A,A',B)=\max_\rho\bigl(\varepsilon_\rho(A,A')+\eta_\rho(A',B)\bigr)\ \ge\ \min\{\varepsilon_{\mathrm{rel}}(A,B),\eta(A,B)\}?$$
    
    The two terms inside the maximum are evaluated in the same density matrix.

## Source or original work

    S. S. Zhou, Shengjun Wu and H. F. Chau, State-Independent Error-Disturbance Tradeoff For Measurement Operators, arXiv:1509.03812v1 (13 September 2015). arXiv:1509.03812v1, Section IV, Conjecture 3, equation (52) and the endpoint bound in equation (53), PDF p. 7. Equation (50), p. 6, gives the relabeling convention. Section II, equations (5)–(11), p. 2, gives the state-dependent quantities and overall error.

## Definitions and assumptions

    A measurement $X$ is given by an ordered orthonormal basis $(x_i)_{i=1}^d$, with projectors $P_i^X=x_i x_i^*$ and outcome probabilities $p_i^X(\rho)=\operatorname{tr}(\rho P_i^X)$. Each density matrix $\rho$ is positive semidefinite and has trace $1$. Write $\Phi_X(\rho)=\sum_{i=1}^d P_i^X\rho P_i^X$ for the state after measurement with the outcome discarded. For $D(p,q)=\max_i|p_i-q_i|$, set
    
    $$\varepsilon_\rho(X,Y)=D\bigl(p^X(\rho),p^Y(\rho)\bigr),\qquad\eta_\rho(X,Y)=D\bigl(p^Y(\rho),p^Y(\Phi_X(\rho))\bigr).$$
    
    Write $\varepsilon(X,Y)=\max_\rho\varepsilon_\rho(X,Y)$ and $\eta(X,Y)=\max_\rho\eta_\rho(X,Y)$, with maxima over all density matrices. For a permutation $\pi$ of the $d$ outcomes, $B^\pi$ has the ordered projectors $(P_{\pi(i)}^B)_i$. The endpoint error is $\varepsilon_{\mathrm{rel}}(A,B)=\min_{\pi\in S_d}\varepsilon(A,B^\pi)$. The comparison between $A$ and $A'$ in $\Delta$ uses their given outcome labels.
