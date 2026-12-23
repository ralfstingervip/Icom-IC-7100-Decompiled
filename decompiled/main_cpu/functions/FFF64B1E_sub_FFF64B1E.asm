; ============================================================================
; Function: sub_FFF64B1E
; Address:  0xFFF64B1E - 0xFFF64B25 (size=7 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF5E3A9 (sub_FFF5E2CC) [Code_Near_Call]
;   <- 0xFFF5ECC7 (sub_FFF5EC97) [Code_Near_Call]
;   <- 0xFFF5F09B (sub_FFF5F01A) [Code_Near_Call]
; ============================================================================

sub_FFF64B1E:
  ; XREF IN: 0xFFF5E3A9(Code_Near_Call), 0xFFF5ECC7(Code_Near_Call), 0xFFF5F09B(Code_Near_Call)
  FFF64B1E  FB1254190000      mov.l   #byte_1954, r1  ; XREF OUT: 0x00001954:byte_1954
  FFF64B24  02                rts
