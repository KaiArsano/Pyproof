import PyProof.Phase02Rules

/-!
# Independent source calculus for the selected STT/HOL fragment

The source calculus uses the common, context-indexed AST as its representation,
but it has its own inductively generated formation and typing derivations.
No source typing constructor accepts a target typing proof.  The only shared
premise at the boundary is a well-formed global environment.  The source rules
are a restricted, non-dependent STT fragment; their conclusions are embedded
into the corresponding USDT judgments by identity.
-/

namespace PyProof.Phase03STT

open PyProof.CoreSyntax
open PyProof.Phase02Rules

/-! ## Sort-disciplined source type grammar -/

/-- Data-valued types in the source STT grammar. -/
inductive STTDataTypeFragment : {n : Nat} → TypeExpr n → Prop where
  | atom {n : Nat} (name : Name) :
      STTDataTypeFragment (TypeExpr.global name)
  | boolean {n : Nat} :
      STTDataTypeFragment TypeExpr.boolType
  | integer {n : Nat} :
      STTDataTypeFragment TypeExpr.integerType
  | function {n : Nat} {domain codomain : TypeExpr n} :
      STTDataTypeFragment domain →
      STTDataTypeFragment codomain →
      STTDataTypeFragment
        (TypeExpr.pi domain (weakenType codomain))
  | product {n : Nat} {first second : TypeExpr n} :
      STTDataTypeFragment first →
      STTDataTypeFragment second →
      STTDataTypeFragment
        (TypeExpr.sigma first (weakenType second))

/-- Proposition-valued types in the source STT/HOL grammar. -/
inductive STTPropositionFragment : {n : Nat} → TypeExpr n → Prop where
  | atomic {n : Nat} (name : Name) :
      STTPropositionFragment (TypeExpr.global name)
  | truth {n : Nat} :
      STTPropositionFragment TypeExpr.truth
  | falsity {n : Nat} :
      STTPropositionFragment TypeExpr.falsity
  | conjunction {n : Nat} {left right : TypeExpr n} :
      STTPropositionFragment left →
      STTPropositionFragment right →
      STTPropositionFragment (TypeExpr.conjunction left right)
  | disjunction {n : Nat} {left right : TypeExpr n} :
      STTPropositionFragment left →
      STTPropositionFragment right →
      STTPropositionFragment (TypeExpr.disjunction left right)
  | implication {n : Nat} {premise conclusion : TypeExpr n} :
      STTPropositionFragment premise →
      STTPropositionFragment conclusion →
      STTPropositionFragment (TypeExpr.implication premise conclusion)
  | equivalence {n : Nat} {left right : TypeExpr n} :
      STTPropositionFragment left →
      STTPropositionFragment right →
      STTPropositionFragment (TypeExpr.equivalence left right)
  | universal {n : Nat} {domain : TypeExpr n}
      {body : TypeExpr (n + 1)} :
      STTDataTypeFragment domain →
      STTPropositionFragment body →
      STTPropositionFragment (TypeExpr.universal domain body)
  | existential {n : Nat} {domain : TypeExpr n}
      {body : TypeExpr (n + 1)} :
      STTDataTypeFragment domain →
      STTPropositionFragment body →
      STTPropositionFragment (TypeExpr.existential domain body)
  | propositionalEquality {n : Nat} {carrier : TypeExpr n}
      {left right : Expr n} :
      STTDataTypeFragment carrier →
      STTPropositionFragment
        (TypeExpr.propositionalEquality carrier left right)

/-- The selected fragment's type grammar, split by its actual sort. -/
inductive STTTypeFragment : {n : Nat} → TypeExpr n → Prop where
  | data {n : Nat} {type : TypeExpr n} :
      STTDataTypeFragment type → STTTypeFragment type
  | proposition {n : Nat} {type : TypeExpr n} :
      STTPropositionFragment type → STTTypeFragment type

/-!
The fragment predicates are syntax classifiers.  Declaration membership,
sort formation, and typing of equality endpoints are checked by STTDerives
below; a spelling alone does not make a global name well formed.
-/

/-! ## Independent source formation and typing derivations -/

