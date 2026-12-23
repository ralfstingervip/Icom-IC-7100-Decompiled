; ============================================================================
; Function: sub_FFF5E1A1
; Address:  0xFFF5E1A1 - 0xFFF5E1CD (size=44 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E1A1:
  FFF5E1A1  FB52AC140000      mov.l   #byte_14AC, r5  ; XREF OUT: 0x000014AC:byte_14AC
  FFF5E1A7  E351              mov.l   r1, [r5]
  FFF5E1A9  FB52B0140000      mov.l   #byte_14B0, r5  ; XREF OUT: 0x000014B0:byte_14B0
  FFF5E1AF  E352              mov.l   r2, [r5]
  FFF5E1B1  FB52B4140000      mov.l   #byte_14B4, r5  ; XREF OUT: 0x000014B4:byte_14B4
  FFF5E1B7  FBF221160100      mov.l   #byte_11621, r15  ; XREF OUT: 0x00011621:byte_11621
  FFF5E1BD  E353              mov.l   r3, [r5]
  FFF5E1BF  FB52B8140000      mov.l   #byte_14B8, r5  ; XREF OUT: 0x000014B8:byte_14B8
  FFF5E1C5  F8F425            mov.b   #25h, [r15] ; '%'
  FFF5E1C8  E354              mov.l   r4, [r5]
  FFF5E1CA  38A1F9            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
