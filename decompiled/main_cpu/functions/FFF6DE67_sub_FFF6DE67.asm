; ============================================================================
; Function: sub_FFF6DE67
; Address:  0xFFF6DE67 - 0xFFF6DE71 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6DDB0 (sub_FFF6DDA4) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF615DE (sub_FFF615DE) [Code_Near_Call]
;   -> 0xFFF6E406 (sub_FFF6E406) [Code_Near_Jump]
; ============================================================================

sub_FFF6DE67:
  ; XREF IN: 0xFFF6DDB0(Code_Near_Call)
  FFF6DE67  057737FF          bsr.a   sub_FFF615DE  ; XREF OUT: 0xFFF615DE:sub_FFF615DE
  FFF6DE6B  754246            mov.l   #46h, r2 ; 'F'
  FFF6DE6E  389805            bra.w   sub_FFF6E406  ; XREF OUT: 0xFFF6E406:sub_FFF6E406
