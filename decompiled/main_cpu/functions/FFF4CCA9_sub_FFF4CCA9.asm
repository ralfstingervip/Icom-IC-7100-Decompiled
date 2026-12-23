; ============================================================================
; Function: sub_FFF4CCA9
; Address:  0xFFF4CCA9 - 0xFFF4CCC5 (size=28 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF342EF (sub_FFF342B3) [Code_Near_Call]
;   <- 0xFFF4CCEB (sub_FFF4CCC5) [Code_Near_Call]
;   <- 0xFFF4CFEC (sub_FFF4CF29) [Code_Near_Call]
;   <- 0xFFF4D01A (sub_FFF4CFF7) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF4D1E9 (sub_FFF4D1E9) [Code_Near_Call]
;   -> 0xFFF4D26C (sub_FFF4D26C) [Code_Near_Call]
;   -> 0xFFF4D28F (sub_FFF4D28F) [Code_Near_Call]
;   -> 0xFFF4D82A (sub_FFF4D82A) [Code_Near_Call]
;   -> 0xFFF3EFEA (sub_FFF3EFEA) [Code_Near_Jump]
; ============================================================================

sub_FFF4CCA9:
  ; XREF IN: 0xFFF342EF(Code_Near_Call), 0xFFF4CCEB(Code_Near_Call), 0xFFF4CFEC(Code_Near_Call), 0xFFF4D01A(Code_Near_Call)
  FFF4CCA9  7EA6              push.l  r6
  FFF4CCAB  EF16              mov.l   r1, r6
  FFF4CCAD  6621              mov.l   #2, r1
  FFF4CCAF  393A05            bsr.w   sub_FFF4D1E9  ; XREF OUT: 0xFFF4D1E9:sub_FFF4D1E9
  FFF4CCB2  5B61              movu.b  r6, r1
  FFF4CCB4  6622              mov.l   #2, r2
  FFF4CCB6  39B605            bsr.w   sub_FFF4D26C  ; XREF OUT: 0xFFF4D26C:sub_FFF4D26C
  FFF4CCB9  39D605            bsr.w   sub_FFF4D28F  ; XREF OUT: 0xFFF4D28F:sub_FFF4D28F
  FFF4CCBC  396E0B            bsr.w   sub_FFF4D82A  ; XREF OUT: 0xFFF4D82A:sub_FFF4D82A
  FFF4CCBF  7EB6              pop     r6
  FFF4CCC1  042923FF          bra.a   sub_FFF3EFEA  ; XREF OUT: 0xFFF3EFEA:sub_FFF3EFEA
