; ============================================================================
; Function: sub_FFF1FF91
; Address:  0xFFF1FF91 - 0xFFF1FFB3 (size=34 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1F914 (sub_FFF1F914) [Code_Near_Call]
; ============================================================================

sub_FFF1FF91:
  ; XREF IN: 0xFFF7F80C(Data_Offset)
  FFF1FF91  7EA6              push.l  r6
  FFF1FF93  FB22C4FFF1FF      mov.l   #sub_FFF1FFC4, r2  ; XREF OUT: 0xFFF1FFC4:sub_FFF1FFC4
  FFF1FF99  FB12B3FFF1FF      mov.l   #sub_FFF1FFB3, r1  ; XREF OUT: 0xFFF1FFB3:sub_FFF1FFB3
  FFF1FF9F  FB3EFFFF00        mov.l   #byte_FFFF, r3  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF1FFA4  3970F9            bsr.w   sub_FFF1F914  ; XREF OUT: 0xFFF1F914:sub_FFF1F914
  FFF1FFA7  6616              mov.l   #1, r6
  FFF1FFA9  6101              cmp     #0, r1
  FFF1FFAB  1B                bne.s   loc_FFF1FFAE  ; XREF OUT: 0xFFF1FFAE:loc_FFF1FFAE
  FFF1FFAC  6626              mov.l   #2, r6
loc_FFF1FFAE:
  ; XREF IN: 0xFFF1FFAB(Code_Near_Jump)
  FFF1FFAE  EF61              mov.l   r6, r1
  FFF1FFB0  3F6601            rtsd    #4, r6-r6
