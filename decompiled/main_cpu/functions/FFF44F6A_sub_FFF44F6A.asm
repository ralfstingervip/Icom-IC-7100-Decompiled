; ============================================================================
; Function: sub_FFF44F6A
; Address:  0xFFF44F6A - 0xFFF44F8B (size=33 bytes, chunks=1)
; ============================================================================

sub_FFF44F6A:
  FFF44F6A  FB4265DC0000      mov.l   #byte_DC65, r4  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44F70  F54001            btst    #0, 1[r4].b
  FFF44F73  FCDB52            scgeu.l r5
  FFF44F76  5B11              movu.b  r1, r1
  FFF44F78  4715              cmp     r1, r5
  FFF44F7A  2010              beq.b   loc_FFF44F8A  ; XREF OUT: 0xFFF44F8A:loc_FFF44F8A
  FFF44F7C  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44F82  F056              bset    #6, [r5].b
  FFF44F84  7C01              btst    #0, r1
  FFF44F86  FCE14201          bmgeu   #0, 1[r4].b
loc_FFF44F8A:
  ; XREF IN: 0xFFF44F7A(Code_Near_Jump)
  FFF44F8A  02                rts
