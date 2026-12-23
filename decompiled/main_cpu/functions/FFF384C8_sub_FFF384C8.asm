; ============================================================================
; Function: sub_FFF384C8
; Address:  0xFFF384C8 - 0xFFF384CF (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4C15B (sub_FFF4C15B) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF384C8:
  ; XREF IN: 0xFFF384D3(Data_Offset)
  FFF384C8  05933C01          bsr.a   sub_FFF4C15B  ; XREF OUT: 0xFFF4C15B:sub_FFF4C15B
  FFF384CC  3812EF            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
