; ============================================================================
; Function: sub_FFF0AEE4
; Address:  0xFFF0AEE4 - 0xFFF0AEFC (size=24 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF10D4C (sub_FFF10D4C) [Code_Near_Call]
;   -> 0xFFF0730B (sub_FFF0730B) [Code_Near_Call]
;   -> 0xFFF0ABDF (sub_FFF0ABDF) [Code_Near_Jump]
; ============================================================================

sub_FFF0AEE4:
  ; XREF IN: 0xFFF7D7E8(Data_Offset)
  FFF0AEE4  7EA6              push.l  r6
  FFF0AEE6  EF16              mov.l   r1, r6
  FFF0AEE8  05645E00          bsr.a   sub_FFF10D4C  ; XREF OUT: 0xFFF10D4C:sub_FFF10D4C
  FFF0AEEC  66F3              mov.l   #0Fh, r3
  FFF0AEEE  6602              mov.l   #0, r2
  FFF0AEF0  391BC4            bsr.w   sub_FFF0730B  ; XREF OUT: 0xFFF0730B:sub_FFF0730B
  FFF0AEF3  EF12              mov.l   r1, r2
  FFF0AEF5  EF61              mov.l   r6, r1
  FFF0AEF7  7EB6              pop     r6
  FFF0AEF9  38E6FC            bra.w   sub_FFF0ABDF  ; XREF OUT: 0xFFF0ABDF:sub_FFF0ABDF
