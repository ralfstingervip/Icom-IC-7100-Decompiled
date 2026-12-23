; ============================================================================
; Function: sub_2A0A7
; Address:  0x0002A0A7 - 0x0002A0EB (size=68 bytes, chunks=1)
; Callers (1):
;   <- 0x0002550A (sub_253D6) [Code_Near_Call]
; Callees (1):
;   -> 0x0002B624 (sub_2B624) [Code_Near_Call]
; ============================================================================

sub_2A0A7:
  ; XREF IN: 0x0002550A(Code_Near_Call)
  0002A0A7  3876              psh     T3, T2
  0002A0A9  4EFF              aadd    #-1, SP
  0002A0AB  1A0010            or      #0, AC0, AC1
  0002A0AE  7A55550A          mov     #5555h << #16, AC0
  0002A0B2  2346              || mov T0, T2
  0002A0B4  7E555500          or      #5555h, AC0, AC0
  0002A0B8  2357              || mov T1, T3
  0002A0BA  76002048          mov     #20h, T0
  0002A0BE  2910              || and AC1, AC0
  0002A0C0  6C02B624          call    sub_2B624  ; XREF OUT: 0x0002B624:sub_2B624
  0002A0C4  3C89              mov     #8, AR1
  0002A0C6  124490            cmp     T0 < AR1, TC1
  0002A0C9  046417            bcc     loc_2A0E3, TC1  ; XREF OUT: 0x0002A0E3:loc_2A0E3
  0002A0CC  7AF3320A          mov     #-0CCEh << #16, AC0
  0002A0D0  104700            sftl    AC0, #0, AC1
  0002A0D3  7ACCCC0A          mov     #-3334h << #16, AC0
  0002A0D7  100700            sftl    AC0, #0
  0002A0DA  580C              mpy     T3, AC0
  0002A0DC  10053C            sfts    AC0, #-4
  0002A0DF  5618              mac     AC1, T2, AC0, AC0
  0002A0E1  4406              mov     hi(AC0), T2
loc_2A0E3:
  ; XREF IN: 0x0002A0C9(Code_Near_Jump)
  0002A0E3  2264              mov     T2, T0
  0002A0E5  4E01              aadd    #1, SP
  0002A0E7  3A76              pop     T3, T2
  0002A0E9  4804              ret
