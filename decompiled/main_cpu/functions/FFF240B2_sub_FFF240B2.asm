; ============================================================================
; Function: sub_FFF240B2
; Address:  0xFFF240B2 - 0xFFF240BF (size=13 bytes, chunks=1)
; ============================================================================

sub_FFF240B2:
  ; XREF IN: 0xFFF2413B(Data_Offset)
  FFF240B2  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF240B8  F944A901          mov.b   #1, 0A9h[r4]
  FFF240BC  6601              mov.l   #0, r1
  FFF240BE  02                rts
