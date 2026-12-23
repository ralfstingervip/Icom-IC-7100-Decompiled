; ============================================================================
; Function: sub_FFF110E6
; Address:  0xFFF110E6 - 0xFFF1111F (size=358 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF28E52 (sub_FFF28C7C) [Code_Near_Call]
; Callees (12):
;   -> 0xFFF10EEE (sub_FFF10EEE) [Code_Near_Call]
;   -> 0xFFF1104E (sub_FFF1104E) [Code_Near_Call]
;   -> 0xFFF4FAAD (sub_FFF4FAAD) [Code_Near_Call]
;   -> 0xFFF4FAB6 (sub_FFF4FAB6) [Code_Near_Call]
;   -> 0xFFF12323 (sub_FFF12323) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
;   -> 0xFFF57A78 (sub_FFF57A78) [Code_Near_Call]
;   -> 0xFFF1232C (sub_FFF1232C) [Code_Near_Call]
;   -> 0xFFF1236F (sub_FFF1236F) [Code_Near_Call]
;   -> 0xFFF57AF7 (sub_FFF57AF7) [Code_Near_Call]
;   -> 0xFFF122E3 (sub_FFF122E3) [Code_Near_Call]
;   -> 0xFFF123AC (sub_FFF123AC) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF110E6..0xFFF1111F ---
sub_FFF110E6:
  ; XREF IN: 0xFFF28E52(Code_Near_Call)
  FFF110E6  3908FE            bsr.w   sub_FFF10EEE  ; XREF OUT: 0xFFF10EEE:sub_FFF10EEE
  FFF110E9  6101              cmp     #0, r1
  FFF110EB  2021              beq.b   loc_FFF1110C  ; XREF OUT: 0xFFF1110C:loc_FFF1110C
  FFF110ED  FB5204370000      mov.l   #byte_3704, r5  ; XREF OUT: 0x00003704:byte_3704
  FFF110F3  5C54              movu.w  [r5], r4
  FFF110F5  FB3210040000      mov.l   #byte_410, r3  ; XREF OUT: 0x00000410:byte_410
  FFF110FB  06C53401          cmp     2[r3].uw, r4
  FFF110FF  2B0D              ble.b   loc_FFF1110C  ; XREF OUT: 0xFFF1110C:loc_FFF1110C
  FFF11101  394DFF            bsr.w   sub_FFF1104E  ; XREF OUT: 0xFFF1104E:sub_FFF1104E
  FFF11104  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1110A  F054              bset    #4, [r5].b
loc_FFF1110C:
  ; XREF IN: 0xFFF110EB(Code_Near_Jump), 0xFFF110FF(Code_Near_Jump)
  FFF1110C  FB3210040000      mov.l   #byte_410, r3  ; XREF OUT: 0x00000410:byte_410
  FFF11112  5835              movu.b  [r3], r5
  FFF11114  6105              cmp     #0, r5
  FFF11116  10                beq.s   loc_FFF1111E  ; XREF OUT: 0xFFF1111E:loc_FFF1111E
  FFF11117  75555D            cmp     #5Dh, r5 ; ']'
  FFF1111A  1C                bne.s   loc_FFF1111E  ; XREF OUT: 0xFFF1111E:loc_FFF1111E
  FFF1111B  38E307            bra.w   loc_FFF118FE  ; XREF OUT: 0xFFF118FE:loc_FFF118FE
loc_FFF1111E:
  ; XREF IN: 0xFFF11116(Code_Near_Jump), 0xFFF1111A(Code_Near_Jump)
  FFF1111E  02                rts
; --- Chunk 0xFFF118FE..0xFFF11A2B ---
loc_FFF118FE:
  ; XREF IN: 0xFFF1111B(Code_Near_Jump)
  FFF118FE  6E68              pushm   r6-r8
  FFF11900  6040              sub     #4, sp
  FFF11902  FB32728D0000      mov.l   #byte_8D72, r3  ; XREF OUT: 0x00008D72:byte_8D72
  FFF11908  5835              movu.b  [r3], r5
  FFF1190A  6105              cmp     #0, r5
  FFF1190C  203C              beq.b   loc_FFF11948  ; XREF OUT: 0xFFF11948:loc_FFF11948
  FFF1190E  059FE103          bsr.a   sub_FFF4FAAD  ; XREF OUT: 0xFFF4FAAD:sub_FFF4FAAD
  FFF11912  E301              mov.l   r1, 10h+var_10[sp]
  FFF11914  5805              movu.b  10h+var_10[sp], r5
  FFF11916  6105              cmp     #0, r5
  FFF11918  2030              beq.b   loc_FFF11948  ; XREF OUT: 0xFFF11948:loc_FFF11948
  FFF1191A  FB32728D0000      mov.l   #byte_8D72, r3  ; XREF OUT: 0x00008D72:byte_8D72
  FFF11920  F83400            mov.b   #0, [r3]
  FFF11923  6115              cmp     #1, r5
  FFF11925  2123              bne.b   loc_FFF11948  ; XREF OUT: 0xFFF11948:loc_FFF11948
  FFF11927  EC02              mov.l   10h+var_10[sp], r2
  FFF11929  FB12628D0000      mov.l   #byte_8D62, r1  ; XREF OUT: 0x00008D62:byte_8D62
  FFF1192F  0587E103          bsr.a   sub_FFF4FAB6  ; XREF OUT: 0xFFF4FAB6:sub_FFF4FAB6
  FFF11933  FB42628D0000      mov.l   #byte_8D62, r4  ; XREF OUT: 0x00008D62:byte_8D62
  FFF11939  B44D              movu.b  11h[r4], r5
  FFF1193B  6475              and     #7, r5
  FFF1193D  6115              cmp     #1, r5
  FFF1193F  1D                bne.s   loc_FFF11944  ; XREF OUT: 0xFFF11944:loc_FFF11944
  FFF11940  05E30900          bsr.a   sub_FFF12323  ; XREF OUT: 0xFFF12323:sub_FFF12323
loc_FFF11944:
  ; XREF IN: 0xFFF1193F(Code_Near_Jump)
  FFF11944  05C4C403          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
loc_FFF11948:
  ; XREF IN: 0xFFF1190C(Code_Near_Jump), 0xFFF11918(Code_Near_Jump), 0xFFF11925(Code_Near_Jump)
  FFF11948  FB62628D0000      mov.l   #byte_8D62, r6  ; XREF OUT: 0x00008D62:byte_8D62
  FFF1194E  B46D              movu.b  11h[r6], r5
  FFF11950  FD78C5F000        tst     #0F0h, r5
  FFF11955  203F              beq.b   loc_FFF11994  ; XREF OUT: 0xFFF11994:loc_FFF11994
  FFF11957  F56311            btst    #3, 11h[r6].b
  FFF1195A  FCDB52            scgeu.l r5
  FFF1195D  754440            mov.l   #40h, r4 ; '@'
  FFF11960  6105              cmp     #0, r5
  FFF11962  1C                bne.s   loc_FFF11966  ; XREF OUT: 0xFFF11966:loc_FFF11966
  FFF11963  754424            mov.l   #24h, r4 ; '$'
loc_FFF11966:
  ; XREF IN: 0xFFF11962(Code_Near_Jump)
  FFF11966  FB3243DA0000      mov.l   #byte_DA43, r3  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF1196C  453419            cmp     19h[r3], r4
  FFF1196F  2A25              bgt.b   loc_FFF11994  ; XREF OUT: 0xFFF11994:loc_FFF11994
  FFF11971  7C05              btst    #0, r5
  FFF11973  FCED6311          bmltu   #3, 11h[r6].b
  FFF11977  3CB900            mov.b   #0, 19h[r3]
  FFF1197A  058EC403          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF1197E  F56311            btst    #3, 11h[r6].b
  FFF11981  2013              beq.b   loc_FFF11994  ; XREF OUT: 0xFFF11994:loc_FFF11994
  FFF11983  B46B              movu.b  11h[r6], r3
  FFF11985  FD8435            shlr    #4, r3, r5
  FFF11988  6015              sub     #1, r5
  FFF1198A  64F5              and     #0Fh, r5
  FFF1198C  64F3              and     #0Fh, r3
  FFF1198E  6C45              shll    #4, r5
  FFF11990  5753              or      r5, r3
  FFF11992  846B              mov.b   r3, 11h[r6]
loc_FFF11994:
  ; XREF IN: 0xFFF11955(Code_Near_Jump), 0xFFF1196F(Code_Near_Jump), 0xFFF11981(Code_Near_Jump)
  FFF11994  B46C              movu.b  11h[r6], r4
  FFF11996  6474              and     #7, r4
  FFF11998  6144              cmp     #4, r4
  FFF1199A  3A8E00            beq.w   loc_FFF11A28  ; XREF OUT: 0xFFF11A28:loc_FFF11A28
  FFF1199D  FB72440C0000      mov.l   #byte_C44, r7  ; XREF OUT: 0x00000C44:byte_C44
  FFF119A3  FB82500C0000      mov.l   #byte_C50, r8  ; XREF OUT: 0x00000C50:byte_C50
loc_FFF119A9:
  ; XREF IN: 0xFFF11A02(Code_Near_Jump)
  FFF119A9  6104              cmp     #0, r4
  FFF119AB  2116              bne.b   loc_FFF119C1  ; XREF OUT: 0xFFF119C1:loc_FFF119C1
  FFF119AD  EF71              mov.l   r7, r1
  FFF119AF  05C96004          bsr.a   sub_FFF57A78  ; XREF OUT: 0xFFF57A78:sub_FFF57A78
  FFF119B3  6101              cmp     #0, r1
  FFF119B5  2053              beq.b   loc_FFF11A08  ; XREF OUT: 0xFFF11A08:loc_FFF11A08
  FFF119B7  B46C              movu.b  11h[r6], r4
  FFF119B9  7624F800          and     #0F8h, r4
  FFF119BD  7814              bset    #1, r4
  FFF119BF  2E3F              bra.b   loc_FFF119FE  ; XREF OUT: 0xFFF119FE:loc_FFF119FE
loc_FFF119C1:
  ; XREF IN: 0xFFF119AB(Code_Near_Jump)
  FFF119C1  6114              cmp     #1, r4
  FFF119C3  12                beq.s   loc_FFF119CD  ; XREF OUT: 0xFFF119CD:loc_FFF119CD
  FFF119C4  6134              cmp     #3, r4
  FFF119C6  17                beq.s   loc_FFF119CD  ; XREF OUT: 0xFFF119CD:loc_FFF119CD
  FFF119C7  6124              cmp     #2, r4
  FFF119C9  2023              beq.b   loc_FFF119EC  ; XREF OUT: 0xFFF119EC:loc_FFF119EC
  FFF119CB  2E56              bra.b   loc_FFF11A21  ; XREF OUT: 0xFFF11A21:loc_FFF11A21
loc_FFF119CD:
  ; XREF IN: 0xFFF119C3(Code_Near_Jump), 0xFFF119C6(Code_Near_Jump)
  FFF119CD  055F0900          bsr.a   sub_FFF1232C  ; XREF OUT: 0xFFF1232C:sub_FFF1232C
  FFF119D1  059E0900          bsr.a   sub_FFF1236F  ; XREF OUT: 0xFFF1236F:sub_FFF1236F
  FFF119D5  6101              cmp     #0, r1
  FFF119D7  2051              beq.b   loc_FFF11A28  ; XREF OUT: 0xFFF11A28:loc_FFF11A28
  FFF119D9  B46B              movu.b  11h[r6], r3
  FFF119DB  EF35              mov.l   r3, r5
  FFF119DD  6475              and     #7, r5
  FFF119DF  6215              add     #1, r5
  FFF119E1  7623F800          and     #0F8h, r3
  FFF119E5  6475              and     #7, r5
  FFF119E7  FF5435            or      r3, r5, r4
  FFF119EA  2E14              bra.b   loc_FFF119FE  ; XREF OUT: 0xFFF119FE:loc_FFF119FE
loc_FFF119EC:
  ; XREF IN: 0xFFF119C9(Code_Near_Jump)
  FFF119EC  EF81              mov.l   r8, r1
  FFF119EE  05096104          bsr.a   sub_FFF57AF7  ; XREF OUT: 0xFFF57AF7:sub_FFF57AF7
  FFF119F2  6101              cmp     #0, r1
  FFF119F4  2010              beq.b   loc_FFF11A04  ; XREF OUT: 0xFFF11A04:loc_FFF11A04
  FFF119F6  B46C              movu.b  11h[r6], r4
  FFF119F8  7624F800          and     #0F8h, r4
  FFF119FC  7824              bset    #2, r4
loc_FFF119FE:
  ; XREF IN: 0xFFF119BF(Code_Near_Jump), 0xFFF119EA(Code_Near_Jump)
  FFF119FE  846C              mov.b   r4, 11h[r6]
  FFF11A00  6474              and     #7, r4
  FFF11A02  2EA7              bra.b   loc_FFF119A9  ; XREF OUT: 0xFFF119A9:loc_FFF119A9
loc_FFF11A04:
  ; XREF IN: 0xFFF119F4(Code_Near_Jump)
  FFF11A04  05DF0800          bsr.a   sub_FFF122E3  ; XREF OUT: 0xFFF122E3:sub_FFF122E3
loc_FFF11A08:
  ; XREF IN: 0xFFF119B5(Code_Near_Jump)
  FFF11A08  B46B              movu.b  11h[r6], r3
  FFF11A0A  EF35              mov.l   r3, r5
  FFF11A0C  6475              and     #7, r5
  FFF11A0E  6215              add     #1, r5
  FFF11A10  7623F800          and     #0F8h, r3
  FFF11A14  6475              and     #7, r5
  FFF11A16  5753              or      r5, r3
  FFF11A18  846B              mov.b   r3, 11h[r6]
  FFF11A1A  05EEC303          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF11A1E  3F6804            rtsd    #10h, r6-r8
loc_FFF11A21:
  ; XREF IN: 0xFFF119CB(Code_Near_Jump)
  FFF11A21  058B0900          bsr.a   sub_FFF123AC  ; XREF OUT: 0xFFF123AC:sub_FFF123AC
  FFF11A25  3F6804            rtsd    #10h, r6-r8
loc_FFF11A28:
  ; XREF IN: 0xFFF1199A(Code_Near_Jump), 0xFFF119D7(Code_Near_Jump)
  FFF11A28  3F6804            rtsd    #10h, r6-r8
