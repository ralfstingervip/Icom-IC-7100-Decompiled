; ============================================================================
; Function: sub_2B624
; Address:  0x0002B624 - 0x0002B62F (size=11 bytes, chunks=1)
; Callers (6):
;   <- 0x00023D8E (sub_23CEF) [Code_Near_Call]
;   <- 0x00023D9A (sub_23CEF) [Code_Near_Call]
;   <- 0x000266C8 (sub_2668F) [Code_Near_Call]
;   <- 0x0002671F (sub_2668F) [Code_Near_Call]
;   <- 0x000267C2 (sub_26766) [Code_Near_Call]
;   <- 0x0002A0C0 (sub_2A0A7) [Code_Near_Call]
; ============================================================================

sub_2B624:
  ; XREF IN: 0x00023D8E(Code_Near_Call), 0x00023D9A(Code_Near_Call), 0x000266C8(Code_Near_Call), 0x0002671F(Code_Near_Call), 0x000267C2(Code_Near_Call), 0x0002A0C0(Code_Near_Call)
  0002B624  3C12              mov     #1, AC2
  0002B626  5CA1              sfts    AC2, T0
  0002B628  4212              sub     #1, AC2
  0002B62A  100A80            bcnt    AC0, AC2, TC1, T0
  0002B62D  4804              ret
