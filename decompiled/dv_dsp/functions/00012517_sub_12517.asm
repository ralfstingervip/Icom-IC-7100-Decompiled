; ============================================================================
; Function: sub_12517
; Address:  0x00012517 - 0x00012548 (size=49 bytes, chunks=1)
; Callers (2):
;   <- 0x0001369C (sub_133B3) [Code_Near_Call]
;   <- 0x000136FD (sub_133B3) [Code_Near_Call]
; Callees (1):
;   -> 0x00014466 (sub_14466) [Code_Near_Call]
; ============================================================================

sub_12517:
  ; XREF IN: 0x0001369C(Code_Near_Call), 0x000136FD(Code_Near_Call)
  00012517  4EFF              aadd    #-1, SP
  00012519  46B3              bset    INTM
  0001251B  20                nop
  0001251C  20                nop
  0001251D  20                nop
  0001251E  20                nop
  0001251F  20                nop
  00012520  A9511C0A          mov     port(#1C0Ah), AR1
  00012524  EC1892            bclr    @0Ch, AR1
  00012527  C9511C0A          mov     AR1, port(#1C0Ah)
  0001252B  46B2              bclr    INTM
  0001252D  A931004A2C        mov     *(#word_9458), AR1  ; XREF OUT: 0x00009458:word_9458
  00012532  6219              bcc     loc_12538, AR1 != #0  ; XREF OUT: 0x00012538:loc_12538
  00012534  6C014466          call    sub_14466  ; XREF OUT: 0x00014466:sub_14466
loc_12538:
  ; XREF IN: 0x00012532(Code_Near_Jump)
  00012538  EC31BE01838E      amar    *(#word_3071C), XAR3  ; XREF OUT: 0x0003071C:word_3071C
  0001253E  0C07D8            rpt     #7D8h
  00012541  E66300            mov     #0, *AR3+
  00012544  4E01              aadd    #1, SP
  00012546  4804              ret
