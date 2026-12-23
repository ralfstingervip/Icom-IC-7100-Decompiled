; ============================================================================
; Function: sub_FFF260C0
; Address:  0xFFF260C0 - 0xFFF260D3 (size=19 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF48792 (sub_FFF4877B) [Code_Near_Call]
;   <- 0xFFF487B6 (sub_FFF4877B) [Code_Near_Call]
; ============================================================================

sub_FFF260C0:
  ; XREF IN: 0xFFF48792(Code_Near_Call), 0xFFF487B6(Code_Near_Call)
  FFF260C0  FB4201AF0000      mov.l   #byte_AF01, r4  ; XREF OUT: 0x0000AF01:byte_AF01
  FFF260C6  F84400            mov.b   #0, [r4]
  FFF260C9  FB4242DA0000      mov.l   #byte_DA42, r4  ; XREF OUT: 0x0000DA42:byte_DA42
  FFF260CF  F844AF            mov.b   #-51h, [r4]
  FFF260D2  02                rts
