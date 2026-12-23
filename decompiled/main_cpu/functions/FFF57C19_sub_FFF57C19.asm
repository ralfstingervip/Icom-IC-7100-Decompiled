; ============================================================================
; Function: sub_FFF57C19
; Address:  0xFFF57C19 - 0xFFF57C2E (size=21 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF582E9 (sub_FFF582CB) [Code_Near_Call]
;   <- 0xFFF58346 (sub_FFF58328) [Code_Near_Call]
;   <- 0xFFF5839F (sub_FFF58381) [Code_Near_Call]
;   <- 0xFFF584A4 (sub_FFF5842A) [Code_Near_Call]
;   <- 0xFFF58517 (sub_FFF5850B) [Code_Near_Call]
;   <- 0xFFF59026 (sub_FFF5901C) [Code_Near_Call]
; ============================================================================

sub_FFF57C19:
  ; XREF IN: 0xFFF582E9(Code_Near_Call), 0xFFF58346(Code_Near_Call), 0xFFF5839F(Code_Near_Call), 0xFFF584A4(Code_Near_Call), 0xFFF58517(Code_Near_Call), 0xFFF59026(Code_Near_Call)
  FFF57C19  5B11              movu.b  r1, r1
  FFF57C1B  6151              cmp     #5, r1
  FFF57C1D  2810              bge.b   loc_FFF57C2D  ; XREF OUT: 0xFFF57C2D:loc_FFF57C2D
  FFF57C1F  FB421CF70000      mov.l   #byte_F71C, r4  ; XREF OUT: 0x0000F71C:byte_F71C
  FFF57C25  4B14              add     r1, r4
  FFF57C27  5845              movu.b  [r4], r5
  FFF57C29  6215              add     #1, r5
  FFF57C2B  C345              mov.b   r5, [r4]
loc_FFF57C2D:
  ; XREF IN: 0xFFF57C1D(Code_Near_Jump)
  FFF57C2D  02                rts