/--
STTDerives is the source STT inference system.  It shares the target AST and
judgment indices so that the embedding is identity on syntax, but its
constructors are independent inference rules.  In particular, source typing
constructors have source-derivation premises, never target typing premises.
Context roots use the already validated global environment.
-/
inductive STTDerives : {n : Nat} → Judgment n → Prop where
  /- Source context formation. -/
  | contextEmpty {environment : GlobalEnv} :
      Derives (.environmentWF environment) →
      STTDerives (.contextWF environment Context.empty)
  | contextExtend {n : Nat} {environment : GlobalEnv}
      {context : Context n} {hint : Name} {domain : TypeExpr n}
      {sort : UniverseSort} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typeFormation environment context domain sort) →
      STTDerives
        (.contextWF environment (Context.extend context hint domain))

  /- Atomic type formation. A global atom must be declared and well sorted. -/
  | globalType {n : Nat} {environment : GlobalEnv} {context : Context n}
      {name : Name} {sort : UniverseSort} :
      STTDerives (.contextWF environment context) →
      TypeNameLookup environment name sort →
      STTDerives
        (.typeFormation environment context (.global name) sort)
  | boolFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typeFormation environment context .boolType (.type 0))
  | integerFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typeFormation environment context .integerType (.type 0))

  /- Non-dependent Π/Σ are the constant-codomain subset of the DTT forms. -/
  | functionFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} {domain codomain : TypeExpr n}
      {domainLevel codomainLevel : Nat} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typeFormation environment context domain (.type domainLevel)) →
      STTDerives
        (.typeFormation environment
          (Context.extend context "pi-bound" domain)
          (weakenType codomain) (.type codomainLevel)) →
      STTDerives
        (.typeFormation environment context
          (.pi domain (weakenType codomain))
          (.type (max domainLevel codomainLevel)))
  | productFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} {domain codomain : TypeExpr n}
      {domainLevel codomainLevel : Nat} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typeFormation environment context domain (.type domainLevel)) →
      STTDerives
        (.typeFormation environment
          (Context.extend context "sigma-bound" domain)
          (weakenType codomain) (.type codomainLevel)) →
      STTDerives
        (.typeFormation environment context
          (.sigma domain (weakenType codomain))
          (.type (max domainLevel codomainLevel)))

  /- Prop-valued logical formation. -/
  | truthFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typeFormation environment context .truth .prop)
  | falsityFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typeFormation environment context .falsity .prop)
  | conjunctionFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typeFormation environment context left .prop) →
      STTDerives (.typeFormation environment context right .prop) →
      STTDerives
        (.typeFormation environment context (.conjunction left right) .prop)
  | disjunctionFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typeFormation environment context left .prop) →
      STTDerives (.typeFormation environment context right .prop) →
      STTDerives
        (.typeFormation environment context (.disjunction left right) .prop)
  | implicationFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} {premise conclusion : TypeExpr n} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typeFormation environment context premise .prop) →
      STTDerives (.typeFormation environment context conclusion .prop) →
      STTDerives
        (.typeFormation environment context
          (.implication premise conclusion) .prop)
  | equivalenceFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typeFormation environment context left .prop) →
      STTDerives (.typeFormation environment context right .prop) →
      STTDerives
        (.typeFormation environment context (.equivalence left right) .prop)
  | universalFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} {domain : TypeExpr n}
      {body : TypeExpr (n + 1)} {level : Nat} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typeFormation environment context domain (.type level)) →
      STTDerives
        (.typeFormation environment
          (Context.extend context "forall-bound" domain) body .prop) →
      STTDerives
        (.typeFormation environment context (.universal domain body) .prop)
  | existentialFormation {n : Nat} {environment : GlobalEnv}
      {context : Context n} {domain : TypeExpr n}
      {body : TypeExpr (n + 1)} {level : Nat} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typeFormation environment context domain (.type level)) →
      STTDerives
        (.typeFormation environment
          (Context.extend context "exists-bound" domain) body .prop) →
      STTDerives
        (.typeFormation environment context (.existential domain body) .prop)
  | propositionalEqualityFormation {n : Nat}
      {environment : GlobalEnv} {context : Context n}
      {carrier : TypeExpr n} {left right : Expr n} {level : Nat} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typeFormation environment context carrier (.type level)) →
      STTDerives (.typing environment context left carrier) →
      STTDerives (.typing environment context right carrier) →
      STTDerives
        (.typeFormation environment context
          (.propositionalEquality carrier left right) .prop)

  /- Source term typing: variables, functions, products, and base data. -/
  | globalTerm {n : Nat} {environment : GlobalEnv} {context : Context n}
      {name : Name} {type : TypeExpr 0} {declaredIn : GlobalEnv}
      {sort : UniverseSort} :
      STTDerives (.contextWF environment context) →
      TermNameLookup environment name type declaredIn →
      STTDerives
        (.typeFormation environment context (weakenClosedType type) sort) →
      STTDerives
        (.typing environment context (.global name) (weakenClosedType type))
  | variable {n : Nat} {environment : GlobalEnv} {context : Context n}
      {index : Fin n} {type : TypeExpr n} {sort : UniverseSort} :
      STTDerives (.contextWF environment context) →
      ContextLookup context index type →
      STTDerives (.typeFormation environment context type sort) →
      STTDerives
        (.typing environment context (.variable index) type)
  | lambda {n : Nat} {environment : GlobalEnv} {context : Context n}
      {hint : Name} {domain codomain : TypeExpr n}
      {body : Expr (n + 1)} {domainLevel codomainLevel : Nat} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typeFormation environment context domain (.type domainLevel)) →
      STTDerives
        (.typeFormation environment context codomain (.type codomainLevel)) →
      STTDerives
        (.typeFormation environment
          (Context.extend context hint domain)
          (weakenType codomain) (.type codomainLevel)) →
      STTDerives
        (.typing environment
          (Context.extend context hint domain) body (weakenType codomain)) →
      STTDerives
        (.typing environment context (.lambda hint domain body)
          (.pi domain (weakenType codomain)))
  | application {n : Nat} {environment : GlobalEnv} {context : Context n}
      {function argument : Expr n} {domain codomain : TypeExpr n} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typing environment context function
          (.pi domain (weakenType codomain))) →
      STTDerives (.typing environment context argument domain) →
      STTDerives
        (.typing environment context (.application function argument)
          (substituteTypeTop (weakenType codomain) argument))
  | pair {n : Nat} {environment : GlobalEnv} {context : Context n}
      {domain codomain : TypeExpr n} {first second : Expr n}
      {domainLevel codomainLevel : Nat} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typeFormation environment context domain (.type domainLevel)) →
      STTDerives
        (.typeFormation environment context codomain (.type codomainLevel)) →
      STTDerives
        (.typeFormation environment
          (Context.extend context "sigma-bound" domain)
          (weakenType codomain) (.type codomainLevel)) →
      STTDerives (.typing environment context first domain) →
      STTDerives
        (.typing environment context second
          (substituteTypeTop (weakenType codomain) first)) →
      STTDerives
        (.typing environment context (.pair first second)
          (.sigma domain (weakenType codomain)))
  | firstProjection {n : Nat} {environment : GlobalEnv}
      {context : Context n} {pair : Expr n}
      {domain codomain : TypeExpr n} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typing environment context pair
          (.sigma domain (weakenType codomain))) →
      STTDerives
        (.typing environment context (.firstProjection pair) domain)
  | secondProjection {n : Nat} {environment : GlobalEnv}
      {context : Context n} {pair : Expr n}
      {domain codomain : TypeExpr n} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typing environment context pair
          (.sigma domain (weakenType codomain))) →
      STTDerives
        (.typing environment context (.secondProjection pair)
          (substituteTypeTop (weakenType codomain)
            (.firstProjection pair)))
  | trueIntroduction {n : Nat} {environment : GlobalEnv}
      {context : Context n} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typing environment context .trueLiteral .boolType)
  | falseIntroduction {n : Nat} {environment : GlobalEnv}
      {context : Context n} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typing environment context .falseLiteral .boolType)
  | integerIntroduction {n : Nat} {environment : GlobalEnv}
      {context : Context n} {value : Int} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typing environment context (.integerLiteral value) .integerType)

  /- Source proof terms for the intuitionistic propositional fragment. -/
  | truthIntroduction {n : Nat} {environment : GlobalEnv}
      {context : Context n} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typing environment context .truthIntro .truth)
  | truthElimination {n : Nat} {environment : GlobalEnv}
      {context : Context n} {motive : TypeExpr (n + 1)}
      {truthCase proof : Expr n} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typeFormation environment
          (Context.extend context "truth-proof" .truth) motive .prop) →
      STTDerives
        (.typing environment context truthCase
          (motiveAt motive .truthIntro)) →
      STTDerives (.typing environment context proof .truth) →
      STTDerives
        (.typing environment context (.truthElim motive truthCase proof)
          (motiveAt motive proof))
  | falsityElimination {n : Nat} {environment : GlobalEnv}
      {context : Context n} {impossible : Expr n}
      {targetType : TypeExpr n} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typeFormation environment context targetType .prop) →
      STTDerives (.typing environment context impossible .falsity) →
      STTDerives
        (.typing environment context (.emptyElim targetType impossible)
          targetType)
  | conjunctionIntroduction {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n}
      {leftProof rightProof : Expr n} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typeFormation environment context left .prop) →
      STTDerives (.typeFormation environment context right .prop) →
      STTDerives (.typing environment context leftProof left) →
      STTDerives (.typing environment context rightProof right) →
      STTDerives
        (.typing environment context (.pair leftProof rightProof)
          (.conjunction left right))
  | conjunctionLeft {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} {proof : Expr n} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typing environment context proof (.conjunction left right)) →
      STTDerives
        (.typing environment context (.firstProjection proof) left)
  | conjunctionRight {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} {proof : Expr n} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typing environment context proof (.conjunction left right)) →
      STTDerives
        (.typing environment context (.secondProjection proof) right)
  | disjunctionLeft {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} {proof : Expr n} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typeFormation environment context left .prop) →
      STTDerives (.typeFormation environment context right .prop) →
      STTDerives (.typing environment context proof left) →
      STTDerives
        (.typing environment context (.disjunctionLeft right proof)
          (.disjunction left right))
  | disjunctionRight {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} {proof : Expr n} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typeFormation environment context left .prop) →
      STTDerives (.typeFormation environment context right .prop) →
      STTDerives (.typing environment context proof right) →
      STTDerives
        (.typing environment context (.disjunctionRight left proof)
          (.disjunction left right))
  | disjunctionElimination {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n}
      {motive : TypeExpr (n + 1)}
      {leftCase rightCase : Expr (n + 1)} {proof : Expr n} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typeFormation environment context left .prop) →
      STTDerives (.typeFormation environment context right .prop) →
      STTDerives
        (.typeFormation environment
          (Context.extend context "disjunction-proof" (.disjunction left right))
          motive .prop) →
      STTDerives
        (.typing environment (Context.extend context "left-proof" left)
          leftCase (disjunctionLeftBranchMotive motive right)) →
      STTDerives
        (.typing environment (Context.extend context "right-proof" right)
          rightCase (disjunctionRightBranchMotive motive left)) →
      STTDerives (.typing environment context proof (.disjunction left right)) →
      STTDerives
        (.typing environment context
          (.disjunctionElim motive leftCase rightCase proof)
          (motiveAt motive proof))
  | implicationIntroduction {n : Nat} {environment : GlobalEnv}
      {context : Context n} {premise conclusion : TypeExpr n}
      {hint : Name} {body : Expr (n + 1)} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typeFormation environment context premise .prop) →
      STTDerives (.typeFormation environment context conclusion .prop) →
      STTDerives
        (.typing environment
          (Context.extend context hint premise) body (weakenType conclusion)) →
      STTDerives
        (.typing environment context (.lambda hint premise body)
          (.implication premise conclusion))
  | implicationElimination {n : Nat} {environment : GlobalEnv}
      {context : Context n} {premise conclusion : TypeExpr n}
      {function argument : Expr n} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typing environment context function
          (.implication premise conclusion)) →
      STTDerives (.typing environment context argument premise) →
      STTDerives
        (.typing environment context (.application function argument)
          conclusion)
  | equivalenceIntroduction {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n}
      {forward backward : Expr n} :
      STTDerives (.contextWF environment context) →
      STTDerives (.typeFormation environment context left .prop) →
      STTDerives (.typeFormation environment context right .prop) →
      STTDerives
        (.typing environment context forward (.implication left right)) →
      STTDerives
        (.typing environment context backward (.implication right left)) →
      STTDerives
        (.typing environment context (.pair forward backward)
          (.equivalence left right))
  | equivalenceLeft {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} {proof : Expr n} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typing environment context proof (.equivalence left right)) →
      STTDerives
        (.typing environment context (.firstProjection proof)
          (.implication left right))
  | equivalenceRight {n : Nat} {environment : GlobalEnv}
      {context : Context n} {left right : TypeExpr n} {proof : Expr n} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typing environment context proof (.equivalence left right)) →
      STTDerives
        (.typing environment context (.secondProjection proof)
          (.implication right left))

  /- Quantification ranges over data types; predicates and elimination motives
     remain Prop-valued. -/
  | universalIntroduction {n : Nat} {environment : GlobalEnv}
      {context : Context n} {domain : TypeExpr n}
      {body : TypeExpr (n + 1)} {hint : Name} {proof : Expr (n + 1)}
      {level : Nat} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typeFormation environment context domain (.type level)) →
      STTDerives
        (.typeFormation environment (Context.extend context hint domain)
          body .prop) →
      STTDerives
        (.typing environment (Context.extend context hint domain) proof body) →
      STTDerives
        (.typing environment context (.lambda hint domain proof)
          (.universal domain body))
  | universalElimination {n : Nat} {environment : GlobalEnv}
      {context : Context n} {domain : TypeExpr n}
      {body : TypeExpr (n + 1)} {function argument : Expr n} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typing environment context function (.universal domain body)) →
      STTDerives (.typing environment context argument domain) →
      STTDerives
        (.typing environment context (.application function argument)
          (substituteTypeTop body argument))
  | existentialIntroduction {n : Nat} {environment : GlobalEnv}
      {context : Context n} {domain : TypeExpr n}
      {body : TypeExpr (n + 1)} {witness proof : Expr n} {level : Nat} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typeFormation environment context domain (.type level)) →
      STTDerives
        (.typeFormation environment
          (Context.extend context "exists-witness" domain) body .prop) →
      STTDerives (.typing environment context witness domain) →
      STTDerives
        (.typing environment context proof (substituteTypeTop body witness)) →
      STTDerives
        (.typing environment context (.pair witness proof)
          (.existential domain body))
  | existentialElimination {n : Nat} {environment : GlobalEnv}
      {context : Context n} {domain : TypeExpr n}
      {body : TypeExpr (n + 1)} {motive : TypeExpr (n + 1)}
      {branch : Expr (n + 2)} {package : Expr n} {level : Nat} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typeFormation environment context domain (.type level)) →
      STTDerives
        (.typeFormation environment
          (Context.extend context "exists-witness" domain) body .prop) →
      STTDerives
        (.typeFormation environment
          (Context.extend context "existential-package" (.existential domain body))
          motive .prop) →
      STTDerives
        (.typing environment
          (Context.extend
            (Context.extend context "exists-witness" domain)
            "exists-proof" body)
          branch (sigmaMotiveAtPair motive (Expr.variable 1) (Expr.variable 0))) →
      STTDerives
        (.typing environment context package (.existential domain body)) →
      STTDerives
        (.typing environment context (sigmaEliminateTerm branch package)
          (sigmaEliminateType motive package))

  /- Prop-valued equality: typed endpoints, reflexivity, and a Prop-only J rule. -/
  | propositionalEqualityReflexivity {n : Nat}
      {environment : GlobalEnv} {context : Context n}
      {carrier : TypeExpr n} {value : Expr n} {level : Nat} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typeFormation environment context carrier (.type level)) →
      STTDerives (.typing environment context value carrier) →
      STTDerives
        (.typing environment context (.reflexivity value)
          (.propositionalEquality carrier value value))
  | propositionalEqualityEliminator {n : Nat}
      {environment : GlobalEnv} {context : Context n}
      {carrier : TypeExpr n} {motive : TypeExpr (n + 3)}
      {base : Expr (n + 1)} {left right witness : Expr n} {level : Nat} :
      STTDerives (.contextWF environment context) →
      STTDerives
        (.typeFormation environment context carrier (.type level)) →
      STTDerives
        (.typeFormation environment
          (propositionalEqualityMotiveContext context carrier) motive .prop) →
      STTDerives
        (.typing environment
          (Context.extend context "equality-left" carrier) base
          (identityMotiveAtRefl motive)) →
      STTDerives (.typing environment context left carrier) →
      STTDerives (.typing environment context right carrier) →
      STTDerives
        (.typing environment context witness
          (.propositionalEquality carrier left right)) →
      STTDerives
        (.typing environment context
          (.identityElim motive base left right witness)
          (identityMotiveAt motive left right witness))

