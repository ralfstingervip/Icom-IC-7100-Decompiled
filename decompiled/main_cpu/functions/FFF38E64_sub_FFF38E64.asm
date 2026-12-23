; ============================================================================
; Function: sub_FFF38E64
; Address:  0xFFF38E64 - 0xFFF38E6B (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2C6C0 (sub_FFF2C6C0) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF38E64:
  ; XREF IN: 0xFFF38E6E(Data_Offset)
  FFF38E64  055C38FF          bsr.a   sub_FFF2C6C0  ; XREF OUT: 0xFFF2C6C0:sub_FFF2C6C0
  FFF38E68  3876E5            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
