; ============================================================================
; Function: sub_FFF20444
; Address:  0xFFF20444 - 0xFFF20451 (size=13 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF3C300 (sub_FFF3C300) [Code_Near_Call]
; ============================================================================

sub_FFF20444:
  ; XREF IN: 0xFFF20433(Data_Offset)
  FFF20444  F81404            mov.b   #4, [r1]
  FFF20447  7541AA            mov.l   #-56h, r1
  FFF2044A  05B6BE01          bsr.a   sub_FFF3C300  ; XREF OUT: 0xFFF3C300:sub_FFF3C300
  FFF2044E  6621              mov.l   #2, r1
  FFF20450  02                rts
