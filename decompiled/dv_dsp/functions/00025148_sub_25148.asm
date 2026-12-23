; ============================================================================
; Function: sub_25148
; Address:  0x00025148 - 0x00025180 (size=56 bytes, chunks=1)
; Callers (2):
;   <- 0x00028D29 (sub_28CF4) [Code_Near_Call]
;   <- 0x00028D34 (sub_28CF4) [Code_Near_Call]
; Callees (1):
;   -> 0x0002B5C0 (sub_2B5C0) [Code_Near_Call]
; ============================================================================

sub_25148:
  ; XREF IN: 0x00028D29(Code_Near_Call), 0x00028D34(Code_Near_Call)
  00025148  50D5              pshboth XAR5
  0002514A  76003858          mov     #38h, T1
  0002514E  EC01DE            amar    *AR0, XAR5
  00025151  3D00              || mov #0, AC0
  00025153  76666648          mov     #6666h, T0
  00025157  FBBD4000          mov     #4000h, *(AR5+T0B)
  0002515B  E6B50E            mov     #0Eh, *(AR5-T1)
  0002515E  FBB300FF          mov     #0FFh, *(AR5+T1)
  00025162  E6A102            mov     #2, *AR5
  00025165  E6BF00            mov     #0, *(AR5-T0B)
  00025168  EBAD080040        mov     AC0, dbl(*AR5(#40h))
  0002516D  8EB98B140808      mov     AC0, dbl(+AR5)
  00025173  6C02B5C0          call    sub_2B5C0  ; XREF OUT: 0x0002B5C0:sub_2B5C0
  00025177  E6ADEE0042        mov     #-12h, *AR5(#42h)
  0002517C  50D4              popboth XAR5
  0002517E  4804              ret
