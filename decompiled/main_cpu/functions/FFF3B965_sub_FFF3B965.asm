; ============================================================================
; Function: sub_FFF3B965
; Address:  0xFFF3B965 - 0xFFF3B96C (size=7 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF53C7A (sub_FFF53C7A) [Code_Near_Call]
;   -> 0xFFF3B0D7 (sub_FFF3B0D7) [Code_Near_Jump]
; ============================================================================

sub_FFF3B965:
  ; XREF IN: 0xFFF86CE8(Data_Offset)
  FFF3B965  05158301          bsr.a   sub_FFF53C7A  ; XREF OUT: 0xFFF53C7A:sub_FFF53C7A
  FFF3B969  386EF7            bra.w   sub_FFF3B0D7  ; XREF OUT: 0xFFF3B0D7:sub_FFF3B0D7
