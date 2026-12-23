; ============================================================================
; Function: sub_FFF1469E
; Address:  0xFFF1469E - 0xFFF146A7 (size=9 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF157D2 (sub_FFF157D2) [Code_Near_Call]
; ============================================================================

sub_FFF1469E:
  ; XREF IN: 0xFFF23F39(Data_Offset)
  FFF1469E  F81404            mov.b   #4, [r1]
  FFF146A1  393111            bsr.w   sub_FFF157D2  ; XREF OUT: 0xFFF157D2:sub_FFF157D2
  FFF146A4  6621              mov.l   #2, r1
  FFF146A6  02                rts
