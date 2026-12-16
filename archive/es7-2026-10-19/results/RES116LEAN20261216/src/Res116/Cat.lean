import CompactChecker.Fcat2650

/-! Binary trie catalog `fcatRes116` extending `fcat2650` with rows 2650..2655
(`Lo(16)`, `Lo*(16)`, `F(20)`, `R5a(14)`, `R5b(14)`, `R5c(14)`). -/

set_option maxRecDepth 100000

namespace Res116
theorem wf_node {n b : ℕ} {l r : CompactChecker.FCat} :
    (CompactChecker.FCat.node l r).wf n b = true ↔ l.wf n b = true ∧ r.wf n b = true := by
  simp [CompactChecker.FCat.wf]
end Res116

namespace CompactChecker
noncomputable def fcatRes116_r2652 : FCat := FCat.row [17, 25, 33, 34, 43, 44, 45, 53, 54, 55, 56, 64, 65, 66, 67, 68, 74, 75, 76, 77, 78, 79, 85, 86, 87, 88, 89, 90, 91, 95, 96, 97, 98, 99, 100, 101, 104, 105, 106, 107, 108, 109, 110, 111, 113, 114, 115, 116, 117, 118, 119, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153] 20 (codeL 131072 [17, 25, 33, 34, 43, 44, 45, 53, 54, 55, 56, 64, 65, 66, 67, 68, 74, 75, 76, 77, 78, 79, 85, 86, 87, 88, 89, 90, 91, 95, 96, 97, 98, 99, 100, 101, 104, 105, 106, 107, 108, 109, 110, 111, 113, 114, 115, 116, 117, 118, 119, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153])
noncomputable def fcatRes116_n00111010010 : FCat := FCat.node fcat2650_r604 fcatRes116_r2652
noncomputable def fcatRes116_n0011101001 : FCat := FCat.node fcatRes116_n00111010010 fcat2650_r1628
noncomputable def fcatRes116_n001110100 : FCat := FCat.node fcat2650_n0011101000 fcatRes116_n0011101001
noncomputable def fcatRes116_n00111010 : FCat := FCat.node fcatRes116_n001110100 fcat2650_n001110101
noncomputable def fcatRes116_n0011101 : FCat := FCat.node fcatRes116_n00111010 fcat2650_n00111011
noncomputable def fcatRes116_n001110 : FCat := FCat.node fcat2650_n0011100 fcatRes116_n0011101
noncomputable def fcatRes116_n00111 : FCat := FCat.node fcatRes116_n001110 fcat2650_n001111
noncomputable def fcatRes116_n0011 : FCat := FCat.node fcat2650_n00110 fcatRes116_n00111
noncomputable def fcatRes116_n001 : FCat := FCat.node fcat2650_n0010 fcatRes116_n0011
noncomputable def fcatRes116_n00 : FCat := FCat.node fcat2650_n000 fcatRes116_n001
noncomputable def fcatRes116_r2650 : FCat := FCat.row [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 18, 19, 20, 21, 22, 23, 24, 26, 27, 28, 29, 30, 31, 32, 35, 36, 37, 38, 39, 40, 41, 42, 46, 47, 48, 49, 50, 51, 52, 57, 58, 59, 60, 61, 62, 63, 69, 70, 71, 72, 73, 80, 81, 82, 83, 84, 92, 93, 94, 102, 103, 112, 120] 16 (codeL 131072 [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 18, 19, 20, 21, 22, 23, 24, 26, 27, 28, 29, 30, 31, 32, 35, 36, 37, 38, 39, 40, 41, 42, 46, 47, 48, 49, 50, 51, 52, 57, 58, 59, 60, 61, 62, 63, 69, 70, 71, 72, 73, 80, 81, 82, 83, 84, 92, 93, 94, 102, 103, 112, 120])
noncomputable def fcatRes116_n01011010010 : FCat := FCat.node fcat2650_r602 fcatRes116_r2650
noncomputable def fcatRes116_n0101101001 : FCat := FCat.node fcatRes116_n01011010010 fcat2650_r1626
noncomputable def fcatRes116_n010110100 : FCat := FCat.node fcat2650_n0101101000 fcatRes116_n0101101001
noncomputable def fcatRes116_n01011010 : FCat := FCat.node fcatRes116_n010110100 fcat2650_n010110101
noncomputable def fcatRes116_n0101101 : FCat := FCat.node fcatRes116_n01011010 fcat2650_n01011011
noncomputable def fcatRes116_n010110 : FCat := FCat.node fcat2650_n0101100 fcatRes116_n0101101
noncomputable def fcatRes116_n01011 : FCat := FCat.node fcatRes116_n010110 fcat2650_n010111
noncomputable def fcatRes116_n0101 : FCat := FCat.node fcat2650_n01010 fcatRes116_n01011
noncomputable def fcatRes116_n010 : FCat := FCat.node fcat2650_n0100 fcatRes116_n0101
noncomputable def fcatRes116_r2654 : FCat := FCat.row [0, 1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 14, 15, 16, 17, 19, 21, 22, 23, 24, 25, 28, 29, 31, 32, 33, 34, 38, 40, 41, 42, 44, 45, 48, 51, 52, 54, 55, 56, 61, 63, 66, 67, 68, 73, 76, 78, 79, 84, 88, 90, 98, 100, 109, 117] 14 (codeL 131072 [0, 1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 13, 14, 15, 16, 17, 19, 21, 22, 23, 24, 25, 28, 29, 31, 32, 33, 34, 38, 40, 41, 42, 44, 45, 48, 51, 52, 54, 55, 56, 61, 63, 66, 67, 68, 73, 76, 78, 79, 84, 88, 90, 98, 100, 109, 117])
noncomputable def fcatRes116_n01111010010 : FCat := FCat.node fcat2650_r606 fcatRes116_r2654
noncomputable def fcatRes116_n0111101001 : FCat := FCat.node fcatRes116_n01111010010 fcat2650_r1630
noncomputable def fcatRes116_n011110100 : FCat := FCat.node fcat2650_n0111101000 fcatRes116_n0111101001
noncomputable def fcatRes116_n01111010 : FCat := FCat.node fcatRes116_n011110100 fcat2650_n011110101
noncomputable def fcatRes116_n0111101 : FCat := FCat.node fcatRes116_n01111010 fcat2650_n01111011
noncomputable def fcatRes116_n011110 : FCat := FCat.node fcat2650_n0111100 fcatRes116_n0111101
noncomputable def fcatRes116_n01111 : FCat := FCat.node fcatRes116_n011110 fcat2650_n011111
noncomputable def fcatRes116_n0111 : FCat := FCat.node fcat2650_n01110 fcatRes116_n01111
noncomputable def fcatRes116_n011 : FCat := FCat.node fcat2650_n0110 fcatRes116_n0111
noncomputable def fcatRes116_n01 : FCat := FCat.node fcatRes116_n010 fcatRes116_n011
noncomputable def fcatRes116_n0 : FCat := FCat.node fcatRes116_n00 fcatRes116_n01
noncomputable def fcatRes116_r2653 : FCat := FCat.row [17, 25, 33, 34, 43, 44, 45, 53, 54, 55, 56, 64, 65, 66, 67, 68, 74, 75, 76, 77, 78, 79, 85, 86, 87, 88, 89, 90, 95, 96, 97, 98, 99, 100, 104, 105, 106, 107, 108, 109, 113, 114, 115, 116, 117, 121, 122, 123, 124, 128, 129, 130, 134, 135, 140, 144] 14 (codeL 131072 [17, 25, 33, 34, 43, 44, 45, 53, 54, 55, 56, 64, 65, 66, 67, 68, 74, 75, 76, 77, 78, 79, 85, 86, 87, 88, 89, 90, 95, 96, 97, 98, 99, 100, 104, 105, 106, 107, 108, 109, 113, 114, 115, 116, 117, 121, 122, 123, 124, 128, 129, 130, 134, 135, 140, 144])
noncomputable def fcatRes116_n10111010010 : FCat := FCat.node fcat2650_r605 fcatRes116_r2653
noncomputable def fcatRes116_n1011101001 : FCat := FCat.node fcatRes116_n10111010010 fcat2650_r1629
noncomputable def fcatRes116_n101110100 : FCat := FCat.node fcat2650_n1011101000 fcatRes116_n1011101001
noncomputable def fcatRes116_n10111010 : FCat := FCat.node fcatRes116_n101110100 fcat2650_n101110101
noncomputable def fcatRes116_n1011101 : FCat := FCat.node fcatRes116_n10111010 fcat2650_n10111011
noncomputable def fcatRes116_n101110 : FCat := FCat.node fcat2650_n1011100 fcatRes116_n1011101
noncomputable def fcatRes116_n10111 : FCat := FCat.node fcatRes116_n101110 fcat2650_n101111
noncomputable def fcatRes116_n1011 : FCat := FCat.node fcat2650_n10110 fcatRes116_n10111
noncomputable def fcatRes116_n101 : FCat := FCat.node fcat2650_n1010 fcatRes116_n1011
noncomputable def fcatRes116_n10 : FCat := FCat.node fcat2650_n100 fcatRes116_n101
noncomputable def fcatRes116_r2651 : FCat := FCat.row [7, 12, 18, 20, 26, 27, 30, 35, 36, 37, 39, 43, 46, 47, 49, 50, 53, 57, 58, 59, 60, 62, 64, 65, 69, 70, 71, 72, 74, 75, 77, 80, 81, 82, 83, 85, 86, 87, 89, 92, 93, 94, 95, 96, 97, 99, 102, 103, 104, 105, 106, 107, 108, 112, 113, 114, 115, 116, 120, 121, 122, 123, 124, 128, 129, 130, 134, 135, 140, 144] 16 (codeL 131072 [7, 12, 18, 20, 26, 27, 30, 35, 36, 37, 39, 43, 46, 47, 49, 50, 53, 57, 58, 59, 60, 62, 64, 65, 69, 70, 71, 72, 74, 75, 77, 80, 81, 82, 83, 85, 86, 87, 89, 92, 93, 94, 95, 96, 97, 99, 102, 103, 104, 105, 106, 107, 108, 112, 113, 114, 115, 116, 120, 121, 122, 123, 124, 128, 129, 130, 134, 135, 140, 144])
noncomputable def fcatRes116_n11011010010 : FCat := FCat.node fcat2650_r603 fcatRes116_r2651
noncomputable def fcatRes116_n1101101001 : FCat := FCat.node fcatRes116_n11011010010 fcat2650_r1627
noncomputable def fcatRes116_n110110100 : FCat := FCat.node fcat2650_n1101101000 fcatRes116_n1101101001
noncomputable def fcatRes116_n11011010 : FCat := FCat.node fcatRes116_n110110100 fcat2650_n110110101
noncomputable def fcatRes116_n1101101 : FCat := FCat.node fcatRes116_n11011010 fcat2650_n11011011
noncomputable def fcatRes116_n110110 : FCat := FCat.node fcat2650_n1101100 fcatRes116_n1101101
noncomputable def fcatRes116_n11011 : FCat := FCat.node fcatRes116_n110110 fcat2650_n110111
noncomputable def fcatRes116_n1101 : FCat := FCat.node fcat2650_n11010 fcatRes116_n11011
noncomputable def fcatRes116_n110 : FCat := FCat.node fcat2650_n1100 fcatRes116_n1101
noncomputable def fcatRes116_r2655 : FCat := FCat.row [43, 53, 64, 65, 74, 75, 77, 85, 86, 87, 89, 95, 96, 97, 99, 104, 105, 106, 107, 108, 110, 113, 114, 115, 116, 118, 121, 122, 123, 124, 125, 126, 128, 129, 130, 131, 132, 134, 135, 136, 137, 138, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153] 14 (codeL 131072 [43, 53, 64, 65, 74, 75, 77, 85, 86, 87, 89, 95, 96, 97, 99, 104, 105, 106, 107, 108, 110, 113, 114, 115, 116, 118, 121, 122, 123, 124, 125, 126, 128, 129, 130, 131, 132, 134, 135, 136, 137, 138, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153])
noncomputable def fcatRes116_n11111010010 : FCat := FCat.node fcat2650_r607 fcatRes116_r2655
noncomputable def fcatRes116_n1111101001 : FCat := FCat.node fcatRes116_n11111010010 fcat2650_r1631
noncomputable def fcatRes116_n111110100 : FCat := FCat.node fcat2650_n1111101000 fcatRes116_n1111101001
noncomputable def fcatRes116_n11111010 : FCat := FCat.node fcatRes116_n111110100 fcat2650_n111110101
noncomputable def fcatRes116_n1111101 : FCat := FCat.node fcatRes116_n11111010 fcat2650_n11111011
noncomputable def fcatRes116_n111110 : FCat := FCat.node fcat2650_n1111100 fcatRes116_n1111101
noncomputable def fcatRes116_n11111 : FCat := FCat.node fcatRes116_n111110 fcat2650_n111111
noncomputable def fcatRes116_n1111 : FCat := FCat.node fcat2650_n11110 fcatRes116_n11111
noncomputable def fcatRes116_n111 : FCat := FCat.node fcat2650_n1110 fcatRes116_n1111
noncomputable def fcatRes116_n11 : FCat := FCat.node fcatRes116_n110 fcatRes116_n111
noncomputable def fcatRes116_n1 : FCat := FCat.node fcatRes116_n10 fcatRes116_n11
noncomputable def fcatRes116 : FCat := FCat.node fcatRes116_n0 fcatRes116_n1
theorem fcatRes116W.o_fcat2650_n0 : fcat2650_n0.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0 fcat2650_n1).wf 154 131072 = true from fcat2650_wf)).1
theorem fcatRes116W.o_fcat2650_n00 : fcat2650_n00.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n00 fcat2650_n01).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0)).1
theorem fcatRes116W.o_fcat2650_n000 : fcat2650_n000.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n000 fcat2650_n001).wf 154 131072 = true from fcatRes116W.o_fcat2650_n00)).1
theorem fcatRes116W.o_fcat2650_n001 : fcat2650_n001.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n000 fcat2650_n001).wf 154 131072 = true from fcatRes116W.o_fcat2650_n00)).2
theorem fcatRes116W.o_fcat2650_n0010 : fcat2650_n0010.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0010 fcat2650_n0011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n001)).1
theorem fcatRes116W.o_fcat2650_n0011 : fcat2650_n0011.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0010 fcat2650_n0011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n001)).2
theorem fcatRes116W.o_fcat2650_n00110 : fcat2650_n00110.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n00110 fcat2650_n00111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0011)).1
theorem fcatRes116W.o_fcat2650_n00111 : fcat2650_n00111.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n00110 fcat2650_n00111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0011)).2
theorem fcatRes116W.o_fcat2650_n001110 : fcat2650_n001110.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n001110 fcat2650_n001111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n00111)).1
theorem fcatRes116W.o_fcat2650_n0011100 : fcat2650_n0011100.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0011100 fcat2650_n0011101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n001110)).1
theorem fcatRes116W.o_fcat2650_n0011101 : fcat2650_n0011101.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0011100 fcat2650_n0011101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n001110)).2
theorem fcatRes116W.o_fcat2650_n00111010 : fcat2650_n00111010.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n00111010 fcat2650_n00111011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0011101)).1
theorem fcatRes116W.o_fcat2650_n001110100 : fcat2650_n001110100.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n001110100 fcat2650_n001110101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n00111010)).1
theorem fcatRes116W.o_fcat2650_n0011101000 : fcat2650_n0011101000.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0011101000 fcat2650_n0011101001).wf 154 131072 = true from fcatRes116W.o_fcat2650_n001110100)).1
theorem fcatRes116W.o_fcat2650_n0011101001 : fcat2650_n0011101001.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0011101000 fcat2650_n0011101001).wf 154 131072 = true from fcatRes116W.o_fcat2650_n001110100)).2
theorem fcatRes116W.o_fcat2650_r604 : fcat2650_r604.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_r604 fcat2650_r1628).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0011101001)).1
theorem fcatRes116W.o_fcat2650_r1628 : fcat2650_r1628.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_r604 fcat2650_r1628).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0011101001)).2
theorem fcatRes116W.o_fcat2650_n001110101 : fcat2650_n001110101.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n001110100 fcat2650_n001110101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n00111010)).2
theorem fcatRes116W.o_fcat2650_n00111011 : fcat2650_n00111011.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n00111010 fcat2650_n00111011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0011101)).2
theorem fcatRes116W.o_fcat2650_n001111 : fcat2650_n001111.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n001110 fcat2650_n001111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n00111)).2
theorem fcatRes116W.o_fcat2650_n01 : fcat2650_n01.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n00 fcat2650_n01).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0)).2
theorem fcatRes116W.o_fcat2650_n010 : fcat2650_n010.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n010 fcat2650_n011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n01)).1
theorem fcatRes116W.o_fcat2650_n0100 : fcat2650_n0100.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0100 fcat2650_n0101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n010)).1
theorem fcatRes116W.o_fcat2650_n0101 : fcat2650_n0101.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0100 fcat2650_n0101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n010)).2
theorem fcatRes116W.o_fcat2650_n01010 : fcat2650_n01010.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n01010 fcat2650_n01011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0101)).1
theorem fcatRes116W.o_fcat2650_n01011 : fcat2650_n01011.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n01010 fcat2650_n01011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0101)).2
theorem fcatRes116W.o_fcat2650_n010110 : fcat2650_n010110.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n010110 fcat2650_n010111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n01011)).1
theorem fcatRes116W.o_fcat2650_n0101100 : fcat2650_n0101100.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0101100 fcat2650_n0101101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n010110)).1
theorem fcatRes116W.o_fcat2650_n0101101 : fcat2650_n0101101.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0101100 fcat2650_n0101101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n010110)).2
theorem fcatRes116W.o_fcat2650_n01011010 : fcat2650_n01011010.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n01011010 fcat2650_n01011011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0101101)).1
theorem fcatRes116W.o_fcat2650_n010110100 : fcat2650_n010110100.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n010110100 fcat2650_n010110101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n01011010)).1
theorem fcatRes116W.o_fcat2650_n0101101000 : fcat2650_n0101101000.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0101101000 fcat2650_n0101101001).wf 154 131072 = true from fcatRes116W.o_fcat2650_n010110100)).1
theorem fcatRes116W.o_fcat2650_n0101101001 : fcat2650_n0101101001.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0101101000 fcat2650_n0101101001).wf 154 131072 = true from fcatRes116W.o_fcat2650_n010110100)).2
theorem fcatRes116W.o_fcat2650_r602 : fcat2650_r602.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_r602 fcat2650_r1626).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0101101001)).1
theorem fcatRes116W.o_fcat2650_r1626 : fcat2650_r1626.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_r602 fcat2650_r1626).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0101101001)).2
theorem fcatRes116W.o_fcat2650_n010110101 : fcat2650_n010110101.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n010110100 fcat2650_n010110101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n01011010)).2
theorem fcatRes116W.o_fcat2650_n01011011 : fcat2650_n01011011.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n01011010 fcat2650_n01011011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0101101)).2
theorem fcatRes116W.o_fcat2650_n010111 : fcat2650_n010111.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n010110 fcat2650_n010111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n01011)).2
theorem fcatRes116W.o_fcat2650_n011 : fcat2650_n011.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n010 fcat2650_n011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n01)).2
theorem fcatRes116W.o_fcat2650_n0110 : fcat2650_n0110.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0110 fcat2650_n0111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n011)).1
theorem fcatRes116W.o_fcat2650_n0111 : fcat2650_n0111.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0110 fcat2650_n0111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n011)).2
theorem fcatRes116W.o_fcat2650_n01110 : fcat2650_n01110.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n01110 fcat2650_n01111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0111)).1
theorem fcatRes116W.o_fcat2650_n01111 : fcat2650_n01111.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n01110 fcat2650_n01111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0111)).2
theorem fcatRes116W.o_fcat2650_n011110 : fcat2650_n011110.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n011110 fcat2650_n011111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n01111)).1
theorem fcatRes116W.o_fcat2650_n0111100 : fcat2650_n0111100.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0111100 fcat2650_n0111101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n011110)).1
theorem fcatRes116W.o_fcat2650_n0111101 : fcat2650_n0111101.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0111100 fcat2650_n0111101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n011110)).2
theorem fcatRes116W.o_fcat2650_n01111010 : fcat2650_n01111010.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n01111010 fcat2650_n01111011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0111101)).1
theorem fcatRes116W.o_fcat2650_n011110100 : fcat2650_n011110100.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n011110100 fcat2650_n011110101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n01111010)).1
theorem fcatRes116W.o_fcat2650_n0111101000 : fcat2650_n0111101000.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0111101000 fcat2650_n0111101001).wf 154 131072 = true from fcatRes116W.o_fcat2650_n011110100)).1
theorem fcatRes116W.o_fcat2650_n0111101001 : fcat2650_n0111101001.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0111101000 fcat2650_n0111101001).wf 154 131072 = true from fcatRes116W.o_fcat2650_n011110100)).2
theorem fcatRes116W.o_fcat2650_r606 : fcat2650_r606.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_r606 fcat2650_r1630).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0111101001)).1
theorem fcatRes116W.o_fcat2650_r1630 : fcat2650_r1630.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_r606 fcat2650_r1630).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0111101001)).2
theorem fcatRes116W.o_fcat2650_n011110101 : fcat2650_n011110101.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n011110100 fcat2650_n011110101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n01111010)).2
theorem fcatRes116W.o_fcat2650_n01111011 : fcat2650_n01111011.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n01111010 fcat2650_n01111011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n0111101)).2
theorem fcatRes116W.o_fcat2650_n011111 : fcat2650_n011111.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n011110 fcat2650_n011111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n01111)).2
theorem fcatRes116W.o_fcat2650_n1 : fcat2650_n1.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n0 fcat2650_n1).wf 154 131072 = true from fcat2650_wf)).2
theorem fcatRes116W.o_fcat2650_n10 : fcat2650_n10.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n10 fcat2650_n11).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1)).1
theorem fcatRes116W.o_fcat2650_n100 : fcat2650_n100.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n100 fcat2650_n101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n10)).1
theorem fcatRes116W.o_fcat2650_n101 : fcat2650_n101.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n100 fcat2650_n101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n10)).2
theorem fcatRes116W.o_fcat2650_n1010 : fcat2650_n1010.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1010 fcat2650_n1011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n101)).1
theorem fcatRes116W.o_fcat2650_n1011 : fcat2650_n1011.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1010 fcat2650_n1011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n101)).2
theorem fcatRes116W.o_fcat2650_n10110 : fcat2650_n10110.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n10110 fcat2650_n10111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1011)).1
theorem fcatRes116W.o_fcat2650_n10111 : fcat2650_n10111.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n10110 fcat2650_n10111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1011)).2
theorem fcatRes116W.o_fcat2650_n101110 : fcat2650_n101110.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n101110 fcat2650_n101111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n10111)).1
theorem fcatRes116W.o_fcat2650_n1011100 : fcat2650_n1011100.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1011100 fcat2650_n1011101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n101110)).1
theorem fcatRes116W.o_fcat2650_n1011101 : fcat2650_n1011101.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1011100 fcat2650_n1011101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n101110)).2
theorem fcatRes116W.o_fcat2650_n10111010 : fcat2650_n10111010.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n10111010 fcat2650_n10111011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1011101)).1
theorem fcatRes116W.o_fcat2650_n101110100 : fcat2650_n101110100.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n101110100 fcat2650_n101110101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n10111010)).1
theorem fcatRes116W.o_fcat2650_n1011101000 : fcat2650_n1011101000.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1011101000 fcat2650_n1011101001).wf 154 131072 = true from fcatRes116W.o_fcat2650_n101110100)).1
theorem fcatRes116W.o_fcat2650_n1011101001 : fcat2650_n1011101001.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1011101000 fcat2650_n1011101001).wf 154 131072 = true from fcatRes116W.o_fcat2650_n101110100)).2
theorem fcatRes116W.o_fcat2650_r605 : fcat2650_r605.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_r605 fcat2650_r1629).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1011101001)).1
theorem fcatRes116W.o_fcat2650_r1629 : fcat2650_r1629.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_r605 fcat2650_r1629).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1011101001)).2
theorem fcatRes116W.o_fcat2650_n101110101 : fcat2650_n101110101.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n101110100 fcat2650_n101110101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n10111010)).2
theorem fcatRes116W.o_fcat2650_n10111011 : fcat2650_n10111011.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n10111010 fcat2650_n10111011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1011101)).2
theorem fcatRes116W.o_fcat2650_n101111 : fcat2650_n101111.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n101110 fcat2650_n101111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n10111)).2
theorem fcatRes116W.o_fcat2650_n11 : fcat2650_n11.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n10 fcat2650_n11).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1)).2
theorem fcatRes116W.o_fcat2650_n110 : fcat2650_n110.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n110 fcat2650_n111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n11)).1
theorem fcatRes116W.o_fcat2650_n1100 : fcat2650_n1100.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1100 fcat2650_n1101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n110)).1
theorem fcatRes116W.o_fcat2650_n1101 : fcat2650_n1101.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1100 fcat2650_n1101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n110)).2
theorem fcatRes116W.o_fcat2650_n11010 : fcat2650_n11010.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n11010 fcat2650_n11011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1101)).1
theorem fcatRes116W.o_fcat2650_n11011 : fcat2650_n11011.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n11010 fcat2650_n11011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1101)).2
theorem fcatRes116W.o_fcat2650_n110110 : fcat2650_n110110.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n110110 fcat2650_n110111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n11011)).1
theorem fcatRes116W.o_fcat2650_n1101100 : fcat2650_n1101100.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1101100 fcat2650_n1101101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n110110)).1
theorem fcatRes116W.o_fcat2650_n1101101 : fcat2650_n1101101.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1101100 fcat2650_n1101101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n110110)).2
theorem fcatRes116W.o_fcat2650_n11011010 : fcat2650_n11011010.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n11011010 fcat2650_n11011011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1101101)).1
theorem fcatRes116W.o_fcat2650_n110110100 : fcat2650_n110110100.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n110110100 fcat2650_n110110101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n11011010)).1
theorem fcatRes116W.o_fcat2650_n1101101000 : fcat2650_n1101101000.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1101101000 fcat2650_n1101101001).wf 154 131072 = true from fcatRes116W.o_fcat2650_n110110100)).1
theorem fcatRes116W.o_fcat2650_n1101101001 : fcat2650_n1101101001.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1101101000 fcat2650_n1101101001).wf 154 131072 = true from fcatRes116W.o_fcat2650_n110110100)).2
theorem fcatRes116W.o_fcat2650_r603 : fcat2650_r603.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_r603 fcat2650_r1627).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1101101001)).1
theorem fcatRes116W.o_fcat2650_r1627 : fcat2650_r1627.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_r603 fcat2650_r1627).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1101101001)).2
theorem fcatRes116W.o_fcat2650_n110110101 : fcat2650_n110110101.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n110110100 fcat2650_n110110101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n11011010)).2
theorem fcatRes116W.o_fcat2650_n11011011 : fcat2650_n11011011.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n11011010 fcat2650_n11011011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1101101)).2
theorem fcatRes116W.o_fcat2650_n110111 : fcat2650_n110111.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n110110 fcat2650_n110111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n11011)).2
theorem fcatRes116W.o_fcat2650_n111 : fcat2650_n111.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n110 fcat2650_n111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n11)).2
theorem fcatRes116W.o_fcat2650_n1110 : fcat2650_n1110.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1110 fcat2650_n1111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n111)).1
theorem fcatRes116W.o_fcat2650_n1111 : fcat2650_n1111.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1110 fcat2650_n1111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n111)).2
theorem fcatRes116W.o_fcat2650_n11110 : fcat2650_n11110.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n11110 fcat2650_n11111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1111)).1
theorem fcatRes116W.o_fcat2650_n11111 : fcat2650_n11111.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n11110 fcat2650_n11111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1111)).2
theorem fcatRes116W.o_fcat2650_n111110 : fcat2650_n111110.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n111110 fcat2650_n111111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n11111)).1
theorem fcatRes116W.o_fcat2650_n1111100 : fcat2650_n1111100.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1111100 fcat2650_n1111101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n111110)).1
theorem fcatRes116W.o_fcat2650_n1111101 : fcat2650_n1111101.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1111100 fcat2650_n1111101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n111110)).2
theorem fcatRes116W.o_fcat2650_n11111010 : fcat2650_n11111010.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n11111010 fcat2650_n11111011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1111101)).1
theorem fcatRes116W.o_fcat2650_n111110100 : fcat2650_n111110100.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n111110100 fcat2650_n111110101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n11111010)).1
theorem fcatRes116W.o_fcat2650_n1111101000 : fcat2650_n1111101000.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1111101000 fcat2650_n1111101001).wf 154 131072 = true from fcatRes116W.o_fcat2650_n111110100)).1
theorem fcatRes116W.o_fcat2650_n1111101001 : fcat2650_n1111101001.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n1111101000 fcat2650_n1111101001).wf 154 131072 = true from fcatRes116W.o_fcat2650_n111110100)).2
theorem fcatRes116W.o_fcat2650_r607 : fcat2650_r607.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_r607 fcat2650_r1631).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1111101001)).1
theorem fcatRes116W.o_fcat2650_r1631 : fcat2650_r1631.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_r607 fcat2650_r1631).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1111101001)).2
theorem fcatRes116W.o_fcat2650_n111110101 : fcat2650_n111110101.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n111110100 fcat2650_n111110101).wf 154 131072 = true from fcatRes116W.o_fcat2650_n11111010)).2
theorem fcatRes116W.o_fcat2650_n11111011 : fcat2650_n11111011.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n11111010 fcat2650_n11111011).wf 154 131072 = true from fcatRes116W.o_fcat2650_n1111101)).2
theorem fcatRes116W.o_fcat2650_n111111 : fcat2650_n111111.wf 154 131072 = true :=
  (Res116.wf_node.mp (show (FCat.node fcat2650_n111110 fcat2650_n111111).wf 154 131072 = true from fcatRes116W.o_fcat2650_n11111)).2
