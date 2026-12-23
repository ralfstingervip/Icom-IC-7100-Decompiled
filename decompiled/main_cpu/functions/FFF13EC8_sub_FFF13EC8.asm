; ============================================================================
; Function: sub_FFF13EC8
; Address:  0xFFF13EC8 - 0xFFF13ED1 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF66EDC (sub_FFF66E20) [Code_Near_Call]
; ============================================================================

sub_FFF13EC8:
  ; XREF IN: 0xFFF66EDC(Code_Near_Call)
  FFF13EC8  FB42C42C0000      mov.l   #byte_2CC4, r4  ; XREF OUT: 0x00002CC4:byte_2CC4
  FFF13ECE  5C41              movu.w  [r4], r1
  FFF13ED0  02                rts
