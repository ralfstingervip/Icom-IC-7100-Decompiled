; ============================================================================
; Function: sub_FFF5DE6D
; Address:  0xFFF5DE6D - 0xFFF5DEBD (size=80 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6933B (sub_FFF691DF) [Code_Near_Call]
;   <- 0xFFF69EB4 (sub_FFF69D19) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5DE6D:
  ; XREF IN: 0xFFF6933B(Code_Near_Call), 0xFFF69EB4(Code_Near_Call)
  FFF5DE6D  6E68              pushm   r6-r8
  FFF5DE6F  EF15              mov.l   r1, r5
  FFF5DE71  EF28              mov.l   r2, r8
  FFF5DE73  EF37              mov.l   r3, r7
  FFF5DE75  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5DE7B  EF52              mov.l   r5, r2
  FFF5DE7D  FB36FF            mov.l   #-1, r3
  FFF5DE80  EF46              mov.l   r4, r6
  FFF5DE82  7F87              smovu
  FFF5DE84  FB4238690000      mov.l   #byte_6938, r4  ; XREF OUT: 0x00006938:byte_6938
  FFF5DE8A  D346              mov.w   r6, [r4]
  FFF5DE8C  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5DE92  F84406            mov.b   #6, [r4]
  FFF5DE95  FB4225160100      mov.l   #byte_11625, r4  ; XREF OUT: 0x00011625:byte_11625
  FFF5DE9B  C348              mov.b   r8, [r4]
  FFF5DE9D  FB4286160100      mov.l   #byte_11686, r4  ; XREF OUT: 0x00011686:byte_11686
  FFF5DEA3  C347              mov.b   r7, [r4]
  FFF5DEA5  FB4287160100      mov.l   #byte_11687, r4  ; XREF OUT: 0x00011687:byte_11687
  FFF5DEAB  A905              mov.l   arg_0[sp], r5
  FFF5DEAD  F84404            mov.b   #4, [r4]
  FFF5DEB0  FB4210150000      mov.l   #byte_1510, r4  ; XREF OUT: 0x00001510:byte_1510
  FFF5DEB6  E345              mov.l   r5, [r4]
  FFF5DEB8  6F68              popm    r6-r8
  FFF5DEBA  38B1FC            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
