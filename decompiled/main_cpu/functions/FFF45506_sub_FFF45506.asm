; ============================================================================
; Function: sub_FFF45506
; Address:  0xFFF45506 - 0xFFF4550F (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF44246 (sub_FFF44226) [Code_Near_Call]
;   <- 0xFFF447FF (sub_FFF44799) [Code_Near_Call]
; ============================================================================

sub_FFF45506:
  ; XREF IN: 0xFFF44246(Code_Near_Call), 0xFFF447FF(Code_Near_Call)
  FFF45506  FB420CDC0000      mov.l   #byte_DC0C, r4  ; XREF OUT: 0x0000DC0C:byte_DC0C
  FFF4550C  5841              movu.b  [r4], r1
  FFF4550E  02                rts
