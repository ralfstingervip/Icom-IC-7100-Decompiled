; ============================================================================
; Function: sub_FFF2F4CF
; Address:  0xFFF2F4CF - 0xFFF2F639 (size=362 bytes, chunks=1)
; Callees (14):
;   -> 0xFFF2E6B7 (sub_FFF2E6B7) [Code_Near_Call]
;   -> 0xFFF2E667 (sub_FFF2E667) [Code_Near_Call]
;   -> 0xFFF2501F (sub_FFF2501F) [Code_Near_Call]
;   -> 0xFFF4B21E (sub_FFF4B21E) [Code_Near_Call]
;   -> 0xFFF4B230 (sub_FFF4B230) [Code_Near_Call]
;   -> 0xFFF31B1B (sub_FFF31B1B) [Code_Near_Call]
;   -> 0xFFF31B98 (sub_FFF31B98) [Code_Near_Call]
;   -> 0xFFF31C17 (sub_FFF31C17) [Code_Near_Call]
;   -> 0xFFF31C77 (sub_FFF31C77) [Code_Near_Call]
;   -> 0xFFF3285B (sub_FFF3285B) [Code_Near_Call]
;   -> 0xFFF328D1 (sub_FFF328D1) [Code_Near_Call]
;   -> 0xFFF32920 (sub_FFF32920) [Code_Near_Call]
;   -> 0xFFF31CBC (sub_FFF31CBC) [Code_Near_Call]
;   -> 0xFFF31D7E (sub_FFF31D7E) [Code_Near_Call]
; ============================================================================

sub_FFF2F4CF:
  ; XREF IN: 0xFFF817BC(Data_Offset)
  FFF2F4CF  6E6D              pushm   r6-r13
  FFF2F4D1  FB521E340000      mov.l   #byte_341E, r5  ; XREF OUT: 0x0000341E:byte_341E
  FFF2F4D7  5C52              movu.w  [r5], r2
  FFF2F4D9  FB42361DF8FF      mov.l   #unk_FFF81D36, r4  ; XREF OUT: 0xFFF81D36:unk_FFF81D36
  FFF2F4DF  FDC523            shll    #5, r2, r3
  FFF2F4E2  FEC345            movu.b  [r3, r4], r5
  FFF2F4E5  FBF2FAB10000      mov.l   #byte_B1FA, r15  ; XREF OUT: 0x0000B1FA:byte_B1FA
  FFF2F4EB  C3F5              mov.b   r5, [r15]
  FFF2F4ED  6075              sub     #7, r5
  FFF2F4EF  61A5              cmp     #0Ah, r5
  FFF2F4F1  2505              bleu.b  loc_FFF2F4F6  ; XREF OUT: 0xFFF2F4F6:loc_FFF2F4F6
  FFF2F4F3  384301            bra.w   loc_FFF2F636  ; XREF OUT: 0xFFF2F636:loc_FFF2F636
loc_FFF2F4F6:
  ; XREF IN: 0xFFF2F4F1(Code_Near_Jump)
  FFF2F4F6  FBE274FBF9FF      mov.l   #unk_FFF9FB74, r14  ; XREF OUT: 0xFFF9FB74:unk_FFF9FB74
  FFF2F4FC  FE55EE            mov.w   [r5, r14], r14
  FFF2F4FF  7F4E              bra.l   r14
  FFF2F501  FB1217B20000      mov.l   #byte_B217, r1  ; XREF OUT: 0x0000B217:byte_B217
  FFF2F507  39B0F1            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF2F50A  FB3221B20000      mov.l   #byte_B221, r3  ; XREF OUT: 0x0000B221:byte_B221
  FFF2F510  FB221BB20000      mov.l   #byte_B21B, r2  ; XREF OUT: 0x0000B21B:byte_B21B
  FFF2F516  FB1219B20000      mov.l   #byte_B219, r1  ; XREF OUT: 0x0000B219:byte_B219
  FFF2F51C  394BF1            bsr.w   sub_FFF2E667  ; XREF OUT: 0xFFF2E667:sub_FFF2E667
  FFF2F51F  FBD222340000      mov.l   #byte_3422, r13  ; XREF OUT: 0x00003422:byte_3422
  FFF2F525  5CD5              movu.w  [r13], r5
  FFF2F527  FB428AAF0000      mov.l   #byte_AF8A, r4  ; XREF OUT: 0x0000AF8A:byte_AF8A
  FFF2F52D  6335              mul     #3, r5
  FFF2F52F  4B54              add     r5, r4
  FFF2F531  6642              mov.l   #4, r2
  FFF2F533  FB321DB20000      mov.l   #byte_B21D, r3  ; XREF OUT: 0x0000B21D:byte_B21D
  FFF2F539  6214              add     #1, r4
