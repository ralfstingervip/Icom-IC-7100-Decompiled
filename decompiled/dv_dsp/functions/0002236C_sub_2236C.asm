; ============================================================================
; Function: sub_2236C
; Address:  0x0002236C - 0x000223F0 (size=132 bytes, chunks=1)
; Callers (1):
;   <- 0x000225B6 (sub_223F0) [Code_Near_Call]
; Callees (1):
;   -> 0x00024152 (sub_24152) [Code_Near_Call]
; ============================================================================

sub_2236C:
  ; XREF IN: 0x000225B6(Code_Near_Call)
  0002236C  225A              mov     T1, AR2
  0002236E  2245              mov     T0, T1
  00022370  5166              || psh T2
  00022372  4EFE              aadd    #-2, SP
  00022374  04056F            bcc     loc_223E6, T1 == #0  ; XREF OUT: 0x000223E6:loc_223E6
  00022377  ED0D08000E        mov     dbl(*AR0(#0Eh)), AC0
  0002237C  10C501            sfts    AC0, #1, AC3
  0002237F  ED0D08000C        mov     dbl(*AR0(#0Ch)), AC0
  00022384  ED1908            mov     dbl(+AR0), AC0
  00022387  114501            || sfts AC0, #1, AC1
  0002238A  4450              sfts    AC0, #1
  0002238C  ED1500            add     dbl(*(AR0-T1)), AC0
  0002238F  ED1D20            add     dbl(*(AR0+T0B)), AC0, AC2
  00022392  ED1D08            mov     dbl(*(AR0+T0B)), AC0
  00022395  4450              sfts    AC0, #1
  00022397  2420              add     AC2, AC0
  00022399  ED0D280008        mov     dbl(*AR0(#8)), AC2
  0002239E  10A502            sfts    AC2, #2
  000223A1  2402              add     AC0, AC2
  000223A3  ED0D08000A        mov     dbl(*AR0(#0Ah)), AC0
  000223A8  ED0DA0000A        add     dbl(*AR0(#0Ah)), AC2
  000223AD  100502            sfts    AC0, #2
  000223B0  2420              add     AC2, AC0
  000223B2  109501            sfts    AC1, #1, AC2
  000223B5  2402              add     AC0, AC2
  000223B7  ED0DA0000E        add     dbl(*AR0(#0Eh)), AC2
  000223BC  103501            sfts    AC3, #1, AC0
  000223BF  2420              add     AC2, AC0
  000223C1  2410              add     AC1, AC0
  000223C3  2394              || mov AR1, T0
  000223C5  2430              add     AC3, AC0
  000223C7  104500            sfts    AC0, #0, AC1
  000223CA  101820            exp     AC1, T2
  000223CD  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  000223D0  23A8              || mov AR2, AR0
  000223D2  5C09              sfts    AC0, T2
  000223D4  2764              || sub T2, T0
  000223D6  6C024152          call    sub_24152  ; XREF OUT: 0x00024152:sub_24152
  000223DA  A500              mov     IER0, T1  ; XREF OUT: 0x00000000:MMR_IER0
  000223DC  4275              sub     #7, T1
  000223DE  5240              mov     T0, hi(AC0)
  000223E0  5C05              sfts    AC0, T1
  000223E2  4404              mov     hi(AC0), T0
  000223E4  4A04              b       loc_223EA  ; XREF OUT: 0x000223EA:loc_223EA
loc_223E6:
  ; XREF IN: 0x00022374(Code_Near_Jump)
  000223E6  76040048          mov     #400h, T0
loc_223EA:
  ; XREF IN: 0x000223E4(Code_Near_Jump)
  000223EA  4E02              aadd    #2, SP
  000223EC  5062              pop     T2
  000223EE  4804              ret
