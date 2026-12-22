import GlobalParity

/- AX-0002: candidate incidence bookkeeping for a finite edge list.
   Vertices are natural-number keys. Edge IDs and simplicity are not needed
   for this bookkeeping theorem. The final group preserves any incidences
   whose keys were not supplied. A separate graph theorem must establish
   the local contribution identity for all the actual vertex groups. -/

namespace AgentX.CycleDoubleCover

abbrev TaggedIndicator := Nat × Nat

structure IndicatorEdge where
  u : Nat
  v : Nat
  indicator : Nat

def taggedIncidences : List IndicatorEdge → List TaggedIndicator
  | [] => []
  | e :: edges => (e.u, e.indicator) :: (e.v, e.indicator) :: taggedIncidences edges

def groupedIncidences : List Nat → List TaggedIndicator → List (List TaggedIndicator)
  | [], entries => [entries]
  | k :: keys, entries =>
    entries.filter (fun x => x.1 == k) ::
    groupedIncidences keys (entries.filter (fun x => !(x.1 == k)))

def flattenTagged : List (List TaggedIndicator) → List TaggedIndicator
  | [] => []
  | row :: rows => row ++ flattenTagged rows

def indicatorRows (keys : List Nat) (edges : List IndicatorEdge) : List (List Nat) :=
  (groupedIncidences keys (taggedIncidences edges)).map (fun row => row.map Prod.snd)

theorem groupingPreservesIncidences (keys : List Nat) (entries : List TaggedIndicator) :
    List.Perm (flattenTagged (groupedIncidences keys entries)) entries := by
  induction keys generalizing entries with
  | nil =>
    simp only [groupedIncidences, flattenTagged, List.append_nil]
    exact List.Perm.refl entries
  | cons k keys ih =>
    simp only [groupedIncidences, flattenTagged]
    exact (List.Perm.append_left _ (ih _)).trans
      (List.filter_append_perm (fun x => x.1 == k) entries)

theorem dropEndpointTags (edges : List IndicatorEdge) :
    (taggedIncidences edges).map Prod.snd =
      doubleEntries (edges.map IndicatorEdge.indicator) := by
  induction edges with
  | nil => rfl
  | cons e edges ih =>
    simp [taggedIncidences, doubleEntries, ih]

theorem flattenMappedRows (rows : List (List TaggedIndicator)) :
    flattenRows (rows.map (fun row => row.map Prod.snd)) =
      (flattenTagged rows).map Prod.snd := by
  induction rows with
  | nil => rfl
  | cons row rows ih =>
    simp [flattenRows, flattenTagged, List.map_append, ih]

theorem incidencePermutation (keys : List Nat) (edges : List IndicatorEdge) :
    List.Perm (flattenRows (indicatorRows keys edges))
      (doubleEntries (edges.map IndicatorEdge.indicator)) := by
  unfold indicatorRows
  rw [flattenMappedRows, ← dropEndpointTags edges]
  exact (groupingPreservesIncidences keys (taggedIncidences edges)).map Prod.snd

theorem edgeIndicatorParity (keys : List Nat) (edges : List IndicatorEdge) :
    total (vertexResidues (indicatorRows keys edges)) % 2 = 0 :=
  globalParityCancellation (indicatorRows keys edges) (edges.map IndicatorEdge.indicator)
    (incidencePermutation keys edges)

#print axioms groupingPreservesIncidences
#print axioms dropEndpointTags
#print axioms flattenMappedRows
#print axioms incidencePermutation
#print axioms edgeIndicatorParity

end AgentX.CycleDoubleCover
