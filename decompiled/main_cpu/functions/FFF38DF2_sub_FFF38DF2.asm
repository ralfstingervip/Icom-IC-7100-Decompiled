; ============================================================================
; Function: sub_FFF38DF2
; Address:  0xFFF38DF2 - 0xFFF38DF9 (size=11 bytes, chunks=2)
; Callees (2):
;   -> 0xFFF5450E (sub_FFF5450E) [Code_Near_Jump]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF38DF2..0xFFF38DF9 ---
sub_FFF38DF2:
  ; XREF IN: 0xFFF38DFD(Data_Offset)
  FFF38DF2  39ECE5            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF38DF5  044F58FF          bra.a   loc_FFF2E644  ; XREF OUT: 0xFFF2E644:loc_FFF2E644
; --- Chunk 0xFFF2E644..0xFFF2E648 ---
loc_FFF2E644:
  ; XREF IN: 0xFFF38DF5(Code_Near_Jump)
  FFF2E644  04CA5E02          bra.a   sub_FFF5450E  ; XREF OUT: 0xFFF5450E:sub_FFF5450E
