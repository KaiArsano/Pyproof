import PyProof.CoreSyntax
import PyProof.DependentCore

/-!
# Phase 02 object-level derivation rules

This file turns the Phase 02 rule inventory into an inductive derivation
relation over the Phase 01 TypeExpr, Expr, Context, and global-lookup syntax.
The relation is separate from Lean's host-level Pi/Sigma examples in
DependentCore.

The relation covers incremental global-environment validation, local-context
formation rooted in validated environments, universe formation, cumulativity,
dependent products, dependent sums, identity/J, base types, and the initial
Empty/Unit/Nat/List/Vec constructors and eliminators. The computation
relation records beta, projection, J, iota, and Boolean steps.

This is the object-level rule system, not a claim that all of its metatheory
is complete. General derivation preservation (M017/M018/M002), universe
consistency/admissibility (M003/M021), and full user-defined inductive
admissibility (M004) remain separately audited obligations.
-/

namespace PyProof.Phase02Rules

open PyProof.CoreSyntax
open PyProof.DependentCore

inductive Judgment : Nat → Type where
  /-- A global environment is validated before it may support any context. -/
  | environmentWF (environment : GlobalEnv) : Judgment 0
  | contextWF {n : Nat} (environment : GlobalEnv) (context : Context n) :
      Judgment n
  | typeFormation {n : Nat} (environment : GlobalEnv) (context : Context n)
      (type : TypeExpr n) (sort : UniverseSort) : Judgment n
  | typing {n : Nat} (environment : GlobalEnv) (context : Context n)
      (term : Expr n) (type : TypeExpr n) : Judgment n
  | runtimeRefinement {n : Nat} (environment : GlobalEnv)
      (context : Context n) (subject : Expr n) (target : TypeExpr n)
      (descriptor : Expr n) : Judgment n
  | evidenceValidity {n : Nat} (environment : GlobalEnv)
      (context : Context n) (evidence subject : Expr n)
      (target : TypeExpr n) (descriptor : Expr n) : Judgment n
  | refinedTyping {n : Nat} (environment : GlobalEnv)
      (context : Context n) (subject : Expr n) (target : TypeExpr n)
      (evidence : Expr n) : Judgment n

/-- Instantiate a Sigma motive with the pair of two branch variables. -/
def sigmaMotiveAtPair {n : Nat} (motive : TypeExpr (n + 1))
    (first second : Expr (n + 2)) : TypeExpr (n + 2) :=
  substituteType
    (fun
      | ⟨0, _⟩ => Expr.pair first second
      | ⟨Nat.succ k, hk⟩ =>
          Expr.variable
            (Fin.succ (Fin.succ ⟨k, Nat.lt_of_succ_lt_succ hk⟩)))
    motive

/-- Derived dependent Sigma eliminator term, using the existing pair projections. -/
def sigmaEliminateTerm {n : Nat} (branch : Expr (n + 2))
    (pair : Expr n) : Expr n :=
  substituteTop
    (substituteTop branch (.secondProjection (weakenExpr pair)))
    (.firstProjection pair)

/-- Result motive of the derived dependent Sigma eliminator. -/
def sigmaEliminateType {n : Nat} (motive : TypeExpr (n + 1))
    (pair : Expr n) : TypeExpr n :=
  substituteTypeTop motive
    (.pair (.firstProjection pair) (.secondProjection pair))

/-- Instantiate a one-variable motive in the current context. -/
def motiveAt {n : Nat} (motive : TypeExpr (n + 1))
    (value : Expr n) : TypeExpr n :=
  substituteTypeTop motive value

/-- Instantiate a motive at the predecessor in a one-binder context. -/
def motiveAtPredecessor {n : Nat} (motive : TypeExpr (n + 1))
    (predecessor : Expr (n + 1)) : TypeExpr (n + 1) :=
  substituteType
    (fun
      | ⟨0, _⟩ => predecessor
      | ⟨Nat.succ k, hk⟩ =>
          Expr.variable (Fin.succ ⟨k, Nat.lt_of_succ_lt_succ hk⟩))
    motive

/-- Instantiate a one-variable motive while retaining two new context variables. -/
def motiveAtOlder {n : Nat} (motive : TypeExpr (n + 1))
    (value : Expr (n + 2)) : TypeExpr (n + 2) :=
  substituteType
    (fun
      | ⟨0, _⟩ => value
      | ⟨Nat.succ k, hk⟩ =>
          Expr.variable
            (Fin.succ (Fin.succ ⟨k, Nat.lt_of_succ_lt_succ hk⟩)))
    motive

/-- Instantiate a one-variable motive in a three-new-variable List branch. -/
def listMotiveAtCons {n : Nat} (motive : TypeExpr (n + 1))
    (value : Expr (n + 3)) : TypeExpr (n + 3) :=
  substituteType
    (fun
      | ⟨0, _⟩ => value
      | ⟨Nat.succ k, hk⟩ =>
          Expr.variable
            (Fin.succ (Fin.succ (Fin.succ ⟨k,
              Nat.lt_of_succ_lt_succ hk⟩))))
    motive

/-- Instantiate a two-variable vector motive in the original context. -/
def vectorMotiveAt {n : Nat} (motive : TypeExpr (n + 2))
    (length vector : Expr n) : TypeExpr n :=
  substituteType
    (fun
      | ⟨0, _⟩ => vector
      | ⟨1, _⟩ => length
      | ⟨Nat.succ (Nat.succ k), hk⟩ =>
          Expr.variable ⟨k,
            Nat.lt_of_succ_lt_succ
              (Nat.lt_of_succ_lt_succ hk)⟩)
    motive

/-- Instantiate a vector motive in the length/head/tail context. -/
def vectorMotiveAtTail {n : Nat} (motive : TypeExpr (n + 2))
    (length vector : Expr (n + 3)) : TypeExpr (n + 3) :=
  substituteType
    (fun
      | ⟨0, _⟩ => vector
      | ⟨1, _⟩ => length
      | ⟨Nat.succ (Nat.succ k), hk⟩ =>
          Expr.variable
            (Fin.succ (Fin.succ (Fin.succ ⟨k,
              Nat.lt_of_succ_lt_succ
                (Nat.lt_of_succ_lt_succ hk)⟩))))
    motive

