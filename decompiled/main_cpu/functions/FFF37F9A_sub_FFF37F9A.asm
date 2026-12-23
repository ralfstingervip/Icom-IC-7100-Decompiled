; ============================================================================
; Function: sub_FFF37F9A
; Address:  0xFFF37F9A - 0xFFF37FCC (size=50 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4DBB2 (sub_FFF4DBB2) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF37F9A:
  ; XREF IN: 0xFFF80260(Data_Offset)
  FFF37F9A  7EA6              push.l  r6
  FFF37F9C  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37FA2  5844              movu.b  [r4], r4
  FFF37FA4  FB5224FEF7FF      mov.l   #unk_FFF7FE24, r5  ; XREF OUT: 0xFFF7FE24:unk_FFF7FE24
  FFF37FAA  751430            mul     #30h, r4 ; '0'
  FFF37FAD  4B45              add     r4, r5
  FFF37FAF  EC54              mov.l   [r5], r4
  FFF37FB1  6626              mov.l   #2, r6
  FFF37FB3  5841              movu.b  [r4], r1
  FFF37FB5  05FD5B01          bsr.a   sub_FFF4DBB2  ; XREF OUT: 0xFFF4DBB2:sub_FFF4DBB2
  FFF37FB9  6101              cmp     #0, r1
  FFF37FBB  1B                bne.s   loc_FFF37FBE  ; XREF OUT: 0xFFF37FBE:loc_FFF37FBE
  FFF37FBC  6646              mov.l   #4, r6
loc_FFF37FBE:
  ; XREF IN: 0xFFF37FBB(Code_Near_Jump)
  FFF37FBE  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF37FC4  3998F5            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF37FC7  EF61              mov.l   r6, r1
  FFF37FC9  3F6601            rtsd    #4, r6-r6
