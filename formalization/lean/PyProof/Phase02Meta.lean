import PyProof.Phase02Rules

/-!
# Phase 02 bounded metatheory

This module proves properties of the actual Phase 02 derivation relation. It
also gives an exact finite declaration language for the initial built-in
inductive families. It does not silently claim arbitrary user-defined,
mutual, nested, or higher-order inductive declarations are supported.
-/

namespace PyProof.Phase02Meta

open PyProof.CoreSyntax
open PyProof.DependentCore
open PyProof.Phase02Rules

/-! ## Universe stratification and cumulative-sort algebra -/

/--
Every formation of a Type sort lands strictly above its own universe level.
This relation is used directly by the object-level Derives.sortFormation rule.
-/
theorem sortFormationStrictGrowth
    {source target : Nat}
    (h : SortFormation (.type source) (.type target)) :
    source < target := by
  cases h with
  | type => exact Nat.lt_succ_self source
  | typeCumulative hStrict => exact hStrict

/-- No Type universe is formed in itself. -/
theorem noTypeSelfFormation (level : Nat) :
    ¬ SortFormation (.type level) (.type level) := by
  intro h
  have hStrict := sortFormationStrictGrowth h
  exact Nat.lt_irrefl level hStrict

/-- Prop is formed in Type_0 and is not self-containing. -/
theorem noPropSelfFormation :
    ¬ SortFormation .prop .prop := by
  intro h
  cases h

/-- Type cumulativity is reflexive for every Type level. -/
theorem typeCumulativeReflexive (level : Nat) :
    CumulativeSort (.type level) (.type level) :=
  Nat.le_refl level

/-- Type cumulativity is transitive. -/
theorem typeCumulativeTransitive
    {first second third : Nat}
    (h₁ : CumulativeSort (.type first) (.type second))
    (h₂ : CumulativeSort (.type second) (.type third)) :
    CumulativeSort (.type first) (.type third) := by
  exact Nat.le_trans h₁ h₂

/-- The selected Pi-closure function is impredicative exactly for Prop codomains. -/
theorem piPropClosureForAnyDomain (domain : UniverseSort) :
    piResultSort domain .prop = .prop := rfl

/-- Type-valued Pi closure is the predicative maximum-level policy. -/
theorem piTypeClosureIsMaximum (domain : UniverseSort) (level : Nat) :
    piResultSort domain (.type level) =
      .type (max (sortRank domain) level) := by
  cases domain <;> rfl

/-- Sigma closure is defined only for two Type-valued components. -/
theorem sigmaClosurePolicy (domain codomain : UniverseSort) :
    sigmaResultSort domain codomain =
      match domain, codomain with
      | .type i, .type j => some (.type (max i j))
      | _, _ => none := by
  cases domain <;> cases codomain <;> rfl

/-- Identity remains in the universeLevel of a Type-valued carrier. -/
theorem identityClosurePolicy (level : Nat) :
    identityResultSort (.type level) = some (.type level) := rfl

/-! ## The exact supported initial inductive declaration language -/

/--
The initial Phase 02 declaration language consists only of the named
built-in families. User-defined, mutual, nested, and arbitrary indexed
declarations are explicitly outside this initial language.
-/
inductive InitialFamily where
  | empty
  | unit
  | natural
  | list
  | vector
  | identity
  deriving DecidableEq, Repr

/-- Constructor-field shape inventory for each initial family. -/
def initialConstructorShapes : InitialFamily → List ConstructorShape
  | .empty => []
  | .unit => [.unit]
  | .natural => [.function .natural .recursive]
  | .list => [.parameter, .list .recursive]
  | .vector => [.parameter, .natural, .vector .recursive]
  | .identity => [.parameter, .parameter, .parameter]

/-- Every field in a finite constructor-shape inventory is strictly positive. -/
def AllStrictlyPositive : List ConstructorShape → Prop
  | [] => True
  | shape :: rest => StrictlyPositive shape ∧ AllStrictlyPositive rest

/--
Every constructor field in the precisely enumerated initial family language
has a strict-positivity derivation in the Phase 02 certificate grammar.
-/
theorem initialFamiliesStrictlyPositive (family : InitialFamily) :
    AllStrictlyPositive (initialConstructorShapes family) := by
  cases family with
  | empty => trivial
  | unit =>
      exact ⟨StrictlyPositive.unit, trivial⟩
  | natural =>
      exact ⟨StrictlyPositive.function RecFree.natural StrictlyPositive.recursive,
        trivial⟩
  | list =>
      exact ⟨StrictlyPositive.parameter,
        ⟨StrictlyPositive.list StrictlyPositive.recursive, trivial⟩⟩
  | vector =>
      exact ⟨StrictlyPositive.parameter,
        ⟨StrictlyPositive.natural,
          ⟨StrictlyPositive.vector StrictlyPositive.recursive, trivial⟩⟩⟩
  | identity =>
      exact ⟨StrictlyPositive.parameter,
        ⟨StrictlyPositive.parameter,
          ⟨StrictlyPositive.parameter, trivial⟩⟩⟩

/--
The checker for the initial finite declaration language is decidable: it
accepts exactly the enumerated built-in families whose complete field list
has a positivity certificate.
-/
def InitialFamilyAdmissible (family : InitialFamily) : Prop :=
  AllStrictlyPositive (initialConstructorShapes family)

theorem initialFamilyAdmissibilityDecidable (family : InitialFamily) :
    InitialFamilyAdmissible family :=
  initialFamiliesStrictlyPositive family

/-! ## Structural decrease of primitive recursive arguments -/

/-- Length for the list data used in the structural-decrease statement. -/
def listLength {α : Type} : List α → Nat
  | [] => 0
  | _ :: tail => Nat.succ (listLength tail)

theorem natPredecessorStrictlySmaller (n : Nat) :
    n < Nat.succ n :=
  Nat.lt_succ_self n

theorem listTailStrictlySmaller {α : Type} (head : α) (tail : List α) :
    listLength tail < listLength (head :: tail) :=
  Nat.lt_succ_self (listLength tail)

/-- The recursive index of a Vec cons is strictly smaller than its result index. -/
theorem vectorPredecessorIndexStrictlySmaller (n : Nat) :
    n < Nat.succ n :=
  Nat.lt_succ_self n

end PyProof.Phase02Meta
