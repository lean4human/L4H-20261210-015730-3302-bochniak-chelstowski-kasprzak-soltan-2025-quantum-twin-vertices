# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do the K₂ □ K₅ prism, C₄ □ C₃, or the tesseract have quantum twin vertices? (Question 3.17)

## Original statement

    For each of the three classical graphs $K_2\mathbin{\square}K_5$, $C_4\mathbin{\square}C_3$, and the tesseract $Q_4$, does it have quantum twin vertices in the sense of Definition 3.8?
    
    The Lean target asks whether, for at least one of these graphs $G$ and some unital complex algebra $B$, there are distinct unital complex algebra homomorphisms $\rho_1,\rho_2\colon\mathbb C^{V(G)}\to B$ with $\rho_1\circ A_G=\rho_2\circ A_G$. For a pair of actions of the same compact quantum group $H$ on $G$, take $B=C(G)\otimes C(H)$ and use the underlying algebra homomorphisms. Ruling out the algebraic witnesses therefore gives a negative answer for each of the three graphs.

## Source or original work

    Arkadiusz Bochniak, Igor Chełstowski, Paweł Kasprzak, and Piotr M. Sołtan, “Quantum Mycielskians: symmetries, twin vertices and distinguishing labelings,” arXiv:2502.10521v2 (25 September 2025), DOI 10.48550/arXiv.2502.10521. §3.2, Question 3.17, p. 13 (PDF p. 13), and its immediately preceding paragraph. “Do the above-mentioned graphs possess quantum twin vertices?” The definition is on p. 10, Definition 3.8 and equation (4).

## Definitions and assumptions

    Here $K_n$ is the complete graph on $n$ vertices, $C_n$ is the cycle on $n$ vertices, and $\square$ is the Cartesian graph product. The vertices of $Q_4$ are bit strings in $\{0,1\}^4$, with adjacency at Hamming distance $1$. The function algebra $C(G)=\mathbb C^{V(G)}$ has pointwise operations and $(A_Gf)(x)=\sum_{y\sim_G x}f(y)$. In Definition 3.8 the two distinct maps are actions $\rho_i\colon C(G)\to C(G)\otimes C(H)$ of one compact quantum group $H$ on $G$, and the equality holds on every $f\in C(G)$. The algebraic target allows any unital associative complex algebra $B$.
