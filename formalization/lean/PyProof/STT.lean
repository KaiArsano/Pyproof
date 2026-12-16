/-!
# Typed Church-style simple-type fragment and semantic interpretation

This is an intrinsically typed source AST and a Lean semantic model. The Lean
kernel checks the interpreter's types and the beta-semantic equation. It is not a
complete syntax-directed embedding proof into the final USDT derivation system.
-/

namespace PyProof.STT

inductive SimpleTy where
  | individual
  | proposition
  | arrow (domain codomain : SimpleTy)
  deriving DecidableEq, Repr

/-- Interpretation of simple types for an arbitrary individual domain I. -/
def Denote (I : Type) : SimpleTy → Type
  | .individual => I
  | .proposition => Prop
  | .arrow A B => Denote I A → Denote I B

inductive Context where
  | nil
  | snoc (prefix : Context) (type : SimpleTy)

inductive Var : Context → SimpleTy → Type where
  | here {Γ : Context} {A : SimpleTy} :
      Var (Context.snoc Γ A) A
  | there {Γ : Context} {A B : SimpleTy} :
      Var Γ A → Var (Context.snoc Γ B) A

inductive Term : Context → SimpleTy → Type where
  | var {Γ : Context} {A : SimpleTy} : Var Γ A → Term Γ A
  | lam {Γ : Context} {A B : SimpleTy} :
      Term (Context.snoc Γ A) B → Term Γ (.arrow A B)
  | app {Γ : Context} {A B : SimpleTy} :
      Term Γ (.arrow A B) → Term Γ A → Term Γ B
  | truth {Γ : Context} : Term Γ .proposition
  | falsity {Γ : Context} : Term Γ .proposition
  | conjunction {Γ : Context} :
      Term Γ (.arrow .proposition (.arrow .proposition .proposition))
  | disjunction {Γ : Context} :
      Term Γ (.arrow .proposition (.arrow .proposition .proposition))
  | implication {Γ : Context} :
      Term Γ (.arrow .proposition (.arrow .proposition .proposition))
  | negation {Γ : Context} :
      Term Γ (.arrow .proposition .proposition)
  | forallConst {Γ : Context} (A : SimpleTy) :
      Term Γ (.arrow (.arrow A .proposition) .proposition)
  | existsConst {Γ : Context} (A : SimpleTy) :
      Term Γ (.arrow (.arrow A .proposition) .proposition)
  | equalityConst {Γ : Context} (A : SimpleTy) :
      Term Γ (.arrow A (.arrow A .proposition))

/-- Environments follow the same snoc order as contexts. -/
def Env (I : Type) : Context → Type
  | .nil => Unit
  | .snoc Γ A => Env I Γ × Denote I A

def lookup {I : Type} {Γ : Context} {A : SimpleTy} :
    Var Γ A → Env I Γ → Denote I A
  | .here, (_, value) => value
  | .there variable, (environment, _) => lookup variable environment

/-- Denotation of an intrinsically well-typed source term. -/
def interpret {I : Type} {Γ : Context} {A : SimpleTy} :
    Term Γ A → Env I Γ → Denote I A
  | .var variable, environment => lookup variable environment
  | .lam body, environment =>
      fun value => interpret body (environment, value)
  | .app function argument, environment =>
      interpret function environment (interpret argument environment)
  | .truth, _ => True
  | .falsity, _ => False
  | .conjunction, _ => fun p => fun q => p ∧ q
  | .disjunction, _ => fun p => fun q => p ∨ q
  | .implication, _ => fun p => fun q => p → q
  | .negation, _ => fun p => ¬ p
  | .forallConst A, _ =>
      fun predicate => ∀ x : Denote I A, predicate x
  | .existsConst A, _ =>
      fun predicate => ∃ x : Denote I A, predicate x
  | .equalityConst A, _ =>
      fun x => fun y => x = y

/-- Interpretation returns an element of the translation of the source type. -/
theorem interpretationHasTranslatedType {I : Type} {Γ : Context}
    {A : SimpleTy} (term : Term Γ A) (environment : Env I Γ) :
    Denote I A := interpret term environment

/-- β computation is preserved by the semantic interpretation. -/
theorem beta {I : Type} {Γ : Context} {A B : SimpleTy}
    (body : Term (Context.snoc Γ A) B)
    (argument : Term Γ A) (environment : Env I Γ) :
    interpret (Term.app (Term.lam body) argument) environment =
      interpret body (environment, interpret argument environment) := rfl

/-
The following axioms are part of the selected classical extensional-HOL source
profile. They are assumptions, not theorems, and are deliberately named so
Lean's axiom report can identify them.
-/
axiom excludedMiddle : ∀ P : Prop, P ∨ ¬ P

axiom functionExtensionality {A B : Type} {f g : A → B} :
    (∀ x, f x = g x) → f = g

axiom propositionExtensionality {P Q : Prop} :
    (P ↔ Q) → P = Q

end PyProof.STT
