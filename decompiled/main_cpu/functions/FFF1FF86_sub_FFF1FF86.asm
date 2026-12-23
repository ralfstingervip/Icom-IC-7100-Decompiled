; ============================================================================
; Function: sub_FFF1FF86
; Address:  0xFFF1FF86 - 0xFFF1FF91 (size=11 bytes, chunks=1)
; ============================================================================

sub_FFF1FF86:
  ; XREF IN: 0xFFF1FF73(Data_Offset)
  FFF1FF86  6601              mov.l   #0, r1
  FFF1FF88  FB4288AF0000      mov.l   #byte_AF88, r4  ; XREF OUT: 0x0000AF88:byte_AF88
  FFF1FF8E  C341              mov.b   r1, [r4]
  FFF1FF90  02                rts
