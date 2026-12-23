; ============================================================================
; Function: sub_FFF6A9DF
; Address:  0xFFF6A9DF - 0xFFF6A9F6 (size=23 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF6A9A6 (sub_FFF6A9A6) [Code_Near_Call]
; ============================================================================

sub_FFF6A9DF:
  ; XREF IN: 0xFFF6AF15(Data_Offset), 0xFFF6AF3D(Data_Offset), 0xFFF6AFA9(Data_Offset)
  FFF6A9DF  7EA6              push.l  r6
  FFF6A9E1  FB42C48A0000      mov.l   #byte_8AC4, r4  ; XREF OUT: 0x00008AC4:byte_8AC4
  FFF6A9E7  F84401            mov.b   #1, [r4]
  FFF6A9EA  EF16              mov.l   r1, r6
  FFF6A9EC  39BAFF            bsr.w   sub_FFF6A9A6  ; XREF OUT: 0xFFF6A9A6:sub_FFF6A9A6
  FFF6A9EF  C361              mov.b   r1, [r6]
  FFF6A9F1  6641              mov.l   #4, r1
  FFF6A9F3  3F6601            rtsd    #4, r6-r6
