; ============================================================================
; Function: sub_FFF5E231
; Address:  0xFFF5E231 - 0xFFF5E245 (size=20 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E231:
  FFF5E231  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5E237  FB5258150000      mov.l   #byte_1558, r5  ; XREF OUT: 0x00001558:byte_1558
  FFF5E23D  F84429            mov.b   #29h, [r4] ; ')'
  FFF5E240  E351              mov.l   r1, [r5]
  FFF5E242  3829F9            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
