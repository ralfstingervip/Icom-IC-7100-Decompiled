; ============================================================================
; Function: sub_FFF44F49
; Address:  0xFFF44F49 - 0xFFF44F6A (size=33 bytes, chunks=1)
; ============================================================================

sub_FFF44F49:
  FFF44F49  FB4265DC0000      mov.l   #byte_DC65, r4  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44F4F  F54101            btst    #1, 1[r4].b
  FFF44F52  FCDB52            scgeu.l r5
  FFF44F55  5B11              movu.b  r1, r1
  FFF44F57  4715              cmp     r1, r5
  FFF44F59  2010              beq.b   loc_FFF44F69  ; XREF OUT: 0xFFF44F69:loc_FFF44F69
  FFF44F5B  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44F61  F056              bset    #6, [r5].b
  FFF44F63  7C01              btst    #0, r1
  FFF44F65  FCE54201          bmgeu   #1, 1[r4].b
loc_FFF44F69:
  ; XREF IN: 0xFFF44F59(Code_Near_Jump)
  FFF44F69  02                rts
