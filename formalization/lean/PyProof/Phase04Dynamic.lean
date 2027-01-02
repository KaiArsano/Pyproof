import PyProof.Phase02Rules

/-!
# Phase 04 — state-independent native dynamic semantics

Dynamic packages carry an explicit declared type. A descriptor is the
observation of that package, not a proof. Exact runtime tests return Bool.
A cast is a partial operation represented by RuntimeResult. Only the
evidence-typing and refinement judgments can turn a validated descriptor
into a proof-relevant refinement certificate.

This module models immutable syntactic values only. It has no heap, mutation,
aliasing, object identity changes, or effects; those are Phase 05 obligations.
-/

namespace PyProof.Phase04Dynamic

open PyProof.CoreSyntax
open PyProof.Phase02Rules

/-- Base-calculus compatibility is exact descriptor equality, not gradual consistency. -/
def ExactDynamicCompatibility {n : Nat}
    (left right : TypeExpr n) : Prop :=
  left = right

theorem exactDynamicCompatibility_refl {n : Nat} (type : TypeExpr n) :
    ExactDynamicCompatibility type type :=
  rfl

theorem exactDynamicCompatibility_symm {n : Nat}
    {left right : TypeExpr n}
    (h : ExactDynamicCompatibility left right) :
    ExactDynamicCompatibility right left :=
  h.symm

theorem exactDynamicCompatibility_trans {n : Nat}
    {first second third : TypeExpr n}
    (h₁ : ExactDynamicCompatibility first second)
    (h₂ : ExactDynamicCompatibility second third) :
    ExactDynamicCompatibility first third :=
  h₁.trans h₂

/--
The initial built-in descriptor vocabulary mirrors only types represented
directly or by a global name in the current core. String remains a reserved
tag because CoreSyntax has no primitive String constructor yet.
-/
def builtinTagOfType {n : Nat} : TypeExpr n → Option BuiltinTypeTag
  | .boolType => some .boolean
  | .integerType => some .integer
  | .global name => some (.other name)
  | _ => none

@[simp] theorem builtinTagOfType_bool {n : Nat} :
    builtinTagOfType (TypeExpr.boolType : TypeExpr n) = some .boolean :=
  rfl

@[simp] theorem builtinTagOfType_integer {n : Nat} :
    builtinTagOfType (TypeExpr.integerType : TypeExpr n) = some .integer :=
  rfl

@[simp] theorem builtinTagOfType_global {n : Nat} (name : Name) :
    builtinTagOfType (TypeExpr.global name : TypeExpr n) = some (.other name) :=
  rfl

/-- Boolean and integer descriptors are distinct; there is no bool-as-int rule. -/
theorem booleanAndIntegerTagsAreDistinct :
    (BuiltinTypeTag.boolean : BuiltinTypeTag) ≠ .integer := by
  decide

/--
A descriptor expression has provenance from one particular dynamic package.
It does not erase or broaden the package's exact declared type.
-/
inductive RuntimeDescriptorFor : {n : Nat} →
    Expr n → Expr n → TypeExpr n → Prop where
  | package {n : Nat} {declaredType : TypeExpr n} {payload : Expr n}
      (payloadValue : SyntacticValue payload) :
      RuntimeDescriptorFor
        (Expr.descriptorOf (Expr.dynamicPack declaredType payload))
        (Expr.dynamicPack declaredType payload)
        declaredType

/-- Canonical Boolean true value at a fixed context depth. -/
def trueRuntimeValue {n : Nat} : Value n :=
  { expression := @Expr.trueLiteral n
    isValue := @SyntacticValue.trueLiteral n n }

/-- Canonical Boolean false value at a fixed context depth. -/
def falseRuntimeValue {n : Nat} : Value n :=
  { expression := @Expr.falseLiteral n
    isValue := @SyntacticValue.falseLiteral n n }

/--
State-independent evaluation of dynamic operations on syntactic values.