/-- Instantiate a vector motive in the four-slot cons branch context. -/
def vectorMotiveAtCons {n : Nat} (motive : TypeExpr (n + 2))
    (length vector : Expr (n + 4)) : TypeExpr (n + 4) :=
  substituteType
    (fun
      | ⟨0, _⟩ => vector
      | ⟨1, _⟩ => length
      | ⟨Nat.succ (Nat.succ k), hk⟩ =>
          Expr.variable
            (Fin.succ (Fin.succ (Fin.succ (Fin.succ ⟨k,
              Nat.lt_of_succ_lt_succ
                (Nat.lt_of_succ_lt_succ hk)⟩)))))
    motive

/-- Instantiate the three-binder identity motive at the reflexivity branch. -/
def identityMotiveAtRefl {n : Nat} (motive : TypeExpr (n + 3)) :
    TypeExpr (n + 1) :=
  substituteType
    (fun
      | ⟨0, _⟩ => Expr.reflexivity (Expr.variable 0)
      | ⟨1, _⟩ => Expr.variable 0
      | ⟨2, _⟩ => Expr.variable 0
      | ⟨Nat.succ (Nat.succ (Nat.succ k)), hk⟩ =>
          Expr.variable (Fin.succ ⟨k,
            Nat.lt_of_succ_lt_succ
              (Nat.lt_of_succ_lt_succ
                (Nat.lt_of_succ_lt_succ hk))⟩))
    motive

/-- Instantiate the identity motive at endpoints and a proof. -/
def identityMotiveAt {n : Nat} (motive : TypeExpr (n + 3))
    (left right witness : Expr n) : TypeExpr n :=
  substituteType
    (fun
      | ⟨0, _⟩ => witness
      | ⟨1, _⟩ => right
      | ⟨2, _⟩ => left
      | ⟨Nat.succ (Nat.succ (Nat.succ k)), hk⟩ =>
          Expr.variable ⟨k,
            Nat.lt_of_succ_lt_succ
              (Nat.lt_of_succ_lt_succ
                (Nat.lt_of_succ_lt_succ hk))⟩)
    motive

/-- Instantiate a disjunction motive in the left-injection branch context. -/
def disjunctionLeftBranchMotive {n : Nat} (motive : TypeExpr (n + 1))
    (right : TypeExpr n) : TypeExpr (n + 1) :=
  motiveAt (weakenType motive)
    (Expr.disjunctionLeft (weakenType right) (Expr.variable 0))

/-- Instantiate a disjunction motive in the right-injection branch context. -/
def disjunctionRightBranchMotive {n : Nat} (motive : TypeExpr (n + 1))
    (left : TypeExpr n) : TypeExpr (n + 1) :=
  motiveAt (weakenType motive)
    (Expr.disjunctionRight (weakenType left) (Expr.variable 0))

/-- Context in which the J motive is checked: x, y, then p : Id x y. -/
def identityMotiveContext {n : Nat} (context : Context n)
    (carrier : TypeExpr n) : Context (n + 3) :=
  Context.extend
    (Context.extend
      (Context.extend context "left" carrier)
      "right" (weakenType carrier))
    "identity-proof"
    (TypeExpr.identity
      (weakenType (weakenType carrier))
      (Expr.variable 1) (Expr.variable 0))

/-- Context used by propositional equality elimination (left, right, proof). -/
def propositionalEqualityMotiveContext {n : Nat} (context : Context n)
    (carrier : TypeExpr n) : Context (n + 3) :=
  Context.extend
    (Context.extend
      (Context.extend context "equality-left" carrier)
      "equality-right" (weakenType carrier))
    "propositional-equality-proof"
    (TypeExpr.propositionalEquality
      (weakenType (weakenType carrier))
      (.variable 1) (.variable 0))

/-- Context for a Nat successor branch: predecessor, then induction hypothesis. -/
def natStepContext {n : Nat} (context : Context n)
    (motive : TypeExpr (n + 1)) : Context (n + 2) :=
  Context.extend
    (Context.extend context "predecessor" TypeExpr.naturalType)
    "induction-hypothesis"
    (motiveAtPredecessor motive (Expr.variable 0))

/-- Context for a List cons branch: head, tail, then induction hypothesis. -/
def listConsContext {n : Nat} (context : Context n)
    (element : TypeExpr n) (motive : TypeExpr (n + 1)) :
    Context (n + 3) :=
  Context.extend
    (Context.extend
      (Context.extend context "head" element)
      "tail" (TypeExpr.listType (weakenType element)))
    "induction-hypothesis"
    (motiveAtOlder motive (Expr.variable 0))

/-- Context for a Vec motive: length, then a vector of that length. -/
def vectorMotiveContext {n : Nat} (context : Context n)
    (element : TypeExpr n) : Context (n + 2) :=
  Context.extend
    (Context.extend context "length" TypeExpr.naturalType)
    "vector"
    (TypeExpr.vectorType (weakenType element) (Expr.variable 0))

/-- Context for a Vec cons branch: length, head, tail, induction hypothesis. -/
def vectorConsContext {n : Nat} (context : Context n)
    (element : TypeExpr n) (motive : TypeExpr (n + 2)) :
    Context (n + 4) :=
  Context.extend
    (Context.extend
      (Context.extend
        (Context.extend context "predecessor-length" TypeExpr.naturalType)
        "head" (weakenType element))
      "tail"
      (TypeExpr.vectorType
        (weakenType (weakenType element)) (Expr.variable 1)))
    "induction-hypothesis"
    (vectorMotiveAtTail motive (Expr.variable 2) (Expr.variable 0))

