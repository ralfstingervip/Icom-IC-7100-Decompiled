; ============================================================================
; Function: sub_FFF29C74
; Address:  0xFFF29C74 - 0xFFF29C7C (size=8 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF05618 (sub_FFF05600) [Code_Near_Call]
; ============================================================================

sub_FFF29C74:
  ; XREF IN: 0xFFF05618(Code_Near_Call)
  FFF29C74  5B11              movu.b  r1, r1
  FFF29C76  6101              cmp     #0, r1
  FFF29C78  FCDB10            sceq.l  r1
  FFF29C7B  02                rts
