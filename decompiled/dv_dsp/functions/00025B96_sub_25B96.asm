; ============================================================================
; Function: sub_25B96
; Address:  0x00025B96 - 0x00025D22 (size=396 bytes, chunks=1)
; Callers (2):
;   <- 0x00025D3E (sub_25D22) [Code_Near_Call]
;   <- 0x00025D58 (sub_25D49) [Code_Near_Call]
; Callees (3):
;   -> 0x00025A08 (sub_25A08) [Code_Near_Call]
;   -> 0x00025A88 (sub_25A88) [Code_Near_Call]
;   -> 0x00025A46 (sub_25A46) [Code_Near_Call]
; ============================================================================

sub_25B96:
  ; XREF IN: 0x00025D3E(Code_Near_Call), 0x00025D58(Code_Near_Call)
  00025B96  3876              psh     T3, T2
  00025B98  50D5              pshboth XAR5
  00025B9A  50E5              pshboth XAR6
  00025B9C  50F5              pshboth XAR7
  00025B9E  4EF4              aadd    #-0Ch, SP
  00025BA0  3C10              mov     #1, AC0
  00025BA2  EB0085            mov     XAR0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00025BA5  2356              || mov T1, T2
  00025BA7  C404              mov     T0, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00025BA9  5D09              || sfts AC0, T2
  00025BAB  C006              mov     AC0, ST1_55  ; XREF OUT: 0x00000006:MMR_ST1_55
  00025BAD  4310              || sub #1, AC0
  00025BAF  C014              mov     AC0, AC0G  ; XREF OUT: 0x00000014:MMR_AC0G
  00025BB1  DC1413            mov     AC0G, BRC0  ; XREF OUT: 0x00000014:MMR_AC0G
  00025BB4  7A01001A          mov     #100h << #16, AC1
  00025BB8  4B86              || rptblocal loc_25BC0  ; XREF OUT: 0x00025BC0:loc_25BC0
  00025BBA  D30308            sqrm    *AR0+, AC0
  00025BBD  D20308            sqam    *AR0+, AC0
loc_25BC0:
  ; XREF IN: 0x00025BB8(Data_Informational)
  00025BC0  2E01              max     AC0, AC1
  00025BC2  101830            exp     AC1, T3
  00025BC5  3F19              || mov #-1, AR1
  00025BC7  4217              sub     #1, T3
  00025BC9  127090            cmp     T3 == AR1, TC1
  00025BCC  046411            bcc     loc_25BE0, TC1  ; XREF OUT: 0x00025BE0:loc_25BE0
  00025BCF  6587              bcc     loc_25BDC, T3 == #0  ; XREF OUT: 0x00025BDC:loc_25BDC
  00025BD1  3C19              mov     #1, AR1
  00025BD3  127090            cmp     T3 == AR1, TC1
  00025BD6  6264              bcc     loc_25BDC, TC1  ; XREF OUT: 0x00025BDC:loc_25BDC
  00025BD8  4A06              b       loc_25BE2  ; XREF OUT: 0x00025BE2:loc_25BE2
  00025BDA  3D0E              || mov #0, AR6
loc_25BDC:
  ; XREF IN: 0x00025BCF(Code_Near_Jump), 0x00025BD6(Code_Near_Jump)
  00025BDC  4A02              b       loc_25BE2  ; XREF OUT: 0x00025BE2:loc_25BE2
  00025BDE  3F1E              || mov #-1, AR6
loc_25BE0:
  ; XREF IN: 0x00025BCC(Code_Near_Jump)
  00025BE0  3E2E              mov     #-2, AR6
loc_25BE2:
  ; XREF IN: 0x00025BD8(Code_Near_Jump), 0x00025BDC(Code_Near_Jump)
  00025BE2  A406              mov     ST1_55, T0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00025BE4  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00025BE7  08FE1E            call    sub_25A08  ; XREF OUT: 0x00025A08:sub_25A08
  00025BEA  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00025BED  23E5              || mov AR6, T1
  00025BEF  A406              mov     ST1_55, T0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00025BF1  629E              bcc     loc_25BF8, AR6 != #0  ; XREF OUT: 0x00025BF8:loc_25BF8
  00025BF3  08FE92            call    sub_25A88  ; XREF OUT: 0x00025A88:sub_25A88
  00025BF6  4A03              b       loc_25BFB  ; XREF OUT: 0x00025BFB:loc_25BFB
