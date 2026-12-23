; ============================================================================
; Function: sub_27D85
; Address:  0x00027D85 - 0x00027F12 (size=397 bytes, chunks=1)
; Callers (1):
;   <- 0x00023BFB (sub_23BA2) [Code_Near_Call]
; Callees (5):
;   -> 0x0002B5D4 (sub_2B5D4) [Code_Near_Call]
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
;   -> 0x0002821D (sub_2821D) [Code_Near_Call]
;   -> 0x00028311 (sub_28311) [Code_Near_Call]
;   -> 0x00027C6E (sub_27C6E) [Code_Near_Call]
; ============================================================================

sub_27D85:
  ; XREF IN: 0x00023BFB(Code_Near_Call)
  00027D85  3876              psh     T3, T2
  00027D87  50D5              pshboth XAR5
  00027D89  50F5              pshboth XAR7
  00027D8B  50E5              pshboth XAR6
  00027D8D  F79AFF0C98        add     #-0F4h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00027D92  EC00EE            amar    IER0, XAR6  ; XREF OUT: 0x00000000:MMR_IER0
  00027D95  EC01FE            amar    *AR0, XAR7
  00027D98  EBCDA500EC        mov     XAR2, dbl(*AR6(#0ECh))
  00027D9D  D6EDA504EE        add     *AR7(#4EEh), T1, AR2
  00027DA2  CAED04EE          mov     AR2, *AR7(#4EEh)
  00027DA6  EBCD9500EE        mov     XAR1, dbl(*AR6(#0EEh))
  00027DAB  AAED04EE          mov     *AR7(#4EEh), AR2
  00027DAF  EBCDB500EA        mov     XAR3, dbl(*AR6(#0EAh))
  00027DB4  22A0              mov     AR2, AC0
  00027DB6  EDCD9F00FA        mov     dbl(*AR6(#0FAh)), XAR1
  00027DBB  10053D            sfts    AC0, #-3
  00027DBE  100503            sfts    AC0, #3
  00027DC1  2306              || mov AC0, T2
  00027DC3  ECE1BE            amar    *AR7, XAR3
  00027DC6  270A              || sub AC0, AR2
  00027DC8  7B001C70          add     #1Ch, AC0, T3
  00027DCC  B427              amar    *(AR1+T0)
  00027DCE  CAED04EE          mov     AR2, *AR7(#4EEh)
  00027DD2  B46F0317          amar    *+AR3(#317h)
  00027DD6  AAED04EE          mov     *AR7(#4EEh), AR2
  00027DDA  147092            asub    T3, AR1
  00027DDD  EBCDC500E8        mov     XAR4, dbl(*AR6(#0E8h))
  00027DE2  EC068E            amar    ST1_55, XAR0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00027DE5  EBCDB500F0        mov     XAR3, dbl(*AR6(#0F0h))
  00027DEA  14A092            asub    AR2, AR1
  00027DED  2374              || mov T3, T0
  00027DEF  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  00027DF3  ECE1BE            amar    *AR7, XAR3
  00027DF6  B46F031E          amar    *+AR3(#31Eh)
  00027DFA  EBCDB500F2        mov     XAR3, dbl(*AR6(#0F2h))
  00027DFF  ECEE8E            amar    @word_EE, XAR0  ; XREF OUT: 0x000000EE:word_EE
  00027E02  EDCD9F00F2        mov     dbl(*AR6(#0F2h)), XAR1
  00027E07  76005048          mov     #50h, T0
  00027E0B  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  00027E0F  ECE1DE            amar    *AR7, XAR5
  00027E12  B4AF0310          amar    *+AR5(#310h)
  00027E16  160059            mov     #5, BRC0
  00027E19  B4EF0318          amar    *+AR7(#318h)
  00027E1D  EDCDBF00F0        mov     dbl(*AR6(#0F0h)), XAR3
  00027E22  4A8B              rptblocal loc_27E2F  ; XREF OUT: 0x00027E2F:loc_27E2F
  00027E24  D8E3A6            sub     T2, *AR7+, AR2
  00027E27  3D09              || mov #0, AR1
  00027E29  7DFFFF99          and     #0FFFFh, AR1, AR1
  00027E2D  2EA9              max     AR2, AR1
loc_27E2F:
  ; XREF IN: 0x00027E22(Data_Informational)
  00027E2F  C963              mov     AR1, *AR3+
  00027E31  76003A98          mov     #3Ah, AR1
  00027E35  EDCDBF00F0        mov     dbl(*AR6(#0F0h)), XAR3
  00027E3A  EDCDCF00F0        mov     dbl(*AR6(#0F0h)), XAR4
  00027E3F  ECA1AE            amar    *AR5, XAR2
  00027E42  170059            || mov #5, BRC0
  00027E45  3C14              mov     #1, T0
  00027E47  2769              || sub T2, AR1
  00027E49  C9AD000D          mov     AR1, *AR5(#0Dh)
  00027E4D  B463              amar    *AR3+
  00027E4F  4B90              || rptblocal loc_27E61  ; XREF OUT: 0x00027E61:loc_27E61
  00027E51  A983              mov     *AR4+, AR1
  00027E53  D86399            sub     AR1, *AR3+, AR1
  00027E56  80BD04            mov     *AR5(T0), *AR2
  00027E59  9E49              || xcc AR1 > #0
  00027E5B  FB418000          mov     #-8000h, *AR2
  00027E5F  9EB9              xccpart AR1 <= #0
loc_27E61:
  ; XREF IN: 0x00027E4F(Data_Informational)
  00027E61  B443              amar    *AR2+
  00027E63  4114              || add #1, T0
  00027E65  EDCDBF00E8        mov     dbl(*AR6(#0E8h)), XAR3
  00027E6A  2260              mov     T2, AC0
  00027E6C  EDCD8F00EA        mov     dbl(*AR6(#0EAh)), XAR0
  00027E71  4450              sfts    AC0, #1
  00027E73  76002058          mov     #20h, T1
  00027E77  C061              mov     AC0, *AR3
  00027E79  3D04              || mov #0, T0
  00027E7B  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00027E7F  E60400            mov     #0, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027E82  EC069E            amar    ST1_55, XAR1  ; XREF OUT: 0x00000006:MMR_ST1_55
  00027E85  EC04AE            amar    ST0_55, XAR2  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027E88  EC068E            amar    ST1_55, XAR0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00027E8B  2374              || mov T3, T0
  00027E8D  6C02821D          call    sub_2821D  ; XREF OUT: 0x0002821D:sub_2821D
  00027E91  AFBD              mov     *AR5(short(#6)), AR7
  00027E93  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027E95  12F490            cmp     AR7 < AR1, TC1
  00027E98  04641C            bcc     loc_27EB7, TC1  ; XREF OUT: 0x00027EB7:loc_27EB7
  00027E9B  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027E9D  1298F0            cmp     AR1 >= AR7, TC1
  00027EA0  046426            bcc     loc_27EC9, TC1  ; XREF OUT: 0x00027EC9:loc_27EC9
  00027EA3  A504              mov     ST0_55, T1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027EA5  EC069E            amar    ST1_55, XAR1  ; XREF OUT: 0x00000006:MMR_ST1_55
  00027EA8  23FA              || mov AR7, AR2
  00027EAA  EC068E            amar    ST1_55, XAR0  ; XREF OUT: 0x00000006:MMR_ST1_55
  00027EAD  2374              || mov T3, T0
  00027EAF  6C028311          call    sub_28311  ; XREF OUT: 0x00028311:sub_28311
  00027EB3  CF04              mov     AR7, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027EB5  4A12              b       loc_27EC9  ; XREF OUT: 0x00027EC9:loc_27EC9
loc_27EB7:
  ; XREF IN: 0x00027E98(Code_Near_Jump)
  00027EB7  ECEE8E            amar    @word_EE, XAR0  ; XREF OUT: 0x000000EE:word_EE
  00027EBA  ECEE9E            amar    @word_EE, XAR1  ; XREF OUT: 0x000000EE:word_EE
  00027EBD  AA04              mov     ST0_55, AR2  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027EBF  76005048          mov     #50h, T0
  00027EC3  23F5              || mov AR7, T1
  00027EC5  6C028311          call    sub_28311  ; XREF OUT: 0x00028311:sub_28311
loc_27EC9:
  ; XREF IN: 0x00027EA0(Code_Near_Jump), 0x00027EB5(Code_Near_Jump)
  00027EC9  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027ECB  C600              mov     T2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00027ECD  C9BD              mov     AR1, *AR5(short(#6))
  00027ECF  EDCD8F00EE        mov     dbl(*AR6(#0EEh)), XAR0
  00027ED4  EDCDAF00EC        mov     dbl(*AR6(#0ECh)), XAR2
  00027ED9  A904              mov     ST0_55, AR1  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027EDB  5090              sftl    AR1, #1
  00027EDD  7B000759          add     #7, AR1, T1
  00027EE1  EDCDBF00EA        mov     dbl(*AR6(#0EAh)), XAR3
  00027EE6  EC06CE            amar    ST1_55, XAR4  ; XREF OUT: 0x00000006:MMR_ST1_55
  00027EE9  A404              mov     ST0_55, T0  ; XREF OUT: 0x00000004:MMR_ST0_55
  00027EEB  ECEE9E            amar    @word_EE, XAR1  ; XREF OUT: 0x000000EE:word_EE
  00027EEE  08FD7D            call    sub_27C6E  ; XREF OUT: 0x00027C6E:sub_27C6E
  00027EF1  EDCD8F00F2        mov     dbl(*AR6(#0F2h)), XAR0
  00027EF6  ECEE9E            amar    @word_EE, XAR1  ; XREF OUT: 0x000000EE:word_EE
  00027EF9  76005048          mov     #50h, T0
  00027EFD  6C02B5D4          call    sub_2B5D4  ; XREF OUT: 0x0002B5D4:sub_2B5D4
  00027F01  F79A00F498        add     #0F4h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00027F06  50E4              popboth XAR6
  00027F08  50F4              popboth XAR7
  00027F0A  2264              mov     T2, T0
  00027F0C  50D4              popboth XAR5
  00027F0E  3A76              pop     T3, T2
  00027F10  4804              ret
