; ============================================================================
; Function: sub_FFF4D28F
; Address:  0xFFF4D28F - 0xFFF4D29D (size=14 bytes, chunks=1)
; Callers (12):
;   <- 0xFFF4CC7C (sub_FFF4CC77) [Code_Near_Call]
;   <- 0xFFF4CC9D (sub_FFF4CC86) [Code_Near_Call]
;   <- 0xFFF4CCB9 (sub_FFF4CCA9) [Code_Near_Call]
;   <- 0xFFF4CCF6 (sub_FFF4CCC5) [Code_Near_Call]
;   <- 0xFFF4CD12 (sub_FFF4CD00) [Code_Near_Call]
;   <- 0xFFF4CFD1 (sub_FFF4CF29) [Code_Near_Call]
;   <- 0xFFF4D02A (sub_FFF4CFF7) [Code_Near_Call]
;   <- 0xFFF4D344 (sub_FFF4D2B3) [Code_Near_Call]
;   <- 0xFFF4D9C2 (sub_FFF4D907) [Code_Near_Call]
;   <- 0xFFF4DA21 (sub_FFF4D9CC) [Code_Near_Call]
;   <- 0xFFF4DA81 (sub_FFF4DA2B) [Code_Near_Call]
;   <- 0xFFF4DBE0 (sub_FFF4DBB2) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF5A839 (sub_FFF5A839) [Code_Near_Call]
;   -> 0xFFF57469 (sub_FFF57469) [Code_Near_Call]
;   -> 0xFFF3D9D0 (sub_FFF3D9D0) [Code_Near_Jump]
; ============================================================================

sub_FFF4D28F:
  ; XREF IN: 0xFFF4CC7C(Code_Near_Call), 0xFFF4CC9D(Code_Near_Call), 0xFFF4CCB9(Code_Near_Call), 0xFFF4CCF6(Code_Near_Call), 0xFFF4CD12(Code_Near_Call), 0xFFF4CFD1(Code_Near_Call), 0xFFF4D02A(Code_Near_Call), 0xFFF4D344(Code_Near_Call), ... (+4)
  FFF4D28F  6601              mov.l   #0, r1
  FFF4D291  05A8D500          bsr.a   sub_FFF5A839  ; XREF OUT: 0xFFF5A839:sub_FFF5A839
  FFF4D295  05D4A100          bsr.a   sub_FFF57469  ; XREF OUT: 0xFFF57469:sub_FFF57469
  FFF4D299  043707FF          bra.a   sub_FFF3D9D0  ; XREF OUT: 0xFFF3D9D0:sub_FFF3D9D0
