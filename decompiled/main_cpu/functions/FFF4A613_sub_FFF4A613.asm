; ============================================================================
; Function: sub_FFF4A613
; Address:  0xFFF4A613 - 0xFFF4A61D (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6F43D (sub_FFF6F42F) [Code_Near_Call]
; ============================================================================

sub_FFF4A613:
  ; XREF IN: 0xFFF6F43D(Code_Near_Call)
  FFF4A613  FB42B40C0000      mov.l   #byte_CB4, r4  ; XREF OUT: 0x00000CB4:byte_CB4
  FFF4A619  F84400            mov.b   #0, [r4]
  FFF4A61C  02                rts
