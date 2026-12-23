; ============================================================================
; Function: sub_FFF51364
; Address:  0xFFF51364 - 0xFFF51372 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4DDF1 (sub_FFF4DDEF) [Code_Near_Call]
; ============================================================================

sub_FFF51364:
  ; XREF IN: 0xFFF4DDF1(Code_Near_Call)
  FFF51364  FB42ECEA0000      mov.l   #byte_EAEC, r4  ; XREF OUT: 0x0000EAEC:byte_EAEC
  FFF5136A  5845              movu.b  [r4], r5
  FFF5136C  6105              cmp     #0, r5
  FFF5136E  FCDB11            scne.l  r1
  FFF51371  02                rts