theorem fcatRes116W.w_fcatRes116_r2652 : fcatRes116_r2652.wf 154 131072 = true := by decide +kernel
theorem fcatRes116W.w_fcatRes116_n00111010010 : fcatRes116_n00111010010.wf 154 131072 = true :=
  show (FCat.node fcat2650_r604 fcatRes116_r2652).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_r604, fcatRes116W.w_fcatRes116_r2652⟩
theorem fcatRes116W.w_fcatRes116_n0011101001 : fcatRes116_n0011101001.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n00111010010 fcat2650_r1628).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n00111010010, fcatRes116W.o_fcat2650_r1628⟩
theorem fcatRes116W.w_fcatRes116_n001110100 : fcatRes116_n001110100.wf 154 131072 = true :=
  show (FCat.node fcat2650_n0011101000 fcatRes116_n0011101001).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n0011101000, fcatRes116W.w_fcatRes116_n0011101001⟩
theorem fcatRes116W.w_fcatRes116_n00111010 : fcatRes116_n00111010.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n001110100 fcat2650_n001110101).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n001110100, fcatRes116W.o_fcat2650_n001110101⟩
theorem fcatRes116W.w_fcatRes116_n0011101 : fcatRes116_n0011101.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n00111010 fcat2650_n00111011).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n00111010, fcatRes116W.o_fcat2650_n00111011⟩
theorem fcatRes116W.w_fcatRes116_n001110 : fcatRes116_n001110.wf 154 131072 = true :=
  show (FCat.node fcat2650_n0011100 fcatRes116_n0011101).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n0011100, fcatRes116W.w_fcatRes116_n0011101⟩
