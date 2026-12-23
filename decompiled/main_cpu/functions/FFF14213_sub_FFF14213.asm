; ============================================================================
; Function: sub_FFF14213
; Address:  0xFFF14213 - 0xFFF14226 (size=19 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF14245 (sub_FFF14226) [Code_Near_Call]
;   <- 0xFFF142F5 (sub_FFF14278) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF14213:
  ; XREF IN: 0xFFF14245(Code_Near_Call), 0xFFF142F5(Code_Near_Call)
  FFF14213  FB225A86F9FF      mov.l   #off_FFF9865A, r2  ; XREF OUT: 0xFFF9865A:off_FFF9865A
  FFF14219  754318            mov.l   #18h, r3
  FFF1421C  05DF7306          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF14220  6101              cmp     #0, r1
  FFF14222  FCDB10            sceq.l  r1
  FFF14225  02                rts
