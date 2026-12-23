; ============================================================================
; Function: sub_FFF12680
; Address:  0xFFF12680 - 0xFFF1268F (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF19770 (sub_FFF19765) [Code_Near_Call]
; ============================================================================

sub_FFF12680:
  ; XREF IN: 0xFFF19770(Code_Near_Call)
  FFF12680  FB42D0040000      mov.l   #byte_4D0, r4  ; XREF OUT: 0x000004D0:byte_4D0
  FFF12686  594547            movu.b  47h[r4], r5
  FFF12689  6105              cmp     #0, r5
  FFF1268B  FCDB1A            scgt.l  r1
  FFF1268E  02                rts
