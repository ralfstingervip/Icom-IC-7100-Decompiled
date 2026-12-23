; ============================================================================
; Function: sub_FFF44EA1
; Address:  0xFFF44EA1 - 0xFFF44EC5 (size=48 bytes, chunks=2)
; ============================================================================

; --- Chunk 0xFFF44EA1..0xFFF44EC5 ---
sub_FFF44EA1:
  FFF44EA1  FB4265DC0000      mov.l   #byte_DC65, r4  ; XREF OUT: 0x0000DC65:byte_DC65
  FFF44EA7  F54601            btst    #6, 1[r4].b
  FFF44EAA  FCDB52            scgeu.l r5
  FFF44EAD  5B11              movu.b  r1, r1
  FFF44EAF  4715              cmp     r1, r5
  FFF44EB1  2013              beq.b   loc_FFF44EC4  ; XREF OUT: 0xFFF44EC4:loc_FFF44EC4
  FFF44EB3  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF44EB9  F056              bset    #6, [r5].b
  FFF44EBB  7C01              btst    #0, r1
  FFF44EBD  FCF94201          bmgeu   #6, 1[r4].b
  FFF44EC1  38B50F            bra.w   loc_FFF45E76  ; XREF OUT: 0xFFF45E76:loc_FFF45E76
loc_FFF44EC4:
  ; XREF IN: 0xFFF44EB1(Code_Near_Jump)
  FFF44EC4  02                rts
; --- Chunk 0xFFF45E76..0xFFF45E82 ---
loc_FFF45E76:
  ; XREF IN: 0xFFF44EC1(Code_Near_Jump)
  FFF45E76  FB5260DC0000      mov.l   #byte_DC60, r5  ; XREF OUT: 0x0000DC60:byte_DC60
  FFF45E7C  7C01              btst    #0, r1
  FFF45E7E  FCE052            bmgeu   #0, [r5].b
  FFF45E81  02                rts
