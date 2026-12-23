; ============================================================================
; Function: sub_FFF38E36
; Address:  0xFFF38E36 - 0xFFF38E3D (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2C64A (sub_FFF2C64A) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF38E36:
  ; XREF IN: 0xFFF38E56(Data_Offset)
  FFF38E36  051438FF          bsr.a   sub_FFF2C64A  ; XREF OUT: 0xFFF2C64A:sub_FFF2C64A
  FFF38E3A  38A4E5            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
