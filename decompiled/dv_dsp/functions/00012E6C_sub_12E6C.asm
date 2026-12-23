; ============================================================================
; Function: sub_12E6C
; Address:  0x00012E6C - 0x00012E84 (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0x00012E92 (sub_12E84) [Code_Near_Call]
;   <- 0x00015A49 (sub_15A36) [Code_Near_Call]
; ============================================================================

sub_12E6C:
  ; XREF IN: 0x00012E92(Code_Near_Call), 0x00015A49(Code_Near_Call)
  00012E6C  EC31BE003F02      amar    *(#word_7E04), XAR3  ; XREF OUT: 0x00007E04:word_7E04
  00012E72  FB7F00FF          mov     #0FFh, *(AR3-T0B)
  00012E76  FB6D00FF0008      mov     #0FFh, *AR3(#8)
  00012E7C  FB6D00FF0009      mov     #0FFh, *AR3(#9)
  00012E82  4804              ret
