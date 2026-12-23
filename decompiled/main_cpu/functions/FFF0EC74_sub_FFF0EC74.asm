; ============================================================================
; Function: sub_FFF0EC74
; Address:  0xFFF0EC74 - 0xFFF0EC95 (size=33 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0EE25 (sub_FFF0EC95) [Code_Near_Call]
; ============================================================================

sub_FFF0EC74:
  ; XREF IN: 0xFFF0EE25(Code_Near_Call)
  FFF0EC74  FB22088D0000      mov.l   #byte_8D08, r2  ; XREF OUT: 0x00008D08:byte_8D08
  FFF0EC7A  B12D              movu.b  5[r2], r5
  FFF0EC7C  715401            add     #1, r5, r4
  FFF0EC7F  812C              mov.b   r4, 5[r2]
  FFF0EC81  FB42088D0000      mov.l   #byte_8D08, r4  ; XREF OUT: 0x00008D08:byte_8D08
  FFF0EC87  4B52              add     r5, r2
  FFF0EC89  B14D              movu.b  5[r4], r5
  FFF0EC8B  5821              movu.b  [r2], r1
  FFF0EC8D  6145              cmp     #4, r5
  FFF0EC8F  2305              bltu.b  loc_FFF0EC94  ; XREF OUT: 0xFFF0EC94:loc_FFF0EC94
  FFF0EC91  3C4500            mov.b   #0, 5[r4]
loc_FFF0EC94:
  ; XREF IN: 0xFFF0EC8F(Code_Near_Jump)
  FFF0EC94  02                rts
