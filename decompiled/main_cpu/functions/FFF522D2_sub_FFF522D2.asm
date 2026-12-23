; ============================================================================
; Function: sub_FFF522D2
; Address:  0xFFF522D2 - 0xFFF522DE (size=12 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF4BA30 (sub_FFF4B9FF) [Code_Near_Call]
;   <- 0xFFF4C45D (sub_FFF4C433) [Code_Near_Call]
;   <- 0xFFF50BFF (sub_FFF50BFB) [Code_Near_Call]
;   <- 0xFFF511AF (sub_FFF511AB) [Code_Near_Call]
;   <- 0xFFF5333D (sub_FFF53336) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF58C53 (sub_FFF58C53) [Code_Near_Call]
; ============================================================================

sub_FFF522D2:
  ; XREF IN: 0xFFF4BA30(Code_Near_Call), 0xFFF4C45D(Code_Near_Call), 0xFFF50BFF(Code_Near_Call), 0xFFF511AF(Code_Near_Call), 0xFFF5333D(Code_Near_Call)
  FFF522D2  05816900          bsr.a   sub_FFF58C53  ; XREF OUT: 0xFFF58C53:sub_FFF58C53
  FFF522D6  76018403          cmp     #384h, r1
  FFF522DA  FCDB13            scltu.l r1
  FFF522DD  02                rts
