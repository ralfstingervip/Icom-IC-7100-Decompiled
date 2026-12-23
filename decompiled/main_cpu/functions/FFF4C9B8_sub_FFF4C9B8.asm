; ============================================================================
; Function: sub_FFF4C9B8
; Address:  0xFFF4C9B8 - 0xFFF4C9C2 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF56CBA (sub_FFF56CAC) [Code_Near_Call]
; ============================================================================

sub_FFF4C9B8:
  ; XREF IN: 0xFFF56CBA(Code_Near_Call)
  FFF4C9B8  FB52D6E60000      mov.l   #byte_E6D6, r5  ; XREF OUT: 0x0000E6D6:byte_E6D6
  FFF4C9BE  F1570B            bset    #7, 0Bh[r5].b
  FFF4C9C1  02                rts
