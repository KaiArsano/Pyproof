import Std

/-!
# Phase 01: common USDT syntax and structural judgments

This module defines a context-indexed syntax and the interfaces of the common
judgment families. It deliberately does not implement the full calculus rules
for universes, propositions, dynamic operations, evaluation, or conversion.
Those rules are allocated to later mathematical phases.

Lean is a research checker for this artifact. It is not the PyProof product
kernel. The module introduces no new trusted axioms or proof placeholders.
-/

namespace PyProof.CoreSyntax

abbrev Name := String

inductive UniverseSort where
  | prop
  | type (level : Nat)
  deriving DecidableEq, Repr

inductive GlobalName where
  | typeName (name : Name)
  | termName (name : Name)
  deriving DecidableEq, Repr

inductive BuiltinTypeTag where
  | integer
  | boolean
  | string
  | other (name : Name)
  deriving DecidableEq, Repr

inductive DynamicFailureKind where
  | failedCast
  | failedRefinement
  | invalidDescriptor
  deriving DecidableEq, Repr

inductive ResourceFailureKind where
  | allocation
  | interrupted
  | resourceLimit
  deriving DecidableEq, Repr

/-!
The two syntactic categories are mutually inductive. A type expression may
contain a term used as a type; the formation judgment, not the AST constructor,
decides whether that term actually has a sort.
-/
mutual
  inductive TypeExpr : Nat → Type where
    | global {n : Nat} (name : Name) : TypeExpr n
    | sort {n : Nat} (sort : UniverseSort) : TypeExpr n
    | term {n : Nat} (value : Expr n) : TypeExpr n
    | pi {n : Nat} (domain : TypeExpr n) (codomain : TypeExpr (n + 1)) :
        TypeExpr n
    | sigma {n : Nat} (domain : TypeExpr n) (codomain : TypeExpr (n + 1)) :
        TypeExpr n
    | identity {n : Nat} (carrier : TypeExpr n)
        (left right : Expr n) : TypeExpr n
    | emptyType {n : Nat} : TypeExpr n
    | unitType {n : Nat} : TypeExpr n
    | boolType {n : Nat} : TypeExpr n
    | integerType {n : Nat} : TypeExpr n
    | naturalType {n : Nat} : TypeExpr n
    | listType {n : Nat} (element : TypeExpr n) : TypeExpr n
    | vectorType {n : Nat} (element : TypeExpr n) (length : Expr n) :
        TypeExpr n
    | truth {n : Nat} : TypeExpr n
    | falsity {n : Nat} : TypeExpr n
    | conjunction {n : Nat} (left right : TypeExpr n) : TypeExpr n
    | disjunction {n : Nat} (left right : TypeExpr n) : TypeExpr n
    | implication {n : Nat} (premise conclusion : TypeExpr n) : TypeExpr n
    | equivalence {n : Nat} (left right : TypeExpr n) : TypeExpr n
    | universal {n : Nat} (domain : TypeExpr n)
        (body : TypeExpr (n + 1)) : TypeExpr n
    | existential {n : Nat} (domain : TypeExpr n)
        (body : TypeExpr (n + 1)) : TypeExpr n
    | propositionalEquality {n : Nat} (carrier : TypeExpr n)
        (left right : Expr n) : TypeExpr n
    | dynamicType {n : Nat} : TypeExpr n
    | descriptorType {n : Nat} : TypeExpr n
    | evidenceType {n : Nat} (subject : Expr n) (target : TypeExpr n) :
        TypeExpr n

  inductive Expr : Nat → Type where
    | variable {n : Nat} (index : Fin n) : Expr n
    | global {n : Nat} (name : Name) : Expr n
    | lambda {n : Nat} (hint : Name) (domain : TypeExpr n)
        (body : Expr (n + 1)) : Expr n
    | application {n : Nat} (function argument : Expr n) : Expr n
    | letIn {n : Nat} (hint : Name) (value : Expr n)
        (body : Expr (n + 1)) : Expr n
    | pair {n : Nat} (first second : Expr n) : Expr n
    | firstProjection {n : Nat} (pair : Expr n) : Expr n
    | secondProjection {n : Nat} (pair : Expr n) : Expr n
    | reflexivity {n : Nat} (value : Expr n) : Expr n
    | identityElim {n : Nat} (motive : TypeExpr (n + 3))
        (base : Expr (n + 1)) (left right witness : Expr n) : Expr n
    | unitLiteral {n : Nat} : Expr n
    | unitElim {n : Nat} (motive : TypeExpr (n + 1))
        (unitCase : Expr n) (value : Expr n) : Expr n
    | naturalZero {n : Nat} : Expr n
    | naturalSucc {n : Nat} (predecessor : Expr n) : Expr n
    | naturalElim {n : Nat} (motive : TypeExpr (n + 1))
        (zeroCase : Expr n) (succCase : Expr (n + 2))
        (value : Expr n) : Expr n
    | listNil {n : Nat} (element : TypeExpr n) : Expr n
    | listCons {n : Nat} (element : TypeExpr n)
        (head tail : Expr n) : Expr n
    | listElim {n : Nat} (element : TypeExpr n)
        (motive : TypeExpr (n + 1)) (nilCase : Expr n)
        (consCase : Expr (n + 3)) (value : Expr n) : Expr n
    | vectorNil {n : Nat} (element : TypeExpr n) : Expr n
    | vectorCons {n : Nat} (element : TypeExpr n)
        (head tail : Expr n) : Expr n
    | vectorElim {n : Nat} (element : TypeExpr n)
        (motive : TypeExpr (n + 2)) (nilCase : Expr n)
        (consCase : Expr (n + 4)) (value : Expr n) : Expr n
    | truthIntro {n : Nat} : Expr n
    | truthElim {n : Nat} (motive : TypeExpr (n + 1))
        (truthCase : Expr n) (proof : Expr n) : Expr n
    | emptyElim {n : Nat} (target : TypeExpr n)
        (impossible : Expr n) : Expr n
    | disjunctionLeft {n : Nat} (rightType : TypeExpr n)
        (proof : Expr n) : Expr n
    | disjunctionRight {n : Nat} (leftType : TypeExpr n)
        (proof : Expr n) : Expr n
    | disjunctionElim {n : Nat} (motive : TypeExpr (n + 1))
        (leftCase rightCase : Expr (n + 1)) (proof : Expr n) : Expr n
    | trueLiteral {n : Nat} : Expr n
    | falseLiteral {n : Nat} : Expr n
    | conditional {n : Nat} (condition yesBranch noBranch : Expr n) :
        Expr n
    | integerLiteral {n : Nat} (value : Int) : Expr n
    | integerAddition {n : Nat} (left right : Expr n) : Expr n
    | dynamicPack {n : Nat} (declaredType : TypeExpr n)
        (value : Expr n) : Expr n
    | descriptorOf {n : Nat} (value : Expr n) : Expr n
    | dynamicTypeTest {n : Nat} (value : Expr n) (target : TypeExpr n) :
        Expr n
    | exactBuiltinTypeTest {n : Nat} (value : Expr n)
        (target : BuiltinTypeTag) : Expr n
    | dynamicCast {n : Nat} (value : Expr n) (target : TypeExpr n) :
        Expr n
    | evidenceToken {n : Nat} (subject : Expr n)
        (target : TypeExpr n) (descriptor : Expr n) : Expr n
    | raise {n : Nat} (exception : Expr n) : Expr n