/-- Terms of the source fragment are exactly those admitting an STT derivation. -/
def STTTermFragment {n : Nat} (term : Expr n) : Prop :=
  ∃ environment context type,
    STTDerives (.typing environment context term type)

/-- The source-to-USDT type translation is identity on the common AST. -/
def embedSTTType {n : Nat} (source : TypeExpr n) : TypeExpr n := source

/-- The source-to-USDT term translation is identity on the common AST. -/
def embedSTTTerm {n : Nat} (source : Expr n) : Expr n := source

/-- Typed source fragment represented by an independent source derivation. -/
abbrev STTTypingDerivation {n : Nat} (environment : GlobalEnv)
    (context : Context n) (term : Expr n) (type : TypeExpr n) : Prop :=
  STTDerives (.typing environment context term type)

/--
Rule-by-rule derivation preservation.  This induction is over the independent
STTDerives constructors; no target typing derivation is an input to the theorem.
-/
theorem sttEmbeddingPreservesDerivations {n : Nat} {judgment : Judgment n}
    (source : STTDerives judgment) : Derives judgment := by
  induction source
  case functionFormation nSource environment context domain codomain domainLevel codomainLevel
      hContext hDomain hCodomain ihContext ihDomain ihCodomain =>
    exact Derives.piFormation
      (domainSort := .type domainLevel)
      (codomainSort := .type codomainLevel)
      ihContext ihDomain ihCodomain
  case disjunctionElimination nSource environment context left right motive
      leftCase rightCase proof hContext hLeft hRight hMotive hLeftCase hRightCase hProof
      ihContext ihLeft ihRight ihMotive ihLeftCase ihRightCase ihProof =>
    exact Derives.phase03DisjunctionElimination
      (left := left) (right := right) (motive := motive)
      (leftCase := leftCase) (rightCase := rightCase) (proof := proof)
      ihContext ihLeft ihRight ihMotive ihLeftCase ihRightCase ihProof
  all_goals
    first
    | (apply Derives.sigmaFormation <;> assumption)
    | (apply Derives.phase03TruthIntroduction <;> assumption)
    | (apply Derives.phase03TruthElimination <;> assumption)
    | (apply Derives.phase03FalsityElimination <;> assumption)
    | (apply Derives.phase03ConjunctionIntroduction <;> assumption)
    | (apply Derives.phase03ConjunctionLeft <;> assumption)
    | (apply Derives.phase03ConjunctionRight <;> assumption)
    | (apply Derives.phase03DisjunctionLeft <;> assumption)
    | (apply Derives.phase03DisjunctionRight <;> assumption)
    | (apply Derives.phase03ImplicationIntroduction <;> assumption)
    | (apply Derives.phase03ImplicationElimination <;> assumption)
    | (apply Derives.phase03EquivalenceIntroduction <;> assumption)
    | (apply Derives.phase03EquivalenceLeft <;> assumption)
    | (apply Derives.phase03EquivalenceRight <;> assumption)
    | (apply Derives.phase03UniversalIntroduction <;> assumption)
    | (apply Derives.phase03UniversalElimination <;> assumption)
    | (apply Derives.phase03ExistentialIntroduction <;> assumption)
    | (apply Derives.phase03ExistentialElimination <;> assumption)
    | (apply Derives.phase03PropositionalEqualityReflexivity <;> assumption)
    | (apply Derives.phase03PropositionalEqualityEliminator <;> assumption)
    | (constructor! <;> assumption)

