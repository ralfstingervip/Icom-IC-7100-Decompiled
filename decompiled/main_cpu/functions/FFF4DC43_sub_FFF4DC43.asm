; ============================================================================
; Function: sub_FFF4DC43
; Address:  0xFFF4DC43 - 0xFFF4DC4D (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C8C5 (sub_FFF1C774) [Code_Near_Call]
; ============================================================================

sub_FFF4DC43:
  ; XREF IN: 0xFFF1C8C5(Code_Near_Call)
  FFF4DC43  FB4297C70000      mov.l   #byte_C797, r4  ; XREF OUT: 0x0000C797:byte_C797
  FFF4DC49  F84500            mov.w   #0, [r4]
  FFF4DC4C  02                rts
