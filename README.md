# Arbitrarily large gaps between the list packing number and the list chromatic number

**Author:** Linh V. H. Le (ORCID: [0009-0009-4743-5806](https://orcid.org/0009-0009-4743-5806))  
**Zenodo Archive (Concept DOI):** [https://doi.org/10.5281/zenodo.24918304](https://doi.org/10.5281/zenodo.24918304)  
**Source Problem:** [arXiv:2303.01246](https://arxiv.org/abs/2303.01246)  
**Read:** [Research Note](NOTE.pdf) · [Review Guide](REVIEW_GUIDE.md)

Lean 4 / Mathlib formalization resolving Problem 24 of Cambie, Cames van Batenburg, Davies, and Kang (arXiv:2303.01246): complete multipartite graphs G_{m,d} with m >= max(1, 10d - 16) satisfy chi_l(G_{m,d}) = m + d while chi_l*(G_{m,d}) >= m + ceil(4d/3), yielding arbitrarily large gaps between list packing number and list chromatic number.

- **Axioms.** Every verified theorem depends only on Lean's three standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, no `native_decide`, and no custom axiom.
- **Versions.** Lean `v4.35.0` (`leanprover/lean4:v4.35.0`).
- **Size.** 5 Lean modules (1,856 lines total), including the 98-line standalone specification [`Challenge.lean`](Challenge.lean).

## What is proved

The formal statement is fixed in [`Challenge.lean`](Challenge.lean) (98 lines, SHA-256 `76eab612a0a29aef…`), which imports only Mathlib and contains the definitions, sanity anchors, and target theorem statement(s). What a human reviewer must check is only `Challenge.lean` and the Mathlib definitions it uses; Lean's kernel checks everything else.

| declaration | role | module |
|---|---|---|
| `CambieBatenburgDaviesKang230301246.answer` | exported answer / definition | [`Challenge.lean`](Challenge.lean) / [`Solution.lean`](Solution.lean) |
| `CambieBatenburgDaviesKang230301246.main_target` | main verified theorem | [`Challenge.lean`](Challenge.lean) / [`Solution.lean`](Solution.lean) |

See [`REVIEW_GUIDE.md`](REVIEW_GUIDE.md) for the verbatim specification, module map, and full trust-base audit.

## Verification status

| check | result |
|---|---|
| Lean kernel & Comparator | Verified with `lake build`, `leanchecker`, and `lake comparator --paranoid` (`0` `sorry`, axioms: `propext`, `Quot.sound`, `Classical.choice`). |
| Static anti-cheating scan | `files=5 violations=0` (comment-stripped scan for `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `opaque`, `partial def`, metaprogramming). |
| Frozen specification digests | `Challenge.lean` `76eab612a0a29aef…`, `Defs.lean` `744a23c3d1c55ca1…` (full SHA-256 in [`REVIEW_GUIDE.md`](REVIEW_GUIDE.md)). |
| GitHub Actions preflight | [`.github/workflows/palomar-preflight.yml`](.github/workflows/palomar-preflight.yml) runs Palomar Mechanical Preflight on `main`. |
| Independent computational cross-check | [`scripts/verify_alt.py`](scripts/verify_alt.py) |

## How to verify

```bash
git clone https://github.com/linh-math-proofs/cambie-batenburg-davies-kang-2303-01246-p24
cd cambie-batenburg-davies-kang-2303-01246-p24
lake exe cache get   # fetch prebuilt Mathlib .olean files
lake build
python3 scripts/verify_alt.py
```

## Repository layout

| path | what |
|---|---|
| [`NOTE.pdf`](NOTE.pdf) / [`NOTE.tex`](NOTE.tex) | Complete self-contained Research Note (PDF and LaTeX source) |
| [`Challenge.lean`](Challenge.lean) | **Trusted specification** (standalone problem definitions, sanity anchors, and target theorem) |
| [`Defs.lean`](Defs.lean) | Shared definitions imported by proof modules (AST-identical to `Challenge.lean`) |
| [`Solution.lean`](Solution.lean) | Top-level Lean 4 proof assembly |
| [`MultipartiteChoosability.lean`](MultipartiteChoosability.lean), [`MultipartitePacking.lean`](MultipartitePacking.lean) | Supporting Lean 4 proof modules |
| [`comparator.json`](comparator.json) | Comparator target declarations and permitted axiom list |
| [`formalization.yaml`](formalization.yaml) | Machine-readable formalization metadata (Palomar / Mathlib initiative schema v0.4) |
| `lean-toolchain`, `lakefile.toml` | Pinned Lean toolchain and Mathlib dependency versions |
| [`REVIEW_GUIDE.md`](REVIEW_GUIDE.md) | Human review guide: verbatim specification, module map, anti-cheating scan, and trust base |
| [`scripts/verify_alt.py`](scripts/verify_alt.py) | Independent standalone verification script(s) |
| [`CITATION.cff`](CITATION.cff), [`LICENSE`](LICENSE) | Citation metadata and Apache-2.0 license |

## Trust base

You trust:
- the Lean `v4.35.0` kernel;
- Mathlib and its pinned dependencies in `lake-manifest.json`;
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
  title        = {Arbitrarily large gaps between the list packing number and the list chromatic number},
  year         = {2026},
  doi          = {10.5281/zenodo.24918304},
  url          = {https://doi.org/10.5281/zenodo.24918304}
}
```