The dynamic type test is an observation and returns Bool. A successful cast
returns the payload only when its stored type equals the requested type.
Mismatch and invalid-descriptor failures are explicit RuntimeResult cases.
-/
inductive DynamicEvaluation : {n : Nat} →
    Expr n → RuntimeResult n → Prop where
  | descriptorPackage {n : Nat} {declaredType : TypeExpr n}
      {payload : Expr n} (payloadValue : SyntacticValue payload) :
      DynamicEvaluation
        (Expr.descriptorOf (Expr.dynamicPack declaredType payload))
        (.value
          ⟨ Expr.descriptorOf (Expr.dynamicPack declaredType payload)
          , SyntacticValue.descriptorOf (SyntacticValue.dynamicPack payloadValue) ⟩)
  | descriptorInvalid {n : Nat} {subject : Expr n}
      (subjectValue : SyntacticValue subject)
      (notPackage : ∀ (declaredType : TypeExpr n) (payload : Expr n),
        subject ≠ Expr.dynamicPack declaredType payload) :
      DynamicEvaluation (Expr.descriptorOf subject)
        (.dynamicFailure .invalidDescriptor)
  | typeTestMatches {n : Nat} {declaredType target : TypeExpr n}
      {payload : Expr n} (payloadValue : SyntacticValue payload)
      (sameType : ExactDynamicCompatibility declaredType target) :
      DynamicEvaluation
        (Expr.dynamicTypeTest (Expr.dynamicPack declaredType payload) target)
        (.value (trueRuntimeValue (n := n)))
  | typeTestDoesNotMatch {n : Nat} {declaredType target : TypeExpr n}
      {payload : Expr n} (payloadValue : SyntacticValue payload)
      (differentType : ¬ ExactDynamicCompatibility declaredType target) :
      DynamicEvaluation
        (Expr.dynamicTypeTest (Expr.dynamicPack declaredType payload) target)
        (.value (falseRuntimeValue (n := n)))
  | typeTestInvalidDescriptor {n : Nat} {subject : Expr n}
      {target : TypeExpr n} (subjectValue : SyntacticValue subject)
      (notPackage : ∀ (declaredType : TypeExpr n) (payload : Expr n),
        subject ≠ Expr.dynamicPack declaredType payload) :
      DynamicEvaluation (Expr.dynamicTypeTest subject target)
        (.dynamicFailure .invalidDescriptor)
  | builtinTestMatches {n : Nat} {declaredType : TypeExpr n}
      {payload : Expr n} {target : BuiltinTypeTag}
      (payloadValue : SyntacticValue payload)
      (sameTag : builtinTagOfType declaredType = some target) :
      DynamicEvaluation
        (Expr.exactBuiltinTypeTest (Expr.dynamicPack declaredType payload) target)
        (.value (trueRuntimeValue (n := n)))
  | builtinTestDoesNotMatch {n : Nat} {declaredType : TypeExpr n}
      {payload : Expr n} {target : BuiltinTypeTag}
      (payloadValue : SyntacticValue payload)
      (differentTag : builtinTagOfType declaredType ≠ some target) :
      DynamicEvaluation
        (Expr.exactBuiltinTypeTest (Expr.dynamicPack declaredType payload) target)
        (.value (falseRuntimeValue (n := n)))
  | builtinTestInvalidDescriptor {n : Nat} {subject : Expr n}
      {target : BuiltinTypeTag} (subjectValue : SyntacticValue subject)
      (notPackage : ∀ (declaredType : TypeExpr n) (payload : Expr n),
        subject ≠ Expr.dynamicPack declaredType payload) :
      DynamicEvaluation (Expr.exactBuiltinTypeTest subject target)
        (.dynamicFailure .invalidDescriptor)
  | castMatches {n : Nat} {declaredType target : TypeExpr n}
      {payload : Expr n} (payloadValue : SyntacticValue payload)
      (sameType : ExactDynamicCompatibility declaredType target) :
      DynamicEvaluation
        (Expr.dynamicCast (Expr.dynamicPack declaredType payload) target)
        (.value ⟨payload, payloadValue⟩)
  | castDoesNotMatch {n : Nat} {declaredType target : TypeExpr n}
      {payload : Expr n} (payloadValue : SyntacticValue payload)
      (differentType : ¬ ExactDynamicCompatibility declaredType target) :
      DynamicEvaluation
        (Expr.dynamicCast (Expr.dynamicPack declaredType payload) target)
        (.dynamicFailure .failedCast)
  | castInvalidDescriptor {n : Nat} {subject : Expr n}
      {target : TypeExpr n} (subjectValue : SyntacticValue subject)
      (notPackage : ∀ (declaredType : TypeExpr n) (payload : Expr n),
        subject ≠ Expr.dynamicPack declaredType payload) :
      DynamicEvaluation (Expr.dynamicCast subject target)
        (.dynamicFailure .invalidDescriptor)

