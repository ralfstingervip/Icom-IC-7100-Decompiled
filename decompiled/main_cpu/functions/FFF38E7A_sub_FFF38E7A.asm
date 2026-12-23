; ============================================================================
; Function: sub_FFF38E7A
; Address:  0xFFF38E7A - 0xFFF38E81 (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF2C6FD (sub_FFF2C6FD) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF38E7A:
  ; XREF IN: 0xFFF38E85(Data_Offset)
  FFF38E7A  058338FF          bsr.a   sub_FFF2C6FD  ; XREF OUT: 0xFFF2C6FD:sub_FFF2C6FD
  FFF38E7E  3860E5            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
