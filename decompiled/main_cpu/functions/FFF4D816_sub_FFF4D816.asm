; ============================================================================
; Function: sub_FFF4D816
; Address:  0xFFF4D816 - 0xFFF4D822 (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF51E02 (sub_FFF51DE2) [Code_Near_Call]
; ============================================================================

sub_FFF4D816:
  ; XREF IN: 0xFFF51E02(Code_Near_Call)
  FFF4D816  FB2263D00000      mov.l   #byte_D063, r2  ; XREF OUT: 0x0000D063:byte_D063
  FFF4D81C  75433F            mov.l   #3Fh, r3 ; '?'
  FFF4D81F  7F8F              smovf
  FFF4D821  02                rts
