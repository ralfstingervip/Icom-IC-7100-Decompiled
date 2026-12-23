; ============================================================================
; Function: sub_FFF3CAA2
; Address:  0xFFF3CAA2 - 0xFFF3CABA (size=24 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF43463 (sub_FFF43463) [Code_Near_Jump]
; ============================================================================

sub_FFF3CAA2:
  ; XREF IN: 0xFFF81DF0(Data_Offset)
  FFF3CAA2  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF3CAA8  F452              btst    #2, [r5].b
  FFF3CAAA  210F              bne.b   loc_FFF3CAB9  ; XREF OUT: 0xFFF3CAB9:loc_FFF3CAB9
  FFF3CAAC  FB5216D60000      mov.l   #byte_D616, r5  ; XREF OUT: 0x0000D616:byte_D616
  FFF3CAB2  F456              btst    #6, [r5].b
  FFF3CAB4  1D                bne.s   loc_FFF3CAB9  ; XREF OUT: 0xFFF3CAB9:loc_FFF3CAB9
  FFF3CAB5  04AE6900          bra.a   sub_FFF43463  ; XREF OUT: 0xFFF43463:sub_FFF43463
loc_FFF3CAB9:
  ; XREF IN: 0xFFF3CAAA(Code_Near_Jump), 0xFFF3CAB4(Code_Near_Jump)
  FFF3CAB9  02                rts
