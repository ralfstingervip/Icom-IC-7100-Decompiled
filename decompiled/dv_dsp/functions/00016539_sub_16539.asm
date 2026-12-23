; ============================================================================
; Function: sub_16539
; Address:  0x00016539 - 0x0001655A (size=33 bytes, chunks=1)
; Callers (2):
;   <- 0x00012E64 (sub_12E62) [Code_Near_Call]
;   <- 0x000138F6 (sub_138F1) [Code_Near_Call]
; Callees (1):
;   -> 0x00016A9A (sub_16A9A) [Code_Near_Call]
; ============================================================================

sub_16539:
  ; XREF IN: 0x00012E64(Code_Near_Call), 0x000138F6(Code_Near_Call)
  00016539  4EFF              aadd    #-1, SP
  0001653B  EC31BE002DFB      amar    *(#word_5BF6), XAR3  ; XREF OUT: 0x00005BF6:word_5BF6
  00016541  0C1106            rpt     #1106h
  00016544  E66300            mov     #0, *AR3+
  00016547  6C016A9A          call    sub_16A9A  ; XREF OUT: 0x00016A9A:sub_16A9A
  0001654B  A9511C0A          mov     port(#1C0Ah), AR1
  0001654F  EC1E92            bclr    @0Fh, AR1
  00016552  C9511C0A          mov     AR1, port(#1C0Ah)
  00016556  4E01              aadd    #1, SP
  00016558  4804              ret
