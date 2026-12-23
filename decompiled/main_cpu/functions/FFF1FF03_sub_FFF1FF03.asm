; ============================================================================
; Function: sub_FFF1FF03
; Address:  0xFFF1FF03 - 0xFFF1FF17 (size=20 bytes, chunks=1)
; ============================================================================

sub_FFF1FF03:
  ; XREF IN: 0xFFF1FEDA(Data_Offset)
  FFF1FF03  FB4288AF0000      mov.l   #byte_AF88, r4  ; XREF OUT: 0x0000AF88:byte_AF88
  FFF1FF09  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1FF0F  F84401            mov.b   #1, [r4]
  FFF1FF12  F054              bset    #4, [r5].b
  FFF1FF14  6601              mov.l   #0, r1
  FFF1FF16  02                rts
