; ============================================================================
; Function: sub_E479
; Address:  0x0000E479 - 0x0000E4DE (size=101 bytes, chunks=1)
; Callers (1):
;   <- 0x0000E4E6 (sub_E4DE) [Code_Near_Call]
; Callees (1):
;   -> 0x0000E406 (sub_E406) [Code_Near_Call]
; ============================================================================

sub_E479:
  ; XREF IN: 0x0000E4E6(Code_Near_Call)
  0000E479  5066              psh     T2
  0000E47B  5076              psh     T3
  0000E47D  50D5              pshboth XAR5
  0000E47F  50E5              pshboth XAR6
  0000E481  4EF9              aadd    #-7, SP
  0000E483  F0310002002C9D    cmp     *(#word_593A) == #2, TC1  ; XREF OUT: 0x0000593A:word_593A
  0000E48A  047441            bcc     loc_E4CE, !TC1  ; XREF OUT: 0x0000E4CE:loc_E4CE
  0000E48D  EC31DE007986      amar    *(#word_F30C), XAR5  ; XREF OUT: 0x0000F30C:word_F30C
  0000E493  3C0E              mov     #0, AR6
  0000E495  3C37              mov     #3, T3
  0000E497  3C86              mov     #8, T2
loc_E499:
  ; XREF IN: 0x0000E4C9(Code_Near_Jump)
  0000E499  180E96            and     #0Eh, T2, AR1
  0000E49C  040926            bcc     loc_E4C5, AR1 == #0  ; XREF OUT: 0x0000E4C5:loc_E4C5
  0000E49F  7DFFFF07          and     #0FFFFh, T3, AC0
  0000E4A3  904B              mov     XSP, XAR3
  0000E4A5  114502            || sfts AC0, #2, AC1
  0000E4A8  90D0              mov     XAR5, AC0
  0000E4AA  2410              add     AC1, AC0
  0000E4AC  900A              mov     AC0, XAR2
  0000E4AE  4C01              rpt     #1
  0000E4B0  804590            mov     dbl(*AR2+), dbl(*AR3+)
  0000E4B3  E60864            mov     #64h, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  0000E4B6  9048              mov     XSP, XAR0
  0000E4B8  08FF4B            call    sub_E406  ; XREF OUT: 0x0000E406:sub_E406
  0000E4BB  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  0000E4BD  3C1E              mov     #1, AR6
  0000E4BF  9E89              xccpart AR1 == #0
  0000E4C1  3C06              mov     #0, T2
  0000E4C3  9E89              xccpart AR1 == #0
loc_E4C5:
  ; XREF IN: 0x0000E49C(Code_Near_Jump)
  0000E4C5  5061              sftl    T2, #-1
  0000E4C7  4217              sub     #1, T3
  0000E4C9  0416CD            bcc     loc_E499, T2 != #0  ; XREF OUT: 0x0000E499:loc_E499
  0000E4CC  4A02              b       loc_E4D0  ; XREF OUT: 0x0000E4D0:loc_E4D0
loc_E4CE:
  ; XREF IN: 0x0000E48A(Code_Near_Jump)
  0000E4CE  3C1E              mov     #1, AR6
loc_E4D0:
  ; XREF IN: 0x0000E4CC(Code_Near_Jump)
  0000E4D0  22E4              mov     AR6, T0
  0000E4D2  4E07              aadd    #7, SP
  0000E4D4  50E4              popboth XAR6
  0000E4D6  50D4              popboth XAR5
  0000E4D8  5072              pop     T3
  0000E4DA  5062              pop     T2
  0000E4DC  4804              ret
