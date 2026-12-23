; ============================================================================
; Function: sub_FFF6EBFA
; Address:  0xFFF6EBFA - 0xFFF6EC05 (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF635A2 (sub_FFF6357E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6EC13 (sub_FFF6EC13) [Code_Near_Jump]
; ============================================================================

sub_FFF6EBFA:
  ; XREF IN: 0xFFF635A2(Code_Near_Call)
  FFF6EBFA  FB4254270000      mov.l   #byte_2754, r4  ; XREF OUT: 0x00002754:byte_2754
  FFF6EC00  F84601            mov.l   #1, [r4]
  FFF6EC03  2E10              bra.b   sub_FFF6EC13  ; XREF OUT: 0xFFF6EC13:sub_FFF6EC13
