; ============================================================================
; Function: sub_FFF3920F
; Address:  0xFFF3920F - 0xFFF3923E (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23399 (sub_FFF2338B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3AA45 (sub_FFF3AA45) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF3920F:
  ; XREF IN: 0xFFF23399(Code_Near_Call), 0xFFF8172C(Data_Offset), 0xFFF8175C(Data_Offset), 0xFFF8178C(Data_Offset)
  FFF3920F  7EA6              push.l  r6
  FFF39211  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF39217  5844              movu.b  [r4], r4
  FFF39219  FB5224FEF7FF      mov.l   #unk_FFF7FE24, r5  ; XREF OUT: 0xFFF7FE24:unk_FFF7FE24
  FFF3921F  751430            mul     #30h, r4 ; '0'
  FFF39222  4B45              add     r4, r5
  FFF39224  EC54              mov.l   [r5], r4
  FFF39226  EF16              mov.l   r1, r6
  FFF39228  5841              movu.b  [r4], r1
  FFF3922A  051B1800          bsr.a   sub_FFF3AA45  ; XREF OUT: 0xFFF3AA45:sub_FFF3AA45
  FFF3922E  C361              mov.b   r1, [r6]
  FFF39230  FB123A74F3FF      mov.l   #sub_FFF3743A, r1  ; XREF OUT: 0xFFF3743A:sub_FFF3743A
  FFF39236  3926E3            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF39239  6611              mov.l   #1, r1
  FFF3923B  3F6601            rtsd    #4, r6-r6
