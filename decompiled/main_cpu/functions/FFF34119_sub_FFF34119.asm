; ============================================================================
; Function: sub_FFF34119
; Address:  0xFFF34119 - 0xFFF34127 (size=14 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Call]
; ============================================================================

sub_FFF34119:
  ; XREF IN: 0xFFF81A34(Data_Offset)
  FFF34119  39AAA5            bsr.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
  FFF3411C  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF34122  F9449400          mov.b   #0, 94h[r4]
  FFF34126  02                rts
