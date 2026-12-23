; ============================================================================
; Function: sub_FFF57C8E
; Address:  0xFFF57C8E - 0xFFF57C99 (size=11 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF57CA3 (sub_FFF57C99) [Code_Near_Call]
;   <- 0xFFF57CBC (sub_FFF584E1) [Code_Near_Call]
;   <- 0xFFF57D6A (sub_FFF57D52) [Code_Near_Call]
; ============================================================================

sub_FFF57C8E:
  ; XREF IN: 0xFFF57CA3(Code_Near_Call), 0xFFF57CBC(Code_Near_Call), 0xFFF57D6A(Code_Near_Call)
  FFF57C8E  6211              add     #1, r1
  FFF57C90  5B11              movu.b  r1, r1
  FFF57C92  6161              cmp     #6, r1
  FFF57C94  2904              blt.b   loc_FFF57C98  ; XREF OUT: 0xFFF57C98:loc_FFF57C98
  FFF57C96  6601              mov.l   #0, r1
loc_FFF57C98:
  ; XREF IN: 0xFFF57C94(Code_Near_Jump)
  FFF57C98  02                rts
