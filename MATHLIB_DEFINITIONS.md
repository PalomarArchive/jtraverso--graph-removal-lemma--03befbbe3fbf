# Mathlib definitions used by the graph removal statements

Verbatim excerpts of the Mathlib definitions used by the statements in `Challenge.lean`, at the
pinned Mathlib revision `c55e6e786f49471c72fbddbec5415808896aec1e` (tag `v4.35.0-rc3`, repository
https://github.com/leanprover-community/mathlib4). Mathlib is released under the Apache-2.0
licence. Each excerpt gives the file and line at that revision; the complete source is at
`https://github.com/leanprover-community/mathlib4/blob/c55e6e786f49471c72fbddbec5415808896aec1e/<file>`.

These excerpts are provided so that the meaning of every imported notion used by the
Challenge can be audited without fetching Mathlib.

## SimpleGraph

`Mathlib/Combinatorics/SimpleGraph/Basic.lean`, line 95:

```lean
/-- A simple graph is an irreflexive symmetric relation `Adj` on a vertex type `V`.
The relation describes which pairs of vertices are adjacent.
There is exactly one edge for every pair of adjacent vertices;
see `SimpleGraph.edgeSet` for the corresponding edge set.
-/
@[ext, aesop safe constructors (rule_sets := [SimpleGraph]), wikidata Q141488]
structure SimpleGraph (V : Type u) where
  /-- The adjacency relation of a simple graph. -/
  Adj : V → V → Prop
  symm : Std.Symm Adj := by aesop_graph
  loopless : Std.Irrefl Adj := by aesop_graph
```

## SimpleGraph.edgeFinset

`Mathlib/Combinatorics/SimpleGraph/Finite.lean`, line 59:

```lean
/-- The `edgeSet` of the graph as a `Finset`. -/
def edgeFinset : Finset (Sym2 V) :=
  Set.toFinset G.edgeSet
```

## Rel.interedges

`Mathlib/Combinatorics/SimpleGraph/Density.lean`, line 49:

```lean
/-- Finset of edges of a relation between two finsets of vertices. -/
def interedges (s : Finset α) (t : Finset β) : Finset (α × β) := {e ∈ s ×ˢ t | r e.1 e.2}
```

## Rel.edgeDensity

`Mathlib/Combinatorics/SimpleGraph/Density.lean`, line 52:

```lean
/-- Edge density of a relation between two finsets of vertices. -/
def edgeDensity (s : Finset α) (t : Finset β) : ℚ := #(interedges r s t) / (#s * #t)
```

## SimpleGraph.interedges

`Mathlib/Combinatorics/SimpleGraph/Density.lean`, line 280:

```lean
/-- Finset of edges of a relation between two finsets of vertices. -/
def interedges (s t : Finset α) : Finset (α × α) :=
  Rel.interedges G.Adj s t
```

## SimpleGraph.edgeDensity

`Mathlib/Combinatorics/SimpleGraph/Density.lean`, line 284:

```lean
/-- Density of edges of a graph between two finsets of vertices. -/
def edgeDensity : Finset α → Finset α → ℚ :=
  Rel.edgeDensity G.Adj
```

## SimpleGraph.Copy

`Mathlib/Combinatorics/SimpleGraph/Copy.lean`, line 84:

```lean
/-- The type of copies as a subtype of *injective* homomorphisms. -/
structure Copy (H : SimpleGraph W) (G : SimpleGraph V) where
  /-- A copy gives rise to a homomorphism. -/
  toHom : H →g G
  injective' : Injective toHom
```

## SimpleGraph.IsContained

`Mathlib/Combinatorics/SimpleGraph/Copy.lean`, line 239:

```lean
/-- The relation `IsContained H G`, `H ⊑ G` says that `G` contains a copy of `H`.

This is equivalent to the existence of an isomorphism from `H` to a subgraph of `G`. -/
abbrev IsContained (H : SimpleGraph W) (G : SimpleGraph V) := Nonempty (Copy H G)
```

## SimpleGraph.Free

`Mathlib/Combinatorics/SimpleGraph/Copy.lean`, line 372:

```lean
/-- `H.Free G` means that `G` does not contain a copy of `H`. -/
abbrev Free (H : SimpleGraph W) (G : SimpleGraph V) := ¬H ⊑ G
```

## SimpleGraph.labelledCopyCount

`Mathlib/Combinatorics/SimpleGraph/Copy.lean`, line 507:

```lean
/-- `G.labelledCopyCount H` is the number of labelled copies of `H` in `G`, i.e. the number of graph
embeddings from `H` to `G`. See `SimpleGraph.copyCount` for the number of unlabelled copies. -/
noncomputable def labelledCopyCount (G : SimpleGraph V) (H : SimpleGraph W) : ℕ := by
  classical exact Fintype.card (Copy H G)
```

## SimpleGraph.DeleteFar

`Mathlib/Combinatorics/SimpleGraph/DeleteEdges.lean`, line 222:

```lean
/-- A graph is `r`-*delete-far* from a property `p` if we must delete at least `r` edges from it to
get a graph with the property `p`. -/
def DeleteFar (p : SimpleGraph V → Prop) (r : 𝕜) : Prop :=
  ∀ ⦃s⦄, s ⊆ G.edgeFinset → p (G.deleteEdges s) → r ≤ #s
```
