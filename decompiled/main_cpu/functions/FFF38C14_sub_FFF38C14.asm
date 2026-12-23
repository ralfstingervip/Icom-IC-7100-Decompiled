; ============================================================================
; Function: sub_FFF38C14
; Address:  0xFFF38C14 - 0xFFF38C1B (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2E3BE (sub_FFF2E3BE) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF38C14:
  ; XREF IN: 0xFFF38C1F(Data_Offset)
  FFF38C14  05AA57FF          bsr.a   sub_FFF2E3BE  ; XREF OUT: 0xFFF2E3BE:sub_FFF2E3BE
  FFF38C18  38C6E7            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
