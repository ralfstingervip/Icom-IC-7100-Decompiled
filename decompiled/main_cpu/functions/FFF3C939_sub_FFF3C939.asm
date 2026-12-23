; ============================================================================
; Function: sub_FFF3C939
; Address:  0xFFF3C939 - 0xFFF3C954 (size=27 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4D14F (sub_FFF4D14F) [Code_Near_Call]
; ============================================================================

sub_FFF3C939:
  ; XREF IN: 0xFFF870DC(Data_Offset)
  FFF3C939  6E67              pushm   r6-r7
  FFF3C93B  EF17              mov.l   r1, r7
  FFF3C93D  05120801          bsr.a   sub_FFF4D14F  ; XREF OUT: 0xFFF4D14F:sub_FFF4D14F
  FFF3C941  6616              mov.l   #1, r6
  FFF3C943  6101              cmp     #0, r1
  FFF3C945  1D                bne.s   loc_FFF3C94A  ; XREF OUT: 0xFFF3C94A:loc_FFF3C94A
  FFF3C946  F87402            mov.b   #2, [r7]
  FFF3C949  0E                bra.s   loc_FFF3C94F  ; XREF OUT: 0xFFF3C94F:loc_FFF3C94F
loc_FFF3C94A:
  ; XREF IN: 0xFFF3C945(Code_Near_Jump)
  FFF3C94A  F87401            mov.b   #1, [r7]
  FFF3C94D  6606              mov.l   #0, r6
loc_FFF3C94F:
  ; XREF IN: 0xFFF3C949(Code_Near_Jump)
  FFF3C94F  EF61              mov.l   r6, r1
  FFF3C951  3F6702            rtsd    #8, r6-r7
