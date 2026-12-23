; ============================================================================
; Function: sub_FFF54CBF
; Address:  0xFFF54CBF - 0xFFF54CC8 (size=9 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF117BA (sub_FFF1178D) [Code_Near_Call]
;   <- 0xFFF118F7 (sub_FFF118F2) [Code_Near_Call]
;   <- 0xFFF30EA3 (sub_FFF30DE9) [Code_Near_Call]
;   <- 0xFFF30F00 (sub_FFF30DE9) [Code_Near_Call]
;   <- 0xFFF30F59 (sub_FFF30F0D) [Code_Near_Call]
;   <- 0xFFF3B67D (sub_FFF3B63F) [Code_Near_Call]
;   <- 0xFFF3C07D (sub_FFF3BF6F) [Code_Near_Call]
;   <- 0xFFF51E69 (sub_FFF51DE2) [Code_Near_Call]
; ============================================================================

sub_FFF54CBF:
  ; XREF IN: 0xFFF117BA(Code_Near_Call), 0xFFF118F7(Code_Near_Call), 0xFFF30EA3(Code_Near_Call), 0xFFF30F00(Code_Near_Call), 0xFFF30F59(Code_Near_Call), 0xFFF3B67D(Code_Near_Call), 0xFFF3C07D(Code_Near_Call), 0xFFF51E69(Code_Near_Call)
  FFF54CBF  FB52EAF10000      mov.l   #byte_F1EA, r5  ; XREF OUT: 0x0000F1EA:byte_F1EA
  FFF54CC5  C351              mov.b   r1, [r5]
  FFF54CC7  02                rts