theorem fcatRes116W.w_fcatRes116_n00111 : fcatRes116_n00111.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n001110 fcat2650_n001111).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n001110, fcatRes116W.o_fcat2650_n001111⟩
theorem fcatRes116W.w_fcatRes116_n0011 : fcatRes116_n0011.wf 154 131072 = true :=
  show (FCat.node fcat2650_n00110 fcatRes116_n00111).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n00110, fcatRes116W.w_fcatRes116_n00111⟩
theorem fcatRes116W.w_fcatRes116_n001 : fcatRes116_n001.wf 154 131072 = true :=
  show (FCat.node fcat2650_n0010 fcatRes116_n0011).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n0010, fcatRes116W.w_fcatRes116_n0011⟩
theorem fcatRes116W.w_fcatRes116_n00 : fcatRes116_n00.wf 154 131072 = true :=
  show (FCat.node fcat2650_n000 fcatRes116_n001).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n000, fcatRes116W.w_fcatRes116_n001⟩
theorem fcatRes116W.w_fcatRes116_r2650 : fcatRes116_r2650.wf 154 131072 = true := by decide +kernel
theorem fcatRes116W.w_fcatRes116_n01011010010 : fcatRes116_n01011010010.wf 154 131072 = true :=
  show (FCat.node fcat2650_r602 fcatRes116_r2650).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_r602, fcatRes116W.w_fcatRes116_r2650⟩
