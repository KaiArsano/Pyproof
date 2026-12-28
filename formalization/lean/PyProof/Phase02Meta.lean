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
  | .unit => []
  | .natural => [.recursive]
  | .list => [.parameter, .list .recursive]
  | .vector => [.parameter, .vector .recursive]
  | .identity => [.parameter]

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
  | unit => trivial
  | natural =>
      exact ⟨StrictlyPositive.recursive, trivial⟩
  | list =>
      exact ⟨StrictlyPositive.parameter,
        ⟨StrictlyPositive.list StrictlyPositive.recursive, trivial⟩⟩
  | vector =>
      exact ⟨StrictlyPositive.parameter,
        ⟨StrictlyPositive.vector StrictlyPositive.recursive, trivial⟩⟩
  | identity =>
      exact ⟨StrictlyPositive.parameter, trivial⟩

/--
The finite initial-family certificate theorem. This verifies the enumerated
constructor-field shapes; it is not an executable decision procedure or a
general user-defined declaration checker.
-/
def InitialFamilyAdmissible (family : InitialFamily) : Prop :=
  AllStrictlyPositive (initialConstructorShapes family)

theorem initialFamilyAdmissible (family : InitialFamily) :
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


/-! ## Object-level inversion for the universe formation relation -/

/--
If a sort expression is well formed by the object-level Derives relation,
its source and target sorts are related by the selected SortFormation rule.
Ordinary type cumulativity cannot be used to bypass the sort relation.
-/
theorem derivesSortFormation
    {n : Nat} {environment : GlobalEnv} {context : Context n}
    {source target : UniverseSort}
    (h : Derives
      (.typeFormation environment context (.sort source) target)) :
    SortFormation source target := by
  cases h with
  | sortFormation _ hSort => exact hSort
  | typeCumulativity notType notProp _ _ =>
      cases source with
      | prop => exact False.elim (notProp rfl)
      | type level => exact False.elim (notType level rfl)

/-- The object-level calculus cannot form Type_i in itself. -/
theorem derivesNoTypeSelfFormation
    {n : Nat} {environment : GlobalEnv} {context : Context n}
    (level : Nat)
    (h : Derives (.typeFormation environment context
      (.sort (.type level)) (.type level))) :
    False :=
  Nat.lt_irrefl level
    (sortFormationStrictGrowth (derivesSortFormation h))

/-- The object-level calculus cannot form Prop in Prop. -/
theorem derivesNoPropSelfFormation
    {n : Nat} {environment : GlobalEnv} {context : Context n}
    (h : Derives (.typeFormation environment context
      (.sort .prop) .prop)) :
    False := by
  have hSort := derivesSortFormation h
  cases hSort

/-- Prop has exactly one formation target in the proposed hierarchy. -/
theorem derivesPropFormationTarget
    {n : Nat} {environment : GlobalEnv} {context : Context n}
    {target : UniverseSort}
    (h : Derives (.typeFormation environment context
      (.sort .prop) target)) :
    target = .type 0 := by
  have hSort := derivesSortFormation h
  cases hSort
  rfl

/-- A Type universe may only be formed in a strictly higher Type universe. -/
theorem derivesTypeFormationTarget
    {n : Nat} {environment : GlobalEnv} {context : Context n}
    {level target : Nat}
    (h : Derives (.typeFormation environment context
      (.sort (.type level)) (.type target))) :
    level < target :=
  sortFormationStrictGrowth (derivesSortFormation h)

/-! ## Decision procedures for the restricted positivity grammar -/

/-- Recursion-free constructor shapes, checked structurally. -/
def recFreeShapeCheck : ConstructorShape → Bool
  | .parameter => true
  | .recursive => false
  | .unit => true
  | .empty => true
  | .boolean => true
  | .natural => true
  | .product left right => recFreeShapeCheck left && recFreeShapeCheck right
  | .sum left right => recFreeShapeCheck left && recFreeShapeCheck right
  | .function domain codomain =>
      recFreeShapeCheck domain && recFreeShapeCheck codomain
  | .list element => recFreeShapeCheck element
  | .vector element => recFreeShapeCheck element

/-- Strict positivity, checked structurally with contravariant domains excluded. -/
def positiveShapeCheck : ConstructorShape → Bool
  | .parameter => true
  | .recursive => true
  | .unit => true
  | .empty => true
  | .boolean => true
  | .natural => true
  | .product left right => positiveShapeCheck left && positiveShapeCheck right
  | .sum left right => positiveShapeCheck left && positiveShapeCheck right
  | .function domain codomain =>
      recFreeShapeCheck domain && positiveShapeCheck codomain
  | .list element => positiveShapeCheck element
  | .vector element => positiveShapeCheck element

