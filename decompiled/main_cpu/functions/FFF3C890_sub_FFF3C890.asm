; ============================================================================
; Function: sub_FFF3C890
; Address:  0xFFF3C890 - 0xFFF3C8B7 (size=39 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4D14F (sub_FFF4D14F) [Code_Near_Call]
;   -> 0xFFF5AE91 (sub_FFF5AE91) [Code_Near_Call]
; ============================================================================

sub_FFF3C890:
  ; XREF IN: 0xFFF86D34(Data_Offset)
  FFF3C890  6E67              pushm   r6-r7
  FFF3C892  EF17              mov.l   r1, r7
  FFF3C894  05BB0801          bsr.a   sub_FFF4D14F  ; XREF OUT: 0xFFF4D14F:sub_FFF4D14F
  FFF3C898  6606              mov.l   #0, r6
  FFF3C89A  6101              cmp     #0, r1
  FFF3C89C  1C                bne.s   loc_FFF3C8A0  ; XREF OUT: 0xFFF3C8A0:loc_FFF3C8A0
  FFF3C89D  6611              mov.l   #1, r1
  FFF3C89F  0B                bra.s   loc_FFF3C8A2  ; XREF OUT: 0xFFF3C8A2:loc_FFF3C8A2
loc_FFF3C8A0:
  ; XREF IN: 0xFFF3C89C(Code_Near_Jump)
  FFF3C8A0  6601              mov.l   #0, r1
loc_FFF3C8A2:
  ; XREF IN: 0xFFF3C89F(Code_Near_Jump)
  FFF3C8A2  05EFE501          bsr.a   sub_FFF5AE91  ; XREF OUT: 0xFFF5AE91:sub_FFF5AE91
  FFF3C8A6  6101              cmp     #0, r1
  FFF3C8A8  1F                bne.s   loc_FFF3C8AF  ; XREF OUT: 0xFFF3C8AF:loc_FFF3C8AF
  FFF3C8A9  F87402            mov.b   #2, [r7]
  FFF3C8AC  6616              mov.l   #1, r6
  FFF3C8AE  0C                bra.s   loc_FFF3C8B2  ; XREF OUT: 0xFFF3C8B2:loc_FFF3C8B2
loc_FFF3C8AF:
  ; XREF IN: 0xFFF3C8A8(Code_Near_Jump)
  FFF3C8AF  F87401            mov.b   #1, [r7]
loc_FFF3C8B2:
  ; XREF IN: 0xFFF3C8AE(Code_Near_Jump)
  FFF3C8B2  EF61              mov.l   r6, r1
  FFF3C8B4  3F6702            rtsd    #8, r6-r7
