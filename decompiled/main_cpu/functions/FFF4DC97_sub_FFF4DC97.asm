; ============================================================================
; Function: sub_FFF4DC97
; Address:  0xFFF4DC97 - 0xFFF4DCA1 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B95B (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF4DC97:
  ; XREF IN: 0xFFF1B95B(Code_Near_Call)
  FFF4DC97  FB42DFE90000      mov.l   #byte_E9DF, r4  ; XREF OUT: 0x0000E9DF:byte_E9DF
  FFF4DC9D  F84401            mov.b   #1, [r4]
  FFF4DCA0  02                rts
