; ============================================================================
; Function: sub_FFF29C6C
; Address:  0xFFF29C6C - 0xFFF29C74 (size=8 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF0DE00 (sub_FFF0C94B) [Code_Near_Call]
; ============================================================================

sub_FFF29C6C:
  ; XREF IN: 0xFFF0DE00(Code_Near_Call)
  FFF29C6C  5B15              movu.b  r1, r5
  FFF29C6E  61A5              cmp     #0Ah, r5
  FFF29C70  FCDB1B            scle.l  r1
  FFF29C73  02                rts
