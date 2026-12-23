; ============================================================================
; Function: sub_FFF4D7B3
; Address:  0xFFF4D7B3 - 0xFFF4D7BF (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF51E0E (sub_FFF51DE2) [Code_Near_Call]
; ============================================================================

sub_FFF4D7B3:
  ; XREF IN: 0xFFF51E0E(Code_Near_Call)
  FFF4D7B3  FB22B7D00000      mov.l   #byte_D0B7, r2  ; XREF OUT: 0x0000D0B7:byte_D0B7
  FFF4D7B9  75433F            mov.l   #3Fh, r3 ; '?'
  FFF4D7BC  7F8F              smovf
  FFF4D7BE  02                rts
