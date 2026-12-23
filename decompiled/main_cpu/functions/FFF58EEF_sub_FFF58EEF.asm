; ============================================================================
; Function: sub_FFF58EEF
; Address:  0xFFF58EEF - 0xFFF58F06 (size=23 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5A62C (sub_FFF5A60F) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF59742 (sub_FFF59742) [Code_Near_Jump]
; ============================================================================

sub_FFF58EEF:
  ; XREF IN: 0xFFF5A62C(Code_Near_Call)
  FFF58EEF  FB4299C70000      mov.l   #byte_C799, r4  ; XREF OUT: 0x0000C799:byte_C799
  FFF58EF5  5F22              movu.w  r2, r2
  FFF58EF7  FED245            movu.w  [r2, r4], r5
  FFF58EFA  FB326E430000      mov.l   #byte_436E, r3  ; XREF OUT: 0x0000436E:byte_436E
  FFF58F00  FED532            movu.w  [r5, r3], r2
  FFF58F03  383F08            bra.w   sub_FFF59742  ; XREF OUT: 0xFFF59742:sub_FFF59742
