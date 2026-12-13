import InterfaceDefinitions
import Mathlib.LinearAlgebra.Matrix.Permanent
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Tactic.NormNum
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem explicit_permanent_bridge (A : Matrix6) :
    scalarPermanent (A 0 0) (A 0 1) (A 0 2) (A 0 3) (A 0 4) (A 0 5) (A 1 0) (A 1 1) (A 1 2) (A 1 3) (A 1 4) (A 1 5) (A 2 0) (A 2 1) (A 2 2) (A 2 3) (A 2 4) (A 2 5) (A 3 0) (A 3 1) (A 3 2) (A 3 3) (A 3 4) (A 3 5) (A 4 0) (A 4 1) (A 4 2) (A 4 3) (A 4 4) (A 4 5) (A 5 0) (A 5 1) (A 5 2) (A 5 3) (A 5 4) (A 5 5) = Matrix.permanent A := by
  classical
  simp (config := { maxSteps := 10000000 }) only [Matrix.permanent, Finset.univ_perm_fin_succ, Finset.sum_map,
    Fintype.sum_prod_type, Fin.sum_univ_succ, Fin.prod_univ_succ,
    Equiv.Perm.decomposeFin_symm_apply_zero,
    Equiv.Perm.decomposeFin_symm_apply_succ, Equiv.coe_toEmbedding]
  norm_num (config := { maxSteps := 10000000 }) [Equiv.Perm.decomposeFin, Equiv.permCongr_def,
    Equiv.Perm.decomposeOption, Equiv.swap_apply_def, scalarPermanent, Fin.succ, Fin.ext_iff]
  all_goals
    have f2 (h : 2 < 6) : (⟨2, h⟩ : Fin 6) = 2 := rfl
    have f3 (h : 3 < 6) : (⟨3, h⟩ : Fin 6) = 3 := rfl
    have f4 (h : 4 < 6) : (⟨4, h⟩ : Fin 6) = 4 := rfl
    have f5 (h : 5 < 6) : (⟨5, h⟩ : Fin 6) = 5 := rfl
    simp only [f2, f3, f4, f5]
    ring

theorem phi_matrix_bridge (A : Matrix6) :
    φ A = (∏ i : Fin 6, ∑ j : Fin 6, A i j) +
      (∏ j : Fin 6, ∑ i : Fin 6, A i j) - Matrix.permanent A := by
  classical
  rw [← explicit_permanent_bridge]
  simp only [φ, scalarPhi, Fin.sum_univ_succ, Fin.prod_univ_succ]
  norm_num [Fin.succ]
  all_goals
    have f2 (h : 2 < 6) : (⟨2, h⟩ : Fin 6) = 2 := rfl
    have f3 (h : 3 < 6) : (⟨3, h⟩ : Fin 6) = 3 := rfl
    have f4 (h : 4 < 6) : (⟨4, h⟩ : Fin 6) = 4 := rfl
    have f5 (h : 5 < 6) : (⟨5, h⟩ : Fin 6) = 5 := rfl
    simp only [f2, f3, f4, f5]
    ring