end

/-- Syntactic values are the terminal expressions admitted by the core value grammar. -/
inductive SyntacticValue : {n : Nat} → Expr n → Prop where
  | lambda {n : Nat} (hint : Name) (domain : TypeExpr n)
      (body : Expr (n + 1)) :
      SyntacticValue (Expr.lambda hint domain body)
  | unitLiteral {n : Nat} : SyntacticValue (Expr.unitLiteral)
  | naturalZero {n : Nat} : SyntacticValue (Expr.naturalZero)
  | naturalSucc {n : Nat} {predecessor : Expr n} :
      SyntacticValue predecessor →
      SyntacticValue (Expr.naturalSucc predecessor)
  | listNil {n : Nat} {element : TypeExpr n} :
      SyntacticValue (Expr.listNil element)
  | listCons {n : Nat} {element : TypeExpr n}
      {head tail : Expr n} :
      SyntacticValue head →
      SyntacticValue tail →
      SyntacticValue (Expr.listCons element head tail)
  | vectorNil {n : Nat} {element : TypeExpr n} :
      SyntacticValue (Expr.vectorNil element)
  | vectorCons {n : Nat} {element : TypeExpr n}
      {head tail : Expr n} :
      SyntacticValue head →
      SyntacticValue tail →
      SyntacticValue (Expr.vectorCons element head tail)
  | truthIntro {n : Nat} : SyntacticValue (Expr.truthIntro)
  | disjunctionLeft {n : Nat} {rightType : TypeExpr n}
      {proof : Expr n} :
      SyntacticValue proof →
      SyntacticValue (Expr.disjunctionLeft rightType proof)
  | disjunctionRight {n : Nat} {leftType : TypeExpr n}
      {proof : Expr n} :
      SyntacticValue proof →
      SyntacticValue (Expr.disjunctionRight leftType proof)
  | trueLiteral {n : Nat} : SyntacticValue (Expr.trueLiteral)
  | falseLiteral {n : Nat} : SyntacticValue (Expr.falseLiteral)
  | integerLiteral {n : Nat} (value : Int) :
      SyntacticValue (Expr.integerLiteral value)
  | pair {n : Nat} {first second : Expr n} :
      SyntacticValue first →
      SyntacticValue second →
      SyntacticValue (Expr.pair first second)
  | reflexivity {n : Nat} {value : Expr n} :
      SyntacticValue value →
      SyntacticValue (Expr.reflexivity value)
  | dynamicPack {n : Nat} {declaredType : TypeExpr n} {value : Expr n} :
      SyntacticValue value →
      SyntacticValue (Expr.dynamicPack declaredType value)
  | descriptorOf {n : Nat} {value : Expr n} :
      SyntacticValue value →
      SyntacticValue (Expr.descriptorOf value)
  | evidenceToken {n : Nat} {subject : Expr n} {target : TypeExpr n}
      {descriptor : Expr n} :
      SyntacticValue subject →
      SyntacticValue descriptor →
      SyntacticValue (Expr.evidenceToken subject target descriptor)

/-- A runtime value packages an expression together with evidence that it is syntactic value. -/
structure Value (n : Nat) where
  expression : Expr n
  isValue : SyntacticValue expression

/-- Lift a variable rho under one binder. -/
def liftRenaming {n m : Nat} (rho : Fin n → Fin m) :
    Fin (n + 1) → Fin (m + 1)
  | ⟨0, _⟩ => 0
  | ⟨Nat.succ k, hk⟩ =>
      Fin.succ (rho ⟨k, Nat.lt_of_succ_lt_succ hk⟩)

