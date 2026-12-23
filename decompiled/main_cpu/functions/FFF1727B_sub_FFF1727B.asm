; ============================================================================
; Function: sub_FFF1727B
; Address:  0xFFF1727B - 0xFFF17286 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF16977 (sub_FFF16962) [Code_Near_Call]
; ============================================================================

sub_FFF1727B:
  ; XREF IN: 0xFFF16977(Code_Near_Call)
  FFF1727B  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF17281  F944FE00          mov.b   #0, 0FEh[r4]
  FFF17285  02                rts
