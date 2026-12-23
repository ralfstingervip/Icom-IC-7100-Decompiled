; ============================================================================
; Function: sub_FFF3D55A
; Address:  0xFFF3D55A - 0xFFF3D58B (size=49 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF56CCB (sub_FFF56CAC) [Code_Near_Call]
;   <- 0xFFF56DB7 (sub_FFF56CE8) [Code_Near_Call]
; ============================================================================

sub_FFF3D55A:
  ; XREF IN: 0xFFF56CCB(Code_Near_Call), 0xFFF56DB7(Code_Near_Call)
  FFF3D55A  FB42E6C30000      mov.l   #byte_C3E6, r4  ; XREF OUT: 0x0000C3E6:byte_C3E6
  FFF3D560  5845              movu.b  [r4], r5
  FFF3D562  EF12              mov.l   r1, r2
  FFF3D564  6105              cmp     #0, r5
  FFF3D566  2024              beq.b   loc_FFF3D58A  ; XREF OUT: 0xFFF3D58A:loc_FFF3D58A
  FFF3D568  B1C5              movu.b  6[r4], r5
  FFF3D56A  6105              cmp     #0, r5
  FFF3D56C  201E              beq.b   loc_FFF3D58A  ; XREF OUT: 0xFFF3D58A:loc_FFF3D58A
  FFF3D56E  FB422FD90000      mov.l   #byte_D92F, r4  ; XREF OUT: 0x0000D92F:byte_D92F
  FFF3D574  3C4401            mov.b   #1, 4[r4]
  FFF3D577  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF3D57D  FB1234D90000      mov.l   #byte_D934, r1  ; XREF OUT: 0x0000D934:byte_D934
  FFF3D583  6683              mov.l   #8, r3
  FFF3D585  3CD400            mov.b   #0, 14h[r5]
  FFF3D588  7F8F              smovf
loc_FFF3D58A:
  ; XREF IN: 0xFFF3D566(Code_Near_Jump), 0xFFF3D56C(Code_Near_Jump)
  FFF3D58A  02                rts
