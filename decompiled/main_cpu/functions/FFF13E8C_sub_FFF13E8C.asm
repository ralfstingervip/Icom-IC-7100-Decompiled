; ============================================================================
; Function: sub_FFF13E8C
; Address:  0xFFF13E8C - 0xFFF13E95 (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF683B0 (sub_FFF68448) [Code_Near_Call]
; ============================================================================

sub_FFF13E8C:
  ; XREF IN: 0xFFF683B0(Code_Near_Call)
  FFF13E8C  FB42918D0000      mov.l   #byte_8D91, r4  ; XREF OUT: 0x00008D91:byte_8D91
  FFF13E92  5841              movu.b  [r4], r1
  FFF13E94  02                rts
