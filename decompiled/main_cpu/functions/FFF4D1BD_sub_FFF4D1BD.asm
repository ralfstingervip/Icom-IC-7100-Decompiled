; ============================================================================
; Function: sub_FFF4D1BD
; Address:  0xFFF4D1BD - 0xFFF4D1C9 (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4C8C7 (sub_FFF4C857) [Code_Near_Call]
; ============================================================================

sub_FFF4D1BD:
  ; XREF IN: 0xFFF4C8C7(Code_Near_Call)
  FFF4D1BD  FD749164          divu    #64h, r1 ; 'd'
  FFF4D1C1  7601F401          cmp     #1F4h, r1
  FFF4D1C5  FCDB13            scltu.l r1
  FFF4D1C8  02                rts
