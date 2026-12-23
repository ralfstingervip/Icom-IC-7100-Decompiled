; ============================================================================
; Function: sub_FFF12663
; Address:  0xFFF12663 - 0xFFF12671 (size=14 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF34C8B (sub_FFF34C79) [Code_Near_Call]
; ============================================================================

sub_FFF12663:
  ; XREF IN: 0xFFF34C8B(Code_Near_Call)
  FFF12663  FB42D0040000      mov.l   #byte_4D0, r4  ; XREF OUT: 0x000004D0:byte_4D0
  FFF12669  B3C5              movu.b  0Eh[r4], r5
  FFF1266B  61D5              cmp     #0Dh, r5
  FFF1266D  FCDB10            sceq.l  r1
  FFF12670  02                rts
