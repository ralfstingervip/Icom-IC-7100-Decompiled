; ============================================================================
; Function: sub_FFF6DE71
; Address:  0xFFF6DE71 - 0xFFF6DE7B (size=10 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF6D638 (sub_FFF6D59D) [Code_Near_Call]
;   <- 0xFFF6DDC3 (sub_FFF6DDA4) [Code_Near_Call]
;   <- 0xFFF6E9A1 (sub_FFF6E90C) [Code_Near_Call]
;   <- 0xFFF6FB29 (sub_FFF6F9FF) [Code_Near_Call]
;   <- 0xFFF6FBE0 (sub_FFF6FB92) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6171E (sub_FFF6171E) [Code_Near_Call]
;   -> 0xFFF6E406 (sub_FFF6E406) [Code_Near_Jump]
; ============================================================================

sub_FFF6DE71:
  ; XREF IN: 0xFFF6D638(Code_Near_Call), 0xFFF6DDC3(Code_Near_Call), 0xFFF6E9A1(Code_Near_Call), 0xFFF6FB29(Code_Near_Call), 0xFFF6FBE0(Code_Near_Call)
  FFF6DE71  05AD38FF          bsr.a   sub_FFF6171E  ; XREF OUT: 0xFFF6171E:sub_FFF6171E
  FFF6DE75  754246            mov.l   #46h, r2 ; 'F'
  FFF6DE78  388E05            bra.w   sub_FFF6E406  ; XREF OUT: 0xFFF6E406:sub_FFF6E406