mutual
  /-- Rename every free local variable in a type expression. -/
  def renameType {n m : Nat} (rho : Fin n → Fin m) :
      TypeExpr n → TypeExpr m
    | .global name => .global name
    | .sort sort => .sort sort
    | .term value => .term (renameExpr rho value)
    | .pi domain codomain =>
        .pi (renameType rho domain)
          (renameType (liftRenaming rho) codomain)
    | .sigma domain codomain =>
        .sigma (renameType rho domain)
          (renameType (liftRenaming rho) codomain)
    | .identity carrier left right =>
        .identity (renameType rho carrier)
          (renameExpr rho left) (renameExpr rho right)
    | .emptyType => .emptyType
    | .unitType => .unitType
    | .boolType => .boolType
    | .integerType => .integerType
    | .naturalType => .naturalType
    | .listType element => .listType (renameType rho element)
    | .vectorType element length =>
        .vectorType (renameType rho element) (renameExpr rho length)
    | .truth => .truth
    | .falsity => .falsity
    | .conjunction left right =>
        .conjunction (renameType rho left) (renameType rho right)
    | .disjunction left right =>
        .disjunction (renameType rho left) (renameType rho right)
    | .implication premise conclusion =>
        .implication (renameType rho premise)
          (renameType rho conclusion)
    | .equivalence left right =>
        .equivalence (renameType rho left) (renameType rho right)
    | .universal domain body =>
        .universal (renameType rho domain)
          (renameType (liftRenaming rho) body)
    | .existential domain body =>
        .existential (renameType rho domain)
          (renameType (liftRenaming rho) body)
    | .propositionalEquality carrier left right =>
        .propositionalEquality (renameType rho carrier)
          (renameExpr rho left) (renameExpr rho right)
    | .dynamicType => .dynamicType
    | .descriptorType => .descriptorType
    | .evidenceType subject target =>
        .evidenceType (renameExpr rho subject) (renameType rho target)

  /-- Rename every free local variable in a term expression. -/
  def renameExpr {n m : Nat} (rho : Fin n → Fin m) :
      Expr n → Expr m
    | .variable index => .variable (rho index)
    | .global name => .global name
    | .lambda hint domain body =>
        .lambda hint (renameType rho domain)
          (renameExpr (liftRenaming rho) body)
    | .application function argument =>
        .application (renameExpr rho function) (renameExpr rho argument)
    | .letIn hint value body =>
        .letIn hint (renameExpr rho value)
          (renameExpr (liftRenaming rho) body)
    | .pair first second =>
        .pair (renameExpr rho first) (renameExpr rho second)
    | .firstProjection pair => .firstProjection (renameExpr rho pair)
    | .secondProjection pair => .secondProjection (renameExpr rho pair)
    | .reflexivity value => .reflexivity (renameExpr rho value)
    | .identityElim motive base left right witness =>
        .identityElim
          (renameType
            (liftRenaming (liftRenaming (liftRenaming rho))) motive)
          (renameExpr (liftRenaming rho) base)
          (renameExpr rho left) (renameExpr rho right)
          (renameExpr rho witness)
    | .unitLiteral => .unitLiteral
    | .unitElim motive unitCase value =>
        .unitElim (renameType (liftRenaming rho) motive)
          (renameExpr rho unitCase) (renameExpr rho value)
    | .naturalZero => .naturalZero
    | .naturalSucc predecessor => .naturalSucc (renameExpr rho predecessor)
    | .naturalElim motive zeroCase succCase value =>
        .naturalElim (renameType (liftRenaming rho) motive)
          (renameExpr rho zeroCase)
          (renameExpr (liftRenaming (liftRenaming rho)) succCase)
          (renameExpr rho value)
    | .listNil element => .listNil (renameType rho element)
    | .listCons element head tail =>
        .listCons (renameType rho element)
          (renameExpr rho head) (renameExpr rho tail)
    | .listElim element motive nilCase consCase value =>
        .listElim (renameType rho element)
          (renameType (liftRenaming rho) motive)
          (renameExpr rho nilCase)
          (renameExpr (liftRenaming (liftRenaming (liftRenaming rho))) consCase)
          (renameExpr rho value)
    | .vectorNil element => .vectorNil (renameType rho element)
    | .vectorCons element head tail =>
        .vectorCons (renameType rho element)
          (renameExpr rho head) (renameExpr rho tail)
    | .vectorElim element motive nilCase consCase value =>
        .vectorElim (renameType rho element)
          (renameType (liftRenaming (liftRenaming rho)) motive)
          (renameExpr rho nilCase)
          (renameExpr
            (liftRenaming (liftRenaming (liftRenaming (liftRenaming rho))))
            consCase)
          (renameExpr rho value)
    | .truthIntro => .truthIntro
    | .truthElim motive truthCase proof =>
        .truthElim (renameType (liftRenaming rho) motive)
          (renameExpr rho truthCase) (renameExpr rho proof)
    | .emptyElim target impossible =>
        .emptyElim (renameType rho target) (renameExpr rho impossible)
    | .disjunctionLeft rightType proof =>
        .disjunctionLeft (renameType rho rightType) (renameExpr rho proof)
    | .disjunctionRight leftType proof =>
        .disjunctionRight (renameType rho leftType) (renameExpr rho proof)
    | .disjunctionElim motive leftCase rightCase proof =>
        .disjunctionElim (renameType (liftRenaming rho) motive)
          (renameExpr (liftRenaming rho) leftCase)
          (renameExpr (liftRenaming rho) rightCase)
          (renameExpr rho proof)
    | .trueLiteral => .trueLiteral
    | .falseLiteral => .falseLiteral
    | .conditional condition yesBranch noBranch =>
        .conditional (renameExpr rho condition)
          (renameExpr rho yesBranch) (renameExpr rho noBranch)
    | .integerLiteral value => .integerLiteral value
    | .integerAddition left right =>
        .integerAddition (renameExpr rho left) (renameExpr rho right)
    | .dynamicPack declaredType value =>
        .dynamicPack (renameType rho declaredType) (renameExpr rho value)
    | .descriptorOf value => .descriptorOf (renameExpr rho value)
    | .dynamicTypeTest value target =>
        .dynamicTypeTest (renameExpr rho value) (renameType rho target)
    | .exactBuiltinTypeTest value target =>
        .exactBuiltinTypeTest (renameExpr rho value) target
    | .dynamicCast value target =>
        .dynamicCast (renameExpr rho value) (renameType rho target)
    | .evidenceToken subject target descriptor =>
        .evidenceToken (renameExpr rho subject)
          (renameType rho target) (renameExpr rho descriptor)
    | .raise exception => .raise (renameExpr rho exception)
end

/-- Lift a term substitution under one binder. -/
def liftSubstitution {n m : Nat} (substitution : Fin n → Expr m) :
    Fin (n + 1) → Expr (m + 1)
  | ⟨0, _⟩ => Expr.variable 0
  | ⟨Nat.succ k, hk⟩ =>
      renameExpr (fun index => Fin.succ index)
        (substitution ⟨k, Nat.lt_of_succ_lt_succ hk⟩)

