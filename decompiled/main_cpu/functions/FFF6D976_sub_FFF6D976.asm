; ============================================================================
; Function: sub_FFF6D976
; Address:  0xFFF6D976 - 0xFFF6D983 (size=13 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF443AD (sub_FFF44368) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6DA05 (sub_FFF6DA05) [Code_Near_Call]
; ============================================================================

sub_FFF6D976:
  ; XREF IN: 0xFFF443AD(Code_Near_Call)
  FFF6D976  398F00            bsr.w   sub_FFF6DA05  ; XREF OUT: 0xFFF6DA05:sub_FFF6DA05
  FFF6D979  FB4243210100      mov.l   #byte_12143, r4  ; XREF OUT: 0x00012143:byte_12143
  FFF6D97F  F84400            mov.b   #0, [r4]
  FFF6D982  02                rts
