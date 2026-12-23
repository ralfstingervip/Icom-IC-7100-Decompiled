; ============================================================================
; Function: sub_FFF3D08A
; Address:  0xFFF3D08A - 0xFFF3D0BA (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3D001 (sub_FFF3CFD6) [Code_Near_Call]
; ============================================================================

sub_FFF3D08A:
  ; XREF IN: 0xFFF3D001(Code_Near_Call)
  FFF3D08A  FB5223D90000      mov.l   #byte_D923, r5  ; XREF OUT: 0x0000D923:byte_D923
  FFF3D090  5854              movu.b  [r5], r4
  FFF3D092  EF13              mov.l   r1, r3
  FFF3D094  6601              mov.l   #0, r1
  FFF3D096  6104              cmp     #0, r4
  FFF3D098  2021              beq.b   loc_FFF3D0B9  ; XREF OUT: 0xFFF3D0B9:loc_FFF3D0B9
  FFF3D09A  FB1224D90000      mov.l   #byte_D924, r1  ; XREF OUT: 0x0000D924:byte_D924
  FFF3D0A0  5812              movu.b  [r1], r2
  FFF3D0A2  6014              sub     #1, r4
  FFF3D0A4  4B23              add     r2, r3
  FFF3D0A6  C354              mov.b   r4, [r5]
  FFF3D0A8  5B44              movu.b  r4, r4
  FFF3D0AA  5B35              movu.b  r3, r5
  FFF3D0AC  4754              cmp     r5, r4
  FFF3D0AE  2809              bge.b   loc_FFF3D0B7  ; XREF OUT: 0xFFF3D0B7:loc_FFF3D0B7
  FFF3D0B0  6102              cmp     #0, r2
  FFF3D0B2  15                beq.s   loc_FFF3D0B7  ; XREF OUT: 0xFFF3D0B7:loc_FFF3D0B7
  FFF3D0B3  6012              sub     #1, r2
  FFF3D0B5  C312              mov.b   r2, [r1]
loc_FFF3D0B7:
  ; XREF IN: 0xFFF3D0AE(Code_Near_Jump), 0xFFF3D0B2(Code_Near_Jump)
  FFF3D0B7  6611              mov.l   #1, r1
loc_FFF3D0B9:
  ; XREF IN: 0xFFF3D098(Code_Near_Jump)
  FFF3D0B9  02                rts
