; ============================================================================
; Function: sub_2B4B1
; Address:  0x0002B4B1 - 0x0002B4D3 (size=34 bytes, chunks=1)
; Callers (2):
;   <- 0x00028664 (sub_285CD) [Code_Near_Call]
;   <- 0x0002922F (sub_291D3) [Code_Near_Call]
; ============================================================================

sub_2B4B1:
  ; XREF IN: 0x00028664(Code_Near_Call), 0x0002922F(Code_Near_Call)
  0002B4B1  5241              mov     T0, hi(AC1)
  0002B4B3  EC31BE010000      amar    *(#sub_20000), XAR3  ; XREF OUT: 0x00020000:sub_20000
  0002B4B9  4451              sfts    AC1, #1
  0002B4BB  5280              mov     AR0, hi(AC0)
  0002B4BD  2601              sub     AC0, AC1
  0002B4BF  90B0              mov     XAR3, AC0
  0002B4C1  2410              add     AC1, AC0
  0002B4C3  4763              || bset FRCT
  0002B4C5  5804              mpy     T1, AC0
  0002B4C7  3DE5              || mov #0Eh, T1
  0002B4C9  2695              sub     AR1, T1
  0002B4CB  5C05              sfts    AC0, T1
  0002B4CD  4404              mov     hi(AC0), T0
  0002B4CF  4662              bclr    FRCT
  0002B4D1  4804              ret