mutual
  /-- Capture-avoiding substitution through a type expression. -/
  def substituteType {n m : Nat} (substitution : Fin n → Expr m) :
      TypeExpr n → TypeExpr m
    | .global name => .global name
    | .sort sort => .sort sort
    | .term value => .term (substituteExpr substitution value)
    | .pi domain codomain =>
        .pi (substituteType substitution domain)
          (substituteType (liftSubstitution substitution) codomain)
    | .sigma domain codomain =>
        .sigma (substituteType substitution domain)
          (substituteType (liftSubstitution substitution) codomain)
    | .identity carrier left right =>
        .identity (substituteType substitution carrier)
          (substituteExpr substitution left) (substituteExpr substitution right)
    | .emptyType => .emptyType
    | .unitType => .unitType
    | .boolType => .boolType
    | .integerType => .integerType
    | .naturalType => .naturalType
    | .listType element => .listType (substituteType substitution element)
    | .vectorType element length =>
        .vectorType (substituteType substitution element)
          (substituteExpr substitution length)
    | .truth => .truth
    | .falsity => .falsity
    | .conjunction left right =>
        .conjunction (substituteType substitution left)
          (substituteType substitution right)
    | .disjunction left right =>
        .disjunction (substituteType substitution left)
          (substituteType substitution right)
    | .implication premise conclusion =>
        .implication (substituteType substitution premise)
          (substituteType substitution conclusion)
    | .equivalence left right =>
        .equivalence (substituteType substitution left)
          (substituteType substitution right)
    | .universal domain body =>
        .universal (substituteType substitution domain)
          (substituteType (liftSubstitution substitution) body)
    | .existential domain body =>
        .existential (substituteType substitution domain)
          (substituteType (liftSubstitution substitution) body)
    | .propositionalEquality carrier left right =>
        .propositionalEquality (substituteType substitution carrier)
          (substituteExpr substitution left) (substituteExpr substitution right)
    | .dynamicType => .dynamicType
    | .descriptorType => .descriptorType
    | .evidenceType subject target =>
        .evidenceType (substituteExpr substitution subject)
          (substituteType substitution target)

  /-- Capture-avoiding substitution through a term expression. -/
  def substituteExpr {n m : Nat} (substitution : Fin n → Expr m) :
      Expr n → Expr m
    | .variable index => substitution index
    | .global name => .global name
    | .lambda hint domain body =>
        .lambda hint (substituteType substitution domain)
          (substituteExpr (liftSubstitution substitution) body)
    | .application function argument =>
        .application (substituteExpr substitution function)
          (substituteExpr substitution argument)
    | .letIn hint value body =>
        .letIn hint (substituteExpr substitution value)
          (substituteExpr (liftSubstitution substitution) body)
    | .pair first second =>
        .pair (substituteExpr substitution first) (substituteExpr substitution second)
    | .firstProjection pair =>
        .firstProjection (substituteExpr substitution pair)
    | .secondProjection pair =>
        .secondProjection (substituteExpr substitution pair)
    | .reflexivity value => .reflexivity (substituteExpr substitution value)
    | .identityElim motive base left right witness =>
        .identityElim
          (substituteType
            (liftSubstitution (liftSubstitution (liftSubstitution substitution)))
            motive)
          (substituteExpr (liftSubstitution substitution) base)
          (substituteExpr substitution left) (substituteExpr substitution right)
          (substituteExpr substitution witness)
    | .unitLiteral => .unitLiteral
    | .unitElim motive unitCase value =>
        .unitElim (substituteType (liftSubstitution substitution) motive)
          (substituteExpr substitution unitCase)
          (substituteExpr substitution value)
    | .naturalZero => .naturalZero
    | .naturalSucc predecessor =>
        .naturalSucc (substituteExpr substitution predecessor)
    | .naturalElim motive zeroCase succCase value =>
        .naturalElim (substituteType (liftSubstitution substitution) motive)
          (substituteExpr substitution zeroCase)
          (substituteExpr
            (liftSubstitution (liftSubstitution substitution)) succCase)
          (substituteExpr substitution value)
    | .listNil element => .listNil (substituteType substitution element)
    | .listCons element head tail =>
        .listCons (substituteType substitution element)
          (substituteExpr substitution head) (substituteExpr substitution tail)
    | .listElim element motive nilCase consCase value =>
        .listElim (substituteType substitution element)
          (substituteType (liftSubstitution substitution) motive)
          (substituteExpr substitution nilCase)
          (substituteExpr
            (liftSubstitution (liftSubstitution (liftSubstitution substitution)))
            consCase)
          (substituteExpr substitution value)
    | .vectorNil element => .vectorNil (substituteType substitution element)
    | .vectorCons element head tail =>
        .vectorCons (substituteType substitution element)
          (substituteExpr substitution head) (substituteExpr substitution tail)
    | .vectorElim element motive nilCase consCase value =>
        .vectorElim (substituteType substitution element)
          (substituteType (liftSubstitution (liftSubstitution substitution)) motive)
          (substituteExpr substitution nilCase)
          (substituteExpr
            (liftSubstitution (liftSubstitution (liftSubstitution
              (liftSubstitution substitution))))
            consCase)
          (substituteExpr substitution value)
    | .truthIntro => .truthIntro
    | .truthElim motive truthCase proof =>
        .truthElim (substituteType (liftSubstitution substitution) motive)
          (substituteExpr substitution truthCase)
          (substituteExpr substitution proof)
    | .emptyElim target impossible =>
        .emptyElim (substituteType substitution target)
          (substituteExpr substitution impossible)
    | .disjunctionLeft rightType proof =>
        .disjunctionLeft (substituteType substitution rightType)
          (substituteExpr substitution proof)
    | .disjunctionRight leftType proof =>
        .disjunctionRight (substituteType substitution leftType)
          (substituteExpr substitution proof)
    | .disjunctionElim motive leftCase rightCase proof =>
        .disjunctionElim (substituteType (liftSubstitution substitution) motive)
          (substituteExpr (liftSubstitution substitution) leftCase)
          (substituteExpr (liftSubstitution substitution) rightCase)
          (substituteExpr substitution proof)
    | .trueLiteral => .trueLiteral
    | .falseLiteral => .falseLiteral
    | .conditional condition yesBranch noBranch =>
        .conditional (substituteExpr substitution condition)
          (substituteExpr substitution yesBranch) (substituteExpr substitution noBranch)
    | .integerLiteral value => .integerLiteral value
    | .integerAddition left right =>
        .integerAddition (substituteExpr substitution left)
          (substituteExpr substitution right)
    | .dynamicPack declaredType value =>
        .dynamicPack (substituteType substitution declaredType)
          (substituteExpr substitution value)
    | .descriptorOf value => .descriptorOf (substituteExpr substitution value)
    | .dynamicTypeTest value target =>
        .dynamicTypeTest (substituteExpr substitution value)
          (substituteType substitution target)
    | .exactBuiltinTypeTest value target =>
        .exactBuiltinTypeTest (substituteExpr substitution value) target
    | .dynamicCast value target =>
        .dynamicCast (substituteExpr substitution value) (substituteType substitution target)
    | .evidenceToken subject target descriptor =>
        .evidenceToken (substituteExpr substitution subject)
          (substituteType substitution target) (substituteExpr substitution descriptor)
    | .raise exception => .raise (substituteExpr substitution exception)
end

