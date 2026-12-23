; ============================================================================
; Function: sub_2AC80
; Address:  0x0002AC80 - 0x0002ACCC (size=76 bytes, chunks=1)
; Callers (1):
;   <- 0x00022E94 (sub_22BEB) [Code_Near_Call]
; Callees (1):
;   -> 0x0002772B (sub_2772B) [Code_Near_Call]
; ============================================================================

sub_2AC80:
  ; XREF IN: 0x00022E94(Code_Near_Call)
  0002AC80  3876              psh     T3, T2
  0002AC82  50D5              pshboth XAR5
  0002AC84  50F5              pshboth XAR7
  0002AC86  EC01DE            amar    *AR0, XAR5
  0002AC89  4E8F              aadd    #-71h, SP
  0002AC8B  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  0002AC8E  2347              || mov T0, T3
  0002AC90  EC41FE            amar    *AR2, XAR7
  0002AC93  23B6              || mov AR3, T2
  0002AC95  6C02772B          call    sub_2772B  ; XREF OUT: 0x0002772B:sub_2772B
  0002AC99  EC708E            amar    TRN1, XAR0  ; XREF OUT: 0x00000070:MMR_TRN1
  0002AC9C  2365              || mov T2, T1
  0002AC9E  ECE19E            amar    *AR7, XAR1
  0002ACA1  2374              || mov T3, T0
  0002ACA3  6C02772B          call    sub_2772B  ; XREF OUT: 0x0002772B:sub_2772B
  0002ACA7  043718            bcc     loc_2ACC2, T3 <= #0  ; XREF OUT: 0x0002ACC2:loc_2ACC2
  0002ACAA  7C000197          sub     #1, T3, AR1
  0002ACAE  529E              mov     AR1, BRC0
  0002ACB0  EC00AE            amar    IER0, XAR2  ; XREF OUT: 0x00000000:MMR_IER0
  0002ACB3  EC70BE            amar    TRN1, XAR3  ; XREF OUT: 0x00000070:MMR_TRN1
  0002ACB6  4B88              || rptblocal loc_2ACC0  ; XREF OUT: 0x0002ACC0:loc_2ACC0
  0002ACB8  A043              mov     *AR2+, AC0
  0002ACBA  D66300            add     *AR3+, AC0
  0002ACBD  10050F            sfts    AC0, #15
loc_2ACC0:
  ; XREF IN: 0x0002ACB6(Data_Informational)
  0002ACC0  BCA3              mov     hi(AC0), *AR5+
loc_2ACC2:
  ; XREF IN: 0x0002ACA7(Code_Near_Jump)
  0002ACC2  4E71              aadd    #71h, SP
  0002ACC4  50F4              popboth XAR7
  0002ACC6  50D4              popboth XAR5
  0002ACC8  3A76              pop     T3, T2
  0002ACCA  4804              ret
