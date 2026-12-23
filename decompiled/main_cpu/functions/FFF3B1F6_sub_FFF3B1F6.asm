; ============================================================================
; Function: sub_FFF3B1F6
; Address:  0xFFF3B1F6 - 0xFFF3B1FD (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF3B0D7 (sub_FFF3B0D7) [Code_Near_Jump]
; ============================================================================

sub_FFF3B1F6:
  ; XREF IN: 0xFFF86520(Data_Offset)
  FFF3B1F6  051ABBFF          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
  FFF3B1FA  38DDFE            bra.w   sub_FFF3B0D7  ; XREF OUT: 0xFFF3B0D7:sub_FFF3B0D7
