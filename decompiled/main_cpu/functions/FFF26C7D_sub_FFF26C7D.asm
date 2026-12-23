; ============================================================================
; Function: sub_FFF26C7D
; Address:  0xFFF26C7D - 0xFFF26C8B (size=14 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF26C28 (sub_FFF26C28) [Code_Near_Call]
;   -> 0xFFF26C04 (sub_FFF26C04) [Code_Near_Jump]
; ============================================================================

sub_FFF26C7D:
  ; XREF IN: 0xFFF846AC(Data_Offset)
  FFF26C7D  7EA6              push.l  r6
  FFF26C7F  EF16              mov.l   r1, r6
  FFF26C81  39A7FF            bsr.w   sub_FFF26C28  ; XREF OUT: 0xFFF26C28:sub_FFF26C28
  FFF26C84  EF61              mov.l   r6, r1
  FFF26C86  7EB6              pop     r6
  FFF26C88  387CFF            bra.w   sub_FFF26C04  ; XREF OUT: 0xFFF26C04:sub_FFF26C04
