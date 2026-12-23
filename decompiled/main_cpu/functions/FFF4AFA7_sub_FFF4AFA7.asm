; ============================================================================
; Function: sub_FFF4AFA7
; Address:  0xFFF4AFA7 - 0xFFF4AFB1 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4438F (sub_FFF44368) [Code_Near_Call]
; ============================================================================

sub_FFF4AFA7:
  ; XREF IN: 0xFFF4438F(Code_Near_Call)
  FFF4AFA7  FB42D4E60000      mov.l   #byte_E6D4, r4  ; XREF OUT: 0x0000E6D4:byte_E6D4
  FFF4AFAD  F84400            mov.b   #0, [r4]
  FFF4AFB0  02                rts
