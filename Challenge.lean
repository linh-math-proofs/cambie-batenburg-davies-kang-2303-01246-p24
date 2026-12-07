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
