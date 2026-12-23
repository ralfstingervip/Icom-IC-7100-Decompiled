; ============================================================================
; Function: sub_FFF3508A
; Address:  0xFFF3508A - 0xFFF35094 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF66D62 (sub_FFF66CAF) [Code_Near_Call]
; ============================================================================

sub_FFF3508A:
  ; XREF IN: 0xFFF66D62(Code_Near_Call)
  FFF3508A  FB42C0B10000      mov.l   #byte_B1C0, r4  ; XREF OUT: 0x0000B1C0:byte_B1C0
  FFF35090  F84400            mov.b   #0, [r4]
  FFF35093  02                rts