loc_25BF8:
  ; XREF IN: 0x00025BF1(Code_Near_Jump)
  00025BF8  08FE4B            call    sub_25A46  ; XREF OUT: 0x00025A46:sub_25A46
loc_25BFB:
  ; XREF IN: 0x00025BF6(Code_Near_Jump)
  00025BFB  A906              mov     ST1_55, AR1  ; XREF OUT: 0x00000006:MMR_ST1_55
  00025BFD  229A              mov     AR1, AR2
  00025BFF  A02498            mov     mmap(@AR2), AC0  ; XREF OUT: 0x00000024:MMR_AR2
  00025C02  CE0C              mov     AR6, ST0  ; XREF OUT: 0x0000000C:dword_C
  00025C04  3D29              || mov #2, AR1
  00025C06  126490            cmp     T2 < AR1, TC1
  00025C09  11053E            || sfts AC0, #-2
  00025C0C  C008              mov     AC0, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00025C0E  6D6400FD          bcc     loc_25D0F, TC1  ; XREF OUT: 0x00025D0F:loc_25D0F
  00025C12  7C000196          sub     #1, T2, AR1
  00025C16  760080E8          mov     #80h, AR6
  00025C1A  C90E              mov     AR1, ST1  ; XREF OUT: 0x0000000E
  00025C1C  3D29              || mov #2, AR1
  00025C1E  C910              mov     AR1, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  00025C20  3D1F              || mov #1, AR7
  00025C22  4227              sub     #2, T3
  00025C24  4635              bset    AR3LC
  00025C26  EC31BE00C65A      amar    *(#word_18CB4), XAR3  ; XREF OUT: 0x00018CB4:word_18CB4
  00025C2C  DC263298          mov     mmap(@AR3), BSA23  ; XREF OUT: 0x00000026:MMR_AR3
  00025C30  760080B8          mov     #80h, AR3
  00025C34  4685              bset    CDPLC
  00025C36  EC317E00C65A      amar    *(#word_18CB4), XCDP  ; XREF OUT: 0x00018CB4:word_18CB4
  00025C3C  DC4E6298          mov     mmap(@CDP), BSAC  ; XREF OUT: 0x0000004E:MMR_CDP
  00025C40  78000004          mov     #0, CDP
  00025C44  47A3              || bset M40
loc_25C46:
  ; XREF IN: 0x00025D07(Code_Near_Jump)
  00025C46  EC00F8            btst    @0, AR7, TC1
  00025C49  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00025C4C  056418            || bcc loc_25C67, TC1  ; XREF OUT: 0x00025C67:loc_25C67
  00025C4F  DC1413            mov     AC0G, BRC0  ; XREF OUT: 0x00000014:MMR_AC0G
  00025C52  5E80              nop_16
  00025C54  7A01001A          mov     #100h << #16, AC1
  00025C58  4B86              || rptblocal loc_25C60  ; XREF OUT: 0x00025C60:loc_25C60
  00025C5A  D30308            sqrm    *AR0+, AC0
  00025C5D  D20308            sqam    *AR0+, AC0
loc_25C60:
  ; XREF IN: 0x00025C58(Data_Informational)
  00025C60  2E01              max     AC0, AC1
  00025C62  101830            exp     AC1, T3
  00025C65  4217              sub     #1, T3
loc_25C67:
  ; XREF IN: 0x00025C4C(Code_Near_Jump)
  00025C67  3C29              mov     #2, AR1
  00025C69  A910              mov     AC0L, AR1  ; XREF OUT: 0x00000010:MMR_AC0L
  00025C6B  137490            || cmp T3 < AR1, TC1
  00025C6E  A510              mov     AC0L, T1  ; XREF OUT: 0x00000010:MMR_AC0L
  00025C70  5190              || sftl AR1, #1
  00025C72  C912              mov     AR1, AC0H  ; XREF OUT: 0x00000012:MMR_AC0H
  00025C74  3D06              || mov #0, T2
  00025C76  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00025C78  C716              mov     T3, AC1L  ; XREF OUT: 0x00000016:MMR_AC1L
  00025C7A  4319              || sub #1, AR1
  00025C7C  529E              mov     AR1, BRC0
  00025C7E  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00025C81  23E4              || mov AR6, T0
  00025C83  3E16              mov     #-1, T2
  00025C85  9EE4              xccpart TC1
  00025C87  EC019E            amar    *AR0, XAR1
  00025C8A  4763              || bset FRCT
  00025C8C  D61299            add     AC0H, AR1  ; XREF OUT: 0x00000012:MMR_AC0H
  00025C8F  225C              mov     T1, AR4
  00025C91  245C              add     T1, AR4
  00025C93  3F1D              || mov #-1, AR5
  00025C95  24CD              add     AR4, AR5
  00025C97  172004            || mov #200h, BK03
  00025C9A  909A              mov     XAR1, XAR2
  00025C9C  172006            || mov #200h, BKC
  00025C9F  7C000175          sub     #1, T1, T3
  00025CA3  26C8              sub     AR4, AR0
  00025CA5  527D              mov     T3, BRC1
  00025CA7  20                nop
  00025CA8  4AB6              rptblocal loc_25CE2  ; XREF OUT: 0x00025CE2:loc_25CE2
  00025CAA  5F80              || nop_16
  00025CAC  24C8              add     AR4, AR0
  00025CAE  86458100          mpym    *AR2+, *AR3, AC1
  00025CB2  4BA0              || rptblocal loc_25CD4  ; XREF OUT: 0x00025CD4:loc_25CD4
  00025CB4  82449710          mac     *AR2+, *(CDP+T0), AC1
  00025CB8  8629B060          masm    *AR1-, *(AR3+T0), AC0
  00025CBC  8D018E            add     *AR0 << #16, AC0, AC2
  00025CBF  A524              || mov *AR3, T1
  00025CC1  8D001E            sub     AC0, *AR0 << #16, AC3
  00025CC4  E736A8            || mov hi(AC2 << T2), *AR0+
  00025CC7  8D009E            add     *AR0 << #16, AC1, AC2
  00025CCA  E764E8            || mov hi(AC3 << T2), *AR1+
  00025CCD  20                nop
  00025CCE  8D001E            sub     AC1, *AR0 << #16, AC3
  00025CD1  E776A8            || mov hi(AC2 << T2), *AR0+
loc_25CD4:
  ; XREF IN: 0x00025CB2(Data_Informational)
  00025CD4  87449D04          mpym    *AR2+, T1, AC1
  00025CD8  527D              mov     T3, BRC1
  00025CDA  5F80              || nop_16
  00025CDC  760080B8          mov     #80h, AR3
  00025CE0  25DA              || add AR5, AR2
loc_25CE2:
  ; XREF IN: 0x00025CA8(Data_Informational)
  00025CE2  78000004          mov     #0, CDP
  00025CE6  25C9              || add AR4, AR1
  00025CE8  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00025CEA  4762              || bclr FRCT
  00025CEC  A716              mov     AC1L, T3  ; XREF OUT: 0x00000016:MMR_AC1L
  00025CEE  4549              || sfts AR1, #-1
  00025CF0  C908              mov     AR1, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00025CF2  A912              mov     AC0H, AR1  ; XREF OUT: 0x00000012:MMR_AC0H
  00025CF4  F70EFFFF          add     #-1, ST1  ; XREF OUT: 0x0000000E
  00025CF8  C910              mov     AR1, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  00025CFA  D60C96            add     ST0, T2, AR1  ; XREF OUT: 0x0000000C:dword_C
  00025CFD  C90C              mov     AR1, ST0  ; XREF OUT: 0x0000000C:dword_C
  00025CFF  454E              || sfts AR6, #-1
  00025D01  A90E              mov     ST1, AR1  ; XREF OUT: 0x0000000E
  00025D03  411F              || add #1, AR7
  00025D05  4227              sub     #2, T3
  00025D07  6D19FF3B          bcc     loc_25C46, AR1 != #0  ; XREF OUT: 0x00025C46:loc_25C46
  00025D0B  4684              bclr    CDPLC
  00025D0D  4634              bclr    AR3LC
loc_25D0F:
  ; XREF IN: 0x00025C0E(Code_Near_Jump)
  00025D0F  A404              mov     ST0_55, T0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00025D11  47A2              || bclr M40
  00025D13  D70C44            sub     ST0, T0  ; XREF OUT: 0x0000000C:dword_C
  00025D16  4E0C              aadd    #0Ch, SP
  00025D18  50F4              popboth XAR7
  00025D1A  50E4              popboth XAR6
  00025D1C  50D4              popboth XAR5
  00025D1E  3A76              pop     T3, T2
  00025D20  4804              ret
