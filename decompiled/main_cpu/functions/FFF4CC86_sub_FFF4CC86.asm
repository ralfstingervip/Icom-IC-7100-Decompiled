; ============================================================================
; Function: sub_FFF4CC86
; Address:  0xFFF4CC86 - 0xFFF4CCA9 (size=35 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3424A (sub_FFF341FC) [Code_Near_Call]
;   <- 0xFFF4CEE4 (sub_FFF4CEA3) [Code_Near_Call]
;   <- 0xFFF4CFE6 (sub_FFF4CF29) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF4D1E9 (sub_FFF4D1E9) [Code_Near_Call]
;   -> 0xFFF4D220 (sub_FFF4D220) [Code_Near_Call]
;   -> 0xFFF4D26C (sub_FFF4D26C) [Code_Near_Call]
;   -> 0xFFF4D28F (sub_FFF4D28F) [Code_Near_Call]
;   -> 0xFFF4D82A (sub_FFF4D82A) [Code_Near_Call]
;   -> 0xFFF3EFEA (sub_FFF3EFEA) [Code_Near_Jump]
; ============================================================================

sub_FFF4CC86:
  ; XREF IN: 0xFFF3424A(Code_Near_Call), 0xFFF4CEE4(Code_Near_Call), 0xFFF4CFE6(Code_Near_Call)
  FFF4CC86  6E67              pushm   r6-r7
  FFF4CC88  EF16              mov.l   r1, r6
  FFF4CC8A  6611              mov.l   #1, r1
  FFF4CC8C  EF27              mov.l   r2, r7
  FFF4CC8E  395B05            bsr.w   sub_FFF4D1E9  ; XREF OUT: 0xFFF4D1E9:sub_FFF4D1E9
  FFF4CC91  5B61              movu.b  r6, r1
  FFF4CC93  398D05            bsr.w   sub_FFF4D220  ; XREF OUT: 0xFFF4D220:sub_FFF4D220
  FFF4CC96  6612              mov.l   #1, r2
  FFF4CC98  5F71              movu.w  r7, r1
  FFF4CC9A  39D205            bsr.w   sub_FFF4D26C  ; XREF OUT: 0xFFF4D26C:sub_FFF4D26C
  FFF4CC9D  39F205            bsr.w   sub_FFF4D28F  ; XREF OUT: 0xFFF4D28F:sub_FFF4D28F
  FFF4CCA0  398A0B            bsr.w   sub_FFF4D82A  ; XREF OUT: 0xFFF4D82A:sub_FFF4D82A
  FFF4CCA3  6F67              popm    r6-r7
  FFF4CCA5  044523FF          bra.a   sub_FFF3EFEA  ; XREF OUT: 0xFFF3EFEA:sub_FFF3EFEA
