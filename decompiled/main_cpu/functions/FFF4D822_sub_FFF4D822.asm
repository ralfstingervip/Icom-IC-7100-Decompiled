; ============================================================================
; Function: sub_FFF4D822
; Address:  0xFFF4D822 - 0xFFF4D826 (size=4 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF262F2 (sub_FFF261D8) [Code_Near_Call]
;   <- 0xFFF4CC66 (sub_FFF4CC5A) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF57201 (sub_FFF57201) [Code_Near_Jump]
; ============================================================================

sub_FFF4D822:
  ; XREF IN: 0xFFF262F2(Code_Near_Call), 0xFFF4CC66(Code_Near_Call)
  FFF4D822  04DF9900          bra.a   sub_FFF57201  ; XREF OUT: 0xFFF57201:sub_FFF57201
