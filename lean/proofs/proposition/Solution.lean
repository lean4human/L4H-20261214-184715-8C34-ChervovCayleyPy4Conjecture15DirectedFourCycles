import Target

theorem c8c34_vertex_eq (x : List Bool) (h : chervovFourVertex 0 6 x) :
    x = List.replicate 6 true := by
  obtain ⟨hlen, hcount⟩ := h
  rw [List.eq_replicate_iff]
  refine ⟨hlen, ?_⟩
  intro b hb
  have hf : false ∉ x := List.count_eq_zero.mp hcount
  cases b with
  | false => exact absurd hb hf
  | true => rfl

theorem c8c34_formula : chervovFourFormula 0 6 = 1 := by decide

theorem c8c34_diam (left : Bool) : 0 ∈ chervovFourDiameterBounds left 0 6 := by
  intro x y hx hy
  show y = x
  rw [c8c34_vertex_eq x hx, c8c34_vertex_eq y hy]

theorem c8c34_center (left : Bool) : 0 ∈ chervovFourCenterBounds left 0 6 := by
  intro y hy
  show y = chervovFourCenter 0 6
  rw [c8c34_vertex_eq y hy]
  rfl

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  rintro ⟨left, h | h⟩
  · have hl := h 0 6 (by norm_num) (by norm_num)
    rw [c8c34_formula] at hl
    have := hl.2 (c8c34_diam left)
    omega
  · have hl := h 0 6 (by norm_num) (by norm_num)
    rw [c8c34_formula] at hl
    have := hl.2 (c8c34_center left)
    omega
