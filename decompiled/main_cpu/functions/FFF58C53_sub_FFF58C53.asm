; ============================================================================
; Function: sub_FFF58C53
; Address:  0xFFF58C53 - 0xFFF58C5C (size=9 bytes, chunks=1)
; Callers (24):
;   <- 0xFFF4BDA1 (sub_FFF4BD9F) [Code_Near_Call]
;   <- 0xFFF4BDDC (sub_FFF4BDD6) [Code_Near_Call]
;   <- 0xFFF4D24F (sub_FFF4D23C) [Code_Near_Call]
;   <- 0xFFF4D7EB (sub_FFF4D7DF) [Code_Near_Call]
;   <- 0xFFF4D826 (sub_FFF4D826) [Code_Near_Jump]
;   <- 0xFFF4D869 (sub_FFF4D838) [Code_Near_Call]
;   <- 0xFFF4D962 (sub_FFF4D907) [Code_Near_Call]
;   <- 0xFFF4D9AF (sub_FFF4D907) [Code_Near_Call]
;   <- 0xFFF4DA3F (sub_FFF4DA2B) [Code_Near_Call]
;   <- 0xFFF522D2 (sub_FFF522D2) [Code_Near_Call]
;   <- 0xFFF570A4 (sub_FFF57094) [Code_Near_Call]
;   <- 0xFFF5716C (sub_FFF57144) [Code_Near_Call]
;   <- 0xFFF57280 (sub_FFF57275) [Code_Near_Call]
;   <- 0xFFF57369 (sub_FFF57360) [Code_Near_Call]
;   <- 0xFFF573B0 (sub_FFF5739C) [Code_Near_Call]
;   <- 0xFFF5766A (sub_FFF57661) [Code_Near_Call]
;   <- 0xFFF576C3 (sub_FFF576AD) [Code_Near_Call]
;   <- 0xFFF57867 (sub_FFF5785E) [Code_Near_Call]
;   <- 0xFFF5869B (sub_FFF58694) [Code_Near_Call]
;   <- 0xFFF58735 (sub_FFF5872F) [Code_Near_Call]
;   <- 0xFFF587F6 (sub_FFF587F0) [Code_Near_Call]
;   <- 0xFFF5890F (sub_FFF58904) [Code_Near_Call]
;   <- 0xFFF58933 (sub_FFF58922) [Code_Near_Call]
;   <- 0xFFF58C80 (sub_FFF58C80) [Code_Near_Jump]
; ============================================================================

sub_FFF58C53:
  ; XREF IN: 0xFFF4BDA1(Code_Near_Call), 0xFFF4BDDC(Code_Near_Call), 0xFFF4D24F(Code_Near_Call), 0xFFF4D7EB(Code_Near_Call), 0xFFF4D826(Code_Near_Jump), 0xFFF4D869(Code_Near_Call), 0xFFF4D962(Code_Near_Call), 0xFFF4D9AF(Code_Near_Call), ... (+16)
  FFF58C53  FB426C430000      mov.l   #byte_436C, r4  ; XREF OUT: 0x0000436C:byte_436C
  FFF58C59  5C41              movu.w  [r4], r1
  FFF58C5B  02                rts
