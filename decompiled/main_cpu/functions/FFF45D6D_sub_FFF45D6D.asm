; ============================================================================
; Function: sub_FFF45D6D
; Address:  0xFFF45D6D - 0xFFF45D76 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B872 (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF45D6D:
  ; XREF IN: 0xFFF1B872(Code_Near_Call)
  FFF45D6D  FB42CFDB0000      mov.l   #byte_DBCF, r4  ; XREF OUT: 0x0000DBCF:byte_DBCF
  FFF45D73  5841              movu.b  [r4], r1
  FFF45D75  02                rts
