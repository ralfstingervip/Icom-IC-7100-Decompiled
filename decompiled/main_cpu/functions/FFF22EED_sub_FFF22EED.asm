; ============================================================================
; Function: sub_FFF22EED
; Address:  0xFFF22EED - 0xFFF22F08 (size=27 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
; ============================================================================

sub_FFF22EED:
  ; XREF IN: 0xFFF22ED6(Data_Offset)
  FFF22EED  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF22EF3  F056              bset    #6, [r5].b
  FFF22EF5  F054              bset    #4, [r5].b
  FFF22EF7  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF22EFD  F9444180          mov.b   #-80h, 41h[r4]
  FFF22F01  05E4C4FE          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF22F05  6631              mov.l   #3, r1
  FFF22F07  02                rts