/--
Validation of a proposed refinement token. A token is accepted only when its
descriptor is the descriptor of that exact package and its declared type is
the requested target. Invalid or stale/forged evidence produces the explicit
failedRefinement result.
-/
inductive RefinementValidation : {n : Nat} →
    Expr n → TypeExpr n → Expr n → RuntimeResult n → Prop where
  | accepted {n : Nat} {subject : Expr n} {target : TypeExpr n}
      {descriptor : Expr n}
      (subjectValue : SyntacticValue subject)
      (descriptorValue : SyntacticValue descriptor)
      (provenance : RuntimeDescriptorFor descriptor subject target) :
      RefinementValidation subject target descriptor
        (.value
          ⟨ Expr.evidenceToken subject target descriptor
          , SyntacticValue.evidenceToken subjectValue descriptorValue ⟩)
  | rejected {n : Nat} {subject : Expr n} {target : TypeExpr n}
      {descriptor : Expr n}
      (subjectValue : SyntacticValue subject)
      (descriptorValue : SyntacticValue descriptor)
      (notProvenanced : ¬ RuntimeDescriptorFor descriptor subject target) :
      RefinementValidation subject target descriptor
        (.dynamicFailure .failedRefinement)

/-- A successful dynamic cast can only follow exact descriptor equality. -/
theorem successfulCastRequiresExactType {n : Nat}
    {declaredType target : TypeExpr n} {payload : Expr n}
    {result : Value n}
    (evaluation :
      DynamicEvaluation
        (Expr.dynamicCast (Expr.dynamicPack declaredType payload) target)
        (.value result)) :
    declaredType = target := by
  cases evaluation with
  | castMatches _ sameType =>
      change declaredType = target at sameType
      exact sameType

/-- A positive dynamic type test is an observation of an exact match. -/
theorem positiveTypeTestRequiresExactType {n : Nat}
    {declaredType target : TypeExpr n} {payload : Expr n}
    {result : Value n}
    (evaluation :
      DynamicEvaluation
        (Expr.dynamicTypeTest (Expr.dynamicPack declaredType payload) target)
        (.value result))
    (positiveResult : result.expression = (Expr.trueLiteral : Expr n)) :
    declaredType = target := by
  cases evaluation with
  | typeTestMatches _ matchingType => exact matchingType
  | typeTestDoesNotMatch _ nonmatchingType =>
      simp [falseRuntimeValue] at positiveResult

/-- A positive built-in test names the descriptor actually stored in the package. -/
theorem positiveBuiltinTestRequiresMatchingTag {n : Nat}
    {declaredType : TypeExpr n} {payload : Expr n}
    {target : BuiltinTypeTag} {result : Value n}
    (evaluation :
      DynamicEvaluation
        (Expr.exactBuiltinTypeTest (Expr.dynamicPack declaredType payload) target)
        (.value result))
    (positiveResult : result.expression = (Expr.trueLiteral : Expr n)) :
    builtinTagOfType declaredType = some target := by
  cases evaluation with
  | builtinTestMatches _ matchingTag => exact matchingTag
  | builtinTestDoesNotMatch _ nonmatchingTag =>
      simp [falseRuntimeValue] at positiveResult

/--
Evidence validity exposes the exact runtime-refinement premise from which it
was derived. No Boolean test or descriptor observation alone has this type.
-/
theorem evidenceValidityRequiresRuntimeRefinement {n : Nat}
    {environment : GlobalEnv} {context : Context n}
    {evidence subject : Expr n} {target : TypeExpr n}
    {descriptor : Expr n}
    (valid : Derives
      (.evidenceValidity environment context evidence subject target descriptor)) :
    Derives (.runtimeRefinement environment context subject target descriptor) := by
  cases valid with
  | phase04EvidenceValidity _ refinement _ => exact refinement

/--
Any refined-typing judgement for a dynamic cast carries a proof-relevant
evidence-validity derivation. This rules out promoting a raw Boolean test to
a typing certificate.
-/
theorem refinedTypingRequiresRuntimeEvidence {n : Nat}
    {environment : GlobalEnv} {context : Context n}
    {evidence subject : Expr n} {target : TypeExpr n}
    (refined : Derives
      (.refinedTyping environment context
        (Expr.dynamicCast subject target) target evidence)) :
    ∃ descriptor,
      Derives (.evidenceValidity environment context
        evidence subject target descriptor) := by
  cases refined with
  | phase04RefinedTyping validity => exact ⟨_, validity⟩


