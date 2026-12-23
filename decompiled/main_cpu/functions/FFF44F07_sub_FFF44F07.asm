; ============================================================================
; Function: sub_FFF44F07
; Address:  0xFFF44F07 - 0xFFF44F28 (size=33 bytes, chunks=1)
; ============================================================================

sub_FFF44F07:
  FFF44F07  FB4265DC0000      mov.l   #byte_DC65, r4  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44F0D  F54301            btst    #3, 1[r4].b
  FFF44F10  FCDB52            scgeu.l r5
  FFF44F13  5B11              movu.b  r1, r1
  FFF44F15  4715              cmp     r1, r5
  FFF44F17  2010              beq.b   loc_FFF44F27  ; XREF OUT: 0xFFF44F27:loc_FFF44F27
  FFF44F19  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44F1F  F056              bset    #6, [r5].b
  FFF44F21  7C01              btst    #0, r1
  FFF44F23  FCED4201          bmgeu   #3, 1[r4].b
loc_FFF44F27:
  ; XREF IN: 0xFFF44F17(Code_Near_Jump)
  FFF44F27  02                rts
