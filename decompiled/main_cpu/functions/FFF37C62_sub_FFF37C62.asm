; ============================================================================
; Function: sub_FFF37C62
; Address:  0xFFF37C62 - 0xFFF37C69 (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF6AFB8 (sub_FFF6AFB8) [Code_Near_Jump]
; ============================================================================

sub_FFF37C62:
  ; XREF IN: 0xFFF37C6D(Data_Offset)
  FFF37C62  397CF7            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF37C65  04533303          bra.a   sub_FFF6AFB8  ; XREF OUT: 0xFFF6AFB8:sub_FFF6AFB8
