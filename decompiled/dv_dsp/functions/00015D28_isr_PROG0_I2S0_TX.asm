; ============================================================================
; Function: isr_PROG0_I2S0_TX
; Address:  0x00015D28 - 0x00015FAD (size=645 bytes, chunks=1)
; Callees (2):
;   -> 0x00012993 (sub_12993) [Code_Near_Call]
;   -> 0x000159F2 (sub_159F2) [Code_Near_Call]
; ============================================================================

isr_PROG0_I2S0_TX:
  00015D28  F406F91F98        and     #0F91Fh, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  00015D2D  F506410098        or      #4100h, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  00015D32  46F5              bset    ARMS
  00015D34  4604              bclr    AR0LC
  00015D36  4614              bclr    AR1LC
  00015D38  4624              bclr    AR2LC
  00015D3A  4634              bclr    AR3LC
  00015D3C  4644              bclr    AR4LC
  00015D3E  4654              bclr    AR5LC
  00015D40  4664              bclr    AR6LC
  00015D42  4674              bclr    AR7LC
  00015D44  4684              bclr    CDPLC
  00015D46  46A4              bclr    RDM
  00015D48  B50898            psh     mmap(@ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00015D4B  5007              psh     dbl(AC0)
  00015D4D  B51498            psh     mmap(@AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  00015D50  5017              psh     dbl(AC1)
  00015D52  B51A98            psh     mmap(@AC1G)  ; XREF OUT: 0x0000001A:MMR_AC1G
  00015D55  5027              psh     dbl(AC2)
  00015D57  B54C98            psh     mmap(@AC2G)  ; XREF OUT: 0x0000004C:MMR_AC2G
  00015D5A  5037              psh     dbl(AC3)
  00015D5C  B55498            psh     mmap(@AC3H)  ; XREF OUT: 0x00000054:MMR_AC3G
  00015D5F  5046              psh     T0
  00015D61  5056              psh     T1
  00015D63  5066              psh     T2
  00015D65  5085              pshboth XAR0
  00015D67  5095              pshboth XAR1
  00015D69  50A5              pshboth XAR2
  00015D6B  50B5              pshboth XAR3
  00015D6D  50C5              pshboth XAR4
  00015D6F  B56298            psh     mmap(@BKC)  ; XREF OUT: 0x00000062:MMR_BKC
  00015D72  B53298            psh     mmap(@BK03)  ; XREF OUT: 0x00000032:MMR_BK03
  00015D75  B56098            psh     mmap(@BK47)  ; XREF OUT: 0x00000060:MMR_BK47
  00015D78  B53498            psh     mmap(@BRC0)  ; XREF OUT: 0x00000034:MMR_BRC0
  00015D7B  B57A98            psh     mmap(@RSA0L)  ; XREF OUT: 0x0000007A:MMR_RSA0L
  00015D7E  B57898            psh     mmap(@RSA0H)  ; XREF OUT: 0x00000078:MMR_RSA0H
  00015D81  B57E98            psh     mmap(@REA0L)  ; XREF OUT: 0x0000007E:MMR_REA0L
  00015D84  B57C98            psh     mmap(@REA0H)  ; XREF OUT: 0x0000007C:MMR_REA0H
  00015D87  B57498            psh     mmap(@BRS1)  ; XREF OUT: 0x00000074:MMR_BRS1
  00015D8A  B57298            psh     mmap(@BRC1)  ; XREF OUT: 0x00000072:MMR_BRC1
  00015D8D  B58298            psh     mmap(@RSA1L)  ; XREF OUT: 0x00000082:MMR_RSA1L
  00015D90  B58098            psh     mmap(@RSA1H)  ; XREF OUT: 0x00000080:MMR_RSA1H
  00015D93  B58698            psh     mmap(@REA1L)  ; XREF OUT: 0x00000086:MMR_REA1L
  00015D96  B58498            psh     mmap(@REA1H)  ; XREF OUT: 0x00000084:MMR_REA1H
  00015D99  B57698            psh     mmap(@CSR)  ; XREF OUT: 0x00000076:MMR_CSR
  00015D9C  B58898            psh     mmap(@RPTC)  ; XREF OUT: 0x00000088:MMR_RPTC
  00015D9F  5075              pshboth XCDP
  00015DA1  B51E98            psh     mmap(@TRN0)  ; XREF OUT: 0x0000001E:MMR_TRN0
  00015DA4  B57098            psh     mmap(@TRN1)  ; XREF OUT: 0x00000070:MMR_TRN1
  00015DA7  B56498            psh     mmap(@BSA01)  ; XREF OUT: 0x00000064:MMR_BSA01
  00015DAA  B56698            psh     mmap(@BSA23)  ; XREF OUT: 0x00000066:MMR_BSA23
  00015DAD  B56898            psh     mmap(@BSA45)  ; XREF OUT: 0x00000068:MMR_BSA45
  00015DB0  B56A98            psh     mmap(@BSA67)  ; XREF OUT: 0x0000006A:MMR_BSA67
  00015DB3  B56C98            psh     mmap(@BSAC)  ; XREF OUT: 0x0000006C:MMR_BSAC
  00015DB6  4489              mov     SP, AR1
  00015DB8  F49AFFFE98        and     #0FFFEh, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00015DBD  5096              psh     AR1
  00015DBF  4EFF              aadd    #-1, SP
  00015DC1  A93100191C        mov     *(#word_3238), AR1  ; XREF OUT: 0x00003238:word_3238
  00015DC6  C9512809          mov     AR1, port(#2809h)
  00015DCA  E651002808        mov     #0, port(#2808h)
  00015DCF  A93100191B        mov     *(#word_3236), AR1  ; XREF OUT: 0x00003236:word_3236
  00015DD4  C951280D          mov     AR1, port(#280Dh)
  00015DD8  E65100280C        mov     #0, port(#280Ch)
  00015DDD  4656              bclr    SATA
  00015DDF  A931001914        mov     *(#word_3228), AR1  ; XREF OUT: 0x00003228:word_3228
  00015DE4  4019              add     #1, AR1
  00015DE6  C931001914        mov     AR1, *(#word_3228)  ; XREF OUT: 0x00003228:word_3228
  00015DEB  EC0098            btst    @0, AR1, TC1
  00015DEE  6D740140          bcc     loc_15F32, !TC1  ; XREF OUT: 0x00015F32:loc_15F32
  00015DF2  A931004A2C        mov     *(#word_9458), AR1  ; XREF OUT: 0x00009458:word_9458
  00015DF7  6D0900CC          bcc     loc_15EC7, AR1 == #0  ; XREF OUT: 0x00015EC7:loc_15EC7
  00015DFB  A931001907        mov     *(#word_320E), AR1  ; XREF OUT: 0x0000320E:word_320E
  00015E00  6D0900CD          bcc     loc_15ED1, AR1 == #0  ; XREF OUT: 0x00015ED1:loc_15ED1
  00015E04  A631001915        mov     *(#word_322A), T2  ; XREF OUT: 0x0000322A:word_322A
  00015E09  A931004A1E        mov     *(#word_943C), AR1  ; XREF OUT: 0x0000943C:word_943C
  00015E0E  041955            bcc     loc_15E66, AR1 != #0  ; XREF OUT: 0x00015E66:loc_15E66
  00015E11  AA31001900        mov     *(#word_3200), AR2  ; XREF OUT: 0x00003200:word_3200
  00015E16  A931001901        mov     *(#word_3202), AR1  ; XREF OUT: 0x00003202:word_3202
  00015E1B  129CA4            cmpu    AR1 != AR2, TC1
  00015E1E  21                || nop
  00015E1F  6764              bcc     loc_15E2F, TC1  ; XREF OUT: 0x00015E2F:loc_15E2F
  00015E21  4617              bset    SMUL
  00015E23  6C012993          call    sub_12993  ; XREF OUT: 0x00012993:sub_12993
  00015E27  041433            bcc     loc_15E5D, T0 != #0  ; XREF OUT: 0x00015E5D:loc_15E5D
  00015E2A  A931001901        mov     *(#word_3202), AR1  ; XREF OUT: 0x00003202:word_3202
loc_15E2F:
  ; XREF IN: 0x00015E1F(Code_Near_Jump)
  00015E2F  7A00000A          mov     #0 << #16, AC0
  00015E33  7DFFFF19          and     #0FFFFh, AR1, AC1
  00015E37  7E010000          or      #100h, AC0, AC0
  00015E3B  2410              add     AC1, AC0
  00015E3D  900B              mov     AC0, XAR3
  00015E3F  A661              mov     *AR3, T2
  00015E41  760400A8          mov     #400h, AR2
  00015E45  4019              add     #1, AR1
  00015E47  1298A4            cmpu    AR1 >= AR2, TC1
  00015E4A  21                || nop
  00015E4B  9674              xcc     !TC1
  00015E4D  C931001901        mov     AR1, *(#word_3202)  ; XREF OUT: 0x00003202:word_3202
  00015E52  9664              xcc     TC1
  00015E54  E63100001901      mov     #0, *(#word_3202)  ; XREF OUT: 0x00003202:word_3202
  00015E5A  06005A            b       loc_15EB7  ; XREF OUT: 0x00015EB7:loc_15EB7
loc_15E5D:
  ; XREF IN: 0x00015E27(Code_Near_Jump)
  00015E5D  E63101001905      mov     #1, *(#word_320A)  ; XREF OUT: 0x0000320A:word_320A
  00015E63  060051            b       loc_15EB7  ; XREF OUT: 0x00015EB7:loc_15EB7
loc_15E66:
  ; XREF IN: 0x00015E0E(Code_Near_Jump)
  00015E66  AA31001900        mov     *(#word_3200), AR2  ; XREF OUT: 0x00003200:word_3200
  00015E6B  A931001901        mov     *(#word_3202), AR1  ; XREF OUT: 0x00003202:word_3202
  00015E70  129CA4            cmpu    AR1 != AR2, TC1
  00015E73  21                || nop
  00015E74  6764              bcc     loc_15E84, TC1  ; XREF OUT: 0x00015E84:loc_15E84
  00015E76  4617              bset    SMUL
  00015E78  6C0159F2          call    sub_159F2  ; XREF OUT: 0x000159F2:sub_159F2
  00015E7C  041432            bcc     loc_15EB1, T0 != #0  ; XREF OUT: 0x00015EB1:loc_15EB1
  00015E7F  A931001901        mov     *(#word_3202), AR1  ; XREF OUT: 0x00003202:word_3202
loc_15E84:
  ; XREF IN: 0x00015E74(Code_Near_Jump)
  00015E84  7A00000A          mov     #0 << #16, AC0
  00015E88  7DFFFF19          and     #0FFFFh, AR1, AC1
  00015E8C  7E010000          or      #100h, AC0, AC0
  00015E90  2410              add     AC1, AC0
  00015E92  900B              mov     AC0, XAR3
  00015E94  A661              mov     *AR3, T2
  00015E96  760400A8          mov     #400h, AR2
  00015E9A  4019              add     #1, AR1
  00015E9C  1298A4            cmpu    AR1 >= AR2, TC1
  00015E9F  21                || nop
  00015EA0  9674              xcc     !TC1
  00015EA2  C931001901        mov     AR1, *(#word_3202)  ; XREF OUT: 0x00003202:word_3202
  00015EA7  9664              xcc     TC1
  00015EA9  E63100001901      mov     #0, *(#word_3202)  ; XREF OUT: 0x00003202:word_3202
  00015EAF  4A06              b       loc_15EB7  ; XREF OUT: 0x00015EB7:loc_15EB7
loc_15EB1:
  ; XREF IN: 0x00015E7C(Code_Near_Jump)
  00015EB1  E63101001905      mov     #1, *(#word_320A)  ; XREF OUT: 0x0000320A:word_320A
loc_15EB7:
  ; XREF IN: 0x00015E5A(Code_Near_Jump), 0x00015E63(Code_Near_Jump), 0x00015EAF(Code_Near_Jump)
  00015EB7  C63100191C        mov     T2, *(#word_3238)  ; XREF OUT: 0x00003238:word_3238
  00015EBC  A931001912        mov     *(#word_3224), AR1  ; XREF OUT: 0x00003224:word_3224
  00015EC1  041915            bcc     loc_15ED9, AR1 != #0  ; XREF OUT: 0x00015ED9:loc_15ED9
  00015EC4  06005E            b       loc_15F25  ; XREF OUT: 0x00015F25:loc_15F25
loc_15EC7:
  ; XREF IN: 0x00015DF7(Code_Near_Jump)
  00015EC7  A931001915        mov     *(#word_322A), AR1  ; XREF OUT: 0x0000322A:word_322A
  00015ECC  C93100191C        mov     AR1, *(#word_3238)  ; XREF OUT: 0x00003238:word_3238
loc_15ED1:
  ; XREF IN: 0x00015E00(Code_Near_Jump)
  00015ED1  A931001912        mov     *(#word_3224), AR1  ; XREF OUT: 0x00003224:word_3224
  00015ED6  04094C            bcc     loc_15F25, AR1 == #0  ; XREF OUT: 0x00015F25:loc_15F25
loc_15ED9:
  ; XREF IN: 0x00015EC1(Code_Near_Jump)
  00015ED9  A931001910        mov     *(#word_3220), AR1  ; XREF OUT: 0x00003220:word_3220
  00015EDE  AA31001911        mov     *(#word_3222), AR2  ; XREF OUT: 0x00003222:word_3222
  00015EE3  7A00000A          mov     #0 << #16, AC0
  00015EE7  7DFFFF1A          and     #0FFFFh, AR2, AC1
  00015EEB  7E110000          or      #1100h, AC0, AC0
  00015EEF  2410              add     AC1, AC0
  00015EF1  900B              mov     AC0, XAR3
  00015EF3  AB61              mov     *AR3, AR3
  00015EF5  411A              || add #1, AR2
  00015EF7  CB3100191B        mov     AR3, *(#word_3236)  ; XREF OUT: 0x00003236:word_3236
  00015EFC  760800B8          mov     #800h, AR3
  00015F00  12A4B4            cmpu    AR2 < AR3, TC1
  00015F03  21                || nop
  00015F04  3C0A              mov     #0, AR2
  00015F06  9EF4              xccpart !TC1
  00015F08  12A094            cmpu    AR2 == AR1, TC1
  00015F0B  21                || nop
  00015F0C  9674              xcc     !TC1
  00015F0E  CA31001911        mov     AR2, *(#word_3222)  ; XREF OUT: 0x00003222:word_3222
  00015F13  9664              xcc     TC1
  00015F15  E63100001912      mov     #0, *(#word_3224)  ; XREF OUT: 0x00003224:word_3224
  00015F1B  9664              xcc     TC1
  00015F1D  E63101001913      mov     #1, *(#word_3226)  ; XREF OUT: 0x00003226:word_3226
  00015F23  4A0D              b       loc_15F32  ; XREF OUT: 0x00015F32:loc_15F32
loc_15F25:
  ; XREF IN: 0x00015EC4(Code_Near_Jump), 0x00015ED6(Code_Near_Jump)
  00015F25  E6310000191B      mov     #0, *(#word_3236)  ; XREF OUT: 0x00003236:word_3236
  00015F2B  F731000100190C    add     #1, *(#word_3218)  ; XREF OUT: 0x00003218:word_3218
loc_15F32:
  ; XREF IN: 0x00015DEE(Code_Near_Jump), 0x00015F23(Code_Near_Jump)
  00015F32  4E01              aadd    #1, SP
  00015F34  BB9A98            pop     mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00015F37  BB6C98            pop     mmap(@BSAC)  ; XREF OUT: 0x0000006C:MMR_BSAC
  00015F3A  BB6A98            pop     mmap(@BSA67)  ; XREF OUT: 0x0000006A:MMR_BSA67
  00015F3D  BB6898            pop     mmap(@BSA45)  ; XREF OUT: 0x00000068:MMR_BSA45
  00015F40  BB6698            pop     mmap(@BSA23)  ; XREF OUT: 0x00000066:MMR_BSA23
  00015F43  BB6498            pop     mmap(@BSA01)  ; XREF OUT: 0x00000064:MMR_BSA01
  00015F46  BB7098            pop     mmap(@TRN1)  ; XREF OUT: 0x00000070:MMR_TRN1
  00015F49  BB1E98            pop     mmap(@TRN0)  ; XREF OUT: 0x0000001E:MMR_TRN0
  00015F4C  5074              popboth XCDP
  00015F4E  BB8898            pop     mmap(@RPTC)  ; XREF OUT: 0x00000088:MMR_RPTC
  00015F51  BB7698            pop     mmap(@CSR)  ; XREF OUT: 0x00000076:MMR_CSR
  00015F54  BB8498            pop     mmap(@REA1H)  ; XREF OUT: 0x00000084:MMR_REA1H
  00015F57  BB8698            pop     mmap(@REA1L)  ; XREF OUT: 0x00000086:MMR_REA1L
  00015F5A  BB8098            pop     mmap(@RSA1H)  ; XREF OUT: 0x00000080:MMR_RSA1H
  00015F5D  BB8298            pop     mmap(@RSA1L)  ; XREF OUT: 0x00000082:MMR_RSA1L
  00015F60  BB7298            pop     mmap(@BRC1)  ; XREF OUT: 0x00000072:MMR_BRC1
  00015F63  BB7498            pop     mmap(@BRS1)  ; XREF OUT: 0x00000074:MMR_BRS1
  00015F66  BB7C98            pop     mmap(@REA0H)  ; XREF OUT: 0x0000007C:MMR_REA0H
  00015F69  BB7E98            pop     mmap(@REA0L)  ; XREF OUT: 0x0000007E:MMR_REA0L
  00015F6C  BB7898            pop     mmap(@RSA0H)  ; XREF OUT: 0x00000078:MMR_RSA0H
  00015F6F  BB7A98            pop     mmap(@RSA0L)  ; XREF OUT: 0x0000007A:MMR_RSA0L
  00015F72  BB3498            pop     mmap(@BRC0)  ; XREF OUT: 0x00000034:MMR_BRC0
  00015F75  BB6098            pop     mmap(@BK47)  ; XREF OUT: 0x00000060:MMR_BK47
  00015F78  BB3298            pop     mmap(@BK03)  ; XREF OUT: 0x00000032:MMR_BK03
  00015F7B  BB6298            pop     mmap(@BKC)  ; XREF OUT: 0x00000062:MMR_BKC
  00015F7E  50C4              popboth XAR4
  00015F80  50B4              popboth XAR3
  00015F82  50A4              popboth XAR2
  00015F84  5094              popboth XAR1
  00015F86  5084              popboth XAR0
  00015F88  5062              pop     T2
  00015F8A  5052              pop     T1
  00015F8C  5042              pop     T0
  00015F8E  BB5498            pop     mmap(@AC3H)  ; XREF OUT: 0x00000054:MMR_AC3G
  00015F91  5033              pop     dbl(AC3)
  00015F93  BB4C98            pop     mmap(@AC2G)  ; XREF OUT: 0x0000004C:MMR_AC2G
  00015F96  5023              pop     dbl(AC2)
  00015F98  BB1A98            pop     mmap(@AC1G)  ; XREF OUT: 0x0000001A:MMR_AC1G
  00015F9B  5013              pop     dbl(AC1)
  00015F9D  BB1498            pop     mmap(@AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  00015FA0  5003              pop     dbl(AC0)
  00015FA2  BB0898            pop     mmap(@ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00015FA5  20                nop
  00015FA6  20                nop
  00015FA7  20                nop
  00015FA8  20                nop
  00015FA9  20                nop
  00015FAA  20                nop
  00015FAB  4805              reti
