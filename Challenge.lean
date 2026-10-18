/-
Copyright (c) 2026 Juan Pablo Traverso Gianini. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juan Pablo Traverso Gianini
-/
module

public import Mathlib

/-!
# The graph removal lemma for every fixed graph

Let `H` be a fixed finite graph on `k` vertices.

* `RemovalLemma.card_copies_ge`: **counting lemma for `H`.** If parts `s x` (one per vertex `x` of
  `H`, possibly repeated) are pairwise dense in a robust sense *along the edges of `H`*, and large
  enough, then the number of injective maps `f` with `f x ∈ s x` sending edges of `H` to edges of
  `G` is at least `(d^k / 4)^k ∏ₓ #(s x)`.
* `RemovalLemma.le_labelledCopyCount_of_deleteFar`: **graph removal lemma, far form**
  (Erdős–Frankl–Rödl 1986). For every `ε > 0` there is `δ > 0` such that a graph on `n` vertices
  from which one must delete at least `ε n²` edges to destroy all copies of `H` (Mathlib's
  `SimpleGraph.DeleteFar` and `SimpleGraph.Free`) has at least `δ n^k` labelled copies of `H`
  (Mathlib's `SimpleGraph.labelledCopyCount`).
* `RemovalLemma.graph_removal`: **graph removal lemma.** A graph on `n` vertices with fewer than
  `δ n^k` labelled copies of `H` can be made `H`-free by deleting fewer than `ε n²` edges.

The Mathlib definitions used in these statements are reproduced verbatim, with file and line at the
pinned Mathlib revision, in `MATHLIB_DEFINITIONS.md` at the root of this repository.
-/

@[expose] public section

open Finset Fintype SimpleGraph

namespace RemovalLemma

/-- **Counting lemma for a fixed graph.** Let `L` be a graph on a finite type `β` with
`k = card β` vertices, and `s : β → Finset α` parts of a graph `G` such that for every edge `xy` of
`L`, all subsets `A ⊆ s x`, `B ⊆ s y` with `#A ≥ η #(s x)`, `#B ≥ η #(s y)` have edge density at
least `d`, where `0 < η ≤ 1`, `0 < d ≤ 1`, `2 k η ≤ d ^ k` and every part has at least `4 k / d ^ k`
elements. Then there are at least `(d ^ k / 4) ^ k ∏ₓ #(s x)` injective maps `f : β → α` with
`f x ∈ s x` for every `x` that send edges of `L` to edges of `G`. -/
theorem card_copies_ge {α β : Type*} [Fintype β] (L : SimpleGraph β)
    (G : SimpleGraph α) [DecidableRel G.Adj] (s : β → Finset α) {η d : ℝ} (hη : 0 < η)
    (hη₁ : η ≤ 1) (hd : 0 < d) (hd₁ : d ≤ 1) (hηd : 2 * card β * η ≤ d ^ card β)
    (hsize : ∀ x, 4 * card β ≤ d ^ card β * #(s x))
    (hs : ∀ x y, L.Adj x y → ∀ A ⊆ s x, ∀ B ⊆ s y, η * #(s x) ≤ #A → η * #(s y) ≤ #B →
      d ≤ G.edgeDensity A B) :
    (d ^ card β / 4) ^ card β * ∏ x, (#(s x) : ℝ) ≤
      Nat.card {f : β ↪ α // (∀ x, f x ∈ s x) ∧ ∀ x y, L.Adj x y → G.Adj (f x) (f y)} := by
  sorry

/-- **Graph removal lemma, far form** (Erdős–Frankl–Rödl 1986). For every finite graph `H` and
every `ε > 0` there is `δ > 0` such that every finite graph on `n` vertices that is `ε n²`-far from
being `H`-free has at least `δ n ^ (card β)` labelled copies of `H`. -/
theorem le_labelledCopyCount_of_deleteFar {β : Type} [Fintype β] (H : SimpleGraph β) {ε : ℝ}
    (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (α : Type) [Fintype α] [DecidableEq α] (G : SimpleGraph α)
      [DecidableRel G.Adj], G.DeleteFar (fun G' ↦ H.Free G') (ε * (card α ^ 2 : ℕ)) →
        δ * card α ^ card β ≤ G.labelledCopyCount H := by
  sorry

/-- **Graph removal lemma** (Erdős–Frankl–Rödl 1986). For every finite graph `H` and every
`ε > 0` there is `δ > 0` such that every finite graph on `n` vertices with fewer than
`δ n ^ (card β)` labelled copies of `H` has an `H`-free subgraph obtained by deleting fewer than
`ε n²` edges. -/
theorem graph_removal {β : Type} [Fintype β] (H : SimpleGraph β) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (α : Type) [Fintype α] [DecidableEq α] (G : SimpleGraph α)
      [DecidableRel G.Adj], (G.labelledCopyCount H : ℝ) < δ * card α ^ card β →
        ∃ G' ≤ G, ∃ _ : DecidableRel G'.Adj,
          (#G.edgeFinset - #G'.edgeFinset : ℝ) < ε * (card α ^ 2 : ℕ) ∧ H.Free G' := by
  sorry

end RemovalLemma
