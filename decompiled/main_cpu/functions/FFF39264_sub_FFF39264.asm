; ============================================================================
; Function: sub_FFF39264
; Address:  0xFFF39264 - 0xFFF39293 (size=47 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF14307 (sub_FFF14307) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF39264:
  ; XREF IN: 0xFFF80E2C(Data_Offset), 0xFFF80E5C(Data_Offset), 0xFFF80E8C(Data_Offset), 0xFFF80EBC(Data_Offset), 0xFFF80EEC(Data_Offset), 0xFFF80F1C(Data_Offset), 0xFFF80F4C(Data_Offset), 0xFFF80F7C(Data_Offset), ... (+8)
  FFF39264  7EA6              push.l  r6
  FFF39266  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF3926C  5844              movu.b  [r4], r4
  FFF3926E  FB5224FEF7FF      mov.l   #unk_FFF7FE24, r5  ; XREF OUT: 0xFFF7FE24:unk_FFF7FE24
  FFF39274  751430            mul     #30h, r4 ; '0'
  FFF39277  4B45              add     r4, r5
  FFF39279  EC54              mov.l   [r5], r4
  FFF3927B  EF16              mov.l   r1, r6
  FFF3927D  5841              movu.b  [r4], r1
  FFF3927F  0588B0FD          bsr.a   sub_FFF14307  ; XREF OUT: 0xFFF14307:sub_FFF14307
  FFF39283  C361              mov.b   r1, [r6]
  FFF39285  FB125D92F3FF      mov.l   #sub_FFF3925D, r1  ; XREF OUT: 0xFFF3925D:sub_FFF3925D
  FFF3928B  39D1E2            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF3928E  6611              mov.l   #1, r1
  FFF39290  3F6601            rtsd    #4, r6-r6
