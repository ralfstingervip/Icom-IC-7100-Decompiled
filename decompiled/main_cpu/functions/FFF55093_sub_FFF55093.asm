; ============================================================================
; Function: sub_FFF55093
; Address:  0xFFF55093 - 0xFFF5509B (size=8 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3B3E3 (sub_FFF3B3D1) [Code_Near_Call]
;   <- 0xFFF54FF3 (sub_FFF54F9A) [Code_Near_Jump]
;   <- 0xFFF556E8 (sub_FFF556B8) [Code_Near_Call]
; ============================================================================

sub_FFF55093:
  ; XREF IN: 0xFFF3B3E3(Code_Near_Call), 0xFFF54FF3(Code_Near_Jump), 0xFFF556E8(Code_Near_Call)
  FFF55093  FB421AF20000      mov.l   #byte_F21A, r4  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55099  B049              movu.b  1[r4], r1
