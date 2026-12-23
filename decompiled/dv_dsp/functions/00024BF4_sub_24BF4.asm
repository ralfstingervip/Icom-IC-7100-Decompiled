; ============================================================================
; Function: sub_24BF4
; Address:  0x00024BF4 - 0x00024CE8 (size=244 bytes, chunks=1)
; Callers (1):
;   <- 0x00024D1B (sub_24CE8) [Code_Near_Call]
; Callees (6):
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
;   -> 0x0002A36F (sub_2A36F) [Code_Near_Call]
;   -> 0x00023EEB (sub_23EEB) [Code_Near_Call]
;   -> 0x00023A2B (sub_23A2B) [Code_Near_Call]
;   -> 0x0002AD9C (sub_2AD9C) [Code_Near_Call]
; ============================================================================

sub_24BF4:
  ; XREF IN: 0x00024D1B(Code_Near_Call)
  00024BF4  3876              psh     T3, T2
  00024BF6  50D5              pshboth XAR5
  00024BF8  50F5              pshboth XAR7
  00024BFA  50E5              pshboth XAR6
  00024BFC  F79AFEFC98        add     #-104h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00024C01  EC01DE            amar    *AR0, XAR5
  00024C04  EC00EE            amar    IER0, XAR6  ; XREF OUT: 0x00000000:MMR_IER0
  00024C07  EC21FE            amar    *AR1, XAR7
  00024C0A  2347              || mov T0, T3
  00024C0C  C5CD0102          mov     T1, *AR6(#102h)
  00024C10  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00024C13  3D04              || mov #0, T0
  00024C15  76010258          mov     #102h, T1
  00024C19  23A6              || mov AR2, T2
  00024C1B  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00024C1F  76017F98          mov     #17Fh, AR1
  00024C23  2679              sub     T3, AR1
  00024C25  C9CD0103          mov     AR1, *AR6(#103h)
  00024C29  ECA19E            amar    *AR5, XAR1
  00024C2C  ECA18E            amar    *AR5, XAR0
  00024C2F  147090            aadd    T3, AR1
  00024C32  A4CD0103          mov     *AR6(#103h), T0
  00024C36  B40F0A63          amar    *+AR0(#0A63h)
  00024C3A  B42F0A63          amar    *+AR1(#0A63h)
  00024C3E  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  00024C42  AACD0103          mov     *AR6(#103h), AR2
  00024C46  ECA19E            amar    *AR5, XAR1
  00024C49  14A090            aadd    AR2, AR1
  00024C4C  ECA18E            amar    *AR5, XAR0
  00024C4F  B42F0A63          amar    *+AR1(#0A63h)
  00024C53  ECE1AE            amar    *AR7, XAR2
  00024C56  2374              || mov T3, T0
  00024C58  6C02A36F          call    sub_2A36F  ; XREF OUT: 0x0002A36F:sub_2A36F
  00024C5C  ECA1FE            amar    *AR5, XAR7
  00024C5F  140CF4            aadd    #0Ch, AR7
  00024C62  ECA18E            amar    *AR5, XAR0
  00024C65  ECA1CE            amar    *AR5, XAR4
  00024C68  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00024C6B  ECA1BE            amar    *AR5, XAR3
  00024C6E  2364              || mov T2, T0
  00024C70  ECE1AE            amar    *AR7, XAR2
  00024C73  2375              || mov T3, T1
  00024C75  B40F04A2          amar    *+AR0(#4A2h)
  00024C79  B48F03BC          amar    *+AR4(#3BCh)
  00024C7D  B46F0A63          amar    *+AR3(#0A63h)
  00024C81  6C023EEB          call    sub_23EEB  ; XREF OUT: 0x00023EEB:sub_23EEB
  00024C85  ECA1AE            amar    *AR5, XAR2
  00024C88  ECA19E            amar    *AR5, XAR1
  00024C8B  2347              || mov T0, T3
  00024C8D  ECE18E            amar    *AR7, XAR0
  00024C90  2364              || mov T2, T0
  00024C92  B44F0991          amar    *+AR2(#991h)
  00024C96  B42F0A63          amar    *+AR1(#0A63h)
  00024C9A  6C023A2B          call    sub_23A2B  ; XREF OUT: 0x00023A2B:sub_23A2B
  00024C9E  ECA19E            amar    *AR5, XAR1
  00024CA1  ECA18E            amar    *AR5, XAR0
  00024CA4  A4AD0312          mov     *AR5(#312h), T0
  00024CA8  A5CD0102          mov     *AR6(#102h), T1
  00024CAC  140C94            aadd    #0Ch, AR1
  00024CAF  236A              || mov T2, AR2
  00024CB1  B40F0A56          amar    *+AR0(#0A56h)
  00024CB5  6C02AD9C          call    sub_2AD9C  ; XREF OUT: 0x0002AD9C:sub_2AD9C
  00024CB9  3C19              mov     #1, AR1
  00024CBB  ECA1FE            amar    *AR5, XAR7
  00024CBE  136C90            || cmp T2 != AR1, TC1
  00024CC1  140CF4            aadd    #0Ch, AR7
  00024CC4  046412            bcc     loc_24CD9, TC1  ; XREF OUT: 0x00024CD9:loc_24CD9
  00024CC7  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  00024CCA  ECE18E            amar    *AR7, XAR0
  00024CCD  76010248          mov     #102h, T0
  00024CD1  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  00024CD5  C7AD0312          mov     T3, *AR5(#312h)
loc_24CD9:
  ; XREF IN: 0x00024CC4(Code_Near_Jump)
  00024CD9  F79A010498        add     #104h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00024CDE  50E4              popboth XAR6
  00024CE0  50F4              popboth XAR7
  00024CE2  50D4              popboth XAR5
  00024CE4  3A76              pop     T3, T2
  00024CE6  4804              ret