loc_FFF2F53B:
  ; XREF IN: 0xFFF2F544(Code_Near_Jump)
  FFF2F53B  5C45              movu.w  [r4], r5
  FFF2F53D  6234              add     #3, r4
  FFF2F53F  FD2035            mov.b   r5, [r3+]
  FFF2F542  6012              sub     #1, r2
  FFF2F544  21F7              bne.b   loc_FFF2F53B  ; XREF OUT: 0xFFF2F53B:loc_FFF2F53B
  FFF2F546  FB2222B20000      mov.l   #byte_B222, r2  ; XREF OUT: 0x0000B222:byte_B222
  FFF2F54C  6601              mov.l   #0, r1
  FFF2F54E  05D15AFF          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF2F552  FBF2FAB10000      mov.l   #byte_B1FA, r15  ; XREF OUT: 0x0000B1FA:byte_B1FA
  FFF2F558  59F528            movu.b  28h[r15], r5
  FFF2F55B  6115              cmp     #1, r5
  FFF2F55D  200D              beq.b   loc_FFF2F56A  ; XREF OUT: 0xFFF2F56A:loc_FFF2F56A
  FFF2F55F  6125              cmp     #2, r5
  FFF2F561  11                beq.s   loc_FFF2F56A  ; XREF OUT: 0xFFF2F56A:loc_FFF2F56A
  FFF2F562  6135              cmp     #3, r5
  FFF2F564  16                beq.s   loc_FFF2F56A  ; XREF OUT: 0xFFF2F56A:loc_FFF2F56A
  FFF2F565  6145              cmp     #4, r5
  FFF2F567  3BCF00            bne.w   loc_FFF2F636  ; XREF OUT: 0xFFF2F636:loc_FFF2F636
loc_FFF2F56A:
  ; XREF IN: 0xFFF2F55D(Code_Near_Jump), 0xFFF2F561(Code_Near_Jump), 0xFFF2F564(Code_Near_Jump)
  FFF2F56A  F9F42700          mov.b   #0, 27h[r15]
  FFF2F56E  3F6D08            rtsd    #20h, r6-r13 ; ' '
  FFF2F571  FB9217B20000      mov.l   #byte_B217, r9  ; XREF OUT: 0x0000B217:byte_B217
  FFF2F577  EF91              mov.l   r9, r1
  FFF2F579  393EF1            bsr.w   sub_FFF2E6B7  ; XREF OUT: 0xFFF2E6B7:sub_FFF2E6B7
  FFF2F57C  71930E            add     #0Eh, r9, r3
  FFF2F57F  719204            add     #4, r9, r2
  FFF2F582  719102            add     #2, r9, r1
  FFF2F585  FBC254B10000      mov.l   #byte_B154, r12  ; XREF OUT: 0x0000B154:byte_B154
  FFF2F58B  39DCF0            bsr.w   sub_FFF2E667  ; XREF OUT: 0xFFF2E667:sub_FFF2E667
  FFF2F58E  EFC1              mov.l   r12, r1
  FFF2F590  058EBC01          bsr.a   sub_FFF4B21E  ; XREF OUT: 0xFFF4B21E:sub_FFF4B21E
  FFF2F594  6607              mov.l   #0, r7
  FFF2F596  EF1B              mov.l   r1, r11
  FFF2F598  EF78              mov.l   r7, r8
  FFF2F59A  719A06            add     #6, r9, r10
  FFF2F59D  FB628BAF0000      mov.l   #byte_AF8B, r6  ; XREF OUT: 0x0000AF8B:byte_AF8B
  FFF2F5A3  FBD222340000      mov.l   #byte_3422, r13  ; XREF OUT: 0x00003422:byte_3422
loc_FFF2F5A9:
  ; XREF IN: 0xFFF2F5DD(Code_Near_Jump)
  FFF2F5A9  5CD3              movu.w  [r13], r3
  FFF2F5AB  FF2F8A            add     r8, r10, r15
  FFF2F5AE  4B73              add     r7, r3
  FFF2F5B0  755340            cmp     #40h, r3 ; '@'
  FFF2F5B3  2A1B              bgt.b   loc_FFF2F5CE  ; XREF OUT: 0xFFF2F5CE:loc_FFF2F5CE
  FFF2F5B5  EF35              mov.l   r3, r5
  FFF2F5B7  6335              mul     #3, r5
  FFF2F5B9  4B65              add     r6, r5
  FFF2F5BB  5C55              movu.w  [r5], r5
  FFF2F5BD  47B5              cmp     r11, r5
  FFF2F5BF  200C              beq.b   loc_FFF2F5CB  ; XREF OUT: 0xFFF2F5CB:loc_FFF2F5CB
  FFF2F5C1  EFF1              mov.l   r15, r1
  FFF2F5C3  5B52              movu.b  r5, r2
  FFF2F5C5  056BBC01          bsr.a   sub_FFF4B230  ; XREF OUT: 0xFFF4B230:sub_FFF4B230
  FFF2F5C9  2E0E              bra.b   loc_FFF2F5D7  ; XREF OUT: 0xFFF2F5D7:loc_FFF2F5D7
