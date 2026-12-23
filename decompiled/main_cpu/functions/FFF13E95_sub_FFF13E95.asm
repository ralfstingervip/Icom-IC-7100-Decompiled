; ============================================================================
; Function: sub_FFF13E95
; Address:  0xFFF13E95 - 0xFFF13E9E (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF683B6 (sub_FFF68448) [Code_Near_Call]
; ============================================================================

sub_FFF13E95:
  ; XREF IN: 0xFFF683B6(Code_Near_Call)
  FFF13E95  FB42C62C0000      mov.l   #byte_2CC6, r4  ; XREF OUT: 0x00002CC6:byte_2CC6
  FFF13E9B  5C41              movu.w  [r4], r1
  FFF13E9D  02                rts