/--
Inductive Phase 02 derivation rules. Context formation, type formation, and
term typing are judgments in one relation, so their mutual dependencies are
explicit rather than supplied by uninterpreted fields of JudgmentFamily.
-/
inductive Derives : {n : Nat} → Judgment n → Prop where
  /- Global environments are built newest-first and each declaration is checked
     against the already-validated environment that precedes it. -/
  | environmentEmpty :
      Derives (.environmentWF ([] : GlobalEnv))
  | environmentTypeParameter {environment : GlobalEnv}
      {name : Name} {sort : UniverseSort} {sourceRef : String} {sortType : UniverseSort} :
      Derives (.environmentWF environment) →
      GlobalName.typeName name ∉ declaredGlobalNames environment →
      sourceRef.length > 0 →
      Derives (.typeFormation environment Context.empty (.sort sort) sortType) →
      Derives (.environmentWF
        (Declaration.typeParameter name sort sourceRef :: environment))
  | environmentTypeDefinition {environment : GlobalEnv}
      {name : Name} {sort : UniverseSort} {body : TypeExpr 0} :
      Derives (.environmentWF environment) →
      GlobalName.typeName name ∉ declaredGlobalNames environment →
      Derives (.typeFormation environment Context.empty body sort) →
      Derives (.environmentWF
        (Declaration.typeDefinition name sort body :: environment))
  | environmentTermParameter {environment : GlobalEnv}
      {name : Name} {type : TypeExpr 0} {sourceRef : String} {sort : UniverseSort} :
      Derives (.environmentWF environment) →
      GlobalName.termName name ∉ declaredGlobalNames environment →
      sourceRef.length > 0 →
      Derives (.typeFormation environment Context.empty type sort) →
      Derives (.environmentWF
        (Declaration.termParameter name type sourceRef :: environment))
  | environmentDefinition {environment : GlobalEnv}
      {name : Name} {type : TypeExpr 0} {value : Expr 0} {sort : UniverseSort} :
      Derives (.environmentWF environment) →
      GlobalName.termName name ∉ declaredGlobalNames environment →
      Derives (.typeFormation environment Context.empty type sort) →
      Derives (.typing environment Context.empty value type) →
      Derives (.environmentWF
        (Declaration.definition name type value :: environment))
  | environmentAssumption {environment : GlobalEnv}
      {name : Name} {type : TypeExpr 0} {assumptionId : String} {sort : UniverseSort} :
      Derives (.environmentWF environment) →
      GlobalName.termName name ∉ declaredGlobalNames environment →
      assumptionId.length > 0 →
      Derives (.typeFormation environment Context.empty type sort) →
      Derives (.environmentWF
        (Declaration.assumption name type assumptionId :: environment))
  | environmentTheorem {environment : GlobalEnv}
      {name : Name} {proposition : TypeExpr 0} {proof : Expr 0} :
      Derives (.environmentWF environment) →
      GlobalName.termName name ∉ declaredGlobalNames environment →
      Derives (.typeFormation environment Context.empty proposition .prop) →
      Derives (.typing environment Context.empty proof proposition) →
      Derives (.environmentWF
        (Declaration.theorem name proposition proof :: environment))

  | contextEmpty {environment : GlobalEnv} :
      Derives (.environmentWF environment) →
      Derives (.contextWF environment Context.empty)
  | contextExtend {n : Nat} {environment : GlobalEnv}
      {context : Context n} {hint : Name} {domain : TypeExpr n}
      {sort : UniverseSort} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context domain sort) →
      Derives (.contextWF environment (Context.extend context hint domain))

  -- Sort formation is a separate relation with explicit strict growth.
  | sortFormation {n : Nat} {environment : GlobalEnv} {context : Context n}
      {source target : UniverseSort} :
      Derives (.contextWF environment context) →
      SortFormation source target →
      Derives (.typeFormation environment context (.sort source) target)
  | emptyFormation {n : Nat} {environment : GlobalEnv} {context : Context n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context .emptyType (.type 0))
  | unitFormation {n : Nat} {environment : GlobalEnv} {context : Context n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context .unitType (.type 0))
  | boolFormation {n : Nat} {environment : GlobalEnv} {context : Context n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context .boolType (.type 0))
  | integerFormation {n : Nat} {environment : GlobalEnv} {context : Context n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context .integerType (.type 0))
  | naturalFormation {n : Nat} {environment : GlobalEnv} {context : Context n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context .naturalType (.type 0))
  | listFormation {n : Nat} {environment : GlobalEnv} {context : Context n}
      {element : TypeExpr n} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context element (.type level)) →
      Derives (.typeFormation environment context (.listType element)
        (.type level))
  | vectorFormation {n : Nat} {environment : GlobalEnv} {context : Context n}
      {element : TypeExpr n} {length : Expr n} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context element (.type level)) →
      Derives (.typing environment context length .naturalType) →
      Derives (.typeFormation environment context (.vectorType element length)
        (.type level))

  -- Dependent type formation.
  | piFormation {n : Nat} {environment : GlobalEnv} {context : Context n}
      {domain : TypeExpr n} {codomain : TypeExpr (n + 1)}
      {domainSort codomainSort : UniverseSort} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context domain domainSort) →
      Derives (.typeFormation environment
        (Context.extend context "pi-bound" domain) codomain codomainSort) →
      Derives (.typeFormation environment context (.pi domain codomain)
        (piResultSort domainSort codomainSort))
  | sigmaFormation {n : Nat} {environment : GlobalEnv} {context : Context n}
      {domain : TypeExpr n} {codomain : TypeExpr (n + 1)}
      {domainLevel codomainLevel : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context domain (.type domainLevel)) →
      Derives (.typeFormation environment
        (Context.extend context "sigma-bound" domain) codomain
        (.type codomainLevel)) →
      Derives (.typeFormation environment context (.sigma domain codomain)
        (.type (max domainLevel codomainLevel)))
  | identityFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} {carrier : TypeExpr n}
      {left right : Expr n} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context carrier (.type level)) →
      Derives (.typing environment context left carrier) →
      Derives (.typing environment context right carrier) →
      Derives (.typeFormation environment context
        (.identity carrier left right) (.type level))
  /-
  Ordinary type cumulativity is restricted to non-sort expressions. Sort
  cumulativity is handled by SortFormation so self-containing universes
  are excluded by construction.
  -/
  | typeCumulativity {n : Nat} {environment : GlobalEnv}
      {context : Context n} {type : TypeExpr n} {lower upper : Nat} :
      (∀ level, type ≠ .sort (.type level)) →
      type ≠ .sort .prop →
      lower ≤ upper →
      Derives (.typeFormation environment context type (.type lower)) →
      Derives (.typeFormation environment context type (.type upper))

  -- Namespace-aware global declarations from the Phase 01 environment.
  | globalType {n : Nat} {environment : GlobalEnv} {context : Context n}
      {name : Name} {sort : UniverseSort} :
      Derives (.contextWF environment context) →
      TypeNameLookup environment name sort →
      Derives (.typeFormation environment context (.global name) sort)
  | globalTerm {n : Nat} {environment : GlobalEnv} {context : Context n}
      {name : Name} {type : TypeExpr 0} {declaredIn : GlobalEnv}
      {sort : UniverseSort} :
      Derives (.contextWF environment context) →
      TermNameLookup environment name type declaredIn →
      Derives (.typeFormation environment context (weakenClosedType type) sort) →
      Derives (.typing environment context (.global name) (weakenClosedType type))

  -- Variables and dependent functions.
  | variable {n : Nat} {environment : GlobalEnv} {context : Context n}
      {index : Fin n} {type : TypeExpr n} {sort : UniverseSort} :
      Derives (.contextWF environment context) →
      ContextLookup context index type →
      Derives (.typeFormation environment context type sort) →
      Derives (.typing environment context (.variable index) type)
  | lambda {n : Nat} {environment : GlobalEnv} {context : Context n}
      {hint : Name} {domain : TypeExpr n} {codomain : TypeExpr (n + 1)}
      {body : Expr (n + 1)} {domainSort codomainSort : UniverseSort} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context domain domainSort) →
      Derives (.typeFormation environment
        (Context.extend context hint domain) codomain codomainSort) →
      Derives (.typing environment
        (Context.extend context hint domain) body codomain) →
      Derives (.typing environment context (.lambda hint domain body)
        (.pi domain codomain))
  | application {n : Nat} {environment : GlobalEnv} {context : Context n}
      {function argument : Expr n} {domain : TypeExpr n}
      {codomain : TypeExpr (n + 1)} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context function (.pi domain codomain)) →
      Derives (.typing environment context argument domain) →
      Derives (.typing environment context (.application function argument)
        (substituteTypeTop codomain argument))

  -- Dependent pairs and projections.
  | pair {n : Nat} {environment : GlobalEnv} {context : Context n}
      {domain : TypeExpr n} {codomain : TypeExpr (n + 1)}
      {first second : Expr n} {domainLevel codomainLevel : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context domain (.type domainLevel)) →
      Derives (.typeFormation environment
        (Context.extend context "sigma-bound" domain) codomain
        (.type codomainLevel)) →
      Derives (.typing environment context first domain) →
      Derives (.typing environment context second
        (substituteTypeTop codomain first)) →
      Derives (.typing environment context (.pair first second)
        (.sigma domain codomain))
  | firstProjection {n : Nat} {environment : GlobalEnv}
      {context : Context n} {pair : Expr n}
      {domain : TypeExpr n} {codomain : TypeExpr (n + 1)}
      {domainLevel codomainLevel : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context pair (.sigma domain codomain)) →
      Derives (.typing environment context (.firstProjection pair) domain)
  | secondProjection {n : Nat} {environment : GlobalEnv}
      {context : Context n} {pair : Expr n}
      {domain : TypeExpr n} {codomain : TypeExpr (n + 1)} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context pair (.sigma domain codomain)) →
      Derives (.typing environment context (.secondProjection pair)
        (substituteTypeTop codomain (.firstProjection pair)))
  /--
  Dependent Sigma elimination is derived from the existing pair/projection
  AST and capture-avoiding substitution. Its result motive is instantiated at
  the eta-expanded pair of projections; conversion to the motive at the
  scrutinee is a separate Sigma-eta equality.
  -/
  | sigmaElimination {n : Nat} {environment : GlobalEnv}
      {context : Context n} {domain : TypeExpr n}
      {codomain : TypeExpr (n + 1)} {motive : TypeExpr (n + 1)}
      {branch : Expr (n + 2)} {pair : Expr n}
      {domainLevel codomainLevel : Nat} {motiveSort : UniverseSort} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context domain (.type domainLevel)) →
      Derives (.typeFormation environment
        (Context.extend context "sigma-first" domain) codomain
        (.type codomainLevel)) →
      Derives (.typeFormation environment
        (Context.extend context "sigma-pair" (.sigma domain codomain))
        motive motiveSort) →
      Derives (.contextWF environment
        (Context.extend
          (Context.extend context "sigma-first" domain)
          "sigma-second" codomain)) →
      Derives (.typing environment
        (Context.extend
          (Context.extend context "sigma-first" domain)
          "sigma-second" codomain)
        branch (sigmaMotiveAtPair motive (Expr.variable 1) (Expr.variable 0))) →
      Derives (.typing environment context pair (.sigma domain codomain)) →
      Derives (.typing environment context (sigmaEliminateTerm branch pair)
        (sigmaEliminateType motive pair))

  -- Identity introduction and J elimination.
  | reflexivity {n : Nat} {environment : GlobalEnv} {context : Context n}
      {carrier : TypeExpr n} {value : Expr n} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context carrier (.type level)) →
      Derives (.typing environment context value carrier) →
      Derives (.typing environment context (.reflexivity value)
        (.identity carrier value value))
  | identityEliminator {n : Nat} {environment : GlobalEnv}
      {context : Context n} {carrier : TypeExpr n}
      {motive : TypeExpr (n + 3)} {base : Expr (n + 1)}
      {left right witness : Expr n} {level : Nat}
      {motiveSort : UniverseSort} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context carrier (.type level)) →
      Derives (.typeFormation environment
        (identityMotiveContext context carrier) motive motiveSort) →
      Derives (.typing environment
        (Context.extend context "left" carrier) base
        (identityMotiveAtRefl motive)) →
      Derives (.typing environment context left carrier) →
      Derives (.typing environment context right carrier) →
      Derives (.typing environment context witness (.identity carrier left right)) →
      Derives (.typing environment context
        (.identityElim motive base left right witness)
        (identityMotiveAt motive left right witness))

  -- Empty, Unit, and natural-number constructors/eliminators.
  | unitIntroduction {n : Nat} {environment : GlobalEnv} {context : Context n} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context .unitLiteral .unitType)
  | emptyElimination {n : Nat} {environment : GlobalEnv} {context : Context n}
      {target : TypeExpr n} {impossible : Expr n} {sort : UniverseSort} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context target sort) →
      Derives (.typing environment context impossible .emptyType) →
      Derives (.typing environment context (.emptyElim target impossible) target)
  | naturalZero {n : Nat} {environment : GlobalEnv} {context : Context n} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context .naturalZero .naturalType)
  | naturalSuccessor {n : Nat} {environment : GlobalEnv} {context : Context n}
      {predecessor : Expr n} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context predecessor .naturalType) →
      Derives (.typing environment context (.naturalSucc predecessor) .naturalType)
  | unitElimination {n : Nat} {environment : GlobalEnv} {context : Context n}
      {motive : TypeExpr (n + 1)} {unitCase value : Expr n}
      {motiveSort : UniverseSort} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment
        (Context.extend context "unit-value" .unitType) motive motiveSort) →
      Derives (.typing environment context unitCase (motiveAt motive .unitLiteral)) →
      Derives (.typing environment context value .unitType) →
      Derives (.typing environment context (.unitElim motive unitCase value)
        (motiveAt motive value))
  | naturalElimination {n : Nat} {environment : GlobalEnv}
      {context : Context n} {motive : TypeExpr (n + 1)}
      {zeroCase : Expr n} {successorCase : Expr (n + 2)}
      {value : Expr n} {motiveSort : UniverseSort} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment
        (Context.extend context "natural-value" .naturalType) motive motiveSort) →
      Derives (.typing environment context zeroCase (motiveAt motive .naturalZero)) →
      Derives (.contextWF environment (natStepContext context motive)) →
      Derives (.typing environment (natStepContext context motive) successorCase
        (motiveAtOlder motive (.naturalSucc (.variable 1)))) →
      Derives (.typing environment context value .naturalType) →
      Derives (.typing environment context
        (.naturalElim motive zeroCase successorCase value)
        (motiveAt motive value))

  -- List constructors and dependent induction.
  | listNil {n : Nat} {environment : GlobalEnv} {context : Context n}
      {element : TypeExpr n} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context element (.type level)) →
      Derives (.typing environment context (.listNil element) (.listType element))
  | listCons {n : Nat} {environment : GlobalEnv} {context : Context n}
      {element : TypeExpr n} {head tail : Expr n} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context element (.type level)) →
      Derives (.typing environment context head element) →
      Derives (.typing environment context tail (.listType element)) →
      Derives (.typing environment context (.listCons element head tail)
        (.listType element))
  | listElimination {n : Nat} {environment : GlobalEnv}
      {context : Context n} {element : TypeExpr n}
      {motive : TypeExpr (n + 1)} {nilCase : Expr n}
      {consCase : Expr (n + 3)} {value : Expr n}
      {level : Nat} {motiveSort : UniverseSort} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context element (.type level)) →
      Derives (.typeFormation environment
        (Context.extend context "list-value" (.listType element)) motive motiveSort) →
      Derives (.typing environment context nilCase (motiveAt motive (.listNil element))) →
      Derives (.contextWF environment (listConsContext context element motive)) →
      Derives (.typing environment (listConsContext context element motive) consCase
        (listMotiveAtCons motive
          (.listCons
            (weakenType (weakenType (weakenType element)))
            (.variable 2) (.variable 1)))) →
      Derives (.typing environment context value (.listType element)) →
      Derives (.typing environment context
        (.listElim element motive nilCase consCase value)
        (motiveAt motive value))

  -- Indexed vector constructors and dependent induction.
  | vectorNil {n : Nat} {environment : GlobalEnv} {context : Context n}
      {element : TypeExpr n} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context element (.type level)) →
      Derives (.typing environment context (.vectorNil element)
        (.vectorType element .naturalZero))
  | vectorCons {n : Nat} {environment : GlobalEnv} {context : Context n}
      {element : TypeExpr n} {head tail length : Expr n} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context element (.type level)) →
      Derives (.typing environment context head element) →
      Derives (.typing environment context tail (.vectorType element length)) →
      Derives (.typing environment context (.vectorCons element head tail)
        (.vectorType element (.naturalSucc length)))
  | vectorElimination {n : Nat} {environment : GlobalEnv}
      {context : Context n} {element : TypeExpr n}
      {motive : TypeExpr (n + 2)} {nilCase : Expr n}
      {consCase : Expr (n + 4)} {length : Expr n} {value : Expr n}
      {level : Nat} {motiveSort : UniverseSort} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context element (.type level)) →
      Derives (.typeFormation environment (vectorMotiveContext context element)
        motive motiveSort) →
      Derives (.typing environment context nilCase
        (vectorMotiveAt motive .naturalZero (.vectorNil element))) →
      Derives (.contextWF environment (vectorConsContext context element motive)) →
      Derives (.typing environment (vectorConsContext context element motive)
        consCase
        (vectorMotiveAtCons motive
          (.naturalSucc (.variable 3))
          (.vectorCons
            (weakenType (weakenType (weakenType (weakenType element))))
            (.variable 2) (.variable 1)))) →
      Derives (.typing environment context length .naturalType) →
      Derives (.typing environment context value (.vectorType element length)) →
      Derives (.typing environment context
        (.vectorElim element motive nilCase consCase value)
        (vectorMotiveAt motive length value))

  -- Boolean and integer primitives from the shared Phase 01 syntax.
  | trueIntroduction {n : Nat} {environment : GlobalEnv} {context : Context n} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context .trueLiteral .boolType)
  | falseIntroduction {n : Nat} {environment : GlobalEnv} {context : Context n} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context .falseLiteral .boolType)
  | integerIntroduction {n : Nat} {environment : GlobalEnv} {context : Context n}
      {value : Int} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context (.integerLiteral value) .integerType)
  | integerAddition {n : Nat} {environment : GlobalEnv} {context : Context n}
      {left right : Expr n} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context left .integerType) →
      Derives (.typing environment context right .integerType) →
      Derives (.typing environment context (.integerAddition left right) .integerType)
  /- Phase 03 — proposition formation and higher-order logic. -/

  -- Prop is a distinct sort. Boolean values remain data in Bool; they are not
  -- silently coerced into propositions or proof terms.
  | phase03TruthFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context .truth .prop)
  | phase03FalsityFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context .falsity .prop)
  | phase03ConjunctionFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context left .prop) →
      Derives (.typeFormation environment context right .prop) →
      Derives (.typeFormation environment context (.conjunction left right) .prop)
  | phase03DisjunctionFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context left .prop) →
      Derives (.typeFormation environment context right .prop) →
      Derives (.typeFormation environment context (.disjunction left right) .prop)
  | phase03ImplicationFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} {premise conclusion : TypeExpr n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context premise .prop) →
      Derives (.typeFormation environment context conclusion .prop) →
      Derives (.typeFormation environment context
        (.implication premise conclusion) .prop)
  | phase03EquivalenceFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context left .prop) →
      Derives (.typeFormation environment context right .prop) →
      Derives (.typeFormation environment context (.equivalence left right) .prop)
  | phase03UniversalFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} {domain : TypeExpr n}
      {body : TypeExpr (n + 1)} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context domain (.type level)) →
      Derives (.typeFormation environment
        (Context.extend context "forall-bound" domain) body .prop) →
      Derives (.typeFormation environment context (.universal domain body) .prop)
  | phase03ExistentialFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} {domain : TypeExpr n}
      {body : TypeExpr (n + 1)} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context domain (.type level)) →
      Derives (.typeFormation environment
        (Context.extend context "exists-bound" domain) body .prop) →
      Derives (.typeFormation environment context (.existential domain body) .prop)
  | phase03PropositionalEqualityFormation {n : Nat}
      {environment : GlobalEnv} {context : Context n}
      {carrier : TypeExpr n} {left right : Expr n} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context carrier (.type level)) →
      Derives (.typing environment context left carrier) →
      Derives (.typing environment context right carrier) →
      Derives (.typeFormation environment context
        (.propositionalEquality carrier left right) .prop)

  -- Truth, falsity, conjunction, and disjunction.
  | phase03TruthIntroduction {n : Nat} {environment : GlobalEnv}
      {context : Context n} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context .truthIntro .truth)
  | phase03TruthElimination {n : Nat} {environment : GlobalEnv}
      {context : Context n} {motive : TypeExpr (n + 1)}
      {truthCase proof : Expr n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment
        (Context.extend context "truth-proof" .truth) motive .prop) →
      Derives (.typing environment context truthCase
        (motiveAt motive .truthIntro)) →
      Derives (.typing environment context proof .truth) →
      Derives (.typing environment context (.truthElim motive truthCase proof)
        (motiveAt motive proof))
  | phase03FalsityElimination {n : Nat} {environment : GlobalEnv}
      {context : Context n} {impossible : Expr n}
      {targetType : TypeExpr n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context targetType .prop) →
      Derives (.typing environment context impossible .falsity) →
      Derives (.typing environment context (.emptyElim targetType impossible)
        targetType)
  | phase03ConjunctionIntroduction {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n}
      {leftProof rightProof : Expr n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context left .prop) →
      Derives (.typeFormation environment context right .prop) →
      Derives (.typing environment context leftProof left) →
      Derives (.typing environment context rightProof right) →
      Derives (.typing environment context (.pair leftProof rightProof)
        (.conjunction left right))
  | phase03ConjunctionLeft {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} {proof : Expr n} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context proof (.conjunction left right)) →
      Derives (.typing environment context (.firstProjection proof) left)
  | phase03ConjunctionRight {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} {proof : Expr n} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context proof (.conjunction left right)) →
      Derives (.typing environment context (.secondProjection proof) right)
  | phase03DisjunctionLeft {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} {proof : Expr n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context left .prop) →
      Derives (.typeFormation environment context right .prop) →
      Derives (.typing environment context proof left) →
      Derives (.typing environment context (.disjunctionLeft right proof)
        (.disjunction left right))
  | phase03DisjunctionRight {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} {proof : Expr n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context left .prop) →
      Derives (.typeFormation environment context right .prop) →
      Derives (.typing environment context proof right) →
      Derives (.typing environment context (.disjunctionRight left proof)
        (.disjunction left right))
  | phase03DisjunctionElimination {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n}
      {motive : TypeExpr (n + 1)} {leftCase rightCase : Expr (n + 1)}
      {proof : Expr n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context left .prop) →
      Derives (.typeFormation environment context right .prop) →
      Derives (.typeFormation environment
        (Context.extend context "disjunction-proof" (.disjunction left right))
        motive .prop) →
      Derives (.typing environment
        (Context.extend context "left-proof" left) leftCase
        (disjunctionLeftBranchMotive motive right)) →
      Derives (.typing environment
        (Context.extend context "right-proof" right) rightCase
        (disjunctionRightBranchMotive motive left)) →
      Derives (.typing environment context proof (.disjunction left right)) →
      Derives (.typing environment context
        (.disjunctionElim motive leftCase rightCase proof) (motiveAt motive proof))

  -- Implication and equivalence. Implication proofs are functions; the two
  -- directions of equivalence are paired explicitly.
  | phase03ImplicationIntroduction {n : Nat} {environment : GlobalEnv}
      {context : Context n} {premise conclusion : TypeExpr n}
      {hint : Name} {body : Expr (n + 1)} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context premise .prop) →
      Derives (.typeFormation environment context conclusion .prop) →
      Derives (.typing environment
        (Context.extend context hint premise) body (weakenType conclusion)) →
      Derives (.typing environment context (.lambda hint premise body)
        (.implication premise conclusion))
  | phase03ImplicationElimination {n : Nat} {environment : GlobalEnv}
      {context : Context n} {premise conclusion : TypeExpr n}
      {function argument : Expr n} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context function
        (.implication premise conclusion)) →
      Derives (.typing environment context argument premise) →
      Derives (.typing environment context (.application function argument)
        conclusion)
  | phase03EquivalenceIntroduction {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n}
      {forward backward : Expr n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context left .prop) →
      Derives (.typeFormation environment context right .prop) →
      Derives (.typing environment context forward (.implication left right)) →
      Derives (.typing environment context backward (.implication right left)) →
      Derives (.typing environment context (.pair forward backward)
        (.equivalence left right))
  | phase03EquivalenceLeft {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} {proof : Expr n} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context proof (.equivalence left right)) →
      Derives (.typing environment context (.firstProjection proof)
        (.implication left right))
  | phase03EquivalenceRight {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} {proof : Expr n} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context proof (.equivalence left right)) →
      Derives (.typing environment context (.secondProjection proof)
        (.implication right left))

  -- Quantifiers use Type-valued domains and Prop-valued predicates. Existential
  -- elimination is restricted to Prop; there is no unrestricted Prop-to-Type
  -- elimination rule.
  | phase03UniversalIntroduction {n : Nat} {environment : GlobalEnv}
      {context : Context n} {domain : TypeExpr n}
      {body : TypeExpr (n + 1)} {hint : Name} {proof : Expr (n + 1)}
      {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context domain (.type level)) →
      Derives (.typeFormation environment
        (Context.extend context hint domain) body .prop) →
      Derives (.typing environment
        (Context.extend context hint domain) proof body) →
      Derives (.typing environment context (.lambda hint domain proof)
        (.universal domain body))
  | phase03UniversalElimination {n : Nat} {environment : GlobalEnv}
      {context : Context n} {domain : TypeExpr n}
      {body : TypeExpr (n + 1)} {function argument : Expr n} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context function (.universal domain body)) →
      Derives (.typing environment context argument domain) →
      Derives (.typing environment context (.application function argument)
        (substituteTypeTop body argument))
  | phase03ExistentialIntroduction {n : Nat} {environment : GlobalEnv}
      {context : Context n} {domain : TypeExpr n}
      {body : TypeExpr (n + 1)} {witness proof : Expr n} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context domain (.type level)) →
      Derives (.typeFormation environment
        (Context.extend context "exists-witness" domain) body .prop) →
      Derives (.typing environment context witness domain) →
      Derives (.typing environment context proof (substituteTypeTop body witness)) →
      Derives (.typing environment context (.pair witness proof)
        (.existential domain body))
  | phase03ExistentialElimination {n : Nat} {environment : GlobalEnv}
      {context : Context n} {domain : TypeExpr n}
      {body : TypeExpr (n + 1)} {motive : TypeExpr (n + 1)}
      {branch : Expr (n + 2)} {package : Expr n} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context domain (.type level)) →
      Derives (.typeFormation environment
        (Context.extend context "exists-witness" domain) body .prop) →
      Derives (.typeFormation environment
        (Context.extend context "existential-package" (.existential domain body))
        motive .prop) →
      Derives (.typing environment
        (Context.extend
          (Context.extend context "exists-witness" domain)
          "exists-proof" body)
        branch (sigmaMotiveAtPair motive (Expr.variable 1) (Expr.variable 0))) →
      Derives (.typing environment context package (.existential domain body)) →
      Derives (.typing environment context (sigmaEliminateTerm branch package)
        (sigmaEliminateType motive package))

  -- Proposition-valued equality is explicit and distinct from definitional
  -- equality and from the Type-valued dependent identity constructor.
  | phase03PropositionalEqualityReflexivity {n : Nat}
      {environment : GlobalEnv} {context : Context n}
      {carrier : TypeExpr n} {value : Expr n} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context carrier (.type level)) →
      Derives (.typing environment context value carrier) →
      Derives (.typing environment context (.reflexivity value)
        (.propositionalEquality carrier value value))
  | phase03PropositionalEqualityEliminator {n : Nat}
      {environment : GlobalEnv} {context : Context n}
      {carrier : TypeExpr n} {motive : TypeExpr (n + 3)}
      {base : Expr (n + 1)} {left right witness : Expr n} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context carrier (.type level)) →
      Derives (.typeFormation environment
        (propositionalEqualityMotiveContext context carrier) motive .prop) →
      Derives (.typing environment
        (Context.extend context "equality-left" carrier) base
        (identityMotiveAtRefl motive)) →
      Derives (.typing environment context left carrier) →
      Derives (.typing environment context right carrier) →
      Derives (.typing environment context witness
        (.propositionalEquality carrier left right)) →
      Derives (.typing environment context
        (.identityElim motive base left right witness)
        (identityMotiveAt motive left right witness))
  /- Phase 04 — first-class dynamic values, descriptors, and evidence. -/

  | phase04DynamicTypeFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context .dynamicType (.type 0))
  | phase04DescriptorTypeFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context .descriptorType (.type 0))
  | phase04EvidenceTypeFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} {subject : Expr n} {target : TypeExpr n}
      {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context subject .dynamicType) →
      Derives (.typeFormation environment context target (.type level)) →
      Derives (.typeFormation environment context
        (.evidenceType subject target) (.type 0))
  | phase04DynamicPackageTyping {n : Nat} {environment : GlobalEnv}
      {context : Context n} {declaredType : TypeExpr n}
      {value : Expr n} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context declaredType (.type level)) →
      Derives (.typing environment context value declaredType) →
      Derives (.typing environment context
        (.dynamicPack declaredType value) .dynamicType)
  | phase04DescriptorInspectionTyping {n : Nat} {environment : GlobalEnv}
      {context : Context n} {value : Expr n} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context value .dynamicType) →
      SyntacticValue value →
      Derives (.typing environment context (.descriptorOf value) .descriptorType)
  | phase04DynamicTypeTestTyping {n : Nat} {environment : GlobalEnv}
      {context : Context n} {value : Expr n} {target : TypeExpr n}
      {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context value .dynamicType) →
      Derives (.typeFormation environment context target (.type level)) →
      Derives (.typing environment context
        (.dynamicTypeTest value target) .boolType)
  | phase04ExactBuiltinTypeTestTyping {n : Nat} {environment : GlobalEnv}
      {context : Context n} {value : Expr n} {target : BuiltinTypeTag} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context value .dynamicType) →
      Derives (.typing environment context
        (.exactBuiltinTypeTest value target) .boolType)
  | phase04DynamicCastTyping {n : Nat} {environment : GlobalEnv}
      {context : Context n} {value : Expr n} {target : TypeExpr n}
      {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context value .dynamicType) →
      Derives (.typeFormation environment context target (.type level)) →
      Derives (.typing environment context (.dynamicCast value target) target)
  | phase04RuntimeRefinement {n : Nat} {environment : GlobalEnv}
      {context : Context n} {declaredType : TypeExpr n}
      {value : Expr n} {level : Nat} :
      Derives (.contextWF environment context) →
      Derives (.typeFormation environment context declaredType (.type level)) →
      Derives (.typing environment context value declaredType) →
      SyntacticValue value →
      Derives (.typing environment context
        (.dynamicPack declaredType value) .dynamicType) →
      Derives (.typing environment context
        (.descriptorOf (.dynamicPack declaredType value)) .descriptorType) →
      Derives (.runtimeRefinement environment context
        (.dynamicPack declaredType value) declaredType
        (.descriptorOf (.dynamicPack declaredType value)))
  | phase04EvidenceTokenTyping {n : Nat} {environment : GlobalEnv}
      {context : Context n} {subject : Expr n} {target : TypeExpr n}
      {descriptor : Expr n} :
      Derives (.contextWF environment context) →
      Derives (.runtimeRefinement environment context subject target descriptor) →
      Derives (.typing environment context subject .dynamicType) →
      Derives (.typing environment context descriptor .descriptorType) →
      Derives (.typeFormation environment context
        (.evidenceType subject target) (.type 0)) →
      SyntacticValue subject →
      SyntacticValue descriptor →
      Derives (.typing environment context
        (.evidenceToken subject target descriptor)
        (.evidenceType subject target))
  | phase04EvidenceValidity {n : Nat} {environment : GlobalEnv}
      {context : Context n} {evidence subject descriptor : Expr n}
      {target : TypeExpr n} :
      Derives (.contextWF environment context) →
      Derives (.runtimeRefinement environment context subject target descriptor) →
      Derives (.typing environment context evidence (.evidenceType subject target)) →
      Derives (.evidenceValidity environment context
        evidence subject target descriptor)
  | phase04RefinedTyping {n : Nat} {environment : GlobalEnv}
      {context : Context n} {evidence subject descriptor : Expr n}
      {target : TypeExpr n} :
      Derives (.evidenceValidity environment context
        evidence subject target descriptor) →
      Derives (.refinedTyping environment context
        (.dynamicCast subject target) target evidence)

  | conditional {n : Nat} {environment : GlobalEnv} {context : Context n}
      {condition yesBranch noBranch : Expr n} {type : TypeExpr n} {sort : UniverseSort} :
      Derives (.contextWF environment context) →
      Derives (.typing environment context condition .boolType) →
      Derives (.typeFormation environment context type sort) →
      Derives (.typing environment context yesBranch type) →
      Derives (.typing environment context noBranch type) →
      Derives (.typing environment context
        (.conditional condition yesBranch noBranch) type)

