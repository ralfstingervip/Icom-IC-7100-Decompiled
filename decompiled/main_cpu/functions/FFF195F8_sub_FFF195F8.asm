; ============================================================================
; Function: sub_FFF195F8
; Address:  0xFFF195F8 - 0xFFF19602 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BD73 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF195F8:
  ; XREF IN: 0xFFF1BD73(Code_Near_Call)
  FFF195F8  FB42B4D50000      mov.l   #byte_D5B4, r4  ; XREF OUT: 0x0000D5B4:byte_D5B4
  FFF195FE  F84400            mov.b   #0, [r4]
  FFF19601  02                rts