/-! ## Explicit initial-family declarations and telescope admissibility -/

/--
Index expressions admitted in initial-family constructor result indices and
recursive occurrences. The field constructor refers only to an earlier
constructor field; index refers to a constructor-local index binder.
-/
inductive IndexTerm where
  | parameter (index : Nat)
  | localIndex (index : Nat)
  | field (index : Nat)
  | zero
  | successor (predecessor : IndexTerm)
  deriving DecidableEq, Repr

/-- A constructor index expression is scoped over its declared telescope. -/
def IndexTerm.isScoped (parameterCount indexBinderCount priorFieldCount : Nat) :
    IndexTerm → Bool
  | .parameter index => decide (index < parameterCount)
  | .localIndex index => decide (index < indexBinderCount)
  | .field index => decide (index < priorFieldCount)
  | .zero => true
  | .successor predecessor =>
      predecessor.isScoped parameterCount indexBinderCount priorFieldCount

/--
The supported constructor-field grammar. Recursive family occurrences carry
their explicit parameter and index arguments. Function domains are checked
by the strict-positivity algorithm below.
-/
inductive FieldType where
  | parameter (index : Nat)
  | natural
  | recursive (parameters : List Nat) (indices : List IndexTerm)
  | product (left right : FieldType)
  | sum (left right : FieldType)
  | function (domain codomain : FieldType)
  | list (element : FieldType)
  | vector (element : FieldType)
  deriving DecidableEq, Repr

/-- Erase telescope annotations while retaining the recursive-position tree. -/
def FieldType.toConstructorShape : FieldType → ConstructorShape
  | .parameter _ => .parameter
  | .natural => .natural
  | .recursive _ _ => .recursive
  | .product left right =>
      .product left.toConstructorShape right.toConstructorShape
  | .sum left right =>
      .sum left.toConstructorShape right.toConstructorShape
  | .function domain codomain =>
      .function domain.toConstructorShape codomain.toConstructorShape
  | .list element => .list element.toConstructorShape
  | .vector element => .vector element.toConstructorShape

/-- Count recursive family occurrences, including nested positive fields. -/
def FieldType.recursiveCount : FieldType → Nat
  | .parameter _ => 0
  | .natural => 0
  | .recursive _ _ => 1
  | .product left right =>
      left.recursiveCount + right.recursiveCount
  | .sum left right =>
      left.recursiveCount + right.recursiveCount
  | .function domain codomain =>
      domain.recursiveCount + codomain.recursiveCount
  | .list element => element.recursiveCount
  | .vector element => element.recursiveCount

/--
Check a field type's parameter and recursive-family applications. Every
recursive occurrence must use the complete uniform parameter telescope and
exactly the declared number of indices. Its index expressions may mention
only declared parameters, constructor indices, and earlier fields.
-/
def FieldType.isScoped
    (parameterCount indexCount priorFieldCount : Nat) : FieldType → Bool
  | .parameter index => decide (index < parameterCount)
  | .natural => true
  | .recursive parameters indices =>
      decide (parameters = List.range parameterCount) &&
      decide (indices.length = indexCount) &&
      indices.all
        (fun index =>
          index.isScoped parameterCount indexCount priorFieldCount)
  | .product left right =>
      left.isScoped parameterCount indexCount priorFieldCount &&
      right.isScoped parameterCount indexCount priorFieldCount
  | .sum left right =>
      left.isScoped parameterCount indexCount priorFieldCount &&
      right.isScoped parameterCount indexCount priorFieldCount
  | .function domain codomain =>
      domain.isScoped parameterCount indexCount priorFieldCount &&
      codomain.isScoped parameterCount indexCount priorFieldCount
  | .list element =>
      element.isScoped parameterCount indexCount priorFieldCount
  | .vector element =>
      element.isScoped parameterCount indexCount priorFieldCount

/-- Fields are checked left-to-right, so later fields cannot occur in earlier types. -/
def fieldsAreScoped (parameterCount indexCount : Nat) :
    Nat → List FieldType → Bool
  | _, [] => true
  | priorCount, field :: rest =>
      field.isScoped parameterCount indexCount priorCount &&
      fieldsAreScoped parameterCount indexCount (priorCount + 1) rest