/-- Any derivable local context is backed by a validated global environment. -/
theorem contextWFImpliesEnvironmentWF {n : Nat}
    {environment : GlobalEnv} {context : Context n}
    (h : Derives (.contextWF environment context)) :
    Derives (.environmentWF environment) := by
  cases h with
  | contextEmpty hEnvironment => exact hEnvironment
  | contextExtend hPrior _ =>
      exact contextWFImpliesEnvironmentWF hPrior

/-- One-step computation for the Phase 02 constructors. -/
inductive Computation : {n : Nat} → Expr n → Expr n → Prop where
  | beta {n : Nat} {hint : Name} {domain : TypeExpr n}
      {body : Expr (n + 1)} {argument : Expr n} :
      Computation (.application (.lambda hint domain body) argument)
        (substituteTop body argument)
  | sigmaFirst {n : Nat} {first second : Expr n} :
      Computation (.firstProjection (.pair first second)) first
  | sigmaSecond {n : Nat} {first second : Expr n} :
      Computation (.secondProjection (.pair first second)) second
  | sigmaEta {n : Nat} {value : Expr n} :
      Computation
        (.pair (.firstProjection value) (.secondProjection value)) value
  | identityJ {n : Nat} {motive : TypeExpr (n + 3)}
      {base : Expr (n + 1)} {value : Expr n} :
      Computation
        (.identityElim motive base value value (.reflexivity value))
        (substituteTop base value)
  | unitIota {n : Nat} {motive : TypeExpr (n + 1)} {unitCase : Expr n} :
      Computation (.unitElim motive unitCase .unitLiteral) unitCase
  | naturalZeroIota {n : Nat} {motive : TypeExpr (n + 1)}
      {zeroCase : Expr n} {successorCase : Expr (n + 2)} :
      Computation
        (.naturalElim motive zeroCase successorCase .naturalZero) zeroCase
  | naturalSuccessorIota {n : Nat} {motive : TypeExpr (n + 1)}
      {zeroCase : Expr n} {successorCase : Expr (n + 2)}
      {predecessor : Expr n} :
      Computation
        (.naturalElim motive zeroCase successorCase (.naturalSucc predecessor))
        (substituteTop
          (substituteTop successorCase
            (weakenExpr
              (.naturalElim motive zeroCase successorCase predecessor)))
          predecessor)
  | listNilIota {n : Nat} {element : TypeExpr n}
      {motive : TypeExpr (n + 1)} {nilCase : Expr n} {consCase : Expr (n + 3)} :
      Computation
        (.listElim element motive nilCase consCase (.listNil element)) nilCase
  | listConsIota {n : Nat} {element : TypeExpr n}
      {motive : TypeExpr (n + 1)} {nilCase : Expr n}
      {consCase : Expr (n + 3)} {head tail : Expr n} :
      Computation
        (.listElim element motive nilCase consCase (.listCons element head tail))
        (substituteTop
          (substituteTop
            (substituteTop consCase
              (weakenExpr (weakenExpr
                (.listElim element motive nilCase consCase tail))))
            (weakenExpr tail))
          head)
  | vectorNilIota {n : Nat} {element : TypeExpr n}
      {motive : TypeExpr (n + 2)} {nilCase : Expr n} {consCase : Expr (n + 4)} :
      Computation
        (.vectorElim element motive nilCase consCase (.vectorNil element)) nilCase
  | vectorConsIota {n : Nat} {element : TypeExpr n}
      {motive : TypeExpr (n + 2)} {nilCase : Expr n}
      {consCase : Expr (n + 4)} {head tail length : Expr n} :
      Computation
        (.vectorElim element motive nilCase consCase
          (.vectorCons element head tail))
        (substituteTop
          (substituteTop
            (substituteTop
              (substituteTop consCase
                (weakenExpr (weakenExpr (weakenExpr
                  (.vectorElim element motive nilCase consCase tail)))))
              (weakenExpr (weakenExpr tail)))
            (weakenExpr head))
          length)
  | booleanTrueIota {n : Nat} {yesBranch noBranch : Expr n} :
      Computation (.conditional .trueLiteral yesBranch noBranch) yesBranch
  | booleanFalseIota {n : Nat} {yesBranch noBranch : Expr n} :
      Computation (.conditional .falseLiteral yesBranch noBranch) noBranch

  -- Propositional eliminator reductions. Existential elimination is reduced
  -- through its derived Sigma eliminator and the existing beta/projection rules.
  | truthIota {n : Nat} {motive : TypeExpr (n + 1)}
      {truthCase : Expr n} :
      Computation (.truthElim motive truthCase .truthIntro) truthCase
  | disjunctionLeftIota {n : Nat} {motive : TypeExpr (n + 1)}
      {leftCase rightCase : Expr (n + 1)} {rightType : TypeExpr n}
      {proof : Expr n} :
      Computation
        (.disjunctionElim motive leftCase rightCase
          (.disjunctionLeft rightType proof))
        (substituteTop leftCase proof)
  | disjunctionRightIota {n : Nat} {motive : TypeExpr (n + 1)}
      {leftCase rightCase : Expr (n + 1)} {leftType : TypeExpr n}
      {proof : Expr n} :
      Computation
        (.disjunctionElim motive leftCase rightCase
          (.disjunctionRight leftType proof))
        (substituteTop rightCase proof)



end PyProof.Phase02Rules
