; ============================================================================
; Function: sub_FFF26866
; Address:  0xFFF26866 - 0xFFF2688F (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2684A (sub_FFF26811) [Code_Near_Call]
; ============================================================================

sub_FFF26866:
  ; XREF IN: 0xFFF2684A(Code_Near_Call)
  FFF26866  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2686C  FB32D6C00000      mov.l   #byte_C0D6, r3  ; XREF OUT: 0x0000C0D6:byte_C0D6
  FFF26872  F55601            btst    #6, 1[r5].b
  FFF26875  FCDB52            scgeu.l r5
  FFF26878  FEC534            movu.b  [r5, r3], r4
  FFF2687B  FB22F0B9F9FF      mov.l   #unk_FFF9B9F0, r2  ; XREF OUT: 0xFFF9B9F0:unk_FFF9B9F0
  FFF26881  FEC425            movu.b  [r4, r2], r5
  FFF26884  FB42F0B10000      mov.l   #byte_B1F0, r4  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF2688A  CB457503          mov.b   r5, 375h[r4]
  FFF2688E  02                rts
