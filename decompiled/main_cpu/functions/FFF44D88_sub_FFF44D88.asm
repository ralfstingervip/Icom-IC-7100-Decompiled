; ============================================================================
; Function: sub_FFF44D88
; Address:  0xFFF44D88 - 0xFFF44DA7 (size=31 bytes, chunks=1)
; ============================================================================

sub_FFF44D88:
  FFF44D88  FB4265DC0000      mov.l   #byte_DC65, r4  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44D8E  F447              btst    #7, [r4].b
  FFF44D90  FCDB52            scgeu.l r5
  FFF44D93  5B11              movu.b  r1, r1
  FFF44D95  4715              cmp     r1, r5
  FFF44D97  200F              beq.b   loc_FFF44DA6  ; XREF OUT: 0xFFF44DA6:loc_FFF44DA6
  FFF44D99  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44D9F  F056              bset    #6, [r5].b
  FFF44DA1  7C01              btst    #0, r1
  FFF44DA3  FCFC42            bmgeu   #7, [r4].b
loc_FFF44DA6:
  ; XREF IN: 0xFFF44D97(Code_Near_Jump)
  FFF44DA6  02                rts
