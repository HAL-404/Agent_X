# AX-0002: independent argument reconstruction and prerequisite audit

Status: reconstructed argument, pending formalization and independent expert review.
Source: the OpenAI [Cycle Double Cover manuscript](../../sources/openai/cdc_proof.pdf), Lemmas 2.1–2.2. This document is an independent exposition rather than a claim of discovery or mathematical community acceptance.

## 1. Reduce to a loopless cubic multigraph

For a finite bridgeless loopless multigraph, discard isolated vertices and treat each connected component separately. Non-isolated vertices have degree at least two. Replace each vertex of degree d by a d-cycle with a distinguished corner for each original incidence; for d = 2 use two parallel edges. Join the corners using the original edges. The resulting graph is cubic and loopless. A new internal edge belongs to its gadget cycle, and an original edge belongs to a cycle obtained by lifting an original cycle containing that edge, using paths in the vertex gadgets. Thus no edges are bridges. If the expanded graph has a double cover by simple cycles, contract the gadgets: each cycle projects to a closed trail (possibly empty) of distinct original edge IDs. Split a nonempty closed trail at repeated vertices into simple cycles. Each original edge retains exactly two occurrences, since contracting and decomposing do not alter the multiset of original edges. If loops are permitted as cycles of length one, remove loops before expansion and cover each loop twice separately.

This is a direct reconstruction of the reduction, including degree-two vertices and parallel edge multiplicity. Formalization remains pending.

## 2. Classical prerequisite

Jaeger's nowhere-zero eight-flow theorem gives a flow valued in the additive three-dimensional vector space over F2 for each finite bridgeless connected graph. A reference with the precise group-valued formulation is Michel Goemans, MIT 18.438 (2012), [Lecture 5, Theorem 4](https://math.mit.edu/~goemans/18438S12/lec5.pdf). See also François Jaeger, [Nowhere-Zero Flow Problems, Theorem 4.3](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Jaeger2.pdf). The classical theorem is cited as an external dependency rather than independently reproved here.

## 3. Reconstruct the compatibility equations

For each cubic vertex with incident flow labels x, y, x+y, the three local two-element sets form the edges of a triangle in the vector space. Translation by an arbitrary vertex variable preserves this triangle. Equal edge labels at the two ends are equivalent to a linear relation: the two translations plus a scalar multiple of the edge flow must equal the sum of its two local offsets. Over F2 this is a linear system L q = d.

The annihilator criterion follows from elementary finite-dimensional duality: if d is outside im(L), extend a basis of im(L) by d and define a linear functional that vanishes on im(L) but takes value 1 on d. Consequently d is in im(L) exactly when every annihilating functional takes value zero on d. No numerical approximation or rank assumption is needed.

## 4. Reconstruct the local identity

An annihilating functional assigns a dual vector to every edge. Its assignments sum to zero at a vertex and pair to zero with the value of each edge flow. For ordered flow values x,y,z=x+y and dual values a,b,c=a+b, these relations imply a(y)=b(x)=lambda. If lambda=0, the three dual vectors vanish on the span of x and y; its annihilator has dimension one because x and y are independent in F2^3. Since their sum is zero, either zero or two of these dual vectors are nonzero. If lambda=1 all three dual vectors are nonzero. In both cases lambda equals the parity of the number of nonzero dual vectors. The prior exhaustive enumeration checks exactly this finite identity.

## 5. Global conclusion, conditional on the above argument

The endpoint offsets have a single nonzero contribution at each vertex, which pairs to lambda. Summing over vertices therefore counts each edge whose dual vector is nonzero twice. The total is zero over F2, so every annihilating functional kills d. The duality criterion establishes compatibility.

A global two-element label set is thus defined for each edge. For a fixed label, the selected edges give degrees zero or two at every vertex. Each connected nonempty component is a cycle (including a two-edge cycle if there are parallel edges). Every edge belongs to two label subgraphs. The cycles collected over labels therefore cover every edge twice.

## 6. Current assessment and limitations

The local finite check, independent GF(2) solver, cycle-certificate checker, direct gadget reduction, and the symbolic argument are mutually consistent. The reconstruction identifies a plausible complete argument conditional on the classical theorem and the elementary lemmas described above; no contradiction has been found in this initial audit. This is not an independently peer-reviewed or machine-checked proof of the full Cycle Double Cover Conjecture. Before raising the status, formalize definitions and key lemmas, explicitly audit the reduction and classical dependency, and obtain independent expert criticism. The finite graph fixtures provide evidence for the implementation, not universal evidence for the conjecture.

AI assistance: source reading, independent symbolic reconstruction, and implementation; the reported computations were executed separately.
