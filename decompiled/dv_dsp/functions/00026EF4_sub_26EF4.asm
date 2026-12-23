; ============================================================================
; Function: sub_26EF4
; Address:  0x00026EF4 - 0x00026F69 (size=117 bytes, chunks=1)
; Callers (1):
;   <- 0x0002705A (sub_26FE2) [Code_Near_Call]
; Callees (1):
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
; ============================================================================

sub_26EF4:
  ; XREF IN: 0x0002705A(Code_Near_Call)
  00026EF4  3876              psh     T3, T2
  00026EF6  50D5              pshboth XAR5
  00026EF8  043416            bcc     loc_26F11, T0 <= #0  ; XREF OUT: 0x00026F11:loc_26F11
  00026EFB  7C000164          sub     #1, T0, T2
  00026EFF  526E              mov     T2, BRC0
  00026F01  EC41CE            amar    *AR2, XAR4
  00026F04  EC61DE            amar    *AR3, XAR5
  00026F07  4A84              rptblocal loc_26F0F  ; XREF OUT: 0x00026F0F:loc_26F0F
  00026F09  4763              || bset FRCT
  00026F0B  86869000          mpym    *AR4+, *AR5+, AC0
loc_26F0F:
  ; XREF IN: 0x00026F07(Data_Informational)
  00026F0F  BC03              mov     hi(AC0), *AR0+
loc_26F11:
  ; XREF IN: 0x00026EF8(Code_Near_Jump)
  00026F11  76005368          mov     #53h, T2
  00026F15  2646              sub     T0, T2
  00026F17  67A6              bcc     loc_26F28, T2 < #0  ; XREF OUT: 0x00026F28:loc_26F28
  00026F19  526C              mov     T2, CSR
  00026F1B  EC41CE            amar    *AR2, XAR4
  00026F1E  EC81DE            amar    *AR4, XAR5
  00026F21  B4A7              amar    *(AR5+T0)
  00026F23  4900              || rpt CSR
  00026F25  80A614            mov     *AR5+, *AR4+
loc_26F28:
  ; XREF IN: 0x00026F17(Code_Near_Jump)
  00026F28  A021              mov     *AR1, AC0
  00026F2A  7C000174          sub     #1, T0, T3
  00026F2E  043414            bcc     loc_26F45, T0 <= #0  ; XREF OUT: 0x00026F45:loc_26F45
  00026F31  527E              mov     T3, BRC0
  00026F33  4662              bclr    FRCT
  00026F35  76361918          mov     #3619h, AC1
  00026F39  4A84              rptblocal loc_26F41  ; XREF OUT: 0x00026F41:loc_26F41
  00026F3B  2306              || mov AC0, T2
  00026F3D  7900AD4A          mack    T2, #0ADh, AC1, AC0
loc_26F41:
  ; XREF IN: 0x00026F39(Data_Informational)
  00026F41  C083              mov     AC0, *AR4+
  00026F43  2306              || mov AC0, T2
loc_26F45:
  ; XREF IN: 0x00026F2E(Code_Near_Jump)
  00026F45  C021              mov     AC0, *AR1
  00026F47  6734              bcc     loc_26F57, T0 <= #0  ; XREF OUT: 0x00026F57:loc_26F57
  00026F49  527E              mov     T3, BRC0
  00026F4B  B467              amar    *(AR3+T0)
  00026F4D  4A84              rptblocal loc_26F55  ; XREF OUT: 0x00026F55:loc_26F55
  00026F4F  4763              || bset FRCT
  00026F51  8645A000          mpym    *AR2+, *AR3-, AC0
loc_26F55:
  ; XREF IN: 0x00026F4D(Data_Informational)
  00026F55  BC03              mov     hi(AC0), *AR0+
loc_26F57:
  ; XREF IN: 0x00026F47(Code_Near_Jump)
  00026F57  5040              sftl    T0, #1
  00026F59  4662              bclr    FRCT
  00026F5B  3C04              mov     #0, T0
  00026F5D  2745              || sub T0, T1
  00026F5F  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00026F63  50D4              popboth XAR5
  00026F65  3A76              pop     T3, T2
  00026F67  4804              ret
