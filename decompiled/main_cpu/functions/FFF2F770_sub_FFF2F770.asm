; ============================================================================
; Function: sub_FFF2F770
; Address:  0xFFF2F770 - 0xFFF2F777 (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF4BF3A (sub_FFF4BF3A) [Code_Near_Call]
;   -> 0xFFF2E6C3 (sub_FFF2E6C3) [Code_Near_Jump]
; ============================================================================

sub_FFF2F770:
  ; XREF IN: 0xFFF81AB4(Data_Offset)
  FFF2F770  05CAC701          bsr.a   sub_FFF4BF3A  ; XREF OUT: 0xFFF4BF3A:sub_FFF4BF3A
  FFF2F774  384FEF            bra.w   sub_FFF2E6C3  ; XREF OUT: 0xFFF2E6C3:sub_FFF2E6C3
