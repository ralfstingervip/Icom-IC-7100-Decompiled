; ============================================================================
; Function: sub_FFF64B17
; Address:  0xFFF64B17 - 0xFFF64B1E (size=7 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5ECD7 (sub_FFF5EC97) [Code_Near_Call]
;   <- 0xFFF5F173 (sub_FFF5F01A) [Code_Near_Call]
; ============================================================================

sub_FFF64B17:
  ; XREF IN: 0xFFF5ECD7(Code_Near_Call), 0xFFF5F173(Code_Near_Call)
  FFF64B17  FB1250190000      mov.l   #byte_1950, r1  ; XREF OUT: 0x00001950:byte_1950
  FFF64B1D  02                rts