/-- Standard weakening rho from depth n to depth n+1. -/
def weakenType {n : Nat} (type : TypeExpr n) : TypeExpr (n + 1) :=
  renameType (fun index => Fin.succ index) type

/-- Standard weakening rho from depth n to depth n+1. -/
def weakenExpr {n : Nat} (term : Expr n) : Expr (n + 1) :=
  renameExpr (fun index => Fin.succ index) term

/-- Substitute a term for the newest variable in an expression body. -/
def topSubstitution {n : Nat} (value : Expr n) : Fin (n + 1) → Expr n
  | ⟨0, _⟩ => value
  | ⟨Nat.succ k, hk⟩ =>
      Expr.variable ⟨k, Nat.lt_of_succ_lt_succ hk⟩

def substituteTop {n : Nat} (body : Expr (n + 1)) (value : Expr n) : Expr n :=
  substituteExpr (topSubstitution value) body

def substituteTypeTop {n : Nat} (body : TypeExpr (n + 1))
    (value : Expr n) : TypeExpr n :=
  substituteType (topSubstitution value) body

/-- A local context has n variable slots; each declaration type is in its prefix. -/
inductive Context : Nat → Type where
  | empty : Context 0
  | extend {n : Nat} (prior : Context n) (hint : Name)
      (domain : TypeExpr n) : Context (n + 1)

/-- Lookup returns an older declaration type weakened into the current context. -/
inductive ContextLookup : {n : Nat} → Context n → Fin n → TypeExpr n → Prop where
  | here {n : Nat} {prior : Context n} {hint : Name}
      {domain : TypeExpr n} :
      ContextLookup (Context.extend prior hint domain) 0 (weakenType domain)
  | there {n : Nat} {prior : Context n} {hint : Name}
      {newDomain : TypeExpr n} {index : Fin n} {domain : TypeExpr n} :
      ContextLookup prior index domain →
      ContextLookup (Context.extend prior hint newDomain) (Fin.succ index)
        (weakenType domain)

/-- Finite evaluation outcomes; divergence is an infinite execution, not a result. -/
inductive RuntimeResult (n : Nat) where
  | value (result : Value n)
  | exception (exception : Expr n)
  | dynamicFailure (kind : DynamicFailureKind)
  | resourceFailure (kind : ResourceFailureKind)

/-- Global declarations are closed over the local context. -/
inductive Declaration where
  | typeParameter (name : Name) (sort : UniverseSort) (sourceRef : String)
  | typeDefinition (name : Name) (sort : UniverseSort) (body : TypeExpr 0)
  | termParameter (name : Name) (type : TypeExpr 0) (sourceRef : String)
  | definition (name : Name) (type : TypeExpr 0) (value : Expr 0)
  | assumption (name : Name) (type : TypeExpr 0) (assumptionId : String)
  | theorem (name : Name) (proposition : TypeExpr 0) (proof : Expr 0)

def Declaration.globalName : Declaration → GlobalName
  | .typeParameter name _ _ => .typeName name
  | .typeDefinition name _ _ => .typeName name
  | .termParameter name _ _ => .termName name
  | .definition name _ _ => .termName name
  | .assumption name _ _ => .termName name
  | .theorem name _ _ => .termName name

abbrev GlobalEnv := List Declaration

def declaredGlobalNames (environment : GlobalEnv) : List GlobalName :=
  environment.map Declaration.globalName


/--
Lookup for global type names. The environment is newest-first. The skip rule
can pass a declaration only when its namespace-qualified name differs, so a
matching declaration cannot be bypassed in favour of an older one.
-/
inductive TypeNameLookup : GlobalEnv → Name → UniverseSort → Prop where
  | typeParameterHead {environment : GlobalEnv} {name : Name}
      {sort : UniverseSort} {sourceRef : String} :
      TypeNameLookup
        (Declaration.typeParameter name sort sourceRef :: environment)
        name sort
  | typeDefinitionHead {environment : GlobalEnv} {name : Name}
      {sort : UniverseSort} {body : TypeExpr 0} :
      TypeNameLookup
        (Declaration.typeDefinition name sort body :: environment)
        name sort
  | skipHead {environment : GlobalEnv} {name : Name}
      {sort : UniverseSort} (head : Declaration) :
      head.globalName ≠ GlobalName.typeName name →
      TypeNameLookup environment name sort →
      TypeNameLookup (head :: environment) name sort

/--
Lookup for global term names. Its result is the closed type recorded in the
declaration; theorem declarations are term names whose declared type is their
proposition.
-/
inductive TermNameLookup : GlobalEnv → Name → TypeExpr 0 → GlobalEnv → Prop where
  | termParameterHead {environment : GlobalEnv} {name : Name}
      {type : TypeExpr 0} {sourceRef : String} :
      TermNameLookup
        (Declaration.termParameter name type sourceRef :: environment)
        name type environment
  | definitionHead {environment : GlobalEnv} {name : Name}
      {type : TypeExpr 0} {value : Expr 0} :
      TermNameLookup
        (Declaration.definition name type value :: environment)
        name type environment
  | assumptionHead {environment : GlobalEnv} {name : Name}
      {type : TypeExpr 0} {assumptionId : String} :
      TermNameLookup
        (Declaration.assumption name type assumptionId :: environment)
        name type environment
  | theoremHead {environment : GlobalEnv} {name : Name}
      {proposition : TypeExpr 0} {proof : Expr 0} :
      TermNameLookup
        (Declaration.theorem name proposition proof :: environment)
        name proposition environment
  | skipHead {environment declaredIn : GlobalEnv} {name : Name}
      {type : TypeExpr 0} (head : Declaration) :
      head.globalName ≠ GlobalName.termName name →
      TermNameLookup environment name type declaredIn →
      TermNameLookup (head :: environment) name type declaredIn

/-- A closed declaration type is weakened into any local context by renaming. -/
def weakenClosedType {n : Nat} (type : TypeExpr 0) : TypeExpr n :=
  renameType Fin.elim0 type

