/-!
# Common USDT syntax skeleton

This file represents the proposed common syntax. It intentionally does not define
typing rules, reduction, conversion, or runtime-evidence validity.
-/

namespace PyProof.CoreSyntax

inductive SortTag where
  | prop
  | type (level : Nat)

mutual
  inductive TypeExpr where
    | variable (index : Nat)
    | universe (level : Nat)
    | proposition
    | pi (domain : TypeExpr) (codomain : TypeExpr)
    | sigma (domain : TypeExpr) (codomain : TypeExpr)
    | identity (carrier : TypeExpr) (left : Expr) (right : Expr)
    | empty
    | unit
    | bool
    | nat
    | list (element : TypeExpr)
    | vector (element : TypeExpr) (length : Expr)
    | dynamic
    | descriptor
    | evidence (value : Expr) (target : TypeExpr)

  inductive Expr where
    | variable (index : Nat)
    | lambda (domain : TypeExpr) (body : Expr)
    | application (function : Expr) (argument : Expr)
    | pair (first second : Expr)
    | firstProjection (pair : Expr)
    | secondProjection (pair : Expr)
    | reflexivity
    | truth
    | falsity
    | conditional (condition yesBranch noBranch : Expr)
    | dynamicPackage (declaredType : TypeExpr) (value : Expr)
    | typeOf (value : Expr)
    | typeTest (value : Expr) (target : TypeExpr)
    | cast (value : Expr) (target : TypeExpr)
    | raise (exception : Expr)
end

abbrev Context := List TypeExpr

/-- Data representation of judgment families listed in the Phase 01 specification. -/
inductive Judgment where
  | contextWellFormed (context : Context)
  | formation (context : Context) (type : TypeExpr) (sort : SortTag)
  | typing (context : Context) (term : Expr) (type : TypeExpr)
  | typeDefinitionalEquality (context : Context) (left right : TypeExpr) (sort : Sort)
  | termDefinitionalEquality (context : Context) (left right : Expr) (type : TypeExpr)
  | propositionProof (context : Context) (proof proposition : Expr)
  | pureStep (before after : Expr)
  | dynamicCompatibility (left right : TypeExpr)
  | runtimeEvidence (context : Context) (value : Expr) (type : TypeExpr) (evidence : Expr)

end PyProof.CoreSyntax