theorem fcatRes116W.w_fcatRes116_n0101101001 : fcatRes116_n0101101001.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n01011010010 fcat2650_r1626).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n01011010010, fcatRes116W.o_fcat2650_r1626⟩
theorem fcatRes116W.w_fcatRes116_n010110100 : fcatRes116_n010110100.wf 154 131072 = true :=
  show (FCat.node fcat2650_n0101101000 fcatRes116_n0101101001).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n0101101000, fcatRes116W.w_fcatRes116_n0101101001⟩
theorem fcatRes116W.w_fcatRes116_n01011010 : fcatRes116_n01011010.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n010110100 fcat2650_n010110101).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n010110100, fcatRes116W.o_fcat2650_n010110101⟩
theorem fcatRes116W.w_fcatRes116_n0101101 : fcatRes116_n0101101.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n01011010 fcat2650_n01011011).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n01011010, fcatRes116W.o_fcat2650_n01011011⟩
theorem fcatRes116W.w_fcatRes116_n010110 : fcatRes116_n010110.wf 154 131072 = true :=
  show (FCat.node fcat2650_n0101100 fcatRes116_n0101101).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n0101100, fcatRes116W.w_fcatRes116_n0101101⟩
theorem fcatRes116W.w_fcatRes116_n01011 : fcatRes116_n01011.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n010110 fcat2650_n010111).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n010110, fcatRes116W.o_fcat2650_n010111⟩
theorem fcatRes116W.w_fcatRes116_n0101 : fcatRes116_n0101.wf 154 131072 = true :=
  show (FCat.node fcat2650_n01010 fcatRes116_n01011).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n01010, fcatRes116W.w_fcatRes116_n01011⟩
