; ============================================================================
; Function: sub_FFF3EF09
; Address:  0xFFF3EF09 - 0xFFF3EF15 (size=12 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF435FC (sub_FFF435B5) [Code_Near_Call]
;   <- 0xFFF436DB (sub_FFF4361A) [Code_Near_Call]
;   <- 0xFFF4372C (sub_FFF436F6) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF06EED (sub_FFF06EED) [Code_Near_Call]
;   -> 0xFFF06F1B (sub_FFF06F1B) [Code_Near_Call]
;   -> 0xFFF3EF3B (sub_FFF3EF3B) [Code_Near_Jump]
; ============================================================================

sub_FFF3EF09:
  ; XREF IN: 0xFFF435FC(Code_Near_Call), 0xFFF436DB(Code_Near_Call), 0xFFF4372C(Code_Near_Jump)
  FFF3EF09  05E47FFC          bsr.a   sub_FFF06EED  ; XREF OUT: 0xFFF06EED:sub_FFF06EED
  FFF3EF0D  050E80FC          bsr.a   sub_FFF06F1B  ; XREF OUT: 0xFFF06F1B:sub_FFF06F1B
  FFF3EF11  6611              mov.l   #1, r1
  FFF3EF13  2E28              bra.b   sub_FFF3EF3B  ; XREF OUT: 0xFFF3EF3B:sub_FFF3EF3B
