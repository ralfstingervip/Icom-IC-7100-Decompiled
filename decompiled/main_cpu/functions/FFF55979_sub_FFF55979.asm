; ============================================================================
; Function: sub_FFF55979
; Address:  0xFFF55979 - 0xFFF55997 (size=30 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF348D4 (sub_FFF348C8) [Code_Near_Call]
;   <- 0xFFF34907 (sub_FFF348E3) [Code_Near_Call]
; ============================================================================

sub_FFF55979:
  ; XREF IN: 0xFFF348D4(Code_Near_Call), 0xFFF34907(Code_Near_Call)
  FFF55979  5B11              movu.b  r1, r1
  FFF5597B  6605              mov.l   #0, r5
  FFF5597D  6101              cmp     #0, r1
  FFF5597F  210F              bne.b   loc_FFF5598E  ; XREF OUT: 0xFFF5598E:loc_FFF5598E
  FFF55981  FB427CF20000      mov.l   #byte_F27C, r4  ; XREF OUT: 0x0000F27C:byte_F27C
  FFF55987  5B22              movu.b  r2, r2
  FFF55989  FEC245            movu.b  [r2, r4], r5
  FFF5598C  6215              add     #1, r5
loc_FFF5598E:
  ; XREF IN: 0xFFF5597F(Code_Near_Jump)
  FFF5598E  FB421AF20000      mov.l   #byte_F21A, r4  ; XREF OUT: 0x0000F21A:byte_F21A
  FFF55994  804D              mov.b   r5, 1[r4]
  FFF55996  02                rts