theorem fcatRes116W.w_fcatRes116_n010 : fcatRes116_n010.wf 154 131072 = true :=
  show (FCat.node fcat2650_n0100 fcatRes116_n0101).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n0100, fcatRes116W.w_fcatRes116_n0101⟩
theorem fcatRes116W.w_fcatRes116_r2654 : fcatRes116_r2654.wf 154 131072 = true := by decide +kernel
theorem fcatRes116W.w_fcatRes116_n01111010010 : fcatRes116_n01111010010.wf 154 131072 = true :=
  show (FCat.node fcat2650_r606 fcatRes116_r2654).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_r606, fcatRes116W.w_fcatRes116_r2654⟩
theorem fcatRes116W.w_fcatRes116_n0111101001 : fcatRes116_n0111101001.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n01111010010 fcat2650_r1630).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n01111010010, fcatRes116W.o_fcat2650_r1630⟩
theorem fcatRes116W.w_fcatRes116_n011110100 : fcatRes116_n011110100.wf 154 131072 = true :=
  show (FCat.node fcat2650_n0111101000 fcatRes116_n0111101001).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n0111101000, fcatRes116W.w_fcatRes116_n0111101001⟩
theorem fcatRes116W.w_fcatRes116_n01111010 : fcatRes116_n01111010.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n011110100 fcat2650_n011110101).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n011110100, fcatRes116W.o_fcat2650_n011110101⟩
theorem fcatRes116W.w_fcatRes116_n0111101 : fcatRes116_n0111101.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n01111010 fcat2650_n01111011).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n01111010, fcatRes116W.o_fcat2650_n01111011⟩
theorem fcatRes116W.w_fcatRes116_n011110 : fcatRes116_n011110.wf 154 131072 = true :=
  show (FCat.node fcat2650_n0111100 fcatRes116_n0111101).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n0111100, fcatRes116W.w_fcatRes116_n0111101⟩
