; ============================================================================
; Function: sub_FFF6B46F
; Address:  0xFFF6B46F - 0xFFF6B488 (size=25 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2B549 (sub_FFF2B535) [Code_Near_Call]
;   <- 0xFFF2B8FE (sub_FFF2B8AD) [Code_Near_Call]
;   <- 0xFFF3B149 (sub_FFF3B12E) [Code_Near_Call]
; ============================================================================

sub_FFF6B46F:
  ; XREF IN: 0xFFF2B549(Code_Near_Call), 0xFFF2B8FE(Code_Near_Call), 0xFFF3B149(Code_Near_Call)
  FFF6B46F  FB420C210000      mov.l   #byte_210C, r4  ; XREF OUT: 0x0000210C:byte_210C
  FFF6B475  EC45              mov.l   [r4], r5
  FFF6B477  6601              mov.l   #0, r1
  FFF6B479  6105              cmp     #0, r5
  FFF6B47B  290A              blt.b   loc_FFF6B485  ; XREF OUT: 0xFFF6B485:loc_FFF6B485
  FFF6B47D  FD7C55FFFF00      min     #0FFFFh, r5
  FFF6B483  EF51              mov.l   r5, r1
loc_FFF6B485:
  ; XREF IN: 0xFFF6B47B(Code_Near_Jump)
  FFF6B485  5F11              movu.w  r1, r1
  FFF6B487  02                rts
