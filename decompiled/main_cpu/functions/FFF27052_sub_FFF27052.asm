; ============================================================================
; Function: sub_FFF27052
; Address:  0xFFF27052 - 0xFFF27237 (size=485 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2739A (sub_FFF2739A) [Code_Near_Jump]
; Callees (9):
;   -> 0xFFF1A9C9 (sub_FFF1A9C9) [Code_Near_Call]
;   -> 0xFFF2B194 (sub_FFF2B194) [Code_Near_Call]
;   -> 0xFFF2B0F0 (sub_FFF2B0F0) [Code_Near_Call]
;   -> 0xFFF2AF85 (sub_FFF2AF85) [Code_Near_Call]
;   -> 0xFFF2507E (sub_FFF2507E) [Code_Near_Call]
;   -> 0xFFF2AF36 (sub_FFF2AF36) [Code_Near_Call]
;   -> 0xFFF2509E (sub_FFF2509E) [Code_Near_Call]
;   -> 0xFFF28053 (sub_FFF28053) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
; Strings referenced (4):
;   0xFFF9B69D: '1A1B2A2B3A3BC1C2C1C2CALL1CALL2CALL1CALL2'
;   0xFFF9B9F3: 'LSB   LSB-D USB   USB-D CW    CW    CW-R  CW-R  RTTY  RTTY  RTTY-RRTTY-RAM    AM-D  FM    FM-D  DV    DV    WFM   WFM   '
;   0xFFF9E867: '---\t---\t--'
;   0xFFF9E872: '------'
; ============================================================================

sub_FFF27052:
  ; XREF IN: 0xFFF2739A(Code_Near_Jump)
  FFF27052  6E6C              pushm   r6-r12
  FFF27054  6080              sub     #8, sp
  FFF27056  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2705C  B94D              movu.w  0Ah[r4], r5
  FFF2705E  755524            cmp     #24h, r5 ; '$'
  FFF27061  3B9000            bne.w   loc_FFF270F1  ; XREF OUT: 0xFFF270F1:loc_FFF270F1
  FFF27064  FB5254080000      mov.l   #byte_854, r5  ; XREF OUT: 0x00000854:byte_854
  FFF2706A  B5D7              movu.b  16h[r5], r7
  FFF2706C  595817            movu.b  17h[r5], r8
  FFF2706F  EC59              mov.l   [r5], r9
  FFF27071  595B04            movu.b  4[r5], r11
  FFF27074  595A05            movu.b  5[r5], r10
  FFF27077  FB521BA80000      mov.l   #byte_A81B, r5  ; XREF OUT: 0x0000A81B:byte_A81B
  FFF2707D  FBC25A080000      mov.l   #byte_85A, r12  ; XREF OUT: 0x0000085A:byte_85A
  FFF27083  F457              btst    #7, [r5].b
  FFF27085  3A3101            beq.w   loc_FFF271B6  ; XREF OUT: 0xFFF271B6:loc_FFF271B6
  FFF27088  755764            cmp     #64h, r7 ; 'd'
  FFF2708B  2832              bge.b   loc_FFF270BD  ; XREF OUT: 0xFFF270BD:loc_FFF270BD
  FFF2708D  FB42A7B20000      mov.l   #byte_B2A7, r4  ; XREF OUT: 0x0000B2A7:byte_B2A7
  FFF27093  F84400            mov.b   #0, [r4]
  FFF27096  718541            add     #41h, r8, r5 ; 'A'
  FFF27099  FB42A3B20000      mov.l   #byte_B2A3, r4  ; XREF OUT: 0x0000B2A3:byte_B2A3
  FFF2709F  C345              mov.b   r5, [r4]
  FFF270A1  3C412D            mov.b   #2Dh, 1[r4] ; '-'
  FFF270A4  EF71              mov.l   r7, r1
  FFF270A6  052339FF          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF270AA  C301              mov.b   r1, 8+var_8[sp]
  FFF270AC  6040              sub     #4, sp
  FFF270AE  710104            add     #0Ch+var_8, sp, r1
  FFF270B1  F80506            mov.w   #6, 0Ch+var_C[sp]
  FFF270B4  FB22A5B20000      mov.l   #byte_B2A5, r2  ; XREF OUT: 0x0000B2A5:byte_B2A5
  FFF270BA  38B100            bra.w   loc_FFF2716B  ; XREF OUT: 0xFFF2716B:loc_FFF2716B
loc_FFF270BD:
  ; XREF IN: 0xFFF2708B(Code_Near_Jump)
  FFF270BD  71759C            add     #-64h, r7, r5
  FFF270C0  FB329DB6F9FF      mov.l   #unk_FFF9B69D, r3  ; XREF OUT: 0xFFF9B69D:unk_FFF9B69D
  FFF270C6  6C15              shll    #1, r5
  FFF270C8  4B53              add     r5, r3
  FFF270CA  75576A            cmp     #6Ah, r7 ; 'j'
  FFF270CD  2805              bge.b   loc_FFF270D2  ; XREF OUT: 0xFFF270D2:loc_FFF270D2
  FFF270CF  38D600            bra.w   loc_FFF271A5  ; XREF OUT: 0xFFF271A5:loc_FFF271A5
loc_FFF270D2:
  ; XREF IN: 0xFFF270CD(Code_Near_Jump)
  FFF270D2  FB42A7B20000      mov.l   #byte_B2A7, r4  ; XREF OUT: 0x0000B2A7:byte_B2A7
  FFF270D8  75576C            cmp     #6Ch, r7 ; 'l'
  FFF270DB  2806              bge.b   loc_FFF270E1  ; XREF OUT: 0xFFF270E1:loc_FFF270E1
  FFF270DD  F84401            mov.b   #1, [r4]
  FFF270E0  0C                bra.s   loc_FFF270E4  ; XREF OUT: 0xFFF270E4:loc_FFF270E4
loc_FFF270E1:
  ; XREF IN: 0xFFF270DB(Code_Near_Jump)
  FFF270E1  F84402            mov.b   #2, [r4]
loc_FFF270E4:
  ; XREF IN: 0xFFF270E0(Code_Near_Jump)
  FFF270E4  FB52A3B20000      mov.l   #byte_B2A3, r5  ; XREF OUT: 0x0000B2A3:byte_B2A3
  FFF270EA  F8592D20          mov.w   #202Dh, [r5]
  FFF270EE  38C000            bra.w   loc_FFF271AE  ; XREF OUT: 0xFFF271AE:loc_FFF271AE
loc_FFF270F1:
  ; XREF IN: 0xFFF27061(Code_Near_Jump)
  FFF270F1  05A34000          bsr.a   sub_FFF2B194  ; XREF OUT: 0xFFF2B194:sub_FFF2B194
  FFF270F5  FB3209D40000      mov.l   #byte_D409, r3  ; XREF OUT: 0x0000D409:byte_D409
  FFF270FB  EF16              mov.l   r1, r6
  FFF270FD  EF17              mov.l   r1, r7
  FFF270FF  593801            movu.b  1[r3], r8
  FFF27102  05EE3F00          bsr.a   sub_FFF2B0F0  ; XREF OUT: 0xFFF2B0F0:sub_FFF2B0F0
  FFF27106  FB424ED50000      mov.l   #byte_D54E, r4  ; XREF OUT: 0x0000D54E:byte_D54E
  FFF2710C  594B04            movu.b  4[r4], r11
  FFF2710F  F54705            btst    #7, 5[r4].b
  FFF27112  FCDB52            scgeu.l r5
  FFF27115  EC49              mov.l   [r4], r9
  FFF27117  64FB              and     #0Fh, r11
  FFF27119  EF5A              mov.l   r5, r10
  FFF2711B  FBC296D50000      mov.l   #byte_D596, r12  ; XREF OUT: 0x0000D596:byte_D596
  FFF27121  755664            cmp     #64h, r6 ; 'd'
  FFF27124  2852              bge.b   loc_FFF27176  ; XREF OUT: 0xFFF27176:loc_FFF27176
  FFF27126  FB3209D40000      mov.l   #byte_D409, r3  ; XREF OUT: 0x0000D409:byte_D409
  FFF2712C  FB42A7B20000      mov.l   #byte_B2A7, r4  ; XREF OUT: 0x0000B2A7:byte_B2A7
  FFF27132  5831              movu.b  [r3], r1
  FFF27134  F84400            mov.b   #0, [r4]
  FFF27137  054E3E00          bsr.a   sub_FFF2AF85  ; XREF OUT: 0xFFF2AF85:sub_FFF2AF85
  FFF2713B  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF27141  6101              cmp     #0, r1
  FFF27143  FCFD51B2          bmne    #7, -4Eh[r5].b
  FFF27147  718541            add     #41h, r8, r5 ; 'A'
  FFF2714A  FB42A3B20000      mov.l   #byte_B2A3, r4  ; XREF OUT: 0x0000B2A3:byte_B2A3
  FFF27150  C345              mov.b   r5, [r4]
  FFF27152  3C412D            mov.b   #2Dh, 1[r4] ; '-'
  FFF27155  EF71              mov.l   r7, r1
  FFF27157  057238FF          bsr.a   sub_FFF1A9C9  ; XREF OUT: 0xFFF1A9C9:sub_FFF1A9C9
  FFF2715B  8101              mov.b   r1, 8+var_4[sp]
  FFF2715D  6040              sub     #4, sp
  FFF2715F  F80506            mov.w   #6, 0Ch+var_C[sp]
  FFF27162  FB22A5B20000      mov.l   #byte_B2A5, r2  ; XREF OUT: 0x0000B2A5:byte_B2A5
  FFF27168  710108            add     #0Ch+var_4, sp, r1
loc_FFF2716B:
  ; XREF IN: 0xFFF270BA(Code_Near_Jump)
  FFF2716B  6624              mov.l   #2, r4
  FFF2716D  6613              mov.l   #1, r3
  FFF2716F  390FDF            bsr.w   sub_FFF2507E  ; XREF OUT: 0xFFF2507E:sub_FFF2507E
  FFF27172  6240              add     #4, sp
  FFF27174  2E42              bra.b   loc_FFF271B6  ; XREF OUT: 0xFFF271B6:loc_FFF271B6
loc_FFF27176:
  ; XREF IN: 0xFFF27124(Code_Near_Jump)
  FFF27176  71759C            add     #-64h, r7, r5
  FFF27179  FB329DB6F9FF      mov.l   #unk_FFF9B69D, r3  ; XREF OUT: 0xFFF9B69D:unk_FFF9B69D
  FFF2717F  6C15              shll    #1, r5
  FFF27181  4B53              add     r5, r3
  FFF27183  75566A            cmp     #6Ah, r6 ; 'j'
  FFF27186  291F              blt.b   loc_FFF271A5  ; XREF OUT: 0xFFF271A5:loc_FFF271A5
  FFF27188  FB42A7B20000      mov.l   #byte_B2A7, r4  ; XREF OUT: 0x0000B2A7:byte_B2A7
  FFF2718E  75566C            cmp     #6Ch, r6 ; 'l'
  FFF27191  2806              bge.b   loc_FFF27197  ; XREF OUT: 0xFFF27197:loc_FFF27197
  FFF27193  F84401            mov.b   #1, [r4]
  FFF27196  0C                bra.s   loc_FFF2719A  ; XREF OUT: 0xFFF2719A:loc_FFF2719A
loc_FFF27197:
  ; XREF IN: 0xFFF27191(Code_Near_Jump)
  FFF27197  F84402            mov.b   #2, [r4]
loc_FFF2719A:
  ; XREF IN: 0xFFF27196(Code_Near_Jump)
  FFF2719A  FB52A3B20000      mov.l   #byte_B2A3, r5  ; XREF OUT: 0x0000B2A3:byte_B2A3
  FFF271A0  F8592D20          mov.w   #202Dh, [r5]
  FFF271A4  0A                bra.s   loc_FFF271AE  ; XREF OUT: 0xFFF271AE:loc_FFF271AE
loc_FFF271A5:
  ; XREF IN: 0xFFF270CF(Code_Near_Jump), 0xFFF27186(Code_Near_Jump)
  FFF271A5  FB42A7B20000      mov.l   #byte_B2A7, r4  ; XREF OUT: 0x0000B2A7:byte_B2A7
  FFF271AB  F84400            mov.b   #0, [r4]
loc_FFF271AE:
  ; XREF IN: 0xFFF270EE(Code_Near_Jump), 0xFFF271A4(Code_Near_Jump)
  FFF271AE  FB42A5B20000      mov.l   #byte_B2A5, r4  ; XREF OUT: 0x0000B2A5:byte_B2A5
  FFF271B4  D034              mov.w   [r3], [r4]
loc_FFF271B6:
  ; XREF IN: 0xFFF27085(Code_Near_Jump), 0xFFF27174(Code_Near_Jump)
  FFF271B6  EF72              mov.l   r7, r2
  FFF271B8  EF81              mov.l   r8, r1
  FFF271BA  057C3D00          bsr.a   sub_FFF2AF36  ; XREF OUT: 0xFFF2AF36:sub_FFF2AF36
  FFF271BE  6101              cmp     #0, r1
  FFF271C0  2154              bne.b   loc_FFF27214  ; XREF OUT: 0xFFF27214:loc_FFF27214
  FFF271C2  6040              sub     #4, sp
  FFF271C4  F80401            mov.b   #1, 0Ch+var_C[sp]
  FFF271C7  FB12A8B20000      mov.l   #byte_B2A8, r1  ; XREF OUT: 0x0000B2A8:byte_B2A8
  FFF271CD  6614              mov.l   #1, r4
  FFF271CF  6603              mov.l   #0, r3
  FFF271D1  EF92              mov.l   r9, r2
  FFF271D3  39CBDE            bsr.w   sub_FFF2509E  ; XREF OUT: 0xFFF2509E:sub_FFF2509E
  FFF271D6  6240              add     #4, sp
  FFF271D8  FB12A8B20000      mov.l   #byte_B2A8, r1  ; XREF OUT: 0x0000B2A8:byte_B2A8
  FFF271DE  6694              mov.l   #9, r4
  FFF271E0  75432E            mov.l   #2Eh, r3 ; '.'
  FFF271E3  66A2              mov.l   #0Ah, r2
  FFF271E5  396E0E            bsr.w   sub_FFF28053  ; XREF OUT: 0xFFF28053:sub_FFF28053
  FFF271E8  5BA4              movu.b  r10, r4
  FFF271EA  EFB5              mov.l   r11, r5
  FFF271EC  6364              mul     #6, r4
  FFF271EE  63C5              mul     #0Ch, r5
  FFF271F0  FB22F3B9F9FF      mov.l   #aLsbLsbDUsbUsbD, r2; "LSB   LSB-D USB   USB-D CW    CW    CW-"...  ; XREF OUT: 0xFFF9B9F3:aLsbLsbDUsbUsbD
  FFF271F6  4B54              add     r5, r4
  FFF271F8  FB12B2B20000      mov.l   #byte_B2B2, r1  ; XREF OUT: 0x0000B2B2:byte_B2B2
  FFF271FE  4B42              add     r4, r2
  FFF27200  6663              mov.l   #6, r3
  FFF27202  7F8F              smovf
  FFF27204  FB12B8B20000      mov.l   #byte_B2B8, r1  ; XREF OUT: 0x0000B2B8:byte_B2B8
  FFF2720A  754310            mov.l   #10h, r3
  FFF2720D  EFC2              mov.l   r12, r2
  FFF2720F  7F8F              smovf
  FFF27211  3F6C09            rtsd    #24h, r6-r12 ; '$'
loc_FFF27214:
  ; XREF IN: 0xFFF271C0(Code_Near_Jump)
  FFF27214  FB2267E8F9FF      mov.l   #asc_FFF9E867, r2; "---\t---\t--"  ; XREF OUT: 0xFFF9E867:asc_FFF9E867
  FFF2721A  FB12A8B20000      mov.l   #byte_B2A8, r1  ; XREF OUT: 0x0000B2A8:byte_B2A8
  FFF27220  05E738FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF27224  FB2272E8F9FF      mov.l   #asc_FFF9E872, r2; "------"  ; XREF OUT: 0xFFF9E872:asc_FFF9E872
  FFF2722A  FB12B2B20000      mov.l   #byte_B2B2, r1  ; XREF OUT: 0x0000B2B2:byte_B2B2
  FFF27230  05D738FF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF27234  3F6C09            rtsd    #24h, r6-r12
