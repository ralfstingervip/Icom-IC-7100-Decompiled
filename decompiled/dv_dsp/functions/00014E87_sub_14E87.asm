; ============================================================================
; Function: sub_14E87
; Address:  0x00014E87 - 0x00014EE6 (size=95 bytes, chunks=1)
; Callers (1):
;   <- 0x00014956 (sub_1486F) [Code_Near_Call]
; Callees (1):
;   -> 0x0000A654 (sub_A654) [Code_Near_Call]
; ============================================================================

sub_14E87:
  ; XREF IN: 0x00014956(Code_Near_Call)
  00014E87  4EF5              aadd    #-0Bh, SP
  00014E89  EC01AE            amar    *AR0, XAR2
  00014E8C  904B              mov     XSP, XAR3
  00014E8E  4C09              rpt     #9
  00014E90  E66300            mov     #0, *AR3+
  00014E93  041411            bcc     loc_14EA7, T0 != #0  ; XREF OUT: 0x00014EA7:loc_14EA7
  00014E96  A931004972        mov     *(#word_92E4), AR1  ; XREF OUT: 0x000092E4:word_92E4
  00014E9B  349B              neg     AR1, AR3
  00014E9D  A931004979        mov     *(#word_92F2), AR1  ; XREF OUT: 0x000092F2:word_92F2
  00014EA2  040921            bcc     loc_14EC6, AR1 == #0  ; XREF OUT: 0x00014EC6:loc_14EC6
  00014EA5  4A21              b       loc_14EC8  ; XREF OUT: 0x00014EC8:loc_14EC8
loc_14EA7:
  ; XREF IN: 0x00014E93(Code_Near_Jump)
  00014EA7  3C19              mov     #1, AR1
  00014EA9  124094            cmpu    T0 == AR1, TC1
  00014EAC  21                || nop
  00014EAD  65E4              bcc     loc_14EBA, TC1  ; XREF OUT: 0x00014EBA:loc_14EBA
  00014EAF  3C0B              mov     #0, AR3
  00014EB1  A931004979        mov     *(#word_92F2), AR1  ; XREF OUT: 0x000092F2:word_92F2
  00014EB6  6709              bcc     loc_14EC6, AR1 == #0  ; XREF OUT: 0x00014EC6:loc_14EC6
  00014EB8  4A0E              b       loc_14EC8  ; XREF OUT: 0x00014EC8:loc_14EC8
loc_14EBA:
  ; XREF IN: 0x00014EAD(Code_Near_Jump)
  00014EBA  AB31004972        mov     *(#word_92E4), AR3  ; XREF OUT: 0x000092E4:word_92E4
  00014EBF  A931004979        mov     *(#word_92F2), AR1  ; XREF OUT: 0x000092F2:word_92F2
  00014EC4  6119              bcc     loc_14EC8, AR1 != #0  ; XREF OUT: 0x00014EC8:loc_14EC8
loc_14EC6:
  ; XREF IN: 0x00014EA2(Code_Near_Jump), 0x00014EB6(Code_Near_Jump)
  00014EC6  34BB              neg     AR3
loc_14EC8:
  ; XREF IN: 0x00014EA5(Code_Near_Jump), 0x00014EB8(Code_Near_Jump), 0x00014EC4(Code_Near_Jump)
  00014EC8  CB12              mov     AR3, AC0H  ; XREF OUT: 0x00000012:MMR_AC0H
  00014ECA  9048              mov     XSP, XAR0
  00014ECC  EC319E005204      amar    *(#word_A408), XAR1  ; XREF OUT: 0x0000A408:word_A408
  00014ED2  76002058          mov     #20h, T1
  00014ED6  3CA4              mov     #0Ah, T0
  00014ED8  EC31BE0047E1      amar    *(#word_8FC2), XAR3  ; XREF OUT: 0x00008FC2:word_8FC2
  00014EDE  6C00A654          call    sub_A654  ; XREF OUT: 0x0000A654:sub_A654
  00014EE2  4E0B              aadd    #0Bh, SP
  00014EE4  4804              ret
