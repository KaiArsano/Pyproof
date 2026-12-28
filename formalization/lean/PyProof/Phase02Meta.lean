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

/-- Types admitted for indices of the supported initial families. -/
inductive IndexType where
  | natural
  | parameter (typeParameter : Nat)
  deriving DecidableEq, Repr

/--
Index expressions admitted in initial-family constructor result indices and
recursive occurrences. Local indices are constructor-local binders; fields
refer only to earlier fields in the constructor telescope.
-/
inductive IndexTerm where
  | localIndex (index : Nat)
  | field (index : Nat)
  | zero
  | successor (predecessor : IndexTerm)
  deriving DecidableEq, Repr

/--
The supported constructor-field grammar. Recursive family occurrences carry
their explicit uniform parameters and typed index arguments.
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

/-- Proof-relevant well-formedness of an index type. -/
inductive WellFormedIndexType (parameterCount : Nat) : IndexType → Prop where
  | natural : WellFormedIndexType parameterCount .natural
  | parameter {index : Nat} :
      index < parameterCount →
      WellFormedIndexType parameterCount (.parameter index)

/-- The executable index-type check. -/
def IndexType.isWellFormed (parameterCount : Nat) : IndexType → Bool
  | .natural => true
  | .parameter index => decide (index < parameterCount)

/-- The executable index-type check is sound. -/
theorem IndexType.isWellFormedSound
    (parameterCount : Nat) (indexType : IndexType)
    (h : indexType.isWellFormed parameterCount = true) :
    WellFormedIndexType parameterCount indexType := by
  cases indexType with
  | natural => exact .natural
  | parameter index =>
      simp only [IndexType.isWellFormed, decide_eq_true_eq] at h
      exact .parameter h

/-- Values of parameter and natural fields may be used as family indices. -/
def FieldType.indexValueType : FieldType → Option IndexType
  | .parameter index => some (.parameter index)
  | .natural => some .natural
  | .recursive _ _ => none
  | .product _ _ => none
  | .sum _ _ => none
  | .function _ _ => none
  | .list _ => none
  | .vector _ => none

/--
Infer the index type of a supported constructor index expression. Successor
and zero are natural; local-index and earlier-field references inherit the
type declared for their binder or field.
-/
def IndexTerm.inferType
    (localIndexTypes : List IndexType) (priorFields : List FieldType) :
    IndexTerm → Option IndexType
  | .localIndex index => localIndexTypes[index]?
  | .field index =>
      (priorFields[index]?).bind FieldType.indexValueType
  | .zero => some .natural
  | .successor predecessor =>
      if predecessor.inferType localIndexTypes priorFields = some .natural
      then some .natural
      else none

/-- All constructor index expressions have exactly their declared index types. -/
def indexTermsHaveTypes (localIndexTypes : List IndexType)
    (priorFields : List FieldType) :
    List IndexType → List IndexTerm → Bool
  | [], [] => true
  | expected :: expectedRest, index :: indexRest =>
      decide (index.inferType localIndexTypes priorFields = some expected) &&
      indexTermsHaveTypes localIndexTypes priorFields expectedRest indexRest
  | _, _ => false

/-- A proof-relevant account of the type check for a list of index arguments. -/
inductive TypedIndexArguments (localIndexTypes : List IndexType)
    (priorFields : List FieldType) : List IndexType → List IndexTerm → Prop where
  | nil : TypedIndexArguments localIndexTypes priorFields [] []
  | cons {expected : IndexType} {expectedRest : List IndexType}
      {index : IndexTerm} {indexRest : List IndexTerm} :
      index.inferType localIndexTypes priorFields = some expected →
      TypedIndexArguments localIndexTypes priorFields expectedRest indexRest →
      TypedIndexArguments localIndexTypes priorFields
        (expected :: expectedRest) (index :: indexRest)

/-- The executable index-argument checker is sound. -/
theorem indexTermsHaveTypesSound
    (localIndexTypes : List IndexType) (priorFields : List FieldType)
    (expectedTypes : List IndexType) (indices : List IndexTerm)
    (h : indexTermsHaveTypes localIndexTypes priorFields expectedTypes indices = true) :
    TypedIndexArguments localIndexTypes priorFields expectedTypes indices := by
  induction expectedTypes generalizing indices with
  | nil =>
      cases indices with
      | nil => exact .nil
      | cons index rest => simp [indexTermsHaveTypes] at h
  | cons expected expectedRest ih =>
      cases indices with
      | nil => simp [indexTermsHaveTypes] at h
      | cons index indexRest =>
          simp only [indexTermsHaveTypes, Bool.and_eq_true,
            decide_eq_true_eq] at h
          exact .cons h.1 (ih indexRest h.2)

/-- The executable index-argument checker is complete for TypedIndexArguments. -/
theorem indexTermsHaveTypesComplete
    (localIndexTypes : List IndexType) (priorFields : List FieldType)
    (expectedTypes : List IndexType) (indices : List IndexTerm)
    (h : TypedIndexArguments localIndexTypes priorFields expectedTypes indices) :
    indexTermsHaveTypes localIndexTypes priorFields expectedTypes indices = true := by
  induction h with
  | nil => rfl
  | cons hHead hTail ih =>
      simp [indexTermsHaveTypes, hHead, ih]

