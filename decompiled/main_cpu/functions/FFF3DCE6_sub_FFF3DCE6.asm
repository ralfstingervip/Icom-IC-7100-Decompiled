; ============================================================================
; Function: sub_FFF3DCE6
; Address:  0xFFF3DCE6 - 0xFFF3DCF4 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B7F5 (sub_FFF1B771) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3DEA8 (sub_FFF3DEA8) [Code_Near_Call]
;   -> 0xFFF3DFF7 (sub_FFF3DFF7) [Code_Near_Jump]
; ============================================================================

sub_FFF3DCE6:
  ; XREF IN: 0xFFF1B7F5(Code_Near_Call)
  FFF3DCE6  FB5283D90000      mov.l   #byte_D983, r5  ; XREF OUT: 0x0000D983:byte_D983
  FFF3DCEC  F050              bset    #0, [r5].b
  FFF3DCEE  39BA01            bsr.w   sub_FFF3DEA8  ; XREF OUT: 0xFFF3DEA8:sub_FFF3DEA8
  FFF3DCF1  380603            bra.w   sub_FFF3DFF7  ; XREF OUT: 0xFFF3DFF7:sub_FFF3DFF7
