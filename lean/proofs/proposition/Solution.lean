-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S1.Recurrence.LucasEvenDescent

open D5.S1.Recurrence.LucasEvenDescent

theorem wishpool_solution : wishpool_target_prop := by
  intro p q m hm hp hmEven hqm _ _ _ _ n
  dsimp only
  intro h0 h1
  let Q := ZMod.unitOfIsCoprime q (Int.isCoprime_iff_gcd_eq_one.mpr hqm)
  let e := entryPoint (p : ZMod m) Q
  let : NeZero m := ⟨hm.ne'⟩
  have he := entry_point_spec (p : ZMod m) Q
  refine ⟨e, ⟨⟨he.1, he.2.1⟩, ?_⟩, ?_⟩
  · intro r hr
    exact he.2.2 r hr.1 hr.2
  · exact conjecture_five_two p q m hm hp hmEven hqm n h0 h1
