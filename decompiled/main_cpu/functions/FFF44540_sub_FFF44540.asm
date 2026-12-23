; ============================================================================
; Function: sub_FFF44540
; Address:  0xFFF44540 - 0xFFF44549 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4EB0A (sub_FFF4EAF2) [Code_Near_Call]
;   <- 0xFFF4EB24 (sub_FFF4EAF2) [Code_Near_Call]
; ============================================================================

sub_FFF44540:
  ; XREF IN: 0xFFF4EB0A(Code_Near_Call), 0xFFF4EB24(Code_Near_Call)
  FFF44540  FB5283DB0000      mov.l   #byte_DB83, r5  ; XREF OUT: 0x0000DB83:byte_DB83
  FFF44546  F053              bset    #3, [r5].b
  FFF44548  02                rts
