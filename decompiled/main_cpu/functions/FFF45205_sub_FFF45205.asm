; ============================================================================
; Function: sub_FFF45205
; Address:  0xFFF45205 - 0xFFF45227 (size=34 bytes, chunks=1)
; ============================================================================

sub_FFF45205:
  FFF45205  FB429FDC0000      mov.l   #byte_DC9F, r4  ; XREF OUT: 0x0000DC9F:byte_DC9F
  FFF4520B  F54401            btst    #4, 1[r4].b
  FFF4520E  FCDB52            scgeu.l r5
  FFF45211  5B11              movu.b  r1, r1
  FFF45213  4715              cmp     r1, r5
  FFF45215  2011              beq.b   loc_FFF45226  ; XREF OUT: 0xFFF45226:loc_FFF45226
  FFF45217  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF4521D  F15501            bset    #5, 1[r5].b
  FFF45220  7C01              btst    #0, r1
  FFF45222  FCF14201          bmgeu   #4, 1[r4].b
loc_FFF45226:
  ; XREF IN: 0xFFF45215(Code_Near_Jump)
  FFF45226  02                rts
