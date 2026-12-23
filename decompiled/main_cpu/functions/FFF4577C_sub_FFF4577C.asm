; ============================================================================
; Function: sub_FFF4577C
; Address:  0xFFF4577C - 0xFFF458BE (size=322 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1B86E (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF28DB5 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F32 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF29097 (sub_FFF28FBC) [Code_Near_Call]
; ============================================================================

sub_FFF4577C:
  ; XREF IN: 0xFFF1B86E(Code_Near_Call), 0xFFF28DB5(Code_Near_Call), 0xFFF28F32(Code_Near_Call), 0xFFF29097(Code_Near_Call)
  FFF4577C  7EA6              push.l  r6
  FFF4577E  FB62D8370000      mov.l   #byte_37D8, r6  ; XREF OUT: 0x000037D8:byte_37D8
  FFF45784  5865              movu.b  [r6], r5
  FFF45786  FB2279370000      mov.l   #byte_3779, r2  ; XREF OUT: 0x00003779:byte_3779
  FFF4578C  6105              cmp     #0, r5
  FFF4578E  3A2D01            beq.w   loc_FFF458BB  ; XREF OUT: 0xFFF458BB:loc_FFF458BB
  FFF45791  FB42A5370000      mov.l   #byte_37A5, r4  ; XREF OUT: 0x000037A5:byte_37A5
  FFF45797  5845              movu.b  [r4], r5
  FFF45799  6105              cmp     #0, r5
  FFF4579B  2033              beq.b   loc_FFF457CE  ; XREF OUT: 0xFFF457CE:loc_FFF457CE
  FFF4579D  6125              cmp     #2, r5
  FFF4579F  2045              beq.b   loc_FFF457E4  ; XREF OUT: 0xFFF457E4:loc_FFF457E4
  FFF457A1  6145              cmp     #4, r5
  FFF457A3  206E              beq.b   loc_FFF45811  ; XREF OUT: 0xFFF45811:loc_FFF45811
  FFF457A5  6165              cmp     #6, r5
  FFF457A7  3AA300            beq.w   loc_FFF4584A  ; XREF OUT: 0xFFF4584A:loc_FFF4584A
  FFF457AA  6185              cmp     #8, r5
  FFF457AC  3AB000            beq.w   loc_FFF4585C  ; XREF OUT: 0xFFF4585C:loc_FFF4585C
  FFF457AF  6195              cmp     #9, r5
  FFF457B1  3ABF00            beq.w   loc_FFF45870  ; XREF OUT: 0xFFF45870:loc_FFF45870
  FFF457B4  61B5              cmp     #0Bh, r5
  FFF457B6  3ACC00            beq.w   loc_FFF45882  ; XREF OUT: 0xFFF45882:loc_FFF45882
  FFF457B9  755513            cmp     #13h, r5
  FFF457BC  3ADA00            beq.w   loc_FFF45896  ; XREF OUT: 0xFFF45896:loc_FFF45896
  FFF457BF  755523            cmp     #23h, r5 ; '#'
  FFF457C2  3AE000            beq.w   loc_FFF458A2  ; XREF OUT: 0xFFF458A2:loc_FFF458A2
  FFF457C5  755551            cmp     #51h, r5 ; 'Q'
  FFF457C8  3AE600            beq.w   loc_FFF458AE  ; XREF OUT: 0xFFF458AE:loc_FFF458AE
  FFF457CB  38ED00            bra.w   loc_FFF458B8  ; XREF OUT: 0xFFF458B8:loc_FFF458B8
loc_FFF457CE:
  ; XREF IN: 0xFFF4579B(Code_Near_Jump)
  FFF457CE  FB42CFDB0000      mov.l   #byte_DBCF, r4  ; XREF OUT: 0x0000DBCF:byte_DBCF
  FFF457D4  F84401            mov.b   #1, [r4]
  FFF457D7  FB12D4DB0000      mov.l   #byte_DBD4, r1  ; XREF OUT: 0x0000DBD4:byte_DBD4
  FFF457DD  66C3              mov.l   #0Ch, r3
  FFF457DF  7F8F              smovf
  FFF457E1  38D700            bra.w   loc_FFF458B8  ; XREF OUT: 0xFFF458B8:loc_FFF458B8
loc_FFF457E4:
  ; XREF IN: 0xFFF4579F(Code_Near_Jump)
  FFF457E4  FB32E0DB0000      mov.l   #byte_DBE0, r3  ; XREF OUT: 0x0000DBE0:byte_DBE0
  FFF457EA  D023              mov.w   [r2], [r3]
  FFF457EC  FB52E2DB0000      mov.l   #byte_DBE2, r5  ; XREF OUT: 0x0000DBE2:byte_DBE2
  FFF457F2  F430              btst    #0, [r3].b
  FFF457F4  FCE15229          bmgeu   #0, 29h[r5].b
  FFF457F8  F431              btst    #1, [r3].b
  FFF457FA  FCE55229          bmgeu   #1, 29h[r5].b
  FFF457FE  F432              btst    #2, [r3].b
  FFF45800  FCE95229          bmgeu   #2, 29h[r5].b
  FFF45804  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF4580A  F057              bset    #7, [r5].b
  FFF4580C  F054              bset    #4, [r5].b
  FFF4580E  38AA00            bra.w   loc_FFF458B8  ; XREF OUT: 0xFFF458B8:loc_FFF458B8
loc_FFF45811:
  ; XREF IN: 0xFFF457A3(Code_Near_Jump)
  FFF45811  FB12E2DB0000      mov.l   #byte_DBE2, r1  ; XREF OUT: 0x0000DBE2:byte_DBE2
  FFF45817  75432A            mov.l   #2Ah, r3 ; '*'
  FFF4581A  7F8F              smovf
  FFF4581C  FBF2E2DB0000      mov.l   #byte_DBE2, r15  ; XREF OUT: 0x0000DBE2:byte_DBE2
  FFF45822  FB52E0DB0000      mov.l   #byte_DBE0, r5  ; XREF OUT: 0x0000DBE0:byte_DBE0
  FFF45828  F5F029            btst    #0, 29h[r15].b
  FFF4582B  FCE052            bmgeu   #0, [r5].b
  FFF4582E  F5F129            btst    #1, 29h[r15].b
  FFF45831  FCE452            bmgeu   #1, [r5].b
  FFF45834  FB42D0DB0000      mov.l   #byte_DBD0, r4  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF4583A  F5F229            btst    #2, 29h[r15].b
  FFF4583D  FCE852            bmgeu   #2, [r5].b
  FFF45840  5845              movu.b  [r4], r5
  FFF45842  7635F000          or      #0F0h, r5
  FFF45846  C345              mov.b   r5, [r4]
  FFF45848  2E70              bra.b   loc_FFF458B8  ; XREF OUT: 0xFFF458B8:loc_FFF458B8
loc_FFF4584A:
  ; XREF IN: 0xFFF457A7(Code_Near_Jump)
  FFF4584A  FB420CDC0000      mov.l   #byte_DC0C, r4  ; XREF OUT: 0x0000DC0C:byte_DC0C
  FFF45850  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45856  C024              mov.b   [r2], [r4]
  FFF45858  F053              bset    #3, [r5].b
  FFF4585A  2E5E              bra.b   loc_FFF458B8  ; XREF OUT: 0xFFF458B8:loc_FFF458B8
loc_FFF4585C:
  ; XREF IN: 0xFFF457AC(Code_Near_Jump)
  FFF4585C  FB120DDC0000      mov.l   #byte_DC0D, r1  ; XREF OUT: 0x0000DC0D:byte_DC0D
  FFF45862  6663              mov.l   #6, r3
  FFF45864  7F8F              smovf
  FFF45866  FB52CDDB0000      mov.l   #byte_DBCD, r5  ; XREF OUT: 0x0000DBCD:byte_DBCD
  FFF4586C  F053              bset    #3, [r5].b
  FFF4586E  2E4A              bra.b   loc_FFF458B8  ; XREF OUT: 0xFFF458B8:loc_FFF458B8
loc_FFF45870:
  ; XREF IN: 0xFFF457B1(Code_Near_Jump)
  FFF45870  FB42DA370000      mov.l   #byte_37DA, r4  ; XREF OUT: 0x000037DA:byte_37DA
  FFF45876  D024              mov.w   [r2], [r4]
  FFF45878  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF4587E  F052              bset    #2, [r5].b
  FFF45880  2E38              bra.b   loc_FFF458B8  ; XREF OUT: 0xFFF458B8:loc_FFF458B8
loc_FFF45882:
  ; XREF IN: 0xFFF457B6(Code_Near_Jump)
  FFF45882  5825              movu.b  [r2], r5
  FFF45884  FB42DC370000      mov.l   #byte_37DC, r4  ; XREF OUT: 0x000037DC:byte_37DC
  FFF4588A  D345              mov.w   r5, [r4]
  FFF4588C  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45892  F051              bset    #1, [r5].b
  FFF45894  2E24              bra.b   loc_FFF458B8  ; XREF OUT: 0xFFF458B8:loc_FFF458B8
loc_FFF45896:
  ; XREF IN: 0xFFF457BC(Code_Near_Jump)
  FFF45896  FB1213DC0000      mov.l   #byte_DC13, r1  ; XREF OUT: 0x0000DC13:byte_DC13
  FFF4589C  6663              mov.l   #6, r3
  FFF4589E  7F8F              smovf
  FFF458A0  2E18              bra.b   loc_FFF458B8  ; XREF OUT: 0xFFF458B8:loc_FFF458B8
loc_FFF458A2:
  ; XREF IN: 0xFFF457C2(Code_Near_Jump)
  FFF458A2  FB1219DC0000      mov.l   #byte_DC19, r1  ; XREF OUT: 0x0000DC19:byte_DC19
  FFF458A8  66C3              mov.l   #0Ch, r3
  FFF458AA  7F8F              smovf
  FFF458AC  2E0C              bra.b   loc_FFF458B8  ; XREF OUT: 0xFFF458B8:loc_FFF458B8
loc_FFF458AE:
  ; XREF IN: 0xFFF457C8(Code_Near_Jump)
  FFF458AE  FB1225DC0000      mov.l   #byte_DC25, r1  ; XREF OUT: 0x0000DC25:byte_DC25
  FFF458B4  6683              mov.l   #8, r3
  FFF458B6  7F8F              smovf
loc_FFF458B8:
  ; XREF IN: 0xFFF457CB(Code_Near_Jump), 0xFFF457E1(Code_Near_Jump), 0xFFF4580E(Code_Near_Jump), 0xFFF45848(Code_Near_Jump), 0xFFF4585A(Code_Near_Jump), 0xFFF4586E(Code_Near_Jump), 0xFFF45880(Code_Near_Jump), 0xFFF45894(Code_Near_Jump), ... (+2)
  FFF458B8  F86400            mov.b   #0, [r6]
loc_FFF458BB:
  ; XREF IN: 0xFFF4578E(Code_Near_Jump)
  FFF458BB  3F6601            rtsd    #4, r6-r6
