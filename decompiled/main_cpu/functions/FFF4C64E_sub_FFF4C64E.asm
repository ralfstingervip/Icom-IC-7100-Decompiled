; ============================================================================
; Function: sub_FFF4C64E
; Address:  0xFFF4C64E - 0xFFF4C65B (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B839 (sub_FFF3B80F) [Code_Near_Call]
; ============================================================================

sub_FFF4C64E:
  ; XREF IN: 0xFFF3B839(Code_Near_Call)
  FFF4C64E  FB42243B0000      mov.l   #byte_3B24, r4  ; XREF OUT: 0x00003B24:byte_3B24
  FFF4C654  3C4401            mov.b   #1, 4[r4]
  FFF4C657  F84600            mov.l   #0, [r4]
  FFF4C65A  02                rts
