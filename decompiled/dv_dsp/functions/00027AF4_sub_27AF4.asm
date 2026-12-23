; ============================================================================
; Function: sub_27AF4
; Address:  0x00027AF4 - 0x00027B5D (size=105 bytes, chunks=1)
; Callers (1):
;   <- 0x000276B9 (sub_27573) [Code_Near_Call]
; ============================================================================

sub_27AF4:
  ; XREF IN: 0x000276B9(Code_Near_Call)
  00027AF4  3876              psh     T3, T2
  00027AF6  2251              mov     T1, AC1
  00027AF8  109510            sfts    AC1, #16, AC2
  00027AFB  7A40001A          mov     #4000h << #16, AC1
  00027AFF  2621              sub     AC2, AC1
  00027B01  4763              || bset FRCT
  00027B03  1A0031            or      #0, AC1, AC3
  00027B06  3C0B              mov     #0, AR3
  00027B08  EC319E00CB0D      amar    *(#word_1961A), XAR1  ; XREF OUT: 0x0001961A:word_1961A
  00027B0E  1601F9            mov     #1Fh, BRC0
  00027B11  0E0041            rptb    loc_27B55  ; XREF OUT: 0x00027B55:loc_27B55
  00027B14  760020A8          mov     #20h, AR2
  00027B18  12B4A0            cmp     AR3 < AR2, TC1
  00027B1B  2246              mov     T0, T2
  00027B1D  10053E            sfts    AC0, #-2
  00027B20  9EF4              xccpart !TC1
  00027B22  1801A0            and     #1, AC0, AR2
  00027B25  7C0020BB          sub     #20h, AR3
  00027B29  9EF4              xccpart !TC1
  00027B2B  D32316            mpym    *AR1+, T2, AC1
  00027B2E  4451              sfts    AC1, #1
  00027B30  968A              xccpart AR2 == #0
  00027B32  4416              mov     hi(AC1), T2
  00027B34  764000A8          mov     #4000h, AR2
  00027B38  A701              mov     *AR0, T3
  00027B3A  5362              || mov T2, hi(AC2)
  00027B3C  12A470            cmp     AR2 < T3, TC1
  00027B3F  2E67              max     T2, T3
  00027B41  76400078          mov     #4000h, T3
  00027B45  9EE4              xccpart TC1
  00027B47  7B0010BB          add     #10h, AR3
  00027B4B  597C              || mpy T3, AC3, AC1
  00027B4D  760020A8          mov     #20h, AR2
  00027B51  5764              || mac AC2, T1, AC1, AC1
  00027B53  4451              sfts    AC1, #1
loc_27B55:
  ; XREF IN: 0x00027B11(Data_Informational)
  00027B55  BD03              mov     hi(AC1), *AR0+
  00027B57  4662              bclr    FRCT
  00027B59  3A76              pop     T3, T2
  00027B5B  4804              ret
