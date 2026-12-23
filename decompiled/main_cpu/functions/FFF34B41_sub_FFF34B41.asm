; ============================================================================
; Function: sub_FFF34B41
; Address:  0xFFF34B41 - 0xFFF34B4B (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B7AC (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF34B41:
  ; XREF IN: 0xFFF1B7AC(Code_Near_Call)
  FFF34B41  FB423C340000      mov.l   #byte_343C, r4  ; XREF OUT: 0x0000343C:byte_343C
  FFF34B47  F84400            mov.b   #0, [r4]
  FFF34B4A  02                rts
