# An isolated tetrahedralization among several full meshes

## Original statement

Can a finite set of at least four points in real three dimensional space with no four coplanar have two distinct full tetrahedralizations, one of which has no neighbor under either direction of a two to three flip?

## Source or original work

The Open Problems Project asks about isolated nodes. Herbert Edelsbrunner discusses the obstruction in his book on mesh generation.

## Definitions and assumptions

Each mesh covers the convex hull face to face with tetrahedra and uses every point. A move exchanges the two and three tetrahedron decompositions of one convex triangular bipyramid. We read isolation as an obstruction in a graph containing more than one node.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Flip Graph Connectivity in 3D

https://raw.githubusercontent.com/edemaine/topp/f351b28cdf824f3863ab526ae230303789cee27f/Problems/P.000028

File SHA-256: f60c19d8df0bb37a7ac758ab8d2742fa5ebc7268b75f074bb4048b64f18d0f45

Problem 28, Partial and Related Results, isolated node

same holds in $\R^3$ (when no four points
are coplanar), but the question remains unresolved.
It is not even known whether the flip graph might contain an
isolated node.
