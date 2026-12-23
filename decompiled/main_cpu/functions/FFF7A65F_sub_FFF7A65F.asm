; ============================================================================
; Function: sub_FFF7A65F
; Address:  0xFFF7A65F - 0xFFF7A668 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF7A6C9 (sub_FFF7A680) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF796FC (sub_FFF796FC) [Code_Near_Call]
; ============================================================================

sub_FFF7A65F:
  ; XREF IN: 0xFFF7A6C9(Code_Near_Call)
  FFF7A65F  62C1              add     #0Ch, r1
  FFF7A661  059BF0FF          bsr.a   sub_FFF796FC  ; XREF OUT: 0xFFF796FC:sub_FFF796FC
  FFF7A665  6601              mov.l   #0, r1
  FFF7A667  02                rts
