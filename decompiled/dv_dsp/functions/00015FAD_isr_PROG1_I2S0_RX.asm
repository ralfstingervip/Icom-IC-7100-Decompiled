; ============================================================================
; Function: isr_PROG1_I2S0_RX
; Address:  0x00015FAD - 0x00016171 (size=452 bytes, chunks=1)
; Callees (1):
;   -> 0x00016807 (sub_16807) [Code_Near_Call]
; ============================================================================

isr_PROG1_I2S0_RX:
  00015FAD  F406F91F98        and     #0F91Fh, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  00015FB2  F506410098        or      #4100h, mmap(@ST1_55)  ; XREF OUT: 0x00000006:MMR_ST1_55
  00015FB7  46F5              bset    ARMS
  00015FB9  4604              bclr    AR0LC
  00015FBB  4614              bclr    AR1LC
  00015FBD  4624              bclr    AR2LC
  00015FBF  4634              bclr    AR3LC
  00015FC1  4644              bclr    AR4LC
  00015FC3  4654              bclr    AR5LC
  00015FC5  4664              bclr    AR6LC
  00015FC7  4674              bclr    AR7LC
  00015FC9  4684              bclr    CDPLC
  00015FCB  46A4              bclr    RDM
  00015FCD  B50898            psh     mmap(@ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00015FD0  5007              psh     dbl(AC0)
  00015FD2  B51498            psh     mmap(@AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  00015FD5  5017              psh     dbl(AC1)
  00015FD7  B51A98            psh     mmap(@AC1G)  ; XREF OUT: 0x0000001A:MMR_AC1G
  00015FDA  5027              psh     dbl(AC2)
  00015FDC  B54C98            psh     mmap(@AC2G)  ; XREF OUT: 0x0000004C:MMR_AC2G
  00015FDF  5037              psh     dbl(AC3)
  00015FE1  B55498            psh     mmap(@AC3H)  ; XREF OUT: 0x00000054:MMR_AC3G
  00015FE4  5046              psh     T0
  00015FE6  5056              psh     T1
  00015FE8  5066              psh     T2
  00015FEA  5085              pshboth XAR0
  00015FEC  5095              pshboth XAR1
  00015FEE  50A5              pshboth XAR2
  00015FF0  50B5              pshboth XAR3
  00015FF2  50C5              pshboth XAR4
  00015FF4  B56298            psh     mmap(@BKC)  ; XREF OUT: 0x00000062:MMR_BKC
  00015FF7  B53298            psh     mmap(@BK03)  ; XREF OUT: 0x00000032:MMR_BK03
  00015FFA  B56098            psh     mmap(@BK47)  ; XREF OUT: 0x00000060:MMR_BK47
  00015FFD  B53498            psh     mmap(@BRC0)  ; XREF OUT: 0x00000034:MMR_BRC0
  00016000  B57A98            psh     mmap(@RSA0L)  ; XREF OUT: 0x0000007A:MMR_RSA0L
  00016003  B57898            psh     mmap(@RSA0H)  ; XREF OUT: 0x00000078:MMR_RSA0H
  00016006  B57E98            psh     mmap(@REA0L)  ; XREF OUT: 0x0000007E:MMR_REA0L
  00016009  B57C98            psh     mmap(@REA0H)  ; XREF OUT: 0x0000007C:MMR_REA0H
  0001600C  B57498            psh     mmap(@BRS1)  ; XREF OUT: 0x00000074:MMR_BRS1
  0001600F  B57298            psh     mmap(@BRC1)  ; XREF OUT: 0x00000072:MMR_BRC1
  00016012  B58298            psh     mmap(@RSA1L)  ; XREF OUT: 0x00000082:MMR_RSA1L
  00016015  B58098            psh     mmap(@RSA1H)  ; XREF OUT: 0x00000080:MMR_RSA1H
  00016018  B58698            psh     mmap(@REA1L)  ; XREF OUT: 0x00000086:MMR_REA1L
  0001601B  B58498            psh     mmap(@REA1H)  ; XREF OUT: 0x00000084:MMR_REA1H
  0001601E  B57698            psh     mmap(@CSR)  ; XREF OUT: 0x00000076:MMR_CSR
  00016021  B58898            psh     mmap(@RPTC)  ; XREF OUT: 0x00000088:MMR_RPTC
  00016024  5075              pshboth XCDP
  00016026  B51E98            psh     mmap(@TRN0)  ; XREF OUT: 0x0000001E:MMR_TRN0
  00016029  B57098            psh     mmap(@TRN1)  ; XREF OUT: 0x00000070:MMR_TRN1
  0001602C  B56498            psh     mmap(@BSA01)  ; XREF OUT: 0x00000064:MMR_BSA01
  0001602F  B56698            psh     mmap(@BSA23)  ; XREF OUT: 0x00000066:MMR_BSA23
  00016032  B56898            psh     mmap(@BSA45)  ; XREF OUT: 0x00000068:MMR_BSA45
  00016035  B56A98            psh     mmap(@BSA67)  ; XREF OUT: 0x0000006A:MMR_BSA67
  00016038  B56C98            psh     mmap(@BSAC)  ; XREF OUT: 0x0000006C:MMR_BSAC
  0001603B  4489              mov     SP, AR1
  0001603D  F49AFFFE98        and     #0FFFEh, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00016042  5096              psh     AR1
  00016044  4EFF              aadd    #-1, SP
  00016046  A651282D          mov     port(#282Dh), T2
  0001604A  A951282C          mov     port(#282Ch), AR1
  0001604E  C900              mov     AR1, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00016050  A9512829          mov     port(#2829h), AR1
  00016054  AA512828          mov     port(#2828h), AR2
  00016058  CA00              mov     AR2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0001605A  DC3100001914      btst    #0, *(#word_3228), TC1  ; XREF OUT: 0x00003228:word_3228
  00016060  6D740092          bcc     loc_160F6, !TC1  ; XREF OUT: 0x000160F6:loc_160F6
  00016064  AA31001919        mov     *(#word_3232), AR2  ; XREF OUT: 0x00003232:word_3232
  00016069  040A42            bcc     loc_160AE, AR2 == #0  ; XREF OUT: 0x000160AE:loc_160AE
  0001606C  760400B8          mov     #400h, AR3
  00016070  AA31001908        mov     *(#word_3210), AR2  ; XREF OUT: 0x00003210:word_3210
  00016075  12A4B4            cmpu    AR2 < AR3, TC1
  00016078  21                || nop
  00016079  3C0A              mov     #0, AR2
  0001607B  9EF4              xccpart !TC1
  0001607D  7A00000A          mov     #0 << #16, AC0
  00016081  7E050000          or      #500h, AC0, AC0
  00016085  7DFFFF1A          and     #0FFFFh, AR2, AC1
  00016089  2410              add     AC1, AC0
  0001608B  900B              mov     AC0, XAR3
  0001608D  7DFFC019          and     #0FFC0h, AR1, AC1
  00016091  C161              mov     AC1, *AR3
  00016093  4656              bclr    SATA
  00016095  76040098          mov     #400h, AR1
  00016099  401A              add     #1, AR2
  0001609B  12A494            cmpu    AR2 < AR1, TC1
  0001609E  21                || nop
  0001609F  3C0A              mov     #0, AR2
  000160A1  9EF4              xccpart !TC1
  000160A3  CA31001908        mov     AR2, *(#word_3210)  ; XREF OUT: 0x00003210:word_3210
  000160A8  4617              bset    SMUL
  000160AA  6C016807          call    sub_16807  ; XREF OUT: 0x00016807:sub_16807
loc_160AE:
  ; XREF IN: 0x00016069(Code_Near_Jump)
  000160AE  A931001918        mov     *(#word_3230), AR1  ; XREF OUT: 0x00003230:word_3230
  000160B3  040932            bcc     loc_160E8, AR1 == #0  ; XREF OUT: 0x000160E8:loc_160E8
  000160B6  A93100190E        mov     *(#word_321C), AR1  ; XREF OUT: 0x0000321C:word_321C
  000160BB  7A00000A          mov     #0 << #16, AC0
  000160BF  7DFFFF19          and     #0FFFFh, AR1, AC1
  000160C3  7E0D0000          or      #0D00h, AC0, AC0
  000160C7  2410              add     AC1, AC0
  000160C9  900B              mov     AC0, XAR3
  000160CB  C661              mov     T2, *AR3
  000160CD  4656              bclr    SATA
  000160CF  760400A8          mov     #400h, AR2
  000160D3  4019              add     #1, AR1
  000160D5  1298A4            cmpu    AR1 >= AR2, TC1
  000160D8  21                || nop
  000160D9  9674              xcc     !TC1
  000160DB  C93100190E        mov     AR1, *(#word_321C)  ; XREF OUT: 0x0000321C:word_321C
  000160E0  9664              xcc     TC1
  000160E2  E6310000190E      mov     #0, *(#word_321C)  ; XREF OUT: 0x0000321C:word_321C
loc_160E8:
  ; XREF IN: 0x000160B3(Code_Near_Jump)
  000160E8  F731000100191E    add     #1, *(#word_323C)  ; XREF OUT: 0x0000323C:word_323C
  000160EF  F731000100191F    add     #1, *(#word_323E)  ; XREF OUT: 0x0000323E:word_323E
loc_160F6:
  ; XREF IN: 0x00016060(Code_Near_Jump)
  000160F6  4E01              aadd    #1, SP
  000160F8  BB9A98            pop     mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  000160FB  BB6C98            pop     mmap(@BSAC)  ; XREF OUT: 0x0000006C:MMR_BSAC
  000160FE  BB6A98            pop     mmap(@BSA67)  ; XREF OUT: 0x0000006A:MMR_BSA67
  00016101  BB6898            pop     mmap(@BSA45)  ; XREF OUT: 0x00000068:MMR_BSA45
  00016104  BB6698            pop     mmap(@BSA23)  ; XREF OUT: 0x00000066:MMR_BSA23
  00016107  BB6498            pop     mmap(@BSA01)  ; XREF OUT: 0x00000064:MMR_BSA01
  0001610A  BB7098            pop     mmap(@TRN1)  ; XREF OUT: 0x00000070:MMR_TRN1
  0001610D  BB1E98            pop     mmap(@TRN0)  ; XREF OUT: 0x0000001E:MMR_TRN0
  00016110  5074              popboth XCDP
  00016112  BB8898            pop     mmap(@RPTC)  ; XREF OUT: 0x00000088:MMR_RPTC
  00016115  BB7698            pop     mmap(@CSR)  ; XREF OUT: 0x00000076:MMR_CSR
  00016118  BB8498            pop     mmap(@REA1H)  ; XREF OUT: 0x00000084:MMR_REA1H
  0001611B  BB8698            pop     mmap(@REA1L)  ; XREF OUT: 0x00000086:MMR_REA1L
  0001611E  BB8098            pop     mmap(@RSA1H)  ; XREF OUT: 0x00000080:MMR_RSA1H
  00016121  BB8298            pop     mmap(@RSA1L)  ; XREF OUT: 0x00000082:MMR_RSA1L
  00016124  BB7298            pop     mmap(@BRC1)  ; XREF OUT: 0x00000072:MMR_BRC1
  00016127  BB7498            pop     mmap(@BRS1)  ; XREF OUT: 0x00000074:MMR_BRS1
  0001612A  BB7C98            pop     mmap(@REA0H)  ; XREF OUT: 0x0000007C:MMR_REA0H
  0001612D  BB7E98            pop     mmap(@REA0L)  ; XREF OUT: 0x0000007E:MMR_REA0L
  00016130  BB7898            pop     mmap(@RSA0H)  ; XREF OUT: 0x00000078:MMR_RSA0H
  00016133  BB7A98            pop     mmap(@RSA0L)  ; XREF OUT: 0x0000007A:MMR_RSA0L
  00016136  BB3498            pop     mmap(@BRC0)  ; XREF OUT: 0x00000034:MMR_BRC0
  00016139  BB6098            pop     mmap(@BK47)  ; XREF OUT: 0x00000060:MMR_BK47
  0001613C  BB3298            pop     mmap(@BK03)  ; XREF OUT: 0x00000032:MMR_BK03
  0001613F  BB6298            pop     mmap(@BKC)  ; XREF OUT: 0x00000062:MMR_BKC
  00016142  50C4              popboth XAR4
  00016144  50B4              popboth XAR3
  00016146  50A4              popboth XAR2
  00016148  5094              popboth XAR1
  0001614A  5084              popboth XAR0
  0001614C  5062              pop     T2
  0001614E  5052              pop     T1
  00016150  5042              pop     T0
  00016152  BB5498            pop     mmap(@AC3H)  ; XREF OUT: 0x00000054:MMR_AC3G
  00016155  5033              pop     dbl(AC3)
  00016157  BB4C98            pop     mmap(@AC2G)  ; XREF OUT: 0x0000004C:MMR_AC2G
  0001615A  5023              pop     dbl(AC2)
  0001615C  BB1A98            pop     mmap(@AC1G)  ; XREF OUT: 0x0000001A:MMR_AC1G
  0001615F  5013              pop     dbl(AC1)
  00016161  BB1498            pop     mmap(@AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  00016164  5003              pop     dbl(AC0)
  00016166  BB0898            pop     mmap(@ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00016169  20                nop
  0001616A  20                nop
  0001616B  20                nop
  0001616C  20                nop
  0001616D  20                nop
  0001616E  20                nop
  0001616F  4805              reti
