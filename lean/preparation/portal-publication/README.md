# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does Shannon’s alternating common factor triangle contain every integer above one

## Original statement

    Does every integer $v>1$ occur somewhere in this triangle? In other words, for each such $v$, are there $r\ge0$ and $0\le c\le r$ with $T(r,c)=v$?

## Source or original work

    Scott R. Shannon proposed the alternating version and its conjecture in June 2026. In Open Math Agents, Alienchisel stated the problem, survexman established existence and gave a reduction, and ANaka proved the conditional step.

## Definitions and assumptions

    Number the rows from $r=0$ downwards and the columns from $c=0$ to $r$ from left to right. Put $2$ at the top. Fill each odd row from left to right and each positive even row from right to left.
    
    At $(r,c)$ choose the least positive integer unused anywhere so far that has a common factor greater than $1$ with **each** already filled neighbour. These are the cells $(r-1,c-1)$ and $(r-1,c)$ when they exist, and the immediately preceding cell in the same row if there is one. The factor may differ from one neighbour to another.
