; ============================================================================
; Function: sub_FFF6FE31
; Address:  0xFFF6FE31 - 0xFFF6FE38 (size=7 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5ED07 (sub_FFF5EC97) [Code_Near_Call]
;   <- 0xFFF5F26C (sub_FFF5F1C9) [Code_Near_Call]
;   <- 0xFFF6367D (sub_FFF6357E) [Code_Near_Call]
; ============================================================================

sub_FFF6FE31:
  ; XREF IN: 0xFFF5ED07(Code_Near_Call), 0xFFF5F26C(Code_Near_Call), 0xFFF6367D(Code_Near_Call)
  FFF6FE31  FB12702B0000      mov.l   #byte_2B70, r1  ; XREF OUT: 0x00002B70:byte_2B70
  FFF6FE37  02                rts
