import PyProof.CoreSyntax

/-!
# Phase 02: dependent-core universe, identity, and positivity reference model

This module formalizes the proposed universe-sort algebra, the host-level
computational shape of dependent products, dependent sums and identity, a
strict-positivity certificate language, and well-founded termination
certificates. It is a research artifact, not the PyProof product kernel.

Important boundary: Lean's own type theory checks the reference constructions.
The file does not claim that Lean's host universes prove consistency of the
object-level USDT calculus, nor does it implement the complete context-indexed
USDT typing derivation system. The human-readable Phase 02 specification
records the full candidate inference rules and the still-open metatheory.
-/

universe u v

namespace PyProof.DependentCore

open PyProof.CoreSyntax

/-! ## 1. Object-level universe policy -/

/-- The proposed formation rules for the two object-level sort families. -/
inductive SortFormation : UniverseSort → UniverseSort → Prop where
  | prop : SortFormation .prop (.type 0)
  | type (level : Nat) :
      SortFormation (.type level) (.type (Nat.succ level))
  | typeCumulative {lower upper : Nat} :
      lower < upper →
      SortFormation (.type lower) (.type upper)

/-- The rank used only in predicative Π-closure. Prop has rank zero. -/
def sortRank : UniverseSort → Nat
  | .prop => 0
  | .type level => level

/--
Proposed Π-closure. A proposition-valued codomain is impredicative:
the result remains Prop for any formed domain. A Type-valued codomain is
predicative and uses the maximum of the domain and codomain levels.
-/
def piResultSort : UniverseSort → UniverseSort → UniverseSort
  | _, .prop => .prop
  | domain, .type level => .type (max (sortRank domain) level)

/--
Proposed data-valued Σ-closure. Both the domain and codomain must be Type
sorts. There is deliberately no impredicative Σ rule into Prop.
-/
def sigmaResultSort : UniverseSort → UniverseSort → Option UniverseSort
  | .type left, .type right => some (.type (max left right))
  | _, _ => none

/-- The dependent identity family is restricted to Type-valued carriers. -/
def identityResultSort : UniverseSort → Option UniverseSort
  | .type level => some (.type level)
  | .prop => none

/--
Cumulativity is a subtyping-like sort relation, not definitional equality.
Prop is cumulative only to itself in this proposal; Type_i is cumulative
to Type_j when i ≤ j.
-/
def CumulativeSort : UniverseSort → UniverseSort → Prop
  | .prop, .prop => True
  | .type left, .type right => left ≤ right
  | _, _ => False

theorem propFormsAtTypeZero :
    SortFormation .prop (.type 0) :=
  SortFormation.prop

theorem typeFormsAtSuccessor (level : Nat) :
    SortFormation (.type level) (.type (Nat.succ level)) :=
  SortFormation.type level

theorem typeUniverseStrictlyIncreases (level : Nat) :
    level < Nat.succ level :=
  Nat.lt_succ_self level

theorem piIntoPropIsImpredicative (domain : UniverseSort) :
    piResultSort domain .prop = .prop := by
  cases domain <;> rfl

theorem piIntoTypeUsesMaximum (domain : UniverseSort) (level : Nat) :
    piResultSort domain (.type level) =
      .type (max (sortRank domain) level) := by
  cases domain <;> rfl

theorem sigmaTypeClosure (left right : Nat) :
    sigmaResultSort (.type left) (.type right) =
      some (.type (max left right)) := rfl

theorem sigmaDoesNotClosePropDomain (level : Nat) :
    sigmaResultSort .prop (.type level) = none := rfl

theorem sigmaDoesNotClosePropCodomain (level : Nat) :
    sigmaResultSort (.type level) .prop = none := rfl

theorem identityStaysInCarrierUniverse (level : Nat) :
    identityResultSort (.type level) = some (.type level) := rfl

theorem identityDoesNotUsePropCarrier :
    identityResultSort .prop = none := rfl

theorem typeCumulativity {left right : Nat} (h : left ≤ right) :
    CumulativeSort (.type left) (.type right) :=
  h

theorem typeCumulativityTransitive
    {first second third : Nat}
    (h₁ : first ≤ second) (h₂ : second ≤ third) :
    CumulativeSort (.type first) (.type third) :=
  Nat.le_trans h₁ h₂

theorem propDoesNotCumulativelyEnterType (level : Nat) :
    ¬ CumulativeSort .prop (.type level) := by
  simp [CumulativeSort]

/-! ## 2. Host-level Π, Σ, and identity computation examples -/

/-- A host-level dependent function, used as a reference for Π. -/
abbrev PiType (A : Type u) (B : A → Type v) : Type (max u v) :=
  (x : A) → B x

/-- A host-level dependent pair, used as a reference for Σ. -/
abbrev SigmaType (A : Type u) (B : A → Type v) : Type (max u v) :=
  Sigma B

