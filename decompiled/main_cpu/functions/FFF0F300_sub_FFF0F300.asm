; ============================================================================
; Function: sub_FFF0F300
; Address:  0xFFF0F300 - 0xFFF0F30B (size=11 bytes, chunks=1)
; ============================================================================

sub_FFF0F300:
  ; XREF IN: 0xFFF7F57C(Data_Offset)
  FFF0F300  FB52E08C0000      mov.l   #byte_8CE0, r5  ; XREF OUT: 0x00008CE0:byte_8CE0
  FFF0F306  F056              bset    #6, [r5].b
  FFF0F308  6641              mov.l   #4, r1
  FFF0F30A  02                rts