/-- Typing is preserved by the identity embedding of the shared syntax. -/
theorem sttEmbeddingPreservesTyping {n : Nat}
    {environment : GlobalEnv} {context : Context n}
    {term : Expr n} {type : TypeExpr n}
    (source : STTTypingDerivation environment context term type) :
    Derives (.typing environment context
      (embedSTTTerm term) (embedSTTType type)) := by
  exact sttEmbeddingPreservesDerivations source

/-! ## Source computation rules -/

inductive STTComputation : {n : Nat} → Expr n → Expr n → Prop where
  | truthIota {n : Nat} {motive : TypeExpr (n + 1)}
      {truthCase : Expr n} :
      STTComputation (.truthElim motive truthCase .truthIntro) truthCase
  | disjunctionLeftIota {n : Nat} {motive : TypeExpr (n + 1)}
      {leftCase rightCase : Expr (n + 1)} {rightType : TypeExpr n}
      {proof : Expr n} :
      STTComputation
        (.disjunctionElim motive leftCase rightCase
          (.disjunctionLeft rightType proof))
        (substituteTop leftCase proof)
  | disjunctionRightIota {n : Nat} {motive : TypeExpr (n + 1)}
      {leftCase rightCase : Expr (n + 1)} {leftType : TypeExpr n}
      {proof : Expr n} :
      STTComputation
        (.disjunctionElim motive leftCase rightCase
          (.disjunctionRight leftType proof))
        (substituteTop rightCase proof)

/-- The source truth/disjunction computation steps embed into USDT steps. -/
theorem sttEmbeddingPreservesComputation {n : Nat} {source target : Expr n}
    (step : STTComputation source target) :
    Computation (embedSTTTerm source) (embedSTTTerm target) := by
  cases step <;> constructor

/-! ## Explicit logical policy -/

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

end PyProof.Phase03STT
