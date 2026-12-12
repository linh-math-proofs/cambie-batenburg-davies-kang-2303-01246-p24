# Linear Separation Between the List Packing Number and the List Chromatic Number

**Author:** Linh V. H. Le (ORCID: [0009-0009-4743-5806](https://orcid.org/0009-0009-4743-5806))  
**Zenodo Archive (Concept DOI):** [https://doi.org/10.5281/zenodo.24918304](https://doi.org/10.5281/zenodo.24918304)  
**Source Problem:** [arXiv:2303.01246](https://arxiv.org/abs/2303.01246)  
**Read:** [Overview](OVERVIEW.pdf) · [Research Note](RESEARCH_NOTE.pdf) · [Review Guide](REVIEW_GUIDE.md)

We resolve Problem 24 of Cambie, Cames van Batenburg, Davies, and Kang (Combin. Probab. Comput. 33(6), 2024, 807-828) in the affirmative, establishing an unbounded linear gap already between the fractional list packing number χ_ℓ^•(G) and the list chromatic number χ_ℓ(G). For integers m >= 0 and d >= 1, let G_{m,d} be the complete (m+d)-partite graph with m parts of size 2 and d parts of size 3. Using cyclic complement lists, we prove χ_ℓ(G_{m,d}) >= max(m + d, ⌈(2m + 4d - 1)/3⌉) and, for m >= 1, χ_ℓ^⋆(G_{m,d}) >= χ_ℓ^•(G_{m,d}) >= m + ⌈4d/3⌉. Conversely, an inductive color-budget lemma tracking the h-index of pairwise overlaps across 3-parts yields χ_ℓ(G_{m,d}) = m + d whenever m >= max(0, 3d - 4). Thus the 28-vertex graph G_{8,4} satisfies χ_ℓ(G_{8,4}) = 12 and χ_ℓ^⋆(G_{8,4}) >= χ_ℓ^•(G_{8,4}) >= 14, and along m = 3d - 4 we obtain lim inf_{d -> ∞} χ_ℓ^•(G_{3d-4,d}) / χ_ℓ(G_{3d-4,d}) >= 13/12, refuting the asymptotically (1 + ε)χ_ℓ(G) strengthening of the List Packing Conjecture.

- **Axioms.** Every verified theorem depends only on Lean's three standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, no `native_decide`, and no custom axiom in any proof module (`Defs.lean`, `Solution.lean`, and helper modules); `Challenge.lean` holds `sorry` stubs by design as the challenge specification.
- **Versions.** Lean `v4.35.0` (`leanprover/lean4:v4.35.0`) and Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679`.
- **Size.** 5 Lean modules (1,856 lines total), including the 98-line standalone specification [`Challenge.lean`](Challenge.lean).

## What is proved

The formal statement is fixed in [`Challenge.lean`](Challenge.lean) (98 lines, SHA-256 `76eab612a0a29aef…`), which imports only Mathlib and contains the definitions, sanity anchors, and target theorem statement(s). What a human reviewer must check is only `Challenge.lean` and the Mathlib definitions it uses; Lean's kernel checks everything else.

| declaration | role | module |
|---|---|---|
| `CambieBatenburgDaviesKang230301246.answer` | exported answer / definition | [`Challenge.lean`](Challenge.lean) / [`Solution.lean`](Solution.lean) |
| `CambieBatenburgDaviesKang230301246.main_target` | main verified theorem | [`Challenge.lean`](Challenge.lean) / [`Solution.lean`](Solution.lean) |

**Dictionary to the paper:**

| Lean | Paper |
|---|---|
| `CambieBatenburgDaviesKang230301246.IsProperListColoring` | Proper L-coloring c : V -> N with c(v) in L(v) and c(u) != c(v) on edges |
| `CambieBatenburgDaviesKang230301246.IsChoosable` | k-choosability: every k-list-assignment admits a proper L-coloring |
| `CambieBatenburgDaviesKang230301246.IsListPacking` | L-packing of size k: k pairwise-disjoint proper L-colorings |
| `CambieBatenburgDaviesKang230301246.IsListPackable` | k-list-packability: every k-list-assignment admits an L-packing of size k |
| `CambieBatenburgDaviesKang230301246.listChromaticNumber` | List chromatic number χ_ℓ(G) = inf { k >= 1 | IsChoosable G k } |
| `CambieBatenburgDaviesKang230301246.listPackingNumber` | List packing number χ_ℓ^⋆(G) = inf { k >= 1 | IsListPackable G k } |
| `CambieBatenburgDaviesKang230301246.ExistsListPackingGapTwo` | Problem 24 of Cambie et al. (2024): existence of finite non-empty G with χ_ℓ^⋆(G) > χ_ℓ(G) + 1 |
| `CambieBatenburgDaviesKang230301246.gmdFinGraph` | Complete (m+d)-partite graph G_{m,d} = K_{2*m, 3*d} on Fin (2m + 3d) |
| `CambieBatenburgDaviesKang230301246.isChoosable_gmd` | Chromatic-choosability upper bound IsChoosable G_{m,d} (m + d) for m >= max(1, 10d - 16) (sharpened to m >= max(0, 3d - 4) in Theorem 1(i)) |
| `CambieBatenburgDaviesKang230301246.not_isListPackable_gmd` | Integral list packing lower bound: G_{m,d} is not (m + ⌈4d/3⌉ - 1)-list-packable for all m, d >= 1 (Theorem 1(ii)) |
| `CambieBatenburgDaviesKang230301246.gmdFinGraph_gap_ge_two` | General separation χ_ℓ(G_{m,d}) + 1 < χ_ℓ^⋆(G_{m,d}) for all d >= 4 and m >= 10d - 16 |
| `CambieBatenburgDaviesKang230301246.answer` | Boolean witness true (affirmative answer to Problem 24) |
| `CambieBatenburgDaviesKang230301246.main_target` | Affirmative resolution of Problem 24 (ExistsListPackingGapTwo), instantiated at G_{25,4} |

**Scope:** Proves ExistsListPackingGapTwo (with answer := true): there exists n >= 1 and a simple graph G on Fin n such that listChromaticNumber G + 1 < listPackingNumber G. More generally, formalizes gmdFinGraph_isChoosable (m >= 1, 10d <= m + 16), gmdFinGraph_not_isListPackable (m >= 1, d >= 1, r = m + ⌈4d/3⌉ - 1), and gmdFinGraph_gap_ge_two (d >= 4, 10d <= m + 16), instantiated at the 62-vertex witness G_{25,4} (n = 62, χ_ℓ <= 29, χ_ℓ^⋆ >= 31). Independently checked using only standard Lean axioms (propext, Quot.sound, Classical.choice).

**Mechanization boundary:** The affirmative resolution of Problem 24 (ExistsListPackingGapTwo, answer := true), monotonicity and finite upper bound (2n-list-packability via Hall's Marriage Theorem), the integral list packing lower bound for all m, d >= 1, and the choosability upper bound for m >= max(1, 10d - 16) (yielding the 62-vertex witness G_{25,4} and general gap >= 2 for d >= 4, m >= 10d - 16) are formally verified in Lean using only standard axioms (Defs.lean, MultipartitePacking.lean, MultipartiteChoosability.lean, Solution.lean). The sharpened h-index color-budget proof improving the choosability threshold to m >= max(0, 3d - 4) (giving the 28-vertex witness G_{8,4} and asymptotic ratio 13/12), the parity-free cyclic complement formulation, the fractional list packing lower bound χ_ℓ^•(G_{m,d}) >= m + ⌈4d/3⌉, and the general choice number lower bound χ_ℓ(G_{m,d}) >= ⌈(2m + 4d - 1)/3⌉ are proved analytically in prose in the Research Note.

See [`REVIEW_GUIDE.md`](REVIEW_GUIDE.md) for the verbatim specification, module map, and full trust-base audit.

## Verification status

| check | result |
|---|---|
| Lean kernel & Comparator | PASS — verified with `lake build`, `leanchecker`, and `lake comparator --paranoid` (`0` `sorry` in proof modules; axioms: `propext`, `Quot.sound`, `Classical.choice`). |
| Static anti-cheating scan | PASS (`files=5 violations=0`) — comment-stripped scan for `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `opaque`, `partial def`, and metaprogramming (`Challenge.lean` target stubs exempt from `sorry` only). |
| Frozen specification digests | `Challenge.lean` `76eab612a0a29aef…`, `Defs.lean` `744a23c3d1c55ca1…` (full SHA-256 in [`REVIEW_GUIDE.md`](REVIEW_GUIDE.md)). |
| GitHub Actions preflight | [`.github/workflows/palomar-preflight.yml`](.github/workflows/palomar-preflight.yml) runs Palomar Mechanical Preflight on `main`. |
| Companion computational sanity check | PASS — [`scripts/verify_alt.py`](scripts/verify_alt.py) (finite/numerical checks accompanying the paper proof, not a formal proof; requires `pip install numpy python-sat scipy`). |

## How to verify

**Prerequisites:**
- **Lean / elan:** Install [elan](https://github.com/leanprover/elan) (automatically selects `leanprover/lean4:v4.35.0` from `lean-toolchain`). Allow ~7 GB of disk space for the prebuilt Mathlib `.olean` cache.
- **Comparator (optional full replay):** On Linux, `lake comparator --paranoid` uses `bubblewrap` (`bwrap`, e.g. `sudo apt install bubblewrap`).
- **Python 3.10+:** Install required packages: `pip install numpy python-sat scipy`.

```bash
git clone https://github.com/linh-math-proofs/cambie-batenburg-davies-kang-2303-01246-p24
cd cambie-batenburg-davies-kang-2303-01246-p24
lake exe cache get   # fetch prebuilt Mathlib .olean files
lake build
lake env lean --stdin <<< $'import Solution\n#print axioms CambieBatenburgDaviesKang230301246.main_target'
lake comparator --paranoid   # independent kernel & spec-equivalence check (Linux + bwrap)
python3 -m pip install numpy python-sat scipy
python3 scripts/verify_alt.py
```

## Repository layout

| path | what |
|---|---|
| [`OVERVIEW.pdf`](OVERVIEW.pdf) | Short standalone Overview of the result, obstruction, and proof mechanism |
| [`RESEARCH_NOTE.pdf`](RESEARCH_NOTE.pdf) / [`RESEARCH_NOTE.tex`](RESEARCH_NOTE.tex) | Complete self-contained Research Note (PDF and LaTeX source) |
| [`Challenge.lean`](Challenge.lean) | **Trusted specification** (standalone problem definitions, sanity anchors, and target theorem) |
| [`Defs.lean`](Defs.lean) | Shared definitions imported by proof modules (matching the definitions in `Challenge.lean`) |
| [`Solution.lean`](Solution.lean) | Top-level Lean 4 proof assembly |
| [`MultipartiteChoosability.lean`](MultipartiteChoosability.lean), [`MultipartitePacking.lean`](MultipartitePacking.lean) | Supporting Lean 4 proof modules |
| [`comparator.json`](comparator.json) | Comparator target declarations and permitted axiom list |
| [`formalization.yaml`](formalization.yaml) | Machine-readable formalization metadata (Palomar / Mathlib initiative schema v0.4) |
| `lean-toolchain`, `lakefile.toml`, `lake-manifest.json` | Pinned Lean toolchain and Mathlib dependency versions |
| [`REVIEW_GUIDE.md`](REVIEW_GUIDE.md) | Human review guide: verbatim specification, module map, anti-cheating scan, and trust base |
| [`scripts/verify_alt.py`](scripts/verify_alt.py) | Independent standalone verification script(s) |
| [`CITATION.cff`](CITATION.cff), [`LICENSE`](LICENSE) | Citation metadata and Apache-2.0 license |

## Trust base

You trust:
- the Lean `v4.35.0` kernel;
- Mathlib (`56a005855ea1`) and its pinned dependencies in `lake-manifest.json`;
- [`Challenge.lean`](Challenge.lean) (or the top-level theorem statements) and the Mathlib definitions it uses.

All proof modules are compiled from source and checked by Lean's kernel.

## Notes

- **AI assistance.** The proof search, computational verification, Lean formalization, and exposition were developed with extensive assistance from AI language models. AI systems are not authors; the author takes full responsibility for the released work.

## License

This repository is licensed under the Apache License, Version 2.0 (SPDX: `Apache-2.0`); see [`LICENSE`](LICENSE).

## Citation

Citation metadata is also provided in [`CITATION.cff`](CITATION.cff):

```bibtex
@misc{le_2026_cambie_batenburg_davies_kang_2303_01246_p24,
  author       = {Linh V. H. Le},
  title        = {Linear Separation Between the List Packing Number and the List Chromatic Number},
  year         = {2026},
  doi          = {10.5281/zenodo.24918304},
  url          = {https://doi.org/10.5281/zenodo.24918304}
}
```