/--
Check field parameter and recursive-family applications. Every recursive
occurrence must use the complete uniform parameter telescope and exactly the
declared index arguments with their declared types.
-/
def FieldType.isAdmissible
    (parameterCount : Nat) (familyIndexTypes localIndexTypes : List IndexType)
    (priorFields : List FieldType) : FieldType → Bool
  | .parameter index => decide (index < parameterCount)
  | .natural => true
  | .recursive parameters indices =>
      decide (parameters = List.range parameterCount) &&
      indexTermsHaveTypes localIndexTypes priorFields familyIndexTypes indices
  | .product left right =>
      left.isAdmissible parameterCount familyIndexTypes localIndexTypes priorFields &&
      right.isAdmissible parameterCount familyIndexTypes localIndexTypes priorFields
  | .sum left right =>
      left.isAdmissible parameterCount familyIndexTypes localIndexTypes priorFields &&
      right.isAdmissible parameterCount familyIndexTypes localIndexTypes priorFields
  | .function domain codomain =>
      domain.isAdmissible parameterCount familyIndexTypes localIndexTypes priorFields &&
      codomain.isAdmissible parameterCount familyIndexTypes localIndexTypes priorFields
  | .list element =>
      element.isAdmissible parameterCount familyIndexTypes localIndexTypes priorFields
  | .vector element =>
      element.isAdmissible parameterCount familyIndexTypes localIndexTypes priorFields


/-- Proof-relevant field admissibility for the declared initial-family language. -/
inductive AdmissibleField (parameterCount : Nat)
    (familyIndexTypes localIndexTypes : List IndexType)
    (priorFields : List FieldType) : FieldType → Prop where
  | parameter {index : Nat} :
      index < parameterCount →
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields (.parameter index)
  | natural :
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields .natural
  | recursive {parameters : List Nat} {indices : List IndexTerm} :
      parameters = List.range parameterCount →
      TypedIndexArguments localIndexTypes priorFields familyIndexTypes indices →
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields (.recursive parameters indices)
  | product {left right : FieldType} :
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields left →
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields right →
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields (.product left right)
  | sum {left right : FieldType} :
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields left →
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields right →
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields (.sum left right)
  | function {domain codomain : FieldType} :
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields domain →
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields codomain →
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields (.function domain codomain)
  | list {element : FieldType} :
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields element →
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields (.list element)
  | vector {element : FieldType} :
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields element →
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields (.vector element)

/-- Soundness of FieldType.isAdmissible for every recursive field shape. -/
theorem fieldTypeIsAdmissibleSound
    (parameterCount : Nat) (familyIndexTypes localIndexTypes : List IndexType)
    (priorFields : List FieldType) (field : FieldType)
    (h : field.isAdmissible parameterCount familyIndexTypes
      localIndexTypes priorFields = true) :
    AdmissibleField parameterCount familyIndexTypes localIndexTypes
      priorFields field := by
  induction field with
  | parameter index =>
      simp only [FieldType.isAdmissible, decide_eq_true_eq] at h
      exact .parameter h
  | natural =>
      exact .natural
  | recursive parameters indices =>
      simp only [FieldType.isAdmissible, Bool.and_eq_true,
        decide_eq_true_eq] at h
      exact .recursive h.1
        (indexTermsHaveTypesSound localIndexTypes priorFields
          familyIndexTypes indices h.2)
  | product left right ihLeft ihRight =>
      simp only [FieldType.isAdmissible, Bool.and_eq_true] at h
      exact .product (ihLeft h.1) (ihRight h.2)
  | sum left right ihLeft ihRight =>
      simp only [FieldType.isAdmissible, Bool.and_eq_true] at h
      exact .sum (ihLeft h.1) (ihRight h.2)
  | function domain codomain ihDomain ihCodomain =>
      simp only [FieldType.isAdmissible, Bool.and_eq_true] at h
      exact .function (ihDomain h.1) (ihCodomain h.2)
  | list element ih =>
      exact .list (ih h)
  | vector element ih =>
      exact .vector (ih h)

/-- A left-to-right proof telescope, where each field sees only earlier fields. -/
inductive AdmissibleFieldTelescope (parameterCount : Nat)
    (familyIndexTypes localIndexTypes : List IndexType) :
    List FieldType → List FieldType → Prop where
  | nil (priorFields : List FieldType) :
      AdmissibleFieldTelescope parameterCount familyIndexTypes localIndexTypes
        [] priorFields
  | cons {field : FieldType} {rest priorFields : List FieldType} :
      AdmissibleField parameterCount familyIndexTypes localIndexTypes
        priorFields field →
      AdmissibleFieldTelescope parameterCount familyIndexTypes localIndexTypes
        rest (priorFields ++ [field]) →
      AdmissibleFieldTelescope parameterCount familyIndexTypes localIndexTypes
        (field :: rest) priorFields

/-- Fields are checked left-to-right, so later fields cannot occur in earlier types. -/
def fieldsAreAdmissible
    (parameterCount : Nat) (familyIndexTypes localIndexTypes : List IndexType) :
    List FieldType → List FieldType → Bool
  | [], _ => true
  | field :: rest, priorFields =>
      field.isAdmissible parameterCount familyIndexTypes
        localIndexTypes priorFields &&
      fieldsAreAdmissible parameterCount familyIndexTypes localIndexTypes
        rest (priorFields ++ [field])

