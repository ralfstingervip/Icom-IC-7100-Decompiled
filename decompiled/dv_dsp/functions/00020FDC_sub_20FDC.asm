; ============================================================================
; Function: sub_20FDC
; Address:  0x00020FDC - 0x0002106A (size=142 bytes, chunks=1)
; Callers (2):
;   <- 0x00021164 (sub_210AF) [Code_Near_Call]
;   <- 0x0002120B (sub_210AF) [Code_Near_Call]
; Callees (2):
;   -> 0x000282AA (sub_282AA) [Code_Near_Call]
;   -> 0x00020F74 (sub_20F74) [Code_Near_Call]
; ============================================================================

sub_20FDC:
  ; XREF IN: 0x00021164(Code_Near_Call), 0x0002120B(Code_Near_Call)
  00020FDC  3876              psh     T3, T2
  00020FDE  50D5              pshboth XAR5
  00020FE0  50E5              pshboth XAR6
  00020FE2  EC21DE            amar    *AR1, XAR5
  00020FE5  51F5              || pshboth XAR7
  00020FE7  4EEA              aadd    #-16h, SP
  00020FE9  A93C              mov     XPC, AR1  ; XREF OUT: 0x0000003C:dword_3C
  00020FEB  238F              || mov AR0, AR7
  00020FED  90D0              mov     XAR5, AC0
  00020FEF  23A7              || mov AR2, T3
  00020FF1  C926              mov     AR1, AR3  ; XREF OUT: 0x00000026:MMR_AR3
  00020FF3  C424              mov     T0, AR2  ; XREF OUT: 0x00000024:MMR_AR2
  00020FF5  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00020FF8  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00020FFB  A93A              mov     PMST, AR1  ; XREF OUT: 0x0000003A
  00020FFD  CC20              mov     AR4, AR0  ; XREF OUT: 0x00000020:MMR_AR0
  00020FFF  23B6              || mov AR3, T2
  00021001  C522              mov     T1, AR1  ; XREF OUT: 0x00000022:MMR_AR1
  00021003  AE38              mov     REA0L, AR6  ; XREF OUT: 0x00000038:dword_38
  00021005  2361              || mov T2, AC1
  00021007  C928              mov     AR1, AR4  ; XREF OUT: 0x00000028:MMR_AR4
  00021009  5110              || sftl AC1, #1
  0002100B  C700              mov     T3, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  0002100D  2510              || add AC1, AC0
  0002100F  9009              mov     AC0, XAR1
  00021011  3D74              || mov #7, T0
  00021013  6C0282AA          call    sub_282AA  ; XREF OUT: 0x000282AA:sub_282AA
  00021017  90D0              mov     XAR5, AC0
  00021019  C702              mov     T3, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  0002101B  23E1              || mov AR6, AC1
  0002101D  EC128E            amar    AC0H, XAR0  ; XREF OUT: 0x00000012:MMR_AC0H
  00021020  5110              || sftl AC1, #1
  00021022  EC02AE            amar    IFR0, XAR2  ; XREF OUT: 0x00000002:MMR_IFR0
  00021025  2510              || add AC1, AC0
  00021027  9009              mov     AC0, XAR1
  00021029  3D74              || mov #7, T0
  0002102B  6C0282AA          call    sub_282AA  ; XREF OUT: 0x000282AA:sub_282AA
  0002102F  AA20              mov     AR0, AR2  ; XREF OUT: 0x00000020:MMR_AR0
  00021031  A524              mov     AR2, T1  ; XREF OUT: 0x00000024:MMR_AR2
  00021033  AC26              mov     AR3, AR4  ; XREF OUT: 0x00000026:MMR_AR3
  00021035  A400              mov     IER0, T0  ; XREF OUT: 0x00000000:MMR_IER0
  00021037  23F9              || mov AR7, AR1
  00021039  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002103C  236B              || mov T2, AR3
  0002103E  08FF33            call    sub_20F74  ; XREF OUT: 0x00020F74:sub_20F74
  00021041  040418            bcc     loc_2105C, T0 == #0  ; XREF OUT: 0x0002105C:loc_2105C
  00021044  A522              mov     AR1, T1  ; XREF OUT: 0x00000022:MMR_AR1
  00021046  AA28              mov     AR4, AR2  ; XREF OUT: 0x00000028:MMR_AR4
  00021048  AC26              mov     AR3, AR4  ; XREF OUT: 0x00000026:MMR_AR3
  0002104A  A402              mov     IFR0, T0  ; XREF OUT: 0x00000002:MMR_IFR0
  0002104C  23EB              || mov AR6, AR3
  0002104E  EC128E            amar    AC0H, XAR0  ; XREF OUT: 0x00000012:MMR_AC0H
  00021051  23F9              || mov AR7, AR1
  00021053  08FF1E            call    sub_20F74  ; XREF OUT: 0x00020F74:sub_20F74
  00021056  6204              bcc     loc_2105C, T0 == #0  ; XREF OUT: 0x0002105C:loc_2105C
  00021058  4A02              b       loc_2105E  ; XREF OUT: 0x0002105E:loc_2105E
  0002105A  3D14              || mov #1, T0
loc_2105C:
  ; XREF IN: 0x00021041(Code_Near_Jump), 0x00021056(Code_Near_Jump)
  0002105C  3C04              mov     #0, T0
loc_2105E:
  ; XREF IN: 0x00021058(Code_Near_Jump)
  0002105E  4E16              aadd    #16h, SP
  00021060  50F4              popboth XAR7
  00021062  50E4              popboth XAR6
  00021064  50D4              popboth XAR5
  00021066  3A76              pop     T3, T2
  00021068  4804              ret
