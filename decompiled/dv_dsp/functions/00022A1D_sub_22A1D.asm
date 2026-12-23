; ============================================================================
; Function: sub_22A1D
; Address:  0x00022A1D - 0x00022A89 (size=108 bytes, chunks=1)
; Callers (2):
;   <- 0x00022BC8 (sub_22A89) [Code_Near_Call]
;   <- 0x00023146 (sub_22FE6) [Code_Near_Call]
; Callees (3):
;   -> 0x0002AEBF (sub_2AEBF) [Code_Near_Call]
;   -> 0x00026CEB (sub_26CEB) [Code_Near_Call]
;   -> 0x0002ABFB (sub_2ABFB) [Code_Near_Call]
; ============================================================================

sub_22A1D:
  ; XREF IN: 0x00022BC8(Code_Near_Call), 0x00023146(Code_Near_Call)
  00022A1D  3876              psh     T3, T2
  00022A1F  50D5              pshboth XAR5
  00022A21  50E5              pshboth XAR6
  00022A23  50F5              pshboth XAR7
  00022A25  EC01DE            amar    *AR0, XAR5
  00022A28  4EFC              aadd    #-4, SP
  00022A2A  EC61EE            amar    *AR3, XAR6
  00022A2D  EC21FE            amar    *AR1, XAR7
  00022A30  2346              || mov T0, T2
  00022A32  CA04              mov     AR2, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00022A34  2357              || mov T1, T3
  00022A36  041619            bcc     loc_22A52, T2 != #0  ; XREF OUT: 0x00022A52:loc_22A52
  00022A39  ECA19E            amar    *AR5, XAR1
  00022A3C  EC028E            amar    IFR0, XAR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00022A3F  A53100CB9F        mov     *(#word_1973E), T1  ; XREF OUT: 0x0001973E:word_1973E
  00022A44  ECC1AE            amar    *AR6, XAR2
  00022A47  8AB5              mov     *(AR5-T1), T0
  00022A49  941C08            || aadd #8, AR1
  00022A4C  6C02AEBF          call    sub_2AEBF  ; XREF OUT: 0x0002AEBF:sub_2AEBF
  00022A50  4A03              b       loc_22A55  ; XREF OUT: 0x00022A55:loc_22A55
loc_22A52:
  ; XREF IN: 0x00022A36(Code_Near_Jump)
  00022A52  E60200            mov     #0, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
loc_22A55:
  ; XREF IN: 0x00022A50(Code_Near_Jump)
  00022A55  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  00022A58  AB04              mov     ST0_55, AR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  00022A5A  ECE18E            amar    *AR7, XAR0
  00022A5D  ECA19E            amar    *AR5, XAR1
  00022A60  2375              || mov T3, T1
  00022A62  ECC1CE            amar    *AR6, XAR4
  00022A65  2364              || mov T2, T0
  00022A67  6C026CEB          call    sub_26CEB  ; XREF OUT: 0x00026CEB:sub_26CEB
  00022A6B  A902              mov     IFR0, AR1  ; XREF OUT: 0x00000002:MMR_IFR0
  00022A6D  C9ED0009          mov     AR1, *AR7(#9)
  00022A71  ECE18E            amar    *AR7, XAR0
  00022A74  ECA19E            amar    *AR5, XAR1
  00022A77  3D14              || mov #1, T0
  00022A79  6C02ABFB          call    sub_2ABFB  ; XREF OUT: 0x0002ABFB:sub_2ABFB
  00022A7D  4E04              aadd    #4, SP
  00022A7F  50F4              popboth XAR7
  00022A81  50E4              popboth XAR6
  00022A83  50D4              popboth XAR5
  00022A85  3A76              pop     T3, T2
  00022A87  4804              ret
