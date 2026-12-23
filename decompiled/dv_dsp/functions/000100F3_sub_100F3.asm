; ============================================================================
; Function: sub_100F3
; Address:  0x000100F3 - 0x00010106 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0x00013A64 (sub_13A3D) [Code_Near_Call]
; ============================================================================

sub_100F3:
  ; XREF IN: 0x00013A64(Code_Near_Call)
  000100F3  EC31BE004728      amar    *(#word_8E50), XAR3  ; XREF OUT: 0x00008E50:word_8E50
  000100F9  4C0B              rpt     #0Bh
  000100FB  806414            mov     *AR3+, *AR0+
  000100FE  E631020047A5      mov     #2, *(#word_8F4A)  ; XREF OUT: 0x00008F4A:word_8F4A
  00010104  4804              ret
