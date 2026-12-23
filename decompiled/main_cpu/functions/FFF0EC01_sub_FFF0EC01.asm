; ============================================================================
; Function: sub_FFF0EC01
; Address:  0xFFF0EC01 - 0xFFF0EC0B (size=10 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0EA1F (sub_FFF0E9E5) [Code_Near_Jump]
;   <- 0xFFF0EEE5 (sub_FFF0EC95) [Code_Near_Call]
; ============================================================================

sub_FFF0EC01:
  ; XREF IN: 0xFFF0EA1F(Code_Near_Jump), 0xFFF0EEE5(Code_Near_Call)
  FFF0EC01  FB42568D0000      mov.l   #byte_8D56, r4  ; XREF OUT: 0x00008D56:byte_8D56
  FFF0EC07  F84500            mov.w   #0, [r4]
  FFF0EC0A  02                rts