/-- The executable field-telescope checker is sound. -/
theorem fieldsAreAdmissibleSound
    (parameterCount : Nat) (familyIndexTypes localIndexTypes : List IndexType)
    (fields priorFields : List FieldType)
    (h : fieldsAreAdmissible parameterCount familyIndexTypes
      localIndexTypes fields priorFields = true) :
    AdmissibleFieldTelescope parameterCount familyIndexTypes localIndexTypes
      fields priorFields := by
  induction fields generalizing priorFields with
  | nil => exact .nil priorFields
  | cons field rest ih =>
      simp only [fieldsAreAdmissible, Bool.and_eq_true] at h
      exact .cons
        (fieldTypeIsAdmissibleSound parameterCount familyIndexTypes
          localIndexTypes priorFields field h.1)
        (ih (priorFields ++ [field]) h.2)

/-- A generic constructor signature in the restricted Phase 02 declaration language. -/
structure ConstructorDeclaration where
  name : Name
  localIndexTypes : List IndexType
  fields : List FieldType
  resultIndices : List IndexTerm
  branchBinderCount : Nat
  deriving DecidableEq, Repr

/-- Construct one constructor signature in the restricted initial-family language. -/
def mkConstructor (name : Name) (localIndexTypes : List IndexType)
    (fields : List FieldType) (resultIndices : List IndexTerm)
    (branchBinderCount : Nat) : ConstructorDeclaration :=
  { name, localIndexTypes, fields, resultIndices, branchBinderCount }

/--
The exact constructor telescopes admitted for the six initial built-in families.
The family tag is not merely descriptive: it fixes these constructor signatures.
-/
def initialConstructorDeclarations : InitialFamily → List ConstructorDeclaration
  | .empty => []
  | .unit => [mkConstructor "unit" [] [] [] 0]
  | .natural =>
      [ mkConstructor "zero" [] [] [] 0
      , mkConstructor "successor" [] [.recursive [] []] [] 2 ]
  | .list =>
      [ mkConstructor "nil" [] [] [] 0
      , mkConstructor "cons" [] [.parameter 0, .recursive [0] []] [] 3 ]
  | .vector =>
      [ mkConstructor "nil" [] [] [.zero] 0
      , mkConstructor "cons" [.natural]
          [.parameter 0, .recursive [0] [.localIndex 0]]
          [.successor (.localIndex 0)] 4 ]
  | .identity =>
      [ mkConstructor "refl" [] [.parameter 0]
          [.field 0, .field 0] 1 ]

/-- A constructor contributes each index, field, and recursive IH binder to its branch. -/
def ConstructorDeclaration.expectedBranchBinderCount
    (constructor : ConstructorDeclaration) : Nat :=
  constructor.localIndexTypes.length +
    constructor.fields.length +
    constructor.fields.foldl
      (fun count field => count + field.recursiveCount) 0

/-- Type checking of the constructor result indices. -/
def ConstructorDeclaration.resultIndicesAreWellTyped
    (familyIndexTypes : List IndexType)
    (constructor : ConstructorDeclaration) : Bool :=
  indexTermsHaveTypes constructor.localIndexTypes
    constructor.fields familyIndexTypes constructor.resultIndices

/-- Full constructor checks: binder types, fields, recursive indices, results, positivity and recursor arity. -/
def ConstructorDeclaration.isAdmissible
    (parameterCount : Nat) (familyIndexTypes : List IndexType)
    (constructor : ConstructorDeclaration) : Bool :=
  constructor.localIndexTypes.all (IndexType.isWellFormed parameterCount) &&
  (fieldsAreAdmissible parameterCount familyIndexTypes
    constructor.localIndexTypes constructor.fields [] &&
   (constructor.resultIndicesAreWellTyped familyIndexTypes &&
    (constructor.fields.all
      (fun field => positiveShapeCheck field.toConstructorShape) &&
     decide (constructor.branchBinderCount =
       constructor.expectedBranchBinderCount))))

/-- A family declaration in the restricted Phase 02 constructor language. -/
structure InductiveDeclaration where
  family : InitialFamily
  parameterCount : Nat
  parameterLevels : List Nat
  resultLevel : Nat
  indexTypes : List IndexType
  constructors : List ConstructorDeclaration
  deriving DecidableEq, Repr

/-- The parameter telescope has the declared arity and universe bounds. -/
def InductiveDeclaration.parameterLevelsAreAdmissible
    (declaration : InductiveDeclaration) : Bool :=
  decide (declaration.parameterLevels.length = declaration.parameterCount) &&
  declaration.parameterLevels.all
    (fun level => decide (level ≤ declaration.resultLevel))

