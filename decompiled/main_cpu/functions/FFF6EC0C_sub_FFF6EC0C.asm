; ============================================================================
; Function: sub_FFF6EC0C
; Address:  0xFFF6EC0C - 0xFFF6EC13 (size=7 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5ECF1 (sub_FFF5EC97) [Code_Near_Call]
;   <- 0xFFF5F258 (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF6363C (sub_FFF6357E) [Code_Near_Call]
; ============================================================================

sub_FFF6EC0C:
  ; XREF IN: 0xFFF5ECF1(Code_Near_Call), 0xFFF5F258(Code_Near_Call), 0xFFF6363C(Code_Near_Call)
  FFF6EC0C  FB1218270000      mov.l   #byte_2718, r1  ; XREF OUT: 0x00002718:byte_2718
  FFF6EC12  02                rts
