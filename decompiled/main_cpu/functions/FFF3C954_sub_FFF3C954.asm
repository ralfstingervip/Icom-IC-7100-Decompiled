; ============================================================================
; Function: sub_FFF3C954
; Address:  0xFFF3C954 - 0xFFF3C971 (size=29 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4D0E7 (sub_FFF4D0E7) [Code_Near_Call]
; ============================================================================

sub_FFF3C954:
  ; XREF IN: 0xFFF86D94(Data_Offset)
  FFF3C954  6E67              pushm   r6-r7
  FFF3C956  6606              mov.l   #0, r6
  FFF3C958  EF17              mov.l   r1, r7
  FFF3C95A  EF61              mov.l   r6, r1
  FFF3C95C  058B0701          bsr.a   sub_FFF4D0E7  ; XREF OUT: 0xFFF4D0E7:sub_FFF4D0E7
  FFF3C960  6101              cmp     #0, r1
  FFF3C962  1F                bne.s   loc_FFF3C969  ; XREF OUT: 0xFFF3C969:loc_FFF3C969
  FFF3C963  F87402            mov.b   #2, [r7]
  FFF3C966  6616              mov.l   #1, r6
  FFF3C968  0C                bra.s   loc_FFF3C96C  ; XREF OUT: 0xFFF3C96C:loc_FFF3C96C
loc_FFF3C969:
  ; XREF IN: 0xFFF3C962(Code_Near_Jump)
  FFF3C969  F87401            mov.b   #1, [r7]
loc_FFF3C96C:
  ; XREF IN: 0xFFF3C968(Code_Near_Jump)
  FFF3C96C  EF61              mov.l   r6, r1
  FFF3C96E  3F6702            rtsd    #8, r6-r7
