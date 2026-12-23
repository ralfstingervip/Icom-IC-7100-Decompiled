; ============================================================================
; Function: sub_FFF29B8A
; Address:  0xFFF29B8A - 0xFFF29B93 (size=9 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF08D2C (sub_FFF08C88) [Code_Near_Call]
;   <- 0xFFF091CE (sub_FFF0911D) [Code_Near_Call]
;   <- 0xFFF0D5F9 (sub_FFF0D598) [Code_Near_Call]
;   <- 0xFFF2B30D (sub_FFF2B301) [Code_Near_Call]
;   <- 0xFFF379FA (sub_FFF3799D) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF29B69 (sub_FFF29B69) [Code_Near_Call]
; ============================================================================

sub_FFF29B8A:
  ; XREF IN: 0xFFF08D2C(Code_Near_Call), 0xFFF091CE(Code_Near_Call), 0xFFF0D5F9(Code_Near_Call), 0xFFF2B30D(Code_Near_Call), 0xFFF379FA(Code_Near_Call)
  FFF29B8A  39DFFF            bsr.w   sub_FFF29B69  ; XREF OUT: 0xFFF29B69:sub_FFF29B69
  FFF29B8D  6111              cmp     #1, r1
  FFF29B8F  FCDB10            sceq.l  r1
  FFF29B92  02                rts
