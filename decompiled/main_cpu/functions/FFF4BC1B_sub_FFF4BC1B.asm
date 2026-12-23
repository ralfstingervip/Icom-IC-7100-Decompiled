; ============================================================================
; Function: sub_FFF4BC1B
; Address:  0xFFF4BC1B - 0xFFF4BC2D (size=18 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF381F9 (sub_FFF381F7) [Code_Near_Call]
;   <- 0xFFF382E2 (sub_FFF382E0) [Code_Near_Call]
;   <- 0xFFF4B556 (sub_FFF4B548) [Code_Near_Call]
; ============================================================================

sub_FFF4BC1B:
  ; XREF IN: 0xFFF381F9(Code_Near_Call), 0xFFF382E2(Code_Near_Call), 0xFFF4B556(Code_Near_Call)
  FFF4BC1B  FB421DD60000      mov.l   #byte_D61D, r4  ; XREF OUT: 0x0000D61D:byte_D61D
  FFF4BC21  594548            movu.b  48h[r4], r5
  FFF4BC24  FD78C5F000        tst     #0F0h, r5
  FFF4BC29  FCDB11            scne.l  r1
  FFF4BC2C  02                rts
