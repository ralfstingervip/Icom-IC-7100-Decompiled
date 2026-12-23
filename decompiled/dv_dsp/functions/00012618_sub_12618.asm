; ============================================================================
; Function: sub_12618
; Address:  0x00012618 - 0x00012646 (size=46 bytes, chunks=1)
; Callers (2):
;   <- 0x000136BA (sub_133B3) [Code_Near_Call]
;   <- 0x0001371F (sub_133B3) [Code_Near_Call]
; Callees (2):
;   -> 0x00014E58 (sub_14E58) [Code_Near_Call]
;   -> 0x00014425 (sub_14425) [Code_Near_Call]
; ============================================================================

sub_12618:
  ; XREF IN: 0x000136BA(Code_Near_Call), 0x0001371F(Code_Near_Call)
  00012618  4EFF              aadd    #-1, SP
  0001261A  EC31BE01838E      amar    *(#word_3071C), XAR3  ; XREF OUT: 0x0003071C:word_3071C
  00012620  0C07D8            rpt     #7D8h
  00012623  E66300            mov     #0, *AR3+
  00012626  6C014E58          call    sub_14E58  ; XREF OUT: 0x00014E58:sub_14E58
  0001262A  6C014425          call    sub_14425  ; XREF OUT: 0x00014425:sub_14425
  0001262E  46B3              bset    INTM
  00012630  20                nop
  00012631  20                nop
  00012632  20                nop
  00012633  20                nop
  00012634  20                nop
  00012635  A9511C0A          mov     port(#1C0Ah), AR1
  00012639  EC1890            bset    @0Ch, AR1
  0001263C  C9511C0A          mov     AR1, port(#1C0Ah)
  00012640  46B2              bclr    INTM
  00012642  4E01              aadd    #1, SP
  00012644  4804              ret