/--
All judgment families share the same syntax, global environment, and local
context. The fields are interfaces for phase-specific relations; this structure
does not axiomatize those relations or supply their inference rules.
-/
structure JudgmentFamily where
  sortWellFormed : UniverseSort → Prop
  typeFormation : ∀ {n : Nat}, GlobalEnv → Context n →
    TypeExpr n → UniverseSort → Prop
  typing : ∀ {n : Nat}, GlobalEnv → Context n → Expr n → TypeExpr n → Prop
  isProposition : ∀ {n : Nat}, GlobalEnv → Context n → TypeExpr n → Prop
  typeDefinitionalEquality : ∀ {n : Nat}, GlobalEnv → Context n →
    TypeExpr n → TypeExpr n → UniverseSort → Prop
  termDefinitionalEquality : ∀ {n : Nat}, GlobalEnv → Context n →
    Expr n → Expr n → TypeExpr n → Prop
  pureStep : ∀ {n : Nat}, GlobalEnv → Expr n → Expr n → Prop
  evaluation : ∀ {n : Nat}, GlobalEnv → Context n →
    Expr n → RuntimeResult n → Prop
  dynamicCompatibility : ∀ {n : Nat}, GlobalEnv → Context n →
    TypeExpr n → TypeExpr n → Prop
  runtimeRefinement : ∀ {n : Nat}, GlobalEnv → Context n →
    Expr n → TypeExpr n → Prop
  runtimeEvidenceValidity : ∀ {n : Nat}, GlobalEnv → Context n →
    Expr n → Expr n → TypeExpr n → Prop
  refinedTyping : ∀ {n : Nat}, GlobalEnv → Context n →
    Expr n → Expr n → TypeExpr n → Prop
  /-- Global type names are formed by lookup in the shared declaration environment. -/
  globalTypeFormation :
    ∀ {n : Nat} (environment : GlobalEnv) (context : Context n)
      (name : Name) (sort : UniverseSort),
      TypeNameLookup environment name sort →
      sortWellFormed sort ∧
        typeFormation environment context (TypeExpr.global name) sort
  /-- A global term has the closed type recorded by term-name lookup. -/
  globalTermTyping :
    ∀ {n : Nat} (environment : GlobalEnv) (context : Context n)
      (name : Name) (type : TypeExpr 0) (declaredIn : GlobalEnv),
      TermNameLookup environment name type declaredIn →
      (∃ sort, sortWellFormed sort ∧
        typeFormation environment context (weakenClosedType type) sort) →
      typing environment context (Expr.global name) (weakenClosedType type)

/-- A proof is an ordinarily typed term whose type is recognized as a proposition. -/
def ProofJudgment (J : JudgmentFamily) (environment : GlobalEnv)
    {n : Nat} (context : Context n) (proof : Expr n)
    (proposition : TypeExpr n) : Prop :=
  J.isProposition environment context proposition ∧
  J.typing environment context proof proposition

inductive ContextWellFormed (J : JudgmentFamily) (environment : GlobalEnv) :
    {n : Nat} → Context n → Prop where
  | empty : ContextWellFormed J environment Context.empty
  | extend {n : Nat} {prior : Context n} {hint : Name}
      {domain : TypeExpr n} {sort : UniverseSort} :
      ContextWellFormed J environment prior →
      J.sortWellFormed sort →
      J.typeFormation environment prior domain sort →
      ContextWellFormed J environment (Context.extend prior hint domain)

inductive DeclarationWellFormed (J : JudgmentFamily) (environment : GlobalEnv) :
    Declaration → Prop where
  | typeParameter {name : Name} {sort : UniverseSort} {sourceRef : String} :
      J.sortWellFormed sort →
      sourceRef.length > 0 →
      DeclarationWellFormed J environment
        (Declaration.typeParameter name sort sourceRef)
  | typeDefinition {name : Name} {sort : UniverseSort}
      {body : TypeExpr 0} :
      J.sortWellFormed sort →
      J.typeFormation environment Context.empty body sort →
      DeclarationWellFormed J environment
        (Declaration.typeDefinition name sort body)
  | termParameter {name : Name} {type : TypeExpr 0} {sourceRef : String} :
      (∃ sort, J.sortWellFormed sort ∧
        J.typeFormation environment Context.empty type sort) →
      sourceRef.length > 0 →
      DeclarationWellFormed J environment
        (Declaration.termParameter name type sourceRef)
  | definition {name : Name} {type : TypeExpr 0} {value : Expr 0} :
      (∃ sort, J.sortWellFormed sort ∧
        J.typeFormation environment Context.empty type sort) →
      J.typing environment Context.empty value type →
      DeclarationWellFormed J environment
        (Declaration.definition name type value)
  | assumption {name : Name} {type : TypeExpr 0} {assumptionId : String} :
      (∃ sort, J.sortWellFormed sort ∧
        J.typeFormation environment Context.empty type sort) →
      assumptionId.length > 0 →
      DeclarationWellFormed J environment
        (Declaration.assumption name type assumptionId)
  | theorem {name : Name} {proposition : TypeExpr 0} {proof : Expr 0} :
      (∃ sort, J.sortWellFormed sort ∧
        J.typeFormation environment Context.empty proposition sort) →
      J.isProposition environment Context.empty proposition →
      J.typing environment Context.empty proof proposition →
      DeclarationWellFormed J environment
        (Declaration.theorem name proposition proof)

inductive EnvironmentWellFormed (J : JudgmentFamily) : GlobalEnv → Prop where
  | empty : EnvironmentWellFormed J []
  | extend {environment : GlobalEnv} {declaration : Declaration} :
      EnvironmentWellFormed J environment →
      declaration.globalName ∉ declaredGlobalNames environment →
      DeclarationWellFormed J environment declaration →
      EnvironmentWellFormed J (declaration :: environment)


/-- A type-name lookup in a well-formed environment returns a declared well-formed sort. -/
theorem typeNameLookupSortWellFormed
    (J : JudgmentFamily) {environment : GlobalEnv} {name : Name}
    {sort : UniverseSort}
    (hEnvironment : EnvironmentWellFormed J environment)
    (hLookup : TypeNameLookup environment name sort) :
    J.sortWellFormed sort := by
  induction hLookup with
  | typeParameterHead =>
      cases hEnvironment with
      | extend _ _ hDeclaration =>
          cases hDeclaration with
          | typeParameter hSort _ => exact hSort
  | typeDefinitionHead =>
      cases hEnvironment with
      | extend _ _ hDeclaration =>
          cases hDeclaration with
          | typeDefinition hSort _ => exact hSort
  | skipHead _ _ _ ih =>
      cases hEnvironment with
      | extend hPrior _ _ => exact ih hPrior