/--
The family tag fixes the parameter and index telescope for the six built-in
initial families. This intentionally does not claim a user-extensible family
declaration language.
-/
def InductiveDeclaration.familySignatureIsAdmissible
    (declaration : InductiveDeclaration) : Bool :=
  ((match declaration.family with
    | .empty | .unit | .natural =>
        decide (declaration.parameterCount = 0) &&
        decide (declaration.indexTypes = [])
    | .list =>
        decide (declaration.parameterCount = 1) &&
        decide (declaration.indexTypes = [])
    | .vector =>
        decide (declaration.parameterCount = 1) &&
        decide (declaration.indexTypes = [.natural])
    | .identity =>
        decide (declaration.parameterCount = 1) &&
        decide (declaration.indexTypes = [.parameter 0, .parameter 0])) &&
   (match declaration.family with
    | .empty | .unit | .natural =>
        decide (declaration.parameterLevels = []) &&
        decide (declaration.resultLevel = 0)
    | .list | .vector | .identity =>
        decide (declaration.parameterLevels = [declaration.resultLevel]))) &&
  decide (declaration.constructors =
    initialConstructorDeclarations declaration.family)

/-- The family-signature check implies the exact canonical constructor list. -/
theorem InductiveDeclaration.familySignatureCanonicalConstructors
    (declaration : InductiveDeclaration)
    (h : declaration.familySignatureIsAdmissible = true) :
    declaration.constructors =
      initialConstructorDeclarations declaration.family := by
  unfold InductiveDeclaration.familySignatureIsAdmissible at h
  have hParts := (Bool.and_eq_true).mp h
  exact of_decide_eq_true hParts.2

/--
The executable admission predicate checks parameter arity/universe levels,
typed recursive-family applications, constructor field scope, result-index
typing, strict positivity, unique constructor names, family identity, the empty-family
policy, and generated branch-binder arity. The constructor list is empty if and
only if the declaration is tagged as the Type-valued Empty family.
-/
def InductiveDeclaration.isAdmissible
    (declaration : InductiveDeclaration) : Bool :=
  declaration.parameterLevelsAreAdmissible &&
  declaration.familySignatureIsAdmissible &&
  declaration.indexTypes.all (IndexType.isWellFormed declaration.parameterCount) &&
  decide ((declaration.family = .empty) = declaration.constructors.isEmpty) &&
  decide ((declaration.constructors.map ConstructorDeclaration.name).Nodup) &&
  (declaration.constructors.all
    (ConstructorDeclaration.isAdmissible
      declaration.parameterCount declaration.indexTypes))

/-- A generic list lemma extracting each successful Boolean check. -/
theorem listAllTrueForall {α : Type} (predicate : α → Bool)
    (values : List α) (h : values.all predicate = true) :
    ∀ value, value ∈ values → predicate value = true := by
  induction values with
  | nil =>
      intro value hmem
      cases hmem
  | cons head tail ih =>
      simp only [List.all_cons, Bool.and_eq_true] at h
      intro value hmem
      simp only [List.mem_cons] at hmem
      rcases hmem with hEq | hTail
      · cases hEq
        exact h.1
      · exact ih h.2 value hTail

/-- Soundness of the family parameter arity and universe-level checker. -/
theorem InductiveDeclaration.parameterLevelsAreAdmissibleSound
    (declaration : InductiveDeclaration)
    (h : declaration.parameterLevelsAreAdmissible = true) :
    declaration.parameterLevels.length = declaration.parameterCount ∧
    (∀ level, level ∈ declaration.parameterLevels →
      level ≤ declaration.resultLevel) := by
  unfold InductiveDeclaration.parameterLevelsAreAdmissible at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  refine ⟨h.1, ?_⟩
  intro level hmem
  exact of_decide_eq_true
    (listAllTrueForall
      (fun value => decide (value ≤ declaration.resultLevel))
      declaration.parameterLevels h.2 level hmem)

/-- Soundness of declaration admission for every constructor in a family. -/
theorem inductiveDeclarationIsAdmissibleSound
    (declaration : InductiveDeclaration)
    (h : declaration.isAdmissible = true) :
    (declaration.parameterLevels.length = declaration.parameterCount ∧
      (∀ level, level ∈ declaration.parameterLevels →
        level ≤ declaration.resultLevel)) ∧
    declaration.familySignatureIsAdmissible = true ∧
    (∀ index, index ∈ declaration.indexTypes →
      WellFormedIndexType declaration.parameterCount index) ∧
    ((declaration.family = .empty) = declaration.constructors.isEmpty) ∧
    (declaration.constructors.map ConstructorDeclaration.name).Nodup ∧
    (∀ constructor, constructor ∈ declaration.constructors →
      constructor.isAdmissible declaration.parameterCount
        declaration.indexTypes = true) := by
  unfold InductiveDeclaration.isAdmissible at h
  simp only [Bool.and_eq_true] at h
  rcases h with ⟨hBeforeConstructors, hConstructors⟩
  rcases hBeforeConstructors with ⟨hBeforeNames, hNames⟩
  rcases hBeforeNames with ⟨hBeforeEmpty, hEmptyPolicy⟩
  rcases hBeforeEmpty with ⟨hBeforeIndices, hIndexTypes⟩
  rcases hBeforeIndices with ⟨hParameterLevels, hFamilySignature⟩
  refine ⟨InductiveDeclaration.parameterLevelsAreAdmissibleSound
      declaration hParameterLevels, hFamilySignature, ?_, ?_, of_decide_eq_true hNames, ?_⟩
  · intro index hmem
    exact IndexType.isWellFormedSound declaration.parameterCount index
      (listAllTrueForall
        (IndexType.isWellFormed declaration.parameterCount)
        declaration.indexTypes hIndexTypes index hmem)
  · exact of_decide_eq_true hEmptyPolicy
  · exact listAllTrueForall
      (ConstructorDeclaration.isAdmissible
        declaration.parameterCount declaration.indexTypes)
      declaration.constructors hConstructors

