; ============================================================================
; Function: sub_26FE2
; Address:  0x00026FE2 - 0x000270E2 (size=256 bytes, chunks=1)
; Callers (1):
;   <- 0x00025544 (sub_253D6) [Code_Near_Call]
; Callees (6):
;   -> 0x00026DCF (sub_26DCF) [Code_Near_Call]
;   -> 0x00026EF4 (sub_26EF4) [Code_Near_Call]
;   -> 0x00025D49 (sub_25D49) [Code_Near_Call]
;   -> 0x00028FF2 (sub_28FF2) [Code_Near_Call]
;   -> 0x00025D22 (sub_25D22) [Code_Near_Call]
;   -> 0x00026F69 (sub_26F69) [Code_Near_Call]
; ============================================================================

sub_26FE2:
  ; XREF IN: 0x00025544(Code_Near_Call)
  00026FE2  3876              psh     T3, T2
  00026FE4  50D5              pshboth XAR5
  00026FE6  50F5              pshboth XAR7
  00026FE8  50E5              pshboth XAR6
  00026FEA  F79AFEA498        add     #-15Ch, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00026FEF  904E              mov     XSP, XAR6
  00026FF1  EC21DE            amar    *AR1, XAR5
  00026FF4  76008098          mov     #80h, AR1
  00026FF8  3C86              mov     #8, T2
  00026FFA  2347              || mov T0, T3
  00026FFC  129870            cmp     AR1 >= T3, TC1
  00026FFF  EBCD850100        mov     XAR0, dbl(*AR6(#100h))
  00027004  EBCDA50102        mov     XAR2, dbl(*AR6(#102h))
  00027009  C5CD0159          mov     T1, *AR6(#159h)
  0002700D  6764              bcc     loc_2701D, TC1  ; XREF OUT: 0x0002701D:loc_2701D
loc_2700F:
  ; XREF IN: 0x0002701A(Code_Near_Jump)
  0002700F  3C10              mov     #1, AC0
  00027011  5C09              sfts    AC0, T2
  00027013  2209              mov     AC0, AR1
  00027015  129470            cmp     AR1 < T3, TC1
  00027018  4016              add     #1, T2
  0002701A  0464F2            bcc     loc_2700F, TC1  ; XREF OUT: 0x0002700F:loc_2700F
loc_2701D:
  ; XREF IN: 0x0002700D(Code_Near_Jump)
  0002701D  ECCD8E0104        amar    *AR6(#104h), XAR0
  00027022  EC319E00CA4F      amar    *(#word_1949E), XAR1  ; XREF OUT: 0x0001949E:word_1949E
  00027028  76005058          mov     #50h, T1
  0002702C  08FDA0            call    sub_26DCF  ; XREF OUT: 0x00026DCF:sub_26DCF
  0002702F  EDCDBF0102        mov     dbl(*AR6(#102h)), XAR3
  00027034  EC00FE            amar    IER0, XAR7  ; XREF OUT: 0x00000000:MMR_IER0
  00027037  F06D00030000      cmp     *AR3(#0) == #3, TC1
  0002703D  04645E            bcc     loc_2709E, TC1  ; XREF OUT: 0x0002709E:loc_2709E
  00027040  3C10              mov     #1, AC0
  00027042  ECCDBE0104        amar    *AR6(#104h), XAR3
  00027047  ECB3AE            amar    *AR5(short(#1)), XAR2
  0002704A  ECE18E            amar    *AR7, XAR0
  0002704D  2374              || mov T3, T0
  0002704F  ECA19E            amar    *AR5, XAR1
  00027052  5D09              || sfts AC0, T2
  00027054  C0CD015A          mov     AC0, *AR6(#15Ah)
  00027058  2205              mov     AC0, T1
  0002705A  08FE97            call    sub_26EF4  ; XREF OUT: 0x00026EF4:sub_26EF4
  0002705D  2265              mov     T2, T1
  0002705F  ECE18E            amar    *AR7, XAR0
  00027062  3D04              || mov #0, T0
  00027064  3C09              mov     #0, AR1
  00027066  6C025D49          call    sub_25D49  ; XREF OUT: 0x00025D49:sub_25D49
  0002706A  C4CD015B          mov     T0, *AR6(#15Bh)
  0002706E  ECCD9E015B        amar    *AR6(#15Bh), XAR1
  00027073  A5CD0159          mov     *AR6(#159h), T1
  00027077  ECE18E            amar    *AR7, XAR0
  0002707A  237B              || mov T3, AR3
  0002707C  EDCDAF0102        mov     dbl(*AR6(#102h)), XAR2
  00027081  A4CD015A          mov     *AR6(#15Ah), T0
  00027085  6C028FF2          call    sub_28FF2  ; XREF OUT: 0x00028FF2:sub_28FF2
  00027089  A4CD015B          mov     *AR6(#15Bh), T0
  0002708D  ECE18E            amar    *AR7, XAR0
  00027090  2365              || mov T2, T1
  00027092  3C09              mov     #0, AR1
  00027094  6C025D22          call    sub_25D22  ; XREF OUT: 0x00025D22:sub_25D22
  00027098  C4CD015B          mov     T0, *AR6(#15Bh)
  0002709C  4A15              b       loc_270B3  ; XREF OUT: 0x000270B3:loc_270B3
loc_2709E:
  ; XREF IN: 0x0002703D(Code_Near_Jump)
  0002709E  ECB38E            amar    *AR5(short(#1)), XAR0
  000270A1  3D04              || mov #0, T0
  000270A3  4C53              rpt     #53h
  000270A5  C403              mov     T0, *AR0+
  000270A7  ECE18E            amar    *AR7, XAR0
  000270AA  4CFF              rpt     #0FFh
  000270AC  C403              mov     T0, *AR0+
  000270AE  E6CD00015B        mov     #0, *AR6(#15Bh)
loc_270B3:
  ; XREF IN: 0x0002709C(Code_Near_Jump)
  000270B3  ECCDCE0104        amar    *AR6(#104h), XAR4
  000270B8  ECADBE00A9        amar    *AR5(#0A9h), XAR3
  000270BD  ECADAE0055        amar    *AR5(#55h), XAR2
  000270C2  A4CD015B          mov     *AR6(#15Bh), T0
  000270C6  EDCD8F0100        mov     dbl(*AR6(#100h)), XAR0
  000270CB  ECE19E            amar    *AR7, XAR1
  000270CE  2375              || mov T3, T1
  000270D0  08FE96            call    sub_26F69  ; XREF OUT: 0x00026F69:sub_26F69
  000270D3  F79A015C98        add     #15Ch, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  000270D8  50E4              popboth XAR6
  000270DA  50F4              popboth XAR7
  000270DC  50D4              popboth XAR5
  000270DE  3A76              pop     T3, T2
  000270E0  4804              ret
