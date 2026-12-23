; ============================================================================
; Function: sub_FFF6BCCA
; Address:  0xFFF6BCCA - 0xFFF6BCCE (size=4 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1FCE9 (sub_FFF1FCB0) [Code_Near_Call]
;   <- 0xFFF69761 (sub_FFF69424) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF660C9 (sub_FFF660C9) [Code_Near_Jump]
; ============================================================================

sub_FFF6BCCA:
  ; XREF IN: 0xFFF1FCE9(Code_Near_Call), 0xFFF69761(Code_Near_Call)
  FFF6BCCA  04FFA3FF          bra.a   sub_FFF660C9  ; XREF OUT: 0xFFF660C9:sub_FFF660C9
