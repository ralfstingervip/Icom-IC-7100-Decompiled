; ============================================================================
; Function: sub_FFF4550F
; Address:  0xFFF4550F - 0xFFF45519 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF43E50 (sub_FFF43DFA) [Code_Near_Call]
; ============================================================================

sub_FFF4550F:
  ; XREF IN: 0xFFF43E50(Code_Near_Call)
  FFF4550F  FB420CDC0000      mov.l   #byte_DC0C, r4  ; XREF OUT: 0x0000DC0C:byte_DC0C
  FFF45515  F844FF            mov.b   #-1, [r4]
  FFF45518  02                rts
