; ============================================================================
; Function: sub_FFF4D283
; Address:  0xFFF4D283 - 0xFFF4D28F (size=12 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF4CF5F (sub_FFF4CF29) [Code_Near_Call]
;   <- 0xFFF4D60A (sub_FFF4D5EF) [Code_Near_Call]
;   <- 0xFFF50D8A (sub_FFF50D34) [Code_Near_Call]
;   <- 0xFFF50EB0 (sub_FFF50E1C) [Code_Near_Call]
;   <- 0xFFF51BF0 (sub_FFF51BA8) [Code_Near_Call]
;   <- 0xFFF51C41 (sub_FFF51C15) [Code_Near_Call]
;   <- 0xFFF51C92 (sub_FFF51C67) [Code_Near_Call]
;   <- 0xFFF51D27 (sub_FFF51CB3) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF58D65 (sub_FFF58D65) [Code_Near_Call]
; ============================================================================

sub_FFF4D283:
  ; XREF IN: 0xFFF4CF5F(Code_Near_Call), 0xFFF4D60A(Code_Near_Call), 0xFFF50D8A(Code_Near_Call), 0xFFF50EB0(Code_Near_Call), 0xFFF51BF0(Code_Near_Call), 0xFFF51C41(Code_Near_Call), 0xFFF51C92(Code_Near_Call), 0xFFF51D27(Code_Near_Call)
  FFF4D283  5F11              movu.w  r1, r1
  FFF4D285  05E0BA00          bsr.a   sub_FFF58D65  ; XREF OUT: 0xFFF58D65:sub_FFF58D65
  FFF4D289  6101              cmp     #0, r1
  FFF4D28B  FCDB11            scne.l  r1
  FFF4D28E  02                rts