/-- A term-name lookup returns a type formed in the environment preceding its declaration. -/
theorem termNameLookupTypeWellFormed
    (J : JudgmentFamily) {environment declaredIn : GlobalEnv} {name : Name}
    {type : TypeExpr 0}
    (hEnvironment : EnvironmentWellFormed J environment)
    (hLookup : TermNameLookup environment name type declaredIn) :
    ∃ sort, J.sortWellFormed sort ∧
      J.typeFormation declaredIn Context.empty type sort := by
  induction hLookup with
  | termParameterHead =>
      cases hEnvironment with
      | extend _ _ hDeclaration =>
          cases hDeclaration with
          | termParameter hType _ => exact hType
  | definitionHead =>
      cases hEnvironment with
      | extend _ _ hDeclaration =>
          cases hDeclaration with
          | definition hType _ => exact hType
  | assumptionHead =>
      cases hEnvironment with
      | extend _ _ hDeclaration =>
          cases hDeclaration with
          | assumption hType _ => exact hType
  | theoremHead =>
      cases hEnvironment with
      | extend _ _ hDeclaration =>
          cases hDeclaration with
          | «theorem» hType _ _ => exact hType
  | skipHead _ _ _ ih =>
      cases hEnvironment with
      | extend hPrior _ _ => exact ih hPrior

/-
Global-name formation and typing are mandatory fields of JudgmentFamily above.
They therefore cannot be omitted from a concrete instance of the unified
judgment interface. The term rule explicitly retains formation of the weakened
closed declared type as a premise; M017 remains necessary to derive that premise
uniformly for arbitrary contexts.
-/
/-- A type-formation judgment carries checked environment and context premises. -/
def WellFormedTypeFormationJudgment (J : JudgmentFamily) (environment : GlobalEnv)
    {n : Nat} (context : Context n) (type : TypeExpr n) : Prop :=
  EnvironmentWellFormed J environment ∧
  ContextWellFormed J environment context ∧
  ∃ sort, J.sortWellFormed sort ∧
    J.typeFormation environment context type sort

/-- A typing judgment carries context validity and formation of its result type. -/
def WellFormedTypingJudgment (J : JudgmentFamily) (environment : GlobalEnv)
    {n : Nat} (context : Context n) (term : Expr n) (type : TypeExpr n) : Prop :=
  EnvironmentWellFormed J environment ∧
  ContextWellFormed J environment context ∧
  ∃ sort, J.sortWellFormed sort ∧
    J.typeFormation environment context type sort ∧
    J.typing environment context term type

/-- A proof judgment additionally requires proposition recognition. -/
def WellFormedProofJudgment (J : JudgmentFamily) (environment : GlobalEnv)
    {n : Nat} (context : Context n) (proof : Expr n)
    (proposition : TypeExpr n) : Prop :=
  EnvironmentWellFormed J environment ∧
  ContextWellFormed J environment context ∧
  ∃ sort, J.sortWellFormed sort ∧
    J.typeFormation environment context proposition sort ∧
    J.isProposition environment context proposition ∧
    J.typing environment context proof proposition

/-- Evaluation is relative to checked global and local environments. -/
def WellFormedEvaluationJudgment (J : JudgmentFamily) (environment : GlobalEnv)
    {n : Nat} (context : Context n) (term : Expr n) (result : RuntimeResult n) :
    Prop :=
  EnvironmentWellFormed J environment ∧
  ContextWellFormed J environment context ∧
  J.evaluation environment context term result

/-- Compatibility is a relation between formed types, never an equality coercion. -/
def WellFormedDynamicCompatibilityJudgment (J : JudgmentFamily)
    (environment : GlobalEnv) {n : Nat} (context : Context n)
    (left right : TypeExpr n) : Prop :=
  EnvironmentWellFormed J environment ∧
  ContextWellFormed J environment context ∧
  (∃ leftSort rightSort,
    J.sortWellFormed leftSort ∧ J.sortWellFormed rightSort ∧
    J.typeFormation environment context left leftSort ∧
    J.typeFormation environment context right rightSort) ∧
  J.dynamicCompatibility environment context left right

/-- Runtime evidence validity is separate from proposition proof typing. -/
def WellFormedEvidenceJudgment (J : JudgmentFamily) (environment : GlobalEnv)
    {n : Nat} (context : Context n) (evidence subject : Expr n)
    (target : TypeExpr n) : Prop :=
  EnvironmentWellFormed J environment ∧
  ContextWellFormed J environment context ∧
  J.runtimeEvidenceValidity environment context evidence subject target

/-- Refined typing requires separately validated evidence; observation alone is insufficient. -/
def WellFormedRefinedTypingJudgment (J : JudgmentFamily)
    (environment : GlobalEnv) {n : Nat} (context : Context n)
    (term evidence : Expr n) (target : TypeExpr n) : Prop :=
  EnvironmentWellFormed J environment ∧
  ContextWellFormed J environment context ∧
  J.runtimeEvidenceValidity environment context evidence term target ∧
  J.refinedTyping environment context term evidence target

/-- Type conversion is distinct from propositional equality and logical equivalence. -/
def WellFormedTypeEqualityJudgment (J : JudgmentFamily)
    (environment : GlobalEnv) {n : Nat} (context : Context n)
    (left right : TypeExpr n) (sort : UniverseSort) : Prop :=
  EnvironmentWellFormed J environment ∧
  ContextWellFormed J environment context ∧
  J.sortWellFormed sort ∧
  J.typeFormation environment context left sort ∧
  J.typeFormation environment context right sort ∧
  J.typeDefinitionalEquality environment context left right sort

/-- Term conversion requires both terms to have the same type. -/
def WellFormedTermEqualityJudgment (J : JudgmentFamily)
    (environment : GlobalEnv) {n : Nat} (context : Context n)
    (left right : Expr n) (type : TypeExpr n) (sort : UniverseSort) : Prop :=
  EnvironmentWellFormed J environment ∧
  ContextWellFormed J environment context ∧
  J.sortWellFormed sort ∧
  J.typeFormation environment context type sort ∧
  J.typing environment context left type ∧
  J.typing environment context right type ∧
  J.termDefinitionalEquality environment context left right type

