; ============================================================================
; Function: sub_FFF5E245
; Address:  0xFFF5E245 - 0xFFF5E261 (size=28 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E245:
  FFF5E245  FB52CC140000      mov.l   #byte_14CC, r5  ; XREF OUT: 0x000014CC:byte_14CC
  FFF5E24B  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5E251  E351              mov.l   r1, [r5]
  FFF5E253  FB528A160100      mov.l   #byte_1168A, r5  ; XREF OUT: 0x0001168A:byte_1168A
  FFF5E259  F8442A            mov.b   #2Ah, [r4] ; '*'
  FFF5E25C  C352              mov.b   r2, [r5]
  FFF5E25E  380DF9            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
