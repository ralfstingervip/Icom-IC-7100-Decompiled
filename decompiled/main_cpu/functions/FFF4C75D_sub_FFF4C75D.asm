; ============================================================================
; Function: sub_FFF4C75D
; Address:  0xFFF4C75D - 0xFFF4C767 (size=10 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B83D (sub_FFF3B80F) [Code_Near_Call]
; ============================================================================

sub_FFF4C75D:
  ; XREF IN: 0xFFF3B83D(Code_Near_Call)
  FFF4C75D  FB42B83A0000      mov.l   #byte_3AB8, r4  ; XREF OUT: 0x00003AB8:byte_3AB8
  FFF4C763  5D4136            movu.w  6Ch[r4], r1
  FFF4C766  02                rts
