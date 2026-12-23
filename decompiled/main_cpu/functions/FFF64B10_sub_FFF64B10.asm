; ============================================================================
; Function: sub_FFF64B10
; Address:  0xFFF64B10 - 0xFFF64B17 (size=7 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF5E396 (sub_FFF5E2CC) [Code_Near_Call]
;   <- 0xFFF5E39D (sub_FFF5E2CC) [Code_Near_Call]
;   <- 0xFFF5ECBF (sub_FFF5EC97) [Code_Near_Call]
;   <- 0xFFF5F0A3 (sub_FFF5F01A) [Code_Near_Call]
; ============================================================================

sub_FFF64B10:
  ; XREF IN: 0xFFF5E396(Code_Near_Call), 0xFFF5E39D(Code_Near_Call), 0xFFF5ECBF(Code_Near_Call), 0xFFF5F0A3(Code_Near_Call)
  FFF64B10  FB1294190000      mov.l   #byte_1994, r1  ; XREF OUT: 0x00001994:byte_1994
  FFF64B16  02                rts
