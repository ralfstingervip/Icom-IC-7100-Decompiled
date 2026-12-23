; ============================================================================
; Function: sub_FFF5F562
; Address:  0xFFF5F562 - 0xFFF5F58E (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5F712 (sub_FFF5F6C0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5CDFA (sub_FFF5CDFA) [Code_Near_Call]
;   -> 0xFFF614C6 (sub_FFF614C6) [Code_Near_Call]
;   -> 0xFFF5CF5E (sub_FFF5CF5E) [Code_Near_Jump]
; ============================================================================

sub_FFF5F562:
  ; XREF IN: 0xFFF5F712(Code_Near_Call)
  FFF5F562  FB5254150000      mov.l   #byte_1554, r5  ; XREF OUT: 0x00001554:byte_1554
  FFF5F568  EC53              mov.l   [r5], r3
  FFF5F56A  6103              cmp     #0, r3
  FFF5F56C  2111              bne.b   loc_FFF5F57D  ; XREF OUT: 0xFFF5F57D:loc_FFF5F57D
  FFF5F56E  FB121C150000      mov.l   #byte_151C, r1  ; XREF OUT: 0x0000151C:byte_151C
  FFF5F574  3986D8            bsr.w   sub_FFF5CDFA  ; XREF OUT: 0xFFF5CDFA:sub_FFF5CDFA
  FFF5F577  FB321C150000      mov.l   #byte_151C, r3  ; XREF OUT: 0x0000151C:byte_151C
loc_FFF5F57D:
  ; XREF IN: 0xFFF5F56C(Code_Near_Jump)
  FFF5F57D  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5F583  6602              mov.l   #0, r2
  FFF5F585  39411F            bsr.w   sub_FFF614C6  ; XREF OUT: 0xFFF614C6:sub_FFF614C6
  FFF5F588  754246            mov.l   #46h, r2 ; 'F'
  FFF5F58B  38D3D9            bra.w   sub_FFF5CF5E  ; XREF OUT: 0xFFF5CF5E:sub_FFF5CF5E
