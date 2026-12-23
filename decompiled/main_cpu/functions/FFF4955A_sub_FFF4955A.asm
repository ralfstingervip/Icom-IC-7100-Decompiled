; ============================================================================
; Function: sub_FFF4955A
; Address:  0xFFF4955A - 0xFFF4957B (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF495C1 (sub_FFF4957B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF494F2 (sub_FFF494F2) [Code_Near_Jump]
; ============================================================================

sub_FFF4955A:
  ; XREF IN: 0xFFF495C1(Code_Near_Call)
  FFF4955A  FB42AE390000      mov.l   #byte_39AE, r4  ; XREF OUT: 0x000039AE:byte_39AE
  FFF49560  B244              movu.b  8[r4], r4
  FFF49562  5B22              movu.b  r2, r2
  FFF49564  76141027          mul     #2710h, r4
  FFF49568  FB5A8025          mov.l   #2580h, r5
  FFF4956C  6102              cmp     #0, r2
  FFF4956E  1D                bne.s   loc_FFF49573  ; XREF OUT: 0xFFF49573:loc_FFF49573
  FFF4956F  FB5AC012          mov.l   #12C0h, r5
loc_FFF49573:
  ; XREF IN: 0xFFF4956E(Code_Near_Jump)
  FFF49573  FC2354            div     r5, r4
  FFF49576  EF42              mov.l   r4, r2
  FFF49578  387AFF            bra.w   sub_FFF494F2  ; XREF OUT: 0xFFF494F2:sub_FFF494F2
