# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Petrov–Scott Problem 7.5 on the Toda flow and Fibonacci positivity

## Original statement

    Is there an $R>0$ such that, for every Stieltjes measure $\nu$ whose initial Jacobi parameters $(\vec x(0),\vec y(0))$ are Fibonacci positive, the Toda parameters $(\vec x(\varrho),\vec y(\varrho))$ are Fibonacci positive for every $\varrho\in(-R,0]$?

## Source or original work

    Leonid Petrov and Jeanne Scott, Random Fibonacci Words via Clone Schur Functions, arXiv:2412.21126v2 (14 August 2025). Forum of Mathematics, Sigma 14 (2026), e15, DOI 10.1017/fms.2025.10165. Problem 7.5, §7.2, printed and PDF p. 38. The Toda solution is equation (7.5) on p. 37.

## Definitions and assumptions

    A Fibonacci word is a finite word in $1$ and $2$. Fibonacci positivity means that every biserial clone Schur evaluation $s_w(\vec x\mid\vec y)$ is strictly positive. By the criterion in §4.1 this is equivalent to $A_n>0$ and $B_k^{(r)}>0$ for all $n,k,r\ge0$. Here $A_n$ is the size-$n$ tridiagonal determinant with diagonal $x_1,x_2,\ldots$, superdiagonal $y_1,y_2,\ldots$ and subdiagonal $1$. The size-$(k+1)$ determinant $B_k^{(r)}$ has diagonal $y_{r+1},x_{r+3},x_{r+4},\ldots$, superdiagonal $x_{r+1}y_{r+2},y_{r+3},y_{r+4},\ldots$ and subdiagonal $1$. In particular $A_0=1$ and $B_0^{(r)}=y_{r+1}$.
    
    Let $\nu$ be a nonnegative Borel measure on $[0,\infty)$ with infinite support and finite moments of every order, including its total mass. For $\varrho\le0$, put
    $$a_m(\varrho)=\int_{[0,\infty)} t^m e^{\varrho t}\,d\nu(t),\qquad H_n^{(s)}(\varrho)=\bigl(a_{i+j+s}(\varrho)\bigr)_{0\le i,j<n}.$$
    At each time write $\Delta_n=\det H_n^{(0)}$ and $T_n=\operatorname{tr}\bigl((H_n^{(0)})^{-1}H_n^{(1)}\bigr)$, with $\Delta_0=1$ and $T_0=0$. Equation (7.5) gives, for $n\ge1$,
    $$x_n(\varrho)=T_n-T_{n-1},\qquad y_n(\varrho)=\frac{\Delta_{n-1}\Delta_{n+1}}{\Delta_n^2}.$$
