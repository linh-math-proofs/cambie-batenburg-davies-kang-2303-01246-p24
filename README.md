# Arbitrarily Large Gaps Between the List Packing Number and the List Chromatic Number

Author: **Linh V. H. Le** (Independent Researcher, USA · `vhlinhle@gmail.com` · ORCID `0009-0009-4743-5806`)  
Zenodo Archive: https://doi.org/10.5281/zenodo.24918304

Resolves Problem 24 of Cambie, Cames van Batenburg, Davies, and Kang (*Combin. Probab. Comput.* **33** (2024), 807–828; [arXiv:2303.01246](https://arxiv.org/abs/2303.01246)) by showing that complete multipartite graphs $G_{m,d}$ with $m$ parts of size $2$ and $d$ parts of size $3$ satisfy $\chi_\ell(G_{m,d}) = m + d$ for $m \ge \max(1, 10d - 16)$ while $\chi_\ell^\star(G_{m,d}) \ge \chi_\ell^\bullet(G_{m,d}) \ge m + \lceil 4d/3 \rceil$, giving arbitrarily large linear gaps ($\liminf \chi_\ell^\bullet / \chi_\ell \ge 34/33$) and explicit witnesses $G_{24,4}$ (60 vertices) and $G_{25,4}$ (62 vertices).

## Contents
- `NOTE.pdf`, `NOTE.tex`: Full self-contained mathematical note.
- `Challenge.lean`, `Defs.lean`, `MultipartiteChoosability.lean`, `MultipartitePacking.lean`, `Solution.lean`: Lean 4 / Mathlib formalization of the choosability upper bound, integral list packing lower bound, and separation $\chi_\ell^\star > \chi_\ell + 1$ for $d \ge 4$.
- `scripts/verify_alt.py`: Standalone Python verification script.
