; ============================================================================
; Function: sub_FFF3569F
; Address:  0xFFF3569F - 0xFFF356A7 (size=8 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF042CC (sub_FFF042B4) [Code_Near_Call]
;   <- 0xFFF3553E (sub_FFF35534) [Code_Near_Call]
; ============================================================================

sub_FFF3569F:
  ; XREF IN: 0xFFF042CC(Code_Near_Call), 0xFFF3553E(Code_Near_Call)
  FFF3569F  FB5EA08008        mov.l   #byte_880A0, r5  ; XREF OUT: 0x000880A0:byte_880A0
  FFF356A4  5C51              movu.w  [r5], r1
  FFF356A6  02                rts
