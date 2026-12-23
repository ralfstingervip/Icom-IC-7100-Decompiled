; ============================================================================
; Function: sub_FFF445F8
; Address:  0xFFF445F8 - 0xFFF44606 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF58461 (sub_FFF5842A) [Code_Near_Call]
; ============================================================================

sub_FFF445F8:
  ; XREF IN: 0xFFF58461(Code_Near_Call)
  FFF445F8  FB527FDB0000      mov.l   #byte_DB7F, r5  ; XREF OUT: 0x0000DB7F:byte_DB7F
  FFF445FE  F455              btst    #5, [r5].b
  FFF44600  FCDB52            scgeu.l r5
  FFF44603  EF51              mov.l   r5, r1
  FFF44605  02                rts
