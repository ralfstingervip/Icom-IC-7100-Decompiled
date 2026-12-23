; ============================================================================
; Function: sub_FFF005F5
; Address:  0xFFF005F5 - 0xFFF005FE (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF009DC (sub_FFF0097A) [Code_Near_Call]
;   <- 0xFFF009FB (app_reset) [Code_Near_Call]
; ============================================================================

sub_FFF005F5:
  ; XREF IN: 0xFFF009DC(Code_Near_Call), 0xFFF009FB(Code_Near_Call)
  FFF005F5  FB5E000001        mov.l   #byte_10000, r5  ; XREF OUT: 0x00010000:byte_10000
  FFF005FA  FD6850            mvtc    r5, psw
  FFF005FD  02                rts
