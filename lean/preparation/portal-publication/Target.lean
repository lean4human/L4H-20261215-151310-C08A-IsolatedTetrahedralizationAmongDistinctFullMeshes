import Mathlib.Basic.Real.Basic
import Mathlib.Analysis.Convex.Hull
import Mathlib.LinearAlgebra.AffineSpace.Independent
import Mathlib.Data.Set.Card

abbrev ToppPoint := Fin 3 → ℝ

def toppGeneralPosition (P : Set ToppPoint) : Prop :=
  ∀ S : Set ToppPoint, S ⊆ P → S.ncard = 4 →
    AffineIndependent ℝ (fun p : S => (p : ToppPoint))

def toppFullMesh (P : Set ToppPoint) (T : Set (Set ToppPoint)) : Prop :=
  (∀ S ∈ T, S ⊆ P ∧ S.ncard = 4) ∧
  (∀ p ∈ P, ∃ S ∈ T, p ∈ S) ∧
  (∀ x ∈ convexHull ℝ P, ∃ S ∈ T, x ∈ convexHull ℝ S) ∧
  (∀ S ∈ T, ∀ U ∈ T, convexHull ℝ S ∩ convexHull ℝ U = convexHull ℝ (S ∩ U))

def toppOmissions (P A : Set ToppPoint) : Set (Set ToppPoint) :=
  {S | ∃ a ∈ A, S = P \ {a}}

def toppTwoToThree (P : Set ToppPoint) (T U : Set (Set ToppPoint)) : Prop :=
  ∃ A B : Set ToppPoint,
    A ⊆ P ∧ B ⊆ P ∧ Disjoint A B ∧ A.ncard = 2 ∧ B.ncard = 3 ∧
    (convexHull ℝ A ∩ convexHull ℝ B).Nonempty ∧
    toppOmissions (A ∪ B) A ⊆ T ∧
    Disjoint T (toppOmissions (A ∪ B) B) ∧
    U = (T \ toppOmissions (A ∪ B) A) ∪ toppOmissions (A ∪ B) B

def wishpool_target_prop : Prop :=
  ∃ P : Set ToppPoint, P.Finite ∧ 4 ≤ P.ncard ∧ toppGeneralPosition P ∧
    ∃ T U, toppFullMesh P T ∧ toppFullMesh P U ∧ T ≠ U ∧
      ∀ V, toppFullMesh P V → V ≠ T →
        ¬ (toppTwoToThree P T V ∨ toppTwoToThree P V T)
