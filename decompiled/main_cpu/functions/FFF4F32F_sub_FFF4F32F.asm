; ============================================================================
; Function: sub_FFF4F32F
; Address:  0xFFF4F32F - 0xFFF4F342 (size=19 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF4DC8B (sub_FFF4DC4D) [Code_Near_Call]
; ============================================================================

sub_FFF4F32F:
  ; XREF IN: 0xFFF4DC8B(Code_Near_Call)
  FFF4F32F  6605              mov.l   #0, r5
  FFF4F331  FB422A3E0000      mov.l   #byte_3E2A, r4  ; XREF OUT: 0x00003E2A:byte_3E2A
  FFF4F337  E345              mov.l   r5, [r4]
  FFF4F339  FB42D0E70000      mov.l   #byte_E7D0, r4  ; XREF OUT: 0x0000E7D0:byte_E7D0
  FFF4F33F  D345              mov.w   r5, [r4]
  FFF4F341  02                rts
