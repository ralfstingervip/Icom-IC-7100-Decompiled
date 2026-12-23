; ============================================================================
; Function: sub_11C2A
; Address:  0x00011C2A - 0x00011C37 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0x000139F9 (sub_139DA) [Code_Near_Call]
; ============================================================================

sub_11C2A:
  ; XREF IN: 0x000139F9(Code_Near_Call)
  00011C2A  EC31BE0045D7      amar    *(#word_8BAE), XAR3  ; XREF OUT: 0x00008BAE:word_8BAE
  00011C30  4C28              rpt     #28h
  00011C32  806414            mov     *AR3+, *AR0+
  00011C35  4804              ret