theorem piBeta {A : Type u} {B : A → Type v}
    (f : PiType A B) (value : A) :
    (fun x => f x) value = f value := rfl

theorem sigmaFirstProjectionBeta
    {A : Type u} {B : A → Type v}
    (first : A) (second : B first) :
    (Sigma.mk first second).1 = first := rfl

theorem sigmaSecondProjectionBeta
    {A : Type u} {B : A → Type v}
    (first : A) (second : B first) :
    (Sigma.mk first second).2 = second := rfl

/--
A data-valued identity family. This is intentionally not Lean's propositional
equality: it models the object-level identity family as a Type-valued
inductive family when its carrier is Type-valued.
-/
inductive Identity {A : Type u} : A → A → Type u where
  | refl (value : A) : Identity value value

/-- Dependent transport along the reference identity family. -/
def identityTransport {A : Type u} (P : A → Type v)
    {left right : A} (proof : Identity left right) (value : P left) :
    P right := by
  cases proof
  exact value

/-- The J eliminator for the reference identity family. -/
def identityJ {A : Type u}
    (motive : (left right : A) → Identity left right → Sort v)
    (reflCase : ∀ value, motive value value (Identity.refl value)) :
    ∀ {left right} (proof : Identity left right),
      motive left right proof := by
  intro left right proof
  cases proof
  exact reflCase left

theorem identityTransportRefl {A : Type u} (P : A → Type v)
    (value : A) (proof : P value) :
    identityTransport P (Identity.refl value) proof = proof := rfl

theorem identityJBeta {A : Type u}
    (motive : (left right : A) → Identity left right → Sort v)
    (reflCase : ∀ value, motive value value (Identity.refl value))
    (value : A) :
    identityJ motive reflCase (Identity.refl value) = reflCase value := rfl

/-! ## 3. Indexed vectors and a syntax-directed positivity certificate -/

/-- The initial indexed vector family used by the Phase 01 syntax. -/
inductive Vec (A : Type u) : Nat → Type u where
  | nil : Vec A 0
  | cons : A → Vec A length → Vec A (Nat.succ length)

namespace Vec

def map (function : A → B) : {length : Nat} → Vec A length → Vec B length
  | _, .nil => .nil
  | _, .cons head tail => .cons (function head) (map function tail)

theorem mapIdentity {length : Nat} (value : Vec A length) :
    map (fun x => x) value = value := by
  induction value with
  | nil => rfl
  | cons head tail ih => simp [map, ih]

theorem mapComposition {length : Nat} (first : A → B) (second : B → C)
    (value : Vec A length) :
    map (fun x => second (first x)) value =
      map second (map first value) := by
  induction value with
  | nil => rfl
  | cons head tail ih => simp [map, ih]

end Vec

/-- Raw constructor-field shapes inspected by the positivity discipline. -/
inductive ConstructorShape where
  | parameter
  | recursive
  | unit
  | empty
  | boolean
  | natural
  | product (left right : ConstructorShape)
  | sum (left right : ConstructorShape)
  | function (domain codomain : ConstructorShape)
  | list (element : ConstructorShape)
  | vector (element : ConstructorShape)
  deriving DecidableEq, Repr

/-- A shape contains no occurrence of the family being defined. -/
inductive RecFree : ConstructorShape → Prop where
  | parameter : RecFree .parameter
  | unit : RecFree .unit
  | empty : RecFree .empty
  | boolean : RecFree .boolean
  | natural : RecFree .natural
  | product {left right : ConstructorShape} :
      RecFree left → RecFree right → RecFree (.product left right)
  | sum {left right : ConstructorShape} :
      RecFree left → RecFree right → RecFree (.sum left right)
  | function {domain codomain : ConstructorShape} :
      RecFree domain → RecFree codomain →
        RecFree (.function domain codomain)
  | list {element : ConstructorShape} :
      RecFree element → RecFree (.list element)
  | vector {element : ConstructorShape} :
      RecFree element → RecFree (.vector element)

/-- A witness that a recursive occurrence exists at the indicated shape. -/
inductive HasRecursiveOccurrence : ConstructorShape → Prop where
  | here : HasRecursiveOccurrence .recursive
  | productLeft {left right : ConstructorShape} :
      HasRecursiveOccurrence left →
        HasRecursiveOccurrence (.product left right)
  | productRight {left right : ConstructorShape} :
      HasRecursiveOccurrence right →
        HasRecursiveOccurrence (.product left right)
  | sumLeft {left right : ConstructorShape} :
      HasRecursiveOccurrence left →
        HasRecursiveOccurrence (.sum left right)
  | sumRight {left right : ConstructorShape} :
      HasRecursiveOccurrence right →
        HasRecursiveOccurrence (.sum left right)
  | functionDomain {domain codomain : ConstructorShape} :
      HasRecursiveOccurrence domain →
        HasRecursiveOccurrence (.function domain codomain)
  | functionCodomain {domain codomain : ConstructorShape} :
      HasRecursiveOccurrence codomain →
        HasRecursiveOccurrence (.function domain codomain)
  | listElement {element : ConstructorShape} :
      HasRecursiveOccurrence element →
        HasRecursiveOccurrence (.list element)
  | vectorElement {element : ConstructorShape} :
      HasRecursiveOccurrence element →
        HasRecursiveOccurrence (.vector element)

