; ============================================================================
; Function: sub_2ABFB
; Address:  0x0002ABFB - 0x0002AC80 (size=133 bytes, chunks=1)
; Callers (2):
;   <- 0x00022A79 (sub_22A1D) [Code_Near_Call]
;   <- 0x00022ED0 (sub_22BEB) [Code_Near_Call]
; Callees (1):
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
; ============================================================================

sub_2ABFB:
  ; XREF IN: 0x00022A79(Code_Near_Call), 0x00022ED0(Code_Near_Call)
  0002ABFB  50D5              pshboth XAR5
  0002ABFD  50F5              pshboth XAR7
  0002ABFF  EC21DE            amar    *AR1, XAR5
  0002AC02  4EFF              aadd    #-1, SP
  0002AC04  EC01FE            amar    *AR0, XAR7
  0002AC07  80A384            mov     *AR5, *AR7
  0002AC0A  A9A1              mov     *AR5, AR1
  0002AC0C  4219              sub     #1, AR1
  0002AC0E  6719              bcc     loc_2AC1E, AR1 != #0  ; XREF OUT: 0x0002AC1E:loc_2AC1E
  0002AC10  EDB908            mov     dbl(*AR5(short(#4))), AC0
  0002AC13  EBFD08            mov     AC0, dbl(*AR7(short(#6)))
  0002AC16  AABF              mov     *AR5(short(#7)), AR2
  0002AC18  CAED0043          mov     AR2, *AR7(#43h)
  0002AC1C  4A0A              b       loc_2AC28  ; XREF OUT: 0x0002AC28:loc_2AC28
loc_2AC1E:
  ; XREF IN: 0x0002AC0E(Code_Near_Jump)
  0002AC1E  3C00              mov     #0, AC0
  0002AC20  E6ED000043        mov     #0, *AR7(#43h)
  0002AC25  EBFD08            mov     AC0, dbl(*AR7(short(#6)))
loc_2AC28:
  ; XREF IN: 0x0002AC1C(Code_Near_Jump)
  0002AC28  6189              bcc     loc_2AC2D, AR1 == #0  ; XREF OUT: 0x0002AC2D:loc_2AC2D
  0002AC2A  040446            bcc     loc_2AC73, T0 == #0  ; XREF OUT: 0x0002AC73:loc_2AC73
loc_2AC2D:
  ; XREF IN: 0x0002AC28(Code_Near_Jump)
  0002AC2D  A9B5              mov     *AR5(short(#2)), AR1
  0002AC2F  C9F3              mov     AR1, *AR7(short(#1))
  0002AC31  A9BD              mov     *AR5(short(#6)), AR1
  0002AC33  C9ED0008          mov     AR1, *AR7(#8)
  0002AC37  140A84            aadd    #0Ah, AR0
  0002AC3A  76003848          mov     #38h, T0
  0002AC3E  ECA19E            amar    *AR5, XAR1
  0002AC41  140894            aadd    #8, AR1
  0002AC44  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  0002AC48  76003898          mov     #38h, AR1
  0002AC4C  AAB5              mov     *AR5(short(#2)), AR2
  0002AC4E  12A890            cmp     AR2 >= AR1, TC1
  0002AC51  04641F            bcc     loc_2AC73, TC1  ; XREF OUT: 0x0002AC73:loc_2AC73
  0002AC54  76003798          mov     #37h, AR1
  0002AC58  26A9              sub     AR2, AR1
  0002AC5A  529E              mov     AR1, BRC0
  0002AC5C  ECE1BE            amar    *AR7, XAR3
  0002AC5F  14A0B0            aadd    AR2, AR3
  0002AC62  140AB4            aadd    #0Ah, AR3
  0002AC65  4B8A              || rptblocal loc_2AC71  ; XREF OUT: 0x0002AC71:loc_2AC71
  0002AC67  A1B5              mov     *AR5(short(#2)), AC1
  0002AC69  90D0              mov     XAR5, AC0
  0002AC6B  2410              add     AC1, AC0
  0002AC6D  900A              mov     AC0, XAR2
  0002AC6F  A95F              mov     *AR2(short(#7)), AR1
loc_2AC71:
  ; XREF IN: 0x0002AC65(Data_Informational)
  0002AC71  C963              mov     AR1, *AR3+
loc_2AC73:
  ; XREF IN: 0x0002AC2A(Code_Near_Jump), 0x0002AC51(Code_Near_Jump)
  0002AC73  E6ED000046        mov     #0, *AR7(#46h)
  0002AC78  4E01              aadd    #1, SP
  0002AC7A  50F4              popboth XAR7
  0002AC7C  50D4              popboth XAR5
  0002AC7E  4804              ret