theorem fcatRes116W.w_fcatRes116_n01111 : fcatRes116_n01111.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n011110 fcat2650_n011111).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n011110, fcatRes116W.o_fcat2650_n011111⟩
theorem fcatRes116W.w_fcatRes116_n0111 : fcatRes116_n0111.wf 154 131072 = true :=
  show (FCat.node fcat2650_n01110 fcatRes116_n01111).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n01110, fcatRes116W.w_fcatRes116_n01111⟩
theorem fcatRes116W.w_fcatRes116_n011 : fcatRes116_n011.wf 154 131072 = true :=
  show (FCat.node fcat2650_n0110 fcatRes116_n0111).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n0110, fcatRes116W.w_fcatRes116_n0111⟩
theorem fcatRes116W.w_fcatRes116_n01 : fcatRes116_n01.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n010 fcatRes116_n011).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n010, fcatRes116W.w_fcatRes116_n011⟩
theorem fcatRes116W.w_fcatRes116_n0 : fcatRes116_n0.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n00 fcatRes116_n01).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n00, fcatRes116W.w_fcatRes116_n01⟩
theorem fcatRes116W.w_fcatRes116_r2653 : fcatRes116_r2653.wf 154 131072 = true := by decide +kernel
theorem fcatRes116W.w_fcatRes116_n10111010010 : fcatRes116_n10111010010.wf 154 131072 = true :=
  show (FCat.node fcat2650_r605 fcatRes116_r2653).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_r605, fcatRes116W.w_fcatRes116_r2653⟩
