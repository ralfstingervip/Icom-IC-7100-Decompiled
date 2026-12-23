; ============================================================================
; Function: sub_FFF6EC05
; Address:  0xFFF6EC05 - 0xFFF6EC0C (size=7 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5ECF7 (sub_FFF5EC97) [Code_Near_Call]
;   <- 0xFFF5F252 (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF63636 (sub_FFF6357E) [Code_Near_Call]
; ============================================================================

sub_FFF6EC05:
  ; XREF IN: 0xFFF5ECF7(Code_Near_Call), 0xFFF5F252(Code_Near_Call), 0xFFF63636(Code_Near_Call)
  FFF6EC05  FB1254270000      mov.l   #byte_2754, r1  ; XREF OUT: 0x00002754:byte_2754
  FFF6EC0B  02                rts
