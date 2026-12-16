import Mirror910.States

/-!
# Kernel-checked omission certificate for N(9, 5, 8) <= 79
Generated from `etv_9_5_8_cert.json` (CB = 6, G = 9, N = 84, budget = 4, rows = 20).
-/

namespace Mirror910

def cert958_states : List State3 := [(0, 0, 0), (1, 0, 0), (1, 1, 0), (2, 0, 0), (1, 1, 1), (2, 1, 0), (3, 0, 0), (2, 1, 1), (2, 2, 0), (3, 1, 0), (4, 0, 0), (2, 2, 1), (3, 1, 1), (3, 2, 0), (4, 1, 0), (5, 0, 0), (2, 2, 2), (3, 2, 1), (3, 3, 0), (4, 1, 1), (4, 2, 0), (5, 1, 0), (6, 0, 0), (3, 2, 2), (3, 3, 1), (4, 2, 1), (4, 3, 0), (5, 1, 1), (5, 2, 0), (6, 1, 0), (3, 3, 2), (4, 2, 2), (4, 3, 1), (4, 4, 0), (5, 2, 1), (5, 3, 0), (6, 1, 1), (6, 2, 0), (3, 3, 3), (4, 3, 2), (4, 4, 1), (5, 2, 2), (5, 3, 1), (5, 4, 0), (6, 2, 1), (6, 3, 0), (4, 3, 3), (4, 4, 2), (5, 3, 2), (5, 4, 1), (5, 5, 0), (6, 2, 2), (6, 3, 1), (6, 4, 0), (4, 4, 3), (5, 3, 3), (5, 4, 2), (5, 5, 1), (6, 3, 2), (6, 4, 1), (6, 5, 0), (4, 4, 4), (5, 4, 3), (5, 5, 2), (6, 3, 3), (6, 4, 2), (6, 5, 1), (6, 6, 0), (5, 4, 4), (5, 5, 3), (6, 4, 3), (6, 5, 2), (6, 6, 1), (5, 5, 4), (6, 4, 4), (6, 5, 3), (6, 6, 2), (5, 5, 5), (6, 5, 4), (6, 6, 3), (6, 5, 5), (6, 6, 4), (6, 6, 5), (6, 6, 6)]

def cert958_rows_0 : List RowCert := [
  RowCert.cycle [0, 4, 7, 12, 19, 27, 36, 29, 22] ⟨[0, 4, 7, 12, 19, 22, 27, 29, 36], 1⟩,
  RowCert.cycle [1, 4, 11, 17, 25, 34, 44, 37, 22] ⟨[1, 4, 11, 17, 22, 25, 34, 37, 44], 1⟩,
  RowCert.cycle [2, 4, 11, 17, 25, 34, 44, 37, 29] ⟨[2, 4, 11, 17, 25, 29, 34, 37, 44], 1⟩,
  RowCert.cycle [2, 4, 16, 23, 31, 41, 51, 37, 29] ⟨[2, 4, 16, 23, 29, 31, 37, 41, 51], 1⟩,
  RowCert.cycle [3, 7, 11, 17, 25, 34, 44, 37, 22] ⟨[3, 7, 11, 17, 22, 25, 34, 37, 44], 1⟩,
  RowCert.cycle [3, 7, 11, 24, 32, 42, 52, 45, 22] ⟨[3, 7, 11, 22, 24, 32, 42, 45, 52], 1⟩,
  RowCert.cycle [5, 7, 16, 30, 39, 48, 58, 45, 29] ⟨[5, 7, 16, 29, 30, 39, 45, 48, 58], 1⟩,
  RowCert.cycle [6, 12, 17, 24, 32, 42, 52, 45, 22] ⟨[6, 12, 17, 22, 24, 32, 42, 45, 52], 1⟩,
  RowCert.cycle [6, 12, 17, 24, 40, 49, 59, 53, 22] ⟨[6, 12, 17, 22, 24, 40, 49, 53, 59], 1⟩,
  RowCert.cycle [8, 11, 16, 30, 39, 48, 58, 45, 37] ⟨[8, 11, 16, 30, 37, 39, 45, 48, 58], 1⟩,
  RowCert.cycle [9, 12, 23, 30, 47, 56, 65, 53, 29] ⟨[9, 12, 23, 29, 30, 47, 53, 56, 65], 1⟩,
  RowCert.cycle [10, 19, 25, 32, 40, 49, 59, 53, 22] ⟨[10, 19, 22, 25, 32, 40, 49, 53, 59], 1⟩,
  RowCert.cycle [14, 19, 31, 39, 47, 56, 65, 53, 29] ⟨[14, 19, 29, 31, 39, 47, 53, 56, 65], 1⟩,
  RowCert.cycle [14, 19, 31, 39, 47, 63, 71, 60, 29] ⟨[14, 19, 29, 31, 39, 47, 60, 63, 71], 1⟩,
  RowCert.cycle [15, 27, 34, 42, 49, 57, 72, 67, 22] ⟨[15, 22, 27, 34, 42, 49, 57, 67, 72], 1⟩,
  RowCert.cycle [21, 27, 34, 42, 49, 57, 72, 67, 29] ⟨[21, 27, 29, 34, 42, 49, 57, 67, 72], 1⟩
]