theorem fcatRes116W.w_fcatRes116_n1011101001 : fcatRes116_n1011101001.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n10111010010 fcat2650_r1629).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n10111010010, fcatRes116W.o_fcat2650_r1629⟩
theorem fcatRes116W.w_fcatRes116_n101110100 : fcatRes116_n101110100.wf 154 131072 = true :=
  show (FCat.node fcat2650_n1011101000 fcatRes116_n1011101001).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n1011101000, fcatRes116W.w_fcatRes116_n1011101001⟩
theorem fcatRes116W.w_fcatRes116_n10111010 : fcatRes116_n10111010.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n101110100 fcat2650_n101110101).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n101110100, fcatRes116W.o_fcat2650_n101110101⟩
theorem fcatRes116W.w_fcatRes116_n1011101 : fcatRes116_n1011101.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n10111010 fcat2650_n10111011).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n10111010, fcatRes116W.o_fcat2650_n10111011⟩
theorem fcatRes116W.w_fcatRes116_n101110 : fcatRes116_n101110.wf 154 131072 = true :=
  show (FCat.node fcat2650_n1011100 fcatRes116_n1011101).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n1011100, fcatRes116W.w_fcatRes116_n1011101⟩
theorem fcatRes116W.w_fcatRes116_n10111 : fcatRes116_n10111.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n101110 fcat2650_n101111).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n101110, fcatRes116W.o_fcat2650_n101111⟩
theorem fcatRes116W.w_fcatRes116_n1011 : fcatRes116_n1011.wf 154 131072 = true :=
  show (FCat.node fcat2650_n10110 fcatRes116_n10111).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n10110, fcatRes116W.w_fcatRes116_n10111⟩
theorem fcatRes116W.w_fcatRes116_n101 : fcatRes116_n101.wf 154 131072 = true :=
  show (FCat.node fcat2650_n1010 fcatRes116_n1011).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n1010, fcatRes116W.w_fcatRes116_n1011⟩
