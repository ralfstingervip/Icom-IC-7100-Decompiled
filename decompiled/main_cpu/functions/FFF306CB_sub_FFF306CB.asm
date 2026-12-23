; ============================================================================
; Function: sub_FFF306CB
; Address:  0xFFF306CB - 0xFFF306D2 (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF52032 (sub_FFF52032) [Code_Near_Call]
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Jump]
; ============================================================================

sub_FFF306CB:
  ; XREF IN: 0xFFF81BD4(Data_Offset)
  FFF306CB  05671902          bsr.a   sub_FFF52032  ; XREF OUT: 0xFFF52032:sub_FFF52032
  FFF306CF  38F4DF            bra.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
