; ============================================================================
; Function: sub_29EAB
; Address:  0x00029EAB - 0x0002A01B (size=368 bytes, chunks=1)
; Callers (1):
;   <- 0x00028C53 (sub_28C0C) [Code_Near_Call]
; Callees (6):
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
;   -> 0x0002B0A8 (sub_2B0A8) [Code_Near_Call]
;   -> 0x00022BEB (sub_22BEB) [Code_Near_Call]
;   -> 0x00025180 (sub_25180) [Code_Near_Call]
;   -> 0x000277B7 (sub_277B7) [Code_Near_Call]
;   -> 0x00028A00 (sub_28A00) [Code_Near_Call]
; ============================================================================

sub_29EAB:
  ; XREF IN: 0x00028C53(Code_Near_Call)
  00029EAB  3876              psh     T3, T2
  00029EAD  50D5              pshboth XAR5
  00029EAF  50F5              pshboth XAR7
  00029EB1  50E5              pshboth XAR6
  00029EB3  F79AFF3898        add     #-0C8h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00029EB8  EC61DE            amar    *AR3, XAR5
  00029EBB  EC21FE            amar    *AR1, XAR7
  00029EBE  2346              || mov T0, T2
  00029EC0  A9AD03BE          mov     *AR5(#3BEh), AR1
  00029EC4  5090              sftl    AR1, #1
  00029EC6  C9AD03BE          mov     AR1, *AR5(#3BEh)
  00029ECA  EC00EE            amar    IER0, XAR6  ; XREF OUT: 0x00000000:MMR_IER0
  00029ECD  3D09              || mov #0, AR1
  00029ECF  C9CD00C6          mov     AR1, *AR6(#0C6h)
  00029ED3  C9CD00C7          mov     AR1, *AR6(#0C7h)
  00029ED7  EBCD8500C4        mov     XAR0, dbl(*AR6(#0C4h))
  00029EDC  C5CD00C2          mov     T1, *AR6(#0C2h)
  00029EE0  180C96            and     #0Ch, T2, AR1
  00029EE3  EBCDA500C0        mov     XAR2, dbl(*AR6(#0C0h))
  00029EE8  04195A            bcc     loc_29F45, AR1 != #0  ; XREF OUT: 0x00029F45:loc_29F45
  00029EEB  A7AD0310          mov     *AR5(#310h), T3
  00029EEF  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00029EF2  EDCD9F00C4        mov     dbl(*AR6(#0C4h)), XAR1
  00029EF7  76004848          mov     #48h, T0
  00029EFB  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  00029EFF  EDCD9F00C4        mov     dbl(*AR6(#0C4h)), XAR1
  00029F04  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00029F07  3D04              || mov #0, T0
  00029F09  6C02B0A8          call    sub_2B0A8  ; XREF OUT: 0x0002B0A8:sub_2B0A8
  00029F0D  ECA1AE            amar    *AR5, XAR2
  00029F10  EDCD9F00C0        mov     dbl(*AR6(#0C0h)), XAR1
  00029F15  A4CD00C2          mov     *AR6(#0C2h), T0
  00029F19  EDCDBF00C4        mov     dbl(*AR6(#0C4h)), XAR3
  00029F1E  ECE18E            amar    *AR7, XAR0
  00029F21  B44F02C0          amar    *+AR2(#2C0h)
  00029F25  6C022BEB          call    sub_22BEB  ; XREF OUT: 0x00022BEB:sub_22BEB
  00029F29  2A47              or      T0, T3
  00029F2B  040717            bcc     loc_29F45, T3 == #0  ; XREF OUT: 0x00029F45:loc_29F45
  00029F2E  EC0278            btst    @1, T3, TC1
  00029F31  3C19              mov     #1, AR1
  00029F33  9EF4              xccpart !TC1
  00029F35  96F4              xccpart !TC1
  00029F37  C9CD00C7          mov     AR1, *AR6(#0C7h)
  00029F3B  3C19              mov     #1, AR1
  00029F3D  9EE4              xccpart TC1
  00029F3F  96E4              xccpart TC1
  00029F41  C9CD00C6          mov     AR1, *AR6(#0C6h)
loc_29F45:
  ; XREF IN: 0x00029EE8(Code_Near_Jump), 0x00029F2B(Code_Near_Jump)
  00029F45  ECA1BE            amar    *AR5, XAR3
  00029F48  EC1C68            btst    @0Eh, T2, TC1
  00029F4B  B46F02C0          amar    *+AR3(#2C0h)
  00029F4F  EBCDB500C4        mov     XAR3, dbl(*AR6(#0C4h))
  00029F54  6D640085          bcc     loc_29FDD, TC1  ; XREF OUT: 0x00029FDD:loc_29FDD
  00029F58  EC0668            btst    @3, T2, TC1
  00029F5B  046450            bcc     loc_29FAE, TC1  ; XREF OUT: 0x00029FAE:loc_29FAE
  00029F5E  EC0468            btst    @2, T2, TC1
  00029F61  046433            bcc     loc_29F97, TC1  ; XREF OUT: 0x00029F97:loc_29F97
  00029F64  A9CD00C6          mov     *AR6(#0C6h), AR1
  00029F68  041943            bcc     loc_29FAE, AR1 != #0  ; XREF OUT: 0x00029FAE:loc_29FAE
  00029F6B  A9CD00C7          mov     *AR6(#0C7h), AR1
  00029F6F  041925            bcc     loc_29F97, AR1 != #0  ; XREF OUT: 0x00029F97:loc_29F97
  00029F72  A9E1              mov     *AR7, AR1
  00029F74  3D1A              || mov #1, AR2
  00029F76  1290A0            cmp     AR1 == AR2, TC1
  00029F79  046416            bcc     loc_29F92, TC1  ; XREF OUT: 0x00029F92:loc_29F92
  00029F7C  3C2A              mov     #2, AR2
  00029F7E  1290A0            cmp     AR1 == AR2, TC1
  00029F81  6564              bcc     loc_29F8D, TC1  ; XREF OUT: 0x00029F8D:loc_29F8D
  00029F83  3C3A              mov     #3, AR2
  00029F85  1290A0            cmp     AR1 == AR2, TC1
  00029F88  66F4              bcc     loc_29F97, !TC1  ; XREF OUT: 0x00029F97:loc_29F97
  00029F8A  06006B            b       loc_29FF8  ; XREF OUT: 0x00029FF8:loc_29FF8
loc_29F8D:
  ; XREF IN: 0x00029F81(Code_Near_Jump)
  00029F8D  06006A            b       loc_29FFC  ; XREF OUT: 0x00029FFC:loc_29FFC
  00029F90  3D06              || mov #0, T2
loc_29F92:
  ; XREF IN: 0x00029F79(Code_Near_Jump)
  00029F92  060065            b       loc_29FFC  ; XREF OUT: 0x00029FFC:loc_29FFC
  00029F95  3D26              || mov #2, T2
loc_29F97:
  ; XREF IN: 0x00029F61(Code_Near_Jump), 0x00029F6F(Code_Near_Jump), 0x00029F88(Code_Near_Jump)
  00029F97  A9AD03BE          mov     *AR5(#3BEh), AR1
  00029F9B  180E99            and     #0Eh, AR1, AR1
  00029F9E  3CEA              mov     #0Eh, AR2
  00029FA0  1290A0            cmp     AR1 == AR2, TC1
  00029FA3  64E4              bcc     loc_29FAE, TC1  ; XREF OUT: 0x00029FAE:loc_29FAE
  00029FA5  ECA19E            amar    *AR5, XAR1
  00029FA8  B42F0238          amar    *+AR1(#238h)
  00029FAC  4A07              b       loc_29FB5  ; XREF OUT: 0x00029FB5:loc_29FB5
loc_29FAE:
  ; XREF IN: 0x00029F5B(Code_Near_Jump), 0x00029F68(Code_Near_Jump), 0x00029FA3(Code_Near_Jump)
  00029FAE  ECA19E            amar    *AR5, XAR1
  00029FB1  B42F027C          amar    *+AR1(#27Ch)
loc_29FB5:
  ; XREF IN: 0x00029FAC(Code_Near_Jump)
  00029FB5  ECE18E            amar    *AR7, XAR0
  00029FB8  6C025180          call    sub_25180  ; XREF OUT: 0x00025180:sub_25180
  00029FBC  EDCD8F00C0        mov     dbl(*AR6(#0C0h)), XAR0
  00029FC1  ECE19E            amar    *AR7, XAR1
  00029FC4  6C025180          call    sub_25180  ; XREF OUT: 0x00025180:sub_25180
  00029FC8  F5AD000103BE      or      #1, *AR5(#3BEh)
  00029FCE  EDCD8F00C4        mov     dbl(*AR6(#0C4h)), XAR0
  00029FD3  6C0277B7          call    sub_277B7  ; XREF OUT: 0x000277B7:sub_277B7
  00029FD7  76002048          mov     #20h, T0
  00029FDB  4A2F              b       loc_2A00C  ; XREF OUT: 0x0002A00C:loc_2A00C
loc_29FDD:
  ; XREF IN: 0x00029F54(Code_Near_Jump)
  00029FDD  A4AD03BD          mov     *AR5(#3BDh), T0
  00029FE1  A5AD03BC          mov     *AR5(#3BCh), T1
  00029FE5  ECE18E            amar    *AR7, XAR0
  00029FE8  6C028A00          call    sub_28A00  ; XREF OUT: 0x00028A00:sub_28A00
  00029FEC  EDCD8F00C0        mov     dbl(*AR6(#0C0h)), XAR0
  00029FF1  ECE19E            amar    *AR7, XAR1
  00029FF4  6C025180          call    sub_25180  ; XREF OUT: 0x00025180:sub_25180
loc_29FF8:
  ; XREF IN: 0x00029F8A(Code_Near_Jump)
  00029FF8  76800268          mov     #-7FFEh, T2
loc_29FFC:
  ; XREF IN: 0x00029F8D(Code_Near_Jump), 0x00029F92(Code_Near_Jump)
  00029FFC  E6AD0003BF        mov     #0, *AR5(#3BFh)
  0002A001  EDCD8F00C4        mov     dbl(*AR6(#0C4h)), XAR0
  0002A006  6C0277B7          call    sub_277B7  ; XREF OUT: 0x000277B7:sub_277B7
  0002A00A  2264              mov     T2, T0
loc_2A00C:
  ; XREF IN: 0x00029FDB(Code_Near_Jump)
  0002A00C  F79A00C898        add     #0C8h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0002A011  50E4              popboth XAR6
  0002A013  50F4              popboth XAR7
  0002A015  50D4              popboth XAR5
  0002A017  3A76              pop     T3, T2
  0002A019  4804              ret
