; ============================================================================
; Function: sub_FFF724AE
; Address:  0xFFF724AE - 0xFFF724C0 (size=18 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF7453D (sub_FFF7420A) [Code_Near_Call]
;   <- 0xFFF74710 (sub_FFF746A5) [Code_Near_Call]
;   <- 0xFFF751A7 (sub_FFF74EB4) [Code_Near_Call]
; ============================================================================

sub_FFF724AE:
  ; XREF IN: 0xFFF7453D(Code_Near_Call), 0xFFF74710(Code_Near_Call), 0xFFF751A7(Code_Near_Call)
  FFF724AE  FB42D82B0000      mov.l   #byte_2BD8, r4  ; XREF OUT: 0x00002BD8:byte_2BD8
  FFF724B4  EC45              mov.l   [r4], r5
  FFF724B6  F816FF            mov.l   #-1, [r1]
  FFF724B9  E551010A          mov.l   4[r5], 28h[r1]
  FFF724BD  A059              mov.l   r1, 4[r5]
  FFF724BF  02                rts
