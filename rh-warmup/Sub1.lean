import Mathlib.NumberTheory.LSeries.RiemannZeta
open Complex
theorem AlpogeRHSub1.rh_of_right(hz:∀s:ℂ,1/2<s.re→s≠1→ riemannZeta s≠0):RiemannHypothesis:=by
 intro s z t n;by_contra e;rcases lt_or_gt_of_ne e with l|g
 · have a:s≠0:=fun e=>by simp[e,riemannZeta_zero] at z
   have c:=(div_eq_zero_iff.1 (by rwa[←riemannZeta_def_of_ne_zero a])).resolve_right fun h=>by rcases Gammaℝ_eq_zero_iff.1 h with ⟨_|k,rfl⟩;exact a (by simp);exact t ⟨k,by push_cast;ring⟩
   exact hz (1-s) (by simp;linarith) (by simp[a]) (by rw[riemannZeta_def_of_ne_zero (ne_of_apply_ne re (by simp;linarith)),completedRiemannZeta_one_sub,c,zero_div])
 · exact hz s g n z