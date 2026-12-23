; ============================================================================
; Function: sub_FFF22D73
; Address:  0xFFF22D73 - 0xFFF22D7A (size=7 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF6B3F3 (sub_FFF6B3F3) [Code_Near_Call]
; ============================================================================

sub_FFF22D73:
  ; XREF IN: 0xFFF22D49(Data_Offset)
  FFF22D73  05808604          bsr.a   sub_FFF6B3F3  ; XREF OUT: 0xFFF6B3F3:sub_FFF6B3F3
  FFF22D77  6601              mov.l   #0, r1
  FFF22D79  02                rts
