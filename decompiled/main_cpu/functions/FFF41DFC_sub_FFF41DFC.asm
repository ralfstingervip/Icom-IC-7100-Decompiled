; ============================================================================
; Function: sub_FFF41DFC
; Address:  0xFFF41DFC - 0xFFF41E05 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF41815 (sub_FFF417CD) [Code_Near_Call]
; ============================================================================

sub_FFF41DFC:
  ; XREF IN: 0xFFF41815(Code_Near_Call)
  FFF41DFC  FB5286DA0000      mov.l   #byte_DA86, r5  ; XREF OUT: 0x0000DA86:byte_DA86
  FFF41E02  F05F              bclr    #7, [r5].b
  FFF41E04  02                rts