theorem fcatRes116W.w_fcatRes116_n10 : fcatRes116_n10.wf 154 131072 = true :=
  show (FCat.node fcat2650_n100 fcatRes116_n101).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n100, fcatRes116W.w_fcatRes116_n101⟩
theorem fcatRes116W.w_fcatRes116_r2651 : fcatRes116_r2651.wf 154 131072 = true := by decide +kernel
theorem fcatRes116W.w_fcatRes116_n11011010010 : fcatRes116_n11011010010.wf 154 131072 = true :=
  show (FCat.node fcat2650_r603 fcatRes116_r2651).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_r603, fcatRes116W.w_fcatRes116_r2651⟩
theorem fcatRes116W.w_fcatRes116_n1101101001 : fcatRes116_n1101101001.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n11011010010 fcat2650_r1627).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n11011010010, fcatRes116W.o_fcat2650_r1627⟩
theorem fcatRes116W.w_fcatRes116_n110110100 : fcatRes116_n110110100.wf 154 131072 = true :=
  show (FCat.node fcat2650_n1101101000 fcatRes116_n1101101001).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n1101101000, fcatRes116W.w_fcatRes116_n1101101001⟩
theorem fcatRes116W.w_fcatRes116_n11011010 : fcatRes116_n11011010.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n110110100 fcat2650_n110110101).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n110110100, fcatRes116W.o_fcat2650_n110110101⟩
theorem fcatRes116W.w_fcatRes116_n1101101 : fcatRes116_n1101101.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n11011010 fcat2650_n11011011).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n11011010, fcatRes116W.o_fcat2650_n11011011⟩
theorem fcatRes116W.w_fcatRes116_n110110 : fcatRes116_n110110.wf 154 131072 = true :=
  show (FCat.node fcat2650_n1101100 fcatRes116_n1101101).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n1101100, fcatRes116W.w_fcatRes116_n1101101⟩
theorem fcatRes116W.w_fcatRes116_n11011 : fcatRes116_n11011.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n110110 fcat2650_n110111).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n110110, fcatRes116W.o_fcat2650_n110111⟩
theorem fcatRes116W.w_fcatRes116_n1101 : fcatRes116_n1101.wf 154 131072 = true :=
  show (FCat.node fcat2650_n11010 fcatRes116_n11011).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n11010, fcatRes116W.w_fcatRes116_n11011⟩
theorem fcatRes116W.w_fcatRes116_n110 : fcatRes116_n110.wf 154 131072 = true :=
  show (FCat.node fcat2650_n1100 fcatRes116_n1101).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n1100, fcatRes116W.w_fcatRes116_n1101⟩
theorem fcatRes116W.w_fcatRes116_r2655 : fcatRes116_r2655.wf 154 131072 = true := by decide +kernel
theorem fcatRes116W.w_fcatRes116_n11111010010 : fcatRes116_n11111010010.wf 154 131072 = true :=
  show (FCat.node fcat2650_r607 fcatRes116_r2655).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_r607, fcatRes116W.w_fcatRes116_r2655⟩
theorem fcatRes116W.w_fcatRes116_n1111101001 : fcatRes116_n1111101001.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n11111010010 fcat2650_r1631).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n11111010010, fcatRes116W.o_fcat2650_r1631⟩
theorem fcatRes116W.w_fcatRes116_n111110100 : fcatRes116_n111110100.wf 154 131072 = true :=
  show (FCat.node fcat2650_n1111101000 fcatRes116_n1111101001).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n1111101000, fcatRes116W.w_fcatRes116_n1111101001⟩
theorem fcatRes116W.w_fcatRes116_n11111010 : fcatRes116_n11111010.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n111110100 fcat2650_n111110101).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n111110100, fcatRes116W.o_fcat2650_n111110101⟩
theorem fcatRes116W.w_fcatRes116_n1111101 : fcatRes116_n1111101.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n11111010 fcat2650_n11111011).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n11111010, fcatRes116W.o_fcat2650_n11111011⟩
theorem fcatRes116W.w_fcatRes116_n111110 : fcatRes116_n111110.wf 154 131072 = true :=
  show (FCat.node fcat2650_n1111100 fcatRes116_n1111101).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n1111100, fcatRes116W.w_fcatRes116_n1111101⟩
theorem fcatRes116W.w_fcatRes116_n11111 : fcatRes116_n11111.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n111110 fcat2650_n111111).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n111110, fcatRes116W.o_fcat2650_n111111⟩
theorem fcatRes116W.w_fcatRes116_n1111 : fcatRes116_n1111.wf 154 131072 = true :=
  show (FCat.node fcat2650_n11110 fcatRes116_n11111).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n11110, fcatRes116W.w_fcatRes116_n11111⟩
theorem fcatRes116W.w_fcatRes116_n111 : fcatRes116_n111.wf 154 131072 = true :=
  show (FCat.node fcat2650_n1110 fcatRes116_n1111).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.o_fcat2650_n1110, fcatRes116W.w_fcatRes116_n1111⟩
theorem fcatRes116W.w_fcatRes116_n11 : fcatRes116_n11.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n110 fcatRes116_n111).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n110, fcatRes116W.w_fcatRes116_n111⟩
theorem fcatRes116W.w_fcatRes116_n1 : fcatRes116_n1.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n10 fcatRes116_n11).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n10, fcatRes116W.w_fcatRes116_n11⟩
theorem fcatRes116_wf : fcatRes116.wf 154 131072 = true :=
  show (FCat.node fcatRes116_n0 fcatRes116_n1).wf 154 131072 = true from
    Res116.wf_node.mpr ⟨fcatRes116W.w_fcatRes116_n0, fcatRes116W.w_fcatRes116_n1⟩
end CompactChecker
