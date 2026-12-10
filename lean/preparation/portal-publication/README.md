# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Seong et al.’s question on an optimal sum of mirrored entanglement witnesses

## Original statement

    Seong et al. ask whether two optimal entanglement witnesses can be mirrored through a third optimal witness. In the following formulation, the local dimensions are equal and the detection sets must overlap while each has a state outside the other. Prove or disprove that for every integer $d\ge 3$ there are entanglement witnesses $W$ and $M$ on $\mathbb{C}^d\otimes\mathbb{C}^d$ such that $W$, $M$ and $K=W+M$ are all optimal and
    
    $$D_W\setminus D_M\ne\varnothing,\qquad D_M\setminus D_W\ne\varnothing,\qquad D_W\cap D_M\ne\varnothing.$$

## Source or original work

    Jiheon Seong, Anindita Bera, Beatrix C. Hiesmayr, Dariusz Chruściński and Joonwoo Bae, Mirrored Entanglement Witnesses for Multipartite and High-Dimensional Quantum Systems, Quantum Science and Technology 11, 015037 (2026), DOI 10.1088/2058-9565/ae30a3. arXiv:2510.06863v2, 16 January 2026. §VI, “Open problems”, item 2, printed and PDF p. 21, referring to §V, Eq. (79), p. 20.

## Definitions and assumptions

    A density matrix is a positive semidefinite operator of trace one. An operator $A$ is block-positive if $\langle x\otimes y,A(x\otimes y)\rangle\ge 0$ for all $x,y\in\mathbb{C}^d$. Its detection set $D_A$ consists of the density matrices $\rho$ with $\operatorname{Re}\operatorname{tr}(A\rho)<0$. An entanglement witness $A$ is Hermitian and block-positive and has $D_A\ne\varnothing$. It is optimal if for every real $\varepsilon>0$ and every nonzero positive semidefinite operator $P$ on the same space, $A-\varepsilon P$ fails to be block-positive. In generalized mirroring the connecting operator is $K=W+M$.
