; ============================================================================
; Function: sub_FFF3CCF7
; Address:  0xFFF3CCF7 - 0xFFF3CD0D (size=22 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF24F45 (sub_FFF24F45) [Code_Near_Jump]
; ============================================================================

sub_FFF3CCF7:
  ; XREF IN: 0xFFF81EB0(Data_Offset)
  FFF3CCF7  FB4287DA0000      mov.l   #byte_DA87, r4  ; XREF OUT: 0x0000DA87:byte_DA87
  FFF3CCFD  3C4100            mov.b   #0, 1[r4]
  FFF3CD00  FB5208370000      mov.l   #byte_3708, r5  ; XREF OUT: 0x00003708:byte_3708
  FFF3CD06  3D5200            mov.w   #0, 4[r5]
  FFF3CD09  043C82FE          bra.a   sub_FFF24F45  ; XREF OUT: 0xFFF24F45:sub_FFF24F45
