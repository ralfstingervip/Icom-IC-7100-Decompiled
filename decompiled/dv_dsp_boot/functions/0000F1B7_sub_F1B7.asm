; ============================================================================
; Function: sub_F1B7
; Address:  0x0000F1B7 - 0x0000F1CF (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0x0000E4F0 (sub_E4DE) [Code_Near_Call]
; ============================================================================

sub_F1B7:
  ; XREF IN: 0x0000E4F0(Code_Near_Call)
  0000F1B7  5007              psh     dbl(AC0)
  0000F1B9  5017              psh     dbl(AC1)
  0000F1BB  2240              mov     T0, AC0
loc_F1BD:
  ; XREF IN: 0x0000F1C6(Code_Near_Jump)
  0000F1BD  3CF1              mov     #0Fh, AC1
loc_F1BF:
  ; XREF IN: 0x0000F1C1(Code_Near_Jump)
  0000F1BF  4211              sub     #1, AC1
  0000F1C1  0411FB            bcc     loc_F1BF, AC1 != #0  ; XREF OUT: 0x0000F1BF:loc_F1BF
  0000F1C4  4210              sub     #1, AC0
  0000F1C6  0410F4            bcc     loc_F1BD, AC0 != #0  ; XREF OUT: 0x0000F1BD:loc_F1BD
  0000F1C9  5013              pop     dbl(AC1)
  0000F1CB  5003              pop     dbl(AC0)
  0000F1CD  4804              ret
