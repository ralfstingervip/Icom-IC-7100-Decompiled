; ============================================================================
; Function: sub_11C37
; Address:  0x00011C37 - 0x00011C50 (size=25 bytes, chunks=1)
; Callers (3):
;   <- 0x00011D53 (sub_11D2F) [Code_Near_Call]
;   <- 0x00011E16 (sub_11E14) [Code_Near_Call]
;   <- 0x00011E78 (sub_11E4A) [Code_Near_Call]
; ============================================================================

sub_11C37:
  ; XREF IN: 0x00011D53(Code_Near_Call), 0x00011E16(Code_Near_Call), 0x00011E78(Code_Near_Call)
  00011C37  EC31BE005194      amar    *(#word_A328), XAR3  ; XREF OUT: 0x0000A328:word_A328
  00011C3D  EC31AE0045AE      amar    *(#word_8B5C), XAR2  ; XREF OUT: 0x00008B5C:word_8B5C
  00011C43  4C28              rpt     #28h
  00011C45  806514            mov     *AR3+, *AR2+
  00011C48  E631000047A2      mov     #0, *(#word_8F44)  ; XREF OUT: 0x00008F44:word_8F44
  00011C4E  4804              ret
