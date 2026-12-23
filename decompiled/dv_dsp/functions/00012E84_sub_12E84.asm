; ============================================================================
; Function: sub_12E84
; Address:  0x00012E84 - 0x00012E99 (size=21 bytes, chunks=1)
; Callers (2):
;   <- 0x000138F3 (sub_138F1) [Code_Near_Call]
;   <- 0x000161DF (sub_1619A) [Code_Near_Call]
; Callees (1):
;   -> 0x00012E6C (sub_12E6C) [Code_Near_Call]
; ============================================================================

sub_12E84:
  ; XREF IN: 0x000138F3(Code_Near_Call), 0x000161DF(Code_Near_Call)
  00012E84  4EFF              aadd    #-1, SP
  00012E86  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  00012E8C  0C066F            rpt     #66Fh
  00012E8F  E66300            mov     #0, *AR3+
  00012E92  08FFD7            call    sub_12E6C  ; XREF OUT: 0x00012E6C:sub_12E6C
  00012E95  4E01              aadd    #1, SP
  00012E97  4804              ret
