; ============================================================================
; Function: sub_FFF44F28
; Address:  0xFFF44F28 - 0xFFF44F49 (size=33 bytes, chunks=1)
; ============================================================================

sub_FFF44F28:
  FFF44F28  FB4265DC0000      mov.l   #byte_DC65, r4  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44F2E  F54201            btst    #2, 1[r4].b
  FFF44F31  FCDB52            scgeu.l r5
  FFF44F34  5B11              movu.b  r1, r1
  FFF44F36  4715              cmp     r1, r5
  FFF44F38  2010              beq.b   loc_FFF44F48  ; XREF OUT: 0xFFF44F48:loc_FFF44F48
  FFF44F3A  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44F40  F056              bset    #6, [r5].b
  FFF44F42  7C01              btst    #0, r1
  FFF44F44  FCE94201          bmgeu   #2, 1[r4].b
loc_FFF44F48:
  ; XREF IN: 0xFFF44F38(Code_Near_Jump)
  FFF44F48  02                rts
