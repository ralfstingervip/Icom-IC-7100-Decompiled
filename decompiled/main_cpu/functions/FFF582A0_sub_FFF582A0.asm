; ============================================================================
; Function: sub_FFF582A0
; Address:  0xFFF582A0 - 0xFFF582A9 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4304F (sub_FFF4303D) [Code_Near_Call]
; ============================================================================

sub_FFF582A0:
  ; XREF IN: 0xFFF4304F(Code_Near_Call)
  FFF582A0  FB4211F70000      mov.l   #byte_F711, r4  ; XREF OUT: 0x0000F711:byte_F711
  FFF582A6  5841              movu.b  [r4], r1
  FFF582A8  02                rts
