; ============================================================================
; Function: sub_FFF00DC2
; Address:  0xFFF00DC2 - 0xFFF00DCC (size=10 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF014A6 (sub_FFF014A6) [Code_Near_Jump]
; ============================================================================

sub_FFF00DC2:
  ; XREF IN: 0xFFF0056B(Data_Offset)
  FFF00DC2  FB12A8340100      mov.l   #byte_134A8, r1  ; XREF OUT: 0x000134A8:byte_134A8
  FFF00DC8  04DE0600          bra.a   sub_FFF014A6  ; XREF OUT: 0xFFF014A6:sub_FFF014A6