/-- A derived profile for the motive and constructor branches of a recursor. -/
structure EliminatorProfile where
  motiveBinderCount : Nat
  branchBinderCounts : List Nat
  deriving DecidableEq, Repr

/-- The generic dependent motive binds all indices followed by the scrutinee. -/
def InductiveDeclaration.eliminatorProfile
    (declaration : InductiveDeclaration) : EliminatorProfile :=
  { motiveBinderCount := declaration.indexTypes.length + 1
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
  profile.motiveBinderCount = declaration.indexTypes.length + 1

/-- The recursor-profile checker enforces motive and every branch binder arity. -/
theorem eliminatorProfileIsAdmissibleSound
    (declaration : InductiveDeclaration) (profile : EliminatorProfile)
    (h : declaration.profileIsAdmissible profile = true) :
    profile.branchBinderCounts =
        declaration.constructors.map
          ConstructorDeclaration.expectedBranchBinderCount ∧
    profile.branchBinderCounts =
        declaration.constructors.map
          ConstructorDeclaration.branchBinderCount ∧
    profile.motiveBinderCount = declaration.indexTypes.length + 1 := by
  unfold InductiveDeclaration.profileIsAdmissible at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  rcases h with ⟨⟨hBranches, hArity⟩, hMotive⟩
  exact ⟨hBranches, hArity, hMotive⟩

/-! ## Exact signatures of the supported initial families -/

def mkConstructor (name : Name) (localIndexTypes : List IndexType)
    (fields : List FieldType) (resultIndices : List IndexTerm)
    (branchBinderCount : Nat) : ConstructorDeclaration :=
  { name, localIndexTypes, fields, resultIndices, branchBinderCount }

def initialDeclaration : InitialFamily → InductiveDeclaration
  | .empty =>
      { family := .empty, parameterCount := 0, parameterLevels := [], resultLevel := 0
        indexTypes := [], constructors := [] }
  | .unit =>
      { family := .unit, parameterCount := 0, parameterLevels := [], resultLevel := 0
        indexTypes := []
        constructors := [mkConstructor "unit" [] [] [] 0] }
  | .natural =>
      { family := .natural, parameterCount := 0, parameterLevels := [], resultLevel := 0
        indexTypes := []
        constructors :=
          [ mkConstructor "zero" [] [] [] 0
          , mkConstructor "successor" [] [.recursive [] []] [] 2 ] }
  | .list =>
      { family := .list, parameterCount := 1, parameterLevels := [0], resultLevel := 0
        indexTypes := []
        constructors :=
          [ mkConstructor "nil" [] [] [] 0
          , mkConstructor "cons" []
              [.parameter 0, .recursive [0] []] [] 3 ] }
  | .vector =>
      { family := .vector, parameterCount := 1, parameterLevels := [0], resultLevel := 0
        indexTypes := [.natural]
        constructors :=
          [ mkConstructor "nil" [] [] [.zero] 0
          , mkConstructor "cons" [.natural]
              [.parameter 0, .recursive [0] [.localIndex 0]]
              [.successor (.localIndex 0)] 4 ] }
  | .identity =>
      { family := .identity, parameterCount := 1, parameterLevels := [0], resultLevel := 0
        indexTypes := [.parameter 0, .parameter 0]
        constructors :=
          [ mkConstructor "refl" [] [.parameter 0]
              [.field 0, .field 0] 1 ] }

/--
Universe-polymorphic initial declarations. List, Vec, and the Type-valued
identity family carry their element/carrier parameter at the requested Type
level and return a family in that same Type level. Empty, Unit and Nat retain
their fixed Type₀ declarations.
-/
def initialDeclarationAtLevel (level : Nat) : InitialFamily → InductiveDeclaration
  | .empty => initialDeclaration .empty
  | .unit => initialDeclaration .unit
  | .natural => initialDeclaration .natural
  | .list =>
      { family := .list, parameterCount := 1, parameterLevels := [level], resultLevel := level
        indexTypes := []
        constructors :=
          [ mkConstructor "nil" [] [] [] 0
          , mkConstructor "cons" []
              [.parameter 0, .recursive [0] []] [] 3 ] }
  | .vector =>
      { family := .vector, parameterCount := 1, parameterLevels := [level], resultLevel := level
        indexTypes := [.natural]
        constructors :=
          [ mkConstructor "nil" [] [] [.zero] 0
          , mkConstructor "cons" [.natural]
              [.parameter 0, .recursive [0] [.localIndex 0]]
              [.successor (.localIndex 0)] 4 ] }
  | .identity =>
      { family := .identity, parameterCount := 1, parameterLevels := [level], resultLevel := level
        indexTypes := [.parameter 0, .parameter 0]
        constructors :=
          [ mkConstructor "refl" [] [.parameter 0]
              [.field 0, .field 0] 1 ] }

/-- The executable natural-number comparison accepts reflexive universe bounds. -/
theorem natUniverseLevelBoundReflexive (level : Nat) :
    decide (level ≤ level) = true := by
  rw [decide_eq_true_eq]
  exact Nat.le_refl level

/-- The initial declarations are admissible at every supported Type level. -/
theorem levelPolymorphicInitialDeclarationsAdmissible
    (level : Nat) (family : InitialFamily) :
    (initialDeclarationAtLevel level family).isAdmissible = true := by
  cases family <;>
    simp [initialDeclarationAtLevel, initialDeclaration,
      InductiveDeclaration.isAdmissible,
      InductiveDeclaration.parameterLevelsAreAdmissible,
      InductiveDeclaration.familySignatureIsAdmissible,
      ConstructorDeclaration.isAdmissible, fieldsAreAdmissible,
      FieldType.isAdmissible, ConstructorDeclaration.resultIndicesAreWellTyped,
      indexTermsHaveTypes, FieldType.toConstructorShape, positiveShapeCheck] <;> decide

/-- Their generated binder-count profiles remain admissible at every level. -/
theorem levelPolymorphicInitialProfilesAdmissible
    (level : Nat) (family : InitialFamily) :
    (initialDeclarationAtLevel level family).profileIsAdmissible
      (initialDeclarationAtLevel level family).eliminatorProfile = true := by
  cases family <;>
    simp [initialDeclarationAtLevel, initialDeclaration,
      InductiveDeclaration.profileIsAdmissible,
      InductiveDeclaration.eliminatorProfile,
      ConstructorDeclaration.expectedBranchBinderCount] <;> decide

/-- Even a nullary family such as Empty has a motive binder for its scrutinee. -/
theorem initialMotiveBinderCounts (family : InitialFamily) :
    (initialDeclaration family).eliminatorProfile.motiveBinderCount =
      (initialDeclaration family).indexTypes.length + 1 := by
  cases family <;> rfl

/-- The Type-valued Empty recursor motive binds its scrutinee. -/
theorem emptyEliminatorMotiveHasScrutineeBinder :
    (initialDeclaration .empty).eliminatorProfile.motiveBinderCount = 1 := by
  rfl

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

/-! ## Negative regression cases for the restricted declaration checker -/

/-- An empty constructor list is rejected for every non-Empty family. -/
def invalidUnpermittedEmptyDeclaration : InductiveDeclaration :=
  { family := .unit, parameterCount := 0, parameterLevels := [], resultLevel := 0
    indexTypes := [], constructors := [] }

/-- The Type-valued Empty family itself may not have a constructor. -/
def invalidEmptyFamilyWithConstructor : InductiveDeclaration :=
  { family := .empty, parameterCount := 0, parameterLevels := [], resultLevel := 0
    indexTypes := [], constructors := [mkConstructor "impossible" [] [] [] 0] }

/-- Duplicate constructor names are rejected. -/
def invalidDuplicateConstructorNames : InductiveDeclaration :=
  { family := .unit, parameterCount := 0, parameterLevels := [], resultLevel := 0
    indexTypes := []
    constructors :=
      [ mkConstructor "duplicate" [] [] [] 0
      , mkConstructor "duplicate" [] [] [] 0 ] }

/-- Recursive occurrences may not change a uniform family parameter. -/
def invalidNonuniformRecursiveParameter : InductiveDeclaration :=
  { family := .list, parameterCount := 1, parameterLevels := [0], resultLevel := 0
    indexTypes := []
    constructors :=
      [ mkConstructor "bad" [] [.recursive [1] []] [] 1 ] }

/-- Recursive index arguments must have the declared index type. -/
def invalidRecursiveIndexType : InductiveDeclaration :=
  { family := .vector, parameterCount := 1, parameterLevels := [0], resultLevel := 0
    indexTypes := [.natural]
    constructors :=
      [ mkConstructor "bad" [.natural]
          [.parameter 0, .recursive [0] [.field 0]]
          [.zero] 3 ] }

/-- A recursive occurrence in a function domain is not strictly positive. -/
def invalidNegativeRecursiveField : InductiveDeclaration :=
  { family := .natural, parameterCount := 0, parameterLevels := [], resultLevel := 0
    indexTypes := []
    constructors :=
      [ mkConstructor "bad"
          [] [.function (.recursive [] []) .natural] [] 2 ] }

/-- A constructor branch may not declare an incorrect binder count. -/
def invalidBranchBinderCount : InductiveDeclaration :=
  { family := .unit, parameterCount := 0, parameterLevels := [], resultLevel := 0
    indexTypes := []
    constructors := [mkConstructor "unit" [] [] [] 1] }

/-- Parameter telescope length must equal the declared parameter arity. -/
def invalidParameterTelescopeArity : InductiveDeclaration :=
  { family := .list, parameterCount := 1, parameterLevels := [], resultLevel := 0
    indexTypes := [], constructors := [] }

/-- A parameter universe may not exceed its family result universe. -/
def invalidParameterUniverseBound : InductiveDeclaration :=
  { family := .list, parameterCount := 1, parameterLevels := [2], resultLevel := 1
    indexTypes := [], constructors := [mkConstructor "nil" [] [] [] 0] }

/-- A List family tag may not be given the Vec index telescope. -/
def invalidFamilyIndexSignature : InductiveDeclaration :=
  { family := .list, parameterCount := 1, parameterLevels := [0], resultLevel := 0
    indexTypes := [.natural]
    constructors := [mkConstructor "nil" [] [] [.zero] 0] }

/-- The Nat family tag cannot be used with a different constructor signature. -/
def invalidNaturalConstructorSignature : InductiveDeclaration :=
  { family := .natural, parameterCount := 0, parameterLevels := [], resultLevel := 0
    indexTypes := []
    constructors := [mkConstructor "only" [] [] [] 0] }

/-- A polymorphic List parameter must inhabit the same level as the family. -/
def invalidListParameterResultLevelMismatch : InductiveDeclaration :=
  { family := .list, parameterCount := 1, parameterLevels := [0], resultLevel := 1
    indexTypes := []
    constructors := initialConstructorDeclarations .list }

/-- Empty, Unit, and Nat are fixed at Type_0 in the initial language. -/
def invalidNaturalResultUniverse : InductiveDeclaration :=
  { family := .natural, parameterCount := 0, parameterLevels := [], resultLevel := 1
    indexTypes := []
    constructors := initialConstructorDeclarations .natural }

/-- The checker rejects every malformed declaration in the negative suite. -/
theorem restrictedDeclarationCheckerRejectsMalformedExamples :
    invalidUnpermittedEmptyDeclaration.isAdmissible = false ∧
    invalidEmptyFamilyWithConstructor.isAdmissible = false ∧
    invalidDuplicateConstructorNames.isAdmissible = false ∧
    invalidNonuniformRecursiveParameter.isAdmissible = false ∧
    invalidRecursiveIndexType.isAdmissible = false ∧
    invalidNegativeRecursiveField.isAdmissible = false ∧
    invalidBranchBinderCount.isAdmissible = false ∧
    invalidParameterTelescopeArity.isAdmissible = false ∧
    invalidParameterUniverseBound.isAdmissible = false ∧
    invalidFamilyIndexSignature.isAdmissible = false ∧
    invalidNaturalConstructorSignature.isAdmissible = false ∧
    invalidListParameterResultLevelMismatch.isAdmissible = false ∧
    invalidNaturalResultUniverse.isAdmissible = false := by
  decide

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


/--
Soundness of constructor admission: accepted declarations have well-formed
local-index types, a left-to-right admissible field telescope, correctly typed
result indices, positive constructor fields, and the stated branch arity.
-/
theorem constructorDeclarationIsAdmissibleSound
    (parameterCount : Nat) (familyIndexTypes : List IndexType)
    (constructor : ConstructorDeclaration)
    (h : constructor.isAdmissible parameterCount familyIndexTypes = true) :
    (∀ index, index ∈ constructor.localIndexTypes →
      IndexType.isWellFormed parameterCount index = true) ∧
    AdmissibleFieldTelescope parameterCount familyIndexTypes
      constructor.localIndexTypes constructor.fields [] ∧
    TypedIndexArguments constructor.localIndexTypes constructor.fields
      familyIndexTypes constructor.resultIndices ∧
    (∀ field, field ∈ constructor.fields →
      StrictlyPositive field.toConstructorShape) ∧
    constructor.branchBinderCount =
      constructor.expectedBranchBinderCount := by
  unfold ConstructorDeclaration.isAdmissible at h
  simp only [Bool.and_eq_true] at h
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · exact listAllTrueForall (IndexType.isWellFormed parameterCount)
      constructor.localIndexTypes h.1
  · exact fieldsAreAdmissibleSound parameterCount familyIndexTypes
      constructor.localIndexTypes constructor.fields [] h.2.1
  · exact indexTermsHaveTypesSound constructor.localIndexTypes
      constructor.fields familyIndexTypes constructor.resultIndices h.2.2.1
  · intro field hmem
    exact positiveShapeCheckSound
      (listAllTrueForall
        (fun item => positiveShapeCheck item.toConstructorShape)
        constructor.fields h.2.2.2.1 field hmem)
  · exact of_decide_eq_true h.2.2.2.2




/-- The substitution map sends the newest variable to the replacement. -/
theorem topSubstitutionNewest
    {n : Nat} (replacement : Expr n) :
    topSubstitution replacement (0 : Fin (n + 1)) = replacement := by
  have hZero : (0 : Fin (n + 1)) =
      ⟨0, Nat.zero_lt_succ n⟩ := by
    apply Fin.ext
    rfl
  rw [hZero]
  rfl

/-- The substitution map sends each older variable to its predecessor index. -/
theorem topSubstitutionOlder
    {n : Nat} (replacement : Expr n) (index : Fin n) :
    topSubstitution replacement (Fin.succ index) = .variable index := by
  cases index with
  | mk value isLt => rfl

/-- Substituting the newest variable returns the replacement term. -/
@[simp] theorem substituteTopNewestVariable
    {n : Nat} (replacement : Expr n) :
    substituteTop (.variable 0) replacement = replacement := by
  simp [substituteTop, topSubstitutionNewest, substituteExpr]

/-- Substituting for the newest variable leaves an older variable at its shifted-back index. -/
@[simp] theorem substituteTopOlderVariable
    {n : Nat} (replacement : Expr n) (index : Fin n) :
    substituteTop (.variable (Fin.succ index)) replacement =
      .variable index := by
  simp [substituteTop, topSubstitutionOlder, substituteExpr]

/-- The closed Nat type is invariant under substitution for a newest variable. -/
@[simp] theorem substituteTypeTopWeakenedNatural
    {n : Nat} (replacement : Expr n) :
    substituteTypeTop (weakenType .naturalType) replacement = .naturalType := by
  rfl

/-! ## Verified base cases for Phase 02 weakening and substitution -/

/--
M017 variable-rule case for arbitrary types. This isolates the variable
constructor of Derives: the weakening theorem for type formation is supplied
as an explicit premise, while the context and lookup are weakened here.
-/
theorem m017WeakeningVariableRule
    {n : Nat} {environment : GlobalEnv} {context : Context n}
    {index : Fin n} {type : TypeExpr n} {sort : UniverseSort}
    {hint : Name} {addedDomain : TypeExpr n} {addedSort : UniverseSort}
    (hContext : Derives (.contextWF environment context))
    (hAddedDomain : Derives
      (.typeFormation environment context addedDomain addedSort))
    (hLookup : ContextLookup context index type)
    (hWeakenedType : Derives
      (.typeFormation environment (Context.extend context hint addedDomain)
        (weakenType type) sort)) :
    Derives (.typing environment
      (Context.extend context hint addedDomain)
      (.variable (Fin.succ index)) (weakenType type)) := by
  exact Derives.variable (Derives.contextExtend hContext hAddedDomain)
    (ContextLookup.there hLookup) hWeakenedType

/-- Closed Nat is stable under weakening, giving a concrete M017 instance. -/
theorem m017WeakeningNaturalVariable
    {n : Nat} {environment : GlobalEnv} {context : Context n}
    {index : Fin n} {hint : Name} {addedDomain : TypeExpr n}
    {addedSort : UniverseSort}
    (hContext : Derives (.contextWF environment context))
    (hAddedDomain : Derives
      (.typeFormation environment context addedDomain addedSort))
    (hLookup : ContextLookup context index .naturalType) :
    Derives (.typing environment
      (Context.extend context hint addedDomain)
      (.variable (Fin.succ index)) .naturalType) := by
  have hExtendedContext : Derives
      (.contextWF environment (Context.extend context hint addedDomain)) :=
    Derives.contextExtend hContext hAddedDomain
  have hNaturalFormation : Derives
      (.typeFormation environment
        (Context.extend context hint addedDomain)
        (weakenType .naturalType) (.type 0)) := by
    simpa [weakenType, renameType] using
      (Derives.naturalFormation hExtendedContext)
  exact m017WeakeningVariableRule hContext hAddedDomain hLookup hNaturalFormation

/--
M018 newest-variable case for arbitrary types. Substitution preserves this
variable rule whenever the substituted type expression is definitionally the
original type after the replacement is applied.
-/
theorem m018SubstitutionNewestVariableRule
    {n : Nat} {environment : GlobalEnv} {context : Context n}
    {type : TypeExpr n} {replacement : Expr n}
    (hReplacement : Derives (.typing environment context replacement type))
    (hTypeSubstitution :
      substituteTypeTop (weakenType type) replacement = type) :
    Derives (.typing environment context
      (substituteTop (.variable 0) replacement)
      (substituteTypeTop (weakenType type) replacement)) := by
  rw [substituteTopNewestVariable, hTypeSubstitution]
  exact hReplacement

/--
M018 older-variable case for arbitrary types. The term is unaffected by
substitution; the type-side equality records that the older variable's type
does not depend on the removed newest variable.
-/
theorem m018SubstitutionOlderVariableRule
    {n : Nat} {environment : GlobalEnv} {context : Context n}
    {index : Fin n} {type : TypeExpr n} {sort : UniverseSort}
    {replacement : Expr n}
    (hContext : Derives (.contextWF environment context))
    (hLookup : ContextLookup context index type)
    (hTypeFormation : Derives
      (.typeFormation environment context type sort))
    (hTypeSubstitution :
      substituteTypeTop (weakenType type) replacement = type) :
    Derives (.typing environment context
      (substituteTop (.variable (Fin.succ index)) replacement)
      (substituteTypeTop (weakenType type) replacement)) := by
  rw [substituteTopOlderVariable, hTypeSubstitution]
  exact Derives.variable hContext hLookup hTypeFormation

/--
M018 newest-variable case for Nat: substituting a well-typed Nat term for
the newest Nat variable yields a derivable typing judgment.
-/
theorem m018SubstitutionNewestNaturalVariable
    {n : Nat} {environment : GlobalEnv} {context : Context n}
    {replacement : Expr n}
    (hReplacement : Derives
      (.typing environment context replacement .naturalType)) :
    Derives (.typing environment context
      (substituteTop (.variable 0) replacement)
      (substituteTypeTop (weakenType .naturalType) replacement)) := by
  simpa using hReplacement

/--
M018 older-variable case for Nat: substituting for the newest variable leaves
an older Nat variable typable at its shifted-back index.
-/
theorem m018SubstitutionOlderNaturalVariable
    {n : Nat} {environment : GlobalEnv} {context : Context n}
    {index : Fin n} {replacement : Expr n}
    (hContext : Derives (.contextWF environment context))
    (hLookup : ContextLookup context index .naturalType) :
    Derives (.typing environment context
      (substituteTop (.variable (Fin.succ index)) replacement) .naturalType) := by
  exact m018SubstitutionOlderVariableRule hContext hLookup
    (Derives.naturalFormation hContext)
    (substituteTypeTopWeakenedNatural replacement)


end PyProof.Phase02Meta
