; ============================================================================
; Function: sub_FFF59CC2
; Address:  0xFFF59CC2 - 0xFFF59CCB (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF1BFC2 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF3CD1E (sub_FFF3CD15) [Code_Near_Jump]
; ============================================================================

sub_FFF59CC2:
  ; XREF IN: 0xFFF1BFC2(Code_Near_Call), 0xFFF3CD1E(Code_Near_Jump)
  FFF59CC2  FB5263FB0000      mov.l   #byte_FB63, r5  ; XREF OUT: 0x0000FB63:byte_FB63
  FFF59CC8  C351              mov.b   r1, [r5]
  FFF59CCA  02                rts
