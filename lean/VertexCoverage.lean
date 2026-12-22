import GraphIncidence

/- AX-0002: candidate removal of the residual incidence row.
   Keys may repeat; a repeated key consumes no further incidences.
   A group is not yet a cubic vertex with an assigned local dual triple. -/
namespace AgentX.CycleDoubleCover

def vertexGroups : List Nat → List TaggedIndicator → List (List TaggedIndicator)
  | [], _ => []
  | k :: keys, entries =>
    entries.filter (fun x => x.1 == k) ::
      vertexGroups keys (entries.filter (fun x => !(x.1 == k)))

theorem coveredGroups (keys : List Nat) (entries : List TaggedIndicator)
    (h : ∀ x ∈ entries, x.1 ∈ keys) :
    groupedIncidences keys entries = vertexGroups keys entries ++ [[]] := by
  induction keys generalizing entries with
  | nil =>
    have he : entries = [] := by
      cases entries with
      | nil => rfl
      | cons x xs =>
        have hf := h x (by simp)
        simp at hf
    subst entries
    rfl
  | cons k keys ih =>
    have ht : ∀ x ∈ entries.filter (fun x => !(x.1 == k)), x.1 ∈ keys := by
      intro x hx
      have hm := List.mem_filter.mp hx
      rcases List.mem_cons.mp (h x hm.1) with he | he
      · exfalso
        simpa [he] using hm.2
      · exact he
    simp [groupedIncidences, vertexGroups, ih _ ht]

theorem flattenTaggedTrailingEmpty (rows : List (List TaggedIndicator)) :
    flattenTagged (rows ++ [[]]) = flattenTagged rows := by
  induction rows with
  | nil => rfl
  | cons row rows ih => simp [flattenTagged, ih]

theorem coveredVertexPermutation (keys : List Nat) (entries : List TaggedIndicator)
    (h : ∀ x ∈ entries, x.1 ∈ keys) :
    List.Perm (flattenTagged (vertexGroups keys entries)) entries := by
  have hp := groupingPreservesIncidences keys entries
  rw [coveredGroups keys entries h, flattenTaggedTrailingEmpty] at hp
  exact hp

theorem vertexGroupsSingleKey (keys : List Nat) (entries : List TaggedIndicator)
    (row : List TaggedIndicator) (hr : row ∈ vertexGroups keys entries) :
    ∃ k ∈ keys, ∀ x ∈ row, x.1 = k := by
  induction keys generalizing entries with
  | nil => simp [vertexGroups] at hr
  | cons k keys ih =>
    rw [vertexGroups] at hr
    rcases List.mem_cons.mp hr with he | ht
    · subst row
      refine ⟨k, by simp, ?_⟩
      intro x hx
      simpa using (List.mem_filter.mp hx).2
    · obtain ⟨j, hj, hrow⟩ := ih _ ht
      exact ⟨j, List.mem_cons.mpr (Or.inr hj), hrow⟩

def actualIndicatorRows (keys : List Nat) (edges : List IndicatorEdge) : List (List Nat) :=
  (vertexGroups keys (taggedIncidences edges)).map (fun row => row.map Prod.snd)

theorem actualVertexParity (keys : List Nat) (edges : List IndicatorEdge)
    (h : ∀ x ∈ taggedIncidences edges, x.1 ∈ keys) :
    total (vertexResidues (actualIndicatorRows keys edges)) % 2 = 0 := by
  apply globalParityCancellation _ (edges.map IndicatorEdge.indicator)
  unfold actualIndicatorRows
  rw [flattenMappedRows, ← dropEndpointTags edges]
  exact (coveredVertexPermutation keys (taggedIncidences edges) h).map Prod.snd

def endpointKeys (edges : List IndicatorEdge) : List Nat :=
  (taggedIncidences edges).map Prod.fst

theorem endpointKeysCover (edges : List IndicatorEdge) :
    ∀ x ∈ taggedIncidences edges, x.1 ∈ endpointKeys edges := by
  intro x hx
  unfold endpointKeys
  exact List.mem_map.mpr ⟨x, hx, rfl⟩

theorem allEndpointParity (edges : List IndicatorEdge) :
    total (vertexResidues (actualIndicatorRows (endpointKeys edges) edges)) % 2 = 0 :=
  actualVertexParity (endpointKeys edges) edges (endpointKeysCover edges)

#print axioms coveredGroups
#print axioms flattenTaggedTrailingEmpty
#print axioms coveredVertexPermutation
#print axioms vertexGroupsSingleKey
#print axioms actualVertexParity
#print axioms endpointKeysCover
#print axioms allEndpointParity

end AgentX.CycleDoubleCover
