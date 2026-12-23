; ============================================================================
; Function: sub_FFF1B444
; Address:  0xFFF1B444 - 0xFFF1B47B (size=55 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF161E6 (sub_FFF161C6) [Code_Near_Call]
;   <- 0xFFF2C0A2 (sub_FFF2C025) [Code_Near_Call]
; ============================================================================

sub_FFF1B444:
  ; XREF IN: 0xFFF161E6(Code_Near_Call), 0xFFF2C0A2(Code_Near_Call)
  FFF1B444  5F11              movu.w  r1, r1
  FFF1B446  5F22              movu.w  r2, r2
  FFF1B448  5F33              movu.w  r3, r3
  FFF1B44A  EF15              mov.l   r1, r5
  FFF1B44C  6104              cmp     #0, r4
  FFF1B44E  2017              beq.b   loc_FFF1B465  ; XREF OUT: 0xFFF1B465:loc_FFF1B465
  FFF1B450  6211              add     #1, r1
  FFF1B452  5F11              movu.w  r1, r1
  FFF1B454  4751              cmp     r5, r1
  FFF1B456  2906              blt.b   loc_FFF1B45C  ; XREF OUT: 0xFFF1B45C:loc_FFF1B45C
  FFF1B458  4731              cmp     r3, r1
  FFF1B45A  2B04              ble.b   loc_FFF1B45E  ; XREF OUT: 0xFFF1B45E:loc_FFF1B45E
loc_FFF1B45C:
  ; XREF IN: 0xFFF1B456(Code_Near_Jump)
  FFF1B45C  EF31              mov.l   r3, r1
loc_FFF1B45E:
  ; XREF IN: 0xFFF1B45A(Code_Near_Jump)
  FFF1B45E  5F11              movu.w  r1, r1
  FFF1B460  FC1321            max     r2, r1
  FFF1B463  2E15              bra.b   loc_FFF1B478  ; XREF OUT: 0xFFF1B478:loc_FFF1B478
loc_FFF1B465:
  ; XREF IN: 0xFFF1B44E(Code_Near_Jump)
  FFF1B465  6011              sub     #1, r1
  FFF1B467  5F11              movu.w  r1, r1
  FFF1B469  4751              cmp     r5, r1
  FFF1B46B  2A06              bgt.b   loc_FFF1B471  ; XREF OUT: 0xFFF1B471:loc_FFF1B471
  FFF1B46D  4721              cmp     r2, r1
  FFF1B46F  2804              bge.b   loc_FFF1B473  ; XREF OUT: 0xFFF1B473:loc_FFF1B473
loc_FFF1B471:
  ; XREF IN: 0xFFF1B46B(Code_Near_Jump)
  FFF1B471  EF21              mov.l   r2, r1
loc_FFF1B473:
  ; XREF IN: 0xFFF1B46F(Code_Near_Jump)
  FFF1B473  5F11              movu.w  r1, r1
  FFF1B475  FC1731            min     r3, r1
loc_FFF1B478:
  ; XREF IN: 0xFFF1B463(Code_Near_Jump)
  FFF1B478  5F11              movu.w  r1, r1
  FFF1B47A  02                rts
