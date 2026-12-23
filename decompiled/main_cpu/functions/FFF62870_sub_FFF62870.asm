; ============================================================================
; Function: sub_FFF62870
; Address:  0xFFF62870 - 0xFFF62879 (size=9 bytes, chunks=1)
; Callers (10):
;   <- 0xFFF62A4B (sub_FFF628F9) [Code_Near_Call]
;   <- 0xFFF62ABC (sub_FFF628F9) [Code_Near_Call]
;   <- 0xFFF62CB1 (sub_FFF62B00) [Code_Near_Call]
;   <- 0xFFF62D34 (sub_FFF62B00) [Code_Near_Call]
;   <- 0xFFF63B8E (sub_FFF63AAA) [Code_Near_Call]
;   <- 0xFFF64181 (sub_FFF64167) [Code_Near_Call]
;   <- 0xFFF6435D (sub_FFF641EA) [Code_Near_Call]
;   <- 0xFFF64882 (sub_FFF64871) [Code_Near_Call]
;   <- 0xFFF64994 (sub_FFF64968) [Code_Near_Call]
;   <- 0xFFF649CC (sub_FFF649B2) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6158E (sub_FFF6158E) [Code_Near_Call]
;   -> 0xFFF62817 (sub_FFF62817) [Code_Near_Jump]
; ============================================================================

sub_FFF62870:
  ; XREF IN: 0xFFF62A4B(Code_Near_Call), 0xFFF62ABC(Code_Near_Call), 0xFFF62CB1(Code_Near_Call), 0xFFF62D34(Code_Near_Call), 0xFFF63B8E(Code_Near_Call), 0xFFF64181(Code_Near_Call), 0xFFF6435D(Code_Near_Call), 0xFFF64882(Code_Near_Call), ... (+2)
  FFF62870  051EEDFF          bsr.a   sub_FFF6158E  ; XREF OUT: 0xFFF6158E:sub_FFF6158E
  FFF62874  754246            mov.l   #46h, r2 ; 'F'
  FFF62877  2EA0              bra.b   sub_FFF62817  ; XREF OUT: 0xFFF62817:sub_FFF62817
