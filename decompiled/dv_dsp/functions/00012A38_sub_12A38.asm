; ============================================================================
; Function: sub_12A38
; Address:  0x00012A38 - 0x00012A5F (size=39 bytes, chunks=1)
; Callers (1):
;   <- 0x000147A3 (sub_1473C) [Code_Near_Call]
; Callees (1):
;   -> 0x0000A654 (sub_A654) [Code_Near_Call]
; ============================================================================

sub_12A38:
  ; XREF IN: 0x000147A3(Code_Near_Call)
  00012A38  4EF9              aadd    #-7, SP
  00012A3A  904B              mov     XSP, XAR3
  00012A3C  EC01AE            amar    *AR0, XAR2
  00012A3F  4D05              || rpt #5
  00012A41  C463              mov     T0, *AR3+
  00012A43  9048              mov     XSP, XAR0
  00012A45  EC31BE018000      amar    *(#word_30000), XAR3  ; XREF OUT: 0x00030000:word_30000
  00012A4B  EC319E004F4A      amar    *(#word_9E94), XAR1  ; XREF OUT: 0x00009E94:word_9E94
  00012A51  76008458          mov     #84h, T1
  00012A55  3C64              mov     #6, T0
  00012A57  6C00A654          call    sub_A654  ; XREF OUT: 0x0000A654:sub_A654
  00012A5B  4E07              aadd    #7, SP
  00012A5D  4804              ret
