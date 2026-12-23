; ============================================================================
; Function: sub_2AF19
; Address:  0x0002AF19 - 0x0002AFD2 (size=185 bytes, chunks=1)
; Callers (1):
;   <- 0x00022FA0 (sub_22F67) [Code_Near_Call]
; Callees (4):
;   -> 0x00027F12 (sub_27F12) [Code_Near_Call]
;   -> 0x00027F89 (sub_27F89) [Code_Near_Call]
;   -> 0x0002814E (sub_2814E) [Code_Near_Call]
;   -> 0x000280CB (sub_280CB) [Code_Near_Call]
; ============================================================================

sub_2AF19:
  ; XREF IN: 0x00022FA0(Code_Near_Call)
  0002AF19  3876              psh     T3, T2
  0002AF1B  50D5              pshboth XAR5
  0002AF1D  50F5              pshboth XAR7
  0002AF1F  50E5              pshboth XAR6
  0002AF21  F79AFEFA98        add     #-106h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0002AF26  EC21DE            amar    *AR1, XAR5
  0002AF29  EC00EE            amar    IER0, XAR6  ; XREF OUT: 0x00000000:MMR_IER0
  0002AF2C  2347              || mov T0, T3
  0002AF2E  EC01FE            amar    *AR0, XAR7
  0002AF31  2356              || mov T1, T2
  0002AF33  A9CD010D          mov     *AR6(#10Dh), AR1
  0002AF37  EBCD080104        mov     AC0, dbl(*AR6(#104h))
  0002AF3C  CACD0102          mov     AR2, *AR6(#102h)
  0002AF40  A4CD010C          mov     *AR6(#10Ch), T0
  0002AF44  04092F            bcc     loc_2AF76, AR1 == #0  ; XREF OUT: 0x0002AF76:loc_2AF76
  0002AF47  F0A10003          cmp     *AR5 == #3, TC1
  0002AF4B  046428            bcc     loc_2AF76, TC1  ; XREF OUT: 0x0002AF76:loc_2AF76
  0002AF4E  2241              mov     T0, AC1
  0002AF50  90B0              mov     XAR3, AC0
  0002AF52  109501            sfts    AC1, #1, AC2
  0002AF55  109308            add     AC1 << #8, AC2
  0002AF58  2420              add     AC2, AC0
  0002AF5A  A18B              mov     *AR4(T0), AC1
  0002AF5C  4114              || add #1, T0
  0002AF5E  9009              mov     AC0, XAR1
  0002AF60  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002AF63  A58B              mov     *AR4(T0), T1
  0002AF65  EC21AE            amar    *AR1, XAR2
  0002AF68  2314              || mov AC1, T0
  0002AF6A  B44F0102          amar    *+AR2(#102h)
  0002AF6E  6C027F12          call    sub_27F12  ; XREF OUT: 0x00027F12:sub_27F12
  0002AF72  4A18              b       loc_2AF8E  ; XREF OUT: 0x0002AF8E:loc_2AF8E
  0002AF74  234A              || mov T0, AR2
loc_2AF76:
  ; XREF IN: 0x0002AF44(Code_Near_Jump), 0x0002AF4B(Code_Near_Jump)
  0002AF76  2241              mov     T0, AC1
  0002AF78  90B0              mov     XAR3, AC0
  0002AF7A  109501            sfts    AC1, #1, AC2
  0002AF7D  109308            add     AC1 << #8, AC2
  0002AF80  2420              add     AC2, AC0
  0002AF82  900B              mov     AC0, XAR3
  0002AF84  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  0002AF87  4D80              || rpt #80h
  0002AF89  806510            mov     dbl(*AR3+), dbl(*AR2+)
  0002AF8C  AA8B              mov     *AR4(T0), AR2
loc_2AF8E:
  ; XREF IN: 0x0002AF72(Code_Near_Jump)
  0002AF8E  ABCD0102          mov     *AR6(#102h), AR3
  0002AF92  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  0002AF95  2365              || mov T2, T1
  0002AF97  ECE18E            amar    *AR7, XAR0
  0002AF9A  2374              || mov T3, T0
  0002AF9C  6C027F89          call    sub_27F89  ; XREF OUT: 0x00027F89:sub_27F89
  0002AFA0  ECE18E            amar    *AR7, XAR0
  0002AFA3  2364              || mov T2, T0
  0002AFA5  6C02814E          call    sub_2814E  ; XREF OUT: 0x0002814E:sub_2814E
  0002AFA9  EDCD080104        mov     dbl(*AR6(#104h)), AC0
  0002AFAE  7D400000          and     #4000h, AC0, AC0
  0002AFB2  6780              bcc     loc_2AFC3, AC0 == #0  ; XREF OUT: 0x0002AFC3:loc_2AFC3
  0002AFB4  ECA19E            amar    *AR5, XAR1
  0002AFB7  ECE18E            amar    *AR7, XAR0
  0002AFBA  144294            aadd    #42h, AR1
  0002AFBD  2374              || mov T3, T0
  0002AFBF  6C0280CB          call    sub_280CB  ; XREF OUT: 0x000280CB:sub_280CB
loc_2AFC3:
  ; XREF IN: 0x0002AFB2(Code_Near_Jump)
  0002AFC3  F79A010698        add     #106h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  0002AFC8  50E4              popboth XAR6
  0002AFCA  50F4              popboth XAR7
  0002AFCC  50D4              popboth XAR5
  0002AFCE  3A76              pop     T3, T2
  0002AFD0  4804              ret
