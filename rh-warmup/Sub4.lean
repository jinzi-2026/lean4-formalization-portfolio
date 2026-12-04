import Mathlib.NumberTheory.LSeries.DirichletContinuation
open Complex DirichletCharacter
theorem AlpogeRHSub4.claim_strip(h:∀(N:ℕ)[NeZero N](χ:DirichletCharacter ℂ N)(s:ℂ),1/2<s.re→(χ≠1∨s≠1)→LFunction χ s≠0)(N:ℕ)[NeZero N](χ:DirichletCharacter ℂ N)(s:ℂ)(a:0<s.re)(b:s.re<1)(z:LFunction χ s=0):s.re=1/2:=by
 by_contra e;have n:s≠1:=(fun e=>by simp[e] at b);rcases lt_or_gt_of_ne e with l|g
 · have:NeZero χ.conductor:=⟨χ.conductor_ne_zero⟩;let ψ:=χ.primitiveCharacter;have q:s≠0:=fun e=>by simp[e] at a
   have k:=LFunction_changeLevel χ.conductor_dvd_level ψ (.inr n);rw[χ.changeLevel_primitiveCharacter,z] at k
   have p:=(mul_eq_zero.1 k.symm).resolve_right (Finset.prod_ne_zero_iff.2 fun p hp=>sub_ne_zero.2 fun e=>by have r:=Nat.prime_of_mem_primeFactors hp;have u:=congrArg (‖·‖) e;rw[norm_one,norm_mul,norm_natCast_cpow_of_pos r.pos,neg_re] at u;linarith[(mul_le_of_le_one_left (Real.rpow_nonneg p.cast_nonneg (-s.re)) (ψ.norm_le_one p)).trans_lt (Real.rpow_lt_one_of_one_lt_of_neg (by exact_mod_cast r.one_lt) (by linarith))])
   have c:=(div_eq_zero_iff.1 (by rwa[←LFunction_eq_completed_div_gammaFactor ψ s (.inl q)])).resolve_right (by unfold gammaFactor;split_ifs<;>exact Gammaℝ_ne_zero_of_re_pos (by (try simp);linarith))
   have f:=(show ψ⁻¹.IsPrimitive by rw[isPrimitive_def,conductor_inv];exact χ.primitiveCharacter_isPrimitive).completedLFunction_one_sub s;rw[inv_inv,c,mul_zero] at f
   exact h _ ψ⁻¹ (1-s) (by simp;linarith) (.inr (by simp[q])) (by rw[LFunction_eq_completed_div_gammaFactor _ _ (.inl (ne_of_apply_ne re (by simp;linarith))),f,zero_div])
 · exact h N χ s g (.inr n) z