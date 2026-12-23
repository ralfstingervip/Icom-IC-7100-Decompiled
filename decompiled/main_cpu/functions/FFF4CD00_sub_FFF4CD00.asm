; ============================================================================
; Function: sub_FFF4CD00
; Address:  0xFFF4CD00 - 0xFFF4CD1B (size=27 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4CF10 (sub_FFF4CEA3) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF4D2A1 (sub_FFF4D2A1) [Code_Near_Call]
;   -> 0xFFF4D1E9 (sub_FFF4D1E9) [Code_Near_Call]
;   -> 0xFFF4D28F (sub_FFF4D28F) [Code_Near_Call]
;   -> 0xFFF3EFEA (sub_FFF3EFEA) [Code_Near_Jump]
; ============================================================================

sub_FFF4CD00:
  ; XREF IN: 0xFFF4CF10(Code_Near_Call)
  FFF4CD00  7EA6              push.l  r6
  FFF4CD02  EF16              mov.l   r1, r6
  FFF4CD04  399D05            bsr.w   sub_FFF4D2A1  ; XREF OUT: 0xFFF4D2A1:sub_FFF4D2A1
  FFF4CD07  6683              mov.l   #8, r3
  FFF4CD09  EF62              mov.l   r6, r2
  FFF4CD0B  7F8F              smovf
  FFF4CD0D  6661              mov.l   #6, r1
  FFF4CD0F  39DA04            bsr.w   sub_FFF4D1E9  ; XREF OUT: 0xFFF4D1E9:sub_FFF4D1E9
  FFF4CD12  397D05            bsr.w   sub_FFF4D28F  ; XREF OUT: 0xFFF4D28F:sub_FFF4D28F
  FFF4CD15  7EB6              pop     r6
  FFF4CD17  04D322FF          bra.a   sub_FFF3EFEA  ; XREF OUT: 0xFFF3EFEA:sub_FFF3EFEA
