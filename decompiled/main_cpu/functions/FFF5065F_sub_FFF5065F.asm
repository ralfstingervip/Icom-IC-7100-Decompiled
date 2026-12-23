; ============================================================================
; Function: sub_FFF5065F
; Address:  0xFFF5065F - 0xFFF50672 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4211B (sub_FFF41F9C) [Code_Near_Call]
; ============================================================================

sub_FFF5065F:
  ; XREF IN: 0xFFF4211B(Code_Near_Call)
  FFF5065F  FB42C83F0000      mov.l   #byte_3FC8, r4  ; XREF OUT: 0x00003FC8:byte_3FC8
  FFF50665  F84514            mov.w   #14h, [r4]
  FFF50668  FB42C8E90000      mov.l   #byte_E9C8, r4  ; XREF OUT: 0x0000E9C8:byte_E9C8
  FFF5066E  F84402            mov.b   #2, [r4]
  FFF50671  02                rts
