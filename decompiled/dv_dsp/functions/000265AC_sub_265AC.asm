; ============================================================================
; Function: sub_265AC
; Address:  0x000265AC - 0x000265EF (size=67 bytes, chunks=1)
; Callers (1):
;   <- 0x0002318E (sub_23159) [Code_Near_Call]
; ============================================================================

sub_265AC:
  ; XREF IN: 0x0002318E(Code_Near_Call)
  000265AC  10553A            sfts    AC1, #-6
  000265AF  10550A            sfts    AC1, #10
  000265B2  3211              abs     AC1
  000265B4  4414              mov     hi(AC1), T0
  000265B6  11C710            || sftl AC0, #16, AC3
  000265B9  EC31BE00C65A      amar    *(#word_18CB4), XAR3  ; XREF OUT: 0x00018CB4:word_18CB4
  000265BF  7B000194          add     #1, T0, AR1
  000265C3  A56B              mov     *AR3(T0), T1
  000265C5  115710            || sftl AC1, #16
  000265C8  7D01FF49          and     #1FFh, AR1, T0
  000265CC  5352              || mov T1, hi(AC2)
  000265CE  5696              mas     T1, AC1, AC2
  000265D0  D26B21            macm    *AR3(T0), AC1, AC2
  000265D3  7500012F          mov     #1 << #15, AC2
  000265D7  4524              || mov hi(AC2), T0
  000265D9  2642              sub     T0, AC2
  000265DB  10A50F            sfts    AC2, #15
  000265DE  4424              mov     hi(AC2), T0
  000265E0  2302              || mov AC0, AC2
  000265E2  5830              mpy     T0, AC3, AC0
  000265E4  4663              bset    FRCT
  000265E6  110531            || sfts AC0, #-15
  000265E9  5620              mac     AC2, T0, AC0, AC0
  000265EB  4762              || bclr FRCT
  000265ED  4804              ret
