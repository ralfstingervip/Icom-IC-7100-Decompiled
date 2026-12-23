; ============================================================================
; Function: sub_240D0
; Address:  0x000240D0 - 0x0002410F (size=63 bytes, chunks=1)
; Callers (6):
;   <- 0x00020054 (sub_20000) [Code_Near_Call]
;   <- 0x00020677 (sub_20500) [Code_Near_Call]
;   <- 0x00024111 (sub_2410F) [Code_Near_Call]
;   <- 0x0002720F (sub_271C8) [Code_Near_Call]
;   <- 0x00028B27 (sub_28B1C) [Code_Near_Call]
;   <- 0x0002AB30 (sub_2AB1D) [Code_Near_Call]
; ============================================================================

sub_240D0:
  ; XREF IN: 0x00020054(Code_Near_Call), 0x00020677(Code_Near_Call), 0x00024111(Code_Near_Call), 0x0002720F(Code_Near_Call), 0x00028B27(Code_Near_Call), 0x0002AB30(Code_Near_Call)
  000240D0  5240              mov     T0, hi(AC0)
  000240D2  4717              || bset SMUL
  000240D4  100900            mant    AC0, AC0
  000240D7  EC31BE00C642      amar    *(#word_18C84), XAR3  ; XREF OUT: 0x00018C84:word_18C84
  000240DD  2454              add     T1, T0
  000240DF  DE6305            sub     *AR3+ << #16, AC0
  000240E2  4763              || bset FRCT
  000240E4  D36350            mpymr   *AR3+, AC0, AC1
  000240E7  4505              || mov hi(AC0), T1
  000240E9  DE6354            add     *AR3+ << #16, AC1
  000240EC  5855              mpyr    T1, AC1
  000240EE  DE6354            add     *AR3+ << #16, AC1
  000240F1  5855              mpyr    T1, AC1
  000240F3  10553F            sfts    AC1, #-1
  000240F6  DE6354            add     *AR3+ << #16, AC1
  000240F9  5855              mpyr    T1, AC1
  000240FB  105502            sfts    AC1, #2
  000240FE  DE6354            add     *AR3+ << #16, AC1
  00024101  101531            sfts    AC1, #-15, AC0
  00024104  4716              || bclr SMUL
  00024106  2241              mov     T0, AC1
  00024108  4762              || bclr FRCT
  0002410A  101310            add     AC1 << #16, AC0
  0002410D  4804              ret
