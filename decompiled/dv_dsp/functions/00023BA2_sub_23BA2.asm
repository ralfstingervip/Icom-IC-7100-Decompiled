; ============================================================================
; Function: sub_23BA2
; Address:  0x00023BA2 - 0x00023CEF (size=333 bytes, chunks=1)
; Callers (1):
;   <- 0x00023F32 (sub_23EEB) [Code_Near_Call]
; Callees (5):
;   -> 0x00027D85 (sub_27D85) [Code_Near_Call]
;   -> 0x000223F0 (sub_223F0) [Code_Near_Call]
;   -> 0x00020B31 (sub_20B31) [Code_Near_Call]
;   -> 0x00024804 (sub_24804) [Code_Near_Call]
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
; ============================================================================

sub_23BA2:
  ; XREF IN: 0x00023F32(Code_Near_Call)
  00023BA2  3876              psh     T3, T2
  00023BA4  50D5              pshboth XAR5
  00023BA6  50F5              pshboth XAR7
  00023BA8  50E5              pshboth XAR6
  00023BAA  F79AFD9C98        add     #-264h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00023BAF  76017F48          mov     #17Fh, T0
  00023BB3  2347              || mov T0, T3
  00023BB5  EC00EE            amar    IER0, XAR6  ; XREF OUT: 0x00000000:MMR_IER0
  00023BB8  EC81DE            amar    *AR4, XAR5
  00023BBB  EBCDA5025A        mov     XAR2, dbl(*AR6(#25Ah))
  00023BC0  EBCDB50258        mov     XAR3, dbl(*AR6(#258h))
  00023BC5  EDCDAF026A        mov     dbl(*AR6(#26Ah)), XAR2
  00023BCA  EBCD95025C        mov     XAR1, dbl(*AR6(#25Ch))
  00023BCF  EDCDBF026C        mov     dbl(*AR6(#26Ch)), XAR3
  00023BD4  EC0CCE            amar    ST0, XAR4  ; XREF OUT: 0x0000000C:dword_C
  00023BD7  EBCD85025E        mov     XAR0, dbl(*AR6(#25Eh))
  00023BDC  EBCDA50260        mov     XAR2, dbl(*AR6(#260h))
  00023BE1  EDCDFF026E        mov     dbl(*AR6(#26Eh)), XAR7
  00023BE6  EB00B5            mov     XAR3, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00023BE9  EC0E9E            amar    ST1, XAR1  ; XREF OUT: 0x0000000E
  00023BEC  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00023BEF  ECA18E            amar    *AR5, XAR0
  00023BF2  EDCDBF0258        mov     dbl(*AR6(#258h)), XAR3
  00023BF7  B44F00B7          amar    *+AR2(#0B7h)
  00023BFB  6C027D85          call    sub_27D85  ; XREF OUT: 0x00027D85:sub_27D85
  00023BFF  2246              mov     T0, T2
  00023C01  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00023C04  2360              || mov T2, AC0
  00023C06  ECA19E            amar    *AR5, XAR1
  00023C09  4550              || sfts AC0, #1
  00023C0B  EDCD8F0260        mov     dbl(*AR6(#260h)), XAR0
  00023C10  A5AD0316          mov     *AR5(#316h), T1
  00023C14  B44F00B7          amar    *+AR2(#0B7h)
  00023C18  B42F036E          amar    *+AR1(#36Eh)
  00023C1C  2204              mov     AC0, T0
  00023C1E  B40F0370          amar    *+AR0(#370h)
  00023C22  6C0223F0          call    sub_223F0  ; XREF OUT: 0x000223F0:sub_223F0
  00023C26  A9AD0316          mov     *AR5(#316h), AR1
  00023C2A  5090              sftl    AR1, #1
  00023C2C  7B000749          add     #7, AR1, T0
  00023C30  A50C              mov     ST0, T1  ; XREF OUT: 0x0000000C:dword_C
  00023C32  EDCD9F0258        mov     dbl(*AR6(#258h)), XAR1
  00023C37  ECE18E            amar    *AR7, XAR0
  00023C3A  6C020B31          call    sub_20B31  ; XREF OUT: 0x00020B31:sub_20B31
  00023C3E  043732            bcc     loc_23C73, T3 <= #0  ; XREF OUT: 0x00023C73:loc_23C73
  00023C41  ECA1BE            amar    *AR5, XAR3
  00023C44  B46F0310          amar    *+AR3(#310h)
  00023C48  EB00B5            mov     XAR3, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  00023C4B  EDCD8F025E        mov     dbl(*AR6(#25Eh)), XAR0
  00023C50  EDCD9F025C        mov     dbl(*AR6(#25Ch)), XAR1
  00023C55  ECA1BE            amar    *AR5, XAR3
  00023C58  B46F0317          amar    *+AR3(#317h)
  00023C5C  EB04B5            mov     XAR3, dbl(ST0_55)  ; XREF OUT: 0x00000004:MMR_ST0_55
  00023C5F  EDCDAF025A        mov     dbl(*AR6(#25Ah)), XAR2
  00023C64  EC0ECE            amar    ST1, XAR4  ; XREF OUT: 0x0000000E
  00023C67  EB08F5            mov     XAR7, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00023C6A  ECA1BE            amar    *AR5, XAR3
  00023C6D  2364              || mov T2, T0
  00023C6F  6C024804          call    sub_24804  ; XREF OUT: 0x00024804:sub_24804
loc_23C73:
  ; XREF IN: 0x00023C3E(Code_Near_Jump)
  00023C73  ECA1BE            amar    *AR5, XAR3
  00023C76  ECA1FE            amar    *AR5, XAR7
  00023C79  76003198          mov     #31h, AR1
  00023C7D  1460F2            asub    T2, AR7
  00023C80  1560B8            || aadd T2, AR3
  00023C83  EBCDB5025E        mov     XAR3, dbl(*AR6(#25Eh))
  00023C88  76001078          mov     #10h, T3
  00023C8C  2769              || sub T2, AR1
  00023C8E  C9CD0262          mov     AR1, *AR6(#262h)
  00023C92  1431F4            aadd    #31h, AR7
  00023C95  EC0EBE            amar    ST1, XAR3  ; XREF OUT: 0x0000000E
  00023C98  EBCDB5025C        mov     XAR3, dbl(*AR6(#25Ch))
loc_23C9D:
  ; XREF IN: 0x00023CDD(Code_Near_Jump)
  00023C9D  EDCD9F025E        mov     dbl(*AR6(#25Eh)), XAR1
  00023CA2  A4CD0262          mov     *AR6(#262h), T0
  00023CA6  ECA18E            amar    *AR5, XAR0
  00023CA9  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  00023CAD  EDCD9F025C        mov     dbl(*AR6(#25Ch)), XAR1
  00023CB2  ECE18E            amar    *AR7, XAR0
  00023CB5  2364              || mov T2, T0
  00023CB7  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  00023CBB  EDCDBF025E        mov     dbl(*AR6(#25Eh)), XAR3
  00023CC0  1431B4            aadd    #31h, AR3
  00023CC3  EBCDB5025E        mov     XAR3, dbl(*AR6(#25Eh))
  00023CC8  EDCDBF025C        mov     dbl(*AR6(#25Ch)), XAR3
  00023CCD  1431D4            aadd    #31h, AR5
  00023CD0  1431F4            aadd    #31h, AR7
  00023CD3  140BB4            aadd    #0Bh, AR3
  00023CD6  4317              || sub #1, T3
  00023CD8  EBCDB5025C        mov     XAR3, dbl(*AR6(#25Ch))
  00023CDD  0417BD            bcc     loc_23C9D, T3 != #0  ; XREF OUT: 0x00023C9D:loc_23C9D
  00023CE0  F79A026498        add     #264h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00023CE5  50E4              popboth XAR6
  00023CE7  50F4              popboth XAR7
  00023CE9  50D4              popboth XAR5
  00023CEB  3A76              pop     T3, T2
  00023CED  4804              ret
