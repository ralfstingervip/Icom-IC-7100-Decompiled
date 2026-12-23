; ============================================================================
; Function: sub_FFF57A8A
; Address:  0xFFF57A8A - 0xFFF57A9C (size=18 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3DB2B (sub_FFF3DAA5) [Code_Near_Call]
;   <- 0xFFF65C12 (sub_FFF65B7E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CD45: 'CQCQCQ  '
; ============================================================================

sub_FFF57A8A:
  ; XREF IN: 0xFFF3DB2B(Code_Near_Call), 0xFFF65C12(Code_Near_Call)
  FFF57A8A  FB2245CDF9FF      mov.l   #aCqcqcq_0, r2; "CQCQCQ  "  ; XREF OUT: 0xFFF9CD45:aCqcqcq_0
  FFF57A90  6683              mov.l   #8, r3
  FFF57A92  05693B02          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF57A96  6101              cmp     #0, r1
  FFF57A98  FCDB10            sceq.l  r1
  FFF57A9B  02                rts
