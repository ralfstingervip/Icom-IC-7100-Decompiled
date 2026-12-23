; ============================================================================
; Function: sub_FFF5DEEE
; Address:  0xFFF5DEEE - 0xFFF5DF3C (size=78 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF69698 (sub_FFF69424) [Code_Near_Call]
;   <- 0xFFF69E76 (sub_FFF69D19) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5DB6B (sub_FFF5DB6B) [Code_Near_Jump]
; ============================================================================

sub_FFF5DEEE:
  ; XREF IN: 0xFFF69698(Code_Near_Call), 0xFFF69E76(Code_Near_Call)
  FFF5DEEE  6E67              pushm   r6-r7
  FFF5DEF0  EF15              mov.l   r1, r5
  FFF5DEF2  EF37              mov.l   r3, r7
  FFF5DEF4  EF26              mov.l   r2, r6
  FFF5DEF6  FB123B160100      mov.l   #byte_1163B, r1  ; XREF OUT: 0x0001163B:byte_1163B
  FFF5DEFC  EF52              mov.l   r5, r2
  FFF5DEFE  FB36FF            mov.l   #-1, r3
  FFF5DF01  7F87              smovu
  FFF5DF03  FB4238690000      mov.l   #byte_6938, r4  ; XREF OUT: 0x00006938:byte_6938
  FFF5DF09  D346              mov.w   r6, [r4]
  FFF5DF0B  FB4221160100      mov.l   #byte_11621, r4  ; XREF OUT: 0x00011621:byte_11621
  FFF5DF11  F84406            mov.b   #6, [r4]
  FFF5DF14  FB4225160100      mov.l   #byte_11625, r4  ; XREF OUT: 0x00011625:byte_11625
  FFF5DF1A  F84401            mov.b   #1, [r4]
  FFF5DF1D  6645              mov.l   #4, r5
  FFF5DF1F  FB4286160100      mov.l   #byte_11686, r4  ; XREF OUT: 0x00011686:byte_11686
  FFF5DF25  C345              mov.b   r5, [r4]
  FFF5DF27  FB4287160100      mov.l   #byte_11687, r4  ; XREF OUT: 0x00011687:byte_11687
  FFF5DF2D  C345              mov.b   r5, [r4]
  FFF5DF2F  FB5210150000      mov.l   #byte_1510, r5  ; XREF OUT: 0x00001510:byte_1510
  FFF5DF35  E357              mov.l   r7, [r5]
  FFF5DF37  6F67              popm    r6-r7
  FFF5DF39  3832FC            bra.w   sub_FFF5DB6B  ; XREF OUT: 0xFFF5DB6B:sub_FFF5DB6B
