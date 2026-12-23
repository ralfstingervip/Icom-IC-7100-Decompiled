; ============================================================================
; Function: sub_FFF4D153
; Address:  0xFFF4D153 - 0xFFF4D15F (size=12 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B835 (sub_FFF3B80F) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF4311E (sub_FFF4311E) [Code_Near_Call]
;   -> 0xFFF5C79E (sub_FFF5C79E) [Code_Near_Call]
;   -> 0xFFF43139 (sub_FFF43139) [Code_Near_Jump]
; ============================================================================

sub_FFF4D153:
  ; XREF IN: 0xFFF3B835(Code_Near_Call)
  FFF4D153  05CB5FFF          bsr.a   sub_FFF4311E  ; XREF OUT: 0xFFF4311E:sub_FFF4311E
  FFF4D157  0547F600          bsr.a   sub_FFF5C79E  ; XREF OUT: 0xFFF5C79E:sub_FFF5C79E
  FFF4D15B  04DE5FFF          bra.a   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
