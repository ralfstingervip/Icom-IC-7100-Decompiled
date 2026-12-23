; ============================================================================
; Function: sub_22A89
; Address:  0x00022A89 - 0x00022BEB (size=354 bytes, chunks=1)
; Callers (1):
;   <- 0x00029A0B (sub_298B1) [Code_Near_Call]
; Callees (8):
;   -> 0x0002A937 (sub_2A937) [Code_Near_Call]
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
;   -> 0x0002B62F (sub_2B62F) [Code_Near_Call]
;   -> 0x00022994 (sub_22994) [Code_Near_Call]
;   -> 0x0002AB5B (sub_2AB5B) [Code_Near_Call]
;   -> 0x0002B60B (sub_2B60B) [Code_Near_Call]
;   -> 0x00022A1D (sub_22A1D) [Code_Near_Call]
;   -> 0x00029A46 (sub_29A46) [Code_Near_Call]
; ============================================================================

sub_22A89:
  ; XREF IN: 0x00029A0B(Code_Near_Call)
  00022A89  3876              psh     T3, T2
  00022A8B  50D5              pshboth XAR5
  00022A8D  50E5              pshboth XAR6
  00022A8F  50F5              pshboth XAR7
  00022A91  4EF8              aadd    #-8, SP
  00022A93  EC21DE            amar    *AR1, XAR5
  00022A96  EC61EE            amar    *AR3, XAR6
  00022A99  C508              mov     T1, ST3_55  ; XREF OUT: 0x00000008:MMR_ST3_55
  00022A9B  EB0C85            mov     XAR0, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00022A9E  EC41FE            amar    *AR2, XAR7
  00022AA1  2346              || mov T0, T2
  00022AA3  6C02A937          call    sub_2A937  ; XREF OUT: 0x0002A937:sub_2A937
  00022AA7  ED0C8F            mov     dbl(ST0), XAR0  ; XREF OUT: 0x0000000C:dword_C
  00022AAA  76004858          mov     #48h, T1
  00022AAE  3C04              mov     #0, T0
  00022AB0  2347              || mov T0, T3
  00022AB2  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00022AB6  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00022AB9  ED0C9F            mov     dbl(ST0), XAR1  ; XREF OUT: 0x0000000C:dword_C
  00022ABC  6C02B62F          call    sub_2B62F  ; XREF OUT: 0x0002B62F:sub_2B62F
  00022AC0  3C29              mov     #2, AR1
  00022AC2  129870            cmp     AR1 >= T3, TC1
  00022AC5  6D640108          bcc     loc_22BD1, TC1  ; XREF OUT: 0x00022BD1:loc_22BD1
  00022AC9  A908              mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00022ACB  ECA1BE            amar    *AR5, XAR3
  00022ACE  7A50001A          mov     #5000h << #16, AC1
  00022AD2  3C19              mov     #1, AR1
  00022AD4  5390              || mov AR1, hi(AC0)
  00022AD6  C9E1              mov     AR1, *AR7
  00022AD8  8CA1B91408        mov     AR1, *AR5
  00022ADD  7600FF98          mov     #0FFh, AR1
  00022AE1  2710              || sub AC1, AC0
  00022AE3  C9F3              mov     AR1, *(AR7+T1)
  00022AE5  4507              || mov hi(AC0), T3
  00022AE7  C9B3              mov     AR1, *(AR5+T1)
  00022AE9  4D37              || rpt #37h
  00022AEB  FB638801          mov     #-77FFh, *AR3+
  00022AEF  7600A398          mov     #0A3h, AR1
  00022AF3  126090            cmp     T2 == AR1, TC1
  00022AF6  046430            bcc     loc_22B29, TC1  ; XREF OUT: 0x00022B29:loc_22B29
  00022AF9  7C008046          sub     #80h, T2, T0
  00022AFD  7A00000A          mov     #0 << #16, AC0
  00022B01  2361              || mov T2, AC1
  00022B03  EC31BE00C943      amar    *(#word_19286), XAR3  ; XREF OUT: 0x00019286:word_19286
  00022B09  7EC96700          or      #0C967h, AC0, AC0
  00022B0D  5010              sftl    AC1, #1
  00022B0F  A96B              mov     *AR3(T0), AR1
  00022B11  2510              || add AC1, AC0
  00022B13  900B              mov     AC0, XAR3
  00022B15  C9BD              mov     AR1, *(AR5+T0B)
  00022B17  A96DFF00          mov     *AR3(#-100h), AR1
  00022B1B  7C000169          sub     #1, AR1, T2
  00022B1F  A96DFF01          mov     *AR3(#-0FFh), AR1
  00022B23  7C0001F9          sub     #1, AR1, AR7
  00022B27  4A08              b       loc_22B31  ; XREF OUT: 0x00022B31:loc_22B31
loc_22B29:
  ; XREF IN: 0x00022AF6(Code_Near_Jump)
  00022B29  3C2F              mov     #2, AR7
  00022B2B  FBBD2E14          mov     #2E14h, *(AR5+T0B)
  00022B2F  3C16              mov     #1, T2
loc_22B31:
  ; XREF IN: 0x00022B27(Code_Near_Jump)
  00022B31  ECA1BE            amar    *AR5, XAR3
  00022B34  ECA18E            amar    *AR5, XAR0
  00022B37  8A08B91860        mov     ST3_55, AR1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00022B3C  7B180077          add     #1800h, T3
  00022B40  C96D0008          mov     AR1, *AR3(#8)
  00022B44  ECA1BE            amar    *AR5, XAR3
  00022B47  2364              || mov T2, T0
  00022B49  14F0B0            aadd    AR7, AR3
  00022B4C  15088C            || aadd #8, AR0
  00022B4F  C96D0008          mov     AR1, *AR3(#8)
  00022B53  76020098          mov     #200h, AR1
  00022B57  2375              || mov T3, T1
  00022B59  08FE38            call    sub_22994  ; XREF OUT: 0x00022994:sub_22994
  00022B5C  76020098          mov     #200h, AR1
  00022B60  ECA18E            amar    *AR5, XAR0
  00022B63  23F4              || mov AR7, T0
  00022B65  140884            aadd    #8, AR0
  00022B68  2375              || mov T3, T1
  00022B6A  08FE27            call    sub_22994  ; XREF OUT: 0x00022994:sub_22994
  00022B6D  ECA1AE            amar    *AR5, XAR2
  00022B70  ECA19E            amar    *AR5, XAR1
  00022B73  76555508          mov     #5555h, AC0
  00022B77  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  00022B7A  3D75              || mov #7, T1
  00022B7C  767674B8          mov     #7674h, AR3
  00022B80  8AA1              mov     *AR5, T0
  00022B82  A41C02            || aadd #2, AR2
  00022B85  8EB99B140806      mov     AC0, dbl(+AR5)
  00022B8B  6C02AB5B          call    sub_2AB5B  ; XREF OUT: 0x0002AB5B:sub_2AB5B
  00022B8F  2245              mov     T0, T1
  00022B91  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00022B94  3D74              || mov #7, T0
  00022B96  6C02B60B          call    sub_2B60B  ; XREF OUT: 0x0002B60B:sub_2B60B
  00022B9A  3CF5              mov     #0Fh, T1
  00022B9C  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00022B9F  3D44              || mov #4, T0
  00022BA1  6C02B60B          call    sub_2B60B  ; XREF OUT: 0x0002B60B:sub_2B60B
  00022BA5  A9B5              mov     *(AR5-T1), AR1
  00022BA7  126490            cmp     T2 < AR1, TC1
  00022BAA  7C000169          sub     #1, AR1, T2
  00022BAE  9EF4              xccpart !TC1
  00022BB0  12F490            cmp     AR7 < AR1, TC1
  00022BB3  7C0001F9          sub     #1, AR1, AR7
  00022BB7  9EF4              xccpart !TC1
  00022BB9  ECA18E            amar    *AR5, XAR0
  00022BBC  3D14              || mov #1, T0
  00022BBE  EC04BE            amar    ST0_55, XAR3  ; XREF OUT: 0x00000004:MMR_ST0_55
  00022BC1  2365              || mov T2, T1
  00022BC3  ECC19E            amar    *AR6, XAR1
  00022BC6  23FA              || mov AR7, AR2
  00022BC8  08FE52            call    sub_22A1D  ; XREF OUT: 0x00022A1D:sub_22A1D
  00022BCB  A900              mov     IER0, AR1  ; XREF OUT: 0x00000000:MMR_IER0
  00022BCD  C9D5              mov     AR1, *(AR6-T1)
  00022BCF  4A0E              b       loc_22BDF  ; XREF OUT: 0x00022BDF:loc_22BDF
loc_22BD1:
  ; XREF IN: 0x00022AC5(Code_Near_Jump)
  00022BD1  A508              mov     ST3_55, T1  ; XREF OUT: 0x00000008:MMR_ST3_55
  00022BD3  EC049E            amar    ST0_55, XAR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00022BD6  ECA18E            amar    *AR5, XAR0
  00022BD9  2364              || mov T2, T0
  00022BDB  6C029A46          call    sub_29A46  ; XREF OUT: 0x00029A46:sub_29A46
loc_22BDF:
  ; XREF IN: 0x00022BCF(Code_Near_Jump)
  00022BDF  4E08              aadd    #8, SP
  00022BE1  50F4              popboth XAR7
  00022BE3  50E4              popboth XAR6
  00022BE5  50D4              popboth XAR5
  00022BE7  3A76              pop     T3, T2
  00022BE9  4804              ret
