; ============================================================================
; Function: sub_FFF4A626
; Address:  0xFFF4A626 - 0xFFF4A62D (size=7 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F449 (sub_FFF6F42F) [Code_Near_Call]
; ============================================================================

sub_FFF4A626:
  ; XREF IN: 0xFFF6F449(Code_Near_Call)
  FFF4A626  FB12B60C0000      mov.l   #byte_CB6, r1  ; XREF OUT: 0x00000CB6:byte_CB6
  FFF4A62C  02                rts
