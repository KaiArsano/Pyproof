import PyProof.Phase02Rules

/-!
# Phase 03 — the selected STT/HOL fragment

The STT fragment deliberately reuses the common USDT AST and derivation
relation.  Non-dependent function and product types are the Π/Σ constructors
whose codomain is the weakened form of a type from the original context.
Logical connectives, quantifiers, and proposition-valued equality are the
existing proposition constructors, equipped by Phase 03 with rules in
Phase02Rules.Derives.

This module formalizes the fragment predicate and the identity inclusion.
It does not define a second syntax tree, typing relation, or proof kernel.
-/

namespace PyProof.Phase03STT

open PyProof.CoreSyntax
open PyProof.Phase02Rules

/-- Types belonging to the selected non-dependent STT/HOL fragment. -/
inductive STTTypeFragment : {n : Nat} → TypeExpr n → Prop where
  | atom {n : Nat} (name : Name) :
      STTTypeFragment (TypeExpr.global name)
  | boolean {n : Nat} :
      STTTypeFragment (TypeExpr.boolType)
  | integer {n : Nat} :
      STTTypeFragment (TypeExpr.integerType)
  | natural {n : Nat} :
      STTTypeFragment (TypeExpr.naturalType)
  | function {n : Nat} {domain codomain : TypeExpr n} :
      STTTypeFragment domain →
      STTTypeFragment codomain →
      STTTypeFragment (TypeExpr.pi domain (weakenType codomain))
  | product {n : Nat} {first second : TypeExpr n} :
      STTTypeFragment first →
      STTTypeFragment second →
      STTTypeFragment (TypeExpr.sigma first (weakenType second))
  | truth {n : Nat} :
      STTTypeFragment (TypeExpr.truth)
  | falsity {n : Nat} :
      STTTypeFragment (TypeExpr.falsity)
  | conjunction {n : Nat} {left right : TypeExpr n} :
      STTTypeFragment left →
      STTTypeFragment right →
      STTTypeFragment (TypeExpr.conjunction left right)
  | disjunction {n : Nat} {left right : TypeExpr n} :
      STTTypeFragment left →
      STTTypeFragment right →
      STTTypeFragment (TypeExpr.disjunction left right)
  | implication {n : Nat} {premise conclusion : TypeExpr n} :
      STTTypeFragment premise →
      STTTypeFragment conclusion →
      STTTypeFragment (TypeExpr.implication premise conclusion)
  | equivalence {n : Nat} {left right : TypeExpr n} :
      STTTypeFragment left →
      STTTypeFragment right →
      STTTypeFragment (TypeExpr.equivalence left right)
  | universal {n : Nat} {domain : TypeExpr n}
      {body : TypeExpr (n + 1)} :
      STTTypeFragment domain →
      STTTypeFragment body →
      STTTypeFragment (TypeExpr.universal domain body)
  | existential {n : Nat} {domain : TypeExpr n}
      {body : TypeExpr (n + 1)} :
      STTTypeFragment domain →
      STTTypeFragment body →
      STTTypeFragment (TypeExpr.existential domain body)
  | propositionalEquality {n : Nat} {carrier : TypeExpr n}
      {left right : Expr n} :
      STTTypeFragment carrier →
      STTTypeFragment (TypeExpr.propositionalEquality carrier left right)

/--
The embedding of selected STT types is identity on the shared syntax.
A source type is not copied into a parallel target language.
-/
def embedSTTType {n : Nat} (source : {A : TypeExpr n // STTTypeFragment A}) :
    TypeExpr n :=
  source.val

/-- The term embedding is likewise identity on the shared term AST. -/
def embedSTTTerm {n : Nat} (source : Expr n) : Expr n :=
  source

/--
A source derivation is a derivation of the common USDT judgment whose result
type is certified to lie in the selected STT fragment. The certificate adds
a source-language boundary; it does not weaken or replace the target proof.
-/
structure STTTypingDerivation {n : Nat}
    (environment : GlobalEnv) (context : Context n)
    (term : Expr n) (type : TypeExpr n) : Prop where
  typeInFragment : STTTypeFragment type
  derivation : Derives (.typing environment context term type)

/--
Typing and derivations are preserved by the embedding. Because the selected
source fragment is a literal sublanguage of the one USDT AST, the embedding
does not translate or normalize the derivation.
-/
theorem sttEmbeddingPreservesTyping {n : Nat}
    {environment : GlobalEnv} {context : Context n}
    {term : Expr n} {type : TypeExpr n}
    (source : STTTypingDerivation environment context term type) :
    Derives (.typing environment context
      (embedSTTTerm term) (embedSTTType ⟨type, source.typeInFragment⟩)) :=
  source.derivation

/-- A rule-level corollary: every source derivation is a target derivation. -/
theorem sttEmbeddingPreservesDerivations {n : Nat}
    {environment : GlobalEnv} {context : Context n}
    {term : Expr n} {type : TypeExpr n}
    (source : STTTypingDerivation environment context term type) :
    Derives (.typing environment context term type) :=
  sttEmbeddingPreservesTyping source

/-- The embedding changes neither the source term nor its target AST. -/
@[simp] theorem embedSTTTerm_is_identity {n : Nat} (term : Expr n) :
    embedSTTTerm term = term :=
  rfl

/-- The embedding changes neither the source type nor its target AST. -/
@[simp] theorem embedSTTType_is_identity {n : Nat}
    (source : {A : TypeExpr n // STTTypeFragment A}) :
    embedSTTType source = source.val :=
  rfl

/--
The base calculus is intuitionistic. These statuses are metadata for explicit
logical assumptions/extensions, not Lean axioms and not proof terms.
-/
inductive LogicalPrinciple where
  | excludedMiddle
  | choice
  | functionExtensionality
  | propositionalExtensionality
  | proofIrrelevance
  | uniquenessOfIdentityProofs
  deriving DecidableEq, Repr

inductive PrincipleDisposition where
  | derivedInBase
  | explicitAssumption
  | optionalNamedExtensionNotAdopted
  | notAdopted
  deriving DecidableEq, Repr

def logicalAssumptionRegister : List (LogicalPrinciple × PrincipleDisposition) :=
  [ (.excludedMiddle, .optionalNamedExtensionNotAdopted)
  , (.choice, .optionalNamedExtensionNotAdopted)
  , (.functionExtensionality, .notAdopted)
  , (.propositionalExtensionality, .notAdopted)
  , (.proofIrrelevance, .notAdopted)
  , (.uniquenessOfIdentityProofs, .notAdopted)
  ]

/-- The register contains no base-calculus classical axiom. -/
theorem baseHasNoAdoptedClassicalAxiom :
    ∀ entry ∈ logicalAssumptionRegister,
      entry.2 ≠ PrincipleDisposition.explicitAssumption := by
  intro entry h
  simp [logicalAssumptionRegister] at h
  rcases h with h | h | h | h | h | h <;> simp_all

end PyProof.Phase03STT
