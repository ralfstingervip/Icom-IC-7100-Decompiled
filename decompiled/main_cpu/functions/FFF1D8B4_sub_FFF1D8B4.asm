; ============================================================================
; Function: sub_FFF1D8B4
; Address:  0xFFF1D8B4 - 0xFFF1D8BB (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF25025 (sub_FFF2501F) [Code_Near_Call]
; ============================================================================

sub_FFF1D8B4:
  ; XREF IN: 0xFFF25025(Code_Near_Call)
  FFF1D8B4  FB120BAB0000      mov.l   #byte_AB0B, r1  ; XREF OUT: 0x0000AB0B:byte_AB0B
  FFF1D8BA  02                rts
