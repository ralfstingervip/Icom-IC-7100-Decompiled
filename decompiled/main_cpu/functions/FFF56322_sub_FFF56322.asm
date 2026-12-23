; ============================================================================
; Function: sub_FFF56322
; Address:  0xFFF56322 - 0xFFF56332 (size=16 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF32155 (sub_FFF32128) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF56301 (sub_FFF56301) [Code_Near_Jump]
;   -> 0xFFF56295 (sub_FFF56295) [Code_Near_Jump]
; ============================================================================

sub_FFF56322:
  ; XREF IN: 0xFFF32155(Code_Near_Call)
  FFF56322  5B33              movu.b  r3, r3
  FFF56324  5B44              movu.b  r4, r4
  FFF56326  6103              cmp     #0, r3
  FFF56328  1D                bne.s   loc_FFF5632D  ; XREF OUT: 0xFFF5632D:loc_FFF5632D
  FFF56329  EF43              mov.l   r4, r3
  FFF5632B  2ED6              bra.b   sub_FFF56301  ; XREF OUT: 0xFFF56301:sub_FFF56301
loc_FFF5632D:
  ; XREF IN: 0xFFF56328(Code_Near_Jump)
  FFF5632D  EF43              mov.l   r4, r3
  FFF5632F  3866FF            bra.w   sub_FFF56295  ; XREF OUT: 0xFFF56295:sub_FFF56295