/-- A generic constructor signature in the restricted Phase 02 declaration language. -/
structure ConstructorDeclaration where
  name : Name
  indexBinderCount : Nat
  fields : List FieldType
  resultIndices : List IndexTerm
  branchBinderCount : Nat
  deriving DecidableEq, Repr

/-- Compute the result-index scoping condition for a constructor. -/
def ConstructorDeclaration.resultIndicesAreScoped
    (parameterCount indexCount : Nat)
    (constructor : ConstructorDeclaration) : Bool :=
  decide (constructor.resultIndices.length = indexCount) &&
  constructor.resultIndices.all
    (fun index =>
      index.isScoped parameterCount constructor.indexBinderCount
        constructor.fields.length)

/--
A constructor contributes one branch binder for each constructor-local
index, field, and recursive induction hypothesis. This is the supported
recursor discipline for the initial strictly-positive family grammar.
-/
def ConstructorDeclaration.expectedBranchBinderCount
    (constructor : ConstructorDeclaration) : Nat :=
  constructor.indexBinderCount +
    constructor.fields.length +
    constructor.fields.foldl
      (fun count field => count + field.recursiveCount) 0

/-- Strict-positivity and telescope-scope checks for one constructor. -/
def ConstructorDeclaration.isAdmissible
    (parameterCount indexCount : Nat)
    (constructor : ConstructorDeclaration) : Bool :=
  decide (constructor.indexBinderCount ≤ indexCount) &&
  decide (constructor.resultIndices.length = indexCount) &&
  fieldsAreScoped parameterCount constructor.indexBinderCount 0 constructor.fields &&
  ConstructorDeclaration.resultIndicesAreScoped parameterCount indexCount constructor &&
  constructor.fields.all
    (fun field => positiveShapeCheck field.toConstructorShape) &&
  decide (constructor.branchBinderCount =
    constructor.expectedBranchBinderCount)

/-- A family declaration in the restricted Phase 02 constructor language. -/
structure InductiveDeclaration where
  parameterCount : Nat
  indexCount : Nat
  constructors : List ConstructorDeclaration
  deriving DecidableEq, Repr

/--
The executable admission predicate checks parameter uniformity, constructor
field scoping, result-index arity/scoping, positivity, and generated branch
binder arity. Empty constructor lists are permitted for Type-valued Empty.
-/
def InductiveDeclaration.isAdmissible
    (declaration : InductiveDeclaration) : Bool :=
  declaration.constructors.all
    (ConstructorDeclaration.isAdmissible
      declaration.parameterCount declaration.indexCount)

/-- A derived profile for the motive and constructor branches of a recursor. -/
structure EliminatorProfile where
  motiveBinderCount : Nat
  branchBinderCounts : List Nat
  deriving DecidableEq, Repr

/-- The generic dependent motive binds all indices followed by the scrutinee. -/
def InductiveDeclaration.eliminatorProfile
    (declaration : InductiveDeclaration) : EliminatorProfile :=
  { motiveBinderCount :=
      if declaration.constructors.isEmpty then 0
      else declaration.indexCount + 1
    , branchBinderCounts :=
      declaration.constructors.map ConstructorDeclaration.branchBinderCount }

/-- The profile agrees with every constructor telescope and recursive field. -/
def InductiveDeclaration.profileIsAdmissible
    (declaration : InductiveDeclaration)
    (profile : EliminatorProfile) : Bool :=
  profile.branchBinderCounts =
      declaration.constructors.map
        ConstructorDeclaration.expectedBranchBinderCount &&
  profile.branchBinderCounts =
      declaration.constructors.map
        ConstructorDeclaration.branchBinderCount &&
  profile.motiveBinderCount =
    (if declaration.constructors.isEmpty then 0
     else declaration.indexCount + 1)

/-! ## Exact signatures of the supported initial families -/

def mkConstructor (name : Name) (indexBinderCount : Nat)
    (fields : List FieldType) (resultIndices : List IndexTerm)
    (branchBinderCount : Nat) : ConstructorDeclaration :=
  { name, indexBinderCount, fields, resultIndices, branchBinderCount }

