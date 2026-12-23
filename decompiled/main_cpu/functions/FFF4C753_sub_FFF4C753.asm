; ============================================================================
; Function: sub_FFF4C753
; Address:  0xFFF4C753 - 0xFFF4C75D (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3721D (sub_FFF37194) [Code_Near_Call]
; ============================================================================

sub_FFF4C753:
  ; XREF IN: 0xFFF3721D(Code_Near_Call)
  FFF4C753  FB52B83A0000      mov.l   #byte_3AB8, r5  ; XREF OUT: 0x00003AB8:byte_3AB8
  FFF4C759  D75136            mov.w   r1, 6Ch[r5]
  FFF4C75C  02                rts
