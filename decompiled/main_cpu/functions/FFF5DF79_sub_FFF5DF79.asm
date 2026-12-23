; ============================================================================
; Function: sub_FFF5DF79
; Address:  0xFFF5DF79 - 0xFFF5DFAA (size=49 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF65540 (sub_FFF654BE) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5DF79:
  ; XREF IN: 0xFFF65540(Code_Near_Call)
  FFF5DF79  6E67              pushm   r6-r7
  FFF5DF7B  EF36              mov.l   r3, r6
  FFF5DF7D  EF27              mov.l   r2, r7
  FFF5DF7F  EF12              mov.l   r1, r2
  FFF5DF81  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5DF87  FB36FF            mov.l   #-1, r3
  FFF5DF8A  7F87              smovu
  FFF5DF8C  FB5210150000      mov.l   #byte_1510, r5  ; XREF OUT: 0x00001510:byte_1510
  FFF5DF92  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5DF98  E356              mov.l   r6, [r5]
  FFF5DF9A  FB52A8140000      mov.l   #byte_14A8, r5  ; XREF OUT: 0x000014A8:byte_14A8
  FFF5DFA0  F8442B            mov.b   #2Bh, [r4] ; '+'
  FFF5DFA3  E357              mov.l   r7, [r5]
  FFF5DFA5  6F67              popm    r6-r7
  FFF5DFA7  38C4FB            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
