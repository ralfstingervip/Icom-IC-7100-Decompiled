; ============================================================================
; Function: sub_FFF3C775
; Address:  0xFFF3C775 - 0xFFF3C790 (size=27 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF4D226 (sub_FFF4D226) [Code_Near_Call]
; ============================================================================

sub_FFF3C775:
  ; XREF IN: 0xFFF86B84(Data_Offset)
  FFF3C775  6E67              pushm   r6-r7
  FFF3C777  EF17              mov.l   r1, r7
  FFF3C779  05AD0A01          bsr.a   sub_FFF4D226  ; XREF OUT: 0xFFF4D226:sub_FFF4D226
  FFF3C77D  6606              mov.l   #0, r6
  FFF3C77F  6101              cmp     #0, r1
  FFF3C781  1F                bne.s   loc_FFF3C788  ; XREF OUT: 0xFFF3C788:loc_FFF3C788
  FFF3C782  F87402            mov.b   #2, [r7]
  FFF3C785  6616              mov.l   #1, r6
  FFF3C787  0C                bra.s   loc_FFF3C78B  ; XREF OUT: 0xFFF3C78B:loc_FFF3C78B
loc_FFF3C788:
  ; XREF IN: 0xFFF3C781(Code_Near_Jump)
  FFF3C788  F87401            mov.b   #1, [r7]
loc_FFF3C78B:
  ; XREF IN: 0xFFF3C787(Code_Near_Jump)
  FFF3C78B  EF61              mov.l   r6, r1
  FFF3C78D  3F6702            rtsd    #8, r6-r7
