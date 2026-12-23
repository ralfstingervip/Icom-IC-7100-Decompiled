; ============================================================================
; Function: sub_FFF44A63
; Address:  0xFFF44A63 - 0xFFF44A6E (size=11 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF499C8 (sub_FFF499A6) [Code_Near_Call]
; ============================================================================

sub_FFF44A63:
  ; XREF IN: 0xFFF499C8(Code_Near_Call)
  FFF44A63  FB426E370000      mov.l   #byte_376E, r4  ; XREF OUT: 0x0000376E:byte_376E
  FFF44A69  F849FFFF          mov.w   #-1, [r4]
  FFF44A6D  02                rts
