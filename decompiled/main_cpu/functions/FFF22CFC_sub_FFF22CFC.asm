; ============================================================================
; Function: sub_FFF22CFC
; Address:  0xFFF22CFC - 0xFFF22D03 (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF6B3F3 (sub_FFF6B3F3) [Code_Near_Call]
; ============================================================================

sub_FFF22CFC:
  ; XREF IN: 0xFFF22CCA(Data_Offset)
  FFF22CFC  05F78604          bsr.a   sub_FFF6B3F3  ; XREF OUT: 0xFFF6B3F3:sub_FFF6B3F3
  FFF22D00  6601              mov.l   #0, r1
  FFF22D02  02                rts
