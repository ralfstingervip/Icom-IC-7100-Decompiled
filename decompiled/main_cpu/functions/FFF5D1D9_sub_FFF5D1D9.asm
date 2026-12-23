; ============================================================================
; Function: sub_FFF5D1D9
; Address:  0xFFF5D1D9 - 0xFFF5D1E4 (size=11 bytes, chunks=1)
; Callers (11):
;   <- 0xFFF5D39F (sub_FFF5D22B) [Code_Near_Call]
;   <- 0xFFF5D429 (sub_FFF5D22B) [Code_Near_Call]
;   <- 0xFFF5D9A9 (sub_FFF5D853) [Code_Near_Call]
;   <- 0xFFF5F49E (sub_FFF5F3E3) [Code_Near_Call]
;   <- 0xFFF600FF (sub_FFF600ED) [Code_Near_Call]
;   <- 0xFFF601BE (sub_FFF601AA) [Code_Near_Call]
;   <- 0xFFF60214 (sub_FFF60206) [Code_Near_Call]
;   <- 0xFFF60342 (sub_FFF6032E) [Code_Near_Call]
;   <- 0xFFF6046A (sub_FFF60456) [Code_Near_Call]
;   <- 0xFFF604E0 (sub_FFF604CE) [Code_Near_Call]
;   <- 0xFFF6E038 (sub_FFF6E395) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5D17C (sub_FFF5D17C) [Code_Near_Call]
; ============================================================================

sub_FFF5D1D9:
  ; XREF IN: 0xFFF5D39F(Code_Near_Call), 0xFFF5D429(Code_Near_Call), 0xFFF5D9A9(Code_Near_Call), 0xFFF5F49E(Code_Near_Call), 0xFFF600FF(Code_Near_Call), 0xFFF601BE(Code_Near_Call), 0xFFF60214(Code_Near_Call), 0xFFF60342(Code_Near_Call), ... (+3)
  FFF5D1D9  5B33              movu.b  r3, r3
  FFF5D1DB  39A1FF            bsr.w   sub_FFF5D17C  ; XREF OUT: 0xFFF5D17C:sub_FFF5D17C
  FFF5D1DE  6101              cmp     #0, r1
  FFF5D1E0  FCDB11            scne.l  r1
  FFF5D1E3  02                rts