loc_FFF2F5CB:
  ; XREF IN: 0xFFF2F5BF(Code_Near_Jump)
  FFF2F5CB  D0CF              mov.w   [r12], [r15]
  FFF2F5CD  0A                bra.s   loc_FFF2F5D7  ; XREF OUT: 0xFFF2F5D7:loc_FFF2F5D7
loc_FFF2F5CE:
  ; XREF IN: 0xFFF2F5B3(Code_Near_Jump)
  FFF2F5CE  EFF1              mov.l   r15, r1
  FFF2F5D0  6623              mov.l   #2, r3
  FFF2F5D2  7542FF            mov.l   #-1, r2
  FFF2F5D5  7F88              sstr.b
loc_FFF2F5D7:
  ; XREF IN: 0xFFF2F5C9(Code_Near_Jump), 0xFFF2F5CD(Code_Near_Jump)
  FFF2F5D7  6217              add     #1, r7
  FFF2F5D9  6228              add     #2, r8
  FFF2F5DB  6147              cmp     #4, r7
  FFF2F5DD  29CC              blt.b   loc_FFF2F5A9  ; XREF OUT: 0xFFF2F5A9:loc_FFF2F5A9
  FFF2F5DF  71920F            add     #0Fh, r9, r2
  FFF2F5E2  6601              mov.l   #0, r1
  FFF2F5E4  053B5AFF          bsr.a   sub_FFF2501F  ; XREF OUT: 0xFFF2501F:sub_FFF2501F
  FFF2F5E8  59950F            movu.b  0Fh[r9], r5
  FFF2F5EB  6115              cmp     #1, r5
  FFF2F5ED  200C              beq.b   loc_FFF2F5F9  ; XREF OUT: 0xFFF2F5F9:loc_FFF2F5F9
  FFF2F5EF  6125              cmp     #2, r5
  FFF2F5F1  10                beq.s   loc_FFF2F5F9  ; XREF OUT: 0xFFF2F5F9:loc_FFF2F5F9
  FFF2F5F2  6135              cmp     #3, r5
  FFF2F5F4  15                beq.s   loc_FFF2F5F9  ; XREF OUT: 0xFFF2F5F9:loc_FFF2F5F9
  FFF2F5F5  6145              cmp     #4, r5
  FFF2F5F7  213F              bne.b   loc_FFF2F636  ; XREF OUT: 0xFFF2F636:loc_FFF2F636
loc_FFF2F5F9:
  ; XREF IN: 0xFFF2F5ED(Code_Near_Jump), 0xFFF2F5F1(Code_Near_Jump), 0xFFF2F5F4(Code_Near_Jump)
  FFF2F5F9  F9940E00          mov.b   #0, 0Eh[r9]
  FFF2F5FD  3F6D08            rtsd    #20h, r6-r13 ; ' '
  FFF2F600  391B25            bsr.w   sub_FFF31B1B  ; XREF OUT: 0xFFF31B1B:sub_FFF31B1B
  FFF2F603  3F6D08            rtsd    #20h, r6-r13 ; ' '
  FFF2F606  399225            bsr.w   sub_FFF31B98  ; XREF OUT: 0xFFF31B98:sub_FFF31B98
  FFF2F609  3F6D08            rtsd    #20h, r6-r13 ; ' '
  FFF2F60C  390B26            bsr.w   sub_FFF31C17  ; XREF OUT: 0xFFF31C17:sub_FFF31C17
  FFF2F60F  3F6D08            rtsd    #20h, r6-r13 ; ' '
  FFF2F612  396526            bsr.w   sub_FFF31C77  ; XREF OUT: 0xFFF31C77:sub_FFF31C77
  FFF2F615  3F6D08            rtsd    #20h, r6-r13 ; ' '
  FFF2F618  394332            bsr.w   sub_FFF3285B  ; XREF OUT: 0xFFF3285B:sub_FFF3285B
  FFF2F61B  3F6D08            rtsd    #20h, r6-r13 ; ' '
  FFF2F61E  39B332            bsr.w   sub_FFF328D1  ; XREF OUT: 0xFFF328D1:sub_FFF328D1
  FFF2F621  3F6D08            rtsd    #20h, r6-r13 ; ' '
  FFF2F624  39FC32            bsr.w   sub_FFF32920  ; XREF OUT: 0xFFF32920:sub_FFF32920
  FFF2F627  3F6D08            rtsd    #20h, r6-r13 ; ' '
  FFF2F62A  399226            bsr.w   sub_FFF31CBC  ; XREF OUT: 0xFFF31CBC:sub_FFF31CBC
  FFF2F62D  3F6D08            rtsd    #20h, r6-r13 ; ' '
  FFF2F630  394E27            bsr.w   sub_FFF31D7E  ; XREF OUT: 0xFFF31D7E:sub_FFF31D7E
  FFF2F633  3F6D08            rtsd    #20h, r6-r13 ; ' '
loc_FFF2F636:
  ; XREF IN: 0xFFF2F4F3(Code_Near_Jump), 0xFFF2F567(Code_Near_Jump), 0xFFF2F5F7(Code_Near_Jump)
  FFF2F636  3F6D08            rtsd    #20h, r6-r13
