; ============================================================================
; Function: sub_FFF3D9DE
; Address:  0xFFF3D9DE - 0xFFF3DA0B (size=45 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF1E1D3 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E1D8 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF1E258 (sub_FFF1E125) [Code_Near_Call]
;   <- 0xFFF210AA (sub_FFF21097) [Code_Near_Call]
;   <- 0xFFF210D8 (sub_FFF210C1) [Code_Near_Call]
;   <- 0xFFF41B8B (sub_FFF4184B) [Code_Near_Call]
;   <- 0xFFF41C37 (sub_FFF4184B) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3DA0B (sub_FFF3DA0B) [Code_Near_Call]
; ============================================================================

sub_FFF3D9DE:
  ; XREF IN: 0xFFF1E1D3(Code_Near_Call), 0xFFF1E1D8(Code_Near_Call), 0xFFF1E258(Code_Near_Call), 0xFFF210AA(Code_Near_Call), 0xFFF210D8(Code_Near_Call), 0xFFF41B8B(Code_Near_Call), 0xFFF41C37(Code_Near_Call)
  FFF3D9DE  FB422FD90000      mov.l   #byte_D92F, r4  ; XREF OUT: 0x0000D92F:byte_D92F
  FFF3D9E4  B0CD              movu.b  3[r4], r5
  FFF3D9E6  6601              mov.l   #0, r1
  FFF3D9E8  6105              cmp     #0, r5
  FFF3D9EA  16                beq.s   loc_FFF3D9F0  ; XREF OUT: 0xFFF3D9F0:loc_FFF3D9F0
  FFF3D9EB  3C4300            mov.b   #0, 3[r4]
  FFF3D9EE  6611              mov.l   #1, r1
loc_FFF3D9F0:
  ; XREF IN: 0xFFF3D9EA(Code_Near_Jump)
  FFF3D9F0  B145              movu.b  4[r4], r5
  FFF3D9F2  6105              cmp     #0, r5
  FFF3D9F4  16                beq.s   loc_FFF3D9FA  ; XREF OUT: 0xFFF3D9FA:loc_FFF3D9FA
  FFF3D9F5  3C4400            mov.b   #0, 4[r4]
  FFF3D9F8  6611              mov.l   #1, r1
loc_FFF3D9FA:
  ; XREF IN: 0xFFF3D9F4(Code_Near_Jump)
  FFF3D9FA  FB42B2360000      mov.l   #byte_36B2, r4  ; XREF OUT: 0x000036B2:byte_36B2
  FFF3DA00  B0C5              movu.b  2[r4], r5
  FFF3DA02  6105              cmp     #0, r5
  FFF3DA04  16                beq.s   loc_FFF3DA0A  ; XREF OUT: 0xFFF3DA0A:loc_FFF3DA0A
  FFF3DA05  390600            bsr.w   sub_FFF3DA0B  ; XREF OUT: 0xFFF3DA0B:sub_FFF3DA0B
  FFF3DA08  6611              mov.l   #1, r1
loc_FFF3DA0A:
  ; XREF IN: 0xFFF3DA04(Code_Near_Jump)
  FFF3DA0A  02                rts
