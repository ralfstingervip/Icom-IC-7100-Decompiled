; ============================================================================
; Function: sub_FFF0730B
; Address:  0xFFF0730B - 0xFFF07324 (size=25 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF0AEF0 (sub_FFF0AEE4) [Code_Near_Call]
;   <- 0xFFF0AF17 (sub_FFF0AEFC) [Code_Near_Call]
;   <- 0xFFF0AFB6 (sub_FFF0AF57) [Code_Near_Call]
; ============================================================================

sub_FFF0730B:
  ; XREF IN: 0xFFF0AEF0(Code_Near_Call), 0xFFF0AF17(Code_Near_Call), 0xFFF0AFB6(Code_Near_Call)
  FFF0730B  5B22              movu.b  r2, r2
  FFF0730D  5B15              movu.b  r1, r5
  FFF0730F  4325              sub     r2, r5
  FFF07311  6C85              shll    #8, r5
  FFF07313  5B33              movu.b  r3, r3
  FFF07315  72518000          add     #80h, r5, r1
  FFF07319  713501            add     #1, r3, r5
  FFF0731C  4325              sub     r2, r5
  FFF0731E  FC2751            divu    r5, r1
  FFF07321  5B11              movu.b  r1, r1
  FFF07323  02                rts