def cert958_rows_1 : List RowCert := [
  RowCert.cycle [26, 32, 39, 46, 61, 73, 78, 60, 45] ⟨[26, 32, 39, 45, 46, 60, 61, 73, 78], 1⟩,
  RowCert.cycle [33, 40, 47, 54, 61, 73, 78, 60, 53] ⟨[33, 40, 47, 53, 54, 60, 61, 73, 78], 1⟩,
  RowCert.cycle [50, 57, 63, 69, 73, 77, 82, 67, 60] ⟨[50, 57, 60, 63, 67, 69, 73, 77, 82], 1⟩,
  RowCert.cycle [43, 49, 56, 62, 68, 77, 82, 67, 53] ⟨[43, 49, 53, 56, 62, 67, 68, 77, 82], 1⟩
]

def cert958_rows : List RowCert := cert958_rows_0 ++ cert958_rows_1

def cert958_tree : OTree := OTree.branch 22 (OTree.leaf 7 [(0, 4), (1, 3), (4, 1), (6, 2), (7, 1), (8, 2), (9, 3), (11, 2), (12, 1), (14, 3), (16, 1), (17, 2), (18, 4)]) (OTree.branch 29 (OTree.leaf 3 [(0, 1), (2, 1), (3, 1), (5, 1), (6, 1), (9, 1), (10, 1), (11, 1), (13, 1), (15, 2), (17, 1), (18, 1)]) (OTree.leaf 2 [(9, 2), (17, 1), (18, 1), (19, 1)]))

theorem cert958_cat_ok : checkCatalog 6 cert958_states = true := by decide +kernel

theorem cert958_rows_ok_0 : cert958_rows_0.all (checkRowCert 6 9 cert958_states) = true := by decide +kernel
theorem cert958_rows_ok_1 : cert958_rows_1.all (checkRowCert 6 9 cert958_states) = true := by decide +kernel

theorem cert958_rows_ok : cert958_rows.all (checkRowCert 6 9 cert958_states) = true :=
  all_append_of (cert958_rows_ok_0) cert958_rows_ok_1

theorem cert958_tree_ok : checkTree cert958_states.length (cert958_rows.map RowCert.toRow) 4 [0] [] cert958_tree = true := by
  decide +kernel

theorem cert958_ok : checkCert 6 9 4 cert958_states cert958_rows cert958_tree = true :=
  checkCert_of_parts cert958_cat_ok cert958_rows_ok cert958_tree_ok

theorem cert958_bound (X : Finset ErdosSzekeres.Point) (hX : MirrorGen.ETV 9 5 8 X) :
    X.card ≤ 79 :=
  etv_bound_of_cert (CB := 6) (G := 9) (budget := 4) (by decide) cert958_ok X hX

end Mirror910
