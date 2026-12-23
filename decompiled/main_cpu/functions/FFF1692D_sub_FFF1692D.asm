; ============================================================================
; Function: sub_FFF1692D
; Address:  0xFFF1692D - 0xFFF16962 (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1567D (sub_FFF1565A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF168A2 (sub_FFF168A2) [Code_Near_Call]
; ============================================================================

sub_FFF1692D:
  ; XREF IN: 0xFFF1567D(Code_Near_Call)
  FFF1692D  B105              movu.b  arg_0[sp], r5
  FFF1692F  FBF250050000      mov.l   #byte_550, r15  ; XREF OUT: 0x00000550:byte_550
  FFF16935  CBF40101          mov.b   r4, 101h[r15]
  FFF16939  C7F3FC            mov.b   r3, 0FCh[r15]
  FFF1693C  EF53              mov.l   r5, r3
  FFF1693E  3964FF            bsr.w   sub_FFF168A2  ; XREF OUT: 0xFFF168A2:sub_FFF168A2
  FFF16941  6605              mov.l   #0, r5
  FFF16943  FBF250050000      mov.l   #byte_550, r15  ; XREF OUT: 0x00000550:byte_550
  FFF16949  E7F526            mov.l   r5, 98h[r15]
  FFF1694C  C7F5A0            mov.b   r5, 0A0h[r15]
  FFF1694F  C7F5A9            mov.b   r5, 0A9h[r15]
  FFF16952  E7F527            mov.l   r5, 9Ch[r15]
  FFF16955  C7F5A5            mov.b   r5, 0A5h[r15]
  FFF16958  C7F595            mov.b   r5, 95h[r15]
  FFF1695B  C7F596            mov.b   r5, 96h[r15]
  FFF1695E  C7F5A6            mov.b   r5, 0A6h[r15]
  FFF16961  02                rts
