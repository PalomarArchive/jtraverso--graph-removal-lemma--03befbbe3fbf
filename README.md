# The graph removal lemma for every fixed graph in Lean 4

Author and maintainer: **Juan Pablo Traverso Gianini**. Licence: Apache-2.0 (see `LICENSE`).

Let `H` be a fixed finite graph on `k` vertices. All statements are in the namespace
`RemovalLemma`:

1. `card_copies_ge`, a **counting lemma for `H`**. Take parts `s x` of a graph `G`, one for each
   vertex `x` of `H`. Suppose that, along every edge `xy` of `H`, every pair of subsets
   `A ⊆ s x`, `B ⊆ s y` with `#A ≥ η #(s x)` and `#B ≥ η #(s y)` has edge density at least `d`,
   and that the parts are large enough (`2kη ≤ dᵏ`, `#(s x) ≥ 4k/dᵏ`). Then at least
   `(dᵏ/4)ᵏ ∏ₓ #(s x)` injective maps `f` with `f x ∈ s x` send the edges of `H` to edges of `G`.
2. `le_labelledCopyCount_of_deleteFar`, the **graph removal lemma, far form**
   (Erdős–Frankl–Rödl 1986). For every `ε > 0` there is `δ > 0` such that every graph on `n`
   vertices from which at least `ε n²` edges must be deleted to destroy all copies of `H` has at
   least `δ nᵏ` labelled copies of `H`.
3. `graph_removal`, the **graph removal lemma**. Every graph on `n` vertices with fewer than
   `δ nᵏ` labelled copies of `H` can be made `H`-free by deleting fewer than `ε n²` edges.

The constant `δ` depends only on `H` and `ε`. Copies, `H`-freeness, labelled copy counts and
"far from a property" are Mathlib's `SimpleGraph.Copy`, `SimpleGraph.Free`,
`SimpleGraph.labelledCopyCount` and `SimpleGraph.DeleteFar`. Mathlib has the regularity lemma and
the triangle removal lemma, but not the removal lemma for a general graph `H`.

## Files

- [`Challenge.lean`](Challenge.lean): the audited statements. It imports only Mathlib.
- [`Solution.lean`](Solution.lean) and [`RemovalLib/`](RemovalLib): the proofs.
- [`StabilityLib/`](StabilityLib): clique counting, clique removal and embedding lemmas, reused
  unchanged from the registered entry
  [PALOMAR-2026-10-16-000024](https://palomar-registry.org/entry.html?id=PALOMAR-2026-10-16-000024&version=1)
  ([jtraverso/turan-stability](https://github.com/jtraverso/turan-stability) @ 3eb9903).
- [`comparator.json`](comparator.json): the theorems that are compared.
- [`MATHLIB_DEFINITIONS.md`](MATHLIB_DEFINITIONS.md): verbatim copies of the Mathlib definitions
  used.
- [`formalization.yaml`](formalization.yaml): provenance, sources and process.

## How the proofs go

* **Counting lemma.** The greedy embedding argument of `StabilityLib/Embedding.lean`, turned into
  a count. Vertices of `H` are embedded one at a time; at each step few candidate vertices are
  bad, by the density hypothesis along the edges of `H`. So each step multiplies the number of
  good partial embeddings by at least `(dᵏ/4) #(s x)`.
* **Far form.** Small graphs are handled by choosing `δ` small enough. For large graphs, apply
  Mathlib's Szemerédi regularity lemma (`szemeredi_regularity`), delete the edges inside parts,
  between irregular pairs and between sparse pairs (fewer than `ε n²` edges in total), and find a
  copy of `H` in the reduced graph. Its parts satisfy the hypotheses of the counting lemma, which
  gives `δ nᵏ` copies.
* **Removal lemma.** The contrapositive of the far form.

## Sources

* P. Erdős, P. Frankl, V. Rödl, *The asymptotic number of graphs not containing a fixed subgraph
  and a problem for hypergraphs having no exponent*, Graphs Combin. 2 (1986) 113–121,
  doi:10.1007/BF01788085.
* D. Conlon, J. Fox, *Graph removal lemmas*, Surveys in Combinatorics 2013, arXiv:1211.3487
  (background on the regularity proof).

## Authorship and use of AI

The author chose the results. The statements and proof plan were written with Claude in Claude
Code. Harmonic's Aristotle produced the proofs, which were audited and rebuilt locally. Lean
checks everything mechanically. See `formalization.yaml`.

## Building

Lean `v4.35.0-rc3`, Mathlib `c55e6e786f49471c72fbddbec5415808896aec1e`:

```bash
lake exe cache get
lake build
```
