; ============================================================================
; Function: sub_FFF04A13
; Address:  0xFFF04A13 - 0xFFF04A1C (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF18958 (sub_FFF1892A) [Code_Near_Call]
; ============================================================================

sub_FFF04A13:
  ; XREF IN: 0xFFF18958(Code_Near_Call)
  FFF04A13  FB42FB880000      mov.l   #byte_88FB, r4  ; XREF OUT: 0x000088FB:byte_88FB
  FFF04A19  5841              movu.b  [r4], r1
  FFF04A1B  02                rts
