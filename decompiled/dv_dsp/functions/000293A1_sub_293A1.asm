; ============================================================================
; Function: sub_293A1
; Address:  0x000293A1 - 0x00029413 (size=114 bytes, chunks=1)
; Callers (1):
;   <- 0x0002954F (sub_29519) [Code_Near_Call]
; Callees (1):
;   -> 0x00024538 (sub_24538) [Code_Near_Call]
; ============================================================================

sub_293A1:
  ; XREF IN: 0x0002954F(Code_Near_Call)
  000293A1  5250              mov     T1, hi(AC0)
  000293A3  5166              || psh T2
  000293A5  10053D            sfts    AC0, #-3
  000293A8  2346              || mov T0, T2
  000293AA  6C024538          call    sub_24538  ; XREF OUT: 0x00024538:sub_24538
  000293AE  A01098            mov     mmap(@AC0L), AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  000293B1  100507            sfts    AC0, #7
  000293B4  4404              mov     hi(AC0), T0
  000293B6  5240              mov     T0, hi(AC0)
  000293B8  EC31BE400000      amar    *(#400000h), XAR3  ; XREF OUT: 0x00800000
  000293BE  104507            sfts    AC0, #7, AC1
  000293C1  90B0              mov     XAR3, AC0
  000293C3  2410              add     AC1, AC0
  000293C5  100500            sfts    AC0, #0
  000293C8  4763              || bset FRCT
  000293CA  7A04000A          mov     #400h << #16, AC0
  000293CE  5948              || mpy T2, AC0, AC1
  000293D0  121400            cmp     AC1 < AC0, TC1
  000293D3  04641C            bcc     loc_293F2, TC1  ; XREF OUT: 0x000293F2:loc_293F2
  000293D6  4662              bclr    FRCT
  000293D8  7A10000A          mov     #1000h << #16, AC0
  000293DC  2364              || mov T2, T0
  000293DE  6C024538          call    sub_24538  ; XREF OUT: 0x00024538:sub_24538
  000293E2  3C01              mov     #0, AC1
  000293E4  A01098            mov     mmap(@AC0L), AC0  ; XREF OUT: 0x00000010:MMR_AC0L
  000293E7  7E800011          or      #8000h, AC1, AC1
  000293EB  100507            sfts    AC0, #7
  000293EE  2610              sub     AC1, AC0
  000293F0  4404              mov     hi(AC0), T0
loc_293F2:
  ; XREF IN: 0x000293D3(Code_Near_Jump)
  000293F2  76003898          mov     #38h, AR1
  000293F6  129440            cmp     AR1 < T0, TC1
  000293F9  6564              bcc     loc_29405, TC1  ; XREF OUT: 0x00029405:loc_29405
  000293FB  3C99              mov     #9, AR1
  000293FD  2240              mov     T0, AC0
  000293FF  2E90              max     AR1, AC0
  00029401  4A04              b       loc_29409  ; XREF OUT: 0x00029409:loc_29409
  00029403  2304              || mov AC0, T0
loc_29405:
  ; XREF IN: 0x000293F9(Code_Near_Jump)
  00029405  76003848          mov     #38h, T0
loc_29409:
  ; XREF IN: 0x00029401(Code_Near_Jump)
  00029409  5062              pop     T2
  0002940B  5240              mov     T0, hi(AC0)
  0002940D  4404              mov     hi(AC0), T0
  0002940F  4662              bclr    FRCT
  00029411  4804              ret