/--
A successful exact-match cast preserves the typing of its payload. The
premises are exactly those needed to form the source dynamic package:
a well-formed context, a formed declared type, and a typed payload.
State-aware preservation remains a Phase 05/07 obligation.
-/
theorem successfulCastPreservesTyping {n : Nat}
    {environment : GlobalEnv} {context : Context n}
    {declaredType target : TypeExpr n} {payload : Expr n}
    {level : Nat} {result : Value n}
    (contextWF : Derives (.contextWF environment context))
    (typeFormation :
      Derives (.typeFormation environment context declaredType (.type level)))
    (payloadTyping :
      Derives (.typing environment context payload declaredType))
    (evaluation :
      DynamicEvaluation
        (Expr.dynamicCast (Expr.dynamicPack declaredType payload) target)
        (.value result)) :
    Derives (.typing environment context result.expression target) := by
  have _packageTyping :
      Derives (.typing environment context
        (Expr.dynamicPack declaredType payload) .dynamicType) :=
    Derives.phase04DynamicPackageTyping contextWF typeFormation payloadTyping
  cases evaluation with
  | castMatches _ sameType =>
      change declaredType = target at sameType
      cases sameType
      exact payloadTyping


/--
A descriptor pattern is kept separate from object-language types. An unknown
index is therefore never confused with a local variable in a TypeExpr.
-/
inductive DynamicTypePattern (n : Nat) where
  | exact (type : TypeExpr n)
  | vectorIndex (elementType : TypeExpr n)

/--
Instantiate a descriptor pattern with its optional inferred index. The
vectorIndex form leaves only the vector length unknown; its element type is
still exact.
-/
def instantiateDynamicTypePattern {n : Nat} :
    DynamicTypePattern n → Option (Expr n) → Option (TypeExpr n)
  | .exact type, none => some type
  | .vectorIndex elementType, some index =>
      some (.vectorType elementType index)
  | _, _ => none

/--
A successful descriptor-pattern match returns the inferred vector index.
This is a state-independent structural relation, not a gradual-consistency
judgment and not yet a cast/evidence rule.
-/
inductive DynamicTypePatternMatch {n : Nat} :
    TypeExpr n → DynamicTypePattern n → Option (Expr n) → Prop where
  | exact {type : TypeExpr n} :
      DynamicTypePatternMatch type (.exact type) none
  | vectorIndex {elementType : TypeExpr n} {length : Expr n} :
      DynamicTypePatternMatch
        (.vectorType elementType length)
        (.vectorIndex elementType)
        (some length)

/-- Every successful descriptor-pattern match reconstructs the exact type. -/
theorem dynamicTypePatternMatchSound {n : Nat}
    {actual : TypeExpr n} {pattern : DynamicTypePattern n}
    {binding : Option (Expr n)}
    (matched : DynamicTypePatternMatch actual pattern binding) :
    instantiateDynamicTypePattern pattern binding = some actual := by
  cases matched <;> rfl

/--
An accepted refinement evaluation produces a term at the corresponding
proof-relevant evidence type, provided its subject, descriptor, and
runtime-refinement premises are derivable.
-/
theorem acceptedRefinementProducesTypedEvidence {n : Nat}
    {environment : GlobalEnv} {context : Context n}
    {subject descriptor : Expr n} {target : TypeExpr n}
    {result : Value n}
    (contextWF : Derives (.contextWF environment context))
    (runtimeRefinement :
      Derives (.runtimeRefinement environment context subject target descriptor))
    (subjectTyping :
      Derives (.typing environment context subject .dynamicType))
    (descriptorTyping :
      Derives (.typing environment context descriptor .descriptorType))
    (evidenceTypeFormation :
      Derives (.typeFormation environment context
        (.evidenceType subject target) (.type 0)))
    (validation :
      RefinementValidation subject target descriptor (.value result)) :
    Derives (.typing environment context result.expression
      (.evidenceType subject target)) := by
  cases validation with
  | accepted subjectValue descriptorValue _ =>
      exact Derives.phase04EvidenceTokenTyping contextWF runtimeRefinement
        subjectTyping descriptorTyping evidenceTypeFormation
        subjectValue descriptorValue


