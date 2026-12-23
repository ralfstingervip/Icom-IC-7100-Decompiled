; ============================================================================
; Function: sub_FFF54920
; Address:  0xFFF54920 - 0xFFF54932 (size=18 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF30EA8 (sub_FFF30DE9) [Code_Near_Call]
;   <- 0xFFF3B682 (sub_FFF3B63F) [Code_Near_Call]
;   <- 0xFFF51E6E (sub_FFF51DE2) [Code_Near_Call]
;   <- 0xFFF51E76 (sub_FFF51DE2) [Code_Near_Jump]
;   <- 0xFFF54CA5 (sub_FFF54BD1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF4311E (sub_FFF4311E) [Code_Near_Call]
;   -> 0xFFF43139 (sub_FFF43139) [Code_Near_Jump]
; ============================================================================

sub_FFF54920:
  ; XREF IN: 0xFFF30EA8(Code_Near_Call), 0xFFF3B682(Code_Near_Call), 0xFFF51E6E(Code_Near_Call), 0xFFF51E76(Code_Near_Jump), 0xFFF54CA5(Code_Near_Call)
  FFF54920  05FEE7FE          bsr.a   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF54924  FB427C0F0000      mov.l   #byte_F7C, r4  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF5492A  F9442700          mov.b   #0, 27h[r4]
  FFF5492E  040BE8FE          bra.a   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
