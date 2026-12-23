; ============================================================================
; Function: sub_FFF44A6E
; Address:  0xFFF44A6E - 0xFFF44A77 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF499EC (sub_FFF499A6) [Code_Near_Call]
; ============================================================================

sub_FFF44A6E:
  ; XREF IN: 0xFFF499EC(Code_Near_Call)
  FFF44A6E  FB426E370000      mov.l   #byte_376E, r4  ; XREF OUT: 0x0000376E:byte_376E
  FFF44A74  5C41              movu.w  [r4], r1
  FFF44A76  02                rts
