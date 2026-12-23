; ============================================================================
; Function: sub_FFF1C947
; Address:  0xFFF1C947 - 0xFFF1C961 (size=26 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B614 (sub_FFF1B612) [Code_Near_Call]
; ============================================================================

sub_FFF1C947:
  ; XREF IN: 0xFFF1B614(Code_Near_Call)
  FFF1C947  FB5E000008        mov.l   #SYSTEM_BASE, r5  ; XREF OUT: 0x00080000:SYSTEM_BASE
  FFF1C94C  F95204FFCF076F    mov.l   #6F07CFFFh, 10h[r5]
  FFF1C953  F95205FFFFCF19    mov.l   #19CFFFFFh, 14h[r5]
  FFF1C95A  F95E060000FF      mov.l   #byte_FFFF0000, 18h[r5]  ; XREF OUT: 0xFFFF0000:byte_FFFF0000
  FFF1C960  02                rts
