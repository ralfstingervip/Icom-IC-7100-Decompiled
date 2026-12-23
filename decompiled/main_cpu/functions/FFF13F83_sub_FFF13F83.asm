; ============================================================================
; Function: sub_FFF13F83
; Address:  0xFFF13F83 - 0xFFF13F93 (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF14069 (sub_FFF14059) [Code_Near_Call]
; ============================================================================

sub_FFF13F83:
  ; XREF IN: 0xFFF14069(Code_Near_Call)
  FFF13F83  5B15              movu.b  r1, r5
  FFF13F85  6015              sub     #1, r5
  FFF13F87  FB1237BF0000      mov.l   #byte_BF37, r1  ; XREF OUT: 0x0000BF37:byte_BF37
  FFF13F8D  751518            mul     #18h, r5
  FFF13F90  4B51              add     r5, r1
  FFF13F92  02                rts
