/-!
# Bounded dependent-core reference constructions

These declarations use Lean's host type theory. They check basic Π, Σ and
indexed-identity calculations but do not encode the proposed object-level
USDT universe hierarchy.
-/

universe u v

namespace PyProof.DependentCore

/-- Dependent function type (Π) in the Lean reference model. -/
abbrev PiType (A : Type u) (B : A → Type v) : Type (max u v) :=
  (x : A) → B x

/-- Dependent pair type (Σ) in the Lean reference model. -/
abbrev SigmaType (A : Type u) (B : A → Type v) : Type (max u v) :=
  Sigma B

/-- A data-valued indexed identity family for this reference fragment. -/
inductive Identity {A : Type u} (a : A) : A → Type u where
  | refl : Identity a a

/-- Transport along the indexed identity family. -/
theorem identityTransport {A : Type u} (P : A → Type v)
    {a b : A} (e : Identity a b) (ha : P a) : P b := by
  cases e
  exact ha

/-- β-computation for a dependent function applied to an argument. -/
theorem piBeta {A : Type u} {B : A → Type v}
    (f : PiType A B) (x : A) :
    (fun y => f y) x = f x := rfl

/-- First projection computes on a dependent pair. -/
theorem sigmaFstBeta {A : Type u} {B : A → Type v}
    (a : A) (b : B a) :
    Sigma.fst (Sigma.mk a b) = a := rfl

/-- Second projection computes on a dependent pair. -/
theorem sigmaSndBeta {A : Type u} {B : A → Type v}
    (a : A) (b : B a) :
    Sigma.snd (Sigma.mk a b) = b := rfl

/-- Positive indexed family used as a concrete Lean kernel-check example. -/
inductive Vec (A : Type u) : Nat → Type u where
  | nil : Vec A 0
  | cons : A → Vec A n → Vec A (n + 1)

/-- Indexed family exercising the constructor-index discipline. -/
inductive Even : Nat → Prop where
  | zero : Even 0
  | addTwo : Even n → Even (n + 2)

end PyProof.DependentCore