/-- Structural part of USDT-M001: a derivable typing judgment is well formed. -/
theorem usdtM001_typingJudgmentIsWellFormed
    (J : JudgmentFamily) (environment : GlobalEnv) {n : Nat}
    (context : Context n) (term : Expr n) (type : TypeExpr n)
    (sort : UniverseSort)
    (hEnvironment : EnvironmentWellFormed J environment)
    (hContext : ContextWellFormed J environment context)
    (hSort : J.sortWellFormed sort)
    (hFormation : J.typeFormation environment context type sort)
    (hTyping : J.typing environment context term type) :
    WellFormedTypingJudgment J environment context term type := by
  exact ⟨hEnvironment, hContext, ⟨sort, hSort, hFormation, hTyping⟩⟩

/-- Structural part of USDT-M001: a proof judgment is a well-formed typing judgment. -/
theorem usdtM001_proofJudgmentIsWellFormed
    (J : JudgmentFamily) (environment : GlobalEnv) {n : Nat}
    (context : Context n) (proof : Expr n) (proposition : TypeExpr n)
    (sort : UniverseSort)
    (hEnvironment : EnvironmentWellFormed J environment)
    (hContext : ContextWellFormed J environment context)
    (hSort : J.sortWellFormed sort)
    (hFormation : J.typeFormation environment context proposition sort)
    (hProposition : J.isProposition environment context proposition)
    (hProof : J.typing environment context proof proposition) :
    WellFormedProofJudgment J environment context proof proposition := by
  exact ⟨hEnvironment, hContext,
    ⟨sort, hSort, hFormation, hProposition, hProof⟩⟩

/-- USDT-M024: a valid context extension preserves context well-formedness. -/
theorem usdtM024_contextExtensionPreservesWF
    (J : JudgmentFamily) (environment : GlobalEnv) {n : Nat}
    (prior : Context n) (hint : Name) (domain : TypeExpr n)
    (sort : UniverseSort)
    (hPrior : ContextWellFormed J environment prior)
    (hSort : J.sortWellFormed sort)
    (hDomain : J.typeFormation environment prior domain sort) :
    ContextWellFormed J environment (Context.extend prior hint domain) := by
  exact ContextWellFormed.extend hPrior hSort hDomain

/-- Older variable lookup is preserved under context extension with a shifted index. -/
theorem usdtM024_contextLookupWeakening
    {n : Nat} {prior : Context n} {index : Fin n} {type : TypeExpr n}
    (hLookup : ContextLookup prior index type) (hint : Name)
    (newDomain : TypeExpr n) :
    ContextLookup (Context.extend prior hint newDomain) (Fin.succ index)
      (weakenType type) := by
  exact ContextLookup.there hLookup

/-- A definition declaration is well formed from formation and typing premises. -/
theorem usdtM024_definitionDeclarationFormation
    (J : JudgmentFamily) (environment : GlobalEnv) (name : Name)
    (type : TypeExpr 0) (value : Expr 0)
    (hType : ∃ sort, J.sortWellFormed sort ∧
      J.typeFormation environment Context.empty type sort)
    (hValue : J.typing environment Context.empty value type) :
    DeclarationWellFormed J environment (Declaration.definition name type value) := by
  exact DeclarationWellFormed.definition hType hValue

/-- A theorem declaration requires a formed proposition and a typed proof term. -/
theorem usdtM024_theoremDeclarationFormation
    (J : JudgmentFamily) (environment : GlobalEnv) (name : Name)
    (proposition : TypeExpr 0) (proof : Expr 0)
    (hType : ∃ sort, J.sortWellFormed sort ∧
      J.typeFormation environment Context.empty proposition sort)
    (hProposition : J.isProposition environment Context.empty proposition)
    (hProof : J.typing environment Context.empty proof proposition) :
    DeclarationWellFormed J environment
      (Declaration.theorem name proposition proof) := by
  exact DeclarationWellFormed.theorem hType hProposition hProof

/-- A type parameter requires a declared sort and provenance reference. -/
theorem usdtM024_typeParameterFormation
    (J : JudgmentFamily) (environment : GlobalEnv) (name : Name)
    (sort : UniverseSort) (sourceRef : String)
    (hSort : J.sortWellFormed sort) (hSource : sourceRef.length > 0) :
    DeclarationWellFormed J environment
      (Declaration.typeParameter name sort sourceRef) := by
  exact DeclarationWellFormed.typeParameter hSort hSource

/-- A type definition must form at its declared sort in the prior environment. -/
theorem usdtM024_typeDefinitionFormation
    (J : JudgmentFamily) (environment : GlobalEnv) (name : Name)
    (sort : UniverseSort) (body : TypeExpr 0)
    (hSort : J.sortWellFormed sort)
    (hBody : J.typeFormation environment Context.empty body sort) :
    DeclarationWellFormed J environment
      (Declaration.typeDefinition name sort body) := by
  exact DeclarationWellFormed.typeDefinition hSort hBody

/-- A term parameter requires a formed type and provenance reference. -/
theorem usdtM024_termParameterFormation
    (J : JudgmentFamily) (environment : GlobalEnv) (name : Name)
    (type : TypeExpr 0) (sourceRef : String)
    (hType : ∃ sort, J.sortWellFormed sort ∧
      J.typeFormation environment Context.empty type sort)
    (hSource : sourceRef.length > 0) :
    DeclarationWellFormed J environment
      (Declaration.termParameter name type sourceRef) := by
  exact DeclarationWellFormed.termParameter hType hSource

/-- A registered assumption requires a formed type and explicit register identity. -/
theorem usdtM024_assumptionFormation
    (J : JudgmentFamily) (environment : GlobalEnv) (name : Name)
    (type : TypeExpr 0) (assumptionId : String)
    (hType : ∃ sort, J.sortWellFormed sort ∧
      J.typeFormation environment Context.empty type sort)
    (hId : assumptionId.length > 0) :
    DeclarationWellFormed J environment
      (Declaration.assumption name type assumptionId) := by
  exact DeclarationWellFormed.assumption hType hId

/-- Fresh extension of a well-formed environment by a well-formed declaration. -/
theorem usdtM024_environmentExtensionPreservesWF
    (J : JudgmentFamily) (environment : GlobalEnv) (declaration : Declaration)
    (hEnvironment : EnvironmentWellFormed J environment)
    (hFresh : declaration.globalName ∉ declaredGlobalNames environment)
    (hDeclaration : DeclarationWellFormed J environment declaration) :
    EnvironmentWellFormed J (declaration :: environment) := by
  exact EnvironmentWellFormed.extend hEnvironment hFresh hDeclaration

end PyProof.CoreSyntax
