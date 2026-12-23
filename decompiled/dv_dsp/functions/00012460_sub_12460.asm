; ============================================================================
; Function: sub_12460
; Address:  0x00012460 - 0x00012482 (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0x00013727 (sub_133B3) [Code_Near_Call]
; ============================================================================

sub_12460:
  ; XREF IN: 0x00013727(Code_Near_Call)
  00012460  EC31BE01838E      amar    *(#word_3071C), XAR3  ; XREF OUT: 0x0003071C:word_3071C
  00012466  0C07D8            rpt     #7D8h
  00012469  E66300            mov     #0, *AR3+
  0001246C  46B3              bset    INTM
  0001246E  20                nop
  0001246F  20                nop
  00012470  20                nop
  00012471  20                nop
  00012472  20                nop
  00012473  A9511C0A          mov     port(#1C0Ah), AR1
  00012477  EC1890            bset    @0Ch, AR1
  0001247A  C9511C0A          mov     AR1, port(#1C0Ah)
  0001247E  46B2              bclr    INTM
  00012480  4804              ret
