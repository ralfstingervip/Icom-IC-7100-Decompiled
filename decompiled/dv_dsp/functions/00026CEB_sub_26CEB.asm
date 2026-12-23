; ============================================================================
; Function: sub_26CEB
; Address:  0x00026CEB - 0x00026DB0 (size=197 bytes, chunks=1)
; Callers (1):
;   <- 0x00022A67 (sub_22A1D) [Code_Near_Call]
; Callees (4):
;   -> 0x00026BD1 (sub_26BD1) [Code_Near_Call]
;   -> 0x0002AE60 (sub_2AE60) [Code_Near_Call]
;   -> 0x00024538 (sub_24538) [Code_Near_Call]
;   -> 0x000277FA (sub_277FA) [Code_Near_Call]
; ============================================================================

sub_26CEB:
  ; XREF IN: 0x00022A67(Code_Near_Call)
  00026CEB  5066              psh     T2
  00026CED  50D5              pshboth XAR5
  00026CEF  EC81DE            amar    *AR4, XAR5
  00026CF2  23BC              || mov AR3, AR4
  00026CF4  50E5              pshboth XAR6
  00026CF6  50F5              pshboth XAR7
  00026CF8  ECA1BE            amar    *AR5, XAR3
  00026CFB  4EB9              aadd    #-47h, SP
  00026CFD  EC21DE            amar    *AR1, XAR5
  00026D00  2346              || mov T0, T2
  00026D02  EC41FE            amar    *AR2, XAR7
  00026D05  040612            bcc     loc_26D1A, T2 == #0  ; XREF OUT: 0x00026D1A:loc_26D1A
  00026D08  ED61AF            mov     dbl(*AR3), XAR2
  00026D0B  A13100CB9F        mov     *(#word_1973E), AC1  ; XREF OUT: 0x0001973E:word_1973E
  00026D10  90A0              mov     XAR2, AC0
  00026D12  2410              add     AC1, AC0
  00026D14  EB6108            mov     AC0, dbl(*AR3)
  00026D17  EB84A5            mov     XAR2, dbl(REA1H)  ; XREF OUT: 0x00000084:MMR_REA1H
loc_26D1A:
  ; XREF IN: 0x00026D05(Code_Near_Jump)
  00026D1A  C600              mov     T2, IER0  ; XREF OUT: 0x00000000:MMR_IER0
  00026D1C  EC0CAE            amar    ST0, XAR2  ; XREF OUT: 0x0000000C:dword_C
  00026D1F  ECA1EE            amar    *AR5, XAR6
  00026D22  C502              mov     T1, IFR0  ; XREF OUT: 0x00000002:MMR_IFR0
  00026D24  A4B5              mov     *AR5(short(#2)), T0
  00026D26  CC04              mov     AR4, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  00026D28  EB08A5            mov     XAR2, dbl(ST3_55)  ; XREF OUT: 0x00000008:MMR_ST3_55
  00026D2B  EC129E            amar    AC0H, XAR1  ; XREF OUT: 0x00000012:MMR_AC0H
  00026D2E  8AF3              mov     *AR7(short(#1)), T1
  00026D30  E51C08            || aadd #8, AR6
  00026D33  766666C8          mov     #6666h, AR4
  00026D37  ECC1AE            amar    *AR6, XAR2
  00026D3A  08FE94            call    sub_26BD1  ; XREF OUT: 0x00026BD1:sub_26BD1
  00026D3D  C410              mov     T0, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  00026D3F  040656            bcc     loc_26D98, T2 == #0  ; XREF OUT: 0x00026D98:loc_26D98
  00026D42  A4B5              mov     *AR5(short(#2)), T0
  00026D44  EC108E            amar    AC0L, XAR0  ; XREF OUT: 0x00000010:MMR_AC0L
  00026D47  EC849E            amar    REA1H, XAR1  ; XREF OUT: 0x00000084:MMR_REA1H
  00026D4A  A53100CB9F        mov     *(#word_1973E), T1  ; XREF OUT: 0x0001973E:word_1973E
  00026D4F  6C02AE60          call    sub_2AE60  ; XREF OUT: 0x0002AE60:sub_2AE60
  00026D53  A910              mov     AC0L, AR1  ; XREF OUT: 0x00000010:MMR_AC0L
  00026D55  C9F3              mov     AR1, *AR7(short(#1))
  00026D57  ED0C08            mov     dbl(ST0), AC0  ; XREF OUT: 0x0000000C:dword_C
  00026D5A  A4B5              mov     *AR5(short(#2)), T0
  00026D5C  6C024538          call    sub_24538  ; XREF OUT: 0x00024538:sub_24538
  00026D60  EB8808            mov     AC0, dbl(RPTC)  ; XREF OUT: 0x00000088:MMR_RPTC
  00026D63  20                nop
  00026D64  A4B5              mov     *AR5(short(#2)), T0
  00026D66  ED0C08            mov     dbl(ST0), AC0  ; XREF OUT: 0x0000000C:dword_C
  00026D69  4763              || bset FRCT
  00026D6B  D41000            macm    AC0L, T0, AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  00026D6E  EB0C08            mov     AC0, dbl(ST0)  ; XREF OUT: 0x0000000C:dword_C
  00026D71  4762              || bclr FRCT
  00026D73  6C024538          call    sub_24538  ; XREF OUT: 0x00024538:sub_24538
  00026D77  A9B5              mov     *AR5(short(#2)), AR1
  00026D79  D78A00            sub     IER1, AC0  ; XREF OUT: 0x0000008A:MMR_IER1
  00026D7C  C010              mov     AC0, AC0L  ; XREF OUT: 0x00000010:MMR_AC0L
  00026D7E  043917            bcc     loc_26D98, AR1 <= #0  ; XREF OUT: 0x00026D98:loc_26D98
  00026D81  B010              mov     AC0L << #16, AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  00026D83  3D09              || mov #0, AR1
  00026D85  ECC1BE            amar    *AR6, XAR3
loc_26D88:
  ; XREF IN: 0x00026D95(Code_Near_Jump)
  00026D88  B161              mov     *AR3 << #16, AC1
  00026D8A  2401              add     AC0, AC1
  00026D8C  BD63              mov     hi(AC1), *AR3+
  00026D8E  AAB5              mov     *AR5(short(#2)), AR2
  00026D90  4119              || add #1, AR1
  00026D92  1294A0            cmp     AR1 < AR2, TC1
  00026D95  0464F0            bcc     loc_26D88, TC1  ; XREF OUT: 0x00026D88:loc_26D88
loc_26D98:
  ; XREF IN: 0x00026D3F(Code_Near_Jump), 0x00026D7E(Code_Near_Jump)
  00026D98  A4B5              mov     *AR5(short(#2)), T0
  00026D9A  EC129E            amar    AC0H, XAR1  ; XREF OUT: 0x00000012:MMR_AC0H
  00026D9D  ECC18E            amar    *AR6, XAR0
  00026DA0  6C0277FA          call    sub_277FA  ; XREF OUT: 0x000277FA:sub_277FA
  00026DA4  4E47              aadd    #47h, SP
  00026DA6  50F4              popboth XAR7
  00026DA8  50E4              popboth XAR6
  00026DAA  50D4              popboth XAR5
  00026DAC  5062              pop     T2
  00026DAE  4804              ret
