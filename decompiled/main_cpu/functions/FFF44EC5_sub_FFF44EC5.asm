; ============================================================================
; Function: sub_FFF44EC5
; Address:  0xFFF44EC5 - 0xFFF44EE6 (size=33 bytes, chunks=1)
; ============================================================================

sub_FFF44EC5:
  FFF44EC5  FB4265DC0000      mov.l   #byte_DC65, r4  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44ECB  F54501            btst    #5, 1[r4].b
  FFF44ECE  FCDB52            scgeu.l r5
  FFF44ED1  5B11              movu.b  r1, r1
  FFF44ED3  4715              cmp     r1, r5
  FFF44ED5  2010              beq.b   loc_FFF44EE5  ; XREF OUT: 0xFFF44EE5:loc_FFF44EE5
  FFF44ED7  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44EDD  F056              bset    #6, [r5].b
  FFF44EDF  7C01              btst    #0, r1
  FFF44EE1  FCF54201          bmgeu   #5, 1[r4].b
loc_FFF44EE5:
  ; XREF IN: 0xFFF44ED5(Code_Near_Jump)
  FFF44EE5  02                rts
