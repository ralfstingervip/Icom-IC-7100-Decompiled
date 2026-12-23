; ============================================================================
; Function: sub_FFF69D19
; Address:  0xFFF69D19 - 0xFFF69EFF (size=486 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A30E (sub_FFF6A2BA) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF5E27D (sub_FFF5E27D) [Code_Near_Call]
;   -> 0xFFF6B778 (sub_FFF6B778) [Code_Near_Call]
;   -> 0xFFF6B793 (sub_FFF6B793) [Code_Near_Call]
;   -> 0xFFF5CFDB (sub_FFF5CFDB) [Code_Near_Call]
;   -> 0xFFF6B9D2 (sub_FFF6B9D2) [Code_Near_Call]
;   -> 0xFFF68CE0 (sub_FFF68CE0) [Code_Near_Call]
;   -> 0xFFF5CFC9 (sub_FFF5CFC9) [Code_Near_Call]
;   -> 0xFFF5DEEE (sub_FFF5DEEE) [Code_Near_Call]
;   -> 0xFFF5DE6D (sub_FFF5DE6D) [Code_Near_Call]
;   -> 0xFFF5DC2F (sub_FFF5DC2F) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9F280: 'C:\\IC-7100\\Setting'
;   0xFFF9F293: 'C:\\IC-7100\\Voice'
; ============================================================================

sub_FFF69D19:
  ; XREF IN: 0xFFF6A30E(Code_Near_Call)
  FFF69D19  6E6A              pushm   r6-r10
  FFF69D1B  6040              sub     #4, sp
  FFF69D1D  FBA2581C0100      mov.l   #byte_11C58, r10  ; XREF OUT: 0x00011C58:byte_11C58
  FFF69D23  C3A1              mov.b   r1, [r10]
  FFF69D25  5B11              movu.b  r1, r1
  FFF69D27  755117            cmp     #17h, r1
  FFF69D2A  10                beq.s   loc_FFF69D32  ; XREF OUT: 0xFFF69D32:loc_FFF69D32
  FFF69D2B  6141              cmp     #4, r1
  FFF69D2D  2055              beq.b   loc_FFF69D82  ; XREF OUT: 0xFFF69D82:loc_FFF69D82
  FFF69D2F  380B01            bra.w   loc_FFF69E3A  ; XREF OUT: 0xFFF69E3A:loc_FFF69E3A
loc_FFF69D32:
  ; XREF IN: 0xFFF69D2A(Code_Near_Jump)
  FFF69D32  EF01              mov.l   sp, r1
  FFF69D34  054945FF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF69D38  6101              cmp     #0, r1
  FFF69D3A  17                beq.s   loc_FFF69D41  ; XREF OUT: 0xFFF69D41:loc_FFF69D41
  FFF69D3B  7501FF            cmp     #-1, r1
  FFF69D3E  3BFC00            bne.w   loc_FFF69E3A  ; XREF OUT: 0xFFF69E3A:loc_FFF69E3A
loc_FFF69D41:
  ; XREF IN: 0xFFF69D3A(Code_Near_Jump)
  FFF69D41  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF69D47  595379            movu.b  79h[r5], r3
  FFF69D4A  F55778            btst    #7, 78h[r5].b
  FFF69D4D  2123              bne.b   loc_FFF69D70  ; XREF OUT: 0xFFF69D70:loc_FFF69D70
  FFF69D4F  EF35              mov.l   r3, r5
  FFF69D51  FB4200230000      mov.l   #byte_2300, r4  ; XREF OUT: 0x00002300:byte_2300
  FFF69D57  76159400          mul     #94h, r5
  FFF69D5B  4B54              add     r5, r4
  FFF69D5D  F14790            bset    #7, 90h[r4].b
  FFF69D60  7501FF            cmp     #-1, r1
  FFF69D63  1C                bne.s   loc_FFF69D67  ; XREF OUT: 0xFFF69D67:loc_FFF69D67
  FFF69D64  3C4100            mov.b   #0, 1[r4]
loc_FFF69D67:
  ; XREF IN: 0xFFF69D63(Code_Near_Jump)
  FFF69D67  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF69D6D  F054              bset    #4, [r5].b
  FFF69D6F  09                bra.s   loc_FFF69D78  ; XREF OUT: 0xFFF69D78:loc_FFF69D78
loc_FFF69D70:
  ; XREF IN: 0xFFF69D4D(Code_Near_Jump)
  FFF69D70  39081A            bsr.w   sub_FFF6B778  ; XREF OUT: 0xFFF6B778:sub_FFF6B778
  FFF69D73  6601              mov.l   #0, r1
  FFF69D75  391E1A            bsr.w   sub_FFF6B793  ; XREF OUT: 0xFFF6B793:sub_FFF6B793
loc_FFF69D78:
  ; XREF IN: 0xFFF69D6F(Code_Near_Jump)
  FFF69D78  056332FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF69D7C  F8A400            mov.b   #0, [r10]
  FFF69D7F  38C200            bra.w   loc_FFF69E41  ; XREF OUT: 0xFFF69E41:loc_FFF69E41
loc_FFF69D82:
  ; XREF IN: 0xFFF69D2D(Code_Near_Jump)
  FFF69D82  EF01              mov.l   sp, r1
  FFF69D84  05F944FF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF69D88  6101              cmp     #0, r1
  FFF69D8A  3BA500            bne.w   loc_FFF69E2F  ; XREF OUT: 0xFFF69E2F:loc_FFF69E2F
  FFF69D8D  FB92CFC00000      mov.l   #byte_C0CF, r9  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF69D93  5D9505            movu.w  0Ah[r9], r5
  FFF69D96  755572            cmp     #72h, r5 ; 'r'
  FFF69D99  2131              bne.b   loc_FFF69DCA  ; XREF OUT: 0xFFF69DCA:loc_FFF69DCA
  FFF69D9B  FBF284220000      mov.l   #byte_2284, r15  ; XREF OUT: 0x00002284:byte_2284
  FFF69DA1  5DF503            movu.w  6[r15], r5
  FFF69DA4  6105              cmp     #0, r5
  FFF69DA6  2124              bne.b   loc_FFF69DCA  ; XREF OUT: 0xFFF69DCA:loc_FFF69DCA
  FFF69DA8  6637              mov.l   #3, r7
  FFF69DAA  754660            mov.l   #60h, r6 ; '`'
  FFF69DAD  FB8260130000      mov.l   #byte_1360, r8  ; XREF OUT: 0x00001360:byte_1360
loc_FFF69DB3:
  ; XREF IN: 0xFFF69DC5(Code_Near_Jump)
  FFF69DB3  718130            add     #30h, r8, r1 ; '0'
  FFF69DB6  FF2286            add     r8, r6, r2
  FFF69DB9  4B61              add     r6, r1
  FFF69DBB  754330            mov.l   #30h, r3 ; '0'
  FFF69DBE  7F8F              smovf
  FFF69DC0  7166D0            add     #-30h, r6, r6
  FFF69DC3  6017              sub     #1, r7
  FFF69DC5  21EE              bne.b   loc_FFF69DB3  ; XREF OUT: 0xFFF69DB3:loc_FFF69DB3
  FFF69DC7  F8843C            mov.b   #3Ch, [r8] ; '<'
loc_FFF69DCA:
  ; XREF IN: 0xFFF69D99(Code_Near_Jump), 0xFFF69DA6(Code_Near_Jump)
  FFF69DCA  FBF2ABD50000      mov.l   #byte_D5AB, r15  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF69DD0  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF69DD6  F0F4              bset    #4, [r15].b
  FFF69DD8  F55778            btst    #7, 78h[r5].b
  FFF69DDB  2140              bne.b   loc_FFF69E1B  ; XREF OUT: 0xFFF69E1B:loc_FFF69E1B
  FFF69DDD  FB62B6220000      mov.l   #byte_22B6, r6  ; XREF OUT: 0x000022B6:byte_22B6
  FFF69DE3  EF61              mov.l   r6, r1
  FFF69DE5  754315            mov.l   #15h, r3
  FFF69DE8  6602              mov.l   #0, r2
  FFF69DEA  7F88              sstr.b
  FFF69DEC  FBF284220000      mov.l   #byte_2284, r15  ; XREF OUT: 0x00002284:byte_2284
  FFF69DF2  5DF402            movu.w  4[r15], r4
  FFF69DF5  FB2260130000      mov.l   #byte_1360, r2  ; XREF OUT: 0x00001360:byte_1360
  FFF69DFB  6434              and     #3, r4
  FFF69DFD  751430            mul     #30h, r4 ; '0'
  FFF69E00  4B42              add     r4, r2
  FFF69E02  B523              movu.b  14h[r2], r3
  FFF69E04  EF61              mov.l   r6, r1
  FFF69E06  7F8F              smovf
  FFF69E08  5D9505            movu.w  0Ah[r9], r5
  FFF69E0B  755535            cmp     #35h, r5 ; '5'
  FFF69E0E  210D              bne.b   loc_FFF69E1B  ; XREF OUT: 0xFFF69E1B:loc_FFF69E1B
  FFF69E10  EF62              mov.l   r6, r2
  FFF69E12  FB12A1220000      mov.l   #byte_22A1, r1  ; XREF OUT: 0x000022A1:byte_22A1
  FFF69E18  39BA1B            bsr.w   sub_FFF6B9D2  ; XREF OUT: 0xFFF6B9D2:sub_FFF6B9D2
loc_FFF69E1B:
  ; XREF IN: 0xFFF69DDB(Code_Near_Jump), 0xFFF69E0E(Code_Near_Jump)
  FFF69E1B  F8A400            mov.b   #0, [r10]
  FFF69E1E  05BD31FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF69E22  39BEEE            bsr.w   sub_FFF68CE0  ; XREF OUT: 0xFFF68CE0:sub_FFF68CE0
  FFF69E25  FBF2ABD50000      mov.l   #byte_D5AB, r15  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF69E2B  F0F4              bset    #4, [r15].b
  FFF69E2D  2E0D              bra.b   loc_FFF69E3A  ; XREF OUT: 0xFFF69E3A:loc_FFF69E3A
loc_FFF69E2F:
  ; XREF IN: 0xFFF69D8A(Code_Near_Jump)
  FFF69E2F  7501FF            cmp     #-1, r1
  FFF69E32  18                bne.s   loc_FFF69E3A  ; XREF OUT: 0xFFF69E3A:loc_FFF69E3A
  FFF69E33  F8A400            mov.b   #0, [r10]
  FFF69E36  05A531FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
loc_FFF69E3A:
  ; XREF IN: 0xFFF69D2F(Code_Near_Jump), 0xFFF69D3E(Code_Near_Jump), 0xFFF69E2D(Code_Near_Jump), 0xFFF69E32(Code_Near_Jump)
  FFF69E3A  58A5              movu.b  [r10], r5
  FFF69E3C  6105              cmp     #0, r5
  FFF69E3E  3BBC00            bne.w   loc_FFF69EFA  ; XREF OUT: 0xFFF69EFA:loc_FFF69EFA
loc_FFF69E41:
  ; XREF IN: 0xFFF69D7F(Code_Near_Jump)
  FFF69E41  FB6284220000      mov.l   #byte_2284, r6  ; XREF OUT: 0x00002284:byte_2284
  FFF69E47  F56778            btst    #7, 78h[r6].b
  FFF69E4A  2076              beq.b   loc_FFF69EC0  ; XREF OUT: 0xFFF69EC0:loc_FFF69EC0
  FFF69E4C  FB92CFC00000      mov.l   #byte_C0CF, r9  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF69E52  5D9505            movu.w  0Ah[r9], r5
  FFF69E55  755535            cmp     #35h, r5 ; '5'
  FFF69E58  2124              bne.b   loc_FFF69E7C  ; XREF OUT: 0xFFF69E7C:loc_FFF69E7C
  FFF69E5A  056F31FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF69E5E  6101              cmp     #0, r1
  FFF69E60  2060              beq.b   loc_FFF69EC0  ; XREF OUT: 0xFFF69EC0:loc_FFF69EC0
  FFF69E62  F16F78            bclr    #7, 78h[r6].b
  FFF69E65  FBF284220000      mov.l   #byte_2284, r15  ; XREF OUT: 0x00002284:byte_2284
  FFF69E6B  5DF203            movu.w  6[r15], r2
  FFF69E6E  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF69E74  6603              mov.l   #0, r3
  FFF69E76  057840FF          bsr.a   sub_FFF5DEEE  ; XREF OUT: 0xFFF5DEEE:sub_FFF5DEEE
  FFF69E7A  2E40              bra.b   loc_FFF69EBA  ; XREF OUT: 0xFFF69EBA:loc_FFF69EBA
loc_FFF69E7C:
  ; XREF IN: 0xFFF69E58(Code_Near_Jump)
  FFF69E7C  755572            cmp     #72h, r5 ; 'r'
  FFF69E7F  12                beq.s   loc_FFF69E89  ; XREF OUT: 0xFFF69E89:loc_FFF69E89
  FFF69E80  755573            cmp     #73h, r5 ; 's'
  FFF69E83  16                beq.s   loc_FFF69E89  ; XREF OUT: 0xFFF69E89:loc_FFF69E89
  FFF69E84  F16F78            bclr    #7, 78h[r6].b
  FFF69E87  2E39              bra.b   loc_FFF69EC0  ; XREF OUT: 0xFFF69EC0:loc_FFF69EC0
loc_FFF69E89:
  ; XREF IN: 0xFFF69E7F(Code_Near_Jump), 0xFFF69E83(Code_Near_Jump)
  FFF69E89  054031FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF69E8D  6101              cmp     #0, r1
  FFF69E8F  2031              beq.b   loc_FFF69EC0  ; XREF OUT: 0xFFF69EC0:loc_FFF69EC0
  FFF69E91  5D9505            movu.w  0Ah[r9], r5
  FFF69E94  F16F78            bclr    #7, 78h[r6].b
  FFF69E97  6643              mov.l   #4, r3
  FFF69E99  755572            cmp     #72h, r5 ; 'r'
  FFF69E9C  1B                bne.s   loc_FFF69E9F  ; XREF OUT: 0xFFF69E9F:loc_FFF69E9F
  FFF69E9D  6633              mov.l   #3, r3
loc_FFF69E9F:
  ; XREF IN: 0xFFF69E9C(Code_Near_Jump)
  FFF69E9F  6605              mov.l   #0, r5
  FFF69EA1  7EA5              push.l  r5
  FFF69EA3  FBF284220000      mov.l   #byte_2284, r15  ; XREF OUT: 0x00002284:byte_2284
  FFF69EA9  5DF403            movu.w  6[r15], r4
  FFF69EAC  FB1280F2F9FF      mov.l   #aCIc7100Setting, r1; "C:\\IC-7100\\Setting"  ; XREF OUT: 0xFFF9F280:aCIc7100Setting
  FFF69EB2  6622              mov.l   #2, r2
  FFF69EB4  05B93FFF          bsr.a   sub_FFF5DE6D  ; XREF OUT: 0xFFF5DE6D:sub_FFF5DE6D
  FFF69EB8  6240              add     #4, sp
loc_FFF69EBA:
  ; XREF IN: 0xFFF69E7A(Code_Near_Jump)
  FFF69EBA  F16747            bset    #7, 47h[r6].b
  FFF69EBD  F8A404            mov.b   #4, [r10]
loc_FFF69EC0:
  ; XREF IN: 0xFFF69E4A(Code_Near_Jump), 0xFFF69E60(Code_Near_Jump), 0xFFF69E87(Code_Near_Jump), 0xFFF69E8F(Code_Near_Jump)
  FFF69EC0  F56708            btst    #7, 8[r6].b
  FFF69EC3  2037              beq.b   loc_FFF69EFA  ; XREF OUT: 0xFFF69EFA:loc_FFF69EFA
  FFF69EC5  FB92CFC00000      mov.l   #byte_C0CF, r9  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF69ECB  5D9505            movu.w  0Ah[r9], r5
  FFF69ECE  755534            cmp     #34h, r5 ; '4'
  FFF69ED1  2126              bne.b   loc_FFF69EF7  ; XREF OUT: 0xFFF69EF7:loc_FFF69EF7
  FFF69ED3  05F630FF          bsr.a   sub_FFF5CFC9  ; XREF OUT: 0xFFF5CFC9:sub_FFF5CFC9
  FFF69ED7  6101              cmp     #0, r1
  FFF69ED9  2021              beq.b   loc_FFF69EFA  ; XREF OUT: 0xFFF69EFA:loc_FFF69EFA
  FFF69EDB  F16F08            bclr    #7, 8[r6].b
  FFF69EDE  FBF284220000      mov.l   #byte_2284, r15  ; XREF OUT: 0x00002284:byte_2284
  FFF69EE4  5DF201            movu.w  2[r15], r2
  FFF69EE7  FB1293F2F9FF      mov.l   #aCIc7100Voice, r1; "C:\\IC-7100\\Voice"  ; XREF OUT: 0xFFF9F293:aCIc7100Voice
  FFF69EED  6603              mov.l   #0, r3
  FFF69EEF  05403DFF          bsr.a   sub_FFF5DC2F  ; XREF OUT: 0xFFF5DC2F:sub_FFF5DC2F
  FFF69EF3  F8A413            mov.b   #13h, [r10]
  FFF69EF6  0C                bra.s   loc_FFF69EFA  ; XREF OUT: 0xFFF69EFA:loc_FFF69EFA
loc_FFF69EF7:
  ; XREF IN: 0xFFF69ED1(Code_Near_Jump)
  FFF69EF7  F16F08            bclr    #7, 8[r6].b
loc_FFF69EFA:
  ; XREF IN: 0xFFF69E3E(Code_Near_Jump), 0xFFF69EC3(Code_Near_Jump), 0xFFF69ED9(Code_Near_Jump), 0xFFF69EF6(Code_Near_Jump)
  FFF69EFA  58A1              movu.b  [r10], r1
  FFF69EFC  3F6A06            rtsd    #18h, r6-r10
