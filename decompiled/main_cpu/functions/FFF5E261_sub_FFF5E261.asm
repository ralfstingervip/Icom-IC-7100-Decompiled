; ============================================================================
; Function: sub_FFF5E261
; Address:  0xFFF5E261 - 0xFFF5E27D (size=28 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5E261:
  FFF5E261  FB52AC140000      mov.l   #byte_14AC, r5  ; XREF OUT: 0x000014AC:byte_14AC
  FFF5E267  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5E26D  E351              mov.l   r1, [r5]
  FFF5E26F  FB5218150000      mov.l   #byte_1518, r5  ; XREF OUT: 0x00001518:byte_1518
  FFF5E275  F8442E            mov.b   #2Eh, [r4] ; '.'
  FFF5E278  E352              mov.l   r2, [r5]
  FFF5E27A  38F1F8            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
