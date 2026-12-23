; ============================================================================
; Function: sub_FFF57E9A
; Address:  0xFFF57E9A - 0xFFF57EA9 (size=15 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4E669 (sub_FFF4E661) [Code_Near_Call]
; ============================================================================

sub_FFF57E9A:
  ; XREF IN: 0xFFF4E669(Code_Near_Call)
  FFF57E9A  FB327C120000      mov.l   #byte_127C, r3  ; XREF OUT: 0x0000127C:byte_127C
  FFF57EA0  5834              movu.b  [r3], r4
  FFF57EA2  453401            cmp     1[r3], r4
  FFF57EA5  FCDB11            scne.l  r1
  FFF57EA8  02                rts
