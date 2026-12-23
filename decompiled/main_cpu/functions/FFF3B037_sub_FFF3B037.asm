; ============================================================================
; Function: sub_FFF3B037
; Address:  0xFFF3B037 - 0xFFF3B047 (size=16 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3CF18 (sub_FFF3CF18) [Code_Near_Call]
;   -> 0xFFF3CF8C (sub_FFF3CF8C) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Call]
;   -> 0xFFF4FED7 (sub_FFF4FED7) [Code_Near_Jump]
; ============================================================================

sub_FFF3B037:
  ; XREF IN: 0xFFF860D0(Data_Offset), 0xFFF86148(Data_Offset), 0xFFF86160(Data_Offset), 0xFFF86178(Data_Offset), 0xFFF86190(Data_Offset), 0xFFF861A8(Data_Offset)
  FFF3B037  05E11E00          bsr.a   sub_FFF3CF18  ; XREF OUT: 0xFFF3CF18:sub_FFF3CF18
  FFF3B03B  05511F00          bsr.a   sub_FFF3CF8C  ; XREF OUT: 0xFFF3CF8C:sub_FFF3CF8C
  FFF3B03F  05A643FD          bsr.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
  FFF3B043  04944E01          bra.a   sub_FFF4FED7  ; XREF OUT: 0xFFF4FED7:sub_FFF4FED7
