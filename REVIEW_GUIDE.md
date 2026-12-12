# Review guide: Linear Separation Between the List Packing Number and the List Chromatic Number

This guide is for human readers auditing the formalization on GitHub without installing Lean. The accompanying mathematical exposition is in [`RESEARCH_NOTE.pdf`](RESEARCH_NOTE.pdf).

- **Permanent archive (Zenodo Concept DOI):** [https://doi.org/10.5281/zenodo.24918304](https://doi.org/10.5281/zenodo.24918304)
- **Source problem:** [arXiv:2303.01246](https://arxiv.org/abs/2303.01246)
- **Pinned toolchain:** `leanprover/lean4:v4.35.0`, Mathlib `56a005855ea1`

## 1. The trusted specification

A single standalone specification file, [`Challenge.lean`](Challenge.lean), fixes what is proved. It imports only Mathlib submodules and contains the definitions, sanity anchors, and target theorem statement(s). **This is the only Lean file whose mathematical meaning a human reviewer needs to check; Lean's kernel and Comparator check everything else.**

| file | lines | SHA-256 |
|---|---:|---|
| [`Challenge.lean`](Challenge.lean) | 98 | `76eab612a0a29aeff3eaaddf900ee43e44bfb35cf9e141705792aa10beec6ff2` |
| [`Defs.lean`](Defs.lean) | 59 | `744a23c3d1c55ca1bfa28e17e92a7ef746024917110429d790f3b9bad80719e1` |
| [`comparator.json`](comparator.json) | 15 | `b6776ad4809f67ac5b080f604a49901269b944cd9aea65a9aa45a370bb40ba82` |

**Comparator verification contract (`comparator.json`):**

- **Target theorem(s):** `CambieBatenburgDaviesKang230301246.main_target`
- **Exported answer/definition(s):** `CambieBatenburgDaviesKang230301246.answer`
- **Permitted axioms:** `propext, Quot.sound, Classical.choice`

### Verbatim `Challenge.lean`

```lean
module

public import Mathlib.Combinatorics.Hall.Finite
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Nat.Lattice

@[expose] public section

namespace CambieBatenburgDaviesKang230301246

/-- A proper `L`-coloring of `G` (Section 1, PDF p. 1): `c v ∈ L v` for every vertex `v`, and
`c u ≠ c v` whenever `G.Adj u v`. -/
def IsProperListColoring {V : Type*} (G : SimpleGraph V) (L : V → Finset ℕ) (c : V → ℕ) : Prop :=
  (∀ v, c v ∈ L v) ∧ ∀ ⦃u v⦄, G.Adj u v → c u ≠ c v

/-- `G` is `k`-choosable (Section 1, PDF p. 1) if every `k`-list-assignment `L` admits a proper
`L`-coloring. -/
def IsChoosable {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∀ L : V → Finset ℕ, (∀ v, (L v).card = k) → ∃ c : V → ℕ, IsProperListColoring G L c

/-- An `L`-packing of size `k` (Section 1, PDF p. 1): `k` proper `L`-colorings `p 0, …, p (k - 1)`
that are pairwise disjoint (`p i v ≠ p j v` for `i ≠ j` and all `v`). -/
def IsListPacking {V : Type*} {k : ℕ} (G : SimpleGraph V) (L : V → Finset ℕ)
    (p : Fin k → V → ℕ) : Prop :=
  (∀ i, IsProperListColoring G L (p i)) ∧ ∀ ⦃i j⦄, i ≠ j → ∀ v, p i v ≠ p j v

/-- `G` is `k`-list-packable (Section 1, PDF p. 1) if every `k`-list-assignment `L` admits an
`L`-packing of size `k`. -/
def IsListPackable {V : Type*} (G : SimpleGraph V) (k : ℕ) : Prop :=
  ∀ L : V → Finset ℕ, (∀ v, (L v).card = k) → ∃ p : Fin k → V → ℕ, IsListPacking G L p

/-- The list chromatic number `χ_ℓ(G)` (Section 1, PDF p. 1): the least positive integer `k ≥ 1`
such that `G` is `k`-choosable. -/
noncomputable def listChromaticNumber {V : Type*} (G : SimpleGraph V) : ℕ :=
  sInf {k : ℕ | 1 ≤ k ∧ IsChoosable G k}

/-- The list packing number `χ^⋆_ℓ(G)` (Section 1, PDF p. 1): the least positive integer `k ≥ 1`
such that `G` is `k`-list-packable. -/
noncomputable def listPackingNumber {V : Type*} (G : SimpleGraph V) : ℕ :=
  sInf {k : ℕ | 1 ≤ k ∧ IsListPackable G k}

/-- The 4-cycle `C_4` on `Fin 4` (Section 2 & Proposition 10, PDF pp. 2, 6, 16). -/
def cycle4 : SimpleGraph (Fin 4) :=
  SimpleGraph.fromRel fun u v ↦ (u.val + 1) % 4 = v.val

/-- The `m × m` Rook's graph `K_m □ K_m` on `Fin m × Fin m` (Section 6.1, PDF p. 18). -/
def rookGraph (m : ℕ) : SimpleGraph (Fin m × Fin m) :=
  SimpleGraph.fromRel fun p q ↦ p.1 = q.1 ∨ p.2 = q.2

/-- Problem 24 of Cambie, Cames van Batenburg, Davies, and Kang (*Combin. Probab. Comput.* 33(6)
(2024), 807–828; `arXiv:2303.01246v1`, Section 6, PDF p. 17) / Problem 2.1 of `arXiv:2411.10046`:
whether there exists a finite non-empty simple graph `G` with `χ^⋆_ℓ(G) > χ_ℓ(G) + 1`. -/
def ExistsListPackingGapTwo : Prop :=
  ∃ (n : ℕ), 1 ≤ n ∧ ∃ (G : SimpleGraph (Fin n)),
    listChromaticNumber G + 1 < listPackingNumber G

/-- Anchor 1 (Section 1, PDF p. 1 & Theorem 5, PDF p. 3): for every `n ≥ 1` and every simple graph
`G` on `Fin n`, `1 ≤ χ_ℓ(G) ≤ χ^⋆_ℓ(G) ≤ 2n`, and `χ^⋆_ℓ(G) > χ_ℓ(G) + 1` iff `G` is not
`(χ_ℓ(G) + 1)`-list-packable. -/
theorem sanity_well_defined_and_gap_iff {n : ℕ} (hn : 1 ≤ n) (G : SimpleGraph (Fin n)) :
    1 ≤ listChromaticNumber G ∧
      listChromaticNumber G ≤ listPackingNumber G ∧
        listPackingNumber G ≤ 2 * n ∧
          (listChromaticNumber G + 1 < listPackingNumber G ↔
            ¬ IsListPackable G (listChromaticNumber G + 1)) := by
  sorry

/-- Anchor 2 (Theorem 1 / Theorem 13, PDF p. 2 & p. 6): on the single-edge path `K_2 = P_2`,
`χ_ℓ(K_2) = 2` and `χ^⋆_ℓ(K_2) = 2`. -/
theorem sanity_edge_k2 :
    listChromaticNumber (⊤ : SimpleGraph (Fin 2)) = 2 ∧
      listPackingNumber (⊤ : SimpleGraph (Fin 2)) = 2 := by
  sorry

/-- Anchor 3 (Theorem 2 / Proposition 10 / Theorem 13, PDF pp. 2, 6, 16): the even cycle `C_4`
realizes a gap of `1`, satisfying `χ_ℓ(C_4) = 2` and `χ^⋆_ℓ(C_4) = 3`. -/
theorem sanity_cycle4_gap_one :
    listChromaticNumber cycle4 = 2 ∧ listPackingNumber cycle4 = 3 := by
  sorry

/-- Anchor 4 (Proposition 25, Section 6.1, PDF p. 18): on `K_3 □ K_3`, there exists a `3`-list
assignment `L` that admits a proper `L`-coloring yet admits no `L`-packing of size `3`. -/
theorem sanity_rook3_prop25 :
    ∃ L : Fin 3 × Fin 3 → Finset ℕ,
      (∀ v, (L v).card = 3) ∧
        (∃ c : Fin 3 × Fin 3 → ℕ, IsProperListColoring (rookGraph 3) L c) ∧
          ¬ ∃ p : Fin 3 → Fin 3 × Fin 3 → ℕ, IsListPacking (rookGraph 3) L p := by
  sorry

def answer : Bool := sorry

theorem main_target :
    if answer then ExistsListPackingGapTwo else ¬ ExistsListPackingGapTwo := by
  sorry

end CambieBatenburgDaviesKang230301246
```

## 2. Dictionary to the paper and mechanization boundary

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

- **Formalized scope:** Proves ExistsListPackingGapTwo (with answer := true): there exists n >= 1 and a simple graph G on Fin n such that listChromaticNumber G + 1 < listPackingNumber G. More generally, formalizes gmdFinGraph_isChoosable (m >= 1, 10d <= m + 16), gmdFinGraph_not_isListPackable (m >= 1, d >= 1, r = m + ⌈4d/3⌉ - 1), and gmdFinGraph_gap_ge_two (d >= 4, 10d <= m + 16), instantiated at the 62-vertex witness G_{25,4} (n = 62, χ_ℓ <= 29, χ_ℓ^⋆ >= 31). Independently checked using only standard Lean axioms (propext, Quot.sound, Classical.choice).
- **Mechanization boundary:** The affirmative resolution of Problem 24 (ExistsListPackingGapTwo, answer := true), monotonicity and finite upper bound (2n-list-packability via Hall's Marriage Theorem), the integral list packing lower bound for all m, d >= 1, and the choosability upper bound for m >= max(1, 10d - 16) (yielding the 62-vertex witness G_{25,4} and general gap >= 2 for d >= 4, m >= 10d - 16) are formally verified in Lean using only standard axioms (Defs.lean, MultipartitePacking.lean, MultipartiteChoosability.lean, Solution.lean). The sharpened h-index color-budget proof improving the choosability threshold to m >= max(0, 3d - 4) (giving the 28-vertex witness G_{8,4} and asymptotic ratio 13/12), the parity-free cyclic complement formulation, the fractional list packing lower bound χ_ℓ^•(G_{m,d}) >= m + ⌈4d/3⌉, and the general choice number lower bound χ_ℓ(G_{m,d}) >= ⌈(2m + 4d - 1)/3⌉ are proved analytically in prose in the Research Note.
- **Statement divergences from source paper:** Three transparent differences between the archived Lean formalization and the Research Note: (1) The Lean formalization proves chromatic-choosability IsChoosable (gmdFinGraph m d) (m + d) for m >= max(1, 10d - 16) via a three-phase reduction (instantiated at the 62-vertex witness G_{25,4}, asymptotic ratio 34/33), whereas the Research Note sharpens the threshold via the h-index color-budget lemma (Lemma 4) to m >= max(0, 3d - 4), yielding the 28-vertex witness G_{8,4} and asymptotic ratio 13/12. (2) Lean formalizes the integral list packing lower bound ¬ IsListPackable (gmdFinGraph m d) (m + ⌈4d/3⌉ - 1) using an explicit three-block palette partition split by parity of r, whereas the Research Note unifies both parities with cyclic complement triples (Lemma 3) and extends the slot double-count to fractional list packing χ_ℓ^•(G_{m,d}) >= m + ⌈4d/3⌉. (3) The Research Note additionally proves the general choosability lower bound χ_ℓ(G_{m,d}) >= max(m + d, ⌈(2m + 4d - 1)/3⌉), whereas Lean only needs the upper bound IsChoosable (gmdFinGraph m d) (m + d) together with ¬ IsListPackable to establish listChromaticNumber G + 1 < listPackingNumber G.

## 3. Proof architecture and module map

Defs.lean defines list-colorings, k-choosability, L-packings, k-list-packability, listChromaticNumber, listPackingNumber, and ExistsListPackingGapTwo. MultipartitePacking.lean constructs the complete multipartite graph gmdGraph m d, proves upward closure (isListPackable_mono) and 2n-list-packability via Hall's Marriage Theorem (isListPackable_two_mul), derives gap_of_choosable_and_not_packable, and proves the slot-counting obstruction not_isListPackable_gmd for all m, d >= 1 at r = m + ⌈4d/3⌉ - 1. MultipartiteChoosability.lean proves Erdős-Rubin-Taylor choosability choosable_k2n for K_{2*n} and executes the three-phase reduction (choosableFrom_gmd, phase2_and_3, phase3_case1, phase3_case2) via Mathlib's finite Hall Marriage Theorem to prove isChoosable_gmd for m >= max(1, 10d - 16). Solution.lean transports both bounds to Fin (2m + 3d) via gmdEquivFin, proves gmdFinGraph_gap_ge_two, and instantiates m = 25, d = 4 to close existsListPackingGapTwo_true and main_target.

Total Lean source: **5 modules** (**1,856 lines**).

| module | lines | key declarations / role |
|---|---:|---|
| [`Challenge.lean`](Challenge.lean) | 98 | `IsProperListColoring` (L15), `IsChoosable` (L20), `IsListPacking` (L25), `IsListPackable` (L31), `listChromaticNumber` (L36), `listPackingNumber` (L41), +9 more |
| [`Defs.lean`](Defs.lean) | 59 | `IsProperListColoring` (L15), `IsChoosable` (L20), `IsListPacking` (L25), `IsListPackable` (L31), `listChromaticNumber` (L36), `listPackingNumber` (L41), +3 more |
| [`MultipartiteChoosability.lean`](MultipartiteChoosability.lean) | 1095 | General Helpers for Choosability on Complete Multipartite Graphs — `ChoosableFrom` (L14), `choosableFrom_perm` (L17), `elim_part` (L32), `sumFinEquiv` (L63), `finInsert` (L87), `finRemove` (L90), +12 more |
| [`MultipartitePacking.lean`](MultipartitePacking.lean) | 524 | Complete Multipartite Graphs and Equivalence Transport — `completeMultipartite` (L18), `GmdVert` (L24), `gmdPart` (L27), `gmdGraph` (L32), `isChoosable_transport_equiv` (L35), `not_isListPackable_transport_equiv` (L43), +9 more |
| [`Solution.lean`](Solution.lean) | 80 | Explicit Vertex Indexing on `Fin (2 * m + 3 * d)` and Resolution of Problem 24 — `gmdEquivFin` (L16), `gmdFinGraph` (L43), `gmdFinGraph_isChoosable` (L46), `gmdFinGraph_not_isListPackable` (L50), `gmdFinGraph_gap_ge_two` (L56), `existsListPackingGapTwo_true` (L69), +2 more |

## 4. Verification checks and anti-cheating scan

- **Static forbidden-token scan:** `files=5 violations=0` (strips Lean comments and string literals, then rejects `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `extern`, `unsafe`, `opaque`, `partial def`, `csimp`, `skipKernelTC`, `Lean.Elab`, `Lean.Meta`, `IO.`, and `unsafeCast`; `Challenge.lean` target stubs exempt from `sorry` only).
- **Kernel & Comparator replay:** Verified with `lake build`, `leanchecker`, and `lake comparator --paranoid` against `comparator.json`.
- **CI mechanical preflight:** [`.github/workflows/palomar-preflight.yml`](.github/workflows/palomar-preflight.yml) runs Palomar's independent verification workflow on pushes to `main`.
- **Companion numerical/finite sanity check:** [`scripts/verify_alt.py`](scripts/verify_alt.py) (requires `pip install numpy python-sat scipy`) (accompanies the paper proof for finite/numerical cross-checks; not a formal proof).
- **Pinned Lake packages (`lake-manifest.json`):** `mathlib` (`56a005855e`), `plausible` (`dfa4f38190`), `LeanSearchClient` (`d6b4c7be5b`), `importGraph` (`a41f0e9a4d`), `proofwidgets` (`df72b022e5`), `aesop` (`4a174c490d`), `Qq` (`dce0ad79c4`), `batteries` (`66e469188f`), `Cli` (`c24fe6078c`)

## 5. Trust base and axioms

**Trusted:**
- The Lean `v4.35.0` kernel.
- Mathlib `56a005855ea17e0b0958f73ec801ae140b0a1679` and its dependencies pinned in `lake-manifest.json`.
- [`Challenge.lean`](Challenge.lean) and the Mathlib definitions it references.

**Not trusted:** All proof modules (`Solution.lean` and helper modules) are compiled from source and checked by Lean's kernel.

Every verified theorem depends only on Lean's three standard axioms: `propext` (propositional extensionality), `Classical.choice` (axiom of choice), and `Quot.sound` (soundness of quotient types). There is no `sorry`, no `native_decide`, and no custom axiom in any proof module (`Defs.lean`, `Solution.lean`, and helper modules); `Challenge.lean` uses `sorry` stubs by design as the problem specification.

To inspect the axioms locally after `lake build`:

```bash
lake env lean --stdin <<< $'import Solution\n#print axioms CambieBatenburgDaviesKang230301246.main_target'
```
