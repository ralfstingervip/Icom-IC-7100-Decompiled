; ============================================================================
; Function: sub_FFF29B93
; Address:  0xFFF29B93 - 0xFFF29B9C (size=9 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF0561F (sub_FFF05600) [Code_Near_Call]
;   <- 0xFFF2860D (sub_FFF2860D) [Code_Near_Call]
;   <- 0xFFF2864D (sub_FFF2864D) [Code_Near_Call]
;   <- 0xFFF28868 (sub_FFF28862) [Code_Near_Call]
;   <- 0xFFF2B307 (sub_FFF2B301) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF29B69 (sub_FFF29B69) [Code_Near_Call]
; ============================================================================

sub_FFF29B93:
  ; XREF IN: 0xFFF0561F(Code_Near_Call), 0xFFF2860D(Code_Near_Call), 0xFFF2864D(Code_Near_Call), 0xFFF28868(Code_Near_Call), 0xFFF2B307(Code_Near_Call)
  FFF29B93  39D6FF            bsr.w   sub_FFF29B69  ; XREF OUT: 0xFFF29B69:sub_FFF29B69
  FFF29B96  6101              cmp     #0, r1
  FFF29B98  FCDB10            sceq.l  r1
  FFF29B9B  02                rts
