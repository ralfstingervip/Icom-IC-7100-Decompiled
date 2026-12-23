; ============================================================================
; Function: sub_FFF0AF44
; Address:  0xFFF0AF44 - 0xFFF0AF57 (size=19 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF214F3 (sub_FFF214F3) [Code_Near_Call]
;   -> 0xFFF0ABDF (sub_FFF0ABDF) [Code_Near_Jump]
; ============================================================================

sub_FFF0AF44:
  ; XREF IN: 0xFFF7D858(Data_Offset)
  FFF0AF44  7EA6              push.l  r6
  FFF0AF46  EF16              mov.l   r1, r6
  FFF0AF48  6601              mov.l   #0, r1
  FFF0AF4A  05A96501          bsr.a   sub_FFF214F3  ; XREF OUT: 0xFFF214F3:sub_FFF214F3
  FFF0AF4E  EF12              mov.l   r1, r2
  FFF0AF50  EF61              mov.l   r6, r1
  FFF0AF52  7EB6              pop     r6
  FFF0AF54  388BFC            bra.w   sub_FFF0ABDF  ; XREF OUT: 0xFFF0ABDF:sub_FFF0ABDF
