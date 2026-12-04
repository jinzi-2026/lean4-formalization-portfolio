import Mathlib.NumberTheory.LSeries.DirichletContinuation
open Complex DirichletCharacter
theorem AlpogeRHSub2.critLine(h:∀(N:ℕ)[NeZero N](χ:DirichletCharacter ℂ N)(s:ℂ),1/2<s.re→(χ≠1∨s≠1)→LFunction χ s≠0)(N:ℕ)[NeZero N](χ:DirichletCharacter ℂ N)(p:χ.IsPrimitive)(s:ℂ)(a:0<s.re)(b:s.re<1)(z:LFunction χ s=0):s.re=1/2:=by
 by_contra e;rcases lt_or_gt_of_ne e with l|g
 · have q:s≠0:=fun e=>by simp[e] at a
   have c:=(div_eq_zero_iff.1 (by rwa[←LFunction_eq_completed_div_gammaFactor χ s (.inl q)])).resolve_right (by unfold gammaFactor;split_ifs<;>exact Gammaℝ_ne_zero_of_re_pos (by (try simp);linarith))
   have f:=(show χ⁻¹.IsPrimitive by rwa[isPrimitive_def,conductor_inv]).completedLFunction_one_sub s;rw[inv_inv,c,mul_zero] at f
   exact h N χ⁻¹ (1-s) (by simp;linarith) (.inr (by simp[q])) (by rw[LFunction_eq_completed_div_gammaFactor _ _ (.inl (ne_of_apply_ne re (by simp;linarith))),f,zero_div])
 · exact h N χ s g (.inr fun e=>by simp[e] at b) z