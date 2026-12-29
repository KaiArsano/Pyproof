import PyProof.SourceSTT

/-!
# Phase 03 — source STT/HOL fragment and embedding

The independent source formation and typing derivations, sort-disciplined
fragment grammar, identity translation, preservation proofs, source
computation relation, and logical-policy register are defined in
PyProof.SourceSTT.
-/

namespace PyProof.Phase03STT

/-- The source-to-target term translation is the identity on the shared AST. -/
@[simp] theorem embedSTTTerm_is_identity {n : Nat} (term : PyProof.CoreSyntax.Expr n) :
    embedSTTTerm term = term :=
  rfl

/-- The source-to-target type translation is the identity on the shared AST. -/
@[simp] theorem embedSTTType_is_identity {n : Nat} (type : PyProof.CoreSyntax.TypeExpr n) :
    embedSTTType type = type :=
  rfl

end PyProof.Phase03STT
