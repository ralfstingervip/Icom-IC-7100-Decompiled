; ============================================================================
; Function: sub_28338
; Address:  0x00028338 - 0x0002835D (size=37 bytes, chunks=1)
; Callers (2):
;   <- 0x0002619D (sub_2613C) [Code_Near_Call]
;   <- 0x00029896 (sub_29717) [Code_Near_Call]
; ============================================================================

sub_28338:
  ; XREF IN: 0x0002619D(Code_Near_Call), 0x00029896(Code_Near_Call)
  00028338  3C2A              mov     #2, AR2
  0002833A  4663              bset    FRCT
  0002833C  5250              mov     T1, hi(AC0)
  0002833E  4717              || bset SMUL
  00028340  1244A0            cmp     T0 < AR2, TC1
  00028343  D32310            mpym    *AR1+, AC0, AC1
  00028346  66E4              bcc     loc_28355, TC1  ; XREF OUT: 0x00028355:loc_28355
  00028348  7C0002A4          sub     #2, T0, AR2
  0002834C  52AC              mov     AR2, CSR
  0002834E  4800              rpt     CSR
  00028350  8D2413            mpym    *AR1+, AC0, AC1
  00028353  BD10              || mov hi(AC1), *AR0+
loc_28355:
  ; XREF IN: 0x00028346(Code_Near_Jump)
  00028355  4616              bclr    SMUL
  00028357  4662              bclr    FRCT
  00028359  BD03              mov     hi(AC1), *AR0+
  0002835B  4804              ret
