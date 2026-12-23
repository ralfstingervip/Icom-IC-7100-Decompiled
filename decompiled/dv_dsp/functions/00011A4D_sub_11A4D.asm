; ============================================================================
; Function: sub_11A4D
; Address:  0x00011A4D - 0x00011B29 (size=220 bytes, chunks=1)
; Callees (2):
;   -> 0x000119B9 (sub_119B9) [Code_Near_Call]
;   -> 0x00011A12 (sub_11A12) [Code_Near_Call]
; ============================================================================

sub_11A4D:
  00011A4D  5066              psh     T2
  00011A4F  5076              psh     T3
  00011A51  50D5              pshboth XAR5
  00011A53  50E5              pshboth XAR6
  00011A55  50F5              pshboth XAR7
  00011A57  20                nop
  00011A58  20                nop
  00011A59  EC31DE0045AE      amar    *(#word_8B5C), XAR5  ; XREF OUT: 0x00008B5C:word_8B5C
  00011A5F  ECA1FE            amar    *AR5, XAR7
  00011A62  1455F4            aadd    #55h, AR7
  00011A65  3C06              mov     #0, T2
  00011A67  3C0B              mov     #0, AR3
  00011A69  76002758          mov     #27h, T1
  00011A6D  76004188          mov     #41h, AR0
  00011A71  76002F48          mov     #2Fh, T0
  00011A75  3C3A              mov     #3, AR2
  00011A77  76005A78          mov     #5Ah, T3
  00011A7B  760020E8          mov     #20h, AR6
loc_11A7F:
  ; XREF IN: 0x00011AC0(Code_Near_Jump)
  00011A7F  760030C8          mov     #30h, AR4
  00011A83  A9E1              mov     *AR7, AR1
  00011A85  1294C4            cmpu    AR1 < AR4, TC1
  00011A88  21                || nop
  00011A89  046411            bcc     loc_11A9D, TC1  ; XREF OUT: 0x00011A9D:loc_11A9D
  00011A8C  760039C8          mov     #39h, AR4
  00011A90  12C894            cmpu    AR4 >= AR1, TC1
  00011A93  21                || nop
  00011A94  046421            bcc     loc_11AB8, TC1  ; XREF OUT: 0x00011AB8:loc_11AB8
  00011A97  129884            cmpu    AR1 >= AR0, TC1
  00011A9A  21                || nop
  00011A9B  67E4              bcc     loc_11AAC, TC1  ; XREF OUT: 0x00011AAC:loc_11AAC
loc_11A9D:
  ; XREF IN: 0x00011A89(Code_Near_Jump)
  00011A9D  1290E4            cmpu    AR1 == AR6, TC1
  00011AA0  21                || nop
  00011AA1  046414            bcc     loc_11AB8, TC1  ; XREF OUT: 0x00011AB8:loc_11AB8
  00011AA4  129C44            cmpu    AR1 != T0, TC1
  00011AA7  21                || nop
  00011AA8  6464              bcc     loc_11AB2, TC1  ; XREF OUT: 0x00011AB2:loc_11AB2
  00011AAA  4A0C              b       loc_11AB8  ; XREF OUT: 0x00011AB8:loc_11AB8
loc_11AAC:
  ; XREF IN: 0x00011A9B(Code_Near_Jump)
  00011AAC  127894            cmpu    T3 >= AR1, TC1
  00011AAF  21                || nop
  00011AB0  6364              bcc     loc_11AB8, TC1  ; XREF OUT: 0x00011AB8:loc_11AB8
loc_11AB2:
  ; XREF IN: 0x00011AA8(Code_Near_Jump)
  00011AB2  22A6              mov     AR2, T2
  00011AB4  9E8B              xccpart AR3 == #0
  00011AB6  401B              add     #1, AR3
loc_11AB8:
  ; XREF IN: 0x00011A94(Code_Near_Jump), 0x00011AA1(Code_Near_Jump), 0x00011AAA(Code_Near_Jump), 0x00011AB0(Code_Near_Jump)
  00011AB8  401A              add     #1, AR2
  00011ABA  12A450            cmp     AR2 < T1, TC1
  00011ABD  21                || nop
  00011ABE  B4E3              amar    *AR7+
  00011AC0  0464BC            bcc     loc_11A7F, TC1  ; XREF OUT: 0x00011A7F:loc_11A7F
  00011AC3  3C19              mov     #1, AR1
  00011AC5  12BC90            cmp     AR3 != AR1, TC1
  00011AC8  21                || nop
  00011AC9  046442            bcc     loc_11B0E, TC1  ; XREF OUT: 0x00011B0E:loc_11B0E
  00011ACC  2260              mov     T2, AC0
  00011ACE  7B005210          add     #52h, AC0, AC1
  00011AD2  90D0              mov     XAR5, AC0
  00011AD4  2410              add     AC1, AC0
  00011AD6  900B              mov     AC0, XAR3
  00011AD8  A761              mov     *AR3, T3
  00011ADA  2264              mov     T2, T0
  00011ADC  08FEDA            call    sub_119B9  ; XREF OUT: 0x000119B9:sub_119B9
  00011ADF  040410            bcc     loc_11AF2, T0 == #0  ; XREF OUT: 0x00011AF2:loc_11AF2
  00011AE2  2264              mov     T2, T0
  00011AE4  08FF2B            call    sub_11A12  ; XREF OUT: 0x00011A12:sub_11A12
  00011AE7  6484              bcc     loc_11AF2, T0 == #0  ; XREF OUT: 0x00011AF2:loc_11AF2
  00011AE9  3C19              mov     #1, AR1
  00011AEB  124090            cmp     T0 == AR1, TC1
  00011AEE  21                || nop
  00011AEF  04641E            bcc     loc_11B10, TC1  ; XREF OUT: 0x00011B10:loc_11B10
loc_11AF2:
  ; XREF IN: 0x00011ADF(Code_Near_Jump), 0x00011AE7(Code_Near_Jump)
  00011AF2  ECA1BE            amar    *AR5, XAR3
  00011AF5  1429D4            aadd    #29h, AR5
  00011AF8  1452B4            aadd    #52h, AR3
  00011AFB  4C28              rpt     #28h
  00011AFD  806694            mov     *AR3+, *AR5+
  00011B00  E63164004727      mov     #64h, *(#word_8E4E)  ; XREF OUT: 0x00008E4E:word_8E4E
  00011B06  E63101004742      mov     #1, *(#word_8E84)  ; XREF OUT: 0x00008E84:word_8E84
  00011B0C  4A0A              b       loc_11B18  ; XREF OUT: 0x00011B18:loc_11B18
loc_11B0E:
  ; XREF IN: 0x00011AC9(Code_Near_Jump)
  00011B0E  3C07              mov     #0, T3
loc_11B10:
  ; XREF IN: 0x00011AEF(Code_Near_Jump)
  00011B10  C7E1              mov     T3, *AR7
  00011B12  E63168004727      mov     #68h, *(#word_8E4E)  ; XREF OUT: 0x00008E4E:word_8E4E
loc_11B18:
  ; XREF IN: 0x00011B0C(Code_Near_Jump)
  00011B18  A431004727        mov     *(#word_8E4E), T0  ; XREF OUT: 0x00008E4E:word_8E4E
  00011B1D  50F4              popboth XAR7
  00011B1F  50E4              popboth XAR6
  00011B21  50D4              popboth XAR5
  00011B23  5072              pop     T3
  00011B25  5062              pop     T2
  00011B27  4804              ret
