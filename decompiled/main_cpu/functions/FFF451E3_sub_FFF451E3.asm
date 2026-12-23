; ============================================================================
; Function: sub_FFF451E3
; Address:  0xFFF451E3 - 0xFFF45205 (size=34 bytes, chunks=1)
; ============================================================================

sub_FFF451E3:
  FFF451E3  FB429FDC0000      mov.l   #byte_DC9F, r4  ; XREF OUT: 0x0000DC9F:byte_DC9F
  FFF451E9  F54501            btst    #5, 1[r4].b
  FFF451EC  FCDB52            scgeu.l r5
  FFF451EF  5B11              movu.b  r1, r1
  FFF451F1  4715              cmp     r1, r5
  FFF451F3  2011              beq.b   loc_FFF45204  ; XREF OUT: 0xFFF45204:loc_FFF45204
  FFF451F5  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF451FB  F15501            bset    #5, 1[r5].b
  FFF451FE  7C01              btst    #0, r1
  FFF45200  FCF54201          bmgeu   #5, 1[r4].b
loc_FFF45204:
  ; XREF IN: 0xFFF451F3(Code_Near_Jump)
  FFF45204  02                rts
