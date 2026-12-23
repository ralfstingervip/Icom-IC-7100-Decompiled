; ============================================================================
; Function: sub_FFF2D924
; Address:  0xFFF2D924 - 0xFFF2D93C (size=24 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1E704 (sub_FFF1E125) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; ============================================================================

sub_FFF2D924:
  ; XREF IN: 0xFFF1E704(Code_Near_Call)
  FFF2D924  FB227CAF0000      mov.l   #byte_AF7C, r2  ; XREF OUT: 0x0000AF7C:byte_AF7C
  FFF2D92A  FB127BD10000      mov.l   #byte_D17B, r1  ; XREF OUT: 0x0000D17B:byte_D17B
  FFF2D930  66C3              mov.l   #0Ch, r3
  FFF2D932  05C9DC04          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF2D936  6101              cmp     #0, r1
  FFF2D938  FCDB11            scne.l  r1
  FFF2D93B  02                rts
