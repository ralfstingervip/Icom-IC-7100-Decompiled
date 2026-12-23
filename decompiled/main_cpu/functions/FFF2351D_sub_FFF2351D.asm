; ============================================================================
; Function: sub_FFF2351D
; Address:  0xFFF2351D - 0xFFF23553 (size=54 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF17B3D (sub_FFF17B3D) [Code_Near_Call]
;   -> 0xFFF17B50 (sub_FFF17B50) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF2351D:
  ; XREF IN: 0xFFF7F504(Data_Offset)
  FFF2351D  7EA6              push.l  r6
  FFF2351F  FB4259A80000      mov.l   #byte_A859, r4  ; XREF OUT: 0x0000A859:byte_A859
  FFF23525  5845              movu.b  [r4], r5
  FFF23527  6626              mov.l   #2, r6
  FFF23529  6105              cmp     #0, r5
  FFF2352B  2014              beq.b   loc_FFF2353F  ; XREF OUT: 0xFFF2353F:loc_FFF2353F
  FFF2352D  051046FF          bsr.a   sub_FFF17B3D  ; XREF OUT: 0xFFF17B3D:sub_FFF17B3D
  FFF23531  051F46FF          bsr.a   sub_FFF17B50  ; XREF OUT: 0xFFF17B50:sub_FFF17B50
  FFF23535  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2353B  F054              bset    #4, [r5].b
  FFF2353D  6616              mov.l   #1, r6
loc_FFF2353F:
  ; XREF IN: 0xFFF2352B(Code_Near_Jump)
  FFF2353F  6602              mov.l   #0, r2
  FFF23541  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF23547  6614              mov.l   #1, r4
  FFF23549  EF23              mov.l   r2, r3
  FFF2354B  3905B7            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF2354E  EF61              mov.l   r6, r1
  FFF23550  3F6601            rtsd    #4, r6-r6
