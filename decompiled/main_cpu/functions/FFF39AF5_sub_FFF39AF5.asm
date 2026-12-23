; ============================================================================
; Function: sub_FFF39AF5
; Address:  0xFFF39AF5 - 0xFFF39AFE (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0EFB3 (sub_FFF0EF8E) [Code_Near_Call]
;   <- 0xFFF0F141 (sub_FFF0F141) [Code_Near_Call]
; ============================================================================

sub_FFF39AF5:
  ; XREF IN: 0xFFF0EFB3(Code_Near_Call), 0xFFF0F141(Code_Near_Call)
  FFF39AF5  FB4219D90000      mov.l   #byte_D919, r4  ; XREF OUT: 0x0000D919:byte_D919
  FFF39AFB  5841              movu.b  [r4], r1
  FFF39AFD  02                rts
