import Mathlib.NumberTheory.LSeries.DirichletContinuation
open Complex DirichletCharacter
theorem AlpogeRHSub3.imprimitive_nonvanishing(h:∀(M:ℕ)[NeZero M](ψ:DirichletCharacter ℂ M),ψ.IsPrimitive→∀s:ℂ,1/2<s.re→(ψ≠1∨s≠1)→LFunction ψ s≠0)(N:ℕ)[NeZero N](χ:DirichletCharacter ℂ N)(s:ℂ)(hs:1/2<s.re)(hχs:χ≠1∨s≠1):LFunction χ s≠0:=by
 have:NeZero χ.conductor:=⟨χ.conductor_ne_zero⟩;let ψ:=χ.primitiveCharacter
 have w:=hχs.imp_left fun a (e:ψ=1)=>a (by simpa[ψ,e] using χ.changeLevel_primitiveCharacter.symm)
 rw[←χ.changeLevel_primitiveCharacter,LFunction_changeLevel χ.conductor_dvd_level _ w]
 refine mul_ne_zero (h _ _ χ.primitiveCharacter_isPrimitive s hs w) (Finset.prod_ne_zero_iff.2 fun p hp=>sub_ne_zero.2 fun e=>?_)
 have q:=Nat.prime_of_mem_primeFactors hp;have u:=congrArg (‖·‖) e
 rw[norm_one,norm_mul,norm_natCast_cpow_of_pos q.pos,neg_re] at u
 linarith[(mul_le_of_le_one_left (Real.rpow_nonneg p.cast_nonneg (-s.re)) (ψ.norm_le_one p)).trans_lt (Real.rpow_lt_one_of_one_lt_of_neg (by exact_mod_cast q.one_lt) (by linarith))]