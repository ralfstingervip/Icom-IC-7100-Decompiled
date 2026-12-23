; ============================================================================
; Function: sub_FFF62FAB
; Address:  0xFFF62FAB - 0xFFF63047 (size=156 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF67038 (sub_FFF66F6B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF62FAB:
  ; XREF IN: 0xFFF67038(Code_Near_Call)
  FFF62FAB  6E6A              pushm   r6-r10
  FFF62FAD  EF38              mov.l   r3, r8
  FFF62FAF  EF27              mov.l   r2, r7
  FFF62FB1  EF16              mov.l   r1, r6
  FFF62FB3  EF12              mov.l   r1, r2
  FFF62FB5  FB12AB160100      mov.l   #byte_116AB, r1  ; XREF OUT: 0x000116AB:byte_116AB
  FFF62FBB  7543BB            mov.l   #-45h, r3
  FFF62FBE  5B49              movu.b  r4, r9
  FFF62FC0  590A18            movu.b  arg_0[sp], r10
  FFF62FC3  7F8F              smovf
  FFF62FC5  FB4214180000      mov.l   #byte_1814, r4  ; XREF OUT: 0x00001814:byte_1814
  FFF62FCB  E346              mov.l   r6, [r4]
  FFF62FCD  FB1289180100      mov.l   #byte_11889, r1  ; XREF OUT: 0x00011889:byte_11889
  FFF62FD3  EF72              mov.l   r7, r2
  FFF62FD5  FB36FF            mov.l   #-1, r3
  FFF62FD8  7F87              smovu
  FFF62FDA  6109              cmp     #0, r9
  FFF62FDC  2028              beq.b   loc_FFF63004  ; XREF OUT: 0xFFF63004:loc_FFF63004
  FFF62FDE  6108              cmp     #0, r8
  FFF62FE0  2024              beq.b   loc_FFF63004  ; XREF OUT: 0xFFF63004:loc_FFF63004
  FFF62FE2  FB1299180100      mov.l   #byte_11899, r1  ; XREF OUT: 0x00011899:byte_11899
  FFF62FE8  EF82              mov.l   r8, r2
  FFF62FEA  EF93              mov.l   r9, r3
  FFF62FEC  FF2619            add     r1, r9, r6
  FFF62FEF  7F87              smovu
  FFF62FF1  6602              mov.l   #0, r2
  FFF62FF3  FF0136            sub     r3, r6, r1
  FFF62FF6  7F88              sstr.b
  FFF62FF8  6605              mov.l   #0, r5
  FFF62FFA  FB4299180100      mov.l   #byte_11899, r4  ; XREF OUT: 0x00011899:byte_11899
  FFF63000  FE0945            mov.b   r5, [r9, r4]
  FFF63003  0A                bra.s   loc_FFF6300D  ; XREF OUT: 0xFFF6300D:loc_FFF6300D
loc_FFF63004:
  ; XREF IN: 0xFFF62FDC(Code_Near_Jump), 0xFFF62FE0(Code_Near_Jump)
  FFF63004  FB5299180100      mov.l   #byte_11899, r5  ; XREF OUT: 0x00011899:byte_11899
  FFF6300A  F85400            mov.b   #0, [r5]
loc_FFF6300D:
  ; XREF IN: 0xFFF63003(Code_Near_Jump)
  FFF6300D  FB4221180100      mov.l   #byte_11821, r4  ; XREF OUT: 0x00011821:byte_11821
  FFF63013  C34A              mov.b   r10, [r4]
  FFF63015  614A              cmp     #4, r10
  FFF63017  200E              beq.b   loc_FFF63025  ; XREF OUT: 0xFFF63025:loc_FFF63025
  FFF63019  FB420D1A0100      mov.l   #byte_11A0D, r4  ; XREF OUT: 0x00011A0D:byte_11A0D
  FFF6301F  616A              cmp     #6, r10
  FFF63021  200E              beq.b   loc_FFF6302F  ; XREF OUT: 0xFFF6302F:loc_FFF6302F
  FFF63023  2E10              bra.b   loc_FFF63033  ; XREF OUT: 0xFFF63033:loc_FFF63033
loc_FFF63025:
  ; XREF IN: 0xFFF63017(Code_Near_Jump)
  FFF63025  FB420D1A0100      mov.l   #byte_11A0D, r4  ; XREF OUT: 0x00011A0D:byte_11A0D
  FFF6302B  F84401            mov.b   #1, [r4]
  FFF6302E  08                bra.s   loc_FFF63036  ; XREF OUT: 0xFFF63036:loc_FFF63036
loc_FFF6302F:
  ; XREF IN: 0xFFF63021(Code_Near_Jump)
  FFF6302F  F84402            mov.b   #2, [r4]
  FFF63032  0C                bra.s   loc_FFF63036  ; XREF OUT: 0xFFF63036:loc_FFF63036
loc_FFF63033:
  ; XREF IN: 0xFFF63023(Code_Near_Jump)
  FFF63033  F84400            mov.b   #0, [r4]
loc_FFF63036:
  ; XREF IN: 0xFFF6302E(Code_Near_Jump), 0xFFF63032(Code_Near_Jump)
  FFF63036  FB42A9160100      mov.l   #byte_116A9, r4  ; XREF OUT: 0x000116A9:byte_116A9
  FFF6303C  F84401            mov.b   #1, [r4]
  FFF6303F  6681              mov.l   #8, r1
  FFF63041  6F6A              popm    r6-r10
  FFF63043  040DD6F9          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
