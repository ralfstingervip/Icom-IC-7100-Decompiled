; ============================================================================
; Function: sub_FFF44DC6
; Address:  0xFFF44DC6 - 0xFFF44DE5 (size=31 bytes, chunks=1)
; ============================================================================

sub_FFF44DC6:
  FFF44DC6  FB4265DC0000      mov.l   #byte_DC65, r4  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44DCC  F445              btst    #5, [r4].b
  FFF44DCE  FCDB52            scgeu.l r5
  FFF44DD1  5B11              movu.b  r1, r1
  FFF44DD3  4715              cmp     r1, r5
  FFF44DD5  200F              beq.b   loc_FFF44DE4  ; XREF OUT: 0xFFF44DE4:loc_FFF44DE4
  FFF44DD7  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44DDD  F056              bset    #6, [r5].b
  FFF44DDF  7C01              btst    #0, r1
  FFF44DE1  FCF442            bmgeu   #5, [r4].b
loc_FFF44DE4:
  ; XREF IN: 0xFFF44DD5(Code_Near_Jump)
  FFF44DE4  02                rts
