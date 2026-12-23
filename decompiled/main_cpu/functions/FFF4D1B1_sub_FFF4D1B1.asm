; ============================================================================
; Function: sub_FFF4D1B1
; Address:  0xFFF4D1B1 - 0xFFF4D1BD (size=12 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4C8AE (sub_FFF4C857) [Code_Near_Call]
;   <- 0xFFF4C94A (sub_FFF4C92A) [Code_Near_Call]
; ============================================================================

sub_FFF4D1B1:
  ; XREF IN: 0xFFF4C8AE(Code_Near_Call), 0xFFF4C94A(Code_Near_Call)
  FFF4D1B1  FB4218130000      mov.l   #byte_1318, r4  ; XREF OUT: 0x00001318:byte_1318
  FFF4D1B7  5B11              movu.b  r1, r1
  FFF4D1B9  FEC141            movu.b  [r1, r4], r1
  FFF4D1BC  02                rts
