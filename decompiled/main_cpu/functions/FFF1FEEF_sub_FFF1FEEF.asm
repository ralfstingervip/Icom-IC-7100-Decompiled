; ============================================================================
; Function: sub_FFF1FEEF
; Address:  0xFFF1FEEF - 0xFFF1FF03 (size=20 bytes, chunks=1)
; ============================================================================

sub_FFF1FEEF:
  ; XREF IN: 0xFFF1FED1(Data_Offset)
  FFF1FEEF  FB4288AF0000      mov.l   #byte_AF88, r4  ; XREF OUT: 0x0000AF88:byte_AF88
  FFF1FEF5  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1FEFB  F84400            mov.b   #0, [r4]
  FFF1FEFE  F054              bset    #4, [r5].b
  FFF1FF00  6601              mov.l   #0, r1
  FFF1FF02  02                rts