def initialDeclaration : InitialFamily → InductiveDeclaration
  | .empty =>
      { parameterCount := 0, indexCount := 0, constructors := [] }
  | .unit =>
      { parameterCount := 0, indexCount := 0
        constructors := [mkConstructor "unit" 0 [] [] 0] }
  | .natural =>
      { parameterCount := 0, indexCount := 0
        constructors :=
          [ mkConstructor "zero" 0 [] [] 0
          , mkConstructor "successor" 0 [.recursive [] []] [] 2 ] }
  | .list =>
      { parameterCount := 1, indexCount := 0
        constructors :=
          [ mkConstructor "nil" 0 [] [] 0
          , mkConstructor "cons" 0
              [.parameter 0, .recursive [0] []] [] 3 ] }
  | .vector =>
      { parameterCount := 1, indexCount := 1
        constructors :=
          [ mkConstructor "nil" 0 [] [.zero] 0
          , mkConstructor "cons" 1
              [.parameter 0, .recursive [0] [.localIndex 0]]
              [.successor (.localIndex 0)] 4 ] }
  | .identity =>
      { parameterCount := 1, indexCount := 2
        constructors :=
          [ mkConstructor "refl" 0 [.parameter 0]
              [.field 0, .field 0] 1 ] }

/-- Every initial declaration passes the generic telescope/positivity checker. -/
theorem initialDeclarationsAdmissible (family : InitialFamily) :
    (initialDeclaration family).isAdmissible = true := by
  cases family <;> decide

/-- The generated motive/branch binder profile is admissible for every initial family. -/
theorem initialEliminatorProfilesAdmissible (family : InitialFamily) :
    (initialDeclaration family).profileIsAdmissible
      (initialDeclaration family).eliminatorProfile = true := by
  cases family <;> decide

/-- The initial declarations and their generated eliminator profiles pass together. -/
theorem initialFamilyDeclarationAndEliminatorAdmissible
    (family : InitialFamily) :
    (initialDeclaration family).isAdmissible = true ∧
    (initialDeclaration family).profileIsAdmissible
      (initialDeclaration family).eliminatorProfile = true :=
  ⟨initialDeclarationsAdmissible family,
    initialEliminatorProfilesAdmissible family⟩

/-! ## Soundness of the structural positivity decision procedure -/

/-- The recursive-free decision procedure is sound for RecFree. -/
theorem recFreeShapeCheckSound {shape : ConstructorShape}
    (h : recFreeShapeCheck shape = true) : RecFree shape := by
  induction shape with
  | parameter => exact RecFree.parameter
  | recursive => simp [recFreeShapeCheck] at h
  | unit => exact RecFree.unit
  | empty => exact RecFree.empty
  | boolean => exact RecFree.boolean
  | natural => exact RecFree.natural
  | product left right ihLeft ihRight =>
      simp [recFreeShapeCheck] at h
      exact RecFree.product (ihLeft h.1) (ihRight h.2)
  | sum left right ihLeft ihRight =>
      simp [recFreeShapeCheck] at h
      exact RecFree.sum (ihLeft h.1) (ihRight h.2)
  | function domain codomain ihDomain ihCodomain =>
      simp [recFreeShapeCheck] at h
      exact RecFree.function (ihDomain h.1) (ihCodomain h.2)
  | list element ih =>
      simp [recFreeShapeCheck] at h
      exact RecFree.list (ih h)
  | vector element ih =>
      simp [recFreeShapeCheck] at h
      exact RecFree.vector (ih h)

/-- The strict-positivity decision procedure is sound for StrictlyPositive. -/
theorem positiveShapeCheckSound {shape : ConstructorShape}
    (h : positiveShapeCheck shape = true) : StrictlyPositive shape := by
  induction shape with
  | parameter => exact StrictlyPositive.parameter
  | recursive => exact StrictlyPositive.recursive
  | unit => exact StrictlyPositive.unit
  | empty => exact StrictlyPositive.empty
  | boolean => exact StrictlyPositive.boolean
  | natural => exact StrictlyPositive.natural
  | product left right ihLeft ihRight =>
      simp [positiveShapeCheck] at h
      exact StrictlyPositive.product (ihLeft h.1) (ihRight h.2)
  | sum left right ihLeft ihRight =>
      simp [positiveShapeCheck] at h
      exact StrictlyPositive.sum (ihLeft h.1) (ihRight h.2)
  | function domain codomain ihDomain ihCodomain =>
      simp [positiveShapeCheck] at h
      exact StrictlyPositive.function
        (recFreeShapeCheckSound h.1) (ihCodomain h.2)
  | list element ih =>
      simp [positiveShapeCheck] at h
      exact StrictlyPositive.list (ih h)
  | vector element ih =>
      simp [positiveShapeCheck] at h
      exact StrictlyPositive.vector (ih h)


end PyProof.Phase02Meta
