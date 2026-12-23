; ============================================================================
; Function: sub_FFF3EFEA
; Address:  0xFFF3EFEA - 0xFFF3EFF7 (size=13 bytes, chunks=1)
; Callers (12):
;   <- 0xFFF4CBB5 (sub_FFF4CB7D) [Code_Near_Call]
;   <- 0xFFF4CC82 (sub_FFF4CC77) [Code_Near_Jump]
;   <- 0xFFF4CCA5 (sub_FFF4CC86) [Code_Near_Jump]
;   <- 0xFFF4CCC1 (sub_FFF4CCA9) [Code_Near_Jump]
;   <- 0xFFF4CCF9 (sub_FFF4CCC5) [Code_Near_Call]
;   <- 0xFFF4CD17 (sub_FFF4CD00) [Code_Near_Jump]
;   <- 0xFFF4CFD4 (sub_FFF4CF29) [Code_Near_Call]
;   <- 0xFFF4D030 (sub_FFF4CFF7) [Code_Near_Call]
;   <- 0xFFF4D35A (sub_FFF4D2B3) [Code_Near_Call]
;   <- 0xFFF4DBE3 (sub_FFF4DBB2) [Code_Near_Call]
;   <- 0xFFF56CB6 (sub_FFF56CAC) [Code_Near_Call]
;   <- 0xFFF56CD8 (sub_FFF56CD2) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF4CA6D (sub_FFF4CA6D) [Code_Near_Call]
;   -> 0xFFF3EEFF (sub_FFF3EEFF) [Code_Near_Jump]
; ============================================================================

sub_FFF3EFEA:
  ; XREF IN: 0xFFF4CBB5(Code_Near_Call), 0xFFF4CC82(Code_Near_Jump), 0xFFF4CCA5(Code_Near_Jump), 0xFFF4CCC1(Code_Near_Jump), 0xFFF4CCF9(Code_Near_Call), 0xFFF4CD17(Code_Near_Jump), 0xFFF4CFD4(Code_Near_Call), 0xFFF4D030(Code_Near_Call), ... (+4)
  FFF3EFEA  394AF9            bsr.w   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF3EFED  3925FA            bsr.w   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF3EFF0  057DDA00          bsr.a   sub_FFF4CA6D  ; XREF OUT: 0xFFF4CA6D:sub_FFF4CA6D
  FFF3EFF4  380BFF            bra.w   sub_FFF3EEFF  ; XREF OUT: 0xFFF3EEFF:sub_FFF3EEFF
