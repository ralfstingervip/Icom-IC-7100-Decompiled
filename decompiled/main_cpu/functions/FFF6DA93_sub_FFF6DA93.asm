; ============================================================================
; Function: sub_FFF6DA93
; Address:  0xFFF6DA93 - 0xFFF6DCEC (size=601 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64E25 (sub_FFF64DFE) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF6D7C9 (sub_FFF6D7C9) [Code_Near_Call]
;   -> 0xFFF6593C (sub_FFF6593C) [Code_Near_Call]
;   -> 0xFFF6D9C0 (sub_FFF6D9C0) [Code_Near_Call]
;   -> 0xFFF6D7FD (sub_FFF6D7FD) [Code_Near_Call]
;   -> 0xFFF6D847 (sub_FFF6D847) [Code_Near_Call]
;   -> 0xFFF6D881 (sub_FFF6D881) [Code_Near_Call]
; ============================================================================

sub_FFF6DA93:
  ; XREF IN: 0xFFF64E25(Code_Near_Call)
  FFF6DA93  6E68              pushm   r6-r8
  FFF6DA95  6040              sub     #4, sp
  FFF6DA97  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF6DA9D  5845              movu.b  [r4], r5
  FFF6DA9F  6145              cmp     #4, r5
  FFF6DAA1  17                beq.s   loc_FFF6DAA8  ; XREF OUT: 0xFFF6DAA8:loc_FFF6DAA8
  FFF6DAA2  6135              cmp     #3, r5
  FFF6DAA4  14                beq.s   loc_FFF6DAA8  ; XREF OUT: 0xFFF6DAA8:loc_FFF6DAA8
  FFF6DAA5  6605              mov.l   #0, r5
  FFF6DAA7  0B                bra.s   loc_FFF6DAAA  ; XREF OUT: 0xFFF6DAAA:loc_FFF6DAAA
loc_FFF6DAA8:
  ; XREF IN: 0xFFF6DAA1(Code_Near_Jump), 0xFFF6DAA4(Code_Near_Jump)
  FFF6DAA8  6615              mov.l   #1, r5
loc_FFF6DAAA:
  ; XREF IN: 0xFFF6DAA7(Code_Near_Jump)
  FFF6DAAA  EF01              mov.l   sp, r1
  FFF6DAAC  EF57              mov.l   r5, r7
  FFF6DAAE  051BFDFF          bsr.a   sub_FFF6D7C9  ; XREF OUT: 0xFFF6D7C9:sub_FFF6D7C9
  FFF6DAB2  6101              cmp     #0, r1
  FFF6DAB4  11                beq.s   loc_FFF6DABD  ; XREF OUT: 0xFFF6DABD:loc_FFF6DABD
  FFF6DAB5  7501FF            cmp     #-1, r1
  FFF6DAB8  2018              beq.b   loc_FFF6DAD0  ; XREF OUT: 0xFFF6DAD0:loc_FFF6DAD0
  FFF6DABA  389A00            bra.w   loc_FFF6DB54  ; XREF OUT: 0xFFF6DB54:loc_FFF6DB54
loc_FFF6DABD:
  ; XREF IN: 0xFFF6DAB4(Code_Near_Jump)
  FFF6DABD  FB3244210100      mov.l   #byte_12144, r3  ; XREF OUT: 0x00012144:byte_12144
  FFF6DAC3  5835              movu.b  [r3], r5
  FFF6DAC5  6135              cmp     #3, r5
  FFF6DAC7  3B8D00            bne.w   loc_FFF6DB54  ; XREF OUT: 0xFFF6DB54:loc_FFF6DB54
  FFF6DACA  F83400            mov.b   #0, [r3]
  FFF6DACD  388700            bra.w   loc_FFF6DB54  ; XREF OUT: 0xFFF6DB54:loc_FFF6DB54
loc_FFF6DAD0:
  ; XREF IN: 0xFFF6DAB8(Code_Near_Jump)
  FFF6DAD0  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF6DAD6  5845              movu.b  [r4], r5
  FFF6DAD8  6606              mov.l   #0, r6
  FFF6DADA  6135              cmp     #3, r5
  FFF6DADC  2010              beq.b   loc_FFF6DAEC  ; XREF OUT: 0xFFF6DAEC:loc_FFF6DAEC
  FFF6DADE  6145              cmp     #4, r5
  FFF6DAE0  200C              beq.b   loc_FFF6DAEC  ; XREF OUT: 0xFFF6DAEC:loc_FFF6DAEC
  FFF6DAE2  6641              mov.l   #4, r1
  FFF6DAE4  05587EFF          bsr.a   sub_FFF6593C  ; XREF OUT: 0xFFF6593C:sub_FFF6593C
  FFF6DAE8  6611              mov.l   #1, r1
  FFF6DAEA  2E51              bra.b   loc_FFF6DB3B  ; XREF OUT: 0xFFF6DB3B:loc_FFF6DB3B
loc_FFF6DAEC:
  ; XREF IN: 0xFFF6DADC(Code_Near_Jump), 0xFFF6DAE0(Code_Near_Jump)
  FFF6DAEC  5805              movu.b  4+var_4[sp], r5
  FFF6DAEE  6115              cmp     #1, r5
  FFF6DAF0  2010              beq.b   loc_FFF6DB00  ; XREF OUT: 0xFFF6DB00:loc_FFF6DB00
  FFF6DAF2  6125              cmp     #2, r5
  FFF6DAF4  2016              beq.b   loc_FFF6DB0A  ; XREF OUT: 0xFFF6DB0A:loc_FFF6DB0A
  FFF6DAF6  6135              cmp     #3, r5
  FFF6DAF8  2029              beq.b   loc_FFF6DB21  ; XREF OUT: 0xFFF6DB21:loc_FFF6DB21
  FFF6DAFA  6145              cmp     #4, r5
  FFF6DAFC  2028              beq.b   loc_FFF6DB24  ; XREF OUT: 0xFFF6DB24:loc_FFF6DB24
  FFF6DAFE  2E37              bra.b   loc_FFF6DB35  ; XREF OUT: 0xFFF6DB35:loc_FFF6DB35
loc_FFF6DB00:
  ; XREF IN: 0xFFF6DAF0(Code_Near_Jump)
  FFF6DB00  6641              mov.l   #4, r1
  FFF6DB02  053A7EFF          bsr.a   sub_FFF6593C  ; XREF OUT: 0xFFF6593C:sub_FFF6593C
  FFF6DB06  5805              movu.b  4+var_4[sp], r5
  FFF6DB08  2E2D              bra.b   loc_FFF6DB35  ; XREF OUT: 0xFFF6DB35:loc_FFF6DB35
loc_FFF6DB0A:
  ; XREF IN: 0xFFF6DAF4(Code_Near_Jump)
  FFF6DB0A  FB3244210100      mov.l   #byte_12144, r3  ; XREF OUT: 0x00012144:byte_12144
  FFF6DB10  5834              movu.b  [r3], r4
  FFF6DB12  6104              cmp     #0, r4
  FFF6DB14  19                bne.s   loc_FFF6DB1D  ; XREF OUT: 0xFFF6DB1D:loc_FFF6DB1D
  FFF6DB15  6681              mov.l   #8, r1
  FFF6DB17  05257EFF          bsr.a   sub_FFF6593C  ; XREF OUT: 0xFFF6593C:sub_FFF6593C
  FFF6DB1B  5805              movu.b  4+var_4[sp], r5
loc_FFF6DB1D:
  ; XREF IN: 0xFFF6DB14(Code_Near_Jump)
  FFF6DB1D  6616              mov.l   #1, r6
  FFF6DB1F  2E16              bra.b   loc_FFF6DB35  ; XREF OUT: 0xFFF6DB35:loc_FFF6DB35
loc_FFF6DB21:
  ; XREF IN: 0xFFF6DAF8(Code_Near_Jump)
  FFF6DB21  6641              mov.l   #4, r1
  FFF6DB23  0B                bra.s   loc_FFF6DB26  ; XREF OUT: 0xFFF6DB26:loc_FFF6DB26
loc_FFF6DB24:
  ; XREF IN: 0xFFF6DAFC(Code_Near_Jump)
  FFF6DB24  66C1              mov.l   #0Ch, r1
loc_FFF6DB26:
  ; XREF IN: 0xFFF6DB23(Code_Near_Jump)
  FFF6DB26  05167EFF          bsr.a   sub_FFF6593C  ; XREF OUT: 0xFFF6593C:sub_FFF6593C
  FFF6DB2A  FB32BD200100      mov.l   #byte_120BD, r3  ; XREF OUT: 0x000120BD:byte_120BD
  FFF6DB30  F83401            mov.b   #1, [r3]
  FFF6DB33  5805              movu.b  4+var_4[sp], r5
loc_FFF6DB35:
  ; XREF IN: 0xFFF6DAFE(Code_Near_Jump), 0xFFF6DB08(Code_Near_Jump), 0xFFF6DB1F(Code_Near_Jump)
  FFF6DB35  6125              cmp     #2, r5
  FFF6DB37  2015              beq.b   loc_FFF6DB4C  ; XREF OUT: 0xFFF6DB4C:loc_FFF6DB4C
  FFF6DB39  6601              mov.l   #0, r1
loc_FFF6DB3B:
  ; XREF IN: 0xFFF6DAEA(Code_Near_Jump)
  FFF6DB3B  3985FE            bsr.w   sub_FFF6D9C0  ; XREF OUT: 0xFFF6D9C0:sub_FFF6D9C0
  FFF6DB3E  FBF27D260100      mov.l   #byte_1267D, r15  ; XREF OUT: 0x0001267D:byte_1267D
  FFF6DB44  FB427C260100      mov.l   #byte_1267C, r4  ; XREF OUT: 0x0001267C:byte_1267C
  FFF6DB4A  C0F4              mov.b   [r15], [r4]
loc_FFF6DB4C:
  ; XREF IN: 0xFFF6DB37(Code_Near_Jump)
  FFF6DB4C  FB3244210100      mov.l   #byte_12144, r3  ; XREF OUT: 0x00012144:byte_12144
  FFF6DB52  C336              mov.b   r6, [r3]
loc_FFF6DB54:
  ; XREF IN: 0xFFF6DABA(Code_Near_Jump), 0xFFF6DAC7(Code_Near_Jump), 0xFFF6DACD(Code_Near_Jump)
  FFF6DB54  FB6238C30000      mov.l   #byte_C338, r6  ; XREF OUT: 0x0000C338:byte_C338
  FFF6DB5A  5964B6            movu.b  0B6h[r6], r4
  FFF6DB5D  FB3245210100      mov.l   #byte_12145, r3  ; XREF OUT: 0x00012145:byte_12145
  FFF6DB63  4434              cmp     [r3], r4
  FFF6DB65  2013              beq.b   loc_FFF6DB78  ; XREF OUT: 0xFFF6DB78:loc_FFF6DB78
  FFF6DB67  6104              cmp     #0, r4
  FFF6DB69  1E                bne.s   loc_FFF6DB6F  ; XREF OUT: 0xFFF6DB6F:loc_FFF6DB6F
  FFF6DB6A  6611              mov.l   #1, r1
  FFF6DB6C  3954FE            bsr.w   sub_FFF6D9C0  ; XREF OUT: 0xFFF6D9C0:sub_FFF6D9C0
loc_FFF6DB6F:
  ; XREF IN: 0xFFF6DB69(Code_Near_Jump)
  FFF6DB6F  FB3245210100      mov.l   #byte_12145, r3  ; XREF OUT: 0x00012145:byte_12145
  FFF6DB75  C163B6            mov.b   0B6h[r6], [r3]
loc_FFF6DB78:
  ; XREF IN: 0xFFF6DB65(Code_Near_Jump)
  FFF6DB78  FB3246210100      mov.l   #byte_12146, r3  ; XREF OUT: 0x00012146:byte_12146
  FFF6DB7E  4437              cmp     [r3], r7
  FFF6DB80  2012              beq.b   loc_FFF6DB92  ; XREF OUT: 0xFFF6DB92:loc_FFF6DB92
  FFF6DB82  6107              cmp     #0, r7
  FFF6DB84  1E                bne.s   loc_FFF6DB8A  ; XREF OUT: 0xFFF6DB8A:loc_FFF6DB8A
  FFF6DB85  6611              mov.l   #1, r1
  FFF6DB87  3939FE            bsr.w   sub_FFF6D9C0  ; XREF OUT: 0xFFF6D9C0:sub_FFF6D9C0
loc_FFF6DB8A:
  ; XREF IN: 0xFFF6DB84(Code_Near_Jump)
  FFF6DB8A  FB3246210100      mov.l   #byte_12146, r3  ; XREF OUT: 0x00012146:byte_12146
  FFF6DB90  C337              mov.b   r7, [r3]
loc_FFF6DB92:
  ; XREF IN: 0xFFF6DB80(Code_Near_Jump)
  FFF6DB92  FB8249210100      mov.l   #byte_12149, r8  ; XREF OUT: 0x00012149:byte_12149
  FFF6DB98  5885              movu.b  [r8], r5
  FFF6DB9A  6105              cmp     #0, r5
  FFF6DB9C  2027              beq.b   loc_FFF6DBC3  ; XREF OUT: 0xFFF6DBC3:loc_FFF6DBC3
  FFF6DB9E  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF6DBA4  F450              btst    #0, [r5].b
  FFF6DBA6  12                beq.s   loc_FFF6DBB0  ; XREF OUT: 0xFFF6DBB0:loc_FFF6DBB0
  FFF6DBA7  FB32FE360000      mov.l   #byte_36FE, r3  ; XREF OUT: 0x000036FE:byte_36FE
  FFF6DBAD  F83500            mov.w   #0, [r3]
loc_FFF6DBB0:
  ; XREF IN: 0xFFF6DBA6(Code_Near_Jump)
  FFF6DBB0  FB32FE360000      mov.l   #byte_36FE, r3  ; XREF OUT: 0x000036FE:byte_36FE
  FFF6DBB6  5C35              movu.w  [r3], r5
  FFF6DBB8  76054C1D          cmp     #1D4Ch, r5
  FFF6DBBC  2507              bleu.b  loc_FFF6DBC3  ; XREF OUT: 0xFFF6DBC3:loc_FFF6DBC3
  FFF6DBBE  6601              mov.l   #0, r1
  FFF6DBC0  3900FE            bsr.w   sub_FFF6D9C0  ; XREF OUT: 0xFFF6D9C0:sub_FFF6D9C0
loc_FFF6DBC3:
  ; XREF IN: 0xFFF6DB9C(Code_Near_Jump), 0xFFF6DBBC(Code_Near_Jump)
  FFF6DBC3  FB421F160100      mov.l   #byte_1161F, r4  ; XREF OUT: 0x0001161F:byte_1161F
  FFF6DBC9  5845              movu.b  [r4], r5
  FFF6DBCB  6105              cmp     #0, r5
  FFF6DBCD  2013              beq.b   loc_FFF6DBE0  ; XREF OUT: 0xFFF6DBE0:loc_FFF6DBE0
  FFF6DBCF  FB3244210100      mov.l   #byte_12144, r3  ; XREF OUT: 0x00012144:byte_12144
  FFF6DBD5  5835              movu.b  [r3], r5
  FFF6DBD7  F84400            mov.b   #0, [r4]
  FFF6DBDA  6115              cmp     #1, r5
  FFF6DBDC  1C                bne.s   loc_FFF6DBE0  ; XREF OUT: 0xFFF6DBE0:loc_FFF6DBE0
  FFF6DBDD  F83402            mov.b   #2, [r3]
loc_FFF6DBE0:
  ; XREF IN: 0xFFF6DBCD(Code_Near_Jump), 0xFFF6DBDC(Code_Near_Jump)
  FFF6DBE0  6107              cmp     #0, r7
  FFF6DBE2  201A              beq.b   loc_FFF6DBFC  ; XREF OUT: 0xFFF6DBFC:loc_FFF6DBFC
  FFF6DBE4  FB32BD200100      mov.l   #byte_120BD, r3  ; XREF OUT: 0x000120BD:byte_120BD
  FFF6DBEA  5835              movu.b  [r3], r5
  FFF6DBEC  6105              cmp     #0, r5
  FFF6DBEE  210E              bne.b   loc_FFF6DBFC  ; XREF OUT: 0xFFF6DBFC:loc_FFF6DBFC
  FFF6DBF0  FB3244210100      mov.l   #byte_12144, r3  ; XREF OUT: 0x00012144:byte_12144
  FFF6DBF6  5835              movu.b  [r3], r5
  FFF6DBF8  6115              cmp     #1, r5
  FFF6DBFA  2110              bne.b   loc_FFF6DC0A  ; XREF OUT: 0xFFF6DC0A:loc_FFF6DC0A
loc_FFF6DBFC:
  ; XREF IN: 0xFFF6DBE2(Code_Near_Jump), 0xFFF6DBEE(Code_Near_Jump)
  FFF6DBFC  FB427C260100      mov.l   #byte_1267C, r4  ; XREF OUT: 0x0001267C:byte_1267C
  FFF6DC02  FBF27D260100      mov.l   #byte_1267D, r15  ; XREF OUT: 0x0001267D:byte_1267D
  FFF6DC08  C04F              mov.b   [r4], [r15]
loc_FFF6DC0A:
  ; XREF IN: 0xFFF6DBFA(Code_Near_Jump)
  FFF6DC0A  6107              cmp     #0, r7
  FFF6DC0C  2075              beq.b   loc_FFF6DC81  ; XREF OUT: 0xFFF6DC81:loc_FFF6DC81
  FFF6DC0E  FB42261A0100      mov.l   #byte_11A26, r4  ; XREF OUT: 0x00011A26:byte_11A26
  FFF6DC14  5845              movu.b  [r4], r5
  FFF6DC16  6105              cmp     #0, r5
  FFF6DC18  2169              bne.b   loc_FFF6DC81  ; XREF OUT: 0xFFF6DC81:loc_FFF6DC81
  FFF6DC1A  FB427C260100      mov.l   #byte_1267C, r4  ; XREF OUT: 0x0001267C:byte_1267C
  FFF6DC20  FBF27D260100      mov.l   #byte_1267D, r15  ; XREF OUT: 0x0001267D:byte_1267D
  FFF6DC26  5844              movu.b  [r4], r4
  FFF6DC28  58F3              movu.b  [r15], r3
  FFF6DC2A  4734              cmp     r3, r4
  FFF6DC2C  2067              beq.b   loc_FFF6DC93  ; XREF OUT: 0xFFF6DC93:loc_FFF6DC93
  FFF6DC2E  DC62              mov.w   [r6], r2
  FFF6DC30  EF35              mov.l   r3, r5
  FFF6DC32  6352              mul     #5, r2
  FFF6DC34  FB124A210100      mov.l   #byte_1214A, r1  ; XREF OUT: 0x0001214A:byte_1214A
  FFF6DC3A  76158500          mul     #85h, r5
  FFF6DC3E  5964B8            movu.b  0B8h[r6], r4
  FFF6DC41  5963B7            movu.b  0B7h[r6], r3
  FFF6DC44  4B51              add     r5, r1
  FFF6DC46  DF22              mov.w   r2, r2
  FFF6DC48  05B5FBFF          bsr.a   sub_FFF6D7FD  ; XREF OUT: 0xFFF6D7FD:sub_FFF6D7FD
  FFF6DC4C  6101              cmp     #0, r1
  FFF6DC4E  2145              bne.b   loc_FFF6DC93  ; XREF OUT: 0xFFF6DC93:loc_FFF6DC93
  FFF6DC50  FBF27D260100      mov.l   #byte_1267D, r15  ; XREF OUT: 0x0001267D:byte_1267D
  FFF6DC56  58F5              movu.b  [r15], r5
  FFF6DC58  FB3244210100      mov.l   #byte_12144, r3  ; XREF OUT: 0x00012144:byte_12144
  FFF6DC5E  5834              movu.b  [r3], r4
  FFF6DC60  6215              add     #1, r5
  FFF6DC62  C3F5              mov.b   r5, [r15]
  FFF6DC64  6124              cmp     #2, r4
  FFF6DC66  1C                bne.s   loc_FFF6DC6A  ; XREF OUT: 0xFFF6DC6A:loc_FFF6DC6A
  FFF6DC67  F83403            mov.b   #3, [r3]
loc_FFF6DC6A:
  ; XREF IN: 0xFFF6DC66(Code_Near_Jump)
  FFF6DC6A  5B55              movu.b  r5, r5
  FFF6DC6C  61A5              cmp     #0Ah, r5
  FFF6DC6E  2305              bltu.b  loc_FFF6DC73  ; XREF OUT: 0xFFF6DC73:loc_FFF6DC73
  FFF6DC70  F8F400            mov.b   #0, [r15]
loc_FFF6DC73:
  ; XREF IN: 0xFFF6DC6E(Code_Near_Jump)
  FFF6DC73  FB32FE360000      mov.l   #byte_36FE, r3  ; XREF OUT: 0x000036FE:byte_36FE
  FFF6DC79  F83500            mov.w   #0, [r3]
  FFF6DC7C  F88401            mov.b   #1, [r8]
  FFF6DC7F  2E14              bra.b   loc_FFF6DC93  ; XREF OUT: 0xFFF6DC93:loc_FFF6DC93
loc_FFF6DC81:
  ; XREF IN: 0xFFF6DC0C(Code_Near_Jump), 0xFFF6DC18(Code_Near_Jump)
  FFF6DC81  6605              mov.l   #0, r5
  FFF6DC83  FB32BD200100      mov.l   #byte_120BD, r3  ; XREF OUT: 0x000120BD:byte_120BD
  FFF6DC89  C335              mov.b   r5, [r3]
  FFF6DC8B  FB3244210100      mov.l   #byte_12144, r3  ; XREF OUT: 0x00012144:byte_12144
  FFF6DC91  C335              mov.b   r5, [r3]
loc_FFF6DC93:
  ; XREF IN: 0xFFF6DC2C(Code_Near_Jump), 0xFFF6DC4E(Code_Near_Jump), 0xFFF6DC7F(Code_Near_Jump)
  FFF6DC93  FB6247210100      mov.l   #byte_12147, r6  ; XREF OUT: 0x00012147:byte_12147
  FFF6DC99  5863              movu.b  [r6], r3
  FFF6DC9B  6103              cmp     #0, r3
  FFF6DC9D  2028              beq.b   loc_FFF6DCC5  ; XREF OUT: 0xFFF6DCC5:loc_FFF6DCC5
  FFF6DC9F  FB427C260100      mov.l   #byte_1267C, r4  ; XREF OUT: 0x0001267C:byte_1267C
  FFF6DCA5  5844              movu.b  [r4], r4
  FFF6DCA7  FBF27D260100      mov.l   #byte_1267D, r15  ; XREF OUT: 0x0001267D:byte_1267D
  FFF6DCAD  44F4              cmp     [r15], r4
  FFF6DCAF  2116              bne.b   loc_FFF6DCC5  ; XREF OUT: 0xFFF6DCC5:loc_FFF6DCC5
  FFF6DCB1  6601              mov.l   #0, r1
  FFF6DCB3  6123              cmp     #2, r3
  FFF6DCB5  1B                bne.s   loc_FFF6DCB8  ; XREF OUT: 0xFFF6DCB8:loc_FFF6DCB8
  FFF6DCB6  6611              mov.l   #1, r1
loc_FFF6DCB8:
  ; XREF IN: 0xFFF6DCB5(Code_Near_Jump)
  FFF6DCB8  058FFBFF          bsr.a   sub_FFF6D847  ; XREF OUT: 0xFFF6D847:sub_FFF6D847
  FFF6DCBC  6101              cmp     #0, r1
  FFF6DCBE  1F                bne.s   loc_FFF6DCC5  ; XREF OUT: 0xFFF6DCC5:loc_FFF6DCC5
  FFF6DCBF  6605              mov.l   #0, r5
  FFF6DCC1  C365              mov.b   r5, [r6]
  FFF6DCC3  C385              mov.b   r5, [r8]
loc_FFF6DCC5:
  ; XREF IN: 0xFFF6DC9D(Code_Near_Jump), 0xFFF6DCAF(Code_Near_Jump), 0xFFF6DCBE(Code_Near_Jump)
  FFF6DCC5  FB2248210100      mov.l   #byte_12148, r2  ; XREF OUT: 0x00012148:byte_12148
  FFF6DCCB  5825              movu.b  [r2], r5
  FFF6DCCD  6105              cmp     #0, r5
  FFF6DCCF  201A              beq.b   loc_FFF6DCE9  ; XREF OUT: 0xFFF6DCE9:loc_FFF6DCE9
  FFF6DCD1  FB427C260100      mov.l   #byte_1267C, r4  ; XREF OUT: 0x0001267C:byte_1267C
  FFF6DCD7  5844              movu.b  [r4], r4
  FFF6DCD9  FBF27D260100      mov.l   #byte_1267D, r15  ; XREF OUT: 0x0001267D:byte_1267D
  FFF6DCDF  44F4              cmp     [r15], r4
  FFF6DCE1  18                bne.s   loc_FFF6DCE9  ; XREF OUT: 0xFFF6DCE9:loc_FFF6DCE9
  FFF6DCE2  F82400            mov.b   #0, [r2]
  FFF6DCE5  059CFBFF          bsr.a   sub_FFF6D881  ; XREF OUT: 0xFFF6D881:sub_FFF6D881
loc_FFF6DCE9:
  ; XREF IN: 0xFFF6DCCF(Code_Near_Jump), 0xFFF6DCE1(Code_Near_Jump)
  FFF6DCE9  3F6804            rtsd    #10h, r6-r8
