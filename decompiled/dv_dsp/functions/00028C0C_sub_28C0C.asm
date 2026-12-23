; ============================================================================
; Function: sub_28C0C
; Address:  0x00028C0C - 0x00028C83 (size=119 bytes, chunks=1)
; Callers (1):
;   <- 0x00016CD9 (sub_16CD0) [Code_Near_Call]
; Callees (2):
;   -> 0x00029EAB (sub_29EAB) [Code_Near_Call]
;   -> 0x000253D6 (sub_253D6) [Code_Near_Call]
; ============================================================================

sub_28C0C:
  ; XREF IN: 0x00016CD9(Code_Near_Call)
  00028C0C  3876              psh     T3, T2
  00028C0E  50D5              pshboth XAR5
  00028C10  EC61DE            amar    *AR3, XAR5
  00028C13  EC21BE            amar    *AR1, XAR3
  00028C16  51F5              || pshboth XAR7
  00028C18  76005498          mov     #54h, AR1
  00028C1C  129440            cmp     AR1 < T0, TC1
  00028C1F  4EBB              aadd    #-45h, SP
  00028C21  EC01FE            amar    *AR0, XAR7
  00028C24  66E4              bcc     loc_28C33, TC1  ; XREF OUT: 0x00028C33:loc_28C33
  00028C26  76004C98          mov     #4Ch, AR1
  00028C2A  A04098            mov     mmap(@T0), AC0  ; XREF OUT: 0x00000040:MMR_T0
  00028C2D  2E90              max     AR1, AC0
  00028C2F  4A04              b       loc_28C37  ; XREF OUT: 0x00028C37:loc_28C37
  00028C31  2306              || mov AC0, T2
loc_28C33:
  ; XREF IN: 0x00028C24(Code_Near_Jump)
  00028C33  76005468          mov     #54h, T2
loc_28C37:
  ; XREF IN: 0x00028C2F(Code_Near_Jump)
  00028C37  E6AD5000B8        mov     #50h, *AR5(#0B8h)
  00028C3C  041A21            bcc     loc_28C60, AR2 != #0  ; XREF OUT: 0x00028C60:loc_28C60
  00028C3F  EC618E            amar    *AR3, XAR0
  00028C42  ECA19E            amar    *AR5, XAR1
  00028C45  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00028C48  2354              || mov T1, T0
  00028C4A  ECA1BE            amar    *AR5, XAR3
  00028C4D  2365              || mov T2, T1
  00028C4F  B42F01F4          amar    *+AR1(#1F4h)
  00028C53  6C029EAB          call    sub_29EAB  ; XREF OUT: 0x00029EAB:sub_29EAB
  00028C57  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00028C5A  2347              || mov T0, T3
  00028C5C  4A0B              b       loc_28C6B  ; XREF OUT: 0x00028C6B:loc_28C6B
  00028C5E  3D05              || mov #0, T1
loc_28C60:
  ; XREF IN: 0x00028C3C(Code_Near_Jump)
  00028C60  3C07              mov     #0, T3
  00028C62  ECA18E            amar    *AR5, XAR0
  00028C65  3D15              || mov #1, T1
  00028C67  B40F01F4          amar    *+AR0(#1F4h)
loc_28C6B:
  ; XREF IN: 0x00028C5C(Code_Near_Jump)
  00028C6B  ECE19E            amar    *AR7, XAR1
  00028C6E  ECA1AE            amar    *AR5, XAR2
  00028C71  2364              || mov T2, T0
  00028C73  6C0253D6          call    sub_253D6  ; XREF OUT: 0x000253D6:sub_253D6
  00028C77  4E45              aadd    #45h, SP
  00028C79  50F4              popboth XAR7
  00028C7B  2274              mov     T3, T0
  00028C7D  50D4              popboth XAR5
  00028C7F  3A76              pop     T3, T2
  00028C81  4804              ret