/--
For an immutable package, successful runtime descriptor validation is enough
to construct the object-level runtime-refinement judgment once the package's
ordinary context, type-formation, and payload-typing premises are supplied.
This is the missing bridge between RuntimeDescriptorFor-based validation and
the Derives refinement judgment; it does not cover heap identity or mutation.
-/
theorem acceptedRefinementValidationDerivesRuntimeRefinement {n : Nat}
    {environment : GlobalEnv} {context : Context n}
    {declaredType : TypeExpr n} {payload : Expr n}
    {level : Nat} {result : Value n}
    (contextWF : Derives (.contextWF environment context))
    (typeFormation :
      Derives (.typeFormation environment context declaredType (.type level)))
    (payloadTyping :
      Derives (.typing environment context payload declaredType))
    (validation :
      RefinementValidation
        (Expr.dynamicPack declaredType payload)
        declaredType
        (Expr.descriptorOf (Expr.dynamicPack declaredType payload))
        (.value result)) :
    Derives (.runtimeRefinement environment context
      (Expr.dynamicPack declaredType payload) declaredType
      (Expr.descriptorOf (Expr.dynamicPack declaredType payload))) := by
  cases validation with
  | accepted _ _ provenance =>
      cases provenance with
      | package payloadValue =>
          have packageTyping :
              Derives (.typing environment context
                (Expr.dynamicPack declaredType payload) .dynamicType) :=
            Derives.phase04DynamicPackageTyping contextWF typeFormation payloadTyping
          have descriptorTyping :
              Derives (.typing environment context
                (Expr.descriptorOf (Expr.dynamicPack declaredType payload))
                .descriptorType) :=
            Derives.phase04DescriptorInspectionTyping contextWF packageTyping
              (SyntacticValue.dynamicPack payloadValue)
          exact Derives.phase04RuntimeRefinement contextWF typeFormation
            payloadTyping payloadValue packageTyping descriptorTyping

/--
Direct validation-to-evidence theorem for the immutable package fragment.
Unlike the generic evidence theorem above, this result does not assume an
object-level runtimeRefinement derivation: it constructs that derivation from
the accepted descriptor provenance and the package typing premises.
-/
theorem acceptedRefinementValidationProducesTypedEvidence {n : Nat}
    {environment : GlobalEnv} {context : Context n}
    {declaredType : TypeExpr n} {payload : Expr n}
    {level : Nat} {result : Value n}
    (contextWF : Derives (.contextWF environment context))
    (typeFormation :
      Derives (.typeFormation environment context declaredType (.type level)))
    (payloadTyping :
      Derives (.typing environment context payload declaredType))
    (validation :
      RefinementValidation
        (Expr.dynamicPack declaredType payload)
        declaredType
        (Expr.descriptorOf (Expr.dynamicPack declaredType payload))
        (.value result)) :
    Derives (.typing environment context result.expression
      (.evidenceType
        (Expr.dynamicPack declaredType payload) declaredType)) := by
  cases validation with
  | accepted subjectValue descriptorValue provenance =>
      cases provenance with
      | package payloadValue =>
          have packageTyping :
              Derives (.typing environment context
                (Expr.dynamicPack declaredType payload) .dynamicType) :=
            Derives.phase04DynamicPackageTyping contextWF typeFormation payloadTyping
          have descriptorTyping :
              Derives (.typing environment context
                (Expr.descriptorOf (Expr.dynamicPack declaredType payload))
                .descriptorType) :=
            Derives.phase04DescriptorInspectionTyping contextWF packageTyping
              (SyntacticValue.dynamicPack payloadValue)
          have refinement :
              Derives (.runtimeRefinement environment context
                (Expr.dynamicPack declaredType payload) declaredType
                (Expr.descriptorOf (Expr.dynamicPack declaredType payload))) :=
            Derives.phase04RuntimeRefinement contextWF typeFormation
              payloadTyping payloadValue packageTyping descriptorTyping
          have evidenceTypeFormation :
              Derives (.typeFormation environment context
                (.evidenceType
                  (Expr.dynamicPack declaredType payload) declaredType)
                (.type 0)) :=
            Derives.phase04EvidenceTypeFormation contextWF packageTyping typeFormation
          exact Derives.phase04EvidenceTokenTyping contextWF refinement
            packageTyping descriptorTyping evidenceTypeFormation
            subjectValue descriptorValue

end PyProof.Phase04Dynamic
