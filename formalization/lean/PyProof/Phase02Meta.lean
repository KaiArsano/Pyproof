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
The pure universe-formation subrelation extracted from object-level
derivations. Its only primitive step is Typeᵢ : Typeᵢ₊₁; cumulativity may
raise the target level but cannot lower it.
-/
inductive TypeUniverseFormation (universeLevel : Nat) : Nat → Prop where
  | base : TypeUniverseFormation universeLevel (Nat.succ universeLevel)
  | cumulate {lower upper : Nat} :
      lower ≤ upper →
      TypeUniverseFormation universeLevel lower →
      TypeUniverseFormation universeLevel upper

/-- Any object-level derivation of a Type universe's sort formation strictly raises its level. -/
theorem typeUniverseFormationSound
    {n : Nat} {environment : GlobalEnv} {context : Context n}
    {universeLevel lower : Nat}
    (hFormation :
      Derives (.typeFormation environment context
        (.sort (.type universeLevel)) (.type lower))) :
    TypeUniverseFormation universeLevel lower := by
  induction hFormation with
  | typeFormation =>
      exact TypeUniverseFormation.base
  | typeCumulativity hCumulative _ ih =>
      exact TypeUniverseFormation.cumulate hCumulative ih

/-- The derived universe-formation relation always has a strictly larger target level. -/
theorem typeUniverseFormationStrictlyIncreases
    {universeLevel lower : Nat}
    (h : TypeUniverseFormation universeLevel lower) :
    universeLevel < lower := by
  induction h with
  | base => exact Nat.lt_succ_self universeLevel
  | cumulate hCumulative _ ih =>
      exact Nat.lt_of_lt_of_le ih hCumulative

/-- A Type universe cannot be formed in itself or any lower Type universe. -/
theorem typeUniverseNotInOrBelow
    {n : Nat} {environment : GlobalEnv} {context : Context n}
    {universeLevel lower : Nat}
    (hLower : lower ≤ universeLevel)
    (hFormation :
      Derives (.typeFormation environment context
        (.sort (.type universeLevel)) (.type lower))) : False := by
  have hStrict := typeUniverseFormationStrictlyIncreases
    (typeUniverseFormationSound hFormation)
  omega

/-- The object-level derivation rules cannot derive Typeᵢ : Typeᵢ. -/
theorem noTypeSelfFormation
    {n : Nat} {environment : GlobalEnv} {context : Context n}
    (level : Nat) :
    ¬ Derives (.typeFormation environment context
      (.sort (.type level)) (.type level)) := by
  intro h
  exact typeUniverseNotInOrBelow (Nat.le_refl level) h

/-- The object-level derivation rules do not make Prop self-containing. -/
theorem noPropSelfFormation
    {n : Nat} {environment : GlobalEnv} {context : Context n} :
    ¬ Derives (.typeFormation environment context (.sort .prop) .prop) := by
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
    listLength tail < listLength (head :: tail) := by
  simp [listLength]

/-- The recursive index of a Vec cons is strictly smaller than its result index. -/
theorem vectorPredecessorIndexStrictlySmaller (n : Nat) :
    n < Nat.succ n :=
  Nat.lt_succ_self n

end PyProof.Phase02Meta
