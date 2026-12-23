; ============================================================================
; Function: sub_FFF18603
; Address:  0xFFF18603 - 0xFFF1860C (size=9 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF048A9 (sub_FFF04829) [Code_Near_Call]
; ============================================================================

sub_FFF18603:
  ; XREF IN: 0xFFF048A9(Code_Near_Call)
  FFF18603  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF18609  80D1              mov.b   r1, 2[r5]
  FFF1860B  02                rts
