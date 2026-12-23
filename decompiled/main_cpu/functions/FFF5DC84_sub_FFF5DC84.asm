; ============================================================================
; Function: sub_FFF5DC84
; Address:  0xFFF5DC84 - 0xFFF5DCAB (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF654B4 (sub_FFF65480) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5DC84:
  ; XREF IN: 0xFFF654B4(Code_Near_Call)
  FFF5DC84  7EA6              push.l  r6
  FFF5DC86  EF26              mov.l   r2, r6
  FFF5DC88  EF12              mov.l   r1, r2
  FFF5DC8A  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5DC90  FB36FF            mov.l   #-1, r3
  FFF5DC93  7F87              smovu
  FFF5DC95  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5DC9B  FB5210150000      mov.l   #byte_1510, r5  ; XREF OUT: 0x00001510:byte_1510
  FFF5DCA1  F84404            mov.b   #4, [r4]
  FFF5DCA4  E356              mov.l   r6, [r5]
  FFF5DCA6  7EB6              pop     r6
  FFF5DCA8  38C3FE            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
