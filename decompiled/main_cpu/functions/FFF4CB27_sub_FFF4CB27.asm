; ============================================================================
; Function: sub_FFF4CB27
; Address:  0xFFF4CB27 - 0xFFF4CB2B (size=4 bytes, chunks=1)
; Callers (12):
;   <- 0xFFF1F623 (sub_FFF1F60A) [Code_Near_Call]
;   <- 0xFFF202D3 (sub_FFF202A9) [Code_Near_Call]
;   <- 0xFFF20370 (sub_FFF20337) [Code_Near_Call]
;   <- 0xFFF20386 (sub_FFF20337) [Code_Near_Call]
;   <- 0xFFF203FA (sub_FFF203EA) [Code_Near_Call]
;   <- 0xFFF21A7F (sub_FFF21A70) [Code_Near_Call]
;   <- 0xFFF262CB (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF37864 (sub_FFF37827) [Code_Near_Call]
;   <- 0xFFF37876 (sub_FFF37827) [Code_Near_Call]
;   <- 0xFFF3841F (sub_FFF3841F) [Code_Near_Call]
;   <- 0xFFF38499 (sub_FFF3847E) [Code_Near_Call]
;   <- 0xFFF3DAC5 (sub_FFF3DAA5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF571AF (sub_FFF571AF) [Code_Near_Jump]
; ============================================================================

sub_FFF4CB27:
  ; XREF IN: 0xFFF1F623(Code_Near_Call), 0xFFF202D3(Code_Near_Call), 0xFFF20370(Code_Near_Call), 0xFFF20386(Code_Near_Call), 0xFFF203FA(Code_Near_Call), 0xFFF21A7F(Code_Near_Call), 0xFFF262CB(Code_Near_Call), 0xFFF37864(Code_Near_Call), ... (+4)
  FFF4CB27  0488A600          bra.a   sub_FFF571AF  ; XREF OUT: 0xFFF571AF:sub_FFF571AF
