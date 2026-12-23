; ============================================================================
; Function: sub_2B371
; Address:  0x0002B371 - 0x0002B3CB (size=90 bytes, chunks=1)
; Callers (1):
;   <- 0x00022DA1 (sub_22BEB) [Code_Near_Call]
; Callees (2):
;   -> 0x0002931F (sub_2931F) [Code_Near_Call]
;   -> 0x0002410F (sub_2410F) [Code_Near_Call]
; ============================================================================

sub_2B371:
  ; XREF IN: 0x00022DA1(Code_Near_Call)
  0002B371  5066              psh     T2
  0002B373  4EFC              aadd    #-4, SP
  0002B375  EC31CE00B7D8      amar    *(#word_16FB0), XAR4  ; XREF OUT: 0x00016FB0:word_16FB0
  0002B37B  EB0085            mov     XAR0, dbl(IER0)  ; XREF OUT: 0x00000000:MMR_IER0
  0002B37E  EC319E00C3E2      amar    *(#word_187C4), XAR1  ; XREF OUT: 0x000187C4:word_187C4
  0002B384  3C1B              mov     #1, AR3
  0002B386  2356              || mov T1, T2
  0002B388  3C5A              mov     #5, AR2
  0002B38A  2345              || mov T0, T1
  0002B38C  EC048E            amar    ST0_55, XAR0  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002B38F  3D14              || mov #1, T0
  0002B391  6C02931F          call    sub_2931F  ; XREF OUT: 0x0002931F:sub_2931F
  0002B395  3CF5              mov     #0Fh, T1
  0002B397  2264              mov     T2, T0
  0002B399  3D58              || mov #5, AR0
  0002B39B  6C02410F          call    sub_2410F  ; XREF OUT: 0x0002410F:sub_2410F
  0002B39F  B004              mov     ST0_55 << #16, AC0  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002B3A1  5341              || mov T0, hi(AC1)
  0002B3A3  100500            sfts    AC0, #0
  0002B3A6  2610              sub     AC1, AC0
  0002B3A8  767800A8          mov     #7800h, AR2
  0002B3AC  4509              || mov hi(AC0), AR1
  0002B3AE  1298A0            cmp     AR1 >= AR2, TC1
  0002B3B1  6664              bcc     loc_2B3BF, TC1  ; XREF OUT: 0x0002B3BF:loc_2B3BF
  0002B3B3  76880098          mov     #-7800h, AR1
  0002B3B7  2390              || mov AR1, AC0
  0002B3B9  2E90              max     AR1, AC0
  0002B3BB  C004              mov     AC0, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002B3BD  4A04              b       loc_2B3C3  ; XREF OUT: 0x0002B3C3:loc_2B3C3
loc_2B3BF:
  ; XREF IN: 0x0002B3B1(Code_Near_Jump)
  0002B3BF  FB0477FF          mov     #77FFh, ST0_55  ; XREF OUT: 0x00000004:MMR_ST0_55
loc_2B3C3:
  ; XREF IN: 0x0002B3BD(Code_Near_Jump)
  0002B3C3  A404              mov     ST0_55, T0  ; XREF OUT: 0x00000004:MMR_ST0_55
  0002B3C5  4E04              aadd    #4, SP
  0002B3C7  5062              pop     T2
  0002B3C9  4804              ret
