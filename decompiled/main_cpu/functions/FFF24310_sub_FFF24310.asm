; ============================================================================
; Function: sub_FFF24310
; Address:  0xFFF24310 - 0xFFF24324 (size=20 bytes, chunks=1)
; ============================================================================

sub_FFF24310:
  ; XREF IN: 0xFFF24324(Data_Offset)
  FFF24310  FB4279AF0000      mov.l   #byte_AF79, r4  ; XREF OUT: 0x0000AF79:byte_AF79
  FFF24316  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2431C  F84400            mov.b   #0, [r4]
  FFF2431F  F054              bset    #4, [r5].b
  FFF24321  6601              mov.l   #0, r1
  FFF24323  02                rts
