; ============================================================================
; Function: sub_FFF4A634
; Address:  0xFFF4A634 - 0xFFF4A63D (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F461 (sub_FFF6F42F) [Code_Near_Call]
; ============================================================================

sub_FFF4A634:
  ; XREF IN: 0xFFF6F461(Code_Near_Call)
  FFF4A634  FB42B40C0000      mov.l   #byte_CB4, r4  ; XREF OUT: 0x00000CB4:byte_CB4
  FFF4A63A  A8C9              mov.l   0Ch[r4], r1
  FFF4A63C  02                rts
