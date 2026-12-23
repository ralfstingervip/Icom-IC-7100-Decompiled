; ============================================================================
; Function: sub_FFF6FE38
; Address:  0xFFF6FE38 - 0xFFF6FE3F (size=7 bytes, chunks=1)
; Callers (6):
;   <- 0xFFF5ED01 (sub_FFF5EC97) [Code_Near_Call]
;   <- 0xFFF5ED11 (sub_FFF5EC97) [Code_Near_Call]
;   <- 0xFFF5F272 (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF5F29F (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF63656 (sub_FFF6357E) [Code_Near_Call]
;   <- 0xFFF63683 (sub_FFF6357E) [Code_Near_Call]
; ============================================================================

sub_FFF6FE38:
  ; XREF IN: 0xFFF5ED01(Code_Near_Call), 0xFFF5ED11(Code_Near_Call), 0xFFF5F272(Code_Near_Call), 0xFFF5F29F(Code_Near_Call), 0xFFF63656(Code_Near_Call), 0xFFF63683(Code_Near_Call)
  FFF6FE38  FB12302B0000      mov.l   #byte_2B30, r1  ; XREF OUT: 0x00002B30:byte_2B30
  FFF6FE3E  02                rts
