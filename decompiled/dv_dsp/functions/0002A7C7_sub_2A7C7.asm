; ============================================================================
; Function: sub_2A7C7
; Address:  0x0002A7C7 - 0x0002A823 (size=92 bytes, chunks=1)
; Callees (1):
;   -> 0x0002A7B2 (sub_2A7B2) [Code_Near_Call]
; ============================================================================

sub_2A7C7:
  0002A7C7  2257              mov     T1, T3
  0002A7C9  3976              || psh T3, T2
  0002A7CB  EC21AE            amar    *AR1, XAR2
  0002A7CE  76001098          mov     #10h, AR1
  0002A7D2  2370              || mov T3, AC0
  0002A7D4  10053C            sfts    AC0, #-4
  0002A7D7  137490            || cmp T3 < AR1, TC1
  0002A7DA  4EFF              aadd    #-1, SP
  0002A7DC  EC01BE            amar    *AR0, XAR3
  0002A7DF  2306              || mov AC0, T2
  0002A7E1  046419            bcc     loc_2A7FD, TC1  ; XREF OUT: 0x0002A7FD:loc_2A7FD
  0002A7E4  EC61CE            amar    *AR3, XAR4
  0002A7E7  2365              || mov T2, T1
loc_2A7E9:
  ; XREF IN: 0x0002A7FA(Code_Near_Jump)
  0002A7E9  EC418E            amar    *AR2, XAR0
  0002A7EC  76001048          mov     #10h, T0
  0002A7F0  08FFBF            call    sub_2A7B2  ; XREF OUT: 0x0002A7B2:sub_2A7B2
  0002A7F3  4215              sub     #1, T1
  0002A7F5  8C83A41410        mov     T0, *AR4+
  0002A7FA  0415EC            bcc     loc_2A7E9, T1 != #0  ; XREF OUT: 0x0002A7E9:loc_2A7E9
loc_2A7FD:
  ; XREF IN: 0x0002A7E1(Code_Near_Jump)
  0002A7FD  2260              mov     T2, AC0
  0002A7FF  100504            sfts    AC0, #4
  0002A802  2607              sub     AC0, T3
  0002A804  043716            bcc     loc_2A81D, T3 <= #0  ; XREF OUT: 0x0002A81D:loc_2A81D
  0002A807  EC418E            amar    *AR2, XAR0
  0002A80A  2374              || mov T3, T0
  0002A80C  08FFA3            call    sub_2A7B2  ; XREF OUT: 0x0002A7B2:sub_2A7B2
  0002A80F  2264              mov     T2, T0
  0002A811  2340              || mov T0, AC0
  0002A813  76001058          mov     #10h, T1
  0002A817  2675              sub     T3, T1
  0002A819  5C05              sfts    AC0, T1
  0002A81B  C06B              mov     AC0, *AR3(T0)
loc_2A81D:
  ; XREF IN: 0x0002A804(Code_Near_Jump)
  0002A81D  4E01              aadd    #1, SP
  0002A81F  3A76              pop     T3, T2
  0002A821  4804              ret