/--
Strict positivity for constructor fields. Products, sums, lists and vectors
preserve positive positions. In a function type, the domain must be
recursion-free and the codomain must itself be strictly positive.
-/
inductive StrictlyPositive : ConstructorShape → Prop where
  | recursive : StrictlyPositive .recursive
  | parameter : StrictlyPositive .parameter
  | unit : StrictlyPositive .unit
  | empty : StrictlyPositive .empty
  | boolean : StrictlyPositive .boolean
  | natural : StrictlyPositive .natural
  | product {left right : ConstructorShape} :
      StrictlyPositive left → StrictlyPositive right →
        StrictlyPositive (.product left right)
  | sum {left right : ConstructorShape} :
      StrictlyPositive left → StrictlyPositive right →
        StrictlyPositive (.sum left right)
  | function {domain codomain : ConstructorShape} :
      RecFree domain → StrictlyPositive codomain →
        StrictlyPositive (.function domain codomain)
  | list {element : ConstructorShape} :
      StrictlyPositive element → StrictlyPositive (.list element)
  | vector {element : ConstructorShape} :
      StrictlyPositive element → StrictlyPositive (.vector element)

theorem recursionFreeExcludesOccurrence
    {shape : ConstructorShape} (free : RecFree shape) :
    ¬ HasRecursiveOccurrence shape := by
  induction free with
  | parameter => intro occurrence; cases occurrence
  | unit => intro occurrence; cases occurrence
  | empty => intro occurrence; cases occurrence
  | boolean => intro occurrence; cases occurrence
  | natural => intro occurrence; cases occurrence
  | product _ _ ihLeft ihRight =>
      intro occurrence
      cases occurrence with
      | productLeft nested => exact ihLeft nested
      | productRight nested => exact ihRight nested
  | sum _ _ ihLeft ihRight =>
      intro occurrence
      cases occurrence with
      | sumLeft nested => exact ihLeft nested
      | sumRight nested => exact ihRight nested
  | function _ _ ihDomain ihCodomain =>
      intro occurrence
      cases occurrence with
      | functionDomain nested => exact ihDomain nested
      | functionCodomain nested => exact ihCodomain nested
  | list _ ih =>
      intro occurrence
      cases occurrence with
      | listElement nested => exact ih nested
  | vector _ ih =>
      intro occurrence
      cases occurrence with
      | vectorElement nested => exact ih nested

theorem strictlyPositiveFunctionDomainIsRecFree
    {domain codomain : ConstructorShape}
    (positive : StrictlyPositive (.function domain codomain)) :
    RecFree domain := by
  cases positive with
  | function domainFree _ => exact domainFree

theorem recursiveFunctionDomainIsRejected
    {domain codomain : ConstructorShape}
    (occurrence : HasRecursiveOccurrence domain) :
    ¬ StrictlyPositive (.function domain codomain) := by
  intro positive
  cases positive with
  | function domainFree _ =>
      exact recursionFreeExcludesOccurrence domainFree occurrence

/-! ## 4. Termination evidence for type-level recursive definitions -/

/--
A general recursive type-level definition is admissible only when its call
relation is accompanied by a well-foundedness proof. Structural recursors
supply the canonical subterm relation. This is a certificate type, not a
permission to add an unrestricted fixpoint to the object calculus.
-/
structure TerminationCertificate (Input : Type u) where
  decreases : Input → Input → Prop
  wellFounded : WellFounded decreases

/-- Extract the well-founded relation promised by a termination certificate. -/
theorem terminationCertificateIsWellFounded
    {Input : Type u} (certificate : TerminationCertificate Input) :
    WellFounded certificate.decreases :=
  certificate.wellFounded

/-! ## 5. Syntax-level weakening and substitution equations -/

theorem weakenVariable {n : Nat} (index : Fin n) :
    weakenExpr (Expr.variable index) =
      Expr.variable (Fin.succ index) := rfl

theorem substituteNewestVariable {n : Nat} (value : Expr n) :
    substituteTop (Expr.variable (0 : Fin (n + 1))) value = value := rfl

theorem substituteOlderVariable {n : Nat} (value : Expr n)
    (index : Fin n) :
    substituteTop (Expr.variable (Fin.succ index)) value =
      Expr.variable index := rfl

end PyProof.DependentCore
