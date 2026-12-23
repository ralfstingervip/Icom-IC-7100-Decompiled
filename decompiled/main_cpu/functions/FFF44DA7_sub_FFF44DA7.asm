; ============================================================================
; Function: sub_FFF44DA7
; Address:  0xFFF44DA7 - 0xFFF44DC6 (size=31 bytes, chunks=1)
; ============================================================================

sub_FFF44DA7:
  FFF44DA7  FB4265DC0000      mov.l   #byte_DC65, r4  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44DAD  F446              btst    #6, [r4].b
  FFF44DAF  FCDB52            scgeu.l r5
  FFF44DB2  5B11              movu.b  r1, r1
  FFF44DB4  4715              cmp     r1, r5
  FFF44DB6  200F              beq.b   loc_FFF44DC5  ; XREF OUT: 0xFFF44DC5:loc_FFF44DC5
  FFF44DB8  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44DBE  F056              bset    #6, [r5].b
  FFF44DC0  7C01              btst    #0, r1
  FFF44DC2  FCF842            bmgeu   #6, [r4].b
loc_FFF44DC5:
  ; XREF IN: 0xFFF44DB6(Code_Near_Jump)
  FFF44DC5  02                rts
