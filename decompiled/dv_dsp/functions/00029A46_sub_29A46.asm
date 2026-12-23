; ============================================================================
; Function: sub_29A46
; Address:  0x00029A46 - 0x00029BCB (size=389 bytes, chunks=1)
; Callers (1):
;   <- 0x00022BDB (sub_22A89) [Code_Near_Call]
; Callees (3):
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
;   -> 0x00024538 (sub_24538) [Code_Near_Call]
;   -> 0x0002B60B (sub_2B60B) [Code_Near_Call]
; ============================================================================

sub_29A46:
  ; XREF IN: 0x00022BDB(Code_Near_Call)
  00029A46  3876              psh     T3, T2
  00029A48  50D5              pshboth XAR5
  00029A4A  2247              mov     T0, T3
  00029A4C  76B00048          mov     #-5000h, T0
  00029A50  51E5              || pshboth XAR6
  00029A52  EC01DE            amar    *AR0, XAR5
  00029A55  51F5              || pshboth XAR7
  00029A57  76003858          mov     #38h, T1
  00029A5B  235E              || mov T1, AR6
  00029A5D  E6A103            mov     #3, *AR5
  00029A60  8CB3871408        mov     T3, *AR5(short(#1))
  00029A65  EC21FE            amar    *AR1, XAR7
  00029A68  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00029A6C  76008098          mov     #80h, AR1
  00029A70  127490            cmp     T3 < AR1, TC1
  00029A73  6564              bcc     loc_29A7F, TC1  ; XREF OUT: 0x00029A7F:loc_29A7F
  00029A75  7600A498          mov     #0A4h, AR1
  00029A79  127490            cmp     T3 < AR1, TC1
  00029A7C  04645D            bcc     loc_29ADC, TC1  ; XREF OUT: 0x00029ADC:loc_29ADC
loc_29A7F:
  ; XREF IN: 0x00029A73(Code_Near_Jump)
  00029A7F  2270              mov     T3, AC0
  00029A81  EC31BE010000      amar    *(#sub_20000), XAR3  ; XREF OUT: 0x00020000:sub_20000
  00029A87  10053C            sfts    AC0, #-4
  00029A8A  2206              mov     AC0, T2
  00029A8C  90B1              mov     XAR3, AC1
  00029A8E  5262              mov     T2, hi(AC2)
  00029A90  2421              add     AC2, AC1
  00029A92  5270              mov     T3, hi(AC0)
  00029A94  105508            sfts    AC1, #8
  00029A97  4414              mov     hi(AC1), T0
  00029A99  110504            || sfts AC0, #4
  00029A9C  6C024538          call    sub_24538  ; XREF OUT: 0x00024538:sub_24538
  00029AA0  76038098          mov     #380h, AR1
  00029AA4  7B0001A6          add     #1, T2, AR2
  00029AA8  C0BD              mov     AC0, *AR5(short(#6))
  00029AAA  137890            || cmp T3 >= AR1, TC1
  00029AAD  CAB5              mov     AR2, *AR5(short(#2))
  00029AAF  64E4              bcc     loc_29ABA, TC1  ; XREF OUT: 0x00029ABA:loc_29ABA
  00029AB1  3C99              mov     #9, AR1
  00029AB3  A02498            mov     mmap(@AR2), AC0  ; XREF OUT: 0x00000024:MMR_AR2
  00029AB6  4A04              b       loc_29ABE  ; XREF OUT: 0x00029ABE:loc_29ABE
  00029AB8  2F90              || max AR1, AC0
loc_29ABA:
  ; XREF IN: 0x00029AAF(Code_Near_Jump)
  00029ABA  76003808          mov     #38h, AC0
loc_29ABE:
  ; XREF IN: 0x00029AB6(Code_Near_Jump)
  00029ABE  C0B5              mov     AC0, *AR5(short(#2))
  00029AC0  ECA1BE            amar    *AR5, XAR3
  00029AC3  2360              || mov T2, AC0
  00029AC5  1460B0            aadd    T2, AR3
  00029AC8  11053D            || sfts AC0, #-3
  00029ACB  3C10              mov     #1, AC0
  00029ACD  2306              || mov AC0, T2
  00029ACF  CE6D0008          mov     AR6, *AR3(#8)
  00029AD3  7B002077          add     #20h, T3
  00029AD7  5D09              || sfts AC0, T2
  00029AD9  06008F            b       loc_29B6B  ; XREF OUT: 0x00029B6B:loc_29B6B
loc_29ADC:
  ; XREF IN: 0x00029A7C(Code_Near_Jump)
  00029ADC  7600A098          mov     #0A0h, AR1
  00029AE0  127490            cmp     T3 < AR1, TC1
  00029AE3  7C008047          sub     #80h, T3, T0
  00029AE7  046413            bcc     loc_29AFD, TC1  ; XREF OUT: 0x00029AFD:loc_29AFD
  00029AEA  7600A498          mov     #0A4h, AR1
  00029AEE  127890            cmp     T3 >= AR1, TC1
  00029AF1  7C001077          sub     #10h, T3
  00029AF5  9EF4              xccpart !TC1
  00029AF7  7C001044          sub     #10h, T0
  00029AFB  9EF4              xccpart !TC1
loc_29AFD:
  ; XREF IN: 0x00029AE7(Code_Near_Jump)
  00029AFD  7A00000A          mov     #0 << #16, AC0
  00029B01  2341              || mov T0, AC1
  00029B03  EC31BE00C943      amar    *(#word_19286), XAR3  ; XREF OUT: 0x00019286:word_19286
  00029B09  7EC96700          or      #0C967h, AC0, AC0
  00029B0D  5010              sftl    AC1, #1
  00029B0F  A96B              mov     *AR3(T0), AR1
  00029B11  2510              || add AC1, AC0
  00029B13  900B              mov     AC0, XAR3
  00029B15  760038A8          mov     #38h, AR2
  00029B19  C9BD              mov     AR1, *AR5(short(#6))
  00029B1B  A661              mov     *AR3, T2
  00029B1D  B463              amar    *AR3+
  00029B1F  A561              mov     *AR3, T1
  00029B21  7B000195          add     #1, T1, AR1
  00029B25  C9B5              mov     AR1, *AR5(short(#2))
  00029B27  A961              mov     *AR3, AR1
  00029B29  4019              add     #1, AR1
  00029B2B  12A490            cmp     AR2 < AR1, TC1
  00029B2E  64E4              bcc     loc_29B39, TC1  ; XREF OUT: 0x00029B39:loc_29B39
  00029B30  A02298            mov     mmap(@AR1), AC0  ; XREF OUT: 0x00000022:MMR_AR1
  00029B33  3C99              mov     #9, AR1
  00029B35  4A04              b       loc_29B3D  ; XREF OUT: 0x00029B3D:loc_29B3D
  00029B37  2F90              || max AR1, AC0
loc_29B39:
  ; XREF IN: 0x00029B2E(Code_Near_Jump)
  00029B39  76003808          mov     #38h, AC0
loc_29B3D:
  ; XREF IN: 0x00029B35(Code_Near_Jump)
  00029B3D  C0B5              mov     AC0, *AR5(short(#2))
  00029B3F  2360              || mov T2, AC0
  00029B41  ECA1BE            amar    *AR5, XAR3
  00029B44  11053D            || sfts AC0, #-3
  00029B47  1460B0            aadd    T2, AR3
  00029B4A  2306              || mov AC0, T2
  00029B4C  3C10              mov     #1, AC0
  00029B4E  7C008077          sub     #80h, T3
  00029B52  5D49              || sfts AC0, T2, AC1
  00029B54  CE7F              mov     AR6, *AR3(short(#7))
  00029B56  2350              || mov T1, AC0
  00029B58  ECA1BE            amar    *AR5, XAR3
  00029B5B  11053D            || sfts AC0, #-3
  00029B5E  1450B0            aadd    T1, AR3
  00029B61  2305              || mov AC0, T1
  00029B63  3C10              mov     #1, AC0
  00029B65  CE7F              mov     AR6, *AR3(short(#7))
  00029B67  5D05              || sfts AC0, T1
  00029B69  2A10              or      AC1, AC0
loc_29B6B:
  ; XREF IN: 0x00029AD9(Code_Near_Jump)
  00029B6B  A01098            mov     mmap(@AC0L), AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  00029B6E  ECE18E            amar    *AR7, XAR0
  00029B71  76007E58          mov     #7Eh, T1
  00029B75  EBB908            mov     AC0, dbl(*AR5(short(#4)))
  00029B78  3D74              || mov #7, T0
  00029B7A  6C02B60B          call    sub_2B60B  ; XREF OUT: 0x0002B60B:sub_2B60B
  00029B7E  EDE1BF            mov     dbl(*AR7), XAR3
  00029B81  3C84              mov     #8, T0
  00029B83  8EE1BB14B504      mov     XAR3, dbl(*AR7)
  00029B89  ECE18E            amar    *AR7, XAR0
  00029B8C  2375              || mov T3, T1
  00029B8E  6C02B60B          call    sub_2B60B  ; XREF OUT: 0x0002B60B:sub_2B60B
  00029B92  22E0              mov     AR6, AC0
  00029B94  104501            sfts    AC0, #1, AC1
  00029B97  104305            add     AC0 << #5, AC1
  00029B9A  101504            sfts    AC1, #4, AC0
  00029B9D  76010098          mov     #100h, AR1
  00029BA1  450E              || mov hi(AC0), AR6
  00029BA3  12E890            cmp     AR6 >= AR1, TC1
  00029BA6  6564              bcc     loc_29BB2, TC1  ; XREF OUT: 0x00029BB2:loc_29BB2
  00029BA8  3C09              mov     #0, AR1
  00029BAA  22E0              mov     AR6, AC0
  00029BAC  2E90              max     AR1, AC0
  00029BAE  4A04              b       loc_29BB6  ; XREF OUT: 0x00029BB6:loc_29BB6
  00029BB0  230E              || mov AC0, AR6
loc_29BB2:
  ; XREF IN: 0x00029BA6(Code_Near_Jump)
  00029BB2  7600FFE8          mov     #0FFh, AR6
loc_29BB6:
  ; XREF IN: 0x00029BAE(Code_Near_Jump)
  00029BB6  22E5              mov     AR6, T1
  00029BB8  ECE18E            amar    *AR7, XAR0
  00029BBB  3D84              || mov #8, T0
  00029BBD  6C02B60B          call    sub_2B60B  ; XREF OUT: 0x0002B60B:sub_2B60B
  00029BC1  50F4              popboth XAR7
  00029BC3  50E4              popboth XAR6
  00029BC5  50D4              popboth XAR5
  00029BC7  3A76              pop     T3, T2
  00029BC9  4804              ret
