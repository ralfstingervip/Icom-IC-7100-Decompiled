; ============================================================================
; Function: sub_FFF53466
; Address:  0xFFF53466 - 0xFFF53473 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5324D (sub_FFF53238) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4D474 (sub_FFF4D474) [Code_Near_Jump]
;   -> 0xFFF4D381 (sub_FFF4D381) [Code_Near_Jump]
; ============================================================================

sub_FFF53466:
  ; XREF IN: 0xFFF5324D(Code_Near_Call)
  FFF53466  5B11              movu.b  r1, r1
  FFF53468  6101              cmp     #0, r1
  FFF5346A  15                beq.s   loc_FFF5346F  ; XREF OUT: 0xFFF5346F:loc_FFF5346F
  FFF5346B  0409A0FF          bra.a   sub_FFF4D474  ; XREF OUT: 0xFFF4D474:sub_FFF4D474
loc_FFF5346F:
  ; XREF IN: 0xFFF5346A(Code_Near_Jump)
  FFF5346F  04129FFF          bra.a   sub_FFF4D381  ; XREF OUT: 0xFFF4D381:sub_FFF4D381
