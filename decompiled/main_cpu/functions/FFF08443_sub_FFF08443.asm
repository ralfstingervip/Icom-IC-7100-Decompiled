; ============================================================================
; Function: sub_FFF08443
; Address:  0xFFF08443 - 0xFFF0845C (size=25 bytes, chunks=1)
; ============================================================================

sub_FFF08443:
  ; XREF IN: 0xFFF08488(Data_Offset)
  FFF08443  FB52BDD50000      mov.l   #byte_D5BD, r5  ; XREF OUT: 0x0000D5BD:byte_D5BD
  FFF08449  C351              mov.b   r1, [r5]
  FFF0844B  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF08451  F056              bset    #6, [r5].b
  FFF08453  FB5216D60000      mov.l   #byte_D616, r5  ; XREF OUT: 0x0000D616:byte_D616
  FFF08459  F05E              bclr    #6, [r5].b
  FFF0845B  02                rts
