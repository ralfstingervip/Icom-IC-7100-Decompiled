; ============================================================================
; Function: sub_24D78
; Address:  0x00024D78 - 0x000250C6 (size=846 bytes, chunks=1)
; Callers (1):
;   <- 0x00016D05 (sub_16D03) [Code_Near_Call]
; Callees (3):
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
;   -> 0x00024D41 (sub_24D41) [Code_Near_Call]
;   -> 0x00022943 (sub_22943) [Code_Near_Call]
; ============================================================================

sub_24D78:
  ; XREF IN: 0x00016D05(Code_Near_Call)
  00024D78  5066              psh     T2
  00024D7A  50D5              pshboth XAR5
  00024D7C  50E5              pshboth XAR6
  00024D7E  50F5              pshboth XAR7
  00024D80  4EF3              aadd    #-0Dh, SP
  00024D82  EB0085            mov     XAR0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00024D85  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  00024D88  140CB4            aadd    #0Ch, AR3
  00024D8B  EC619E            amar    *AR3, XAR1
  00024D8E  B46F0370          amar    *+AR3(#370h)
  00024D92  EB04B5            mov     XAR3, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00024D95  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  00024D98  B46F0A56          amar    *+AR3(#0A56h)
  00024D9C  EB0CB5            mov     XAR3, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00024D9F  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  00024DA2  760BE258          mov     #0BE2h, T1
  00024DA6  ED00DF            mov     dbl(IER0), XAR5  ; XREF OUT: 0x00000000:MMR_IER0
  00024DA9  EB0895            mov     XAR1, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00024DAC  B46F0991          amar    *+AR3(#991h)
  00024DB0  EC21FE            amar    *AR1, XAR7
  00024DB3  EB10B5            mov     XAR3, dbl(AC0L)  ; XREF OUT: 0x00000010:MMR_AC0L
  00024DB6  3D04              || mov #0, T0
  00024DB8  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024DBC  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  00024DBF  3C00              mov     #0, AC0
  00024DC1  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00024DC4  EB6108            mov     AC0, dbl(*AR3)
  00024DC7  EB7D08            mov     AC0, dbl(*(AR3+T0B))
  00024DCA  EB7908            mov     AC0, dbl(+AR3)
  00024DCD  EB6D08000A        mov     AC0, dbl(*AR3(#0Ah))
  00024DD2  EB6D080008        mov     AC0, dbl(*AR3(#8))
  00024DD7  76017F58          mov     #17Fh, T1
  00024DDB  EB7508            mov     AC0, dbl(*(AR3-T1))
  00024DDE  3D04              || mov #0, T0
  00024DE0  B40F0A63          amar    *+AR0(#0A63h)
  00024DE4  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024DE8  ED00EF            mov     dbl(IER0), XAR6  ; XREF OUT: 0x00000000:MMR_IER0
  00024DEB  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  00024DEE  B4CF04A2          amar    *+AR6(#4A2h)
  00024DF2  E66D000990        mov     #0, *AR3(#990h)
  00024DF7  76031058          mov     #310h, T1
  00024DFB  ECC18E            amar    *AR6, XAR0
  00024DFE  3D04              || mov #0, T0
  00024E00  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024E04  3C75              mov     #7, T1
  00024E06  ECC18E            amar    *AR6, XAR0
  00024E09  3FF4              || mov #-0Fh, T0
  00024E0B  B40F0310          amar    *+AR0(#310h)
  00024E0F  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024E13  3C75              mov     #7, T1
  00024E15  ECC18E            amar    *AR6, XAR0
  00024E18  3D04              || mov #0, T0
  00024E1A  B40F0317          amar    *+AR0(#317h)
  00024E1E  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024E22  76005058          mov     #50h, T1
  00024E26  ECC18E            amar    *AR6, XAR0
  00024E29  3D04              || mov #0, T0
  00024E2B  B40F031E          amar    *+AR0(#31Eh)
  00024E2F  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024E33  ED08BF            mov     dbl(ST3_55), XAR3  ; XREF OUT: 0x00000008:MMR_ST3_55
  00024E36  B4EF031B          amar    *+AR7(#31Bh)
  00024E3A  B4AF03BC          amar    *+AR5(#3BCh)
  00024E3E  E66D00030A        mov     #0, *AR3(#30Ah)
  00024E43  E66D00030B        mov     #0, *AR3(#30Bh)
  00024E48  FB6D555E030C      mov     #555Eh, *AR3(#30Ch)
  00024E4E  FB6D28F6030E      mov     #28F6h, *AR3(#30Eh)
  00024E54  FB6D28F6030D      mov     #28F6h, *AR3(#30Dh)
  00024E5A  E66D00030F        mov     #0, *AR3(#30Fh)
  00024E5F  E66D000310        mov     #0, *AR3(#310h)
  00024E64  160049            mov     #4, BRC0
  00024E67  B46F0311          amar    *+AR3(#311h)
  00024E6B  4A88              rptblocal loc_24E75  ; XREF OUT: 0x00024E75:loc_24E75
  00024E6D  FB612000          mov     #2000h, *AR3
  00024E71  FB7B7FFF          mov     #7FFFh, -AR3
loc_24E75:
  ; XREF IN: 0x00024E6B(Data_Informational)
  00024E75  B463              amar    *AR3+
  00024E77  ECE1BE            amar    *AR7, XAR3
  00024E7A  ECE1EE            amar    *AR7, XAR6
  00024E7D  1450B4            aadd    #50h, AR3
  00024E80  3D56              || mov #5, T2
  00024E82  8E14EB14B528      mov     XAR3, dbl(AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
loc_24E88:
  ; XREF IN: 0x00024EB1(Code_Near_Jump)
  00024E88  3C85              mov     #8, T1
  00024E8A  ECC18E            amar    *AR6, XAR0
  00024E8D  3D04              || mov #0, T0
  00024E8F  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024E93  ED14BF            mov     dbl(AC0G), XAR3  ; XREF OUT: 0x00000014:MMR_AC0G
  00024E96  E6631E            mov     #1Eh, *AR3+
  00024E99  767FFF48          mov     #7FFFh, T0
  00024E9D  EB14B5            mov     XAR3, dbl(AC0G)  ; XREF OUT: 0x00000014:MMR_AC0G
  00024EA0  ECE18E            amar    *AR7, XAR0
  00024EA3  3D85              || mov #8, T1
  00024EA5  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024EA9  1408F4            aadd    #8, AR7
  00024EAC  4316              || sub #1, T2
  00024EAE  1408E4            aadd    #8, AR6
  00024EB1  0416D4            bcc     loc_24E88, T2 != #0  ; XREF OUT: 0x00024E88:loc_24E88
  00024EB4  ECA1BE            amar    *AR5, XAR3
  00024EB7  ED04EF            mov     dbl(ST0_55), XAR6  ; XREF OUT: 0x00000004:MMR_ST0_55
  00024EBA  B46FFC50          amar    *+AR3(#-3B0h)
  00024EBE  E66D0003AF        mov     #0, *AR3(#3AFh)
  00024EC3  E66D0003AE        mov     #0, *AR3(#3AEh)
  00024EC8  E66D0003AD        mov     #0, *AR3(#3ADh)
  00024ECD  1414E4            aadd    #14h, AR6
  00024ED0  3D56              || mov #5, T2
  00024ED2  ED04FF            mov     dbl(ST0_55), XAR7  ; XREF OUT: 0x00000004:MMR_ST0_55
loc_24ED5:
  ; XREF IN: 0x00024EF9(Code_Near_Jump)
  00024ED5  E6E100            mov     #0, *AR7
  00024ED8  E6FB00            mov     #0, -AR7
  00024EDB  E6ED00000A        mov     #0, *AR7(#0Ah)
  00024EE0  E6EDE2000F        mov     #-1Eh, *AR7(#0Fh)
  00024EE5  ECC18E            amar    *AR6, XAR0
  00024EE8  3D85              || mov #8, T1
  00024EEA  767FFF48          mov     #7FFFh, T0
  00024EEE  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024EF2  1408E4            aadd    #8, AR6
  00024EF5  4316              || sub #1, T2
  00024EF7  B4E3              amar    *AR7+
  00024EF9  0416D9            bcc     loc_24ED5, T2 != #0  ; XREF OUT: 0x00024ED5:loc_24ED5
  00024EFC  ED04BF            mov     dbl(ST0_55), XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  00024EFF  ED088F            mov     dbl(ST3_55), XAR0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00024F02  76018358          mov     #183h, T1
  00024F06  3C04              mov     #0, T0
  00024F08  E66DE0003C        mov     #-20h, *AR3(#3Ch)
  00024F0D  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024F11  ED088F            mov     dbl(ST3_55), XAR0  ; XREF OUT: 0x00000008:MMR_ST3_55
  00024F14  3C35              mov     #3, T1
  00024F16  3C04              mov     #0, T0
  00024F18  B40F0306          amar    *+AR0(#306h)
  00024F1C  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024F20  FBADA4010029      mov     #-5BFFh, *AR5(#29h)
  00024F26  FBADA001002A      mov     #-5FFFh, *AR5(#2Ah)
  00024F2C  FBAD9C01002B      mov     #-63FFh, *AR5(#2Bh)
  00024F32  FBAD9801002C      mov     #-67FFh, *AR5(#2Ch)
  00024F38  FBAD9401002D      mov     #-6BFFh, *AR5(#2Dh)
  00024F3E  ECA18E            amar    *AR5, XAR0
  00024F41  FBAD9001002E      mov     #-6FFFh, *AR5(#2Eh)
  00024F47  768C0148          mov     #-73FFh, T0
  00024F4B  142F84            aadd    #2Fh, AR0
  00024F4E  3DA5              || mov #0Ah, T1
  00024F50  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024F54  ECA18E            amar    *AR5, XAR0
  00024F57  76001058          mov     #10h, T1
  00024F5B  143984            aadd    #39h, AR0
  00024F5E  3D54              || mov #5, T0
  00024F60  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024F64  ECA18E            amar    *AR5, XAR0
  00024F67  76001058          mov     #10h, T1
  00024F6B  767FFF48          mov     #7FFFh, T0
  00024F6F  144984            aadd    #49h, AR0
  00024F72  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024F76  ECA18E            amar    *AR5, XAR0
  00024F79  76001058          mov     #10h, T1
  00024F7D  145984            aadd    #59h, AR0
  00024F80  3D54              || mov #5, T0
  00024F82  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024F86  ECA18E            amar    *AR5, XAR0
  00024F89  76001058          mov     #10h, T1
  00024F8D  76012C48          mov     #12Ch, T0
  00024F91  146984            aadd    #69h, AR0
  00024F94  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024F98  76002058          mov     #20h, T1
  00024F9C  ECA18E            amar    *AR5, XAR0
  00024F9F  3D04              || mov #0, T0
  00024FA1  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024FA5  E6AD000079        mov     #0, *AR5(#79h)
  00024FAA  E6AD000022        mov     #0, *AR5(#22h)
  00024FAF  FBADE2010024      mov     #-1DFFh, *AR5(#24h)
  00024FB5  FBADD3010028      mov     #-2CFFh, *AR5(#28h)
  00024FBB  ECA18E            amar    *AR5, XAR0
  00024FBE  3D04              || mov #0, T0
  00024FC0  147B84            aadd    #7Bh, AR0
  00024FC3  3D65              || mov #6, T1
  00024FC5  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024FC9  76003058          mov     #30h, T1
  00024FCD  ECA18E            amar    *AR5, XAR0
  00024FD0  3D04              || mov #0, T0
  00024FD2  B40F0081          amar    *+AR0(#81h)
  00024FD6  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024FDA  3C35              mov     #3, T1
  00024FDC  ECA18E            amar    *AR5, XAR0
  00024FDF  3D04              || mov #0, T0
  00024FE1  B40F0099          amar    *+AR0(#99h)
  00024FE5  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024FE9  EC31BE0FA000      amar    *(#0FA000h), XAR3  ; XREF OUT: 0x001F4000
  00024FEF  90B0              mov     XAR3, AC0
  00024FF1  ED108F            mov     dbl(AC0L), XAR0  ; XREF OUT: 0x00000010:MMR_AC0L
  00024FF4  ED10BF            mov     dbl(AC0L), XAR3  ; XREF OUT: 0x00000010:MMR_AC0L
  00024FF7  E6AD00009C        mov     #0, *AR5(#9Ch)
  00024FFC  E6AD00007A        mov     #0, *AR5(#7Ah)
  00025001  76002058          mov     #20h, T1
  00025005  EBAD080020        mov     AC0, dbl(*AR5(#20h))
  0002500A  FB612000          mov     #2000h, *AR3
  0002500E  B403              amar    *AR0+
  00025010  3D04              || mov #0, T0
  00025012  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00025016  ED10BF            mov     dbl(AC0L), XAR3  ; XREF OUT: 0x00000010:MMR_AC0L
  00025019  ED108F            mov     dbl(AC0L), XAR0  ; XREF OUT: 0x00000010:MMR_AC0L
  0002501C  E66D000021        mov     #0, *AR3(#21h)
  00025021  76004058          mov     #40h, T1
  00025025  142284            aadd    #22h, AR0
  00025028  3D04              || mov #0, T0
  0002502A  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  0002502E  ED108F            mov     dbl(AC0L), XAR0  ; XREF OUT: 0x00000010:MMR_AC0L
  00025031  76006058          mov     #60h, T1
  00025035  146284            aadd    #62h, AR0
  00025038  3D04              || mov #0, T0
  0002503A  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  0002503E  ED108F            mov     dbl(AC0L), XAR0  ; XREF OUT: 0x00000010:MMR_AC0L
  00025041  3C35              mov     #3, T1
  00025043  3C04              mov     #0, T0
  00025045  B40F00C2          amar    *+AR0(#0C2h)
  00025049  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  0002504D  ED0C8F            mov     dbl(ST0), XAR0  ; XREF OUT: 0x0000000C:dword_C
  00025050  3CD5              mov     #0Dh, T1
  00025052  3C04              mov     #0, T0
  00025054  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00025058  FBAD00FF069F      mov     #0FFh, *AR5(#69Fh)
  0002505E  ECA1BE            amar    *AR5, XAR3
  00025061  FBAD00FF06A0      mov     #0FFh, *AR5(#6A0h)
  00025067  B46F069A          amar    *+AR3(#69Ah)
  0002506B  E66100            mov     #0, *AR3
  0002506E  FBADB00106A1      mov     #-4FFFh, *AR5(#6A1h)
  00025074  FBADB00106A2      mov     #-4FFFh, *AR5(#6A2h)
  0002507A  FBADB00106A3      mov     #-4FFFh, *AR5(#6A3h)
  00025080  FBADB00106A4      mov     #-4FFFh, *AR5(#6A4h)
  00025086  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00025089  FB6DB001000B      mov     #-4FFFh, *AR3(#0Bh)
  0002508F  FB6DB001000C      mov     #-4FFFh, *AR3(#0Ch)
  00025095  3EA5              mov     #-0Ah, T1
  00025097  76002048          mov     #20h, T0
  0002509B  08FCA3            call    sub_24D41  ; XREF OUT: 0x00024D41:sub_24D41
  0002509E  ED008F            mov     dbl(IER0), XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  000250A1  B40F045A          amar    *+AR0(#45Ah)
  000250A5  6C022943          call    sub_22943  ; XREF OUT: 0x00022943:sub_22943
  000250A9  ED00BF            mov     dbl(IER0), XAR3  ; XREF OUT: 0x00000000:MMR_IER0
  000250AC  76FFA6A8          mov     #-5Ah, AR2
  000250B0  76FFE798          mov     #-19h, AR1
  000250B4  2EA9              max     AR2, AR1
  000250B6  C96D03E2          mov     AR1, *AR3(#3E2h)
  000250BA  4E0D              aadd    #0Dh, SP
  000250BC  50F4              popboth XAR7
  000250BE  50E4              popboth XAR6
  000250C0  50D4              popboth XAR5
  000250C2  5062              pop     T2
  000250C4  4804              ret
