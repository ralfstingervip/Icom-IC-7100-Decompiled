; ============================================================================
; Function: sub_FFF6DE3F
; Address:  0xFFF6DE3F - 0xFFF6DE4D (size=14 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF6D4CB (sub_FFF6D3AB) [Code_Near_Call]
;   <- 0xFFF6E83A (sub_FFF6E71A) [Code_Near_Call]
;   <- 0xFFF6F924 (sub_FFF6F81B) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF614C6 (sub_FFF614C6) [Code_Near_Call]
;   -> 0xFFF6E406 (sub_FFF6E406) [Code_Near_Jump]
; ============================================================================

sub_FFF6DE3F:
  ; XREF IN: 0xFFF6D4CB(Code_Near_Call), 0xFFF6E83A(Code_Near_Call), 0xFFF6F924(Code_Near_Call)
  FFF6DE3F  EF23              mov.l   r2, r3
  FFF6DE41  6602              mov.l   #0, r2
  FFF6DE43  058336FF          bsr.a   sub_FFF614C6  ; XREF OUT: 0xFFF614C6:sub_FFF614C6
  FFF6DE47  754246            mov.l   #46h, r2 ; 'F'
  FFF6DE4A  38BC05            bra.w   sub_FFF6E406  ; XREF OUT: 0xFFF6E406:sub_FFF6E406
