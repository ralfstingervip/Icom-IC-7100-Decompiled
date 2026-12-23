; ============================================================================
; Function: sub_FFF46395
; Address:  0xFFF46395 - 0xFFF463A8 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF44E6D (sub_FFF44E47) [Code_Near_Call]
; ============================================================================

sub_FFF46395:
  ; XREF IN: 0xFFF44E6D(Code_Near_Call)
  FFF46395  FB42B7DC0000      mov.l   #byte_DCB7, r4  ; XREF OUT: 0x0000DCB7:byte_DCB7
  FFF4639B  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF463A1  F84400            mov.b   #0, [r4]
  FFF463A4  3C5600            mov.b   #0, 6[r5]
  FFF463A7  02                rts
