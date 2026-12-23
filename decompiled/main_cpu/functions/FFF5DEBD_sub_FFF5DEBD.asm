; ============================================================================
; Function: sub_FFF5DEBD
; Address:  0xFFF5DEBD - 0xFFF5DEEE (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF68DF1 (sub_FFF68CE0) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5DEBD:
  ; XREF IN: 0xFFF68DF1(Code_Near_Call)
  FFF5DEBD  6E67              pushm   r6-r7
  FFF5DEBF  EF36              mov.l   r3, r6
  FFF5DEC1  EF27              mov.l   r2, r7
  FFF5DEC3  EF12              mov.l   r1, r2
  FFF5DEC5  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5DECB  FB36FF            mov.l   #-1, r3
  FFF5DECE  7F87              smovu
  FFF5DED0  FB5210150000      mov.l   #byte_1510, r5  ; XREF OUT: 0x00001510:byte_1510
  FFF5DED6  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5DEDC  E356              mov.l   r6, [r5]
  FFF5DEDE  FB5214150000      mov.l   #byte_1514, r5  ; XREF OUT: 0x00001514:byte_1514
  FFF5DEE4  F84422            mov.b   #22h, [r4] ; '"'
  FFF5DEE7  E357              mov.l   r7, [r5]
  FFF5DEE9  6F67              popm    r6-r7
  FFF5DEEB  3880FC            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
