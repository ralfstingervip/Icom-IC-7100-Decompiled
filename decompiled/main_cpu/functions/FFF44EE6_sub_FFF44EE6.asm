; ============================================================================
; Function: sub_FFF44EE6
; Address:  0xFFF44EE6 - 0xFFF44F07 (size=33 bytes, chunks=1)
; ============================================================================

sub_FFF44EE6:
  FFF44EE6  FB4265DC0000      mov.l   #byte_DC65, r4  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44EEC  F54401            btst    #4, 1[r4].b
  FFF44EEF  FCDB52            scgeu.l r5
  FFF44EF2  5B11              movu.b  r1, r1
  FFF44EF4  4715              cmp     r1, r5
  FFF44EF6  2010              beq.b   loc_FFF44F06  ; XREF OUT: 0xFFF44F06:loc_FFF44F06
  FFF44EF8  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44EFE  F056              bset    #6, [r5].b
  FFF44F00  7C01              btst    #0, r1
  FFF44F02  FCF14201          bmgeu   #4, 1[r4].b
loc_FFF44F06:
  ; XREF IN: 0xFFF44EF6(Code_Near_Jump)
  FFF44F06  02                rts
